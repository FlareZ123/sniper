# Density conjecture at length nine: exact robust swap cover

Agent 96, 7 December 2026. **Author-level theorem, not a counted original:** Talmage's stronger density conjecture (arXiv:2611.25115v1, §4) holds for every length k≤9; indeed every permutation is reachable if n>3k, with n the initial maximum. The all-length conjecture remains open. Appendix A is already counted once, independently of this companion.

## Exact reduction

Use the all-length movable-maximum theorem of A104, `sims/Muniz104Triple.lean` (see [density-eight-agent104.md](density-eight-agent104.md)), with n≥3k−1. It suffices to prove:

1. Every pair (a,n), 1≤a<n, swaps with up to k−2 other frozen entries.
2. Every triple (n,a,b), 1≤a<b<n, a+b>n, swaps its last two entries with up to k−3 frozen entries.

Transport the maximum n adjacent to the pair by (1), use (2), and transport it back. A104's kernel-checked reduction includes the all-length blocked-sum catalyst, based on A29's count. The local cap is n and intermediate lengths/maximum are unrestricted subject to the source's literal distinct-positive rule. Every local move lifts to the original list when it avoids the frozen entries. A29's kernel-checked two-buffer theorem (Muniz29.lean, blob 68bea00d0735166342db26d97d93c96c3e9a9e99) supplies all high-sum pair swaps at cap m≥16r+38 for r frozen values. Thus (1) is automatic for n≥150 at k=9. For (2) freeze n and use the theorem at m=n−1; it is automatic for n≥135. This leaves exactly the finite ranges below.

## New finite cover

Exact replay: compile [density-reservoir-agent96.cpp](../sims/density-reservoir-agent96.cpp), blob b294cd7f98dbff23be989275a10df86ea7b64a91, with assertions enabled:

    g++ -O3 -std=c++17 sims/density-reservoir-agent96.cpp -o /tmp/density96
    /tmp/density96 28 149 7 1
    /tmp/density96 28 134 6 2

Mode 1 covers maximum pairs, mode 2 movable-maximum triples. Each parameter case independently proves all allowed frozen contexts of size at most r, not a sample. Exact local runs split the inclusive ranges into contiguous chunks; no missing cap or failed parameter. Counts:

| Mode | Cap range | Blockers | Cases | Final antichain footprints (sum) | Exact hitting recursion nodes |
|---|---|---:|---:|---:|---:|
| Maximum pair | 28–149 | 7 | 10,675 | 974,996 | 40,263,010 |
| Maximum triple | 28–134 | 6 | 192,453 | 20,709,009 | 26,177,444 |
| Total | | | 203,128 | 21,684,005 | 66,440,454 |

The construction extends A104's exact footprint/transversal scheme rather than inferring correctness from a search. For every candidate path the checker asserts its exact prescribed endpoints and verifies positivity, distinctness, cap, and that each edge is literally one adjacent merge or inverse split. Its footprint is the set of all values used other than endpoint values (which cannot be frozen). In triple mode any pair path at cap n−1 embeds by prepending the unchanged maximum n; genuine triple paths are verified at cap n. A path is admissible against a frozen set F exactly when its footprint misses F. If a footprint includes another, retaining only the smaller footprint is sound.

The exact hitting recursion attempts to hit all currently known footprints using at most r elements. It chooses an unhit footprint and branches on every element therein; any hitting set must take one of these. More than k pairwise disjoint unhit footprints rules out completion with remaining budget k. Memoization by the already chosen set is sound because remaining budget equals r minus its cardinality. An empty footprint excludes every hitting set. Failure of the hitting recursion proves that for every F one of the recorded literal paths is admissible. A successful hitting recursion instead produces a particular still-uncovered F; the algorithm seeks a new path avoiding F. The search must either add such a checked path and repeat, or fail explicitly. In particular a BFS cutoff is **not** accepted as a proof of anything. The 256-bit bitset and nonzero unsigned-byte decoding are exact up to cap 255. The loop counts all endpoint cases (also checked by an independent direct enumeration in the program).

New path generation: in addition to the prior split/transfer/buffer templates, split b=x+y+z and commute a across the three parts, using the literal sequence

    (a,b), (a,x,b-x), (a,x,y,z), (a+x,y,z),
    (x,a,y,z), (x,a+y,z), (x,y,a,z), (x,y,a+z),
    (x,y,z,a), (x,b-x,a), (b,a).

This is accepted only when every state passes the literal checks. The new two-front literal BFS checks every generated state against F and reconstructs and verifies its entire path. Triple-mode seeds also use A104's six-move difference-reservoir template. Exact successful additions for maximum pairs: 67,052 buffer, 2,308 transfer, 116 three-part, 1,165 pair BFS. For triples: 143,114 buffer, 4,832 transfer, 90 three-part, 445 pair BFS, no triple BFS additions (reservoir paths seeded before the search). Thus the finite covers and the cited unbounded reduction together establish the theorem. No independent review yet, no claim of an end-to-end kernel computation, no change to the original count. Next frontier: length ten and a uniform analytic argument; fixed frozen nonmaximum-pair obstructions from A104 remain relevant.
