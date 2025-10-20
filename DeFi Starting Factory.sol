// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;


contract Strategy{
    address public  owner;

    constructor(address _owner){
        owner = _owner;
    }
}

contract StrategyFactor{
    Strategy[] public  strategies;

    function deployStrategy() public {
        Strategy s = new Strategy(msg.sender);  //Creator is owner
        strategies.push(s);
    }
}

//usecase: Yearn / Harvest Finance strategies