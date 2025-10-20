// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

//parent contract can store referance and interact

contract Child{
     uint public  data;

     function setData(uint _d) public {
        data = _d;
     }
}

contract Parent{
    Child[] public  deployed;

    function deployedAndSet(uint _d) public {
        Child c = new Child();
        c.setData(_d);
        deployed.push(c);
    }
}

key advantages:
Factory / Parent contract can manage multiple child contracts

/* Ueful for:
DeFi --> Multiple Pool contract
NFTs --> deploying indivisual NFT collections
DAO --> Crowdfunding -->Each project as seperate contract

create 2 --> Predictable addresses for proxies and upgreadeable contracts
