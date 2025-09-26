# TimedLock — Simple Solidity Contract

This folder contains `TimedLock.sol` and a minimal Hardhat project to compile and run tests.

## Files
- `contracts/TimedLock.sol` — Solidity source
- `test/test_timedlock.js` — basic tests using Hardhat + Ethers
- `hardhat.config.js`, `package.json` — project config
- `.github/workflows/ci.yml` — GitHub Actions CI to compile & test

## Requirements
- Node.js 18+ and npm
- (Optional) an editor with Solidity support (VSCode + Solidity extension)

## Quick start (local)
```bash
cd TimedLock
npm install
# compile
npm run compile
# run tests
npm test
```

## Run specific test
```bash
npx hardhat test test/test_timedlock.js
```

## Notes
- These contracts are intentionally minimal for learning purposes.
- For production-ready contracts, add access control, input validation and audits.
- You can also open the `.sol` file in Remix (https://remix.ethereum.org/) and deploy to a local or test network.

License: MIT
