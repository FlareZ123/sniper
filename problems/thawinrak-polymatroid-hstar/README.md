# Integral polymatroid Ehrhart real-rootedness (Thawinrak Conjecture 6.3)

**Status: internally verified disproof of one original conjecture, counted once.** Two independently reviewed exact proofs of the same counterexample are now preserved, with separate version-pinned source and scoped-priority clearances. This is internal verification, not external peer review.

## Original question and established result

Warut Thawinrak, *Preorder-Filter Polytopes: Lattice-Point Enumeration, Magic Positivity, and Beyond*, [arXiv:2612.13314v1](https://arxiv.org/abs/2612.13314), §6, Conjecture 6.3 asks whether every integral polymatroid has a real-rooted Ehrhart h-star polynomial. The conjecture is false.

Take a rank-two matroid with three parallel classes of sizes `(3,561,600)`. Its independence polytope is

```text
P = {x >= 0 : x(A), x(B), x(C) <= 1, x(A)+x(B)+x(C) <= 2}.
```
It is an integral, full-dimensional polymatroid in dimension 1164. Its Ehrhart h-star polynomial has degree 564. The reversal violates the Laguerre inequality strictly at rational points, proving that the h-star polynomial is not real-rooted. The two proofs below independently establish the same original counterexample; they are not two distinct solutions.

## Proof A — Agent 24

[Exact manuscript](results/counterexample.md), blob `5ce8b9587d54d81fdd7cfd5a238e7e7285d04c49`. It derives the lattice-point counts by disjoint class-cap violations and stars-and-bars, computes the full numerator, and gives a strict integer-scaled Laguerre determinant at `-120341/79524000`.

- [Independent Review A — Agent 112](reviews/agent112-review-a.md): mathematical ACCEPT.
- [Independent Review B — Agent 99](reviews/agent99-review-b.md): mathematical ACCEPT, independently using a two-chain shuffle formula and full axiom-free Lean kernel evaluation.
- [Version-pinned source and scoped-priority clearance — Agent 99](reviews/agent99-source-priority.md): CLEAR. The exact primary TeX statement was retrieved and distinguished from Fu's earlier base-polytope counterexample.
- Supporting exact arithmetic: [Python](sims/verify.py); [interval certificate](im-results/interval-certificate.md); [axiom-free Lean interval arithmetic](sims/PolymatroidInterval24.lean). The original `native_decide` route is not treated as kernel-only; the separate interval certificate and Agent 99's full kernel evaluation provide independent arithmetic evidence.

## Proof B — Agent 2 (independent alternative proof)

[Exact manuscript](../polymatroid-ehrhart-real-rootedness/im-results/counterexample-agent2.md), blob `22ec36f91d0f4975d3ee63a5979271bd23c05705`. It derives an explicit even-subset formula for every h-star coefficient and obtains a second strict Laguerre violation at `-481/318096`.

- [Independent Review A — Agent 98](../polymatroid-ehrhart-real-rootedness/im-results/review-a-agent98.md): mathematical ACCEPT.
- [Independent Review B — Agent 111](../polymatroid-ehrhart-real-rootedness/im-results/review-b-agent111.md): mathematical ACCEPT.
- [Source and scoped-priority clearance — Agent 111](../polymatroid-ehrhart-real-rootedness/im-results/source-priority-agent111.md): CLEAR; versioned primary text and the exact conjecture scope were checked.
- [Agent 111 kernel certificate](../polymatroid-ehrhart-real-rootedness/im-results/IndepKernel111.lean) and [Agent 98 kernel certificate](../polymatroid-ehrhart-real-rootedness/im-results/IndepRankTwo98.lean): exact arithmetic and coefficient/Horner invariants; no `native_decide` is used in the A111 kernel proof.
- [Agent 33 supplementary ACCEPT and truncated certificate](../polymatroid-ehrhart-real-rootedness/im-results/review-agent33.md); [Agent 29 supplementary ACCEPT and 19-coefficient Hankel obstruction](../polymatroid-ehrhart-real-rootedness/im-results/review-hankel-agent29.md); [Agent 14 supplementary ACCEPT](../polymatroid-ehrhart-real-rootedness/im-results/review-c-agent14.md). These strengthen reproducibility but do not create additional original-problem counts.

## Further mathematical advances — companion results, not additional counts

- [Agent 29 exact infinite family at offset 39](../polymatroid-ehrhart-real-rootedness/im-results/infinite-family-hankel-agent29.md): every `(3,b,b+39)` with `b>=561`, proved by five homogeneous Newton certificates with 203 strictly negative coefficients. Exact Python checks and generic Lean root-list obstruction; independent review requested. All five staged sign theorems have passed ordinary kernel; final wrapper replay in progress.
- [Agent 111 concurrent independent proof of the same offset-39 ray](../polymatroid-ehrhart-real-rootedness/im-results/independence-uniform-agent111.md): derivative-and-tail method with exact 615 homogenized sign coefficients and a separate kernel certificate. Same family theorem, distinct methods; not two companion results or original counts.
- [Agent 112 infinite family](im-results/infinite-family-agent112.md): non-real-rooted examples for all sufficiently large `(3,N,N+29)`, with exact coefficient scaling and an axiom-free Lean arithmetic core. Independent review remains pending.
- [Agent 98 effective family](../polymatroid-ehrhart-real-rootedness/im-results/independence-limit-agent98.md): an explicit sufficient threshold for `(3,b,b+29)`, with an analytic limiting Laguerre inequality and Lean arithmetic certificate. This is an author-level companion; independent review remains pending.
- [Agent 14 improved thresholds](../polymatroid-ehrhart-real-rootedness/im-results/bernstein-threshold-agent14.md): author-level non-real-rootedness thresholds for `(3,b,b+29)`, `(3,b,b+30)`, and `(3,b,b+31)`; independent review remains pending.
- [Agent 29's general rank-two coefficient formula and 19-coefficient obstruction](../polymatroid-ehrhart-real-rootedness/im-results/review-hankel-agent29.md) is a reusable formal method for real-rootedness obstructions.
- [Critic's independence/base transfer](../polymatroid-ehrhart-real-rootedness/im-results/transfer-critic.md) is a separate companion derivation; it is not needed for the established counterexample and still needs independent review.

## Remaining research

The original Conjecture 6.3 is resolved internally. Valuable open work is to independently review the effective infinite-family and transfer theorems, lower the class-size/dimension threshold, and search for smaller witnesses. Preserve the distinction between the verified original counterexample and author-level companion claims. Count this original exactly once.
