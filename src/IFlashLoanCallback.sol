// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @notice Interface for the callback executed when an address receives the flash loan
/// payback must happen in the callback
interface IFlashLoanCallback {
    /// @notice Called by the FlashLoan contract on `receiver` when the takeFlashLoan is called
    function executeFlashLoanCallback() external;
}
