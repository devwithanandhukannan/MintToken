// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "./OurToken.sol";

contract MintTracker {

    OurToken public token;

    uint256 public totalMintClicks;

    uint256 public constant MINT_AMOUNT = 10 ** 18;

    mapping(address => uint256) public userMintCount;

    address[] public minters;

    mapping(address => bool) private alreadyMinted;

    event Minted(
        address indexed user,
        uint256 amount,
        uint256 totalUserMints
    );

    constructor(address tokenAddress) {
        token = OurToken(tokenAddress);
    }

    function mintByButton() public {

        token.mint(msg.sender, MINT_AMOUNT);

        totalMintClicks++;

        userMintCount[msg.sender]++;

        if (!alreadyMinted[msg.sender]) {
            alreadyMinted[msg.sender] = true;
            minters.push(msg.sender);
        }

        emit Minted(
            msg.sender,
            MINT_AMOUNT,
            userMintCount[msg.sender]
        );
    }

    function getAllMinters()
        public
        view
        returns(address[] memory)
    {
        return minters;
    }
}