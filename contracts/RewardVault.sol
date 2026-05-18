// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20 {
    function transfer(address to, uint256 value) external returns (bool);
    function transferFrom(address from, address to, uint256 value) external returns (bool);
}

contract RewardVault {
    address public factory;
    mapping(address => uint256) public waveBalances;

    event FundsDeposited(address indexed wave, address indexed token, uint256 amount);
    event FundsDistributed(address indexed wave, address indexed contributor, uint256 amount);

    modifier onlyFactoryOrWave() {
        require(msg.sender == factory || WaveFactory(factory).isChildWave(msg.sender), "Unauthorized");
        _;
    }

    constructor() {
        factory = msg.sender;
    }

    function depositFunds(address wave, address token, uint256 amount) external {
        require(IERC20(token).transferFrom(msg.sender, address(this), amount), "Transfer failed");
        waveBalances[wave] += amount;
        emit FundsDeposited(wave, token, amount);
    }

    function distributeReward(address contributor, address token, uint256 amount) external onlyFactoryOrWave {
        require(waveBalances[msg.sender] >= amount, "Insufficient wave balance");
        waveBalances[msg.sender] -= amount;
        require(IERC20(token).transfer(contributor, amount), "Reward transfer failed");
        emit FundsDistributed(msg.sender, contributor, amount);
    }
}

interface WaveFactory {
    function isChildWave(address wave) external view returns (bool);
}
