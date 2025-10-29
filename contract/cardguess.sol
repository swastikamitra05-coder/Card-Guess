
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SuitPredictionGame {
    enum Suit { Hearts, Diamonds, Clubs, Spades }

    address public owner;
    uint256 public minBet = 0.01 ether;

    constructor() payable {
        owner = msg.sender;
    }

    receive() external payable {}
    fallback() external payable {}

    function play(Suit _guess) public payable {
        require(msg.value >= minBet, "Minimum bet is 0.01 ETH");

        // Use blockhash for pseudo-randomness (not secure, but deployable)
        uint256 random = uint256(
            keccak256(abi.encodePacked(block.timestamp, msg.sender, blockhash(block.number - 1)))
        ) % 4;

        Suit result = Suit(random);

        if (result == _guess) {
            uint256 prize = msg.value * 2;
            require(address(this).balance >= prize, "Not enough funds in contract");
            payable(msg.sender).transfer(prize);
        }
    }

    function fundContract() public payable onlyOwner {}

    function withdraw(uint256 _amount) public onlyOwner {
        payable(owner).transfer(_amount);
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this");
        _;
    }
}
