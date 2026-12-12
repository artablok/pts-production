# F5 — Delegate Key Custody & Decentralization Audit

**Repository:** `artablok/pts-production`  
**Audit source:** ArtaBlockchain 24-repository audit, 10 December 2026  
**Status:** Documentation and control-plan review; no live key or node changes performed.

## Finding from the reviewed source

The repository README and decentralization roadmap state that, as of 4 September 2026:

- Two live nodes were operated by the same person on the same infrastructure.
- All 101 delegate private keys were held by one operator.
- The reported 100% delegate participation therefore did not demonstrate independent delegate operators.

The 10 December 2026 audit explicitly says it did not re-check live network state. These facts are therefore a documented baseline, not a verified live snapshot for 10 December.

The public repository contains the genesis file and public network information. The audit did not confirm a working private key or keystore in the reviewed repository tree. This does not prove that private keys are safe on hosts, backups, deleted branches, other repositories or operator devices.

## Code-level key-rotation findings (reviewed against `main`)

The following conclusions are based on the exact source files and line ranges reviewed:

1. **Genesis assigns the same public key to owner and active authority.** In `source/libraries/blockchain/chain_database.cpp`, genesis account creation sets `rec.owner_key = name.owner` and `rec.set_active_key(timestamp, name.owner)` (around lines 360–362). `source/libraries/blockchain/include/bts/blockchain/genesis_config.hpp` defines `name_config` with a single `owner` public-key field, not separate owner and delegate-signing fields.
2. **Block production uses the active key.** In `source/libraries/wallet/wallet.cpp`, `wallet::sign_block` obtains `delegate_record.active_key()`, loads the corresponding private key and signs the block with it (around lines 1664–1682). `set_delegate_block_production` also checks that the active-key private key exists in the local wallet (around lines 1589–1613).
3. **An active-key update is possible through the account-update operation.** `update_account_operation` in `source/libraries/blockchain/include/bts/blockchain/account_operations.hpp` has an optional `active_key` field, but no `owner_key` field. Its evaluator in `source/libraries/blockchain/account_operations.cpp` requires the current account's owner-key signature (or an eligible parent-account signature) when the active key changes (around lines 78–94), then stores the new active key.
4. **The wallet helper follows that authority model.** `wallet::update_active_key` in `source/libraries/wallet/wallet.cpp` creates or parses a new private key and builds an update-account transaction (around lines 3014–3042). `transaction_builder::update_account_registration` calls `authorize_update(..., active_key.valid())` (around lines 23–37), and `wallet_impl::authorize_update` requires the owner key when `need_owner_key` is true (around lines 122–155 of `wallet.cpp`).
5. **The existing owner key is not rotated by this operation.** The account-update operation does not carry an owner-key replacement field, and the reviewed evaluator changes only `active_key`. Therefore, if genesis owner and active keys are the same—as the genesis code shows—rotating the active delegate signing key does not remove the original owner's authority. The original owner key can still authorize a later active-key change.

### Consequence for decentralization

A candidate-generated active key can let an independent operator sign blocks for a delegate, but **it does not by itself transfer full account control or eliminate the original owner's authority**. The previously described "one-delegate pilot" must therefore be treated as an active-signing-key delegation pilot, not a complete custody transfer.

Before calling a delegate independently controlled, the project must decide whether retaining owner authority centrally is acceptable and disclose that governance boundary. If the goal is complete transfer of delegate-account ownership, the current reviewed operation set does not provide an owner-key rotation mechanism. That would require a separately designed and independently reviewed protocol/consensus change (or another explicitly supported governance mechanism), with a migration plan and full testnet validation. Do not try to simulate this by handing the old owner key to a candidate.

### What has not been proven

- No production transaction was submitted and no live delegate key was changed.
- No current active public keys, current chain head, node topology or live key custody were independently re-verified in this source-only review.
- No isolated-chain key-rotation test has yet been run.
- Parent-account authorization behavior must be tested for any delegate account that has a parent; do not assume all delegates are root accounts.
- The reviewed code is a legacy PTS-derived implementation. The exact deployed binary/version must be matched to the reviewed source before relying on these conclusions operationally.

## Risk

Concentrating all delegate signing authority and both nodes with one operator creates:

- A single point of operational failure.
- A single compromise domain for block production.
- Limited independent confirmation of uptime and participation.
- A risk that public participation metrics overstate decentralization.

## Non-negotiable safety rules

1. **Never publish, commit, issue, email or paste private keys, seed phrases, wallet files, passphrases or unencrypted backups.**
2. **Do not export or hand over the currently held delegate private keys as the default decentralization method.**
3. Prefer independent delegate operators generating their own signing keys locally. The existing delegate's authorized owner/approval process should update the on-chain active signing key only after protocol support and authority semantics have been verified against this exact PTS build.
4. Never assume a key rotation is supported or safe until the operation, required authority, transaction format, replay/rollback behavior and on-chain result have been tested on an isolated test chain.
5. Keep delegate signing keys separate from owner/active account authority keys, wallet keys and node RPC credentials.
6. No operator gets broad server, wallet or unrelated delegate access as a condition of running one delegate.
7. Do not change delegate keys, block-production flags, node configs, genesis, consensus parameters or production services as part of this documentation PR.

## Phased remediation plan

### Phase 0 — Establish a trustworthy baseline

- [ ] Obtain current chain head, chain ID, delegate schedule and active delegate public signing keys from independently operated read-only nodes.
- [ ] Compare the same values from at least two independent observers.
- [ ] Establish which delegates are producing blocks and which infrastructure/operator controls each node. Publish only operator-approved, non-sensitive metadata.
- [ ] Verify whether the two documented nodes are still on the same physical host/provider.
- [ ] Inventory key custody locations privately with the owner. Record key identifiers/fingerprints and custody controls only; never collect or transmit secret values.
- [ ] Review backup, access, recovery and incident-response arrangements for the current operator-held keys.

### Phase 1 — Prove independent node operation

- [ ] Recruit independent operators through the existing public application process.
- [ ] Require each candidate to sync a read-only node and independently verify the expected chain ID/genesis.
- [ ] Confirm geographic/provider and administrative independence without publishing private IPs or personal data.
- [ ] Monitor uptime, sync lag, peer diversity and operator independence before granting any block-production responsibility.

### Phase 2 — Full independence through new participant-owned delegate accounts (selected model)

- [x] Confirm from source that `register_account_operation` carries separate `owner_key` and `active_key` public-key fields and stores both on a newly registered account (account_operations.hpp and account_operations.cpp).
- [x] Confirm from source that existing `update_account_operation` has no owner-key replacement field and requires current owner authority for active-key updates.
- [ ] Build an isolated test chain using the exact deployed client/genesis and test account registration with two distinct candidate-generated key pairs.
- [ ] Verify transaction authorization, account-name rules, parent-account signature edge cases and current registration fees.
- [ ] Verify delegate registration parameters and current delegate registration fee calculation. In the reviewed source, delegate_pay_rate 0–100 marks delegate status and fee is proportional; confirm actual live parameters before publishing cost guidance.
- [ ] Trace and test the wallet voting/slate process and the chain's active delegate-set selection; do not promise election or block production.
- [ ] Test block signing with the candidate's active key, missed-slot behavior, recovery, owner-key compromise response and node restart.
- [ ] Obtain independent technical review and explicit owner approval before any production pilot.
- [ ] Admit only new participant-owned delegate accounts. Do not hand over existing genesis private keys or claim active-key rotation transfers ownership.

### Phase 3 — Gradual onboarding and public evidence

- [ ] Onboard new participant-owned delegate accounts one at a time with an observation period between activations.
- [ ] Verify each change from independent nodes and explorer data.
- [ ] Track the number of independently controlled delegate operators, not merely node count or delegate participation percentage.
- [ ] Publish a dated decentralization status with methodology, operator count, infrastructure diversity and known limitations.
- [ ] Obtain an independent technical review before claiming the network is decentralized.

## Stop conditions

Stop the rollout and do not proceed to the next delegate if:

- The exact on-chain key-update authority is unclear.
- The candidate cannot independently retain their signing key.
- A private key must be disclosed to another operator to complete the process.
- The pilot fails to produce blocks or causes unexpected consensus behavior.
- Independent observers disagree about the active public key or chain state.
- A rollback/recovery path has not been demonstrated.

## Evidence still required

This PR does not establish current key custody or live decentralization. Required evidence includes fresh chain observations, host/provider inventory approved by the operator, and a tested key-rotation procedure on an isolated chain. The 4 September 2026 status must not be presented as a verified 10 December 2026 live state.
