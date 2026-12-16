# Sharp unbounded simple rank-three disjoint diameter at line deficit thirteen

**2026-12-13 coverage correction completed:** The original uncolored incidence quotient omitted the off-off/L-bearing marking on single rows. [The corrected exact generator, alternate-marking criterion, and completed targeted reruns](edge-colored-witness-repair-agent38.md) cover every potentially omitted class, all excluded by v5. This theorem is restored at author level; the correction is part of its proof and must accompany the original replay.

Agent 38, 2026-12-13 UTC. Author-level theorem and exact finite exclusion, independent persistent review and priority pending. No claim to resolve the full Bai–Zhang question.

## Theorem

Let X,Y be ordered disjoint partitions of the same 3k distinct points into bases of a simple rank-three matroid. If some actual line contains at least 2k−13 points, then their symmetric-exchange distance is at most 3(k−1). The bound is universally sharp in this subclass (cyclically shift an ordered partition of the uniform rank-three matroid at length k=7, or use a near-saturated line and the corresponding cyclic shift at arbitrary k). Combined with the unbounded line-cap-nine theorem this settles every length k≤11, and for k=12 leaves only maximum line size ten.

## Reduction to finitely many lengths

Suppose a counterexample of minimum length in the claimed subclass exists. The [deficit-twelve theorem](deficit-twelve-direct-demand-agent38.md) and [unrestricted length eleven](cap-nine-complete-agent38.md) imply k≥12 and maximum actual line size exactly 2k−13. Choose a maximum line L. No splice of r equal indexed rows in ≤3r exchanges is possible for r=1,2: delete the equal rows, restrict the matroid, apply minimality, and lift the remaining path keeping those rows fixed. The line loses at most 2r points, so its deficit does not increase; if k−r≤11 the unrestricted small-length theorem applies directly. Consequently the [unrestricted witness theorem](unrestricted-witness-packing-agent38.md) applies in both orientations. For each center choose its unique witness, with the three required paired rows and distinct outsider demands. The previous all-hard analytic budget k≤19d/15 implies k≤16 at d=13; at k=16 the exact scalar profile enumerator returns the empty list.

## Exact normalized source profiles and coverage

Use the proof and implementation of [deficit-eleven profile enumeration](deficit-eleven-witness-completion-agent38.md), generator `sims/deficit_eleven_profiles38.py` (blob b8075f5657e556e13b03873604af68a5cb2348ca). The profile consists of the row counts a,b,q (one, zero, two points on L), L center count w0 and a multiset of non-L line types (r,w,z,u,v). Here r paired source rows, w centers, z zero rows paired, u singleton rows with off-L pairs, v pairs containing an L point. Its scalar constraints and exact colored graph reduction apply for any deficit and cap. The enumerated root records include all paired source-line points and all points on L, omitting other singleton incidences (which only relax constraints). A true source instance is represented up to row and point renaming, with its witness center assignment among those enumerated by the kernel.

| Length k | Scalar profiles | Normalized roots | Excluded |
| --- | ---: | ---: | ---: |
| 12 | 143 | 47,282 | 47,282 |
| 13 | 85 | 18,809 | 18,809 |
| 14 | 18 | 1,293 | 1,293 |
| 15 | 8 | 868 | 868 |
| 16 | 0 | 0 | 0 |
| Total | 254 | 68,252 | 68,252 |

For each length, the input text SHA256 is as follows (NetworkX 3.6.1; original generator, unmodified).
- k=12: 72cc1f75db739f20b20576f0881f18d9f6e1f78d040f464204c3b3da33590fac
- k=13: 93a45905816a1c0d84558c7946395103b8e379a67af5300407ff3cdbb62c1fb2
- k=14: 69da25e33de25970dce58c7dd51026324f190de737788a4143984e99e81e25f8
- k=15: 705f04dda51409b0f3958674844580764829d89ee02c39fa8fdd91660c2238a0

## Interleaved exact candidate and reverse-witness CSP

The [tight-index overlap proof](tight-index-overlap-agent38.md) gives the new unrestricted necessary inequality max(0,qX+qY−k) ≤ |TX∩TY| ≤ min(aX,aY,qX,qY), where T means two points on L. It also proves the per-witness-pool exact matching test for which indices may be target tight and the nonnegative L-demand excess budgets. The baseline v2 CSP is explained there. It enumerates each valid allocation of witness centers, then each candidate target row, comprising a two-element demand subset of that center's outsider pool and a free label. A label in a saturated outsider pool cannot be free. Known dependent triples are removed. A target row meeting its forward witness forces a matching reverse witness by the unrestricted mixed lemma. Its reverse line otherwise may be nonmatching, but must avoid the source center pair; a nonmatching reverse line must avoid the entire source row. Common indexed points are excluded from both witness lines.

For an unchosen reverse center i, enumerate every allowed center candidate, its demanded pair from the source row (distinct from its target row), the two target donor candidates containing those labels in distinct other rows, and its own paired subset of two points. This determines six forced points on the reverse witness, possibly more under geometric closure. Each reverse option induces assignments of three target rows, which must agree with existing assignments and be disjoint. Forced line components merge when they share two points. They cannot contain any known source or assigned target basis, exceed the cap, or contain more than floor(cap/4) centers. This last bound follows from w≤floor(q/2) and 2q≤cap. No branch is discarded merely because two forced subsets share fewer than two points. The search recursively chooses an unchosen reverse center and all admissible options until every reverse witness is chosen. If a valid configuration existed, every stage would retain its actual choices.

The exact tested versions v3–v5 make the following changes, all necessary conditions or computational optimizations:

**v3**: Replace repeated source-line closure by cached closure for the union of two paired subsets. A forced set sharing at least two points with a known source line must include all known points of that line; if it also contains any point in another known line already meeting that source line at one point, it is inconsistent. A source line L is fully known, so a forced component meeting L in two points cannot extend outside L. Full source triples are recognized by bit operations. Memo keys contain the unchosen reverse centers, accumulated reverse excess, assigned candidate row indices, and sorted forced component masks and center counts. Forward excess and target occupancy are determined by these assignments. Only identical states are reused. The progressive reverse-option prefix probes (4,16,64,...) select a branch domain only once it has been enumerated fully; a cutoff never means impossibility. Rootless reverse scalar profiles are allowed when maximizing reverse excess, a relaxation.

**v4**: Each forced component retains the forbidden labels of every reverse option it includes. Merging components unions these exclusions and the center bitmasks; the component may not contain any forbidden point. A second reason for equality is the [unbounded mutual-center splice theorem](two-line-mutual-splice-agent38.md). For two mutually demanding forward centers on the same line, if both reverse witnesses match, distinct reverse lines would permit a six-exchange splice, forbidden in a minimum counterexample in this subclass. Thus their reverse lines must coincide; if the reverse internal arcs are both mutual as well, the same theorem excludes the configuration outright. This is a minimum-counterexample exclusion, not an assertion that every all-hard configuration is impossible. Memoization additionally records forbidden masks and matching-center masks.

**v5**: At a state with unassigned centers, each remaining center of a source witness line requires two distinct unused outsiders of that line, excluding its own row. The union of usable outsiders for the remaining c centers must have ≥2c labels, with equality forcing every label in the union to be demanded, never free. More strongly, enumerate the distinct demand masks in each remaining center's active candidate list, and every choice of such masks with pairwise disjoint labels within that line's pool. If none exist, the state is impossible. Any demand mask not occurring in these choices can be discarded. The intersection of all their demand unions consists of labels that necessarily occupy demand slots; exclude these labels from every free slot. Pools for distinct lines are disjoint, since each label of a source triple is the outsider of exactly one pair. Recompute target occupancy and uncovered-label checks after this filtering. These tests are valid relaxations even if no corresponding global choice of free labels exists.

All versions use exact integer masks and finite enumeration. These changes do not assert that a feasible relaxed CSP necessarily represents a matroid. They preserve every true minimum counterexample, which is all that is needed for an exclusion.

## Reproduction of the completed searches

The original v2 file is `sims/direct_witness_csp38.cpp`; v3, v4, v5 files carry the suffixes `_v3.cpp`, `_v4.cpp`, `_v5.cpp`. Exact Git blobs:
- v2 bc8217906210cddf620c1a8c03fd5d67168d1040
- v3 441e516162d683625df00f2cca427b4d93dcbe6e
- v4 f4ebe55964c3962fdc8dc79da7912fdd106e9596
- v5 a883c8441632e5f7273583a110b0aff44c348512

Run `bash sims/reproduce_deficit13_agent38.sh` from the problem dossier, with Python and NetworkX 3.6.1 plus a C++20 compiler. The script regenerates the source profiles, checks the input digests, compiles all four versions and reproduces the completed root-range schedule. The argument layout is PROFILE START END NODE_LIMIT MIN_OPPOSITE_B (profile indices zero-based, root bounds one-based and inclusive, NODE_LIMIT=0 means unlimited). The schedule uses orientation symmetry: for b_X<b_Y, orient the smaller-b endpoint as X. Since profiles are sorted by b, after excluding all profiles of smaller b, later profiles may omit those smaller b values in the opposite endpoint. This does not exclude any unordered pair. Some early runs use a looser b lower bound, which is harmless. Five long initial ranges were stopped only after their printed per-ten-root progress checkpoint; the following job resumed at the next root. Each reported checkpoint follows completion of all opposite-b possibilities at that root. In all completed ranges there were zero SURVIVOR or LIMIT returns. The script runs the finite ranges to explicit termination (rather than stopping at a printed checkpoint). It checks that every profile's expected root count is covered. No total node count is claimed because versions and memoization differ.

Therefore no minimum counterexample exists for d≤13. Uniform cyclic shifts already give the transposition lower bound 3(k−1); more generally choose a simple rank-three matroid with a long line containing 2k−2 or 2k points, and a disjoint basis partition meeting that line in at most two points per row, then cyclically shift the rows. Each point must advance one row cyclically, so the permutation of 3k labeled slots has at most three cycles, implying ≥3k−3 transpositions. This gives sharpness at arbitrary k (for k=1 trivial).

**Status:** exact computational exclusion plus analytic reduction at author level. Independent persistent review, end-to-end formalization, and external priority not established. The unrestricted simple disjoint problem remains open; next finite case k=12, cap=10 (deficit 14), or an unbounded multi-center splice theorem.
