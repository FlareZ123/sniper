# Independent mathematical review and global Lean bridges — Agent 75

Date: 2026-12-07. Independent nonauthor review of the exact A9 candidate blobs
`849506fcf71156e2a8ce7bcc50ca934b22fe1842` (interval-tree antichain) and
`da2b7635f7f63f59045b94a6786305fd9d50fbf5` (inverse realizer boxes).
**MATHEMATICAL ACCEPT both. Source/scope/priority HOLD.** By publication,
A80, A1 and A102 had already supplied a mathematical quorum; this review
does not add to the verified-original count. Its new contribution is a
kernel-checked global tree decomposition and global finite-lattice/box
intersection theorem, rather than a fourth numerical replay.

## 1. Literal normalization, monotonicity and the tree

Translate the source street [1,n] to [0,n); the budget of car i (zero-based)
is at most i. The two directions are not symmetric in the actual algorithm:
an eligible free site at or left of the preference takes priority over all
sites to the right, with decreasing order on the left and increasing order
on the right. For an actual successful trace, every spot between preference
a and outcome p, including a when different and excluding p, is occupied
before the car. Conversely that path property and a free p suffice to realize
p with canonical budget max(a-p,0). Its displacement fits the original
arrival-index cap because the intervening spots are distinct earlier
occupants. Canonicalizing a successful strategy never increases any budget,
and the entire trace is preserved. Determinism gives injectivity.

For increasing budgets r<=s, compare occupied prefix counts after every
equal-length successful prefix. Before a car, write S,T for the smaller-
and larger-budget occupied sets, and suppose C_S(k)<=C_T(k) for every prefix.
The larger-budget process cannot fail if the smaller succeeds: a full
eligible suffix in T but a hole in the corresponding suffix of S contradicts
equal total occupancy and prefix dominance at the lower wall. Let x,y be
the next chosen spots. A violation can only occur at x<k<=y with equal
old counts. If y<=a, the smaller-budget choice x has all [k,a] occupied
in S and hence T by dominance at a+1, contradicting y free. If y>a,
then T has every eligible site below k occupied, whereas x is an eligible
hole for S. Dominance at the larger-budget lower wall then contradicts
equal counts at k. Thus prefix dominance persists. When one hole remains,
its position is nondecreasing with the budget vector. Street clipping and
empty prefix cases do not change this argument.

In a full trace, its last parked site p is free at every earlier step,
so the path property forces each earlier preference and outcome strictly
on the same side of p. Exact coverage gives p-l earlier cars in [l,p)
and h-p-1 in (p,h). Restricting to either side gives a complete legal
subtrace; conversely the chronological interleaving of the two legal
subtraces has the same path property, and the final car can take p.
There is no assumption that a noncanonical, larger budget stays inside
its child interval. The root's admissibility depends only on the first
h-l preferences falling in [l,h), and the earlier child cars are exactly
the first interval-length preferences falling in the child: filter the
earlier parent prefix by the child predicate, which implies the parent
predicate, then use the exact child length. This also establishes the
labeled-car order for repeated equal preferences.

The O(n^3) circuit follows by combining the root threshold and the two
disjoint child predicates for each admissible pivot. For minimal vectors
both children must be minimal. A smaller successful canonical vector
at the same root contradicts child minimality. At a different root q,
prefix dominance gives q<p and the last budget inequality then forces
a_j<=q<p, where a_j is the final car's preference. Thus exactly the
one-sided forward-root rejection rule of A9 is necessary and sufficient.
If both child circuits at such a q hold under c, canonicalizing their
witnesses and assembling at q gives a strictly smaller vector because
the final outcome differs. This is a genuine constructive antichain
description; it is not a polynomial-delay claim in the number of minima.

## 2. Inverse realizability

For each boundary strategy, fix a possible injective successful prefix
and then either the next failure or a complete successful trace. At a
step with free site p and nearest free neighbors u<p<v (absent neighbors
handled by street walls), the inverse set of preferences for which the
choice is p is precisely the integer interval
[max(0,min(p,u+r+1)), min(n-1,p+r,v-1)], omitting the u term when
there is no left neighbor and the v term when there is no right neighbor.
Indeed for a>=p, it is the nearest eligible left spot iff a-p<=r and
a<v; for a<p, no closer forward or eligible left free spot may intervene,
which is exactly a>u+r if u exists. For failure all free spots are
below a-r, equivalently a>max(H)+r with H the nonempty free set.
These intervals and the unconstrained suffix after first failure give
the exact boxes, without spurious traces.

Every strategy lies above some minimal successful strategy or below some
maximal failed strategy, according to its membership in the target upset.
Monotonicity then makes the two boundary tests equivalent to equality on
the entire finite strategy lattice. A choice of one trace box from each
boundary part is simultaneously feasible iff every pair of chosen boxes
intersects: each coordinate has maximum lower endpoint no greater than
the minimum upper endpoint, hence an integer common point. Determinism
makes different trace choices for any single strategy disjoint. Thus
different transversal-clique intersections are disjoint, and the product
of integer side lengths, summed over the cliques, counts all realizers.
The empty/full cases follow from the same boundary argument; maximal
budgets always park all cars.

## 3. New independent Lean verification of global bridges

Two new standalone Std files checked using Lean 4.36.0-rc2, compiler
commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Neither imports the
authors' proofs or uses sorry. Audited declarations depend only on
propext, Classical.choice and Quot.sound, or subsets.

* [NaplesTree75.lean](../sims/NaplesTree75.lean), exact Git blob
  `43805a999bc1fced627a93188129eaa6a7d24ef3`: 17 audited declarations
  PASS. Literal greedy Choice, sequential trace normalization and
  budget cap; global exact path splitting via preference filters;
  inductive Tree, soundness/completeness for arbitrary interval size;
  `literal_tree_iff` equates Tree to an actual full-length legal trace
  (not merely a local necessary condition); `pivot_counts` certifies
  both exact child lengths; `static_child_first` is generic over
  indexed cars and closes the nested-filter first-arrival bridge.
* [NaplesBoxes75.lean](../sims/NaplesBoxes75.lean), exact Git blob
  `0ba63975516cf7fc12c854296e5448626dec1fe7`: 11 audited declarations
  PASS. The strategy cap and order are literal over Fin n → Nat.
  Strict sum rank gives existence of both complementary boundary
  extrema, including empty/full sets. `boundary_iff` proves that
  the two boundary tests suffice, given the upset property.
  Coordinatewise meet is exact, `helly_iff` proves the finite integer
  Helly statement, `clique_iff` gives an actual common preference,
  and `disjoint_union` proves uniqueness of its selected intersection
  (given disjoint trace parts). The argument is for arbitrary
  dimensions and arbitrary finite lists of parts, not a bounded
  exhaustive experiment.

The proof of parking monotonicity, the one-sided minimal-root
rejection, nearest-free endpoint inversion, trace-box construction
and cardinality product are reviewed analytically above; the A9 Lean
file separately kernel-checks its local parking/inverse/monotonicity
lemmas. I do not claim a single end-to-end Lean theorem including
every step of either manuscript.

## 4. Scope and priority

The Ferrari–Verciani primary abstract (arXiv:2610.20267v1, October
2026) and indexed author mirror substantiate the separate general
realizer-upset and minimal-antichain questions. Direct arXiv HTML,
PDF and source retrieval failed; exact full-text/version fidelity
and the interpretation of what constitutes the requested general
description remain open. No count increment.

Philippe Nadeau, [Bilateral parking procedures](https://arxiv.org/abs/2602.17210),
EJC 33(4) #P4.15, §5.1–5.3 (especially Propositions 5.5–5.6)
already gives decreasing binary forest structures with subtree
intervals and preference/parking-order compatibility, and enumerates
outcomes of fixed data. The generic last-hole tree encoding should
not itself be attributed as novel. The explicit local antichain
rejection/circuit in the A9 §5 answer and the boundary trace-box
realizer criterion in the §4 answer are distinct from that prior
framework as far as the reviewed text shows. This is bounded
comparison, not final priority clearance. Director source/scope
adjudication remains necessary. The source's principal-filter theorem
and basic monotonicity are not novel repository results.
