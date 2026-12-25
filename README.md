# Solidity-savings-bank

## Description
Personal Savings Bank is a simple Ethereum smart contract written in Solidity. It allows users to deposit ETH into the contract, check its balance, and allows only the contract owner to withdraw ETH.

## Features

- **Owner:** The address of the person who deploys the contract is stored as the owner.
- **Deposit:** Users can deposit ETH into the contract using the `deposit()` function.
- **Get Balance:** The `getBalance()` function returns the total ETH balance held by the contract.
- **Withdraw:** The owner can withdraw ETH using the `withdraw(uint amount)` function.
- **Access Control:** The `onlyOwner` modifier ensures that only the contract owner can withdraw funds.
- **Balance Check:** The `require()` statement prevents withdrawals greater than the available contract balance.

## Technology Used
- Solidity 0.5.x
- Ethereum
- Remix IDE

## How to Deploy
1. Open [Remix IDE](https://remix.ethereum.org/).
2. Create a file named `PersonalSavingsBank.sol`.
3. Paste the Solidity contract code.
4. Select compiler version `0.5.17`.
5. Compile the contract.
6. Deploy it using Remix VM.

## How to Use
1. Deploy the contract. The deployer's address becomes the owner.
2. Call `deposit()` and send some ETH.
3. Call `getBalance()` to check the contract balance.
4. Call `withdraw(uint amount)` to withdraw ETH. Only the owner can perform this operation.

**Note:** All ETH amounts passed to the contract are measured in wei. 1 ETH = 10¹⁸ wei.

## Author
Sandarbh Mishra
