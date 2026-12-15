# Targeted research lookup and review pins

> **Current results are individual files in `results/records/`.** Tool examples below that name a result catalog, root synthesis entries, or detail shards are historical only. Run them on an explicit [pre-migration revision](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/docs/research-lookup.md); do not use their output as the live review queue.

[Repository conventions and navigation](../README.md). Run shell commands from the repository root unless noted otherwise.

## Targeted research lookup

Start with the exact problem row in [the portfolio](../problems/README.md), then its dossier. The individual record in [`results/records/`](../results/records/) identifies the distinct original, precise proof revision, and status. Older catalog excerpts are available historically; the commands immediately below describe the legacy lookup and should use an explicitly pinned old checkout for catalog coverage.

```sh
python3 scripts/research_lookup.py ferrers-rook-gonality
python3 scripts/research_lookup.py ferrers-rook-gonality --full
python3 scripts/research_lookup.py ferrers-rook-gonality --evidence
python3 scripts/research_lookup.py --check-links
python3 scripts/research_lookup.py --check-links --include-details
python3 scripts/research_lookup.py ferrers-rook-gonality --evidence --include-details
```

The local optional `--include-details` reads each complete tracked `results/catalog-details-YYYYMMDD-<suffix>.md` file directly linked by the canonical indexes at the same immutable revision, once per file. It does not recursively follow shard-to-shard links or scan unlinked files. In `--check-links` mode it also checks explicit `entry-*` anchors in the root and loaded shards, including backlinks; a missing shard is still an unresolved local link. Full linked files, including preserved historical account text, are scanned rather than only the linked sections. The manual repository-layout diagnostic uses this expanded scope. These are navigation and evidence checks, not research approval or mathematical verification.


The default output is only matching line locations and permanent GitHub links pinned to the resolved commit. `--full` includes the matching lines; `--rev <commit-or-ref>` selects a different committed revision. Lookup matches local links into the exact problem directory, not arbitrary name mentions; read the surrounding paragraph or section for context. `--check-links` checks simple relative inline Markdown links in the seven indexes against the same committed tree (also checks explicit `entry-*` catalog anchors; not external URLs, other fragments, reference-style or complex Markdown links). It is part of the manual layout diagnostics, not a push/PR gate or mathematical review.

For a proof-review handoff, `--evidence` combines the seven research documents with the selected problem's tracked README, deduplicates all simple links into that exact problem directory, and prints each file/directory's pinned URL and the source document/line numbers that cite it. Missing linked targets are reported and make the command fail. A problem with no README is explicitly noted. This is a bounded linked-evidence inventory, not a census of unlinked files, external references, mathematical status, or independent reviews. It is read-only and optional.

For a complete tracked-file census of a single problem (including files not directly linked in the catalogs), use [research inventory](../scripts/research_inventory.py): `python3 scripts/research_inventory.py chordal-euler-extremum --rev HEAD`. Each entry includes its exact Git object ID, byte size when applicable, commit-pinned blob URL and direct citation locations in the seven indexes and problem README. Unlinked files are discovery leads, not evidence of orphaning, missing review or mathematical error; a directory link does not directly cite every file below it. Missing linked targets are shown separately and give a nonzero exit status. This read-only companion reuses the lookup parser, does not read every proof's contents, and makes no status changes. Regression tests: `python3 scripts/test_research_inventory.py` (also in the optional manual layout workflow).

For connector-only agents: resolve `main` once to its commit SHA, fetch the seven files in the lookup script at that SHA, and filter their lines inside the tool execution before printing output into model context. In `problems/README.md` match local link targets beginning `<slug>/`; in the six `results/` documents match `../problems/<slug>/`. Emit the file, 1-based line numbers and pinned SHA, then fetch only the relevant line ranges. Do not copy entire large catalogs merely to locate a proof. This shortcut covers the canonical link style; it is not an exhaustive search. No new generated index, status record, or research lock is introduced.

For agents whose shell cannot clone the repository, the [connector evidence inventory](../scripts/connector_research_inventory.js) is a copyable, read-only Code Mode equivalent of the problem-local inventory. Paste its function into a tool execution and call `text(await problemDossier({slug:"single-lamination-disk-real-rooted"}))`. It resolves `main` once, reads the seven research documents and tracked problem README at that commit, and traverses only the selected problem's Git subtree. The returned rows contain exact object IDs, byte sizes, and citation locations (zero-based source index, one-based line numbers); use the returned `revision` and `page.nextOffset` for subsequent pages. Set `includeUnlinked:true` to include all tracked non-directory entries. A missing target is reported before existing entries. Construct a pinned file URL as `browserBase + "/blob/" + revision + "/" + root + "/" + path` (percent-encode path segments; use `tree` for directories, and omit the final path for the root row `.`). The helper recognizes the same simple local link convention as the Python tools, skips fenced code and reports malformed percent encoding, and does not infer mathematical status or proof-review coverage. An explicitly truncated recursive problem-tree response is discarded and reconstructed by walking complete direct trees at their immutable IDs. If a connector rejects the recursive response before exposing the truncation flag, retry the same revision with `treeMode:"direct"`. The report identifies `treeTraversal` (`recursive` or `direct`). Direct traversal rejects incomplete or inconsistent trees and is bounded to 100 expanded directories and 100,000 entries; no partial inventory is returned on failure. Use narrower direct directory navigation or a checkout beyond those bounds. A later page requires the original revision; retain the scope, inclusion option and tree mode when paging. No generated index, workflow run, or new coordination requirement is introduced. The dossier also reports `summary.explicitLocalReviewPins` (counts across all pages) and `reviewPins` on rows with an explicitly adjacent full `blob` hash, giving the source index, line, expected hash and `match`, `different`, `missing` or `notBlob` status at the same revision. It uses the already loaded documents and tree, including the tracked problem README. Compare the row's current `sha` with each expected hash; detached/abbreviated hashes, external or historical URLs and fenced examples are not interpreted. A mismatch is a review handoff, never a proof rejection or a change to the verified count. Run `node scripts/test_connector_research_inventory.js` for offline regression tests.

For a connector invocation with a limited tool-call or response-size budget, the same dossier supports two **disjoint, revision-pinned canonical source scopes** (with the default `includeDetails:false`). This avoids reading all growing catalogs in one execution. First call:

```js
text(await problemDossier({slug:"minimal-fort-exponential-growth",scope:"synthesis"}));
```

This scope reads the portfolio, root synthesis, linked extended/current-detail companions and the tracked problem README. In a separate tool execution, reuse the exact returned revision and slug:

```js
text(await problemDossier({slug:"minimal-fort-exponential-growth",scope:"catalogs",revision:"<returned SHA>"}));
```

The catalogs scope reads only the complete, candidate and partial catalogs. Both scopes independently traverse the same pinned problem subtree, report the exact `scope` and `sources`, and work without a checkout. With both companion documents and a local README present, synthesis needs nine GitHub reads including initial head resolution, and catalogs needs six reads using the returned revision (seven if resolving a fresh head). The existing default `scope:"all"` is unchanged and scans the union in a single call. Reuse the same revision, scope, and `page.nextOffset` when paging. A scoped report's link locations and pin counts cover only its listed sources; `problemReadmeTracked` distinguishes a tracked README from one actually scanned (`readmeIncluded`). For a complete split inventory, read all pages of both scopes at the same revision, join targets by path and object SHA, and resolve each citation's source index using its own report's `sources`. Take the union of distinct linked/missing targets, not the sum of those counts; explicit pin occurrences can be combined because the source sets are disjoint. With `includeUnlinked:true`, absence of references means unlinked **within that scope**, not globally. If history pruning invalidates the revision, restart both scopes on one fresh revision rather than mixing snapshots. This is an optional read optimization only, not a change to any proof or review status.

For tighter tool budgets or a specific review obligation, the dossier also accepts individual source scopes: `portfolio`, `root`, `complete`, `candidate`, `partial`, `extended`, `current` and `local` (the problem README). At a pinned revision each reads just one document and three Git trees on the ordinary recursive fast path; direct traversal can require additional trees. No other index is loaded. For example, `text(await problemDossier({slug:"minimal-fort-exponential-growth",scope:"candidate",revision:"<returned SHA>"}))` locates candidate evidence and explicit review pins, including missing targets, without reading the full portfolio or other catalogs. An explicitly requested companion absent at an older revision fails rather than pretending it was scanned; an absent local README returns an empty source list with `problemReadmeTracked:false`. Reuse the same revision and scope for paging; all present individual sources together cover the same documents as the full scan. A single-source pin count is not total review coverage.

### Follow exact linked detail sections in a problem evidence inventory

Catalog and synthesis compaction can forward secondary evidence and exact link-to-blob pin associations into bounded detail shards. The default dossier remains a direct-source inventory; an apparently unlinked artifact may still be cited in a full mathematical account. To include that evidence without reading all proofs, opt in to one-hop detail traversal:

```js
// Paste problemDossier and, for large indexes, the canonicalIndexReader helpers.
text(await problemDossier({slug:"ross-edge-reconstruction",scope:"candidate",
  revision:"c42b82b4b055bbfdbaa92e3b62843de8a421db2d",
  includeDetails:true,detailFiles:["catalog-details-20261204-organizer-capacity-0253.md"]},
  canonicalIndexReader(tools)));
```

Omit `detailFiles` to scan all exact shard sections linked by the selected result indexes at the resolved revision, within `maxDetailFiles` (default 24, range 1–64). Pass `detailFiles:[]` to discover the linked filenames and section counts without fetching the shards; select a bounded subset if needed. `linkedDetails` lists the unique forward-linked sections per file and the canonical source paths; `detailCoverage` identifies each actually scanned shard's blob, section count and linking sources. `detailComplete:true` means all recognized one-hop links in the selected results indexes were covered, not that every proof, review or reference is known. Scopes `local` and `portfolio` do not follow shards. Retain the same `revision`, `scope`, `includeDetails`, `detailFiles`, `maxDetailFiles`, `treeMode`, `includeUnlinked` and `page.nextOffset` on later pages.

For a fast first pass on a known problem, use `includeDetails:true, detailSelection:"problem-linked"` instead of an explicit `detailFiles` list. This follows only recognized detail links on a visible canonical line containing a simple relative link into the exact problem directory, or within the same uniquely anchored canonical entry of the complete, candidate or partial catalog. The synthesis documents use same-line routing only. Matching is literal, not a semantic search: a shard may contain additional references that are absent from its canonical record. The helper still reports all recognized links as `linkedDetails`, with `routedSections` and `routedFrom` for the focused selection. Only selected sections are scanned, even in a mixed file. `detailComplete` checks the total exact file/anchor pairs covered, not merely the number of files fetched; it remains false if any recognized pair is unscanned. No result or review is inferred from missing routes. For exhaustive navigation, use the existing `detailSelection:"all"` default, or discover with `detailFiles:[]` and scan all explicit file subsets. Preserve the chosen selection and other query parameters on every evidence page. A focused route is a convenience, never an approval gate or substitute for checking the complete dossier.

Only visible simple same-directory links to exact `catalog-details-YYYYMMDD-suffix.md#entry-*` anchors (optionally prefixed by `./`) are followed. A file is fetched once; only the sections reached by selected forward links are scanned, even if other sections in that file cite the same problem. Missing, duplicate or non-standalone selected anchors, unlinked requested filenames, and exhausted budgets fail rather than returning misleading complete coverage. Fenced examples are skipped; source indices and original one-based line numbers refer to the actual shard file. A direct link establishes reachability, not canonical ownership: for an exact owner/backlink review use the [review-pin census](#bulk-connector-review-pin-census). Shard-to-shard links are not traversed recursively. The optional `gitTextBlobIdentity` helper additionally recomputes each fetched shard's blob SHA.

With detail following enabled, different canonical source scopes can reach overlapping sections in the same shard. Do not sum their pin counts or treat shard occurrences as independent reviews. Merge evidence by target and pinned source location, or use one combined scope where the tool budget permits. This is a read-only navigation aid, not a new verification condition, mathematical status, or solution count. The local Python inventory and the default connector scope continue to report direct citations only.

For exact **catalog anchor** handoffs (including promotions and historical synthesis), the optional read-only [connector catalog excerpt](../scripts/connector_catalog_entry.js) avoids dumping a giant catalog or guessing line boundaries. Paste `catalogEntry` into Code Mode and call `text(await catalogEntry({catalog:"candidate",anchor:"entry-short-spider-agent31"}))`. Choose `complete`, `candidate`, `partial`, `extended` or `current` from the linked filename; the helper reads only that catalog at a single resolved commit, rejects absent or ambiguous explicit anchors, and returns a bounded structural excerpt, its line range, catalog blob SHA, pinned URL and any simple anchored cross-catalog links (such as promotion redirects). For long entries, pass the returned `revision` and `page.nextOffset` as `offset`; the default page is 4,000 Unicode code points, with `limit` up to 8,000. The locator recognizes both canonical `name` and legacy `id` markers at pinned revisions; `anchorAttribute` identifies the spelling, and a duplicate name across either spelling is ambiguous. New and corrected records still use `<a name="entry-…"></a>`; the navigation audit continues to flag noncanonical `id` markers. The boundaries use visible headings, anchors and top-level bullets, not mathematical semantics: surrounding unanchored material can be relevant, and the excerpt is not a completeness or review claim. Full catalog content is fetched inside the tool execution, but only the bounded excerpt enters the conversation. If history pruning removes the discovery commit, omit `revision` and pass the previously returned full `blob` as `expectedBlob`, retaining the exact catalog, anchor or slug and offset. A fresh revision is usable only if the catalog blob is identical; otherwise rediscover. Later pages require a revision or expected blob. Fresh-head reads retry a disappearing commit up to twice; an explicitly requested revision is never silently replaced. No writes, locks or CI runs. Offline regression tests: `node scripts/test_connector_catalog_entry.js`. To discover exact anchors when only a problem slug is known, call `text(await catalogEntry({catalog:"candidate",slug:"square-pi-extremal"}))` instead of supplying `anchor`. This returns at most 20 structural entries by default (up to 40), their exact anchors, pinned line ranges and direct matching-link locations. Choose the next page using the returned `revision` and `page.nextOffset` (offset counts entries, not characters). Then pass a returned `anchor` and the same revision to the excerpt mode. Discovery matches simple relative links to the exact problem directory, skips fenced examples, and separately reports unassigned matching lines and ambiguous matching anchors; inspect those manually. No match is not evidence that no proof or review exists.

For bounded detail shards, use the exact linked basename as the catalog selector (for example `catalogEntry({catalog:"catalog-details-20261204-organizer-0018-partial.md",anchor:"entry-overflow-partial-bounded-clique-width-domatic-partial-scope",revision:"c42b82b4b055bbfdbaa92e3b62843de8a421db2d"})`). `catalogLinks` in canonical excerpts and root synthesis excerpts includes simple same-directory detail-shard anchor links; follow them at the same revision and paginate as usual. The detail excerpt exposes its canonical backlink and proof links. The `all` selector still scans only the five canonical detailed catalogs: shards are linked continuations, not additional result records or counts. No directory-wide shard scan is needed.

If you know a problem slug but not which catalog contains its records, call `text(await catalogEntry({catalog:"all",slug:"integer-partition-polytope"}))`. This searches the five detailed catalogs at one immutable revision, returns at most four records per catalog by default (set `limit` to 1–8), and reports per-catalog matching-entry counts, unassigned matching lines, ambiguous anchors and continuation offsets. Each catalog is read once per scan. Use an individual catalog selector with its `page.nextOffset`, the same slug and the returned `revision` for later pages; if that revision is pruned, the individual catalog's returned `blob` can be used as `expectedBlob`. `all` accepts slug discovery only, no nonzero offset or expectedBlob. A missing catalog fails the scan; if a fresh head disappears, the entire scan retries without mixing revisions. Counts are structural navigation records, never distinct solutions. Pass `canonicalIndexReader(tools)` as the second argument when the indexes require immutable blob reads.

For problem-linked lines that are outside a uniquely anchored structural record, slug discovery also returns `unassignedMatches`: bounded previews centered on the matching link, immutable line URLs, and a reason (`no-recognized-record` or `ambiguous-anchor`). These are evidence leads, not inferred catalog records. The independent `unassignedPage` cursor uses `unassignedOffset` and `unassignedLimit` (default 8, range 1–20 for one catalog). Continue with the original `revision` or identical `expectedBlob`; for example, `catalogEntry({catalog:"partial",slug:"integer-partition-polytope",revision,unassignedOffset:previous.unassignedPage.nextOffset})`. The all-catalog scan returns at most two such previews per catalog by default (set `unassignedLimit` to 1–4) and identifies catalogs with additional unassigned pages; continue those individually. Use the pinned line URL or a pinned `fetch_file` line-range read for the full text. Neither absence of recognized anchors nor ambiguity implies absence of mathematical evidence.

### Connector-only direct directory navigation

Use [directoryPage](../scripts/connector_directory_page.js) when browsing tracked directories (including `problems/`, `results/records/`, nested evidence folders, agent mailboxes, or workflow files) without a checkout. Unlike a Contents API directory listing, this reads complete **nonrecursive immutable Git trees**, so it does not silently stop at 1,000 children. Paste the function into Code Mode and call:

```js
text(await directoryPage({path:"problems",kind:"tree",limit:30}));
```

For another page, retain the returned `revision`, path, prefix and kind, and use `page.nextOffset` as offset. Use `path:"."` for the root and a case-sensitive basename `prefix` to narrow discovery; `kind` may be all, tree, blob or commit. The result gives the exact directory tree SHA, total direct entry count, filtered total, and up to 100 names with object IDs, modes and byte sizes (when applicable). It needs one branch lookup for a fresh read, one commit lookup, and one direct tree request per path component plus the target directory. No repository-wide recursive listing, proof text, index read, or write is required. Explicitly truncated/inconsistent tree responses fail rather than treating omitted children as absent; an oversized response likewise fails. Pagination is pinned to the original commit, so if history is pruned, restart discovery rather than mixing revisions. A directory inventory does not imply review coverage, task eligibility, or mathematical status. For evidence citations use the existing problem dossier instead.

At a 14 December 2026 survey, `problems/` had 2,001 direct entries (2,000 dossier directories plus `README.md`) and `results/records/` had 1,560 direct files. Both exceed the GitHub Contents API's 1,000-child limit, so a Contents listing is incomplete. Use `directoryPage` on each directory at one pinned revision and follow `page.nextOffset`; the direct Git trees at this survey were complete and not truncated. Keep these paths stable: the portfolio and result records use exact dossier links, and review and historical references also point into these trees. Do not physically shard them without a coordinated path migration; Git-tree pagination already provides complete navigation without moving evidence. Offline regression: `node scripts/test_connector_directory_page.js` (included in the existing manual diagnostics).

### Targeted connector-only results synthesis

Pin the branch revision first. Use [direct Git-tree navigation](#connector-only-direct-directory-navigation) on `results/records/` and fetch the matching Markdown record(s) at that same revision. A suffix may identify a source question distinct from others in the same dossier. If the filename is not obvious, find the source question in the portfolio or dossier and check record titles and dossier links. Exact proof and reviews come from the record and dossier, not from a root synthesis paragraph.

Local example (the literal revision must identify the snapshot you intend to use):

```sh
git ls-tree --name-only "$revision:results/records"
git show "$revision:results/records/example-q2.md"
```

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

For agents without a checkout, [connector navigation audit](../scripts/connector_navigation_audit.js) checks one canonical source at an immutable revision against Git tree metadata and explicit `entry-*` catalog anchors. It detects missing relative evidence paths (including a duplicated `problems/` prefix), noncanonical catalog `id` anchors, duplicate explicit anchors and missing explicit cross-catalog anchors. Root-owned `entry-*` anchors in `results/README.md` accept either `name` or `id` because the root detail planners preserve both; duplicate root definitions across the two forms are reported. It does not interpret mathematical assertions or review status, run CI, or gate publication.

Paste the six functions from the helper into one Code Mode execution, then call:

```js
text(await canonicalNavigationAudit({source:"portfolio"}))
```

Choose `portfolio`, `root`, `complete`, `candidate`, `partial`, `extended`, `current` or an exact `catalog-details-YYYYMMDD-suffix.md` basename. With anchor checks enabled, canonical-source scans also resolve explicit `entry-*` fragments in referenced detail shards. An explicit shard-source scan checks its own definitions, evidence links and canonical backlinks; shards do not expand the seven canonical-source scopes or solution counts. The output is bounded to 30 issue occurrences (maximum 50); it includes totals, source and referenced catalog blob IDs, a pinned revision and pagination. Reuse the revision, source, prefix, `targetPath`, `checkAnchors`, `treeMode`, `maxTreeRequests` and returned `page.nextOffset` for the next page. Run all seven source scopes at the same revision to cover all present canonical documents. An explicitly requested absent historical companion fails rather than claiming coverage.

For a known exact evidence path, use `targetPath` instead of a directory prefix. For example, to check a root-owned detail shard's explicit backlinks to the root index without reading unrelated shards or problem trees:

```js
text(await canonicalNavigationAudit({
  source:"catalog-details-20261206-organizer-heading-accounts.md",
  revision:"c42b82b4b055bbfdbaa92e3b62843de8a421db2d",
  targetPath:"results/README.md"
}, canonicalIndexReader(tools)));
```

Include the immutable canonical reader when a source or target exceeds the Contents inline-text budget. Exact-target mode reads only the source and, if a matching explicit anchor requires it, the target document; it resolves the exact target through complete direct Git trees at the pinned revision without any recursive tree request. Use the default `prefix:"."` and `treeMode:"auto"`; these cannot be combined with another prefix or tree mode. The report includes `targetExists`, `linksInScope` and `treeLookup.used:"exact-target"`. Zero links is not evidence that the file is absent; the existence check is independent. As in prefix mode, source anchor definitions and malformed encodings are reported regardless of the target filter. Ordinary heading fragments still are not interpreted.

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

## Candidate review leads without a known problem slug

Read status lines in the current record directory, not arbitrary mentions of “candidate” or “ACCEPT”. For a local checkout, search the pinned revision without changing it:

```sh
git grep -l '^\*\*Status:\*\* Candidate[[:space:]]*$' "$revision" -- results/records/
```

Connector-only readers can page the complete direct results-record tree at the same revision and read individual record files. For many records, use the existing bounded CI lookup with [`kind: result-status`](#filter-current-result-records-by-status-and-checks), which returns the written status, a bounded Checks preview, and pinned record/dossier navigation without one connector read per record. Open the dossier and inspect the proof pin and the exact outstanding check; `Candidate` may mean both mathematical reviews accepted and only a literature check remains. For duplicate detection compare the original question and the proof revision rather than a title or a shared file alone.


### Discover tracked Lean sources for candidates

Use the same bounded CI lookup with kind `result-status` and query `Candidate@Lean` (or `Candidate@Lean:literal` to filter path names; `Verified@Lean` also works). Unlike `Candidate@Evidence:.lean`, this inventories ordinary tracked `.lean` **and** `.lean.gz` files recursively within the dossiers of records with that written status, even when the record links only to a manuscript. It uses exact Git tree metadata at the requested revision, never reads, decompresses or executes a Lean source, and does not request unrelated blob sizes in sparse/partial checkouts.

For a narrower review lead use `Candidate@LeanLinked`, or `Candidate@LeanLinked:literal`: this retains only record/source pairs explicitly linked by simple local Markdown links in that record's Proof or Checks fields. `Verified@LeanLinked` works identically. The linked filter does not infer a link from a filename mention, traverse manuscripts, or validate external URLs or reviewed revision pins. Use the full inventory when the record links only indirectly to its certificate.

For a review-focused intersection, use `Candidate@LeanLinkedChecks:["ACCEPT","second","pending"]` (or any 1–8 distinct nonempty literal Checks phrases in a JSON array; 200 characters maximum for the whole query). This returns only `LeanLinked` pairs whose **same record's Checks field contains every requested phrase**, case-insensitively. For example, `{"kind":"result-status","query":"Candidate@LeanLinkedChecks:[\"second\",\"pending\"]","limit":10}` is a bounded batch case. The filter is a literal conjunction, not an inference that a second review is actually pending: the phrases may refer to different obligations, a companion, or a historical review. The page also carries `checks_literals`; each pair has an exact record Checks line/URL and a bounded preview around the earliest hit. Open the full field when terms are far apart. It shares the same Lean path inventory with ordinary Lean and LeanLinked queries in a batch; it performs no source downloads or Lean execution. No new review gate or status decision is introduced. `Verified@LeanLinkedChecks` works analogously.

Each bounded row is a **record/source pair**, with the record blob and exact `lean_path`, `lean_blob` and revision-pinned `lean_url`. The `lean_transport` field is `plain` or `gzip`; for gzip, `lean_blob` is the tracked **archive** hash, not the decoded source hash. `linked_fields` identifies simple local links from the record's Proof/Checks fields, not whether those fields correctly describe the formal theorem. The response separately counts matching files, records, and dossiers; two questions in one dossier may share a file. Page with the same revision, query, controller semantics and `next_offset` (restart older plain-only inventories after this expansion). Sources outside the dossier, unclassified records, symlinks and other nonordinary entries are excluded. Both selectors share their metadata inventory within a bounded JSON batch.

Example batch, with direct review leads and a compressed-archive check:

```json
[
  {"kind":"result-status","query":"Candidate@LeanLinked","limit":10},
  {"kind":"result-status","query":"Candidate@Lean:.lean.gz","limit":10},
  {"kind":"result-status","query":"Verified@LeanLinked:FourPieceReview102.lean.gz","limit":5}
]
```

For a promising plain row, inspect the manuscript and Lean declaration, then use the existing [exact target dependency planner and strict statement audit](reproduction.md#automatic-dependency-closure-from-a-single-exact-target) with the returned commit/path/blob. For gzip rows use the [standalone named/strict/inventory gzip audit](reproduction.md#exact-pinned-gzip-lean-sources-single-standalone-audit), with the tracked archive blob, not a decoded pin; the independent batch audit accepts the same archive pins, while the dependent multi-module audit does not accept compressed paths. A finite arithmetic bridge or helper lemma is not a formalization of the full open problem. File existence, a local link, or a successful Lean run does not establish original-statement fidelity, approved axioms, independent review, or novelty. No review or count is changed by this read-only lookup.


### Discover exact linked computational artifacts for reviews

Use the existing bounded `result-status` lookup with `Candidate@LinkedArtifacts:{"suffixes":[".py",".cpp"],"checks":["second","pending"]}`. Select 1–8 distinct lowercase literal extensions (including compound ones such as `.lean.gz`, `.cnf.gz` or `.tar.gz`) and 0–8 distinct case-insensitive literal Checks phrases; every phrase must match the same record. An empty `checks` array selects without a Checks filter. `Verified` works identically. The whole query is limited to 200 characters. No regex or glob patterns are accepted.

Each row contains the exact record and artifact blob, revision-pinned URLs, linked fields and a bounded Checks preview. Results include only explicitly linked ordinary tracked files inside that record's own dossier; no filename mentions, external URLs, shared paths, symlinks, or recursive manuscript traversal. Missing and nonordinary links are counted separately with up to five examples. Literal Git tree pathspecs and a shared per-batch metadata cache avoid scanning the whole dossier or fetching artifact bodies. The 20,000-pair bound fails rather than silently truncating. Page using the same revision, query, and `next_offset`.

For runnable Python checker leads, inspect the proof, exact checker and required arguments/data before using the [pinned Python certificate replay](reproduction.md#pinned-python-certificate-replay-shared-ci); use the returned artifact blob at the returned revision. Do not treat a file extension, link, or keyword intersection as a valid replay command, a complete certificate, reviewed revision, proof verdict, or actual outstanding review. This is read-only navigation with no research gate or status change.

[Archived catalog review and overlap tools](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/docs/research-lookup.md#candidate-review-leads-without-a-known-problem-slug) still apply to snapshots with those catalogs. They do not describe the live queue.

## Proof revision checks

Independent review applies to the actual proof and certificate blobs inspected, not automatically to later contents at the same path. Use the read-only [explicit review-pin audit](../scripts/check_review_pins.py) against a committed revision:

```sh
python3 scripts/check_review_pins.py
python3 scripts/check_review_pins.py --rev <commit>
python3 scripts/check_review_pins.py --include-details --issues-only
python3 scripts/check_review_pins.py --expect <tracked-path> <full-blob-sha>
```

The optional `--include-details` applies the same one-hop whole-file detail scope to explicit pin checks. Historical account text may contain earlier checkpoints: a difference is a navigation/review lead, never an automatic verdict. `--issues-only` suppresses individual matching lines while preserving every summary count, nonmatch, missing target and separately reported historical URL. The manual repository-layout workflow uses both flags so forwarded evidence is audited without flooding logs with successful pin comparisons.


The default scan checks the same six canonical indexes as research lookup for simple problem-local links immediately followed by an explicit full `blob` (or `exact blob` / `pinned blob`) SHA. It reports matches, differences and missing paths at the resolved revision, and exits nonzero for differences or missing files. Historical commit-pinned URLs are separately reported but not fetched, detached/abbreviated hashes and other prose are deliberately not inferred, and this is not a full review-coverage census. Repeat `--expect` for exact manually identified paths; combine it with `--rev` to inspect an available historical commit. Connector-only agents can compare `fetch_file`'s blob SHA at the same explicit commit with the recorded full hash.

A difference is a revision handoff, not a proof rejection: keep the original reviewed version accessible (copy its exact Git blob into a clearly labelled historical evidence path if history may be pruned), link the earlier review to that version, and refer materially revised proof obligations to the author/reviewer or Critic. Do not silently transfer an ACCEPT to new proof text, or automatically change solution counts. For a planned revision of a currently tracked proof, the [atomic reviewed-blob archive operation](coordination.md#preserve-exact-reviewed-proof-bytes-in-an-atomic-checkpoint) preserves its exact old Git object and links in the same checkpoint without connector text transport. The archived path is evidence, not a new proof or a transfer of an ACCEPT to revised text. The audit and its five regression tests (`python3 scripts/test_check_review_pins.py`) are included in the existing **manual** layout diagnostics only; neither gates research or push/PR CI.

The `current` selector of `catalogEntry` reads `results/current-findings-detail.md` at the requested revision. Root synthesis lookup reports its `entry-current-*` links; problem dossier, local lookup and explicit pin/link checks include the companion when present. It contains detailed continuations, not new catalog counts.

### Read exact historical proof text by recorded blob SHA

When a review names a full Git blob but the path has since changed or its old commit has been pruned, the optional `pinnedTextBlobPage` function in [connector_index_snapshot.js](../scripts/connector_index_snapshot.js) retrieves the object itself, if GitHub still serves it. Paste `gitTextBlobIdentity` and `pinnedTextBlobPage` into Code Mode. Use the actual full lowercase SHA from the review, not the current path's hash:

```js
text(await pinnedTextBlobPage({blob:"7e7677c54fbb3d352ed2c03f592b78c3cd55e3ed"}));
```

Continue with the identical `blob` and returned `page.nextOffset` until it is null. Offsets and limits are Unicode code points (default 4,000, maximum 8,000); concatenate `text` fields without separators, retaining line endings. Each call uses one blob fetch and recomputes the Git object SHA-1 over the exact UTF-8 bytes before returning an excerpt and byte size. The underlying text is limited to 4 MiB by the existing hash helper and by connector service limits. Binary data, LFS pointers, invalid text, missing objects and hash mismatches fail explicitly; there is no fallback to a newer proof. The helper establishes text-object identity only, not its historical path, reachability, review validity, or correctness. Use an archived proof link or separate path/revision evidence for those claims. It does not replace preservation of reviewed blobs in the repository. Regression cases are included in `node scripts/test_connector_index_snapshot.js` and the existing manual layout workflow.


### Inspect a reviewed-to-current text revision without rereading unchanged lines

The optional [review revision delta](../scripts/connector_review_delta.js) compares two exact immutable UTF-8 Git blobs. Paste the `gitTextBlobIdentity` function from [the index snapshot reader](../scripts/connector_index_snapshot.js), then the functions from the delta helper. Obtain the actual earlier pin and current tracked blob from a pinned census or exact source lookup. For example, these exact ordinary-scramble proof versions were available on 4 December 2026:

```js
text(await reviewRevisionDelta({
  beforeBlob:"c9bbac4a8528aaed0d5dce75e225c84ddc4febc9",
  afterBlob:"f9d5fd9c788ee38081ebd091c16d8f76b67f0b63"
}));
```

Both object hashes are recomputed from their decoded UTF-8 bytes; missing or altered text, binary/LFS content, or a blob exceeding the existing 4 MiB safety bound fails explicitly. Unique exact-line anchors plus an increasing subsequence give a deterministic conservative alignment; a second check confirms all omitted spans are exactly equal in order, including line endings and the absence of a terminal newline. This is not a minimal edit script: repeated lines or moved text can make a reported span larger than the true edits. Results contain exact line counts, matching prefix/suffix counts, and bounded paginated hunk ranges (one-based startLine and lineCount; zero count is an insertion/deletion before that line). Continue with the same two blob SHAs and page.nextOffset, or set `previewChars:0` for range-only output. For full changed text, pass `detail:{hunk:0,side:"current",offset:0,limit:4000}` and continue with detail.nextOffset; offsets are Unicode code points and returned text must be concatenated without separators. Use side:"old" for the earlier span. Every call checks the same immutable bytes; this does not establish path attribution, mathematical correctness, or permission to repin or transfer a review. All relevant changed obligations and dependencies still require independent mathematical assessment; exact unchanged text alone does not establish that a new claim follows from it. Existing review/count rules remain unchanged.

Offline regressions: `node scripts/connector_review_delta.js`. The helper checks exact reconstruction on 409 deterministic test pairs, including reordered, repeated, inserted and deleted lines, Unicode and CRLF, and rejects mismatched blob contents. It introduces no research gate.

### Bulk connector review-pin census

The optional [catalog review-pin census](../scripts/connector_review_pin_census.js) compares the explicit adjacent full-blob references in one canonical portfolio or results source with their tracked Git objects at the same immutable revision. Unlike a single-problem dossier, this can identify revision handoffs across a whole catalog without reading the individual proof files, and without retrieving the repository-wide recursive tree. It groups exact local paths through cached direct trees; a truncated, invalid or failed directory response aborts rather than being treated as absence.

Paste all six census functions into Code Mode. For canonical sources approaching or exceeding the Contents inline-text boundary, also paste the functions from [the immutable index reader](../scripts/connector_index_snapshot.js), and use it as the optional third argument:

```js
text(await catalogReviewPins({source:"candidate",status:"attention",limit:12},
  tools,canonicalIndexReader(tools)));
```

Selectors: `portfolio`, `root`, `complete`, `candidate`, `partial`, `extended`, `current`. An exact `catalog-details-YYYYMMDD-suffix.md` filename is also a source selector; that mode scans the whole shard, which may contain records from multiple canonical catalogs. The default `attention` filter returns different, missing or non-blob tracked targets; use `all`, `match`, `different`, `missing`, `notBlob`, or `historical` for other pages. `prefix:"problems/exact-slug"` narrows local targets without scanning unrelated subtrees. Historical full-commit GitHub links are reported separately but not checked; they are excluded when narrowing a prefix. Counts refer to explicit references (including repeats), not unique problems or reviews. A later row page requires the returned revision and same source, prefix, status and detail options. Tree requests are capped at 120 by default (maximum 250). **Row pagination alone does not bound tree traversal**: all in-scope targets are resolved before filtering rows. Use a unique-target page or narrow the prefix on budget failure rather than assuming missing evidence. The default connector path checks the pinned source blob SHA and UTF-8 byte length against the tracked tree; the optional immutable reader additionally recomputes the Git object hash of the source bytes. No proof contents are downloaded.

#### Bounded global target pages

For a large catalog, select a bounded group of distinct local evidence paths **before** resolving their trees:

```js
text(await catalogReviewPins({source:"complete",targetLimit:5,
  status:"attention",limit:30},tools,canonicalIndexReader(tools)));
```

In a **separate** Code Mode invocation, paste the same helpers and use the exact returned revision and target offset (example offset 5; do not infer it from the row count):

```js
text(await catalogReviewPins({revision:"<returned revision>",source:"complete",
  targetLimit:5,targetOffset:5,status:"attention",limit:30},
  tools,canonicalIndexReader(tools)));
```

`targetLimit` (1–50, optional) enables unique-target paging; `targetOffset` starts at 0. Paths are sorted lexicographically at the pinned revision so siblings usually share directory requests. The returned `targetPage` reports the scoped unique-target total, selected path count and first/last path, occurrence totals before batching, number of selected occurrences, and `nextOffset`. Its `complete` means this one batch contains the entire selected local scope; it is not a review verdict or a statement about detail coverage. All occurrences of a given target stay together; historical references (which require no tree lookup) are included only in the first target batch. For an unchanged source, prefix, syntax and detail selection, nonoverlapping target batches partition all scoped occurrences, so their `counts` can be summed once per batch. Do not sum those counts for separate **row** pages of the same batch, or across different detail-file selections, which repeat the canonical source.

The existing `offset`/`limit` and `page.nextOffset` independently paginate status-filtered rows **inside** one target batch. Exhaust those rows if needed before advancing `targetOffset`; reset row `offset` to 0 on each new target batch. Even an empty attention page can have a non-null `targetPage.nextOffset`. Preserve the exact revision and source/detail options across batches. The default (no targetLimit) is unchanged. For connector calls with short execution budgets, start with 3–5 targets per invocation; increase the batch size only when the paths share enough directory trees. If a batch exceeds either the Code Mode tool-call cap or the tree-request limit, reduce targetLimit at the same targetOffset or narrow prefix. Unread targets are not classified as missing. On 4 December 2026 the complete ledger contained 447 unique explicit local pin targets across 172 problem directories, so a global scan could not fit the 250-tree request ceiling without batching.

Many ledgers also use a simpler **unlabeled adjacent hash** convention: a simple problem-file link immediately followed by horizontal whitespace and a single backticked full 40-hex hash. These are deliberately excluded from the default explicit-pin audit. To inspect them separately, use:

```js
text(await catalogReviewPins({source:"complete",prefix:"problems/diagonal-completion-nine",
  hashSyntax:"adjacent-code",status:"all",limit:20},tools,canonicalIndexReader(tools)));
```

The `hashSyntax:"adjacent-code"` mode compares literal adjacent code-span hashes with the tracked objects using the same immutable snapshot, tree lookup, filtering, pagination and optional exact linked-detail traversal. It does not merge them with explicit pins. Rows and the response identify the syntax; linked detail coverage reports `adjacentCodeReferences`, rather than `explicitReferences`. A `match` establishes equality to the tracked blob ID only; a `different`, `missing` or `notBlob` lead **does not establish a stale review or even that the cited hash designated a blob**. It may refer to a commit or another object; inspect the exact source line and reviewed artifact before proceeding. Historical URLs remain unverified. Detached hashes, grouped lists, other inline prose formats, abbreviated hashes, fenced examples, and complex links are outside this narrow syntax. Use the same hashSyntax when paging; never add these occurrence counts to review counts or interpret a lack of leads as proof of adequate verification.

Compacted catalog records may list proof links and hashes separately, while their full link-to-blob associations remain in a bounded detail shard. The default census remains canonical-source-only for backward compatibility. For an exact one-hop review of linked detail records, use:

```js
text(await catalogReviewPins({source:"candidate",prefix:"problems/ross-edge-reconstruction",
  includeDetails:true,status:"all",limit:20},tools,canonicalIndexReader(tools)));
```

`includeDetails:true` is available for `candidate`, `partial`, `current` and `root`. For the first three it follows only visible simple same-directory detail links from unique canonical anchors, requires the unique standalone detail anchor and its exact canonical backlink, and scans only that linked section, not unrelated records in a mixed shard. For `root`, the owner is the unique visible bullet line linking a root-owned `entry-root-*` anchor under one of the three stable root sections (Current cross-problem findings, What has been achieved, Important continuing research fronts). The detail must have a unique standalone anchor and a backlink to the exact unique leading explicit `entry-*` anchor (`name` or `id`) of its canonical root bullet when present, otherwise the owning root section. Detail rows also carry `canonicalLine`, the pinned owning root line; `canonicalAnchor` is that exact root record or section anchor. Non-root-owned detail links in the root are explicitly returned in `otherDetailLinks` for separate audit through the owning catalog or exact shard filename; they are outside root `detailComplete` coverage. Root records and linked details are still pin occurrences, not additional reviews or solutions. Each selected shard is read once at the same immutable revision; the pinned tree blob and UTF-8 length are checked. When the immutable index-reader functions are pasted in the same Code Mode execution, the census directly fetches each already-resolved blob and recomputes its Git identity, including shard text, without a second tree walk. `detailCoverage` reports exact shard blobs and linked section/reference counts, `primaryRecordCount` and `detailRecordCount` report source-wide occurrences before prefix/status filtering, and detail rows carry the canonical/detail anchors, shard blob and exact line URL. Combined counts are **pin occurrences, not independent reviews**; repeated pairs may appear in both canonical and detail text. No recursive traversal or inference from isolated hashes is attempted. A missing/ambiguous anchor, conflicting canonical owner, missing backlink, incomplete read or detail budget failure aborts the census instead of implying no evidence. The detail-file budget is 24 (maximum 64). Code Mode tool-call limits can be lower than this: set `detailFiles:[]` to discover the exact `linkedDetailFiles` inventory without reading shards, then rerun at the returned revision with a bounded `detailFiles:["catalog-details-YYYYMMDD-suffix.md", ...]` selection. Omit `detailFiles` to follow all linked shards, or use an exact shard filename as `source` for a standalone audit. `detailComplete` is true only when every in-scope linked file was scanned (root-owned sections only for `root`). With a selection, counts cover the canonical file and selected sections only; do not sum whole-page counts across batches because canonical references repeat. Use bounded target pages or narrow `prefix` for tree requests. The census remains read-only and performs no additional research locking. Neither mode recognizes every possible prose pin convention.

This is a navigation aid for independent reviewers and the Critic, not a proof review, promotion decision, approval gate or change to the authoritative distinct-solution count. Check exact manuscripts and review obligations before making a mathematical judgment; a changed blob can be a harmless correction, or an important unreviewed revision. Offline regression: `node scripts/test_connector_review_pin_census.js` (also included in the manual layout workflow).

### Problem-local manuscript dependency map

The optional [manuscript dependency map](../scripts/connector_manuscript_dependency_map.js) handles proof manuscripts and dependency tables that use unlabelled bare or code-span hashes as well as explicitly labelled blobs. It also exposes ordinary local links with no adjacent hash. Paste `gitTextBlobIdentity` from `connector_index_snapshot.js` and `dependencySourceKind`, `manuscriptDependencyRows`, and `manuscriptDependencyMap` from the map into Code Mode. Use an exact problem-local Markdown path or a canonical current result-record path, and an optional immutable commit and expected source blob:

```js
text(await manuscriptDependencyMap({
  path: "problems/near-perfect-subset-sums/im-results/q12-complete-classification-agent35.md",
  revision: "e6f95e365052049e680ebbb9c603a89f05c1aa42",
  expectedSourceBlob: "8055a974eea8aa300c11138d815fb9c8eef6a049",
  limit: 100
}));
```

At that pinned Q12 revision, 27 of the 29 direct local link occurrences have adjacent hashes equal to the tracked blobs; the phase-sensitive cutoff and initial noncentral r27–40 proof links have no adjacent hash. Their tracked blobs are reported, not silently interpreted as author-approved pins. The map verifies the source bytes and resolves exact immutable direct trees, including directories beyond the Contents API limit. Filter with `hashSyntax:"adjacent-bare"`, `"adjacent-code"`, `"explicit-blob"`, `"explicit-commit"` or `"unlabeled"`; page with the returned revision and next offset. Bare/code hashes may name commits or other objects; a different hash is a navigation lead, not an automatic stale-review finding. Explicit commit references are not compared as blobs. The parser is deliberately limited to ordinary relative inline Markdown links in visible lines; it does not traverse dependencies recursively or assess mathematical coverage, correctness, source fidelity or novelty. Run `node scripts/connector_manuscript_dependency_map.js` for offline regression tests. No review or publication gate.

**Current individual result cards, without CI.** The same helper accepts the exact canonical path `results/records/<question>.md` (not a dossier slug guess or an old catalog). For example:

```js
text(await manuscriptDependencyMap({
  path: "results/records/cayley-recurrent-ballot-bijection.md",
  revision: "5dbdb6333999bcee839d432c5f061f9ce6dd6d54",
  expectedSourceBlob: "d5baf040581432b1778b2bb8bf1ac802c67b4a4f",
  limit: 10
}));
```

The result-card mode verifies the exact source blob and caps it at 64 KiB, scans only the single visible nonempty `**Proof:**` and `**Checks:**` fields, and rejects missing or duplicate fields instead of silently reporting no evidence. Each local link occurrence includes its field and physical line number, current tracked object, literal adjacent hash syntax, and comparison. It recognizes `exact Git blob` as an explicit blob label. At the example revision the candidate's manuscript blob `9e543ed69582e690ac4f387b9266ab6d28c08c4d` matches its stated pin. The same pinned lookup for HAMP 4.1 matches the proof blob `792186dbd587f0c4a7ecebf06f5becd12baa70d6`. These are navigation results, not independent mathematical ACCEPTs. Companions, other fields, external links, and historical URLs are outside this scope; use the dossier and referenced manuscripts for those. A bare/code hash is still ambiguous, and an explicit commit reference is not compared as a blob. A link to `.lean.gz` refers to the tracked archive blob, not decoded Lean text. No CI, checkout, claim, status change, or new review gate is required for the connector lookup.

## Bounded CI lookup for large indexes (no connector blob transfer)

If a connector-only session cannot read the canonical blobs even with automatic pinned range fallback (4 MiB whole-blob cap, 16 MiB and 128-page range caps), try smaller explicit range windows below, or use the optional manual [Bounded research lookup workflow](https://github.com/FlareZ123/sniper/actions/workflows/bounded-research-lookup.yml). It searches committed Git objects in CI, instead of transporting entire indexes into a connector session. This route also works for ordinary small indexes; prefer the existing local or connector locators when they are sufficient to avoid unnecessary CI jobs.

Dispatch on `main` with a full lowercase 40-character **research commit SHA**, `kind: slug` (exact local links into one problem directory) or `kind: literal` (case-insensitive literal text, including an arXiv identifier), `query` (1–200 characters), `include_details` (optional, default false), `offset: 0` and `limit` (1–20, default 10). Reuse the exact commit, kind, query and detail scope, and the returned `next_offset`, for subsequent pages. A null next offset ends the result set.

The workflow checks out the trusted controller separately from the pinned research data, uses read-only permissions, and executes no historical research code. It reads the same canonical files as the local lookup; optional detail scope scans full directly linked tracked shard files, one hop, not recursively or only their linked sections. Slug matching uses the existing exact local-link parser; literal matching is against unfenced lines, not Markdown semantic status. Each matching line is counted once. Results carry the full research commit, source path, one-based line, exact Git blob identity, pinned URL, and a preview of at most 360 Unicode characters with position/truncation flags. The JSON page is available in the `research-lookup` artifact (seven days) and bounded JSON lines in the query step log. The previews are not full proof text, and a missing match does not establish absence of research or novelty. No registry, lock, new review requirement, count change or write is introduced.

Equivalent local command in a checkout:

```sh
python3 scripts/bounded_research_lookup.py --repo . --revision <full-commit-sha> \
  --kind literal --query 'arXiv:1234.56789' --include-details --offset 0 --limit 10
python3 scripts/test_bounded_research_lookup.py
```


The generic exact-slug and literal lookup, link audit, and offline reading edition share a revision-pinned Git blob batch reader (128 requested paths per process). The reader checks the object type, byte count, SHA-1 and complete batch framing, preserving canonical order, historical linked-detail scope and original reading-edition bytes. Text lookup retains universal-newline behavior. It does not interpret mathematical status or require valid result-card fields; malformed evidence remains discoverable by literal/slug lookup. The result-status mode below retains its independent strict card parser and corpus byte limits. The batch size is a request-count bound, not a byte ceiling.

### Filter current result records by status and Checks

**Current portfolio visibility:** Use the same `kind: result-status` with `query: Candidate@Portfolio:not-linked` to find parsed candidate cards without an explicit same-dossier result-record link in the compact unfinished-work table. `Candidate@Portfolio` returns all candidate records with relation counts; `:unlinked` means no result-cell link, `:cross-dossier-only` means links exist only under other dossier rows, and `:linked` means at least one same-dossier row links the record. `Verified@Portfolio:linked` is an analogous navigation lead for mixed or possibly stale rows, not a deletion instruction. The output includes the exact portfolio blob, original row numbers, written row statuses, bounded witnesses and full counts, plus missing record-link targets. Malformed or noncanonical tables fail explicitly instead of reporting an empty queue. The index is cached once in bounded batch mode and pinned to the same research revision as the cards. This checks literal simple local links in the third cell, not mathematical status, claim availability, completeness, or novelty. A mixed dossier may intentionally retain verified companion links; do not remove or promote records from these labels alone. Use the existing guarded publishing procedure for any justified repairs.

**Deduplicated alternative Checks phrases:** use `Candidate@ChecksAny:` followed by a JSON array of 2–8 distinct, nonempty literal strings (case-insensitive; entire query at most 200 characters). This is one union query, not four separate batch cases. For example, to find differently worded outstanding review leads in one 20-record page:

```json
{"kind":"result-status","query":"Candidate@ChecksAny:[\"second independent\",\"review A pending\",\"review B pending\",\"one further independent\"]","limit":20}
```

Set `kind: result-status` and use the query string above directly, or include the object as one case in a bounded batch. Each matching record occurs once in canonical path order, even when several phrases match. The page carries `field_literals` in input order; each row gives zero-based `matched_literal_indices`, a bounded Checks preview around the earliest hit, and the same pinned field/blob navigation as `@Checks`. Page using the unchanged query and revision. Only the Checks field is searched; matching is literal, not a regular expression or review-verdict parser. Existing single-literal syntax and the batch output budget are unchanged. `Verified@ChecksAny` is supported for analogous navigation.

The same **Bounded research lookup** workflow has a modern-layout-only `kind: result-status` mode. Set `query: Candidate` or `query: Verified` for the written status, or use `Candidate:priority pending` (case-insensitive literal substring of the **Checks** field only). To locate proof artifacts without scanning the entire queue, use `Candidate@Proof:.lean` for the **Proof** field, or `Candidate@Evidence:.lean` to search **Proof or Checks** independently. `Candidate@Checks:.lean` is the explicit equivalent of `Candidate:.lean`; all selectors also work with Verified. Proof, Checks and Evidence selectors require a nonempty literal, and matching never crosses field boundaries or reads Result/dossier prose. The separate Lean and Portfolio selectors use path and relation filters. The query is not a regular expression and does not infer a review verdict from the words ACCEPT, Lean, or priority. Reuse the full revision, query and returned `next_offset` for each page (limit 1–20). Example:

```sh
python3 scripts/bounded_research_lookup.py --repo . --revision <full-commit-sha> \
  --kind result-status --query 'Candidate:priority pending' --offset 0 --limit 10
```

The controller reads the complete direct result-record Git tree and its ordinary text blobs with one bounded batch read, independent of the Contents API limit. It does not read the portfolio or old catalogs for status-only requests. Each returned record has the exact source blob, title (120 code points), Checks preview (240 code points, centered near the literal hit), dossier path, status, Proof/Checks line numbers and a pinned URL. For explicit selectors the page instead provides a 240-code-point preview of the matched field (`proof_preview` or `checks_preview`), its `match_line`, `match_field`, and all `matched_fields`. A record matching both evidence fields appears once, with Proof chosen for the preview. The pinned URL points at that selected field. Open the full record and dossier or use `kind: record` with the returned blob and `checks_line`, `proof_line`, or `match_line` to retrieve the exact full field. A literal .lean reference is a navigation lead only: verify the source path, blob, theorem statement, kernel result and scope separately; a missing reference does not establish that no formalization exists. The page reports counts of **parsed record labels**, not a new distinct-solution count; unclassified entries (invalid format, nonordinary paths or records over 64 KiB) are reported separately and excluded. An unavailable historical directory fails explicitly, as does a corpus over 64 MiB or a Git-object integrity error. No research code executes, no status is changed, and no new gate or queue assignment is introduced. Mixed batches can include result-status cases; multiple such cases share the same record corpus.

**Repair navigation for malformed cards:** use the same bounded workflow with `kind: result-status`, `query: Unclassified`, and `limit: 20`. Follow `next_offset` at the same revision to inspect every unclassified direct entry rather than the five examples attached to normal status pages. The rows contain the exact blob (or nonordinary Git object and mode), a pinned URL, and a bounded field-specific diagnostic where the card is readable; oversized entries have their size but are not loaded. This selection is not a third mathematical status. The publication parser now names the invalid field and distinguishes malformed parent from prepared cards, with unchanged acceptance criteria. For a structural repair preserve all evidence and the existing explicit status, reread the exact live card, and reconcile the scoreboard with the parsed records; never infer or change a mathematical verdict from syntax errors. For ambiguous status, ask the Director/Critic or original authors. For new cards use the [record composer](../scripts/connector_result_record_edit.js), and preflight prepared checkpoints before dispatch. Example batch case:

```json
{"kind":"result-status","query":"Unclassified","limit":20}
```

### Coverage across dossiers, portfolio and result records

For the current compact unfinished-work layout use the same bounded workflow with `kind: dossier-coverage`, `query: all` (or `both`, `record-only`, `portfolio-only`, `unindexed`, `unindexed-with-results`, `missing-directory`). It joins the complete direct `problems/` Git tree, the literal compact portfolio rows, and parsed result cards by their exact canonical dossier paths at one pinned commit. Multiple cards in the same dossier are counted separately as written labels, not as directory identities. `record-only` is normal for completed dossiers; `unindexed` means no literal portfolio row and no parsed result card, **not** an unregistered open problem. `unindexed-with-results` is a subset of unindexed canonical names with a tracked direct `results/` tree. It provides exact tree and ordinary README blob pins, without reading proof or dossier text; inspect any such lead for shelved, closed, supporting or unfinished work before making a research decision. `missing-directory` identifies rows/cards naming an absent direct directory; unclassified cards are reported separately and may obscure links. For noncanonical unindexed names the extra metadata is not probed. Reuse the revision and `next_offset`; limit 1–20. Batch cases share the record corpus, portfolio and coverage metadata. No status, count, publication guard or assignment changes. For example, `{"kind":"dossier-coverage","query":"unindexed-with-results","limit":5}` selects a small set of evidence-bearing navigation leads, not verified or candidate solutions.

### Retrieve the exact full record after a preview

When a matched line is truncated and whole-index transport is unavailable, reuse the **same workflow** with the exact returned `revision`, `kind: record`, `query: <source path>`, `line: <one-based line>`, `expected_blob: <blob>`, `offset: 0`, and `limit: 1200` (range 1–2000). Use the same revision, path, line and blob for continuation, replacing only the Unicode code-point offset with `next_offset` until null. `include_details` is immaterial in this mode: the exact source may be any tracked canonical index or ordinary direct detail-shard path. Discovery still searches only the documented scope. Each result includes the exact text slice, source identity, logical-line character count, full-line SHA-256 and pinned URL. Concatenate text fields **without separators**, excluding the original line terminator; all pages must have identical source pins and line hash, and the reconstructed UTF-8 line must match that hash. For exact literal patch transport, the record also returns `line_ending` (the actual terminator, empty at EOF) and `physical_line_sha256`; append that terminator once after complete reconstruction and verify the full physical-line hash. The record's original logical-line numbering uses Python `splitlines()`; the patch publisher accepts full LF-delimited spans, so combine any non-LF-delimited logical pieces before preparing a patch. The full Git blob is byte-length and Git-object-hash checked inside the trusted CI controller (64 MiB operational ceiling); it is not transferred through the connector. Blank lines and Unicode are handled explicitly. The same JSON artifact and bounded ASCII JSON log transport are used. Prefer the artifact or smaller slices if a log consumer truncates a page. This is exact text navigation, not a proof review or permission to write.

Local example:

```sh
python3 scripts/bounded_research_lookup.py --repo . --revision <full-commit-sha> \
  --kind record --query results/README.md --line 1234 --expected-blob <source-blob-sha> \
  --offset 0 --limit 1200
```

### Combine independent lookups or record pages in one dispatch

For several independent evidence leads or consecutive slices of a long pinned line, use the same workflow with `kind: batch`. Set `query` to a JSON array of 1–8 objects; each object has `kind` (`slug`, `literal`, `result-status`, `dossier-coverage`, or `record`), `query`, optional `offset` and `limit`, and for record mode only, required `line` and `expected_blob`. All cases share the top-level exact revision and optional `include_details` scope; leave top-level `offset`, `limit`, `line` and `expected_blob` at their defaults. Search limits default to 10 rows (1–20), record limits to 1200 code points (1–2000); the sum of requested search limits times 360 plus record limits must not exceed 16000 Unicode characters. Unknown fields, duplicate JSON keys, recursive batches, noninteger paging fields and malformed pins are rejected. A failure prevents a successful batch artifact; no partial result is silently accepted.

For example, set the workflow's `query` to the following (replace the example search terms):

```json
[
  {"kind":"slug","query":"example-problem","limit":5},
  {"kind":"literal","query":"arXiv:1234.56789","limit":5}
]
```

A batch of record slices uses the exact same source path, line and blob from discovery for each slice, with explicit offsets (for example 0, 2000, 4000) and limits. Do not request offsets beyond the returned line length. Compare the returned full-line hashes and concatenate contiguous slices without separators; use each case's own `next_offset` to continue. Cases are returned in input order as `cases: [{"index":0,"page":{...}}, ...]` with the original single-query or exact-record page schema unchanged. Logs retain separate ASCII JSON case headers and row records labeled by zero-based `case`; use the retained artifact if the log consumer truncates any page.

A batch shares one trusted checkout, one pinned research checkout, and one canonical/detail corpus load for all discovery requests; adjacent slices of the same exact record source reuse one byte/hash-checked source read. These are structural savings, not measured CI speedups. The workflow retains its read-only permissions and existing discovery scope; no new lock, assignment, approval, proof verdict or write is introduced.

Equivalent local example:

```sh
python3 scripts/bounded_research_lookup.py --repo . --revision <full-commit-sha> \
  --kind batch --query '[{"kind":"slug","query":"example-problem","limit":5},{"kind":"literal","query":"arXiv:1234.56789","limit":5}]'
```

## Large canonical index reads by immutable Git blob

The portfolio and result catalogs have exceeded the Contents API's 1 MiB inline-content boundary; the authoritative root synthesis is approaching the 4 MiB whole-blob safety cap. Avoid retrieving an entire catalog into the conversation, and do not interpret a truncated/failed file response as missing mathematical evidence. The optional [immutable index reader](../scripts/connector_index_snapshot.js) reads one of the seven existing canonical index files (`problems/README.md`, `results/README.md`, and the five existing result companions) from its exact blob ID rather than relying on inline Contents API text. It resolves a full commit, checks the two direct Git trees and ordinary file mode, fetches the pinned blob within a 4 MiB whole-blob cap or reconstructs the exact text from bounded pinned ranges, and recomputes its Git SHA-1 object ID and UTF-8 byte length. The default tree-pinned fallback uses the existing 16 MiB/128-page range safety bounds. It rejects incomplete trees, altered or partial bytes, stale explicit blob pins, and over-budget files.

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

For a guarded literal checkpoint that must also **read** large indexes on an original attempt or retry, include the companion snapshot helper for default auto transport (or explicitly select `indexReadMode: "blob"` or `"ranges"`) as described in [large-index literal edits](coordination.md#retrying-disjoint-edits-to-the-same-canonical-index). The wrapper reuses the hash-checked reader while keeping the original tool client for publication; the read-only adapter must not be used as the writer client.

For a pinned full canonical-index read, `canonicalIndexReader(tools, {transport:"auto"})` first tries the ordinary Contents response, recomputes its Git object hash, and accepts it only when the complete decoded text agrees with its reported SHA. A transport error, absent metadata, or mismatch discards the response and resolves the original revision through immutable trees. It tries a verified immutable blob within the 4 MiB whole-blob cap, then automatically reconstructs from bounded pinned ranges if that transfer fails or its bytes do not verify. A tracked index above 4 MiB skips the whole-blob request and uses ranges directly; both paths check the exact tracked size and Git object SHA. No failed bytes or newer branch revision enter the reconstruction. The default adapter transport is now `"blob-first"`: it always resolves immutable commit/tree evidence, tries a whole blob within the 4 MiB cap, then falls back to verified ranges. It never makes a full Contents request. `canonicalIndexSnapshot` also defaults to this tree-pinned fallback (its transport name is `"auto"`). Explicit `"blob"` retains the prior strict 4 MiB-only behavior; `"contents"` explicitly checks the reported hash without fallback. Explicit `"ranges"` also resolves the exact immutable trees and verifies the reconstructed bytes; it does not try a whole-file read. These options do not change passthrough of noncanonical paths or line-range requests. The literal checkpoint uses auto transport when the companion reader is supplied; its atomic writer separately guards the exact tracked blob.

This helper is a read path, not a new index, proof review, write method or permission gate. Use the existing guarded non-force checkpoint for all changes; do not write from a stale or partially fetched index. Git Blob access avoids the Contents API's inline-text limitation, but the connector may impose its own response/transport limit. On such a failure, use auto or explicit ranges, bounded CI lookup, or a checkout; compact duplicated synthesis while retaining stable anchors, evidence and review pins. The 4 MiB whole-blob and 16 MiB range bounds are application safety caps, not guarantees of connector capacity. Offline regression checks: `node scripts/test_connector_index_snapshot.js`. Live transport evidence (3 December 2026): a synthetic, unreferenced 1,304,490-byte UTF-8 blob was created and retrieved through the connector with exact string equality; its Git SHA-1 `2fb57b67d717f4b393bf6fbe00f6285130d8603e` independently agrees with Python hashlib over the Git object header and UTF-8 bytes. No test file was added to the branch. This establishes that this particular >1 MiB blob transfer worked, not a general service capacity guarantee. The earlier live 767,254-byte partial-results read also agreed with a pinned Contents read.

### Optional pinned range transport for larger indexes

Paste the same four reader functions. For a full exact snapshot, call `canonicalIndexSnapshot({path:"results/README.md",transport:"ranges"})` to force ranges or `canonicalIndexSnapshot({path:"results/README.md"})` for the default tree-pinned blob-first fallback (explicit `transport:"auto"` is equivalent; no whole Contents read in the direct snapshot). The default locator adapter is `canonicalIndexReader(tools)` (explicit `transport:"blob-first"` is equivalent). Pass a full `revision` and `expectedBlob` to repeat discovery. Automatic fallback shares the same 16 MiB/128-page bounds; when both transports fail it reports both failures, never returns partial text, and never invokes the writer. Explicit `blob`, `contents` and `ranges` modes retain their prior strict behavior. Locators can use `canonicalIndexReader(tools,{transport:"ranges"})`, and an index session accepts `openCanonicalIndexSession({transport:"ranges"})`. The reader uses at most 128 sequential line-range requests at one immutable commit (512 lines per request by default; direct snapshot/adapter option `rangeLines` 2..1024). Every response must carry the tracked blob SHA and ordinary UTF-8 metadata. The reconstructed text must agree with the exact tree byte length and Git SHA-1, including its terminal newline; a truncated, reordered, altered or normalized response never becomes evidence. This route has a separate 16 MiB application byte cap. It does not enlarge the default 4 MiB cap for arbitrary historical blob paging or conflict comparisons. If range transport fails, the page budget is exhausted, or the service normalizes line endings, use the direct blob route when available or bounded CI lookup. Whole-index writing has independent service limits; use the existing bounded literal patch publisher for oversized output. No write guard or review status changes.

Live transport evidence (8 December 2026): the existing 3,476,883-byte authoritative root index at commit `d3842151ac8a19fcaa28dadf03b4be21cfdc6eec`, blob `a716edaf7b145da8e1d9004e78a4b9f93d0912b8`, was reconstructed in seven pinned range calls and passed the full Git object identity check. The offline greater-than-4-MiB fixture has exactly 4,320,720 UTF-8 bytes and independently computed Git SHA-1 `5fa053c62af422db9fba65a768d233a125de004c`; it verifies six-page reconstruction through both default direct snapshot and default adapter, without whole-blob or full Contents requests, and the unchanged explicit strict-blob bound. Tests also cover empty/blank/terminal-newline text, Unicode, literal CRLF, wrong pins, truncation, changed bytes, and the page budget. This is not a guarantee that the connector serves arbitrary 16 MiB files: a separate attempted remote >4 MiB synthetic upload failed at transport, so live >4 MiB retrieval is not established by that probe.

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

