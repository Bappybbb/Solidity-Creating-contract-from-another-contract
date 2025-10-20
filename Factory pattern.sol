// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Child{
    uint public  id;
    constructor(uint _id){
        id = _id ;
    }
}

contract Factory{
    mapping (uint => Child)public  children;

    function create(uint _id) public {
        Child c = new Child(_id);
        children[_id] = c ;          //Store by id
    }
}