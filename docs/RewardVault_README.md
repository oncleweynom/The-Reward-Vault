# Module 2: Reward Vault

## Overview
An asset custody management contract handling the secure storage of ERC-20 funding tokens. By isolating the funds from active execution states, we protect the project capital against software bugs or vulnerabilities in individual wave contracts.

## Security Policies
- Internal token balances are siloed per wave address.
- Payout triggers are strictly locked down to verified contracts deployed by the parent `WaveFactory`.
