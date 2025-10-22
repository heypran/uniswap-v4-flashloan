// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @notice Interface for the callback executed when an address receives the flash loan
/// payback must happen in the callback
interface IFlashLoan {
    /// @notice Called on the FlashLoan contract
    function takeFlashLoan(address currency, uint128 amount, address receiver) external;
}
