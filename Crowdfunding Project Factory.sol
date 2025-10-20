// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Project{
    address public  creator;

    constructor(address _creator){
        creator = _creator;
    } 
}

contract ProjectFactory{
    Project[] public  projects;

    function createProject() public {
        Project p =  new Project(msg.sender); // Deploy new projects
        projects.push(p);    //Track deployed project
    }
}

//usecase: Kickstarter / DAO funding platfroms