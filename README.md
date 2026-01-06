# Voting System Smart Contract

This is a simple voting system smart contract written in Solidity.  
The contract allows users to vote for one of two candidates, while an administrator controls the voting status.

---

## Solidity Version

Compatible with Solidity versions **>=0.7.0 and <0.9.0**

---

## Administrator Logic

- The contract deployer is set as the **Administrator** in the constructor
- Only the Administrator can turn voting **On** or **Off**
- This is enforced using `require(msg.sender == Administrator)`

---

## Voting Logic

- Voting can only happen when the status is **On**
- Each address can vote **only once**
- A `HasVoted` mapping is used to track whether an address has already voted
- This prevents duplicate voting
- Only two candidate IDs are valid:
  - Candidate 1 → `1`
  - Candidate 2 → `2`

---

## Contract Functions

The contract has three main functions:

### 1. `Vote(uint candidateId)`

```solidity
function Vote(uint candidateId) public
```

- Allows a user to vote for a candidate
- Ensures voting is currently On
- Ensures the caller has not voted before
- Increments the vote count for the selected candidate

### 2. `ChangeStatus(VotingStatus newStatus)`

```solidity
function ChangeStatus(VotingStatus newStatus) public
```

- Can only be called by the Administrator
- Used to turn voting On or Off

### 3. `GetVotes()`
```solidity
function GetVotes() public view returns (string memory, uint, string memory, uint)
```

- Returns the vote count for both candidates
- Can be called by anyone

## Summary

- Only the Administrator controls the voting state
- Users can vote only once
- Voting is allowed only when enabled
