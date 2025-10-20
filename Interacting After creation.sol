// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Child {
    uint public data;

    function setData(uint _d) public {
        data = _d;
    }
}

contract Parent {
    Child[] public deployed;

    // Deploys a new Child contract, sets its data, and stores it in the array
    function deployAndSet(uint _d) public {
        Child c = new Child();
        c.setData(_d);
        deployed.push(c);
    }
}


//create new differnt address