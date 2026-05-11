import { useState } from "react";
import { ethers } from "ethers";
import "./App.css";

function App() {
  const tokenAddress = "0x28333832f5574c0d3E27a6515c401A557451DCdf";
  const mintTrackerAddress = "0xccB1d48A68a0A447A039528b63D853eddf85B850";

  const [wallet, setWallet] = useState("Not Connected");
  const [balance, setBalance] = useState("0");
  const [mintCount, setMintCount] = useState("0");
  const [totalClicks, setTotalClicks] = useState("0");
  const [loading, setLoading] = useState(false);

  const tokenAbi = [
    "function balanceOf(address) view returns (uint256)",
    "function decimals() view returns (uint8)"
  ];

  const mintTrackerAbi = [
    "function mintByButton()",
    "function totalMintClicks() view returns(uint256)",
    "function userMintCount(address) view returns(uint256)"
  ];

  const connectWallet = async () => {
    const provider = new ethers.BrowserProvider(window.ethereum);
    await provider.send("eth_requestAccounts", []);
    const signer = await provider.getSigner();
    const address = await signer.getAddress();

    const token = new ethers.Contract(tokenAddress, tokenAbi, provider);
    const mintTracker = new ethers.Contract(mintTrackerAddress, mintTrackerAbi, signer);

    setWallet(address);

    await loadData(token, mintTracker, address);
  };

  const mintToken = async () => {
    try {
      setLoading(true);

      const provider = new ethers.BrowserProvider(window.ethereum);
      const signer = await provider.getSigner();

      const mintTracker = new ethers.Contract(
        mintTrackerAddress,
        mintTrackerAbi,
        signer
      );

      const tx = await mintTracker.mintByButton();
      await tx.wait();

      await connectWallet();
    } catch (err) {
      alert(err?.shortMessage || "Mint Failed");
    } finally {
      setLoading(false);
    }
  };

  const loadData = async (token, mintTracker, userAddress) => {
    const bal = await token.balanceOf(userAddress);
    const dec = await token.decimals();

    setBalance(ethers.formatUnits(bal, dec));

    const mc = await mintTracker.userMintCount(userAddress);
    const tc = await mintTracker.totalMintClicks();

    setMintCount(mc.toString());
    setTotalClicks(tc.toString());
  };

  return (
    <div className="bg">
      <div className="coin"></div>

      <div className="card">
        <h1>⚡ OurToken Mint</h1>

        <p className="wallet">{wallet}</p>

        <button onClick={connectWallet}>Connect Wallet</button>
        <button onClick={mintToken} disabled={loading}>
          {loading ? "Minting..." : "Mint Token"}
        </button>

        <div className="stats">
          <p>Balance: <span>{balance}</span></p>
          <p>My Mints: <span>{mintCount}</span></p>
          <p>Total Clicks: <span>{totalClicks}</span></p>
        </div>
      </div>
    </div>
  );
}

export default App;