// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VotingSystem {

    address public owner;
    bool public votingOpen = true;

    struct Candidate {
        uint id;
        string name;
        uint voteCount;
    }

    uint public candidateCount;

    mapping(uint => Candidate) public candidates;
    mapping(address => bool) public hasVoted;
    mapping(address => bool) public allowedVoters;

    constructor() {
        owner = msg.sender;
    }

    // Only admin modifier
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner allowed");
        _;
    }

    // Add a candidate (only owner)
    function addCandidate(string memory name) public onlyOwner {
        candidateCount++;
        candidates[candidateCount] = Candidate(candidateCount, name, 0);
    }

    // Allow a voter (only owner)
    function allowVoter(address voter) public onlyOwner {
        allowedVoters[voter] = true;
    }

    // Vote function
    function vote(uint candidateId) public {
        require(votingOpen, "Voting is closed");
        require(allowedVoters[msg.sender], "You are not allowed to vote");
        require(!hasVoted[msg.sender], "You have already voted");
        require(candidateId > 0 && candidateId <= candidateCount, "Invalid candidate");

        hasVoted[msg.sender] = true;
        candidates[candidateId].voteCount++;
    }

    // Stop voting (only owner)
    function stopVoting() public onlyOwner {
        votingOpen = false;
    }

    // Get vote count
    function getVotes(uint candidateId) public view returns(uint) {
        return candidates[candidateId].voteCount;
    }
}