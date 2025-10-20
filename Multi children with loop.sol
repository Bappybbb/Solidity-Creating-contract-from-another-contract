 // SPDX-License-Identifier: MIT
 pragma solidity ^0.8.0;

 contract Child{
    uint public  index;

    constructor (uint _index) {
        index = _index;
    }
 }


 contract Parent{
    Child[] public  deployed;

    function createMultiple(uint n) public {
        for(uint  i = 0 ; i<n ; i++){
            Child c = new Child(i);
            deployed.push(c);
        }
    }
 }