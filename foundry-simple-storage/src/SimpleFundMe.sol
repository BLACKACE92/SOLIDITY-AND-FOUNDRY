// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract FundMe {
    address owner;
    mapping(address => uint) public contributions;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "not the owner");
        _;
    }

    function fundme(uint _amount, address _owner) external payable {
        require(msg.value >= 1 wei, "insufffecient balance");
        contributions[msg.sender] += msg.value;
    }

    function withdraw(uint _amount) public payable onlyOwner {
        require(address(this).balance >= _amount, "insufffecient balance");
        payable(owner).transfer(_amount);
    }

    function getBalance() public view returns (uint) {
        return (address(this).balance);
    }
}
