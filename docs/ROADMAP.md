# Roadmap toward full delegate independence

The project is in a bootstrap stage. The repository's last documented infrastructure snapshot (4 September 2026) said one operator held all 101 genesis delegate private keys and operated both live nodes on the same infrastructure. The 10 December 2026 repository audit did not re-check live network state; this is a historical baseline, not a current measurement.

## Completed
- [x] Historical genesis restored and verified 1:1 (see [pts-historical-restoration](https://github.com/artablok/pts-historical-restoration))
- [x] Independent wallet implementation, cross-validated against native consensus (pts-wallet-core)
- [x] Public P2P seed node reachable externally
- [x] Read-only node-joining guide published ([RUN_A_NODE.md](./RUN_A_NODE.md))
- [x] Delegate recruitment documentation exists (being rewritten for full independence)

## In progress — program design and protocol verification
- [x] Select full-independence model: new participant-owned delegate accounts, not handoff of existing private keys.
- [x] Confirm from source that registration operation accepts separate owner and active public keys.
- [x] Confirm from source that existing account update does not replace owner key; active-key rotation is not full ownership transfer.
- [ ] Verify exact deployed client/version and current live chain identity from at least two independent read-only observers.
- [ ] Build an isolated chain from the exact production source/genesis.
- [ ] Test account registration with separate owner and active keys, including signatures and account-name/parent-account edge cases.
- [ ] Test delegate registration, fee calculation and delegate_pay_rate semantics.
- [ ] Trace and test voting/slate updates and active delegate-set election.
- [ ] Test block signing, missed-slot behavior, active-key recovery and owner-key compromise response.
- [ ] Obtain independent technical review and owner approval before any production pilot.

## Planned — controlled recruitment
- [ ] Publish the PTS Delegate Program and key custody policy.
- [ ] Open the operator application process only after staging rehearsal passes.
- [ ] Validate read-only operators and independent infrastructure.
- [ ] Admit new participant-owned delegate accounts one at a time.
- [ ] Publish transparent operator and block-production evidence.
- [ ] Review the decentralization status periodically.

## How to participate
- Run a read-only node: [RUN_A_NODE.md](./RUN_A_NODE.md)
- Program overview: [PTS_DELEGATE_PROGRAM.md](./PTS_DELEGATE_PROGRAM.md)
- Apply: [OPERATOR_APPLICATION.md](./OPERATOR_APPLICATION.md)
- Key policy: [DELEGATE_KEY_CUSTODY_POLICY.md](./DELEGATE_KEY_CUSTODY_POLICY.md)
- Open an issue with technical review findings.
