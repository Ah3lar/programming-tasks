pragma solidity ^0.8.20;
contract ProjectFunding {
    struct Project {
        address proposer;
        string description;
        uint256 requiredAmount;
        uint256 votes;
        uint256 receivedAmount;
        bool funded;
    }
    Project[] private projectList;
    mapping(uint256 => mapping(address => bool)) public hasVoted;

    function proposeProject(string memory description, uint256 requiredAmount) public {
        require(bytes(description).length > 0 && requiredAmount > 0, "Invalid project");
        projectList.push(Project(msg.sender, description, requiredAmount, 0, 0, false));
    }

    function voteForProject(uint256 projectId) public {
        require(projectId < projectList.length, "Invalid project");
        require(!hasVoted[projectId][msg.sender], "Already voted");
        hasVoted[projectId][msg.sender] = true;
        projectList[projectId].votes++;
    }

    function fundProject(uint256 projectId) public payable {
        require(projectId < projectList.length, "Invalid project");
        require(msg.value > 0 && !projectList[projectId].funded, "Invalid funding");
        projectList[projectId].receivedAmount += msg.value;
        if (projectList[projectId].receivedAmount >= projectList[projectId].requiredAmount) {
            projectList[projectId].funded = true;
            payable(projectList[projectId].proposer).transfer(projectList[projectId].receivedAmount);
            projectList[projectId].receivedAmount = 0;
        }
    }

    function getWinner() public view returns (uint256 projectId, uint256 votes) {
        require(projectList.length > 0, "No projects");
        projectId = 0; votes = projectList[0].votes;
        for (uint256 i = 1; i < projectList.length; i++) {
            if (projectList[i].votes > votes) { projectId = i; votes = projectList[i].votes; }
        }
    }

    function getProjects() public view returns (Project[] memory) { return projectList; }
    receive() external payable {}
}
