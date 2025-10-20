// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract Child{
    uint public  x;
    function setX(uint _x) public {
        x = _x;
    }
}



contract Parent{
    Child public  lastChild;

    function createAndCall(uint _x)public {
        Child c = new Child();
        c.setX(_x);      //call immediately
        lastChild = c ;   //store reference
    }
}









