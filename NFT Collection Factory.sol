// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract NFTCollection{
    string public  name;
    string public  symbol;

    constructor(string memory _name ,string memory _symbol){
        name = _name;
        symbol = _symbol;
    }
}

contract NFTFactory{
    NFTCollection[] public  collections;

    function createCollection(string memory _name ,string memory _symbol)public {
        NFTCollection c = new NFTCollection(_name , _symbol);
        collections.push(c);   //Track deploy NFT collections
    }
}

//usecase:OpenSea / Rarible NFT factory