# PTS Delegate Program

**An ArtaBlockchain initiative to grow independent PTS infrastructure and governance.**

## Mission

Recruit and support independent operators who run their own PTS nodes, create their own delegate accounts, retain exclusive control of their owner and active keys, and participate in the network's established voting and block-production process.

## Model: full independence

The program does not distribute the existing operator-held 101 private keys. Each participant creates a new account and independently generates two separate key pairs:
- Owner key — account authority, held only by the participant.
- Active key — block signing, held only by the participant.

The current reviewed PTS registration operation accepts separate owner and active public keys. The current update operation does not replace owner keys. Consequently, changing an old delegate's active key is not a full account transfer and is not the core onboarding model.

## Who can apply

- Blockchain and protocol developers.
- Linux, infrastructure and DevOps operators.
- Independent node operators.
- PTS community members with the capacity to operate reliable infrastructure.

## Program stages

1. Application and operator identity/contact verification.
2. Read-only node synchronization and genesis/chain-ID verification.
3. Infrastructure independence and operational security review.
4. Local generation of distinct owner and active key pairs.
5. New participant-owned account registration.
6. Delegate registration under the current on-chain fee and parameter rules.
7. Community voting/slate support and active-set eligibility.
8. Isolated-chain rehearsal of the complete registration/election/block-signing flow.
9. Explicit production approval and controlled activation.
10. Public monitoring and ongoing operational reporting.

## What applicants receive

- Public node setup documentation.
- A tested onboarding checklist.
- Technical support for synchronization and diagnostics.
- Public verification instructions for chain identity, public keys and block production.
- A transparent operator directory, subject to operator consent.

The program does not provide or transfer private keys. It does not guarantee delegate election, active-set placement, block production or rewards.

## Network parameters from reviewed source

- The source defines 101 active delegates.
- The source defines a 10-second nominal block interval.
- The source's account registration operation considers `delegate_pay_rate` values from 0 to 100 to indicate delegate registration and calculates a proportional delegate registration fee.
- Actual fee amounts, current chain head, election behavior and active-set state must be verified against the deployed client and live network before publishing application instructions.

## Public transparency commitments

For each consenting operator, publish:
- Account name and account ID.
- Owner and active public keys (never private keys).
- Public-key fingerprints.
- Client release and node status.
- Broad infrastructure region/provider where consented.
- Uptime, sync lag, produced/missed blocks.
- Application, review and activation status with timestamps.

## Governance and safety

- No key custody by ArtaBlockchain.
- No distribution of old delegate private keys.
- No production activation without a staging rehearsal and explicit approval.
- No claims of decentralization until independent operators and on-chain participation are verified.
- No promises of financial return or guaranteed delegate pay.
- Changes to protocol/consensus require separate public design, testnet validation and independent review.

## Current status

This is the program design. Public applications should open only after the isolated-chain rehearsal verifies account registration with separate keys, delegate registration, voting/slate behavior, active-set election, block signing and recovery on the exact deployed PTS build.

See [Become a Delegate](./BECOME_A_DELEGATE.md), [Key Custody Policy](./DELEGATE_KEY_CUSTODY_POLICY.md), [Operator Application](./OPERATOR_APPLICATION.md), [F5 Audit](./F5_DELEGATE_KEY_CUSTODY_AUDIT.md) and [Roadmap](./ROADMAP.md).
