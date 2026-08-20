pragma solidity ^0.8.20;
contract TodoList {
    string[] private items;
    function addTask(string memory task) public { items.push(task); }
    function deleteTask(uint256 taskId) public {
        require(taskId < items.length, "Invalid index");
        items[taskId] = items[items.length - 1];
        items.pop();
    }
    function getTasks() public view returns (string[] memory) { return items; }
}
