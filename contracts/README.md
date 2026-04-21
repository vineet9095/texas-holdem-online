# Contracts

Minimal Solidity sample (`MockLedger`) using **Hardhat**. Local toolchain only — no testnet, no real funds.

## What it does

- `record(uint256 id, uint256 amount, string memo)` — **write**, `onlyOwner`, emits `Recorded(id, author, amount, memo)`.
- `get(uint256 id)` — **view**, returns the stored `Entry { author, amount, memo, timestamp }`.
- Custom errors: `NotOwner`, `EntryExists`, `EntryNotFound`.

## Requirements

- Node.js >= 18
- npm

## Install, compile, test

```bash
cd contracts
npm install
npx hardhat compile
npx hardhat test
```

Expected output: **2 passing** — one happy-path (owner records + reads + event emitted), one revert (non-owner is rejected with `NotOwner`).

## Versions

- Solidity: `^0.8.24`
- Hardhat: `^2.22.0`
- `@nomicfoundation/hardhat-toolbox`: `^5.0.0`

## Layout

```
contracts/
  contracts/MockLedger.sol     # the contract
  test/MockLedger.test.js      # 2 tests (pass + revert)
  hardhat.config.js
  package.json
```

This folder is self-contained; it does **not** affect the root app's install or runtime.
