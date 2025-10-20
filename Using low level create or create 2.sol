// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

//by solidity assembly we can create contract

//create -> deploy ata arbitrary address (EVM chooses)
//create 2 -> deterministic address(hash-based)

contract Factory{
    event Deployed(address addr);

    function deploy(bytes memory bytecode) public  returns (address addr){
        assembly{
            addr:= create(0, add(bytecode , 0x20), mload(bytecode))
            //create(value , codePtr, codeSize
        }
         require(addr != address(0) , "Deployed failed");
    }
}