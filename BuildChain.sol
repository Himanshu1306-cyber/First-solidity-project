// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BuildChain {
    address public admin;

    struct Material {
        string name;
        uint quantity;
        string photoHash; // Photo ka link
        uint timestamp;
    }

    mapping(uint => Material[]) public projectLogs;

    constructor() {
        admin = msg.sender;
    }

    // Material log add karne ka function
    function addMaterial(uint _projectId, string memory _name, uint _qty, string memory _photo) public {
        projectLogs[_projectId].push(Material(_name, _qty, _photo, block.timestamp));
    }

    // Logs fetch karne ka function
    function getProjectLogs(uint _projectId) public view returns (Material[] memory) {
        return projectLogs[_projectId];
    }
}