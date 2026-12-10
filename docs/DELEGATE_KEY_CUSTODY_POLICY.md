# PTS Delegate Program — Key Custody Policy

**Model:** Full independence through new participant-owned delegate accounts.  
**Organizer:** ArtaBlockchain.  
**Applies to:** PTS Production delegate applicants and operators.

## Core rule

ArtaBlockchain does not distribute, email, upload, publish or transfer any of the existing 101 delegate private keys. No participant should ever need another person's private key to join the program.

Each participant creates and controls a new account. The PTS registration operation reviewed in the current source accepts separate owner and active public keys. The participant generates and retains both corresponding private keys locally.

## Key roles

| Key | Purpose | Custodian |
|---|---|---|
| Owner private key | Account authority and account updates | Participant only |
| Active private key | Block signing and active operations | Participant only |
| Owner public key | Public account registration/verification | Public |
| Active public key | Public block-signing identity | Public |
| Fingerprints | Compare expected public keys | Public, non-secret |

Do not reuse one key pair for both roles. Do not put either private key into GitHub, Telegram, email, forms, screenshots, support tickets or CI logs.

## Key generation and storage

1. Use a trusted, verified PTS wallet/client build and a device controlled by the participant.
2. Generate owner and active key pairs locally, separately.
3. Verify that each public key derives from the corresponding local private key.
4. Record public-key fingerprints for preflight; share public keys only.
5. Store the owner key in a secure offline encrypted backup.
6. Store the active key in the operator's protected node/wallet environment with least-privilege OS access.
7. Encrypt backups and test restoration before production activation.
8. Keep RPC credentials separate from both key pairs.

ArtaBlockchain onboarding staff must never ask to see, receive or test a participant's private key or seed phrase.

## Registration and authority

The reviewed source's `register_account_operation` contains distinct `owner_key` and `active_key` fields and stores both at account creation. The existing `update_account_operation` changes the active key but has no owner-key replacement field and requires the current owner signature (or an eligible parent-account signature) for active-key changes.

Therefore:
- A new participant-owned account is the full-independence path.
- Rotating an existing genesis delegate's active key does not transfer ownership.
- A participant must not be told that an old delegate account has been fully transferred by changing its active key.
- Account names with parent namespaces may require a parent account signature; verify exact behavior on staging.

## Compromise and recovery

- Do not send secrets to support during an incident.
- Pause the affected delegate service if safe and operationally appropriate.
- Contact maintainers using the published private incident channel.
- Use only a recovery/rotation procedure tested against the exact production client and chain.
- If owner authority is compromised, assume the attacker may be able to change the active key. Escalate as a critical account compromise.
- Publish only a sanitized incident summary after containment.

## Transparency

Public operator records may include account name, owner/active public keys, fingerprints, software version, broad hosting region/provider (with consent), uptime and block production evidence. Never publish private IPs without consent, access credentials, key backups, personal data or private keys.

## Prohibited practices

- Distributing a spreadsheet/archive containing delegate private keys.
- Sending WIF/private keys by Telegram, email, GitHub or shared cloud drives.
- Asking candidates to import a private key supplied by the existing operator.
- Claiming full independence while ArtaBlockchain retains the participant's owner key.
- Promising election, block rewards, income or guaranteed active-set placement.
