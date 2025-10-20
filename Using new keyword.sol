// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;


contract Child{
    uint public  x;
    constructor (uint _x){
     x = _x ; 
    }
}


contract Parent{
    Child[] public  children;

    function createChild(uint _x) public {
        Child c = new Child(_x); //create new child contract
        children.push(c);   //Store contract addres
    }
}

/*key points:
new Child(_x) deploy a new contract
Each new contract gets a unique address
Parent can store reference in array