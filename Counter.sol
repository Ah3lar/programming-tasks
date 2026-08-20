pragma solidity ^0.8.20;
contract Counter {
    int256 private value;
    function increment() public { value += 1; }
    function decrement() public { value -= 1; }
    function getCounter() public view returns (int256) { return value; }
}
