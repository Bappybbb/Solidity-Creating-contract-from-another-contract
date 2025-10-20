// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Vault{
    address public  token;

    constructor(address _token) {
        token = _token;
    }
}

contract ValutFactory{
    Vault[] public  vaultes;

function createvalut(address _token) public {
    Vault v = new Vault(_token);    //create vault for token
    vaultes.push(v);            // Track deployed vaultes
}
}

//usecase: Yearn / Harvest vault deployment