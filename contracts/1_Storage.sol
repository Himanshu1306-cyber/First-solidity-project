// SPDX-License-Identifier: MIT
    pragma solidity ^0.8.30;

    contract Ballot {
        struct Proposal {
            string name;
            address creator;
            uint yesCount;
            uint noCount;
            bool active;
        }

        mapping(uint256 => mapping(address => bool)) public hasVoted;

        Proposal[] public proposals;

        modifier validProposalId(uint256 _proposalId) {
            require(_proposalId < proposals.length, "Invalid proposal ID");
            _;
        }

        function createProposal(string memory _name) public {
            Proposal memory newProposal = Proposal({name: _name, creator: msg.sender, yesCount: 0, noCount: 0, active: true});
            proposals.push(newProposal);
        }
        
        function getProposal(uint _proposalId) public view validProposalId(_proposalId)
            returns (
                string memory name,
                address creator,
                uint yes,
                uint no,
                bool active
            )
        {
            Proposal memory p = proposals[_proposalId];
            return (p.name, p.creator, p.yesCount, p.noCount, p.active);
        }

        function getTotalProposals() public view returns (uint) {
            return proposals.length;
        }

        function vote(uint _proposalId, bool _vote) public validProposalId(_proposalId) {
            Proposal storage p = proposals[_proposalId];
            require(p.active, "Voting closed for this proposal");
            require(!hasVoted[_proposalId][msg.sender], "You already voted");

            hasVoted[_proposalId][msg.sender] = true;

            if (_vote) {
                p.yesCount++;
            } else {
                p.noCount++;
            }
        }

        function closeProposal(uint _proposalId) public validProposalId(_proposalId) {
            Proposal storage p = proposals[_proposalId];
            require(p.creator == msg.sender, "Only the proposal creator can close it");
            require(p.active, "Already closed");
            p.active = false;
        }

        function getResult(uint _proposalId) public view validProposalId(_proposalId) returns (string memory) {
            Proposal memory p = proposals[_proposalId];

            if (p.yesCount > p.noCount) return "Yes wins!";
            else if (p.noCount > p.yesCount) return "No wins!";
            else return "It's a tie!";
        }
    }