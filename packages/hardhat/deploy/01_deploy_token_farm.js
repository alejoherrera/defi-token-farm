const { ethers } = require("hardhat");

module.exports = async ({ getNamedAccounts, deployments }) => {
  const { deploy } = deployments;
  const { deployer } = await getNamedAccounts();

  console.log("🚀 Deploying Token Farm contracts...");

  // 1. Deploy DAPP Token (recompensas)
  const dappToken = await deploy("DappToken", {
    from: deployer,
    args: [deployer], // initialOwner
    log: true,
    autoMine: true,
  });

  // 2. Deploy LP Token (para staking)
  const lpToken = await deploy("LPToken", {
    from: deployer,
    args: [deployer], // initialOwner
    log: true,
    autoMine: true,
  });

  // 3. Deploy Token Farm
  const tokenFarm = await deploy("TokenFarm", {
    from: deployer,
    args: [dappToken.address, lpToken.address],
    log: true,
    autoMine: true,
  });

  console.log("📋 Contract addresses:");
  console.log("DAPP Token:", dappToken.address);
  console.log("LP Token:", lpToken.address);
  console.log("Token Farm:", tokenFarm.address);

  // 4. Setup: Transfer ownership of DAPP token to TokenFarm so it can mint rewards
  const dappTokenContract = await ethers.getContractAt("DappToken", dappToken.address);
  await dappTokenContract.transferOwnership(tokenFarm.address);
  console.log("✅ DAPP Token ownership transferred to TokenFarm");

  // 5. Mint some LP tokens to deployer for testing
  const lpTokenContract = await ethers.getContractAt("LPToken", lpToken.address);
  const testAmount = ethers.parseEther("10000"); // 10,000 LP tokens
  await lpTokenContract.mint(deployer, testAmount);
  console.log("💰 Minted 10,000 LP tokens to deployer for testing");
};

module.exports.tags = ["TokenFarm"];