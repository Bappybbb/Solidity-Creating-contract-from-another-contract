// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Child{
    uint public  val;
    address public  owner;

    constructor()payable {
        owner = msg.sender;
        val = msg.value;
    }
}

contract  Parent{
    Child[] public  children;

    function createChild() public  payable {
        Child c  = (new Child) {value:msg.value} () ; //Send ether during creation
        children.push(c);
    }
}