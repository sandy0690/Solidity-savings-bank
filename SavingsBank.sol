pragma solidity >=0.5.0 <0.6.0;

contract PersonalSavingsBank {

    address public owner;

    constructor() public {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner allowed");
        _;
    }

    function deposit() public payable {
        require(msg.value > 0, "Deposit must be greater than zero");
    }

    function getBalance() public view returns (uint) {
        return address(this).balance;
    }

    function withdraw(uint amount) public onlyOwner {

        require(amount <= address(this).balance, "Insufficient balance");

        address payable recipient = address(uint160(owner));

        recipient.transfer(amount);
    }

    function() external payable {
    }
}