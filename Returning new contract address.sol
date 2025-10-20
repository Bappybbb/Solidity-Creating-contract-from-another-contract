// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Child{
    uint public  val;
    constructor(uint _val){
        val = _val;
    }
}

contract Parent{
    function crerateChild(uint _val)public  returns (address){
        Child c = new Child(_val);
        return  address(c); // return new contract address
            }
}