pragma solidity ^0.8.20;
contract Voting {
    struct Candidate { string name; uint256 votes; }
    Candidate[] private nominees;
    mapping(address => bool) public hasVoted;
    constructor(string[] memory candidateNames) {
        for (uint256 i = 0; i < candidateNames.length; i++) nominees.push(Candidate(candidateNames[i], 0));
    }
    function vote(uint256 candidateId) public {
        require(!hasVoted[msg.sender], "Already voted");
        require(candidateId < nominees.length, "Invalid candidate");
        hasVoted[msg.sender] = true;
        nominees[candidateId].votes++;
    }
    function getResults() public view returns (Candidate[] memory) { return nominees; }
}
