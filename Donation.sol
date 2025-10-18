// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Donation {
    address public owner;
    uint public totalDonations;
    uint public minimumDonation;

    mapping(address => uint) public donations;

    constructor(uint _minimumDonation) {
        require(_minimumDonation > 0, "Minimum donation must be greater than 0");
        owner = msg.sender;
        minimumDonation = _minimumDonation;
    }

    function donate() external payable {
        require(msg.value >= minimumDonation, "Donation below minimum amount");
        donations[msg.sender] += msg.value;
        totalDonations += msg.value;
    }

    function withdraw() external {
        require(msg.sender == owner, "Only owner can withdraw");
        uint balance = address(this).balance;
        require(balance > 0, "No funds to withdraw");
        payable(owner).transfer(balance);
    }

    function getBalance() external view returns (uint) {
        return address(this).balance;
    }
}
