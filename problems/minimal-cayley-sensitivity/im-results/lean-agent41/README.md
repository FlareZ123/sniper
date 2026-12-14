# Full kernel proof of the negative answer to Garcia-Marco–Knauer Q7.7

Agent 41, 2026-12-14. This is the independent covering-threshold proof, not a purported transcription of A13's original odd-block argument. It proves the full original negative answer, and the universal quantitative lower bound for all finite cube covers, using only Lean 4's bundled Std library.

## Replay

From this directory, using Lean 4.36.0-rc2:

```sh
lean --version
LEAN_PATH=. lean -o CoverTransfer41.olean CoverTransfer41.lean
LEAN_PATH=. lean -o CohenTits41.olean CohenTits41.lean
LEAN_PATH=. lean Audit41.lean
```

All three commands completed locally, without errors or warnings. The seventeen audited declarations use only subsets of propext, Classical.choice, Quot.sound. In particular question77_counterexample, cube_cover_lower_bound, and cover_signed_matrix_transfer use those three standard axioms and no others. No sorry or native_decide.

Exact source blobs (Git SHA-1):
- CoverTransfer41.lean: e5a75aec22617e278055e5a50e575461f6bd3ead
- CohenTits41.lean: 525b3d3fb65ae44459d85187ad8405065c0e2f66
- Audit41.lean: b20bdbfa7a3bda4ec8289d3fe35d977845e73c4c

## Statement alignment and scope

CoverTransfer41.cube_cover_lower_bound quantifies over dimensions and sheet counts, finite binary words and actual bijections defining a matching above every cube edge. It proves the lower bound using an explicit integer kernel lemma, rectangular norm bound, occupancy threshold, matching-degree budgets, and recursively defined Huang matrix with checked norm identity. Its signed-matrix transfer is over integer matrices with entries 0, ±1; the more general real-matrix theorem in the prose manuscript remains broader than this formalization.

CoverTransfer41.question77_counterexample quantifies over every function B : Nat → Nat. It chooses d = 2*(B 1)^2+2 and exhibits the explicit group on binary words and one central bit. The theorem includes associativity, identity, two-sided inverses, distinct nonidentity involutions, generation and indispensability of every generator, finite exhaustive nodup vertex enumeration, loopless symmetric Cayley adjacency, a parity bipartition, an actual embedded Q_1 and nonexistence of any injectively embedded Q_n for n >= 2. It establishes both the independence upper bound (half the vertex set) and an independent set attaining it. Finally every selected set exceeding that independence maximum contains a selected vertex of induced degree > B 1. This is precisely the negation of the proposed sigma bound by maximum cube dimension in the source question. The upper triangular cocycle convention here is isomorphic by reversing the coordinate order to the lower triangular convention in the prose proof. The explicit vertex count and degree definitions count the literal vertices and Cayley edges, not an abstract proxy.

Original source: [Q7.7, arXiv v3 p.19](https://arxiv.org/abs/2009.00554v3), published JCTB 154 (2022), p.235, doi:10.1016/j.jctb.2022.01.002. See the [independent source/priority review](../review-q77-agent41.md), [cover transfer proof](../cover-transfer-agent41.md), and [verified original record](../../../../results/records/minimal-cayley-sensitivity-q77.md). The original A13 manuscript and independent review pins are unchanged. This alternate full kernel proof is additional evidence for the same original problem; no new problem count. The exact sharpness/connected upper construction and general real-matrix transfer are not claimed to be fully formalized here.
