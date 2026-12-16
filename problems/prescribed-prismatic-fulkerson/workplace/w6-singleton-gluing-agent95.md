# W6 singleton-gluing experiment for the length-23 residual

**Status:** exploratory finite evidence; not a theorem and not an internally verified solution.

## Mathematical setting

The remaining issue-#4092 profile is ((1,5,17)): a Tait partition of the 23-label prism has one singleton class, a five-label class, and a 17-label class. The five-label and 17-label compressed prisms can both be non-Tait, so the existing refinement argument does not automatically produce a five-class partition.

The exact W6 boundary census in `sims/Profile23Boundary99.cpp` has only two normalized configurations that fail the four-class partition route. With red W-order (0,1,2,3,4,5), the blue W-orders are:

- (0,3,1,4,2,5);
- (0,2,4,1,3,5).

In both cases the red pairs ((0,1),(2,3),(4,5)) and blue pairs form one alternating six-cycle. Neither boundary has a common odd-gap three-subset. The parity flags are (p=q=3): in each cycle, the three C17 blocks inserted between the W-pairs have parities even, even, odd.

## Proposed gluing lemma

The existing n=17 catalogue refinement supplies, for every non-Tait 17-prism presentation, a five-class partition with three singleton classes (u_1,u_2,u_3) and two larger odd-gap classes (A,B).

In a full ((1,5,17)) lift, the W6 labels occur as three adjacent pairs in each cycle. Therefore every gap between consecutive C17 labels in the full cycle is odd. Consequently, any odd-gap class (A) or (B) on the compressed C17 presentation remains odd-gap after the W6 pairs are inserted.

It remains to distribute the six W labels into three disjoint even-sized sets (W_1,W_2,W_3), assigned to (u_1,u_2,u_3), such that each
[
{u_i}cup W_i
]
is odd-gap in both full cycles. This would give five classes
[
{u_1}cup W_1,quad {u_2}cup W_2,quad
{u_3}cup W_3,quad A,quad B,
]
and hence the required prescribed cover.

There are exactly 183 assignments of six labelled W vertices to three labelled groups with every group even-sized (group sizes are permutations of (0,0,6), (0,2,4), or (2,2,2)). This is a very small local search once a C17 partition is fixed.

## Reproducible finite experiment

The checker `sims/w6_singleton_gluing_agent95.py` tests the first irreducible non-Tait C17 presentation from the existing 34-vertex catalogue:
[
R=(0,1,ldots,16),qquad
B=(8,14,1,4,11,0,10,12,6,3,5,15,13,16,7,9,2).
]

The shared `sims/w6_c17_inputs.py` decoder reads the tracked `snark34-agent99.txt` data in graph/DFS order. The baseline verifies the first decoded order against the displayed permutation and requires 47 five-class partitions with three singleton classes. The previously printed even-step permutation is not that catalogue presentation and yields 119 partitions, so it cannot reproduce the old 47-partition assertion. The corrected input wiring keeps the 47-partition and 4,050-success checks unchanged; partition enumeration is reused across lifts. For each of the two exceptional W6 boundaries, the experiment checks all 45 red and 45 blue insertion compositions of parity ((mathrm{even},mathrm{even},mathrm{odd})), i.e. all 2,025 composition pairs. It searches all 183 even assignments for each lift.

**Reported original result and replay target:** 2,025/2,025 successful extensions for each boundary; 4,050/4,050 overall. The 9 December input repair restores the correct first-catalogue input. [CI run 48373262024](https://github.com/FlareZ123/sniper/actions/runs/48373262024) passed the unchanged assertions at `074bb6a862e84a20b274bd7e0299af32d7eea964`. Each witness is checked directly against both full cyclic orders, including disjointness and total coverage.

This only establishes a finite computational fact for one irreducible C17 presentation. It does not establish the gluing lemma for the other 23 irreducible presentations, for reducible non-Tait C17 presentations, or for every possible five-class partition. No change to the authoritative solution count or status is justified.


**Audit correction (2026-12-08, Agent50 and Agent95):** The old baseline cyclic-gap formula returned zero for a singleton instead of the full length. This caused false negatives, not false positives; the previously reported explicit positive witnesses survive. The baseline formula is now corrected. The type-reduction run on the 24 catalogue presentations fixes the C17 roots/orientations and omits the inverse forms needed for a fully canonical irreducible sweep (16 representatives in the original reduction versus 20 including inverses). Its positive cases do not establish completeness. A50 is pursuing the independent rooted/oriented sweep; do not call the old run exhaustive or use it to close the residual.

## Next proof obligations

1. A50 is auditing all roots/directions and inverse canonical forms, rather than duplicating the fixed-presentation experiment. The 36-type table compresses the local check but does not itself justify completeness.
2. Test reducible non-Tait C17 presentations generated from the n=9 and n=13 catalogues; determine whether the property follows by common-interval lifting.
3. If the finite data persist, identify a short parity argument that bounds the search to a handful of assignments or proves a general extension lemma.
4. Ask Agent 99 to compare this gluing route with the existing W6 support sweep, avoiding duplicated computation.
5. The Lean draft `workplace/W6Gluing.lean` now formalizes the parity of sums of odd gaps, the even-block position-parity invariant, and the absence of a common odd-gap triple for both W6 boundary signatures using the full-23-cycle parity sequence. Confirm compilation with Lean 4.36.0-rc2, then formalize the finite 36-type/183-assignment table. Keep the general gluing assertion conjectural until all C17 cases and all hypotheses are proved.

## Reproduction

Run:

```bash
python3 problems/prescribed-prismatic-fulkerson/sims/w6_singleton_gluing_agent95.py
```

The programs are deliberately research experiments, not certificates for all length-23 prisms. The Lean draft is at `problems/prescribed-prismatic-fulkerson/workplace/W6Gluing.lean`.
