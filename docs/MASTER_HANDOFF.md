# Arta Blockchain — PTS Renaissance Master Handoff

Last updated: 2026-12-11  
Primary work log: https://github.com/artablok/pts-production/issues/9  
Primary repository: https://github.com/artablok/pts-production

This document is the handoff source of truth for a new ChatGPT/Codex session. Read this file and the latest comments in Issue #9 before asking the owner to run commands. Do not restart the audit from zero.

## Owner objectives

1. Finish a complete, evidence-based technical audit of PTS Renaissance.
2. Fix verified defects, add/repair tests and CI, and keep documentation accurate.
3. Prepare corrections for the existing CoinMarketCap PTS listing, preserving the existing page / UCID 62.
4. Prepare a Binance Direct Spot Listing dossier based only on substantiated facts.
5. Establish two or three genuinely finished, demonstrable Arta Blockchain projects suitable for future grant applications in Europe and Armenia. The owner has mentioned a possible ICO preparation window around February–March. Legal, regulatory, financial and technical readiness must be assessed separately; technical readiness alone does not authorize a token offering.

## Working principles

- Work in a linear checklist. Do not rediscover or ask for already documented evidence.
- Every task must end in a verifiable result: test output, reproducible command, source link, commit, PR, or on-chain evidence.
- Use statuses: VERIFIED, FAILED, NOT VERIFIED, NEEDS FIX, NEEDS OWNER INPUT.
- Never invent network metrics, supply values, users, liquidity, audit status, independent delegate operators, legal status, or exchange eligibility.
- Production changes require a plan, backup, rollback and explicit owner approval. Prefer changes on a branch and PR.
- Do not give Codex unrestricted root or Docker-group access. Use least privilege and narrowly scoped diagnostics.
- Never put secrets, private keys, wallet seeds, RPC passwords, OAuth codes/tokens, API keys, personal payment information or auth caches in GitHub or chat.
- The PTS CMC page must remain the existing page / UCID 62. Do not create a replacement listing.

## Work completed / evidence collected (do not repeat without a reason)

### Platinum server inventory
- Host observed: platinum-intel-nl-3-v-2-6609285-493053-main.
- Public IP observed from server: 188.137.177.230.
- Dedicated Linux user artaops created; UID/GID 1001.
- Work directory /home/artaops/work created and owned by artaops.
- Node.js v24.22.2, npm 11.19.1.
- Git 2.34.1; GitHub CLI 2.107.0 installed.
- Codex CLI 0.166.0 installed under artaops.
- GitHub CLI is not yet authenticated under artaops; repositories have not yet been cloned there.

### Live PTS containers and services
- Containers observed running: pts-production-node1, pts-production-node2, pts-production-explorer-api, pts-permanent.
- Node1: P2P port 39011; raw RPC TCP 9989; connects to pts-production-node2:39012.
- Node2: P2P port 39012; raw RPC TCP 19989; HTTPD endpoint configured at 172.18.0.2:39011.
- Node1 RPC host mapping: 127.0.0.1:9989; node2 RPC host mapping: 127.0.0.1:19989.
- P2P 39012 is exposed on host via node2.
- TCP connect checks to localhost ports 9989 and 19989 succeeded.
- HTTP POST /rpc to those raw RPC TCP ports returned connection reset. Source review confirms raw RPC uses a TCP JSON connection, not HTTP. Do not repeat HTTP curl probes against those ports.
- Watchdog is Type=oneshot; inactive/dead after successful completion is expected.
- Watchdog timer drop-in frequency.conf sets approximately one-minute cadence after oneshot completion.
- Watchdog logs repeatedly reported both clients OK, producer progress growing and relay lag 0.
- Sample height increased from 840307 to 840382 over 12m33s.
- Recovery service is a boot-time oneshot path; inactive after success is not by itself a failure.

### Explorer API snapshot
At approximately 2026-12-11 19:57 UTC:
- /api/status responded.
- Network: PTS Production.
- Chain ID: 3a658e5846c3258dfbcfd4df712aa31cff81b25b2800e213fbe64c05c134ec60.
- Head: 840408; reported timestamp 2026-12-11T19:57:20.
- Reported block interval: 10 seconds.
- Reported connections: 2.
- Reported delegates: 101; delegate participation: 100.
- Reported supply: 176,359,437.874154 PTS.
- /api/latest showed blocks 840388–840408; all 21 visible blocks had zero transactions.
- /api/recent-transactions returned an empty array.
- These are Explorer API observations, not independent verification of live node state or supply. Reconcile the API supply implementation with direct chain state and source code before using it as CMC circulating supply.

### RPC source discovery
- Source files reviewed: source/libraries/api/blockchain_api.json; source/libraries/api/network_api.json; source/libraries/client/blockchain_api.cpp; source/libraries/client/network_api.cpp; source/libraries/rpc/rpc_server.cpp; source/libraries/fc/src/rpc/json_connection.cpp.
- Raw RPC uses newline-delimited JSON over TCP with fields method, params, id.
- For raw RPC, the special login method is required before authenticated methods. Selected blockchain read methods are marked no_prerequisites and can be queried without login.
- The next intended test is a raw TCP JSON-RPC query executed inside each container against its loopback RPC port. The exact test script and methods are recorded in the latest comments in Issue #9. Do not expose or use RPC credentials for methods marked no_prerequisites.
- Useful read-only methods identified: blockchain_get_info, blockchain_is_synced, blockchain_get_block_count, blockchain_get_block_hash, blockchain_get_block, blockchain_get_block_signee, blockchain_get_block_transactions, blockchain_list_delegates, blockchain_list_missing_block_delegates, blockchain_get_delegate_slot_records. Check method metadata before use.
- Network peer methods require authentication per API metadata; establish a safe credential flow before querying them.

### Credential security
- Earlier docker top ... args output exposed both node RPC password values in the conversation. Treat both RPC credentials as compromised and rotate them through a coordinated, tested plan.
- Do not repeat docker top with args, dump environment values, show .rpc_credentials, or print backup inspect JSON contents.
- /opt/pts-production/.rpc_credentials exists with mode 0600, root:root; variable names found were RPCUSER, RPCPASS, WALLETPASS. Do not show values.
- Backup inspect JSON files were mode 0600 root:root.
- Recovery scripts relay-rpc.py and producer-rpc.py were mode 0700 root:root.
- producer-rpc.py reads RPCUSER and RPCPASS from environment. relay-rpc.py has its own endpoint discovery and launches a helper in node2.
- WALLETPASS is separate and out of scope for RPC rotation.
- Credential rotation is required, but do not perform ad hoc. Identify all consumers and the authoritative deployment source, plan rollback, then rotate in a maintenance window one node at a time.
- Do not add artaops to Docker group.

## PTS GitHub repositories

Expected repositories:
- artablok/pts-production — public
- artablok/pts-wallet-core — private
- artablok/pts-wallet-mobile — private
- artablok/pts-historical-restoration — verify visibility/access

Previously observed:
- Production repository had no GitHub Actions workflow runs; add CI for build, tests and static checks.
- Wallet Core had 15 test files and recent observed security workflow runs passed; this is not a full audit.
- Wallet Mobile recent observed CI passed; its AUDIT.md says independent audit has not been conducted and mainnet signing/sending remain blocked pending audit and owner approval.
- Delegate PR #8 remains open. Main branch delegate guide conflicts with the safer proposed owner/active-key model; review PR #8 and reconcile docs before delegate recruitment.

## Full PTS audit — execution order

### 1. Live chain and node verification (next active task)
- Query node1 and node2 separately using raw TCP JSON-RPC inside containers.
- Compare chain ID, head height, head block hash, sync flag, client version and connections.
- Fetch full raw blocks over a bounded recent range; verify timestamps, hashes, signatures, signer and transaction/operation lists.
- Establish which process/node signs production blocks and whether both nodes validate the same chain tip.
- Determine whether peers exist beyond the two containers on the same Platinum host. Do not infer independent operators from local container count.
- Compare Explorer against direct node state.

### 2. Issuance, rewards and destination tracing (critical)
- Inspect source for block reward calculation, delegate pay rate, fees and supply update operations.
- Retrieve representative raw blocks and their transactions/operations.
- Identify reward/fee operations and recipient account/balance IDs.
- Trace each reward into resulting balance records/account ownership.
- Determine whether rewards are spendable, accumulated, burned, reserved or locked.
- Calculate actual issuance over a known height range and reconcile with live supply changes.
- Investigate why sampled latest blocks have no transactions; distinguish normal empty blocks from missing Explorer indexing or missing reward operations.
- Produce a reproducible reward ledger: height, delegate, reward, recipient, resulting balance. Never include private keys.

### 3. Delegates and key custody
- Enumerate all 101 delegate records, active-set membership, vote/election status and recent signing history.
- Verify recent signers and missed slots from chain data.
- Review custody policy without extracting private keys.
- Review PR #8 and reconcile docs.
- Test new owner/active key registration and delegate lifecycle only on an isolated chain using exact deployed client/Genesis.

### 4. Wallet Core
- Address previously identified F8 concerns: reject negative scalars, constant-time secp256k1 operations where applicable, validate recovered public points.
- Run full test suite and compare crypto/serialization/signing vectors against original client.
- Run controlled 1 PTS transfer only in an explicitly approved controlled environment.
- Record all failures, fixes, PRs and passing reruns.

### 5. Wallet Mobile
- Review current source against AUDIT.md and PROJECT_AUDIT.md.
- Run safe unit tests, analyzer, Android build and device integration tests.
- Check recovery, storage, network, signing guards and release config.
- Do not run destructive tests against real wallet keys.
- Do not claim mainnet-ready or safe for real funds without independent audit and owner approval.

### 6. Production GitHub quality
- Add CI for build, regression tests and static checks without secrets or production funds.
- Maintain changelog and reproducible release evidence.
- All changes through branch/PR and reviewed tests.

### 7. CoinMarketCap
- Preserve existing PTS page / UCID 62.
- Build a field-by-field correction matrix: current value, proposed value, proof, submission route, status.
- Reconcile total, circulating and max supply; do not submit circulating supply until treasury/reserve/locked/delegate allocations are accounted for.
- Correct description, links, tags, whitepaper and Explorer only from verified data.

### 8. Binance Direct Spot Listing dossier
- Assemble technical, tokenomics, security, market/liquidity, adoption, team/legal and roadmap evidence.
- Mark each field VERIFIED / NEEDS EVIDENCE / NEEDS OWNER INPUT.
- Draft responses only from confirmed facts.

## Current Codex setup on Platinum

- User artaops created; Node/npm/Git/GH CLI/Codex CLI installed.
- Codex CLI version 0.166.0.
- Device-code login blocked by account setting in the managed workspace and also appeared disabled in the current personal account.
- Standard codex login was started on Platinum and listens at 127.0.0.1:1455.
- SSH tunnel attempt using artaops@188.137.177.230 failed because artaops has no SSH public-key access.
- Do not weaken SSH settings or set an unnecessary password. Use the owner's already-authorized SSH account/key to establish local port forward, or another officially supported auth method enabled for the new personal account.
- The owner plans to create a separate personal ChatGPT account with owner-controlled email and personal subscription to avoid using the partner's managed workspace. After account creation, re-authenticate Codex as artaops.
- Then authenticate GitHub CLI under artaops and verify gh api user --jq .login returns intended artablok account.
- Clone the repositories into /home/artaops/work.

## New-chat instruction

When a new ChatGPT/Codex session begins, the owner should provide these URLs:
- Handoff: https://github.com/artablok/pts-production/blob/main/docs/MASTER_HANDOFF.md
- Work log: https://github.com/artablok/pts-production/issues/9

The new assistant must read both, acknowledge the exact resume point, and continue with the next unchecked item only. Do not ask the owner to repeat known facts or rerun prior checks unless a specific delta is required.

**Resume point:** owner is registering the independent personal ChatGPT account. After return, finish personal Codex authentication and GitHub CLI authentication, then perform direct read-only raw RPC comparison of node1/node2, followed immediately by block reward/destination tracing.
