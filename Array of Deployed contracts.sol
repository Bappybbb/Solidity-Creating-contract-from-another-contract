// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Child{
    uint public  value;
    constructor(uint _v){
        value = _v;
    }
}

contract Parent{
    Child[] public  deployed;
    function createChild(uint _v) public {
        Child c = new Child(_v) ; 
        deployed.push(c);    // keep track of all children
    }
}