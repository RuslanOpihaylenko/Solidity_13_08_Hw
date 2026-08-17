//SPDX-liense-Identifier: MIT
pragma solidity >=0.8.2 < 0.9.0;

contract ProductList{

    struct Product{
        string name;
        string description;
        uint price;
        address account;
        uint timestamp;
        string imageUrl;
    }

    Product[] private products;

    event ProductCreated(uint indexed id, string name, address indexed account, 
    uint timestamp);

    function create_product(string calldata _name, string calldata _description,
    uint _price, string calldata _imageUrl) external {
        products.push(
            Product({
                name: _name,
                description: _description,
                price: _price,
                account: msg.sender,
                timestamp: block.timestamp,
                imageUrl: _imageUrl
            })
        );

        emit ProductCreated(
            products.length - 1,
            _name,
            msg.sender,
            block.timestamp
        );
    } 

    function get_products() external view returns(Product[] memory){
        return products;
    }
}