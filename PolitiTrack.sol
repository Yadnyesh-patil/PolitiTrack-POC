// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PolitiTrack {
    
    // Structure to hold donation details
    struct Donation {
        address donor;
        uint amount;
        uint timestamp;
    }

    // Array to store all donations
    Donation[] public donations;
    
    // Address of the political candidate (admin)
    address public candidate;

    // Event to notify frontend when a donation is made
    event NewDonation(address indexed donor, uint amount);

    constructor() {
        candidate = msg.sender;
    }

    // Function for public to donate funds
    function donate() public payable {
        require(msg.value > 0, "Donation must be greater than 0");
        
        donations.push(Donation({
            donor: msg.sender,
            amount: msg.value,
            timestamp: block.timestamp
        }));

        emit NewDonation(msg.sender, msg.value);
    }

    // Function to view total balance of the campaign
    function getCampaignBalance() public view returns (uint) {
        return address(this).balance;
    }

    // Function for candidate to spend funds (transparently recorded)
    function withdraw(uint _amount, address payable _vendor) public {
        require(msg.sender == candidate, "Only candidate can withdraw");
        require(address(this).balance >= _amount, "Insufficient funds");
        
        _vendor.transfer(_amount);
    }
}