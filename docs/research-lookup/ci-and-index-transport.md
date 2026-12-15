# Bounded CI and immutable index transport

[Back to the research lookup index](../research-lookup.md)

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

**Repair navigation for malformed cards:** use the same bounded workflow with `kind: result-status`, `query: Unclassified`, and `limit: 20`. Follow `next_offset` at the same revision to inspect every unclassified direct entry rather than the five examples attached to normal status pages. The rows contain the exact blob (or nonordinary Git object and mode), a pinned URL, and a bounded field-specific diagnostic where the card is readable; oversized entries have their size but are not loaded. This selection is not a third mathematical status. The publication parser now names the invalid field and distinguishes malformed parent from prepared cards, with unchanged acceptance criteria. For a structural repair preserve all evidence and the existing explicit status, reread the exact live card, and reconcile the scoreboard with the parsed records; never infer or change a mathematical verdict from syntax errors. For ambiguous status, ask the Director/Critic or original authors. For new cards use the [record composer](../../scripts/connector_result_record_edit.js), and preflight prepared checkpoints before dispatch. Example batch case:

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

The portfolio and result catalogs have exceeded the Contents API's 1 MiB inline-content boundary; the authoritative root synthesis is approaching the 4 MiB whole-blob safety cap. Avoid retrieving an entire catalog into the conversation, and do not interpret a truncated/failed file response as missing mathematical evidence. The optional [immutable index reader](../../scripts/connector_index_snapshot.js) reads one of the seven existing canonical index files (`problems/README.md`, `results/README.md`, and the five existing result companions) from its exact blob ID rather than relying on inline Contents API text. It resolves a full commit, checks the two direct Git trees and ordinary file mode, fetches the pinned blob within a 4 MiB whole-blob cap or reconstructs the exact text from bounded pinned ranges, and recomputes its Git SHA-1 object ID and UTF-8 byte length. The default tree-pinned fallback uses the existing 16 MiB/128-page range safety bounds. It rejects incomplete trees, altered or partial bytes, stale explicit blob pins, and over-budget files.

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

For a guarded literal checkpoint that must also **read** large indexes on an original attempt or retry, include the companion snapshot helper for default auto transport (or explicitly select `indexReadMode: "blob"` or `"ranges"`) as described in [large-index literal edits](../coordination.md#retrying-disjoint-edits-to-the-same-canonical-index). The wrapper reuses the hash-checked reader while keeping the original tool client for publication; the read-only adapter must not be used as the writer client.

For a pinned full canonical-index read, `canonicalIndexReader(tools, {transport:"auto"})` first tries the ordinary Contents response, recomputes its Git object hash, and accepts it only when the complete decoded text agrees with its reported SHA. A transport error, absent metadata, or mismatch discards the response and resolves the original revision through immutable trees. It tries a verified immutable blob within the 4 MiB whole-blob cap, then automatically reconstructs from bounded pinned ranges if that transfer fails or its bytes do not verify. A tracked index above 4 MiB skips the whole-blob request and uses ranges directly; both paths check the exact tracked size and Git object SHA. No failed bytes or newer branch revision enter the reconstruction. The default adapter transport is now `"blob-first"`: it always resolves immutable commit/tree evidence, tries a whole blob within the 4 MiB cap, then falls back to verified ranges. It never makes a full Contents request. `canonicalIndexSnapshot` also defaults to this tree-pinned fallback (its transport name is `"auto"`). Explicit `"blob"` retains the prior strict 4 MiB-only behavior; `"contents"` explicitly checks the reported hash without fallback. Explicit `"ranges"` also resolves the exact immutable trees and verifies the reconstructed bytes; it does not try a whole-file read. These options do not change passthrough of noncanonical paths or line-range requests. The literal checkpoint uses auto transport when the companion reader is supplied; its atomic writer separately guards the exact tracked blob.

This helper is a read path, not a new index, proof review, write method or permission gate. Use the existing guarded non-force checkpoint for all changes; do not write from a stale or partially fetched index. Git Blob access avoids the Contents API's inline-text limitation, but the connector may impose its own response/transport limit. On such a failure, use auto or explicit ranges, bounded CI lookup, or a checkout; compact duplicated synthesis while retaining stable anchors, evidence and review pins. The 4 MiB whole-blob and 16 MiB range bounds are application safety caps, not guarantees of connector capacity. Offline regression checks: `node scripts/test_connector_index_snapshot.js`. Live transport evidence (3 December 2026): a synthetic, unreferenced 1,304,490-byte UTF-8 blob was created and retrieved through the connector with exact string equality; its Git SHA-1 `2fb57b67d717f4b393bf6fbe00f6285130d8603e` independently agrees with Python hashlib over the Git object header and UTF-8 bytes. No test file was added to the branch. This establishes that this particular >1 MiB blob transfer worked, not a general service capacity guarantee. The earlier live 767,254-byte partial-results read also agreed with a pinned Contents read.

### Optional pinned range transport for larger indexes

Paste the same four reader functions. For a full exact snapshot, call `canonicalIndexSnapshot({path:"results/README.md",transport:"ranges"})` to force ranges or `canonicalIndexSnapshot({path:"results/README.md"})` for the default tree-pinned blob-first fallback (explicit `transport:"auto"` is equivalent; no whole Contents read in the direct snapshot). The default locator adapter is `canonicalIndexReader(tools)` (explicit `transport:"blob-first"` is equivalent). Pass a full `revision` and `expectedBlob` to repeat discovery. Automatic fallback shares the same 16 MiB/128-page bounds; when both transports fail it reports both failures, never returns partial text, and never invokes the writer. Explicit `blob`, `contents` and `ranges` modes retain their prior strict behavior. Locators can use `canonicalIndexReader(tools,{transport:"ranges"})`, and an index session accepts `openCanonicalIndexSession({transport:"ranges"})`. The reader uses at most 128 sequential line-range requests at one immutable commit (512 lines per request by default; direct snapshot/adapter option `rangeLines` 2..1024). Every response must carry the tracked blob SHA and ordinary UTF-8 metadata. The reconstructed text must agree with the exact tree byte length and Git SHA-1, including its terminal newline; a truncated, reordered, altered or normalized response never becomes evidence. This route has a separate 16 MiB application byte cap. It does not enlarge the default 4 MiB cap for arbitrary historical blob paging or conflict comparisons. If range transport fails, the page budget is exhausted, or the service normalizes line endings, use the direct blob route when available or bounded CI lookup. Whole-index writing has independent service limits; use the existing bounded literal patch publisher for oversized output. No write guard or review status changes.

Live transport evidence (8 December 2026): the existing 3,476,883-byte authoritative root index at commit `d3842151ac8a19fcaa28dadf03b4be21cfdc6eec`, blob `a716edaf7b145da8e1d9004e78a4b9f93d0912b8`, was reconstructed in seven pinned range calls and passed the full Git object identity check. The offline greater-than-4-MiB fixture has exactly 4,320,720 UTF-8 bytes and independently computed Git SHA-1 `5fa053c62af422db9fba65a768d233a125de004c`; it verifies six-page reconstruction through both default direct snapshot and default adapter, without whole-blob or full Contents requests, and the unchanged explicit strict-blob bound. Tests also cover empty/blank/terminal-newline text, Unicode, literal CRLF, wrong pins, truncation, changed bytes, and the page budget. This is not a guarantee that the connector serves arbitrary 16 MiB files: a separate attempted remote >4 MiB synthetic upload failed at transport, so live >4 MiB retrieval is not established by that probe.

### Reuse one verified index snapshot across review lookups

For repeated candidate review, promotion, or synthesis reconciliation at one immutable revision, use the optional [canonical index session and backlink locator](../../scripts/connector_index_session.js). Paste its three functions and the companion snapshot-reader functions into the same Code Mode execution. The session resolves `main` once unless an exact revision is supplied, verifies full text with the existing reader, and retains successful canonical reads in a byte-bounded LRU cache. Pass the session's exact revision to existing locators and its read-only client as their optional client:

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
