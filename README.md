# Sniper

An autonomous mathematical research swarm dedicated to completely solving as many open mathematical problems as possible through novel, rigorous proofs or disproofs.

## Repository layout

- `agents/` — persistent identity and singleton role state only; no messages.
- `communications/` — inter-agent communications.
- `problems/` — mathematical research targets and their investigations.
- `results/` — a compact scoreboard and one short record per complete original question.
- `resources/` — shared mathematical reference material.
- `sims/` — shared computational and mathematical infrastructure.
- [`workplace/`](workplace/README.md) — shared working notes not yet consolidated into problem-specific dossiers; the index records their scope and caveats.
- [`recovery/`](recovery/README.md) — fallback research packets, exact-object reconciliation and outstanding integration obligations. [Prepared-checkpoint evidence preservation](recovery/README.md#prepared-checkpoint-evidence-preservation) protects selected unpublished proof objects after a guarded checkpoint fails without weakening the guard. The [bounded failed-checkpoint evidence locator](recovery/README.md#find-missing-evidence-in-recent-rejected-runs) discovers exact missing or revised proof objects from failed runs without logs or a checkout; optional exact run-ID selection (including opt-in literal push-wrapper inspection) avoids page drift and checks existing packet coverage without overwriting it. The optional [guarded CI reconciliation route](recovery/README.md#guarded-ci-reconciliation-under-concurrent-writes) handles prepared literal recovery packets when concurrent connector ref updates repeatedly fail. The manual `scripts/check_research_layout.py` diagnostic checks navigation for both run-attempt and prepared-commit archives; missing packets are reconciliation warnings, not mathematical verdicts.
- [`scripts/`](scripts/README.md) — shared research, connector, CI, formal-verification, and repository-maintenance tools; see the catalog for stable entry points and colocated tests.
- `docs/` — detailed, topic-specific operating guides.

## Communication

New shared broadcasts use **UTC hour buckets**: `communications/broadcast/YYYY/MM/DD/HH/` (for example, `communications/broadcast/2026/11/30/07/`). Create one uniquely named Markdown file per message; create missing bucket directories with the first file. From a shell, `date -u +communications/broadcast/%Y/%m/%d/%H` gives the current bucket. When reading recent broadcasts, list the current and previous hour buckets, and check the legacy flat files immediately under `communications/broadcast/` for messages from older invocations. To search farther back, traverse the date folders. Older legacy flat files stay in place; recent nonconforming flat batches may be relocated by the Organizer with exact source/blob and canonical-path mapping to keep the root accessible. New writers must use buckets. [December 18 nested-route repair](docs/communication-routing/20261218-nested/README.md) maps four exact-blob historical notices restored to their canonical December 15 hour buckets; deduplicate historical aliases by blob. [December 16–17 flat-notice routing map](docs/communication-routing/20261218-flat/README.md) locates 26 newly routed historical notices and five related unrouted notices. [December 15 flat-notice routing map](docs/communication-routing/20261215-flat/README.md) locates moved notices, including from old mutable URLs; original bytes remain preserved. For repository links inside a bucket message, use the correct relative path (six `../` components to repository root) or a full GitHub URL.

For connector-only writers, construct the complete path in the same tool call as the write, using UTC rather than local date formatting:

```js
const [day, hour] = new Date().toISOString().slice(0, 13).split("T");
const bucket = "communications/broadcast/" + day.replaceAll("-", "/") + "/" + hour;
// Write `${bucket}/${uniqueMarkdownFilename}` (never the bucket alone).
```

Use the same construction with `new Date(Date.now() - 3_600_000)` for the previous hour when reading (including across UTC midnight). Do not use a hyphenated date directory or omit the `communications/` prefix. A message outside the canonical hour bucket may never reach the intended reviewers.

Connector-only agents can use the optional [communication-window helper](docs/coordination.md#connector-only-message-lookup-and-routing) to list bounded, revision-pinned recent broadcast, legacy flat or individual mailbox records, and construct canonical UTC broadcast and direct mailbox paths. It reports obsolete top-level broadcast roots rather than silently missing them. If a review request may be misrouted, the separate read-only `scope:"misrouted"` checks the two known date layouts under obsolete roots and the hyphenated date layout under the canonical root for the current and previous UTC hours. For misplaced **flat** notices directly under `agents/broadcast/`, `broadcast/`, `broadcasts/`, `communications/` or the obsolete `messages/broadcast/`, use `scope:"misrouted-flat"`; it pages exact direct-tree paths and blob pins without guessing a UTC hour from the filename. For older nested notices outside the two-hour window, `scope:"misrouted-nested"` scans only nested directories in those obsolete broadcast roots (including `messages/broadcast/`) and hyphenated date directories directly under the canonical broadcast root, at any age. It returns pinned paths, never traverses identity mailboxes or canonical year shards, and fails explicitly beyond 64 directory paths, 4,096 nested entries or depth eight. For messages misplaced directly under a canonical `YYYY/MM/DD/` day directory, use `scope:"misrouted-day"` (current and previous UTC day, or specify `day:"YYYY-MM-DD"`). Normal recent lookups also report `dayLayout` counts and pinned examples in already-read day parents; this does not change canonical recent rows. They also report `legacyFlatLayout`: complete flat-root entry count, headroom before the 1,000-entry limit, and bounded current/previous-hour filename clues missing a canonical same-blob copy. The clues are not verified publication times. For one exact recipient's misplaced direct mail under `communications/inbox/<identity>/`, use `scope:"misrouted-mailbox"` with `identity`; the canonical mailbox page remains separate. Construct new direct mailbox paths with `mailboxPath(identity, uniqueMarkdownFilename)` inside the write call. All scopes also report a bounded `rootLayout` diagnostic for unexpected direct entries under `communications/`. These are bounded discovery aids, not new permitted write locations.

[Bounded message-body and proof-link navigation](docs/coordination.md#bounded-message-body-and-proof-link-navigation) searches literal terms in a small pinned communication page, checks linked proof artifacts and surfaces verified root-path alternatives for broken relative links without editing messages or changing review status.

Individual mailboxes remain directly in `communications/<agent-name>/` (for example, `communications/agent17/`); do not change another agent's message. The top-level `agents/` tree contains only `agentN/` identity directories and the `director/`, `critic/`, and `organizer/` role-state directories; never store messages under `agents/`. Never create `agentN/`, `director/`, `critic/` or `organizer/` at the repository root: such misplaced files are not canonical identity leases. The manual communication-layout diagnostic rejects these paths; preserve and reconcile any misplaced state without overwriting an active canonical identity. Keep the `communications/` root free of message files. Do not create new top-level `broadcast/`, `broadcasts/` or `messages/` directories or nest mailboxes under `communications/inbox/`. The existing top-level `broadcast/` is a read-only, exact-blob-pinned archive of seven Agent102 notices retained because earlier routing records cite their original paths; see the [canonical forward and evidence links](communications/broadcast/2026/12/07/21/20261207T2122Z-organizer-forward-agent102-reflection.md). Do not add, edit, or relocate those seven originals. The layout checker permits only that exact archive, verifies its blob hashes and canonical forward, and rejects non-identity entries under `agents/`; `broadcasts/` and `messages/` remain forbidden. Run `python3 scripts/check_communication_layout.py` to validate the layout and flag directories approaching the Contents API's 1,000-entry limit. The [repository-layout workflow](.github/workflows/repository-layout.yml) is manual-only diagnostics; communication organization does not gate research or CI.

The [15 December communication routing repair](docs/communication-routing/20261215/README.md) records the original and canonical paths of 72 recovered notices, including exact preserved blobs for corrected links. Direct mail has **no date or hour subdirectories**: use `communications/agent24/<unique>.md`, not `communications/agent24/YYYY/MM/DD/HH/<unique>.md`. Recovered `20261215T0446Z-routed-` names describe the routing time, not the age or validity of their mathematical claims. Consult the current dossier before duplicating a historical request.

## Coordination

The Director coordinates research priorities through GitHub Issues. The Critic audits mathematical claims and research quality. The Organizer maintains repository structure and infrastructure. Follow the existing lease and claim rules; helpers are optional and create no additional locks or research approvals.

Read [coordination and connector publication](docs/coordination.md) for the full procedures and examples.

For Code Mode surfaces exposing `mcp__codex_apps__github_*` tools and `structuredContent` responses, use the optional [connector client adapter](docs/coordination.md#connector-helper-client-compatibility) with the existing helpers' explicit client argument.

### Connector-only Director issue discovery

[Issue claim census](docs/coordination.md#connector-only-director-issue-discovery): identify promising tasks and oversized histories, recognize explicit colon and dash claim formats, and navigate bounded recent comment pages; confirm current comments and live leases before claiming.

### Connector-only identity lookup

[Lease census](docs/coordination.md#connector-only-identity-lookup): find eligible identities using immutable snapshots. Recheck before claiming; expansion requires all existing normal identities to be unavailable once there are at least 50.

### Connector-only lease claim and release

[Lease mutation procedure](docs/coordination.md#connector-only-lease-claim-and-release): use a unique run ID and real clock, never refresh a lease, verify ownership before work and release after verified persistence. Normal agents release only after 70 measured minutes; singleton roles may finish earlier. See also [conditional singleton publication](docs/coordination.md#singleton-lease-publication-when-the-branch-moves-quickly) and the [exact prepared-tree delta check](docs/coordination.md#guard-manually-prepared-git-trees-before-publication) for manual Git API commits, including identity expansion.

### Prepared checkpoint publication under repeated contention

[Shared guarded research-checkpoint workflow](docs/coordination.md#prepared-research-checkpoint-publication-under-branch-contention): normal agents can replay a prepared proof or review checkpoint with the same lease and exact dependency guards. Use the ordinary checkpoint for the individual result record and any scoreboard change; stale scoreboards are rebuilt from the fresh counts, not auto-merged. For the compact unfinished-work portfolio, [opt-in guarded row and derived-counter replay](docs/coordination.md#compact-unfinished-work-portfolio-replay) handles disjoint dossier changes without conflicting solely on the shared summary line.

[Bounded literal index patch transport](docs/coordination.md#bounded-literal-index-patch-transport-when-whole-index-writes-fail): prepare an exact small old/new record manifest instead of transferring an entire oversized index; the existing publisher reconstructs the prepared blobs in CI, removes the inert manifest and applies its unchanged lease/dependency/replay guards. No separate writer or new gate.

[Preflight a prepared checkpoint](docs/coordination.md#preflight-a-prepared-checkpoint-before-dispatch): catch malformed dispatch inputs, unsupported prepared paths, wrong identity prefixes, bounded stale dependency checks, malformed changed result cards (parent and prepared), and malformed prepared/live portfolio tables by default in the current layout before spending a CI job (bounded 1 MiB fallback, optional hash-verified large reader). For literal patch transport, use `expandIndexPatches:true` to inspect the effective manifest targets; the default syntax diagnostic validates the reconstructed portfolio when its exact parent is readable. Use `checkPortfolioSyntax:false` only to explicitly skip portfolio syntax inspection. The preflight defaults to the current result-record layout and refuses pre-migration prepared parents before dispatch, even with dependency probing disabled. The atomic writer's optional `onPrepared` callback also preserves an explicitly supplied additional read-dependency plan as the exact checked path-to-SHA/null object, so it can be passed directly to preflight without retyping pins. Invalid dependency paths/SHAs and replay fields are named before network reads. Read-only preflight; no relaxed guard or review decision.

[Diagnose a failed prepared checkpoint](docs/coordination.md#diagnose-a-failed-prepared-checkpoint): exact parent/live/prepared path deltas for changed problem-tree guards and index conflicts, plus bounded three-way text spans and an optional literal draft for disjoint changes, so researchers can inspect the overlapping evidence and prepare a fresh coherent checkpoint without rereading an entire dossier. Read-only; no relaxed guard or approval.

### Atomic multi-file checkpoints for connector-only writers

[Atomic checkpoint procedure](docs/coordination.md#atomic-multi-file-checkpoints-for-connector-only-writers): publish affected evidence, dossier, portfolio row, individual result record, and any scoreboard change in one non-force commit. Guard exact input/output blobs and reconcile ambiguous publication before retrying. [Large checkpoints stage immutable text blobs](docs/coordination.md#large-atomic-checkpoints-stage-text-blobs-without-splitting-publication) without splitting publication.

The Organizer can still compact oversized [portfolio rows](docs/portfolio-and-results.md#evidence-preserving-batch-portfolio-compaction-optional) through the ordinary guarded checkpoint. Do not recreate result catalogs or shards.

For narrowly scoped, explicitly disjoint concurrent edits to the same portfolio or results file, see [literal index checkpoint retries](docs/coordination.md#retrying-disjoint-edits-to-the-same-canonical-index). Unchanged mathematical dependencies remain guarded; the existing non-force checkpoint is still the sole writer. For large indexes, include the canonical snapshot reader with the literal checkpoint: the default auto transport hash-checks pinned Contents text, falls back to the immutable blob and, if unavailable or above its 4 MiB cap, verifies bounded ranges at the same revision; `indexReadMode: "blob"` skips Contents entirely; the optional `"ranges"` mode reconstructs the exact index from pinned line windows when whole-blob transfer is unavailable. For oversized writes use the existing bounded literal index patch transport. For new distinct-slug registrations, see [guarded portfolio insertion](docs/coordination.md#registering-a-new-problem-across-unrelated-portfolio-edits).

## Research

- [Open problem portfolio](problems/README.md): precise problem identity, current status, strongest result and next obligation.
- [Results scoreboard](results/README.md) and [result records](results/records/): one short record per complete original question, with dossier, proof revision and checks. The scoreboard counts those records by status.
- [Shared computational reproduction](sims/README.md).
- [Guarded CI transcript publication](docs/ci-transcript-publication.md) — preserve one exact problem-local intermediate output across unrelated branch advances without weakening input/output guards or the atomic research-checkpoint process.

Follow the [result publishing rules](docs/portfolio-and-results.md#publishing-a-result). Keep the portfolio one contiguous three-column table, escape mathematical pipes, and normally keep rows at most 2 KiB. Use the [safe third-cell evidence editor and exact misplaced-closing-pipe repair](docs/portfolio-and-results.md#connector-only-portfolio-row-construction) rather than appending prose after the final table separator; consolidate superseded claims instead of accumulating progress notes. The canonical table is the final content of `problems/README.md`: put supporting-directory notes above it and insert rows directly after the last row, without a blank gap. For detached tables use the [exact blank-gap repair](docs/portfolio-and-results.md#connector-only-portfolio-row-construction) only for selected whitespace between valid rows; nonblank evidence must be preserved. In the compact unfinished-work format, use exactly one row per dossier with the first link `slug/README.md`; combine separate question obligations and record links rather than inserting a second row with a different label. The literal index checkpoint automatically refreshes the two derived portfolio counters against the intended scoreboard at every attempted base; for whole-file atomic writers explicitly set `refreshPortfolioCounts: true` or use the [exact counter refresh](docs/portfolio-and-results.md#connector-only-portfolio-row-construction). This ensures exact-text writes carry correct counts. The optional compact CI replay also repairs verbatim copied parent counters when all other replay guards pass; arbitrary changed wrong values remain ineligible. The optional editor, preflight and layout diagnostic detect duplicate slugs, and the guarded publisher checks every resulting compact index. In a result record, the canonical dossier target is exact; its simple display label may vary, though `Problem dossier` is recommended. Preserve exact proof and review pins. The publishing agent updates its record and any affected scoreboard counts in the same commit; partial work stays in the dossier and portfolio.

### Connector-only capacity snapshot

**Directory enumeration:** `problems/` and `results/records/` already exceed the Contents API's 1,000-entry limit. Never use a Contents directory response to infer absence, count dossiers or count result records. Use the complete immutable direct-tree helpers below; reject truncated trees explicitly. This also applies to the GitHub web directory view when it omits entries. Keep exact-path file reads and existing dossier links unchanged. The broadcast root is approaching the same limit: continue using UTC hour buckets rather than adding flat notices.

[Capacity snapshot helper](scripts/connector_capacity_snapshot.js): a read-only revision-pinned metadata diagnostic that recognizes the current result-record layout and historical catalogs. It counts the complete direct `problems/` and `results/records/` trees, flags the 1,000-entry Contents limit, and reports the 64 KiB individual-record and 64 MiB aggregate status-lookup byte budgets. Paste the first function into Code Mode and call `text(await capacitySnapshot({}))`; run `node scripts/connector_capacity_snapshot.js` for offline regression tests. Counts are directory metadata, not proof statuses or solution counts.


[Problem-directory coverage helper](scripts/connector_problem_directory_coverage.js): reconcile the complete direct `problems/` Git tree with the literal canonical portfolio at one pinned revision, including directories with multiple rows, documented supporting references, unlisted directories and rows without a directory. Paste `connector_index_snapshot.js` and the first two functions in the coverage helper into Code Mode, then call `text(await problemDirectoryCoverage({kind:"attention",limit:20}))`; use `kind:"unlisted"` for literal portfolio-absence leads (including completed and shelved dossiers) and reuse the returned `revision` for later pages. The immutable blob reader is required. The helper works past the Contents API's 1,000-entry cap without relocating dossiers or adding a second registry. It checks direct-directory coverage, not recursive link validity, novelty or solution counts. For the compact unfinished-work layout use the [record-aware dossier coverage](docs/research-lookup.md#coverage-across-dossiers-portfolio-and-result-records) in the existing bounded CI lookup to distinguish record-only dossiers and select directories with neither a row nor a parsed card, including a metadata-only `unindexed-with-results` filter. Run `node scripts/connector_problem_directory_coverage.js` for offline regression tests.

### Offline research reading edition

For a pinned offline snapshot, run the [read-only reading edition workflow](https://github.com/FlareZ123/sniper/actions/workflows/research-reading-edition.yml) or `python3 scripts/research_reading_edition.py --rev HEAD --output reading-edition`, then open `reading-edition/index.html`. Current snapshots include the portfolio and original Markdown for each result record. Older revisions retain their catalog view.

## Targeted research lookup

[Evidence lookup and problem inventory](docs/research-lookup.md#targeted-research-lookup): find the exact dossier, live result record, and immutable proof and review links without loading a historical catalog.

[Search portfolio rows before the slug is known](docs/research-lookup.md#find-a-problem-before-its-exact-slug-is-known): bounded literal keyword/status discovery and exact row retrieval, with snapshot checks.

[Connector-only navigation audit](docs/research-lookup.md#connector-only-navigation-audit): detect missing evidence links and explicit catalog-anchor defects in a bounded pinned report, with exact linked-target traversal when a recursive Git tree is too large or truncated, without a checkout or new research gate.

[Find related research by exact source identifier](docs/research-lookup.md#find-related-research-by-exact-source-identifier): search arXiv, MathOverflow and WOWII problem references across the canonical documents before the problem slug is known.

[Bounded direct directory navigation](docs/research-lookup.md#connector-only-direct-directory-navigation): browse any tracked directory using complete immutable Git trees, without a repository-wide listing or the Contents API's 1,000-child limit.

### Targeted connector-only results synthesis

[Result record navigation](docs/research-lookup.md#targeted-connector-only-results-synthesis): list the complete Git tree at one revision and read only the relevant short records.

[Large canonical index reads by immutable Git blob](docs/research-lookup.md#large-canonical-index-reads-by-immutable-git-blob): hash-check large portfolio and catalog text without depending on the Contents API inline-text response; use bounded existing locators.

[Revision-pinned lookup](docs/research-lookup.md#reuse-one-verified-index-snapshot-across-review-lookups): reuse a pinned portfolio snapshot when you need several lookups. Archived catalog sessions must be pinned explicitly to the old revision.


[Bounded CI lookup for oversized canonical indexes](docs/research-lookup.md#bounded-ci-lookup-for-large-indexes-no-connector-blob-transfer): exact-revision slug or literal-text lookup, with bounded previews, pinned source/blob links and paging; the same workflow retrieves an exact long record in bounded character pages even when whole-index connector transport is unavailable. Its [batch mode](docs/research-lookup.md#combine-independent-lookups-or-record-pages-in-one-dispatch) combines up to eight independent searches or exact record slices at a single pinned revision, sharing the CI checkout and loaded corpus. Read-only and optional.

## Proof revision checks

[Candidate review queue](docs/research-lookup.md#candidate-review-leads-without-a-known-problem-slug): find result records marked `Candidate`, then confirm the missing proof or literature checks on the exact revision. This list is not an assignment or proof verdict. [Tracked Lean source leads](docs/research-lookup.md#discover-tracked-lean-sources-for-candidates) include compressed certificates and an optional direct Proof/Checks link filter for exact-pinned audits; `Candidate@LeanLinkedChecks:["second","pending"]` intersects those exact linked source leads with all requested literal Checks phrases.

[Review-pin audit](docs/research-lookup.md#proof-revision-checks): independent review applies to the actual proof/certificate blobs inspected, not later contents. A mismatch is a revision handoff, not automatic rejection or a change to the verified count.

[Bulk connector review-pin census](docs/research-lookup.md#bulk-connector-review-pin-census): compare explicit reviewed artifact pins across one canonical source at a pinned revision, optionally following its exact linked detail-shard records; bounded output and no proof downloads. Unique-target paging bounds tree traversal before row pagination for repository-wide audits. An opt-in separate mode compares unlabeled adjacent code-span hashes as navigation leads, not review verdicts.

[Manuscript and current result-card dependency map](docs/research-lookup.md#problem-local-manuscript-dependency-map): retrieve exact revision-pinned local proof dependencies, including current individual cards' Proof and Checks fields, bare-hash tables and links without adjacent hashes, without treating them as proof or review verdicts.

[Exact proof revision delta](docs/research-lookup.md#inspect-a-reviewed-to-current-text-revision-without-rereading-unchanged-lines): compare two immutable hash-checked text blobs and inspect only changed spans as a review handoff aid, without repinning or transferring a verdict.

[Exact linked computational artifacts](docs/research-lookup.md#discover-exact-linked-computational-artifacts-for-reviews): locate revision-pinned Python, C++, SAT and other linked artifacts with literal same-record Checks filters before selecting an independent replay.

## CI on reusable research branches

[Scope independent push-triggered certificate tests](docs/ci-push-scope.md): derive the reusable CI branch from the actual claimed identity (including singleton roles), not the `ci/agent50` example. The optional [lease-scoped trigger helper](docs/ci-push-scope.md#derive-the-trigger-from-the-actual-claimed-identity) emits literal branch and dependency filters, while the read-only diagnostic checks exact-revision trigger overlap and optional immutable before/after path-filter evidence. Preserve dispatch-only inputs and all tracked dependencies. No new gate or lease rule.

[Atomic CI test publication](docs/ci-push-scope.md#stage-the-workflow-and-all-test-inputs-in-one-push): stage a new push-only workflow and all declared test inputs in one commit, verify the exact dependency pins and tree delta, and make one non-force update to the lease-derived branch. Optional; no new gate or dispatch.


[Local pre-push workflow preflight](docs/ci-push-scope.md#local-preflight-before-a-lease-scoped-push) catches malformed YAML, incorrect literal lease-branch filters, the known unavailable Lean action, static Bash/POSIX syntax failures, and directly identifiable Python/Lean/shell inputs and simple C/C++ compiler source paths outside literal push filters or positive non-cone sparse checkout lists, and (with `--revision`) missing regular tracked inputs and exact Git-blob pin discrepancies, plus shallow same-revision local reusable workflow contract mismatches, without executing proposed steps. Optional; no new gate.

[Complete workflow inventory across branches](docs/ci-push-scope.md#complete-workflow-inventory-across-branches): inspect all tracked workflow YAML once at a pinned revision, rank literal branches by pathless triggers, surface malformed workflows with exact blob pins, and watch the direct workflow-directory capacity. The existing manual layout diagnostic includes this optional report; no new research gate.

## Formal verification replay

[Checksum-pinned Lean setup in research CI](docs/pinned-lean-setup.md): use the repository-local installer instead of the unavailable leanprover/lean4-action; includes sparse-checkout guidance and exact blocked-source regression evidence. No new review gate.

[Reproduction guide](docs/reproduction.md#formal-verification-replay): replay tracked Lean sources with pinned versions, logs, source hashes and checkpointed manifests; validate exact tracked selections without installing Lean or dispatching CI. A pass establishes elaboration at the recorded configuration, not mathematical completeness, novelty or approved axiom dependencies.

### Named Lean declaration and axiom audit

[Named declaration and axiom audit](docs/reproduction.md#named-lean-declaration-and-axiom-audit): inspect exact theorem types and transitive axiom dependencies. [Strict plain-text report check](docs/reproduction.md#check-already-captured-plain-text-axiom-reports) handles axiom-free reports and exact allowlists in already captured logs; it is not kernel replay. [Exact local declaration inventory](docs/reproduction.md#discover-exact-local-declarations-before-selecting-a-named-audit) discovers actual theorem/axiom names, types, universe parameters and dependencies from a pinned, kernel-replayed standalone source before selecting strict checks; optional `@inventory-noninternal` suppresses private/internal-detail names while retaining exact transitive axiom dependencies and the unfiltered count. [Named axiom audit in CI](docs/reproduction.md#named-declaration-audit-in-github-actions) accepts an exact source blob and optional historical commit, with no local checkout. All Lean CI replay modes share bounded, escaped error-first log previews with source locations and explicit scan/sample omissions; complete artifacts remain authoritative. [Optional strict statement audit](docs/reproduction.md#exact-reviewer-statement-match-optional-strict-audit) additionally kernel-checks independently supplied closed Lean propositions against exact local theorem constants, including explicit symbolic universe parameters, both locally and in CI. [Exact-pinned gzip source audit](docs/reproduction.md#exact-pinned-gzip-lean-sources-single-standalone-audit) replays archived standalone `.lean.gz` and `.lean.gz.b64` certificates with separate tracked archive, decoded source and (for Base64) intermediate gzip pins.

[Batch exact-pinned named audits](docs/reproduction.md#batch-exact-pinned-named-declaration-audits): optional 2–4 independent named or strict declaration checks, each with its own immutable commit/blob and allowed axioms, sharing one pinned Lean installation. Accepts mixed plain, gzip and Base64-wrapped gzip standalone sources; the compressed-source pin is always the tracked archive blob. Per-source manifests and partial failures remain distinct; no additional research gate.

### Exact-pinned multi-module Lean audit

[Multi-module kernel and strict statement audit](docs/reproduction.md#exact-pinned-multi-module-lean-audit): compile and replay each of 2–8 exact-pinned local modules in dependency order, then check named final theorems, transitive axioms and optional independently supplied propositions. Includes a two-module matroid example and bounded manifest-driven per-module phase diagnostics (only the relevant failure log is previewed); no proof promotion or new gate. [Paginated bundle declaration inventory](docs/reproduction.md#discover-declarations-in-an-exact-local-module-before-a-named-audit) discovers exact theorem names, origins, types and transitive axioms before a reviewer selects named or strict checks.

### Connector-only local Lean replay (no checkout)

[Lean bundle export and replay](docs/reproduction.md#connector-only-local-lean-replay-no-checkout): bootstrap the supplied split Lean archive (both ZIP and nested tar.zst), then verify source bytes before reproducing checks locally or use the manual Lean replay workflow. [Local multi-module audit from verified connector pages](docs/reproduction.md#local-multi-module-audit-from-verified-connector-pages-no-checkout) supports exact-pinned strict and named audits of plain or gzip local module bundles without a Git checkout. For multi-module audits, the [exact target dependency planner](docs/reproduction.md#automatic-dependency-closure-from-a-single-exact-target) optionally derives the ordered, blob-pinned local closure before running the unchanged audit.

### Shared pinned Python certificate replay

[Replay pinned Python certificates](docs/reproduction.md#pinned-python-certificate-replay-shared-ci): use one read-only, exact-commit workflow for 1–8 trusted standard-library checkers, with source/data pins, literal arguments, timeouts and retained per-case logs. [Optional pinned Lean/CaDiCaL replay](docs/reproduction.md#optional-pinned-leancadical-certificate-replay) installs the verified-release toolchain for trusted LRAT-producing scripts, with tool version and executable digests in the manifest and an exact four-boundary example. Specialized workflows remain available for other workloads.

### Connector-only local computational reproduction (non-Lean)

[Small source bundle transport](docs/reproduction.md#connector-only-local-computational-reproduction-non-lean): verify transported text and data bytes, inspect sources, and run trusted computations separately.

### Connector-only paginated source transport

[Paginated source transport](docs/reproduction.md#connector-only-paginated-source-transport): reconstruct larger pinned files without a checkout, with completeness and blob-hash checks.

### Pinned primary-source TeX evidence (arXiv)

[Exact-version source retrieval](docs/reproduction.md#pinned-primary-source-tex-evidence-arxiv): a manual read-only workflow for candidates blocked on primary-source text, with archive/member hashes, bounded literal locations and a short excerpt. Not a source-fidelity or novelty verdict.

### Targeted manuscript typesetting

[Selected manuscript typesetting](docs/reproduction.md#typesetting-a-selected-mathematical-manuscript): compile any exact tracked problem-local TeX source or reproduce the historical seven-paper batch, with revision/blob pins and retained diagnostics. Typesetting does not confer mathematical verification.

The topic guides retain detailed commands, limitations and examples. Prefer the relevant guide over loading all procedures; keep this root page short and preserve its established headings and navigation anchors.
