const { expect } = require("chai");

describe("HelloWorld", function () {
  it("Should return the correct message", async function () {
    const HelloWorld = await ethers.getContractFactory("HelloWorld");
    const hello = await HelloWorld.deploy("Hello, Blockchain!");
    await hello.deployed();

    expect(await hello.getMessage()).to.equal("Hello, Blockchain!");

    await hello.setMessage("Hi!");
    expect(await hello.getMessage()).to.equal("Hi!");
  });
});
