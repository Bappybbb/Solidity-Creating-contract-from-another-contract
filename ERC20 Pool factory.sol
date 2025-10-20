// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface  IERC20Pool {
    function initialize(address token) external ;
}

contract Pool{
    address public  token;
    function initialize(address _token)public {
        token = _token;
    }
}

contract PoolFactory{
    Pool[] public  pools;
    function createPool(address token) public {
        Pool p =new Pool();
        p.initialize(token);   //Initialize token
        pools.push(p);    //Track deployed pools
    }
}

//usecase: Compound / Aave pool deployment