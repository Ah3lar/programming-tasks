pragma solidity ^0.8.20;
contract Subscription {
    address public admin;
    uint256 public subscriptionPrice;
    uint256 public constant PERIOD = 30 days;
    mapping(address => uint256) private expiresAt;
    constructor(uint256 initialPrice) { admin = msg.sender; subscriptionPrice = initialPrice; }
    modifier onlyAdmin() { require(msg.sender == admin, "Only admin"); _; }
    function subscribe() public payable {
        require(msg.value >= subscriptionPrice, "Insufficient payment");
        uint256 baseTime = expiresAt[msg.sender] > block.timestamp ? expiresAt[msg.sender] : block.timestamp;
        expiresAt[msg.sender] = baseTime + PERIOD;
        uint256 refund = msg.value - subscriptionPrice;
        if (refund > 0) payable(msg.sender).transfer(refund);
    }
    function isSubscriptionActive(address user) public view returns (bool) {
        return expiresAt[user] > block.timestamp;
    }
    function getSubscriptionEnd(address user) public view returns (uint256) { return expiresAt[user]; }
    function changePrice(uint256 newPrice) public onlyAdmin {
        require(newPrice > 0, "Invalid price");
        subscriptionPrice = newPrice;
    }
    receive() external payable {}
}
