// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Simple Bank Contract
/// @author GPT-5
/// @notice This contract allows users to deposit and withdraw Ether
/// @dev All function calls are currently implemented without side effects
contract SimpleBank {
    // Mapping of address to balance
    mapping(address => uint256) private balances;

    // Event for deposit logging
    event Deposit(address indexed account, uint256 amount);

    // Event for withdrawal logging
    event Withdraw(address indexed account, uint256 amount);

    /// @notice Deposit Ether into your bank account
    function deposit() external payable {
        require(msg.value > 0, "Deposit amount must be greater than zero");
        balances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    /// @notice Withdraw Ether from your bank account
    /// @param amount The amount of Ether (in wei) to withdraw
    function withdraw(uint256 amount) external {
        require(amount > 0, "Withdraw amount must be greater than zero");
        require(balances[msg.sender] >= amount, "Insufficient balance");
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
        emit Withdraw(msg.sender, amount);
    }

    /// @notice Get your current balance
    /// @return The account balance in wei
    function getBalance() external view returns (uint256) {
        return balances[msg.sender];
    }
}
