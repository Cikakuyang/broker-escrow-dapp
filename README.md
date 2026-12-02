# broker-escrow-dapp# 🤝 Broker Escrow dApp (Automated Milestone & Commission Settlement)

A decentralized, trust-minimized escrow application built for **B2B service deals, partnerships, and high-ticket Real World Asset (RWA) transactions** (e.g., commodities, automotive, and agency brokerage) with automated 95% seller payouts and 5% broker commission splitting.

---

## 💡 Business Problem & Solution

### The Problem
In traditional B2B brokerage and cross-border/high-ticket deals:
1. **Trust Friction:** Buyers hesitate to send upfront payments without delivery guarantees, while sellers/vendors hesitate to start work without proof of locked funds.
2. **Manual Commission Chasing:** Brokers and deal-makers often face delays or disputes when collecting their finder's fees after closing a deal.

### The Solution
**Broker Escrow dApp** automates payment security and commission distribution using a Solidity smart contract:
* **Trustless Vault Locking:** Buyers lock funds directly into the smart contract vault before work or delivery begins.
* **Milestone-Based Settlement:** Supports structured stage releases (30% Down Payment & 70% Final Settlement) upon delivery confirmation.
* **Automated 95% / 5% Split:** Whenever funds are released, the smart contract automatically splits the payout—**95% directly to the Seller** and **5% commission to the Broker's wallet**—eliminating manual invoicing.
* **Buyer Protection (Refund):** If a deal is cancelled before completion, remaining locked funds can be refunded 100% back to the buyer without commission deductions.

---

## 🔗 Live Proof of Work (Testnet Deployment & Demo)

* **Network:** Ethereum Sepolia Testnet
* **Contract Address:** `0x2fac625d25c5F138E765a4C22CBD13DA32C1c578`
* **Block Explorer:** [View Verified Contract on Sepolia Etherscan](https://sepolia.etherscan.io/address/0x2fac625d25c5F138E765a4C22CBD13DA32C1c578)
* **Demo Video:** [Watch 15-Second Live Demo](https://drive.google.com/file/d/1N2NTGanCMG9weUZPml-ozgARpqMeO0P6/view?usp=sharing)

---

## 🛠️ Tech Stack

* **Smart Contract:** Solidity (`^0.8.20`) with Reentrancy protection
* **Frontend:** HTML5, CSS3 (Dark Glassmorphism UI), Vanilla JavaScript
* **Web3 Integration:** Ethers.js (`v6.10.0`) + MetaMask Wallet Connection
* **Development & Testing:** Remix IDE, Anti-Gravity IDE

---

## ⚙️ User Flow

1. **Connect Wallet:** Buyer/Broker connects MetaMask on the **Sepolia Testnet**.
2. **Deposit & Lock Funds:** Buyer deposits ETH into the escrow vault (`Funded` state).
3. **Release Funds:** Upon milestone/deal completion, triggering release automatically sends **95% to Seller** and **5% commission to Broker**.
4. **Cancel & Refund:** If cancelled prior to settlement, locked funds return 100% to the Buyer.

---

## 🚀 Running Locally

1. Clone this repository:
   ```bash
   git clone [https://github.com/Cikakuyang/broker-escrow-dapp.git](https://github.com/Cikakuyang/broker-escrow-dapp.git)
