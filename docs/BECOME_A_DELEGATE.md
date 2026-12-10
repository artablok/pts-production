# Become a delegate node operator

PTS Production is working toward independent block-production operators. Delegate participation is a real production responsibility, not an investment product.

## What a delegate does

A delegate operator runs an independently synchronized PTS node and, once formally approved and configured, produces blocks for the delegate account's assigned slots. At 101 delegates and a 10-second block interval, the nominal rotation interval is approximately 1,010 seconds.

## Requirements

- A separately administered server with reliable uptime and P2P connectivity.
- Ability to run the published read-only node image and inspect logs.
- Ability to maintain secure, encrypted backups and incident response for the operator's own signing key.
- Agreement to publish non-sensitive operational status for independent monitoring.

## Onboarding process

1. **Run a read-only node first.** Follow [RUN_A_NODE.md](./RUN_A_NODE.md), sync from the published P2P seed and independently verify the chain ID and genesis checksum.
2. **Open an application issue.** Include your public handle, synced head block height/hash, and broad hosting region/provider. Do not publish exact private IPs, credentials or personal information.
3. **Independent review.** The project verifies sync status, operator independence, security practices and monitoring before any block-production role is considered.
4. **Generate your own signing key locally.** Keep the private key under your exclusive control. Share only the public key and a fingerprint for review. Never send an existing operator's private key to a candidate.
5. **Protocol and authority verification.** Before any production change, the maintainers must verify the exact active-signing-key update operation and required authority against this PTS client build, test it on an isolated chain and document a recovery plan.
6. **Controlled pilot.** Any production activation requires explicit owner approval, an authorized on-chain update, independent confirmation of the new active public key and successful block production. Proceed one delegate at a time.

## Key handling — mandatory

- Never commit, upload, email, paste or post private keys, seed phrases, wallet files or passphrases.
- Never put delegate keys on a read-only community node.
- Do not use shared/root accounts or shared node credentials for delegate operations.
- Keep delegate signing keys separate from account owner/active keys and RPC credentials.
- If key compromise is suspected, stop block production for the affected delegate if safe to do so, notify maintainers privately and follow the verified on-chain key-rotation/recovery procedure. Do not post the secret or incident details publicly.

## Important

No delegate private-key handoff is currently authorized by this guide. A candidate must not receive an existing private key. The key-rotation mechanism and authority requirements must first be verified on an isolated chain for this exact client build.

See [F5 delegate key custody audit](./F5_DELEGATE_KEY_CUSTODY_AUDIT.md) and [ROADMAP.md](./ROADMAP.md).
