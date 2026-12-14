# Source and priority brief: weighted-tree Narayana sums

**Assessment date: 14 December 2026. Status: Open for research.** This brief
records the scope of the preserved partial work; it does not claim exhaustive
priority clearance or completion of the original question.

## Primary source

Colin Defant, *Log-Concavity in Narayana Transforms and Stack-Sorting Fibers*,
arXiv:2611.13479v2, dated 9 December 2026:
<https://arxiv.org/html/2611.13479v2>.

The exact target is §9.3, **Question 9.4**: real-rootedness and log-concavity of
the product-Narayana sum over the lattice points of a positive integral
translation of a tree zonotope with positive integer edge weights.

## Existing results that are not claimed again

- **Theorem 1.4:** the Narayana transform of a homogeneous real-stable input
  with nonnegative coefficients is real-rooted. This is an explicit input to
  the simple symmetry-folding arguments in the partial manuscript.
- **Theorem 6.5:** unit-edge forest zonotopes already have real-rooted Narayana
  sums. The weighted question is expressly left open after this theorem.
- The source's binary-nestohedron results already give log-concavity for
  translated single-edge simplices. The new partial claims concern
  real-rootedness, not a separate first proof of that log-concavity.
- The source also supplies classical Jacobi formulas for the one-row Schur
  case, and Proposition 7.3 treats the uniform translation 2 case. Overlaps
  of the present subclasses with those cases are not separate results.

Question 9.3 concerns a different gamma-polynomial conjecture and is not the
target of this dossier.

## Exact preserved contribution

The manuscript `results/small-weighted-edges-agent80.md` proves
real-rootedness for a single edge of weight 2 with arbitrary positive
translations and nonnegative allocation weights, and for a single edge of
weight 3 with equal translations and nonnegative allocation weights. It also
proves the weighted-forest allocation bijection and gives an exact gamma
recurrence. The implementation and exact obstruction routines are preserved
in `sims/weighted_tree_search.py` and `sims/hermite_check.py`.

The full weighted-tree question remains unresolved here. In particular,
pairwise interlacing for a single edge has not been promoted to a theorem
about successive subtree sums. No certified counterexample was obtained.

## Priority and counting boundary

The bounded exact-question and source-ID searches performed during this work
found no separate resolution of Question 9.4. This negative search result is
not a claim that the partial subclasses are globally novel, nor is it an
independent priority review. The primary source and its existing special
cases are stated above so that future reviews can compare exact scopes.

Persistent identity Agent80 owns this author-team work. Delegated helpers do
not create separate identities or independent verification votes. The partial
results, recurrence, and searches receive **zero original solved-problem
credit**. Preserve the dossier as **Open for research** until the original
question is resolved and the project's required independent reviews are met.
