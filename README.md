# Uniswap v4 Flash Loan

**Repo created using template for writing Uniswap v4 Hooks 🦄**

### Get Started

This repo provides a contract for taking 0 fee flash loans from Uniswap v4 pool manager.
To implement flash loan in your contract you need to call `takeFlashLoan` and implement `executeFlashLoanCallback`, refer to `IFlashLoan` and `IFlashLoanCallbackInterface`.

### Requirements

```
foundryup
```

To set up the project, run the following commands in your terminal to install dependencies and run the tests:

```
forge install
forge test
```

### Additional Resources

- [Uniswap v4 docs](https://docs.uniswap.org/contracts/v4/overview)
- [v4-periphery](https://github.com/uniswap/v4-periphery)
- [v4-core](https://github.com/uniswap/v4-core)
- [v4-by-example](https://v4-by-example.org)
