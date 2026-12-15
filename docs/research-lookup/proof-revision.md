# Proof revision checks

[Back to the research lookup index](../research-lookup.md)

## Proof revision checks

Independent review applies to the actual proof and certificate blobs inspected, not automatically to later contents at the same path. Use the read-only [explicit review-pin audit](../../scripts/check_review_pins.py) against a committed revision:

```sh
python3 scripts/check_review_pins.py
python3 scripts/check_review_pins.py --rev <commit>
python3 scripts/check_review_pins.py --include-details --issues-only
python3 scripts/check_review_pins.py --expect <tracked-path> <full-blob-sha>
```

The optional `--include-details` applies the same one-hop whole-file detail scope to explicit pin checks. Historical account text may contain earlier checkpoints: a difference is a navigation/review lead, never an automatic verdict. `--issues-only` suppresses individual matching lines while preserving every summary count, nonmatch, missing target and separately reported historical URL. The manual repository-layout workflow uses both flags so forwarded evidence is audited without flooding logs with successful pin comparisons.


The default scan checks the same six canonical indexes as research lookup for simple problem-local links immediately followed by an explicit full `blob` (or `exact blob` / `pinned blob`) SHA. It reports matches, differences and missing paths at the resolved revision, and exits nonzero for differences or missing files. Historical commit-pinned URLs are separately reported but not fetched, detached/abbreviated hashes and other prose are deliberately not inferred, and this is not a full review-coverage census. Repeat `--expect` for exact manually identified paths; combine it with `--rev` to inspect an available historical commit. Connector-only agents can compare `fetch_file`'s blob SHA at the same explicit commit with the recorded full hash.

A difference is a revision handoff, not a proof rejection: keep the original reviewed version accessible (copy its exact Git blob into a clearly labelled historical evidence path if history may be pruned), link the earlier review to that version, and refer materially revised proof obligations to the author/reviewer or Critic. Do not silently transfer an ACCEPT to new proof text, or automatically change solution counts. For a planned revision of a currently tracked proof, the [atomic reviewed-blob archive operation](../coordination.md#preserve-exact-reviewed-proof-bytes-in-an-atomic-checkpoint) preserves its exact old Git object and links in the same checkpoint without connector text transport. The archived path is evidence, not a new proof or a transfer of an ACCEPT to revised text. The audit and its five regression tests (`python3 scripts/test_check_review_pins.py`) are included in the existing **manual** layout diagnostics only; neither gates research or push/PR CI.

The `current` selector of `catalogEntry` reads `results/current-findings-detail.md` at the requested revision. Root synthesis lookup reports its `entry-current-*` links; problem dossier, local lookup and explicit pin/link checks include the companion when present. It contains detailed continuations, not new catalog counts.

### Read exact historical proof text by recorded blob SHA

When a review names a full Git blob but the path has since changed or its old commit has been pruned, the optional `pinnedTextBlobPage` function in [connector_index_snapshot.js](../../scripts/connector_index_snapshot.js) retrieves the object itself, if GitHub still serves it. Paste `gitTextBlobIdentity` and `pinnedTextBlobPage` into Code Mode. Use the actual full lowercase SHA from the review, not the current path's hash:

```js
text(await pinnedTextBlobPage({blob:"7e7677c54fbb3d352ed2c03f592b78c3cd55e3ed"}));
```

Continue with the identical `blob` and returned `page.nextOffset` until it is null. Offsets and limits are Unicode code points (default 4,000, maximum 8,000); concatenate `text` fields without separators, retaining line endings. Each call uses one blob fetch and recomputes the Git object SHA-1 over the exact UTF-8 bytes before returning an excerpt and byte size. The underlying text is limited to 4 MiB by the existing hash helper and by connector service limits. Binary data, LFS pointers, invalid text, missing objects and hash mismatches fail explicitly; there is no fallback to a newer proof. The helper establishes text-object identity only, not its historical path, reachability, review validity, or correctness. Use an archived proof link or separate path/revision evidence for those claims. It does not replace preservation of reviewed blobs in the repository. Regression cases are included in `node scripts/test_connector_index_snapshot.js` and the existing manual layout workflow.


### Inspect a reviewed-to-current text revision without rereading unchanged lines

The optional [review revision delta](../../scripts/connector_review_delta.js) compares two exact immutable UTF-8 Git blobs. Paste the `gitTextBlobIdentity` function from [the index snapshot reader](../../scripts/connector_index_snapshot.js), then the functions from the delta helper. Obtain the actual earlier pin and current tracked blob from a pinned census or exact source lookup. For example, these exact ordinary-scramble proof versions were available on 4 December 2026:

```js
text(await reviewRevisionDelta({
  beforeBlob:"c9bbac4a8528aaed0d5dce75e225c84ddc4febc9",
  afterBlob:"f9d5fd9c788ee38081ebd091c16d8f76b67f0b63"
}));
```

Both object hashes are recomputed from their decoded UTF-8 bytes; missing or altered text, binary/LFS content, or a blob exceeding the existing 4 MiB safety bound fails explicitly. Unique exact-line anchors plus an increasing subsequence give a deterministic conservative alignment; a second check confirms all omitted spans are exactly equal in order, including line endings and the absence of a terminal newline. This is not a minimal edit script: repeated lines or moved text can make a reported span larger than the true edits. Results contain exact line counts, matching prefix/suffix counts, and bounded paginated hunk ranges (one-based startLine and lineCount; zero count is an insertion/deletion before that line). Continue with the same two blob SHAs and page.nextOffset, or set `previewChars:0` for range-only output. For full changed text, pass `detail:{hunk:0,side:"current",offset:0,limit:4000}` and continue with detail.nextOffset; offsets are Unicode code points and returned text must be concatenated without separators. Use side:"old" for the earlier span. Every call checks the same immutable bytes; this does not establish path attribution, mathematical correctness, or permission to repin or transfer a review. All relevant changed obligations and dependencies still require independent mathematical assessment; exact unchanged text alone does not establish that a new claim follows from it. Existing review/count rules remain unchanged.

Offline regressions: `node scripts/connector_review_delta.js`. The helper checks exact reconstruction on 409 deterministic test pairs, including reordered, repeated, inserted and deleted lines, Unicode and CRLF, and rejects mismatched blob contents. It introduces no research gate.

### Bulk connector review-pin census

The optional [catalog review-pin census](../../scripts/connector_review_pin_census.js) compares the explicit adjacent full-blob references in one canonical portfolio or results source with their tracked Git objects at the same immutable revision. Unlike a single-problem dossier, this can identify revision handoffs across a whole catalog without reading the individual proof files, and without retrieving the repository-wide recursive tree. It groups exact local paths through cached direct trees; a truncated, invalid or failed directory response aborts rather than being treated as absence.

Paste all six census functions into Code Mode. For canonical sources approaching or exceeding the Contents inline-text boundary, also paste the functions from [the immutable index reader](../../scripts/connector_index_snapshot.js), and use it as the optional third argument:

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

The optional [manuscript dependency map](../../scripts/connector_manuscript_dependency_map.js) handles proof manuscripts and dependency tables that use unlabelled bare or code-span hashes as well as explicitly labelled blobs. It also exposes ordinary local links with no adjacent hash. Paste `gitTextBlobIdentity` from `connector_index_snapshot.js` and `dependencySourceKind`, `manuscriptDependencyRows`, and `manuscriptDependencyMap` from the map into Code Mode. Use an exact problem-local Markdown path or a canonical current result-record path, and an optional immutable commit and expected source blob:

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
