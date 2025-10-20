// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract Child{
    uint public x;
    constructor(uint _x){
        x = _x;
    }
}

contract Factory2{
    event Deployed(address addr);

    function deployChild (bytes32 salt, uint _x) public  returns (address addr){
        bytes memory bytecode = type(Child).creationCode;
        bytecode = abi.encodePacked(bytecode , abi.encode(_x));

        assembly{
            addr := create2(0 , add(bytecode , 0x20) , mload(bytecode) , salt)
        }
        require(addr != address(0) , "Deploy failed");
        emit  Deployed(addr);
    }
}
//here example salt and  _x parameter like this
//deployChild("0x1111111111111111111111111111111111111111111111111111111111111111", 55)
