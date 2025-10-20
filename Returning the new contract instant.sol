// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

//new contract address can be returned to caller

contract Child{
    uint  public  val;
    constructor(uint _val) {
        val = _val;
    }
}


contract Parent{
    function createChild(uint _val) public  returns (address){
        Child c = new Child(_val);
        return  address(c);   //Return new contract address
    }
}