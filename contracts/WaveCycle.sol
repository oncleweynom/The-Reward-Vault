// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract WaveCycle {
    address public registry;
    address public vault;
    bytes32 public ecosystemId;
    address public token;
    uint256 public scopingDuration;
    uint256 public sprintDuration;

    constructor(
        address _registry,
        address _vault,
        bytes32 _ecosystemId,
        address _token,
        uint256 _scopingDuration,
        uint256 _sprintDuration
    ) {
        registry = _registry;
        vault = _vault;
        ecosystemId = _ecosystemId;
        token = _token;
        scopingDuration = _scopingDuration;
        sprintDuration = _sprintDuration;
    }
}
