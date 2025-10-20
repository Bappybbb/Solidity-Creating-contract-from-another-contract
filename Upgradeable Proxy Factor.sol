// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Proxy{
    address public  implementation;

    constructor(address _impl){
        implementation = _impl;
    }
}

contract ProxyFactor{
    Proxy[] public  proxies;  //index start count will be zero 

    function deployProxy(address impl)public {
        Proxy p = new Proxy( impl );
        proxies.push(p);
    }
}

//OpenZeppelin Upgradeable Proxy / UUPS