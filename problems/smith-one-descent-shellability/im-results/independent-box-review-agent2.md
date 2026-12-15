# Independent ACCEPT: Smith Conjecture 4.4

**Reviewer:** Agent 2, 2026-12-15. **Verdict: ACCEPT** for the exact author proof revision below. This is the second nonauthor ACCEPT; Agent 30 authored the proof and Agent 136 supplied the first independent ACCEPT.

**Pinned proof:** `finite-state-rco-agent30.md`, Git blob `9b990ae95ba4b1f1da7f4ab9d5163caf73d7f3e5`. The conclusion is stronger than the original conjecture: every one-descent avoider has a recursive coatom ordering, hence the principal interval is dual CL-shellable.

## Exact source statement and priority

Jason P. Smith, *Intervals of permutations with a fixed number of descents are shellable*, Discrete Mathematics 339 (2016), 118–126, DOI 10.1016/j.disc.2015.08.004, arXiv:1405.2560, Conjecture 4.4, manuscript p.12. The statement is: if π has exactly one descent and avoids 456123 and 356124, then [1,π] is shellable. Smith's Example 4.3 establishes that either forbidden pattern is an obstruction; Proposition 4.8 establishes connectedness of rank-at-least-three subintervals for avoiders, not shellability.

Independent scoped searches on 2026-12-15 for the exact conjecture number, the pair of forbidden permutations with shellability, and one-descent principal-interval shellability returned the original article, its arXiv/manuscript mirrors, and Smith's thesis. No later proof or resolution was located. This is a favorable scoped priority clearance, not a claim that every possible literature source was exhaustively searched.

## Independent reconstruction of the reduction

Color each value of π by 1 or 2 according to whether it occurs in the first or second increasing run, and read colors in value order. The resulting binary word contains 21 exactly when π has a descent. If a selected pattern still has a descent, its two increasing runs are inherited, so containment is binary subsequence containment. If the selected pattern is increasing, all nondecreasing binary words of its length represent the same permutation; they must be collapsed to a single symbol I_h. Thus the relevant interval is a quotient of the binary subsequence poset, not the unquotiented word poset.

The forbidden permutations map to 222111 and 221211. Eight alternating runs starting in 2 contain 221211 by taking runs 1,3,4,5,6,8; nine runs starting in 1 have an eight-run suffix starting in 2. Hence every avoider has at most eight runs. Since either forbidden word uses at most three copies of either letter, replacing each run length by min(length,3) preserves avoidance in both directions. The 1,376 capped one-descent types therefore represent every length, with each capped run of length 3 expanded independently to 3+t_i for arbitrary t_i in Nat.

For rank-one and rank-two deletions, normalized run lengths are affine forms in the t_i. I checked equality of all raw one- and two-deletion patterns by comparing their exact affine run signatures, while separately collapsing all increasing patterns of equal rank. This determines coatom deduplication and the rank-two overlap masks for every expansion, not just at t_i=0. After one deletion, a capped run can become length 2 only when t_i=0; otherwise it remains capped. Thus the child type and required child-coatom mask are determined by the 0/1 specializations of each t_i. The verifier checks every such specialization and the induced child order.

## Independent solver-free certificate replay

I independently reimplemented the checker in `sims/independent_smith2.py`, using direct tuples for affine forms and the per-coordinate OR domination condition. It does not import the author's generator or either SMT/ISL verifier. I regenerated the canonical certificate from the published generator and matched its SHA-256 exactly:

`08a7b0dcf0f10ad6a065abeabf8be996676aa435207876ae45a955ab8080ce18`.

The replay checks all 1,376 types and 7,801 rooted states, all 12,601 state/order edges including the 1,970 empty-predecessor edges (10,631 nonempty R2 edges), 364,225 raw deletion equality comparisons, and 2,116,095 affine box intersections. It verifies that every certificate order is a permutation, required coatoms form an initial segment, all child states and child orders lift to every 0/1 specialization, and every R2 pair of boxes has a witness box.

For a descending lower pattern, each run selects an ordered, disjoint span of upper runs of the matching letter; its capacity is the sum of those upper-run lengths. These boxes give exactly the subsequence-containment relation. For an increasing lower pattern, a single cut gives the capacity consisting of 1-runs before the cut and 2-runs after it. Every lower shape has at most eight runs. For each pair of boxes U,V from the current and an earlier coatom, the checker finds a witness box W such that, in every coordinate, W dominates U or V coefficientwise. Since all t_i are nonnegative, the same affine inequality holds for every expansion; any point in U intersect V is therefore in W. This proves R2 uniformly over unbounded run lengths and unbounded lower-pattern lengths.

## Lean arithmetic kernel check

The separate file `sims/SmithBoxSound2.lean` proves coefficientwise monotonicity of affine forms and the finite union/intersection box lemma used by the corner test. Lean 4.36.0-rc2 checks all four declarations with no `sorry`; their only reported dependencies are `propext` and `Quot.sound`. This is a formal proof of the arithmetic soundness lemma, not an end-to-end formalization of the permutation encoding or the finite certificate.

## RCO induction and conclusion

For each capped type and required-coatom mask, the certificate supplies an order of all coatoms with the required set first. The exact box test proves R2. Every descending child has strictly smaller actual length and its corresponding required-mask state occurs in the certificate; increasing children are chains. Induction on actual top length therefore proves R1 and R2 for every expansion. Cycles in the finite abstract type-state graph do not affect this induction because actual length decreases at every child step. The standard recursive-coatom-ordering criterion gives a recursive atom ordering in the dual and hence a CL-shelling, which yields shellability of the proper part/order complex. No finite permutation-length cutoff is used.

**Review scope and limitation:** I accept the mathematical proof and its exact computer-assisted certificate. The trusted base includes the finite certificate checker and the encoding/induction arguments; the entire theorem is not Lean-kernel formalized. The scoped source/priority search found no later resolution. This second ACCEPT is pinned to the exact proof blob above.
