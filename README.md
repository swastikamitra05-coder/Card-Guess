# ♠️ Suit Prediction Game 🎮  
*A simple blockchain-based luck game built with Solidity.*

---

## 🧩 Project Description
Suit Prediction Game is a beginner-friendly Ethereum smart contract that lets players test their luck by predicting a card suit — **Hearts, Diamonds, Clubs, or Spades**.  
If the player’s prediction matches the randomly generated suit, they win **double their bet**!  

This project is designed to help new Solidity developers understand:
- How to write and deploy smart contracts
- How to handle Ether transactions
- The basics of pseudo-randomness in Solidity

---

## 🚀 What It Does
1. Players call the `play()` function and send a small bet (e.g., `0.01 ETH`).
2. The contract generates a **random suit** (for demo purposes, not cryptographically secure).
3. If the guessed suit matches the random result:
   - The player **wins double** their bet!
4. Otherwise, the bet is kept by the contract.
![Description](./ss101.png)

---

## ✨ Features
- 🃏 Four suits to choose from — **Hearts**, **Diamonds**, **Clubs**, **Spades**  
- 💰 Simple betting mechanism using Ether  
- 🧮 Randomized suit generation (demo version)  
- 👑 Owner-only controls to **fund** and **withdraw** from the contract  
- 🔍 View the total contract balance at any time  

---

## 🔗 Deployed Smart Contract
**Network:** Ethereum Testnet  
**Contract Address:** `https://celo-sepolia.blockscout.com/address/0x19Cd1943A4bAc2D0bdf9FF395D9Cc657492B061E`
