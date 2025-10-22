// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {IPoolManager} from "@uniswap/v4-core/src/interfaces/IPoolManager.sol";
import {IUnlockCallback} from "@uniswap/v4-core/src/interfaces/callback/IUnlockCallback.sol";
import {CurrencyLibrary, Currency} from "@uniswap/v4-core/src/types/Currency.sol";
import {IFlashLoan} from "./IFlashLoan.sol";
import {IFlashLoanCallback} from "./IFlashLoanCallback.sol";

contract FlashLoan is IUnlockCallback, IFlashLoan {
    using CurrencyLibrary for Currency;

    struct FlashLoanParams {
        Currency currency;
        uint128 amount;
        address receiver;
    }

    IPoolManager poolManager;

    constructor(address _poolManager) {
        poolManager = IPoolManager(_poolManager);
    }

    modifier onlyPm() {
        require(msg.sender == address(poolManager), "Not Allowed");
        _;
    }

    function unlockCallback(bytes calldata data) external onlyPm returns (bytes memory) {
        FlashLoanParams memory param = abi.decode(data, (FlashLoanParams));
        poolManager.take(param.currency, param.receiver, param.amount);

        IFlashLoanCallback(param.receiver).executeFlashLoanCallback();

        poolManager.sync(param.currency);
        if (param.currency.isAddressZero()) {
            poolManager.settle{value: param.amount}();
        } else {
            param.currency.transfer(address(poolManager), param.amount);
            poolManager.settle();
        }
        return "";
    }

    function takeFlashLoan(address currency, uint128 amount, address receiver) external {
        Currency loanCurrency = Currency.wrap(currency);
        require(loanCurrency.balanceOf(address(poolManager)) >= amount, "Insufficient amount in PM");

        poolManager.unlock(abi.encode(currency, amount, receiver));
    }
}
