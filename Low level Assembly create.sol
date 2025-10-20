// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Child {
    uint public x;

    constructor(uint _x) {
        x = _x;
    }
}

contract Factory {
    event Deployed(address addr);

    function deployChild(uint _x, bytes memory bytecode) public returns (address addr) {
        // Append constructor argument (_x) to bytecode
        bytes memory code = abi.encodePacked(bytecode, abi.encode(_x));

        assembly {
            addr := create(0, add(code, 0x20), mload(code))
        }
        require(addr != address(0), "Deploy failed");

        emit Deployed(addr);
    }

    // Helper to get bytecode of the Child contract
    function getBytecode() public pure returns (bytes memory) {
        return type(Child).creationCode;
    }
}
