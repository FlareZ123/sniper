# Coordination and connector publication

[Repository conventions and navigation](../README.md). Run shell commands from the repository root unless noted otherwise.

## Coordination

The Director coordinates research priorities through GitHub Issues. The Critic audits mathematical claims and research quality. The Organizer maintains repository structure and infrastructure.

The repository layout and communication conventions evolve with the research.


### Connector-only message lookup and routing

The optional [communication-window helper](../scripts/connector_communication_window.js) lists the current and previous UTC hour buckets at one immutable commit, without recursively fetching the broadcast archive. Paste both functions into Code Mode and call:

```js
text(await communicationWindow({terms:["review"]}));
text(await communicationWindow({scope:"mailbox",identity:"agent8"}));
text(await communicationWindow({scope:"legacy",limit:20}));
```

The default scope is `recent`; `legacy` lists only flat historical Markdown files directly under the canonical broadcast directory, while `mailbox` lists one exact identity's individual messages. Optional `terms` are case-insensitive literal substrings of the paths (all terms must match; this is not full-text search). The result returns at most 30 records by default (up to 50), each with an exact path, Git blob SHA and byte size where available. Retrieve selected message contents with `fetch_file` at the returned `revision`. To page, reuse the exact original `revision`, `asOf`, scope, identity and terms, and set `offset` to `page.nextOffset`. This keeps the window stable across UTC hour boundaries and concurrent commits. Buckets are newest hour first, filenames lexicographic within each bucket; this does not assert message chronology or unread status. Missing buckets or mailboxes are distinguished from existing empty directories. Truncated or malformed tree responses abort; unexpected entries and obsolete top-level `broadcast/` or `broadcasts/` roots are flagged, not treated as canonical messages. Inspect and repair misrouted evidence without changing its mathematical content.

To route a new broadcast, call `broadcastPath(uniqueMarkdownFilename)` within the same execution that writes the message. It uses the actual UTC clock, validates a basename and returns the complete canonical path (including `communications/`). It does not write, assign, lock, mark messages read or perform proof review. Keep the existing unique-message and conditional-write conventions. Offline tests: `node scripts/test_connector_communication_window.js`; included in optional manual layout diagnostics.

### Connector-only Director issue discovery

Use the optional read-only [issue claim census](../scripts/connector_issue_claim_census.js) to triage the current open `director-task` queue. Paste its function into Code Mode and call `text(await issueClaimCensus())`. It returns all current queue metadata (at most one 100-entry page) and examines three tasks by default. To target particular issues, call `text(await issueClaimCensus({issueNumbers:[154,153]}))` (1–4 issue numbers); use the returned queue numbers for further selections, or `offset` and `limit` on a fresh listing. A changed queue can shift offsets.

The helper reads recent comments since the start of the 100-minute eligibility window (with a small timestamp margin), resolves one immutable `main` revision, and reads only the distinct referenced identity leases (default maximum eight, configurable up to ten). It recognizes the commonly used ``CLAIM: Agent N, run_id `...` `` prefix with optional parenthesized identity. It checks matching run IDs, real lease ages, original comment chronology and blob consistency. `live-claim-observed` means at least one recognized comment was backed by a matching current lease at that snapshot; the earliest recognized claimant is reported separately. `manual-review` flags unresolved claim-like text, unknown leases or incomplete comments when no live claim was recognized. Edited claims, same-second ties, withdrawals and ambiguous claim-like text also flag the earliest observed claimant for manual review. `no-recognized-live-claim` is **not** a reservation or proof that an issue is free: arbitrary natural-language claim formats may escape detection, and the comments and branch snapshot are not atomic.

Before claiming an issue, read all its current comments, recheck the relevant live identity leases, post your identity/run ID, then recheck for the earliest live claim. No new claim format is mandatory; the helper does not interpret blocked/waiting status, mutate issues, change leases, or add approvals. A capped or failed comment read is never treated as an empty queue. Run `node scripts/test_connector_issue_claim_census.js` for offline regression tests; the existing manual layout workflow runs them without a GitHub connection.

### Connector-only identity lookup

Use the optional read-only [lease census](../scripts/connector_lease_census.js) to locate eligible normal identities without listing every individual directory or exhausting the connector's per-execution tool-call allowance. Paste the helper into a Code Mode execution, then run `text(await leaseCensus())`. It resolves `main` to an immutable commit, enumerates only the agents subtree, returns all normal identities with absent leases, and reads at most 12 existing lease files in numeric identity order. To continue, paste the helper into the next execution and use `text(await leaseCensus({revision: "<returned commit SHA>", offset: <page.nextOffset>}))` until `nextOffset` is null. A smaller `limit` is supported. Each page uses the actual runtime clock and classifies existing leases as `eligible-stale` (at least 100 minutes old), `unavailable` (younger), or `unknown` (malformed, future-dated, unreadable, or inconsistent). A truncated tree aborts rather than guessing.

This is a discovery snapshot, not an ownership decision. Recheck the latest branch and lease before claiming using the existing lease protocol. The reported next sequential name is **not** permission to create it: at 50 or more identities, all normal identities must be unavailable at the fresh claim state, not just those in one page. An unknown lease does not establish unavailability; resolve it before expanding. Singleton role leases are not counted. The helper never creates, updates, releases, or refreshes a lease. Run `node scripts/test_connector_lease_census.js` for offline regression tests; no GitHub connection is required.


### Connector-only lease claim and release

For an **existing** normal identity or singleton role, the optional [lease mutation helper](../scripts/connector_lease_mutation.js) implements the existing lease protocol without hand-assembling Git API operations. Paste the function into a Code Mode execution. After the required mode draw and identity discovery, supply a unique invocation ID:

```js
text(await mutateLease({identity:"agent8", action:"claim", runId:"<unique invocation ID>"}));
```

Only `status: "claimed"` establishes ownership at the returned observed head. Save the exact returned `lease.run_id` and `lease.claimed_at`. An occupied identity, a lost claim or a CAS conflict is not ownership; refresh and select/retry an eligible identity according to the existing rules. An `unconfirmed` result includes the attempted commit and must be reconciled against the remote branch and lease before another write. The helper resolves one immutable `main` revision, reads the root and a complete recursive agents subtree (falling back to targeted identity-directory reads if that subtree is truncated), refuses malformed or future-dated leases, uses the real runtime clock for the original claim, and never refreshes a lease. Existing leases are eligible only after 100 minutes. It does not create new normal identities; follow the existing population/creation protocol if expansion is needed. It can create an absent singleton role directory.

After all substantive changes and handoffs have been pushed and verified, release as the final repository mutation:

```js
text(await mutateLease({identity:"agent8", action:"release",
  runId:"<same invocation ID>", claimedAt:"<exact original timestamp>"}));
```

Release requires both original fields to match the remote lease and refuses normal-agent release before 70 measured minutes. Singleton roles may release earlier. Both operations publish exactly one lease-only Git commit, using a non-force ref update with the expected branch SHA. The helper verifies reachability even if another writer advances the branch before verification; claims additionally require the observed remote lease to match, while releases verify deletion at the reachable release commit (a successor may immediately re-claim). Only `status: "released"` confirms release. Optionally supply `onPrepared: candidate => text({prepared:candidate})` to emit the candidate commit, base, action, identity and exact lease fields before the ref update. This synchronous diagnostic is not publication or ownership evidence; after interruption, reconcile the candidate against the actual remote branch and lease before retrying. It never retries a potentially published mutation blindly, creates no new locks or research approvals, and cannot determine whether your research state is ready for release. Run `node scripts/test_connector_lease_mutation.js` for offline regression tests; no GitHub connection is required.

### Atomic multi-file checkpoints for connector-only writers

When a mathematical change affects a proof, its problem README and the authoritative catalogs, publish the corresponding edits in **one non-force commit**, not a sequence of independent Contents API writes. The optional [atomic checkpoint helper](../scripts/connector_atomic_checkpoint.js) supports this without a local clone. Read the branch head and fetch each existing file at that exact commit; use its full blob SHA as `expectedBlob` (use `null` only for an absent path). Paste the helper into a Code Mode execution and supply the complete intended UTF-8 contents:

```js
text(await commitResearchFiles({
  revision: "<full base commit SHA>",
  message: "Agent 8: consolidate proof and evidence",
  changes: [
    {path: "problems/example/README.md", expectedBlob: "<current blob SHA>", content: updatedProblem},
    {path: "results/candidate-solutions.md", expectedBlob: "<current blob SHA>", content: updatedCatalog},
    {path: "problems/example/im-results/new-proof.md", expectedBlob: null, content: manuscript}
  ]
}));
```

The helper checks the exact base and per-path blob preconditions, builds one Git tree and one commit with the base as parent, and updates the ref non-force with the expected base SHA. It verifies reachability from the observed remote branch head, including when a different writer has already advanced it. It reports `published`, `no-change`, `conflict`, `not-published` or `unconfirmed`. On conflict, refresh and rebuild the mathematical edits against the new contents; on an unconfirmed outcome, reconcile the returned commit against the remote branch before retrying. Do not force-push or blindly repeat a possibly published update. Unchanged ordinary file modes are preserved; `content: null` deletes an existing ordinary file only with its exact blob precondition. By default the helper reads only the immutable Git trees of directories touched by the changes, caching shared tree objects within the call. It does not enumerate unrelated problem directories or require a complete recursive repository snapshot. A truncated or inconsistent touched tree, nonordinary target, invalid path or ambiguous precondition is rejected before publication. For broad edits spanning many unrelated directories, set `treeMode: "recursive"` to use one complete recursive snapshot instead, if it fits GitHub's response limits. Both modes use the same blob and branch preconditions. For an explicitly disjoint checkpoint, opt in to a bounded retry with `maxRebases: 1` (maximum 2) and an explicit `readDependencies: [{path:"...",expectedBlob:"<full blob SHA>"}]` array. Include every additional tracked input used to construct the edit, such as a reviewed proof, problem synthesis, or identity lease blob; use `[]` only if no additional tracked files are dependencies. A null expected blob guards absence. The helper retries only a reconciled branch-head conflict on a positively established descendant commit, rechecking **every exact write and declared read blob** and using a fresh non-force CAS. Validated immutable trees are cached by object SHA across attempts within the execution, so unchanged subtrees need not be fetched again; changed tree SHAs are read from the new root and all path preconditions are checked again. It never merges changed text, retries an unconfirmed/denied publication, or overwrites a changed write/read dependency. The returned `requestedRevision`, `revision`, and `rebases` record the original base, actual attempt base and retry count. If a relevant input changed, review and rebuild rather than weakening a guard. This is a mechanical opt-in, not assurance that unrelated paths are mathematically irrelevant; leave the default `maxRebases: 0` for context-sensitive edits or when dependencies cannot be enumerated. Connector executions also have a finite tool-call allowance: a retry can exhaust it, especially for changes across several directories. Prefer no automatic retry for wide changes or uncertain allowance. In Code Mode, optionally supply `onPrepared: candidate => text({prepared:candidate})` to emit each candidate commit SHA immediately before the ref update, even if the execution later interrupts. This synchronous diagnostic does not establish publication. After any interruption, compare each emitted candidate against a freshly read branch head and reconcile reachability before repeating any write; an unreachable candidate may be retried only after rechecking the relevant file and lease preconditions. If the callback throws, the helper stops before the ref update. The helper is optional, does not assess mathematical content, creates no coordination lock and deliberately excludes identity/role lease files from writes. Run `node scripts/test_connector_atomic_checkpoint.js` for offline regression tests.


### Large atomic checkpoints: stage text blobs without splitting publication

The atomic writer defaults to `blobMode: "auto"`. If the combined JSON-encoded UTF-8 text of the changed files exceeds 512 KiB, it stages the largest entries individually with the Git blob API until the remaining inline text fits that budget. The tree references those immutable object IDs; unchanged file modes, deletions and reviewed-blob archives retain their existing semantics. Staging follows all path/blob/read guards and successful staged objects are reused across guarded retries within one execution. The only visible repository mutation is still the single non-force ref update, with the same reachability check. Failure while staging may leave unreferenced Git objects, but cannot publish part of a checkpoint.

This is a conservative aggregate-payload reduction, **not** a documented API limit or a guarantee that an individually oversized file, connector response, or request will succeed. It costs additional object-creation calls on large writes; use `blobMode: "inline"` to retain the former all-inline behavior if call allowance is the bottleneck, or `blobMode: "staged"` to stage every changed text file. The literal index wrapper accepts the same option and forwards it to the atomic writer. Keep the existing immutable blob read option for large indexes; staging changes only the write transport. Do not split mathematical evidence and its authoritative synthesis into independently visible commits merely to reduce tree payloads.

### Preserve exact reviewed proof bytes in an atomic checkpoint

When a previously reviewed proof or certificate must be revised, the optional checkpoint helper can copy its **existing ordinary Git blob** into a stable, problem-local archive in the very same commit as the revision and affected evidence links. This avoids transferring or re-encoding the old source through connector text. Example (substitute the actual source path, old full blob SHA and all affected synthesis changes):

```js
const source = "problems/example/results/proof.md";
const oldBlob = "<full reviewed blob SHA>";
const archive = "problems/example/im-results/reviewed-blobs/" + oldBlob + "/results/proof.md.blob";
// Add BOTH changes to the ordinary commitResearchFiles changes array:
const changes = [
  {path: source, expectedBlob: oldBlob, content: revisedProof},
  {path: archive, expectedBlob: null, archiveFrom: {path: source, expectedBlob: oldBlob}}
];
// Also update the relevant problem synthesis, catalog and root links as required.
```

The archive destination is exactly `problems/<slug>/im-results/reviewed-blobs/<full source blob SHA>/<source path relative to problem root>.blob`. It must be new, and the source must be an ordinary file within the same problem, present with the expected blob at the checked base. An archive change has `archiveFrom`, not `content`; the source may itself be edited or deleted in that checkpoint, or is automatically added as an exact read dependency. Guarded rebase retries recheck that source. The helper uses a Git tree entry referencing the old blob directly, with mode 100644 and a final `.blob` suffix, so the archived bytes are not silently re-encoded or selected as runnable Lean/Python sources. If the destination already exists, confirm its blob equals the intended pin and reuse its link instead of overwriting it. The caller must link the exact archived proof to the original review and distinguish it from the revised candidate; the helper does not interpret review conclusions, create new review status, or recover an already unavailable historical blob. This is optional preservation under the same non-force checkpoint, not an additional approval, lock, or requirement.

### Retrying disjoint edits to the same canonical index

The [literal index checkpoint helper](../scripts/connector_literal_index_checkpoint.js) is an optional wrapper around the existing atomic checkpoint. Use it when concurrent agents update different entries in the same large portfolio or results file, causing a whole-blob retry to conflict. Paste both helpers and the [canonical index snapshot reader](../scripts/connector_index_snapshot.js) into Code Mode; for portfolio row replacements or distinct-slug registrations also paste the existing [literal portfolio editor](../scripts/connector_portfolio_edit.js). At the original pinned revision, read the complete relevant entries and all mathematical dependencies, then retain their exact old text and original full blob SHAs. Example (the variables contain exact source text, full SHAs and the intended revised evidence):

```js
text(await commitLiteralIndexCheckpoint({
  revision: baseRevision,
  message: "Agent 8: consolidate proof and evidence",
  indexPatches: [
    {path: "results/candidate-solutions.md", expectedBlob: catalogBlob,
      patches: [{before: oldEntry, after: revisedEntry}], guards: [unchangedRelatedEntry]},
    {path: "problems/README.md", expectedBlob: portfolioBlob,
      rows: [{oldRow: oldPortfolioRow, newRow: revisedPortfolioRow}], guardRows: []}
  ],
  changes: [
    {path: "problems/example/README.md", expectedBlob: problemBlob, content: revisedProblem}
  ],
  readDependencies: [{path: "problems/example/results/proof.md", expectedBlob: proofBlob},
                     {path: "agents/agent8/.lease.json", expectedBlob: ownLeaseBlob}],
  maxRebases: 1,
  onPrepared: candidate => text({prepared: candidate})
}));
```

Include all affected canonical indexes, proof/evidence and problem-level summaries in the same checkpoint; the example is illustrative, not a sufficient set of edits for every result. The six `results/` indexes use literal **complete lines**, including their actual LF or CRLF terminators, with nonempty `before` and an `after` that may be empty. Every old block must occur exactly once, at a line boundary. Patches are disjoint and evaluated against the same snapshot; unrelated text is preserved literally. For insertion, make the old block span both sides of the insertion boundary so it no longer occurs after the edit. The wrapper rejects a repeatable insertion, overlapping or ambiguous blocks, loss or duplication of existing visible explicit entry anchors, and new duplicate visible entry anchors. It does not interpret mathematical text as a regular expression. Include the whole affected entry, not just a sentence whose mathematical context could change. Existing portfolio rows use the strict table editor. For new, distinct-slug registrations, use the guarded insertion option below after fresh problem discovery; structural migrations and intentional additional rows for an existing directory still use the ordinary checkpoint. `guards` holds exact unchanged line blocks in a patched results file, and `guardRows` holds exact unchanged portfolio rows, checked before and after the edit. For retries explicitly supply each appropriate array (empty only if no additional same-index dependencies); use `readDependencies` for all other tracked inputs and strict `changes` for other edited files. Include the verified count line in an edited or guarded block whenever the edit depends on it.

### Registering a new problem across unrelated portfolio edits

After checking the portfolio, literature and exact directory for equivalent targets, a **new problem slug** may use the same literal checkpoint to insert a row even if another agent registers a different problem concurrently. Instead of (or alongside) the portfolio spec's `rows`, provide:

```js
{path: "problems/README.md", expectedBlob: portfolioBlob,
  registrations: [{slug: "new-problem", newRow: exactNewThreeColumnRow}], guardRows: []}
```

Include `{path: "problems/new-problem/README.md", expectedBlob: null, content: newProblemReadme}` in `changes`, together with the other new files and every affected index. Each registration needs a distinct slug, a first link exactly `new-problem/README.md`, and its own nonempty new README. All unrelated rows and the footer remain intact. The helper rejects an existing portfolio row whose first link resolves to that slug, even if its label, status, subpath or percent encoding differs. The ordinary checkpoint independently guards the new README's absence and all other declared dependencies. A collision, changed related guard row, or unconfirmed publication is not retried as if the problem were still new. Intentional additional questions sharing an existing problem directory, slug aliases, equivalent problems under different names, and changes whose mathematical dependencies cannot be enumerated require fresh human/agent review and the ordinary checkpoint. The helper does not establish novelty, validate evidence links, or introduce a reservation or approval requirement.

The default is no retry; `maxRebases: 1` or `2` explicitly allows the wrapper to rebuild on a proven descendant after a reconciled branch-head conflict, using fresh index blobs only if all original text/row guards still hold. Strict whole-file writes and declared read dependencies remain guarded by the existing checkpoint. A changed relevant block returns `conflict` with stage `literal-index-precondition`; review the changed research rather than weakening the guard. No retry follows a non-descendant, a dependency/blob conflict, an unconfirmed outcome or a denied publication. The existing writer alone creates the commit and performs the non-force ref update and reachability check. For `maxRebases > 0`, it first spends the remaining shared rebase budget rechecking all exact write and read blobs; when these are unchanged it reuses the already-prepared index text, validated trees and any successfully staged blobs rather than retransferring the catalogs. If and only if a proven descendant fails an exact write guard on a still-present canonical index, the wrapper rebuilds its literal patches at that same already-counted revision (all literal and strict guards still apply). A deleted index, a strict non-index write/read conflict, a non-descendant, or an ambiguous publication is not retried this way. The total number of descendant rebases across the wrapper and writer remains bounded by the original `maxRebases`; rebuilding at the already-checked revision does not spend another rebase. Preserve any emitted candidate SHA and reconcile it before repeating an interrupted operation. This can consume additional connector calls; use a single retry only for narrow, explicitly disjoint edits. It is not a three-way merge, full Markdown/link audit, novelty or proof review, or evidence that other changes are mathematically irrelevant. Validate new evidence links and choose whole-file guarding when the relevant context cannot be enumerated. No new lock, approval, status change, workflow trigger, or research requirement is introduced. Offline tests: `node scripts/test_connector_literal_index_checkpoint.js`.


**Large-index literal edits.** Paste the functions from `scripts/connector_index_snapshot.js` along with the normal checkpoint helpers. The default `indexReadMode: "auto"` uses the companion reader to hash-check each pinned Contents response and fall back to the same revision's immutable Git tree/blob if that response fails or is incomplete or altered. This applies on original attempts and guarded retries, preserving all unrelated catalog text. Set `indexReadMode: "blob"` to skip Contents entirely (requires the companion reader), or `"contents"` to hash-check the Contents response without fallback when the reader is supplied. Legacy pasted snippets lacking the companion reader retain their previous unverified Contents-only behavior in auto/contents mode; do not rely on that compatibility path for a large or suspect response. Pass the original tool client (or omit the client argument); do not pass `canonicalIndexReader(tools)` as the writer client. The immutable-blob path checks text against tracked Git object hash and byte length; stale original pins, incomplete metadata and altered bytes fail before the writer is called. The original client still performs the same ancestry checks and non-force atomic publication. This is a read-path choice, not a new approval or lock; it does not by itself bypass connector write-payload limits; the atomic writer’s separate staged-blob transport reduces aggregate tree requests. The offline literal-checkpoint tests exercise a synthetic index over 1 MiB, a disjoint retry, exact text preservation, and rejection of truncated content and incorrect pins.

### Singleton lease publication when the branch moves quickly

The optional [conditional singleton lease helper](../scripts/connector_singleton_lease.js) automates the Contents API fallback below. Use it only after reconciling any earlier ambiguous Git-ref attempt; it never creates or releases a normal identity and never retries a potentially published write. Paste the first three functions into one Code Mode execution:

```js
text(await mutateSingletonLease({
  identity:"organizer", action:"claim", runId:"<unique invocation ID>",
  onIntent: record => text({intent:record}),
  onCommitted: record => text({committed:record})
}));
```

Only `status: "claimed"` confirms both the reachable claim commit and the matching lease at an observed main revision. Preserve both original lease fields. After publishing and verifying substantive work, call the same helper with `action:"release"`, the same `runId`, and the exact original `claimedAt`; only `status:"released"` confirms release. It verifies deletion at the reachable release commit, so a successor's later claim is not a failure. The intent callback emits the exact intended lease and previous blob before the mutation; the commit callback emits the returned SHA before verification. Neither alone establishes ownership or release. If verification was interrupted after a SHA was returned, call `reconcileSingletonLease({identity,action,commit,lease})` with that exact emitted commit record. This is read-only. If the write itself returned no SHA, inspect the remote lease and history for the exact intent before any new mutation; never invent a commit or blindly retry. Run `node scripts/connector_singleton_lease.js` for offline regression cases covering conditional claims, expiry, races, ambiguous responses, exact ownership and successor claims. No new lock or research gate is introduced.

The Git-tree/non-force ref procedure above remains the default. If a candidate ref update fails, reconcile that exact candidate against the latest remote branch and role lease before any new write. For an **absent singleton role lease**, the Contents API's `create_file` is a conditional, non-force commit on the live branch: it must fail if the exact lease path already exists. This avoids losing to unrelated branch changes between tree construction and ref publication. Use a fresh UTC claim time and unique run ID, only after the latest read confirms the role is available; verify the returned commit is reachable and the current lease matches both fields before doing role work. For an **existing expired singleton role lease**, `update_file` with the exact current lease blob SHA is the corresponding conditional replacement on the live branch. Read the lease afresh, validate its nonempty `run_id` and timezone-qualified `claimed_at`, and use the actual UTC clock to confirm that its original claim is at least 100 minutes old. Only then construct a fresh unique lease and call `update_file` with `sha` equal to the blob just read. A changed or missing blob is a conflict, not authorization to overwrite or recreate it; re-read and reassess eligibility. Confirm the returned commit is reachable and the current lease matches both new fields. Never use unconditional replacement, use this shortcut to create a normal identity, or replace a young, malformed or future-dated lease. For singleton release, after substantive work is published and verified, a fresh `fetch_file` must match both original lease fields; `delete_file` with that exact current blob SHA performs a conditional deletion. Verify the returned release commit is reachable and the path is absent at that commit, even if a successor has already claimed. A failed or ambiguous write must be reconciled, not blindly repeated. The normal-agent 70-minute release rule is unchanged.
