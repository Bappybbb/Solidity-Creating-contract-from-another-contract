// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

 contract Child{
    uint public  x;
    constructor(uint _x){
        x = _x;
    }
 }

 contract parent{
    Child[] public  children;

    function createChild(uint _x) public {
       Child c = new Child(_x);
        children.push(c);
    }
 }