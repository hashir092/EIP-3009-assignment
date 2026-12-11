// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract EIP3009 {

    mapping(address => uint) public balances;

    mapping(bytes32 => bool) public usedNonces;

    function transferWithAuthorization(
        address from,
        address to,
        uint amount,
        bytes32 nonce,
        uint8 v,
        bytes32 r,
        bytes32 s
    ) public {

        require(!usedNonces[nonce], "Nonce already used");

        bytes32 hash = keccak256(
            abi.encodePacked(
                "\x19Ethereum Signed Message:\n",
                "Transfer",
                from,
                to,
                amount,
                nonce
            )
        );

        address signer = ecrecover(hash, v, r, s);

        require(signer == from, "Invalid signature");
        require(balances[from] >= amount, "Insufficient balance");

        usedNonces[nonce] = true;

        balances[from] -= amount;
        balances[to] += amount;
    }
}

// EIP-3009 – Transfer With Authorization
// EIP-3009 Ethereum standard hai jo users ko gas fees pay kiye baghair token transfer authorize karne deta hai.

// Ismein user apni private key se transfer authorization sign karta hai aur koi bhirelayer us transaction ko submit kar sakta hai