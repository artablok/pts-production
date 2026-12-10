# Roadmap toward decentralization

The project is in a bootstrap stage. The repository's last documented infrastructure snapshot (4 September 2026) said one operator held all 101 delegate private keys and operated both live nodes on the same infrastructure. The 10 December 2026 repository audit did not re-check live network state; this historical snapshot must not be treated as a verified current measurement.

## Completed

- [x] Historical genesis restored and verified 1:1 (see [pts-historical-restoration](https://github.com/artablok/pts-historical-restoration))
- [x] Independent wallet implementation, cross-validated against native consensus (pts-wallet-core)
- [x] Public P2P seed node reachable externally
- [x] Read-only node-joining guide published ([RUN_A_NODE.md](./RUN_A_NODE.md))
- [x] Delegate recruitment process published ([BECOME_A_DELEGATE.md](./BECOME_A_DELEGATE.md))
- [x] Added `blockchain_get_balance_for_key` RPC method (see [PR #3](https://github.com/artablok/pts-production/pull/3))

## In progress — evidence and safe decentralization

- [ ] Re-verify current chain head, active delegate public keys, block production and node/provider topology from independent read-only observers.
- [ ] Privately inventory current key custody, backup and access controls without collecting or publishing secret values.
- [ ] Recruit and validate independent read-only node operators.
- [ ] Verify the exact on-chain delegate signing-key rotation operation and authority on an isolated chain before any production key change.
- [ ] Pilot one candidate-generated delegate signing key, independently verify activation and block production, then observe before further changes.

## Planned

- [ ] Multiple independent delegate operators across different infrastructure/providers.
- [ ] Gradual one-at-a-time signing-key rotation with verified recovery.
- [ ] Independent technical review by people outside this project.
- [ ] Multi-signature or distributed custody for any remaining operator-held authority keys, if supported by the exact protocol and operational model.

## How to help

- Run a read-only node: [RUN_A_NODE.md](./RUN_A_NODE.md)
- Apply to become a delegate: [BECOME_A_DELEGATE.md](./BECOME_A_DELEGATE.md)
- Open an issue with questions or technical review findings.
