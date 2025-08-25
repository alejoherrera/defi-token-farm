import { ethers } from "hardhat";

export default async ({ getNamedAccounts, deployments }) => {
  const { deploy } = deployments;
  const { deployer } = await getNamedAccounts();
  
  console.log("🚀 Deploying Token Farm contracts...");
  
  // 1. Deploy DAPP Token (reward token)
  const dappToken = await deploy("DappToken", {
    from: deployer,
    log: true,
    waitConfirmations: 1,
  });

  console.log(`📄 DappToken deployed to: ${dappToken.address}`);

  // 2. Deploy TokenFarm contract
  const tokenFarm = await deploy("TokenFarm", {
    from: deployer,
    args: [dappToken.address],
    log: true,
    waitConfirmations: 1,
  });

  console.log(`🏭 TokenFarm deployed to: ${tokenFarm.address}`);

  // 3. Transfer tokens to TokenFarm contract for rewards
  const dappTokenContract = await ethers.getContractAt("DappToken", dappToken.address);
  const tokenFarmContract = await ethers.getContractAt("TokenFarm", tokenFarm.address);

  // Transfer all DAPP tokens to the farm contract
  const totalSupply = await dappTokenContract.totalSupply();
  console.log(`💰 Transferring ${ethers.utils.formatEther(totalSupply)} DAPP tokens to TokenFarm...`);
  
  const transferTx = await dappTokenContract.transfer(tokenFarm.address, totalSupply);
  await transferTx.wait();

  console.log("✅ Token Farm deployment complete!");
  console.log(`📋 DappToken: ${dappToken.address}`);
  console.log(`📋 TokenFarm: ${tokenFarm.address}`);
};

// Tags for deployment
export const tags = ["TokenFarm", "DappToken"];