// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VotingSystem {
    address public owner;
    bool public votingOpen;
    uint256 public candidateCount;

    struct Candidate {
        uint256 id;
        string name;
        uint256 voteCount;
    }

    mapping(uint256 => Candidate) public candidates;
    mapping(address => bool) public allowedVoters;
    mapping(address => bool) public hasVoted;

    modifier onlyOwner() {
        require(msg.sender == owner, "Only the owner can perform this action");
        _;
    }

    constructor() {
        owner = msg.sender;
        votingOpen = true;
        candidateCount = 0;
    }

    function addCandidate(string memory name) public onlyOwner {
        candidateCount++;
        candidates[candidateCount] = Candidate(candidateCount, name, 0);
    }

    function allowVoter(address voter) public onlyOwner {
        allowedVoters[voter] = true;
    }

    function vote(uint256 candidateId) public {
        require(votingOpen, "Voting is closed");
        require(allowedVoters[msg.sender], "You are not allowed to vote");
        require(!hasVoted[msg.sender], "You have already voted");
        require(candidateId > 0 && candidateId <= candidateCount, "Invalid candidate");

        hasVoted[msg.sender] = true;
        candidates[candidateId].voteCount++;
    }

    function stopVoting() public onlyOwner {
        votingOpen = false;
    }

    function getVotes(uint256 candidateId) public view returns (uint256) {
        return candidates[candidateId].voteCount;
    }
}