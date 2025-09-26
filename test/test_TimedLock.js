const { expect } = require("chai");

describe("TimedLock", function () {
  it("locks and releases after time", async function () {
    const [owner, beneficiary] = await ethers.getSigners();
    const TimedLock = await ethers.getContractFactory("TimedLock");

    const latest = (await ethers.provider.getBlock('latest')).timestamp;
    const release = latest + 60;

    const lock = await TimedLock.deploy(beneficiary.address, release, { value: ethers.utils.parseEther("1") });
    await lock.deployed();

    await expect(lock.release()).to.be.revertedWith("TimedLock: not yet");

    // increase time and mine
    await ethers.provider.send("evm_increaseTime", [61]);
    await ethers.provider.send("evm_mine", []);

    await lock.release();
    expect(await ethers.provider.getBalance(lock.address)).to.equal(0);
  });
});
