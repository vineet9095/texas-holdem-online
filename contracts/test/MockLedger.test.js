const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("MockLedger", function () {
  let ledger, owner, other;

  beforeEach(async function () {
    [owner, other] = await ethers.getSigners();
    const MockLedger = await ethers.getContractFactory("MockLedger");
    ledger = await MockLedger.deploy();
    await ledger.waitForDeployment();
  });

  it("pass: owner records an entry, event is emitted, and get() returns it", async function () {
    await expect(ledger.connect(owner).record(1, 100, "first entry"))
      .to.emit(ledger, "Recorded")
      .withArgs(1, owner.address, 100, "first entry");

    const entry = await ledger.get(1);
    expect(entry.author).to.equal(owner.address);
    expect(entry.amount).to.equal(100n);
    expect(entry.memo).to.equal("first entry");
    expect(await ledger.exists(1)).to.equal(true);
  });

  it("revert: non-owner cannot record (NotOwner custom error)", async function () {
    await expect(ledger.connect(other).record(2, 200, "nope"))
      .to.be.revertedWithCustomError(ledger, "NotOwner")
      .withArgs(other.address);

    expect(await ledger.exists(2)).to.equal(false);
  });
});
