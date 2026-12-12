# Become an independent PTS delegate operator

PTS Production is inviting independent operators to help build a resilient network. This is infrastructure participation, not an investment product and not a promise of delegate income or election.

## Our chosen model: full independence

The program does **not** distribute the existing operator's 101 private keys.

Each participant creates a new delegate account and generates two separate key pairs locally:

- **Owner key:** retained exclusively by the participant; controls account-level authority.
- **Active key:** retained exclusively by the participant; used by the PTS client to sign produced blocks.

The reviewed PTS registration operation supports separate `owner_key` and `active_key` public keys at account creation. The genesis configuration does not, and the existing account-update operation does not replace an account's owner key. Therefore, a new independently created account is the correct path for full independence. Changing an old delegate's active key is not a full ownership transfer.

## What a delegate does

An elected active delegate operates a synchronized PTS node and signs blocks in its assigned slots. The client source defines 101 delegates and a nominal 10-second block interval. Actual participation depends on the live chain schedule and must be measured from current independent nodes.

Registering an account as a delegate does not automatically place it in the active delegate set. Community voting/approval and the protocol's active-set selection determine whether it is elected. The exact current election and slate behavior must be verified on an isolated test chain before the program publishes step-by-step voting claims.

## Requirements

- A separately administered Linux server with reliable uptime and P2P connectivity.
- Ability to run the published read-only node and independently verify chain ID/genesis.
- Ability to operate the exact PTS client release and monitor logs.
- Secure local generation, storage and recovery of two separate key pairs.
- Encrypted offline backups under the operator's control.
- Agreement to publish non-sensitive operational status for independent monitoring.
- A separate PTS account to pay registration/transaction fees, unless a documented sponsorship is approved.

## Onboarding process

1. **Read-only verification.** Follow [RUN_A_NODE.md](./RUN_A_NODE.md). Sync the chain and verify the chain ID and genesis SHA-256 from at least two independent sources.
2. **Application.** Open an application issue using [OPERATOR_APPLICATION.md](./OPERATOR_APPLICATION.md). Provide a public contact, node sync evidence, broad hosting region/provider, planned maintenance window and operational experience. Do not post exact private IPs, credentials or personal information.
3. **Independent operator review.** Maintainers verify chain sync, node stability, provider/admin independence and incident-response readiness. Passing this review is not an election or guarantee of block production.
4. **Generate two key pairs locally.** Generate a distinct owner key and active signing key using a verified wallet/client on a trusted device. Never generate keys in a website form, chat, shared server, CI job or online key generator. Share only public keys and fingerprints for a preflight check.
5. **Account registration.** The participant—not ArtaBlockchain—controls the account name and both private keys. The registration operation in the reviewed source accepts separate owner and active public keys. Confirm account-name validity, minimum length, reserved names, parent-account requirements and current registration/delegate fees against the exact deployed client/network before broadcasting. If a hierarchical account name is used, a parent account signature may be required. Avoid a parent namespace unless there is a clear reason.
6. **Delegate registration.** Confirm the exact `delegate_pay_rate` semantics and registration fee on the target chain. In the reviewed source, values 0–100 mark an account as a delegate and the delegate registration fee is calculated proportionally to that value. Do not assume a current fee amount from source constants; query the live network.
7. **Voting and active-set eligibility.** The candidate publishes their account name and public keys. Community members independently verify the operator and choose whether to support the candidate using the wallet's documented PTS voting/slate mechanism. The candidate must not buy votes, promise returns or imply guaranteed election. The active set is limited to 101 delegates in this client build.
8. **Staging rehearsal.** Before any production block signing, reproduce account creation, separate owner/active authority, delegate registration, voting/slate updates, active-set selection, block signing and recovery on an isolated chain built from the exact deployed source/genesis.
9. **Production activation.** Only after explicit owner approval, independent review and a tested rollback/recovery plan may the operator enable block production for their own account. Verify the active public key, delegate slot schedule and successful block signatures from independent observers.
10. **Ongoing operation.** Publish uptime, sync lag, missed/produced block counts, client version and incident notices. Do not publish private infrastructure details or any secret material.

## Key custody — mandatory

- Never send private keys, seed phrases, wallet files, passphrases or unencrypted backups to ArtaBlockchain or another operator.
- Never accept an existing delegate's private key as an onboarding method.
- Keep owner and active private keys separate. Do not use the active key as the owner key.
- Keep delegate keys off read-only community nodes.
- Use separate OS accounts and least-privilege permissions. Do not share root, wallet or RPC credentials.
- Keep offline encrypted backups and test recovery before enabling production.
- If a key is suspected compromised, stop using it where safe, notify maintainers privately and follow a tested on-chain recovery procedure. Never paste the secret into an issue or chat.

## What the program does and does not promise

- Applying does not guarantee account registration, delegate election, active-set membership, block production or rewards.
- ArtaBlockchain does not take custody of operator keys.
- Operators retain their own owner authority and active signing authority.
- Existing genesis delegate accounts are not transferred by this program.
- Any change to consensus, account authority or protocol rules requires a separate proposal, testnet validation, public review and explicit owner approval.

See [PTS Delegate Program](./PTS_DELEGATE_PROGRAM.md), [Key Custody Policy](./DELEGATE_KEY_CUSTODY_POLICY.md), [Operator Application](./OPERATOR_APPLICATION.md), [F5 audit](./F5_DELEGATE_KEY_CUSTODY_AUDIT.md) and [ROADMAP](./ROADMAP.md).
