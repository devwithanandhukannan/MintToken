// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.5.0
pragma solidity ^0.8.27;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
// This gives basic token features:

//1. transfer tokens
//     Token മറ്റൊരാൾക്ക് അയക്കാൻ.
//     Amazon Example

// നിനക്ക് 500 Amazon Points ഉണ്ട്.

// നീ friend ന് 100 points അയക്കുന്നു.

// Anandhu → Rahul : 100 AMZ

// ഇതാണ് transfer().

//2.  check balance
// balanceOf(address)

// ഒരു user ന്റെ token balance നോക്കാൻ.

// 3.total supply
// ആകെ എത്ര tokens exist ചെയ്യുന്നു.
// Amazon മൊത്തം:

// 10,00,000 AMZ tokens

// created ചെയ്തിട്ടുണ്ട്.

// അതാണ് total supply.

//4. approve spending
// മറ്റൊരാൾക്ക് നിന്റെ tokens use ചെയ്യാൻ permission കൊടുക്കുന്നു
// Real Amazon Example

// Imagine:

// Amazon Prime auto-payment.

// നീ പറയുന്നത്:

// Amazon can use 100 AMZ from my wallet

// Permission only.

// Money എടുത്തിട്ടില്ല.

// 5. transferFrom
// transferFrom(from, to, amount)

// approve കൊടുത്ത ശേഷം actual transfer നടക്കും.

// Example

// You approved:

// Amazon can spend 100 AMZ

// Now Amazon deducts:

// 100 AMZ from Anandhu wallet

// for Prime subscription.

// That is transferFrom().
// Without this you would need to build token logic manually.
// approve + transferFrom Together
// Like UPI Autopay

// Step 1:

// Permission given

// Step 2:

// Amount automatically deducted

import {ERC20Burnable} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
// Adds burn feature.

// Users can destroy tokens.

// Example:

// burn(100)

// This removes 100 tokens permanently.

import {ERC20Permit} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";
// This allows approvals using signatures instead of gas transactions.

// Modern feature.

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

// Adds ownership system.

// Owner can:

// mint tokens
// control admin functions

// Includes:

// owner() Current admin ആരെന്ന് കാണിക്കും.
// onlyOwner
// transferOwnership()
contract OurToken is ERC20, ERC20Burnable, Ownable {
//     Our contract inherits features from:

// ERC20
// ERC20Burnable
// Ownable

// Inheritance = taking functionality from parent contracts.
    constructor(address initialOwner)
        ERC20("OurToken", "OTK")
        Ownable(initialOwner)
    {}
    // This will become the contract owner.

    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount); //New tokens create ചെയ്യുന്നു.
    }
//     Internal ERC20 function. 

// Creates new tokens and gives them to address.
}


// Amazon example ഉപയോഗിച്ച് വളരെ easy ആയി നോക്കാം.
// simpley nammk nammudethaya coins indakkam
// ---

// # Imagine This

// ## India = Blockchain

// Indiaയ്ക്ക് സ്വന്തം currency ഉണ്ട്:

// ```text id="vb8x91"
// Rupee
// ```

// ഇത് official money.

// Blockchain ൽ ഇതാണ് Coin.

// Example:

// * Ethereum
// * Bitcoin

// ---

// # Now Amazon Enters India

// Amazon എന്ത് ചെയ്യുന്നു?

// Example:

// ```text id="lm5q0v"
// Amazon Coins
// Amazon Reward Points
// Amazon Gift Balance
// ```

// ഇവ India യുടെ official currency അല്ല.

// പക്ഷേ India യുടെ ഉള്ളിൽ ഉപയോഗിക്കാം.

// ---

// # Blockchain ൽ Same Concept

// Ethereum blockchain ൽ:

// ```text id="v6pv5j"
// ETH = official money (Coin)
// ```

// പക്ഷേ ആരെങ്കിലും സ്വന്തം system ഉണ്ടാക്കാം:

// ```text id="4pml6s"
// OTK Token
// USDT Token
// Game Token
// ```

// ഇവ Ethereum ന്റെ മുകളിൽ പ്രവർത്തിക്കും.

// ഇവയാണ് Tokens.

// ---

// # Easy Visual

// ```text id="qlqun5"
// India
// │
// ├── Rupee  ← Coin
// │
// └── Amazon Points ← Token
// ```

// Same in blockchain:

// ```text id="1a6q26"
// Ethereum
// │
// ├── ETH ← Coin
// │
// └── OTK ← Token
// ```

// ---

// # Important Difference

// ## Rupee

// India government create ചെയ്യുന്നു.

// ---

// ## Amazon Points

// Amazon create ചെയ്യുന്നു.

// But India system use ചെയ്യുന്നു.

// ---

// # Same in Blockchain

// ## ETH

// Ethereum blockchain create ചെയ്യുന്നു.

// ---

// ## OTK Token

// You create ചെയ്യുന്നു using smart contract.

// But Ethereum blockchain use ചെയ്യുന്നു.

// ---

// # Why Token Useful?

// Amazon points എന്തിന്?

// * rewards
// * cashback
// * offers
// * shopping

// ---

// Blockchain tokens:

// * game rewards
// * app currency
// * voting
// * staking rewards
// * loyalty systems

// ---

// # Super Easy Final Line

// ## Coin

// Blockchain ന്റെ official currency.

// ## Token

// Blockchain ന്റെ ഉള്ളിൽ company/app ഉണ്ടാക്കുന്ന custom currency.




// Function	Amazon Meaning
// transfer	points send ചെയ്യൽ
// balanceOf	balance check
// totalSupply	total points
// approve	permission നൽകൽ
// transferFrom	approved payment deduct
// mint	new points create
// burn	points delete
// owner	admin
// onlyOwner	admin മാത്രം access