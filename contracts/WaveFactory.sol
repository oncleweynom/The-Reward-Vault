// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./WaveCycle.sol";
import "./RewardVault.sol";

contract WaveFactory {
    address public registry;
    address public vault;
    address[] public allWaves;
    mapping(address => bool) public isChildWave;

    event WaveCreated(address indexed waveAddress, bytes32 indexed ecosystemId, address token);

    constructor(address _registry) {
        registry = _registry;
        vault = address(new RewardVault());
    }

    function createWave(
        bytes32 ecosystemId,
        address token,
        uint256 scopingDuration,
        uint256 sprintDuration
    ) external returns (address) {
        WaveCycle newWave = new WaveCycle(
            registry,
            vault,
            ecosystemId,
            token,
            scopingDuration,
            sprintDuration
        );

        address waveAddr = address(newWave);
        allWaves.push(waveAddr);
        isChildWave[waveAddr] = true;

        emit WaveCreated(waveAddr, ecosystemId, token);
        return waveAddr;
    }

    function getWavesCount() external view returns (uint256) {
        return allWaves.length;
    }
}
