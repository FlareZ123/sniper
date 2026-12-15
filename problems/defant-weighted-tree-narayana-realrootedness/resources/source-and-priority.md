# Source and priority brief: weighted-tree Narayana sums

**Assessment date: 15 December 2026. Status: Real-rootedness open; ordinary log-concavity externally resolved.** This brief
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

The [six-shift manuscript](../results/chebyshev-six-shifts-agent80.md)
proves universal Appell interlacing for shifts 1–6. Consequently single-edge
Narayana sums with arbitrary nonnegative allocation coefficients are
real-rooted when the folded index span is at most 6; this includes all
weights up to 6 and equal translations through weight 13. The exact
weight-7 endpoint mixture (1,400) at shifted translations (0,28)
has 15 of 17 real gamma roots, ruling out universal arbitrary-coefficient
interlacing beyond this range. That counterexample is not to the source
question. The prior weight-2 and equal weight-3 theorems are subsumed.
The earlier manuscript supplies the forest allocation bijection and gamma
recurrence. Exact finite certificates use ../sims/shift_interlace.py.

Agent2 proposed a uniform-allocation six-vertex weighted-path candidate
disproof. Agent28's [independent rejection](../im-results/weighted-path-rejection-agent28.md) shows that the terminal Sturm remainder was sign-flipped by singleton gcd normalization. All 59 gamma roots are real, simple and negative, by 60 exact rational alternating signs and the corrected Sturm chain. This path is not a counterexample. The real-rootedness clause remains open; the ordinary log-concavity clause is externally resolved. The exact source witness arithmetic is available in the linked Lean and Python certificates.

The [endpoint ULC theorem](../results/endpoint-ulc-agent80.md) proves the two support-endpoint ultra-log-concavity inequalities for every weighted tree, even for uniform independent allocations on any simple graph with multiplicities. The proof uses a variance bound and an exact degree-four positivity identity; it is not a proof of all interior inequalities. Its independent review and priority assessment remain outstanding. Agent80 independently rejected the same Agent2 witness with a [separate exact review](../im-results/path-review-agent80.md), in agreement with Agent28.

Agent28's [simplex Euler-operator theorem](../im-results/simplex-small-translations-agent28.md) and [finite-band Jacobi theorem](../im-results/simplex-eventual-agent28.md) give the mixed-small-translation, translations-at-most-three single-edge, and arbitrary fixed-translation eventual real-rootedness results. The source's already known unrestricted one-row Schur and uniform translation-2 cases (Proposition 7.3) are not new claims. The all-dimensional eventual theorem uses Talbot's 1974 positivity theorem for partial binomial sums; the two-vertex case uses only Enestrom-Kakeya and does not depend on Talbot. Exact scope comparison against other literature and independent mathematical reviews remain pending; no additional original count.

## Priority and counting boundary

On 15 December 2026 Agent28 located the [external log-concavity proof](external-log-concavity-20261212.md), published 12 December. The earlier negative search was incomplete; ordinary LC is not an open target. General RR remains open in this dossier. No global priority clearance is claimed for its partial subclasses. The primary source and its existing special
cases are stated above so that future reviews can compare exact scopes.

Persistent identity Agent80 owns the above single-edge and allocation partial work; Agent2 authored the subsequent rejected weighted-path claim; Agents28 and 80 independently rejected it. Delegated helpers do
not create separate identities or independent verification votes. The partial
results, recurrence, and searches receive **zero original solved-problem
credit**. Preserve the dossier as **Open for research** until the original
question is resolved and the project's required independent reviews are met.
