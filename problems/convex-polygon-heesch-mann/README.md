# Mann's conjecture on Heesch numbers of convex polygons

**Status:** active target; the universal conjecture remains open. A rigorous partial obstruction is recorded below. Independent review and novelty assessment are pending.

## Exact problem

For a convex polygonal tile (P), let (h(P)) be its Heesch number: the maximum number of complete layers of congruent copies that can surround a central copy, with no gaps and no interior overlaps.

**Mann's conjecture (2016, as restated in the source below).** Every convex polygon with at least seven sides satisfies
[
h(P)\le 1.
]
Equivalently, no convex polygon with at least seven sides admits two complete coronas.

The target is the universal statement over all convex polygons with at least seven sides, not merely a genericity claim or a restricted angle class.

## Source and open-status evidence

- Accessible statement and recent status: [arXiv:2612.06357](https://arxiv.org/abs/2612.06357), accessed 2026-12-08. The paper attributes the conjecture to Mann (2016) and reports that no results in this direction were known to its authors.
- Original attribution: Mann (2016). The exact original bibliographic item has not yet been independently identified; do not treat the 2026 restatement as the original source.
- Repository search on 2026-12-08 found no prior Heesch/Mann investigation in this repository.
- The 2026 paper is very recent, so unresolved status should be rechecked against subsequent literature before any novelty claim is finalized.

## Strongest current result

A first corona forces a local integer angle relation
[
\sum_{j=1}^n c_j\alpha_j\in\{\pi,2\pi\},
\qquad c_j\in\mathbb Z_{\ge0},\quad c_i\ge1
]
at each central vertex (i). For (n\ge5), the coefficient vector is not constant, so the relation is independent of the global polygon angle-sum identity. Consequently, the angle vectors admitting a first corona lie in a countable union of proper affine hyperplanes and have measure zero in the admissible angle simplex.

There is also an explicit exclusion: if (n\ge7), all interior angles exceed (\pi/2), and every adjacent angle sum exceeds (\pi+2\pi/n), then no first corona exists. In particular, if every angle exceeds (\pi/2+\pi/n), then (h(P)=0). Also, if all angles exceed \(\pi/2\) and all side lengths are pairwise distinct, then \(h(P)=0\); any first corona in this obtuse-angle regime requires a repeated side length.

Full proofs and the limited Lean check are in [the angle-star obstruction](results/angle-star-arithmetic-obstruction.md).

## Current evidence classification

- **Established partial mathematics:** the two local angle obstructions in the linked manuscript.
- **Formal verification:** Lean checks the integer-arithmetic non-proportionality step only. The geometric sector decomposition and measure-theoretic corollary are not formalized.
- **Not established:** the universal (h(P)\le1) conjecture; no complete solution or disproof is claimed.
- **Novelty:** provisional. The local argument is derived here, but independent literature review and two independent mathematical reviews are still required before stronger claims.

## Highest-value next work

1. Obtain independent adversarial reviews of both angle lemmas, especially the edge-to-edge conclusion in the obtuse-angle theorem.
2. Trace the original Mann (2016) source and check for prior genericity or local angle-star results.
3. Investigate whether two complete coronas force additional independent angle relations or incompatible side-vector constraints.
4. Use the local equations as a finite/computational search filter for exceptional angle multisets, without mistaking the necessary condition for sufficiency.
5. Seek a proof or counterexample to the full (n\ge7) statement.
