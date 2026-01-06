// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.7.0 <0.9.0;

contract VotingSystem {
    // Candidate IDs:
    // Candidate 1 → 1
    // Candidate 2 → 2

    address private Administrator;
    enum VotingStatus {
        Off,
        On
    }
    VotingStatus public CurrentStatus;
    uint private Votes_1;
    uint private Votes_2;
    constructor() {
        Administrator = msg.sender;
        CurrentStatus = VotingStatus.Off;
    }
    mapping(address => bool) private HasVoted;
    function Vote(uint candidateId) public {
        require(CurrentStatus == VotingStatus.On, "Voting is currently off.");
        require(!HasVoted[msg.sender], "You can only vote once.");
        require(candidateId == 1 || candidateId == 2, "Invalid Candidate ID.");
        if (candidateId == 1) Votes_1++;
        else Votes_2++;
        HasVoted[msg.sender] = true;
    }
    function ChangeStatus(VotingStatus newStatus) public {
        require(
            msg.sender == Administrator,
            "Only Administrator can change status."
        );
        CurrentStatus = newStatus;
    }
    function GetVotes()
        public
        view
        returns (string memory, uint, string memory, uint)
    {
        return ("Candidate 1 - ", Votes_1, "Candidate 2 - ", Votes_2);
    }
}