pragma solidity ^0.8.20;
contract ProductStore {
    struct Product { string name; uint256 price; bool available; }
    Product[] private items;
    function addProduct(string memory name, uint256 price) public {
        require(bytes(name).length > 0 && price > 0, "Invalid product");
        items.push(Product(name, price, true));
    }
    function buyProduct(uint256 itemId) public payable {
        require(itemId < items.length, "Invalid index");
        require(items[itemId].available, "Unavailable");
        require(msg.value >= items[itemId].price, "Insufficient payment");
        items[itemId].available = false;
        uint256 refund = msg.value - items[itemId].price;
        if (refund > 0) payable(msg.sender).transfer(refund);
    }
    function getProducts() public view returns (Product[] memory) { return items; }
    receive() external payable {}
}
