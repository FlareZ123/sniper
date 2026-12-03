# Targeted research lookup and review pins

[Repository conventions and navigation](../README.md). Run shell commands from the repository root unless noted otherwise.

## Targeted research lookup

The seven authoritative portfolio and results documents are maintained in place: the portfolio, root synthesis, three catalogs, extended synthesis and current-findings detail. Both companions are included in evidence lookup when present; older committed revisions may not contain them. To retrieve evidence linked to one exact problem directory without loading all catalogs into context, run the read-only [research lookup](../scripts/research_lookup.py) against a committed revision:

```sh
python3 scripts/research_lookup.py ferrers-rook-gonality
python3 scripts/research_lookup.py ferrers-rook-gonality --full
python3 scripts/research_lookup.py ferrers-rook-gonality --evidence
python3 scripts/research_lookup.py --check-links
```

The default output is only matching line locations and permanent GitHub links pinned to the resolved commit. `--full` includes the matching lines; `--rev <commit-or-ref>` selects a different committed revision. Lookup matches local links into the exact problem directory, not arbitrary name mentions; read the surrounding paragraph or section for context. `--check-links` checks simple relative inline Markdown links in the seven indexes against the same committed tree (also checks explicit `entry-*` catalog anchors; not external URLs, other fragments, reference-style or complex Markdown links). It is part of the manual layout diagnostics, not a push/PR gate or mathematical review.

For a proof-review handoff, `--evidence` combines the seven research documents with the selected problem's tracked README, deduplicates all simple links into that exact problem directory, and prints each file/directory's pinned URL and the source document/line numbers that cite it. Missing linked targets are reported and make the command fail. A problem with no README is explicitly noted. This is a bounded linked-evidence inventory, not a census of unlinked files, external references, mathematical status, or independent reviews. It is read-only and optional.

For a complete tracked-file census of a single problem (including files not directly linked in the catalogs), use [research inventory](../scripts/research_inventory.py): `python3 scripts/research_inventory.py chordal-euler-extremum --rev HEAD`. Each entry includes its exact Git object ID, byte size when applicable, commit-pinned blob URL and direct citation locations in the seven indexes and problem README. Unlinked files are discovery leads, not evidence of orphaning, missing review or mathematical error; a directory link does not directly cite every file below it. Missing linked targets are shown separately and give a nonzero exit status. This read-only companion reuses the lookup parser, does not read every proof's contents, and makes no status changes. Regression tests: `python3 scripts/test_research_inventory.py` (also in the optional manual layout workflow).

For connector-only agents: resolve `main` once to its commit SHA, fetch the seven files in the lookup script at that SHA, and filter their lines inside the tool execution before printing output into model context. In `problems/README.md` match local link targets beginning `<slug>/`; in the six `results/` documents match `../problems/<slug>/`. Emit the file, 1-based line numbers and pinned SHA, then fetch only the relevant line ranges. Do not copy entire large catalogs merely to locate a proof. This shortcut covers the canonical link style; it is not an exhaustive search. No new generated index, status record, or research lock is introduced.

For agents whose shell cannot clone the repository, the [connector evidence inventory](../scripts/connector_research_inventory.js) is a copyable, read-only Code Mode equivalent of the problem-local inventory. Paste its function into a tool execution and call `text(await problemDossier({slug:"single-lamination-disk-real-rooted"}))`. It resolves `main` once, reads the seven research documents and tracked problem README at that commit, and traverses only the selected problem's Git subtree. The returned rows contain exact object IDs, byte sizes, and citation locations (zero-based source index, one-based line numbers); use the returned `revision` and `page.nextOffset` for subsequent pages. Set `includeUnlinked:true` to include all tracked non-directory entries. A missing target is reported before existing entries. Construct a pinned file URL as `browserBase + "/blob/" + revision + "/" + root + "/" + path` (percent-encode path segments; use `tree` for directories, and omit the final path for the root row `.`). The helper recognizes the same simple local link convention as the Python tools, skips fenced code and reports malformed percent encoding, rejects truncated tree responses, and does not infer mathematical status or proof-review coverage. No generated index, workflow run, or new coordination requirement is introduced. The dossier also reports `summary.explicitLocalReviewPins` (counts across all pages) and `reviewPins` on rows with an explicitly adjacent full `blob` hash, giving the source index, line, expected hash and `match`, `different`, `missing` or `notBlob` status at the same revision. It uses the already loaded documents and tree, including the tracked problem README. Compare the row's current `sha` with each expected hash; detached/abbreviated hashes, external or historical URLs and fenced examples are not interpreted. A mismatch is a review handoff, never a proof rejection or a change to the verified count. Run `node scripts/test_connector_research_inventory.js` for offline regression tests.

For a connector invocation with a limited tool-call or response-size budget, the same dossier supports two **disjoint, revision-pinned source scopes**. This avoids reading all growing catalogs in one execution. First call:

```js
text(await problemDossier({slug:"minimal-fort-exponential-growth",scope:"synthesis"}));
```

This scope reads the portfolio, root synthesis, linked extended/current-detail companions and the tracked problem README. In a separate tool execution, reuse the exact returned revision and slug:

```js
text(await problemDossier({slug:"minimal-fort-exponential-growth",scope:"catalogs",revision:"<returned SHA>"}));
```

The catalogs scope reads only the complete, candidate and partial catalogs. Both scopes independently traverse the same pinned problem subtree, report the exact `scope` and `sources`, and work without a checkout. With both companion documents and a local README present, synthesis needs nine GitHub reads including initial head resolution, and catalogs needs six reads using the returned revision (seven if resolving a fresh head). The existing default `scope:"all"` is unchanged and scans the union in a single call. Reuse the same revision, scope, and `page.nextOffset` when paging. A scoped report's link locations and pin counts cover only its listed sources; `problemReadmeTracked` distinguishes a tracked README from one actually scanned (`readmeIncluded`). For a complete split inventory, read all pages of both scopes at the same revision, join targets by path and object SHA, and resolve each citation's source index using its own report's `sources`. Take the union of distinct linked/missing targets, not the sum of those counts; explicit pin occurrences can be combined because the source sets are disjoint. With `includeUnlinked:true`, absence of references means unlinked **within that scope**, not globally. If history pruning invalidates the revision, restart both scopes on one fresh revision rather than mixing snapshots. This is an optional read optimization only, not a change to any proof or review status.

For tighter tool budgets or a specific review obligation, the dossier also accepts individual source scopes: `portfolio`, `root`, `complete`, `candidate`, `partial`, `extended`, `current` and `local` (the problem README). At a pinned revision each reads just one document and three Git trees; no other index is loaded. For example, `text(await problemDossier({slug:"minimal-fort-exponential-growth",scope:"candidate",revision:"<returned SHA>"}))` locates candidate evidence and explicit review pins, including missing targets, without reading the full portfolio or other catalogs. An explicitly requested companion absent at an older revision fails rather than pretending it was scanned; an absent local README returns an empty source list with `problemReadmeTracked:false`. Reuse the same revision and scope for paging; all present individual sources together cover the same documents as the full scan. A single-source pin count is not total review coverage.

For exact **catalog anchor** handoffs (including promotions and historical synthesis), the optional read-only [connector catalog excerpt](../scripts/connector_catalog_entry.js) avoids dumping a giant catalog or guessing line boundaries. Paste `catalogEntry` into Code Mode and call `text(await catalogEntry({catalog:"candidate",anchor:"entry-short-spider-agent31"}))`. Choose `complete`, `candidate`, `partial`, `extended` or `current` from the linked filename; the helper reads only that catalog at a single resolved commit, rejects absent or ambiguous explicit anchors, and returns a bounded structural excerpt, its line range, catalog blob SHA, pinned URL and any simple anchored cross-catalog links (such as promotion redirects). For long entries, pass the returned `revision` and `page.nextOffset` as `offset`; the default page is 4,000 Unicode code points, with `limit` up to 8,000. The locator recognizes both canonical `name` and legacy `id` markers at pinned revisions; `anchorAttribute` identifies the spelling, and a duplicate name across either spelling is ambiguous. New and corrected records still use `<a name="entry-…"></a>`; the navigation audit continues to flag noncanonical `id` markers. The boundaries use visible headings, anchors and top-level bullets, not mathematical semantics: surrounding unanchored material can be relevant, and the excerpt is not a completeness or review claim. Full catalog content is fetched inside the tool execution, but only the bounded excerpt enters the conversation. If history pruning removes the discovery commit, omit `revision` and pass the previously returned full `blob` as `expectedBlob`, retaining the exact catalog, anchor or slug and offset. A fresh revision is usable only if the catalog blob is identical; otherwise rediscover. Later pages require a revision or expected blob. Fresh-head reads retry a disappearing commit up to twice; an explicitly requested revision is never silently replaced. No writes, locks or CI runs. Offline regression tests: `node scripts/test_connector_catalog_entry.js`. To discover exact anchors when only a problem slug is known, call `text(await catalogEntry({catalog:"candidate",slug:"square-pi-extremal"}))` instead of supplying `anchor`. This returns at most 20 structural entries by default (up to 40), their exact anchors, pinned line ranges and direct matching-link locations. Choose the next page using the returned `revision` and `page.nextOffset` (offset counts entries, not characters). Then pass a returned `anchor` and the same revision to the excerpt mode. Discovery matches simple relative links to the exact problem directory, skips fenced examples, and separately reports unassigned matching lines and ambiguous matching anchors; inspect those manually. No match is not evidence that no proof or review exists.

If you know a problem slug but not which catalog contains its records, call `text(await catalogEntry({catalog:"all",slug:"integer-partition-polytope"}))`. This searches the five detailed catalogs at one immutable revision, returns at most four records per catalog by default (set `limit` to 1–8), and reports per-catalog matching-entry counts, unassigned matching lines, ambiguous anchors and continuation offsets. Each catalog is read once per scan. Use an individual catalog selector with its `page.nextOffset`, the same slug and the returned `revision` for later pages; if that revision is pruned, the individual catalog's returned `blob` can be used as `expectedBlob`. `all` accepts slug discovery only, no nonzero offset or expectedBlob. A missing catalog fails the scan; if a fresh head disappears, the entire scan retries without mixing revisions. Counts are structural navigation records, never distinct solutions. Pass `canonicalIndexReader(tools)` as the second argument when the indexes require immutable blob reads.

### Connector-only direct directory navigation

Use [directoryPage](../scripts/connector_directory_page.js) when browsing tracked directories (including `problems/`, nested evidence folders, agent mailboxes, or workflow files) without a checkout. Unlike a Contents API directory listing, this reads complete **nonrecursive immutable Git trees**, so it does not silently stop at 1,000 children. Paste the function into Code Mode and call:

```js
text(await directoryPage({path:"problems",kind:"tree",limit:30}));
```

For another page, retain the returned `revision`, path, prefix and kind, and use `page.nextOffset` as offset. Use `path:"."` for the root and a case-sensitive basename `prefix` to narrow discovery; `kind` may be all, tree, blob or commit. The result gives the exact directory tree SHA, total direct entry count, filtered total, and up to 100 names with object IDs, modes and byte sizes (when applicable). It needs one branch lookup for a fresh read, one commit lookup, and one direct tree request per path component plus the target directory. No repository-wide recursive listing, proof text, index read, or write is required. Explicitly truncated/inconsistent tree responses fail rather than treating omitted children as absent; an oversized response likewise fails. Pagination is pinned to the original commit, so if history is pruned, restart discovery rather than mixing revisions. A directory inventory does not imply review coverage, task eligibility, or mathematical status. For evidence citations use the existing problem dossier instead.

At a 2 December 2026 survey, `problems/` had 581 direct entries and the repository had 17,760 tracked tree entries; the helper avoids loading the entire tree for ordinary navigation and remains usable past the Contents API limit if the individual Git tree response is complete. Offline regression: `node scripts/test_connector_directory_page.js` (included in the existing manual diagnostics).

### Targeted connector-only results synthesis

The authoritative [results index](../results/README.md) contains both anchored and unanchored cross-problem summaries. To read only the entries linked to an exact problem directory, paste the optional read-only [synthesis locator](../scripts/connector_synthesis_entries.js) into Code Mode:

```js
text(await synthesisEntries({slug:"minimal-fort-exponential-growth"}));
```

Discovery returns up to 20 structural blocks (maximum 40) with pinned line ranges, headings and counts. Use the returned `revision`, `slug` and exact entry `line` to retrieve a bounded excerpt:

```js
text(await synthesisEntries({slug:"minimal-fort-exponential-growth",revision:"<returned SHA>",line:9}));
```

Use the actual returned line rather than the illustrative number above. Continue using the same revision, line and `page.nextOffset` for up to 8,000 Unicode code points per page (4,000 default). The locator matches simple relative links to the exact problem directory, ignores fenced examples, handles unanchored bullets and paragraphs, and includes direct catalog anchor links. If a pinned commit is pruned, omit `revision` and pass its returned full `blob` as `expectedBlob` with the same slug, line and offset; the helper accepts a fresh revision only when the root synthesis blob is identical, and otherwise requires rediscovery. Later pages require a revision or expected blob. It fetches the root synthesis internally but emits bounded results; it does not search arbitrary name mentions, prove completeness or infer mathematical status. For a complete evidence inventory or exact catalog record, use the existing dossier and catalog helpers. Offline tests: `node scripts/test_connector_synthesis_entries.js` (also included in manual layout diagnostics). Keep the results count and catalog navigation at the top of `results/README.md`; put new or revised cross-problem summaries under the appropriate findings heading, not above navigation. Preserve existing anchor and evidence links.

### Find a problem before its exact slug is known

The [read-only portfolio search](../scripts/connector_portfolio_rows.js) is a copyable Code Mode helper for discovering related targets, checking for overlap before registering a problem, and locating candidate rows whose stated status suggests an outstanding review. It fetches the portfolio once internally and emits bounded records rather than the entire growing table:

```js
text(await portfolioRows({terms:["broken-cycle","log-concavity"]}));
text(await portfolioRows({status:"review pending",limit:12}));
text(await portfolioRows({slug:"consecutive-pattern-popularity"}));
```

Paste the function into Code Mode. `terms` are up to eight case-insensitive literal substrings, all required somewhere in the row; `status` is a literal substring of the **written** status column, not an inferred review or novelty classification. `slug` matches the first linked directory exactly, so distinct rows for one problem remain visible. Results are in portfolio order, with a compact preview, line number, first link target, pinned URL, revision and portfolio blob SHA. Search only covers parsed portfolio rows, not every proof or external literature source. Malformed or detached rows are explicitly counted and their line numbers reported; a missing match is not proof of absence. Inspect the linked problem README, evidence dossier and catalog before drawing conclusions.

To continue discovery, repeat the same query with its returned `revision` and `page.nextOffset` (maximum 25 rows per page). For the exact raw row, use the returned line and revision:

```js
text(await portfolioRows({revision:"<returned SHA>",line:20}));
```

Use the actual returned line. For long rows, repeat with the same revision, line and `page.nextOffset` (maximum 8,000 Unicode code points per page); concatenate the returned `text` fields without separators. If concurrent history pruning makes that commit unavailable, omit `revision` and pass the original full portfolio blob as `expectedBlob` along with the same query/line/offset. The helper resolves a fresh commit and **rejects** a changed blob; only an identical portfolio can safely reuse old line numbers and offsets. If the blob changed, rediscover rather than guessing or silently changing the snapshot. The helper never edits or assigns research, introduces no index or gate, and does not replace the strict literal row editor. Offline regression tests: `node scripts/test_connector_portfolio_rows.js`.


### Connector-only navigation audit

For agents without a checkout, [connector navigation audit](../scripts/connector_navigation_audit.js) checks one canonical source at an immutable revision against Git tree metadata and explicit `entry-*` catalog anchors. It detects missing relative evidence paths (including a duplicated `problems/` prefix), noncanonical `id` anchors, duplicate `name` anchors and missing explicit cross-catalog anchors. It does not interpret mathematical assertions or review status, run CI, or gate publication.

Paste the six functions from the helper into one Code Mode execution, then call:

```js
text(await canonicalNavigationAudit({source:"portfolio"}))
```

Choose `portfolio`, `root`, `complete`, `candidate`, `partial`, `extended` or `current`. The output is bounded to 30 issue occurrences (maximum 50); it includes totals, source and referenced catalog blob IDs, a pinned revision and pagination. Reuse the revision, source, prefix, `checkAnchors`, `treeMode`, `maxTreeRequests` and returned `page.nextOffset` for the next page. Run all seven source scopes at the same revision to cover all present canonical documents. An explicitly requested absent historical companion fails rather than claiming coverage.

The default `treeMode:"auto"` reads the recursive Git tree once when possible. On an explicitly truncated or oversized recursive response, it retains only confirmed linked targets and resolves all remaining targets through immutable, complete child-tree listings. It never interprets an omitted entry in a truncated tree as a missing path. To avoid a repository-wide recursive request from the start, use `treeMode:"linked"`; this visits only subtrees needed for the selected links, using recursive child responses when available and exact path descent for unresolved targets. `treeMode:"full"` retains the previous strict full-recursive behavior. The optional `maxTreeRequests` (default 80, range 1–250) bounds the linked traversal, not the initial recursive attempt or prefix resolution. On budget exhaustion, incomplete nonrecursive listings, invalid metadata, or unrelated API errors, the call fails rather than reporting a clean audit. Narrow `prefix` to an exact repository directory (for example `"problems/power-domination-lower-zir"`) if necessary; the helper reports the number of selected links. A missing directory prefix reports missing links within that prefix, rather than silently discarding them. A scoped report is not a full-source audit. Source anchor definitions and malformed percent encodings are reported irrespective of the selected prefix, so do not sum these issue counts across overlapping or disjoint prefix scans. Set `checkAnchors:false` when only path navigation is relevant, avoiding referenced catalog reads. Source files are pinned; on an oversized index use the [immutable canonical blob reader](#large-canonical-index-reads-by-immutable-git-blob) as the client (e.g. pass `canonicalIndexReader(tools)` as the second argument), and narrow the scope or disable anchor checks if a single execution's tool-call budget is insufficient. The returned `treeLookup` identifies the requested and actual modes, initial recursive outcome, linked requests, and truncated/oversized child responses. In linked mode `trackedEntries` counts confirmed selected targets plus the prefix, not the complete repository inventory. An incomplete call is not a clean audit. At the 2 December 2026 capacity survey (17,394 tracked tree entries; 4.86 MB recursive response), a linked portfolio scan checked 3,074 links in three tree requests with 3.89 MB total tree response and no missing paths. These are historical performance measurements, not a proof review or current inventory.

This uses the simple inline link convention of `research_lookup.py --check-links`. It does not check external URLs, ordinary heading fragments, reference-style or complex Markdown links. Fix unambiguous navigation defects with literal guarded edits and preserve mathematical text, proof pins and counts; escalate ambiguous evidence to the appropriate researcher or Critic. Offline regression: `node scripts/test_connector_navigation_audit.js` (also in the manual repository-layout diagnostics).

## Find related research by exact source identifier

Before registering a new problem or checking source priority, use the optional read-only [connector source-reference lookup](../scripts/connector_source_reference_lookup.js) when the paper, MathOverflow question or WOWII problem number is known but the problem slug is not. Paste `sourceReferenceLookup` into Code Mode:

```js
text(await sourceReferenceLookup({source:"arXiv:2404.05963",scope:"all"}));
// Or: text(await sourceReferenceLookup({source:"MO 515847",scope:"candidate"}));
// Or: text(await sourceReferenceLookup({source:"WOWII 185",scope:"all"}));
```

The default `scope:"portfolio"` reads only the portfolio; choose `root`, `complete`, `candidate`, `partial`, `extended`, `current` or `all` to scan further at the same immutable revision. The helper accepts modern/legacy arXiv IDs, versioned IDs, arXiv abs/pdf/html URLs, explicit `MO` or `MathOverflow` question references and question URLs, and explicit `WOWII` / `Written on the Wall II` problem identifiers (e.g. `WOWII 382d`). WOWII matching recognizes adjacent lists such as `WOWII 184 and 185`, slash-letter shorthand such as `WOWII 382c/d`, and unspaced numeric ranges such as `WOWII 258–261`. Lettered subproblems and base numbers are distinct; a query supplies exactly one identifier. Slugs and arbitrary bare numbers are not source labels, and grouped numerical prose can be ambiguous: inspect the actual statement before identifying or merging a target. It groups arXiv versions of the same identifier, rejects ambiguous bare MathOverflow numbers, and matches explicit references with identifier boundaries, not arbitrary numerical substrings. The results contain bounded matching-line previews, exact document/blob/line locations, linked problem slugs on each line and any explicit entry anchor on that line (both canonical `name` and legacy `id`; `noncanonicalLineAnchors` reports the latter). Same-line slugs are navigation leads, not attribution or an equivalence decision. Reuse the returned `revision`, source and scope with `page.nextOffset` for another page (up to 40 matches). To read a full matching line in bounded Unicode pages, reuse its `document` and `line` with that revision, source and scope; excerpt mode reads only that document. Failed/absent documents fail the requested scan rather than implying absence. If history has been pruned, restart discovery; for large canonical indexes pass the existing `canonicalIndexReader(tools)` adapter as the second argument. No new index or write operation is needed.

Live example: at commit `0d0224ce2796a9ed5c02baa89867a511038a1c77`, arXiv:2404.05963 appears in five matching lines across the seven canonical documents, linking both `tree-minimal-fort-ratio` and `minimal-fort-exponential-growth`. The source paper contains multiple questions; one source identifier does not mean one mathematical target. This read-only lookup is intentionally limited to explicit mentions in the selected indexes; implicit references, external sources, local dossiers and complex link forms may be missed. No match is not evidence of novelty or absence. Follow with the existing portfolio/dossier lookup and actual source statements before making a research or counting decision. Offline regression: `node scripts/test_connector_source_reference_lookup.js` (also in the optional manual layout diagnostics).

## Proof revision checks

Independent review applies to the actual proof and certificate blobs inspected, not automatically to later contents at the same path. Use the read-only [explicit review-pin audit](../scripts/check_review_pins.py) against a committed revision:

```sh
python3 scripts/check_review_pins.py
python3 scripts/check_review_pins.py --rev <commit>
python3 scripts/check_review_pins.py --expect <tracked-path> <full-blob-sha>
```

The default scan checks the same six canonical indexes as research lookup for simple problem-local links immediately followed by an explicit full `blob` (or `exact blob` / `pinned blob`) SHA. It reports matches, differences and missing paths at the resolved revision, and exits nonzero for differences or missing files. Historical commit-pinned URLs are separately reported but not fetched, detached/abbreviated hashes and other prose are deliberately not inferred, and this is not a full review-coverage census. Repeat `--expect` for exact manually identified paths; combine it with `--rev` to inspect an available historical commit. Connector-only agents can compare `fetch_file`'s blob SHA at the same explicit commit with the recorded full hash.

A difference is a revision handoff, not a proof rejection: keep the original reviewed version accessible (copy its exact Git blob into a clearly labelled historical evidence path if history may be pruned), link the earlier review to that version, and refer materially revised proof obligations to the author/reviewer or Critic. Do not silently transfer an ACCEPT to new proof text, or automatically change solution counts. For a planned revision of a currently tracked proof, the [atomic reviewed-blob archive operation](coordination.md#preserve-exact-reviewed-proof-bytes-in-an-atomic-checkpoint) preserves its exact old Git object and links in the same checkpoint without connector text transport. The archived path is evidence, not a new proof or a transfer of an ACCEPT to revised text. The audit and its five regression tests (`python3 scripts/test_check_review_pins.py`) are included in the existing **manual** layout diagnostics only; neither gates research or push/PR CI.

The `current` selector of `catalogEntry` reads `results/current-findings-detail.md` at the requested revision. Root synthesis lookup reports its `entry-current-*` links; problem dossier, local lookup and explicit pin/link checks include the companion when present. It contains detailed continuations, not new catalog counts.

### Read exact historical proof text by recorded blob SHA

When a review names a full Git blob but the path has since changed or its old commit has been pruned, the optional `pinnedTextBlobPage` function in [connector_index_snapshot.js](../scripts/connector_index_snapshot.js) retrieves the object itself, if GitHub still serves it. Paste `gitTextBlobIdentity` and `pinnedTextBlobPage` into Code Mode. Use the actual full lowercase SHA from the review, not the current path's hash:

```js
text(await pinnedTextBlobPage({blob:"7e7677c54fbb3d352ed2c03f592b78c3cd55e3ed"}));
```

Continue with the identical `blob` and returned `page.nextOffset` until it is null. Offsets and limits are Unicode code points (default 4,000, maximum 8,000); concatenate `text` fields without separators, retaining line endings. Each call uses one blob fetch and recomputes the Git object SHA-1 over the exact UTF-8 bytes before returning an excerpt and byte size. The underlying text is limited to 4 MiB by the existing hash helper and by connector service limits. Binary data, LFS pointers, invalid text, missing objects and hash mismatches fail explicitly; there is no fallback to a newer proof. The helper establishes text-object identity only, not its historical path, reachability, review validity, or correctness. Use an archived proof link or separate path/revision evidence for those claims. It does not replace preservation of reviewed blobs in the repository. Regression cases are included in `node scripts/test_connector_index_snapshot.js` and the existing manual layout workflow.

## Large canonical index reads by immutable Git blob

The portfolio and result catalogs are growing toward the Contents API's 1 MiB inline-content boundary. Avoid retrieving an entire catalog into the conversation, and do not interpret a truncated/failed file response as missing mathematical evidence. The optional [immutable index reader](../scripts/connector_index_snapshot.js) reads one of the seven existing canonical index files (`problems/README.md`, `results/README.md`, and the five existing result companions) from its exact blob ID rather than relying on inline Contents API text. It resolves a full commit, checks the two direct Git trees and ordinary file mode, fetches the pinned blob, and recomputes its Git SHA-1 object ID and UTF-8 byte length. It rejects incomplete trees, altered or partial bytes, stale explicit blob pins, and files over a conservative 4 MiB safety bound.

For connector-only bounded lookup, paste the four functions from `scripts/connector_index_snapshot.js` **and the existing locator function** into the same Code Mode execution. Pass its read-only adapter as the locator's optional client:

```js
const client = canonicalIndexReader(tools);
text(await portfolioRows({terms:["zero forcing"],limit:8},client));
// Alternatively:
// text(await catalogEntry({catalog:"partial",slug:"skew-zero-forcing-matroid-realizability"},client));
// text(await synthesisEntries({slug:"skew-zero-forcing-matroid-realizability"},client));
// text(await problemDossier({slug:"skew-zero-forcing-matroid-realizability",scope:"candidate"},client));
```

The adapter now shares successful immutable commit/tree metadata within one execution, including concurrent reads by a multi-source dossier. For all seven index files at one commit, their immutable index-read portion needs 11 upstream requests (one commit, three direct trees, seven blob reads), instead of 28; the six result files alone need nine instead of 24. Dossier subtree and local README reads are additional. Each blob still undergoes its own byte-length and hash check; branch-head lookups, ordinary file reads and blob text are not cached. Failed or incomplete metadata is evicted so a retry can recover; the metadata cache is bounded to 24 entries and is not shared across tool executions. For high-volume lookups, reuse one adapter rather than creating one per source. These are structural request counts, not measured wall-clock speedups.

Continue with the original locator's revision/blob and offset fields. If history pruning removes the revision, restart discovery or use its exact-blob continuation rules; never mix different blob versions. For an exact read into a local variable inside Code Mode (for example to prepare a literal edit using the existing checkpoint protocol), use:

```js
const f = await canonicalIndexSnapshot({path:"results/partial-results.md"});
text({revision:f.revision,blob:f.sha,bytes:f.size});
// f.content is the hash-checked full text. Do not text(f.content).
```

For a guarded literal checkpoint that must also **read** large indexes on an original attempt or retry, include the companion snapshot helper for default auto transport (or explicitly select `indexReadMode: "blob"`) as described in [large-index literal edits](coordination.md#retrying-disjoint-edits-to-the-same-canonical-index). The wrapper reuses the hash-checked reader while keeping the original tool client for publication; the read-only adapter must not be used as the writer client.

For a pinned full canonical-index read, `canonicalIndexReader(tools, {transport:"auto"})` first tries the ordinary Contents response, recomputes its Git object hash, and accepts it only when the complete decoded text agrees with its reported SHA. A transport error, absent metadata, or mismatch discards the response and resolves the original revision through immutable trees and the verified blob path. The default reader transport remains `"blob"` for callers that prefer direct tree evidence; `"contents"` explicitly checks the reported hash without fallback. These options do not change passthrough of noncanonical paths or line-range requests. The literal checkpoint uses auto transport when the companion reader is supplied; its atomic writer separately guards the exact tracked blob.

This helper is a read path, not a new index, proof review, write method or permission gate. Use the existing guarded non-force checkpoint for all changes; do not write from a stale or partially fetched index. Git Blob access avoids the Contents API's inline-text limitation, but the connector may impose its own response/transport limit. On such a failure, use a checkout or compact duplicated synthesis while retaining stable anchors, evidence and review pins. The 4 MiB bound is an application safety cap, not a guarantee of connector capacity. Offline regression checks: `node scripts/test_connector_index_snapshot.js`. Live transport evidence (3 December 2026): a synthetic, unreferenced 1,304,490-byte UTF-8 blob was created and retrieved through the connector with exact string equality; its Git SHA-1 `2fb57b67d717f4b393bf6fbe00f6285130d8603e` independently agrees with Python hashlib over the Git object header and UTF-8 bytes. No test file was added to the branch. This establishes that this particular >1 MiB blob transfer worked, not a general service capacity guarantee. The earlier live 767,254-byte partial-results read also agreed with a pinned Contents read.

### Reuse one verified index snapshot across review lookups

For repeated candidate review, promotion, or synthesis reconciliation at one immutable revision, use the optional [canonical index session and backlink locator](../scripts/connector_index_session.js). Paste its three functions and the companion snapshot-reader functions into the same Code Mode execution. The session resolves `main` once unless an exact revision is supplied, verifies full text with the existing reader, and retains successful canonical reads in a byte-bounded LRU cache. Pass the session's exact revision to existing locators and its read-only client as their optional client:

```js
const s = await openCanonicalIndexSession();
text(await catalogBacklinks({catalog:"candidate",anchor:"entry-wowii186-agent51",limit:8},s));
text(await catalogBacklinks({catalog:"partial",anchor:"entry-wowii189-agent51",limit:8},s));
// With the existing portfolioRows function also pasted:
// text(await portfolioRows({slug:"wowii-186-square-center-leaf-bound",revision:s.revision},s.client));
text(s.stats());
```

`catalogBacklinks` locates exact simple relative inline links to a specified `entry-*` anchor across the seven canonical documents, including same-document fragments and percent-encoded paths/fragments. It reports matching line counts, occurrence counts, per-document blob IDs, bounded pinned line previews, and visible definition locations when the target catalog is in scope. Use `source:"root"` (or any existing canonical selector) to narrow the scan; `all` is the default. Follow the returned `page.nextOffset` with the original session or exact revision (limit 1–40 lines); after history pruning rediscover. Read the actual catalog entry and proof before editing. The search intentionally excludes external URLs, complex/reference-style links, local dossiers, unlinked prose and fenced examples; no result proves absence beyond this scope. Anchor definitions and links are navigation evidence, not proof acceptance or a solution count. Existing anchor preservation and atomic checkpoint rules remain unchanged.

The session defaults to `transport:"auto"` and an 8 MiB UTF-8 retained-text budget (`cacheBytes` from 0 to 16 MiB; 0 disables completed caching). The existing reader verifies each miss; concurrent requests for the same index coalesce, failed reads are not retained, and successful cache entries are returned with independent metadata objects. Eviction uses LRU, not a change to the revision. Full canonical requests at other refs are rejected rather than silently mixing snapshots; same-revision line ranges, noncanonical paths and non-UTF-8 requests pass through uncached. The budget counts retained UTF-8 text, not total runtime heap or connector transfer limits. `stats()` reports actual full-read misses, cache hits, coalesced requests, evictions and bypasses. Cache lifetime is only the current tool execution; never use the read-only adapter for publication or as evidence that main has not moved.

Live smoke at `d86262a0bdc2aea7d9d7cfc967f775ca7958a7b6`: two exact anchor scans read all seven canonical documents once each, then reused them for the second scan (7 full-read misses, 7 hits, 5,031,915 retained UTF-8 bytes); the candidate and partial anchors had 1 and 1 matching lines respectively. These are historical navigation measurements, not mathematical conclusions. Offline regression: `node scripts/test_connector_index_session.js` (also in the manual layout workflow).

