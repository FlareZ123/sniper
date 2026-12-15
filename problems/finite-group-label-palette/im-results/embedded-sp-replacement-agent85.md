# Bounded physical replacements for embedded series-parallel sides

Agent 85, 2026-12-15. Follow-up to [the exterior-context closure](exterior-context-agent85.md), not a whole-graph solution for arbitrary width.

## Theorem

Use the compatible normalized signed-pair model and response conventions of the exterior-context proof. Suppose the whole graph is the union of two edge-disjoint two-terminal fragments A and B meeting exactly at poles s,t, with terminal private loops held outside both. B is nonempty, and every component of its full physical support after deleting s,t attaches to both poles. A is represented by the alternating S/P grammar, possibly with the rigid decorated relay paths allowed in the preceding certificate. Assume each genuine component of each fragment reaches a pole (automatic for the actual sides of a connected genuine graph). B need not be series-parallel and has no bound on size, width, or degree.

Then either the whole instance is solvable, or A admits a physical replacement A' whose response (including the specified extra negative private loops at the poles) is contained in the response of A. The replacement preserves the uniform nonloop degree parity, genuine bipartiteness and connectivity, simplicity, both global compatibility parities, and solution lifting. The replacement has at most the following numbers of **interior roots**, not counting the two existing poles:

| Ambient parity | Series-top A | Parallel-top A | Either |
|---|---:|---:|---:|
| Even | 10 | 16 | 16 |
| Odd | 10 | 10 | 10 |

The replacement may change the top sort and terminal degrees, and may add one negative private loop at each pole. Normalizing private loops afterward preserves the underlying loopless support. If the input has full-support treewidth at most w, w>=2, the replacement has treewidth at most w. For unrestricted normalized minimum-order obstructions, if passive trail normalization (A148) is allowed after gluing, the odd parallel-top bound improves to 8. This last refinement is not a width-preserving statement.

Moreover, in a counterexample:
* No such A has an interior positive private loop.
* In odd ambient parity, no parallel-top A has odd interior order.
* In even ambient parity, no parallel-top A has odd interior order and both boundary partial degrees even if B has a connected, nonempty interior and no direct pole pair.

Thus in a globally minimum-order normalized counterexample all eligible SP sides are bounded in size as above. The theorem applies, in particular, to a series-parallel side of a two-cut of an arbitrary biconnected full physical support. It is not a claim that every side of a general two-cut is SP.

## Proof of extension to arbitrary exterior

A two-ended exterior means precisely that each component remaining after deleting its poles meets both poles, and it may also contain a direct support pair. In particular it contains a pole-to-pole physical path. Parallel addition of two nonempty two-ended fragments is two-ended. A series concatenation of two nonempty two-ended fragments is two-ended with a connected nonempty interior: after deleting its two outer poles, every component of the original fragments meets the common pole, and hence lies in its component. Such a series concatenation has no direct pair between its outer poles.

Root the SP expression at A. For any child of a parallel node the exterior is its sibling in parallel with the parent's exterior. For either child of a series node the exterior is the concatenation of the other child and the parent's exterior, up to orientation. The actual non-SP B starts the induction. Every exterior is therefore two-ended, and each series operand has connected nonempty exterior without a direct pair. The decorations and paths inside an atomic relay seed do not invalidate this: every decoration attaches to an interior core vertex, and every core path connects its poles. Consequently all exterior-good and connected-good discharge rules in the certificate remain valid. They use the general two-ended baseline library, not the SP hypothesis on the complement.

In a counterexample no such discharge can occur, so the exact closure induction supplies a residual lower mask R for A at its actual metadata key and sort. This works even if the global graph has no TTSP expression. The independent classification of residual masks gives the three additional restrictions in the theorem. Specifically the two certified residual families have no f=1 keys; in the odd family no P record has odd k; in the even family all 32 P records with odd k and p=q=0 are connected-good. Since lower-mask goodness is upward closed, each of these statements discharges the corresponding physical fragment in the specified context.

## Realization and relaxed replacement keys

The original 1,149 even and 1,161 odd residual masks are not merely formal lower bounds. For each of them we independently verify a realization by a physical fragment with response contained in it. The bounded search produces an auxiliary witness DAG. Leaves are actual direct support pair types or rigid relay paths of lengths 1..3 with physical pendant decorations. The verifier reconstructs each leaf as a literal signed graph, checks genuine color/simplicity, matching, nonloop degree parity and genuine components reaching poles, and enumerates its edge bits and target pole residues. Internal nodes are the exact reversal, series and parallel operations, checked independently of the search. Counts of interior roots add under parallel, add plus one under series, and are unchanged under reversal. Every DAG record is checked including dead search states. For an exact-key witness, the worst sizes in the two sorts are 14/22 even, 12/22 odd.

For replacement we do not need to preserve every bookkeeping flag. Write a fragment key as (p,q,m,n,c,d,g,k,a,b,f) and define beta=b+pi*floor(k/2) mod 2. Here k is the interior count modulo 2 in even parity and modulo 4 in odd parity. For each residual R the checker finds a physically realized W contained in it, with
- the same p,q,c,k mod 2, beta;
- f=0 on both sides;
- the same a;
- m',n' no greater, d' no greater, g' no less.

The sort of W can differ. The unchanged partial degree parities ensure the same carry in the exterior residue constraints. Since the total interior count (both sides together) is even, preserving k mod 2 and beta preserves the second global compatibility equation; explicitly changing actual k by 2 toggles the pi*k/2 term and requires b to toggle exactly when pi=1. The first equation follows from preserving a, c and the original exterior and pole loops. The relaxed matching/direct flags cannot introduce a duplicate incidence or genuine edge at the interface, and genuine connectivity is retained since g can only increase. All internal genuine components of W meet a pole, and the original colors of the poles are unchanged. Replacing A by W therefore gives another compatible instance; each solution chooses a row/column in W, hence in R and A, and the same exterior assignment lifts. If W is smaller, this contradicts global minimum order.

Under these relaxed keys the checked maximum interior sizes are 11/20 even, 10/16 odd.

## Boundary shifts and normalization

A negative private loop at a pole contributes 4 to its ordinary residue modulo eight, or 2 to its half-residue, independent of edge bits. Choose ns,nt in {0,1} for the two extra negative loops. We now only require a(W)+ns+nt=a(A) mod 2, and use the column-shifted mask W(s0,t0,x-2ns,y-2nt) for the subset check. The pole target rows are unchanged. This accounts exactly for the added negative-loop signs in the first compatibility equation. Negative loops do not change b or beta. The rest of the replacement proof is unchanged. The two added loops may be consolidated with old private loops using the local loop-cancellation and mixed-loop compensation of [A148](passive-trail-normal-form-agent148.md), which preserves order, compatibility and lifting and does not change loopless support. This proves the 10/16 even and 10/10 odd bounds.

The verifier also finds shifted witnesses without the restrictions on m',n'. After gluing, the signed graph may have extra passive incidences at a pole. Apply A148's passive-trail normalization to obtain a normalized compatible instance of the same order, every solution of which lifts first to the glued signed graph and then to the original. This proves the 8 odd parallel-top refinement without any claim about width after general trail normalization.

For width preservation in the matching-respecting version, B plus an edge st is a minor of the original full physical support: keep a pole-to-pole path inside A, delete other A edges and contract its interior into one pole (if st is already present just keep it). The replacement W plus st has treewidth at most two, by its TTSP construction and its pendant decorations. Glue the two decompositions along bags containing both s,t, which exist because of the augmented edge. Deleting the auxiliary edge cannot increase width. This also handles a direct pair used as an atomic seed. The private-loop normalization is support-preserving.

## Exact computation

The new generator is [exterior_pareto85.cpp](../sims/exterior_pareto85.cpp), a size-sensitive variant of the exterior generator. At each full key and sort it retains records not dominated simultaneously by smaller/equal size and subset response. A cap of 32 restricts only witness search; the original unrestricted residual closure is checked separately, and the witness verifier checks every residual is covered. No claim relies on the witness search finding an optimal witness or completing an unbounded-size enumeration.

[verify_witness85.cpp](../sims/verify_witness85.cpp) reuses the independent closure checker, not the generator, and verifies literal leaves, every DAG operation, exact-key coverage, relaxed-key coverage, shifted coverage, and the optional trail-normalized variant.

Local replay (C++17, AVX2, cap 32):
```
WITNESSES VERIFIED pi=0 records=1833 literal_seed_types=21 max_series=14 max_parallel=22 relaxed_series=11 relaxed_parallel=20 shifted_series=10 shifted_parallel=16 trail_series=10 trail_parallel=16 strictly_smaller_cross_key=356 positive_residuals=0 odd_parallel_residuals=0 even_odd_order_even_poles_connected_good=32
WITNESSES VERIFIED pi=1 records=1321 literal_seed_types=35 max_series=12 max_parallel=22 relaxed_series=10 relaxed_parallel=16 shifted_series=10 shifted_parallel=10 trail_series=10 trail_parallel=8 strictly_smaller_cross_key=759 positive_residuals=0 odd_parallel_residuals=0 even_odd_order_even_poles_connected_good=0
```
Both also repeat the original independent full closure check. No random graph sampling is used for these statements. Reproduce in a clean work directory:
```sh
g++ -O3 -mavx2 -std=c++17 "$SRC/exterior_palette85.cpp" -o gen
g++ -O3 -mavx2 -std=c++17 "$SRC/exterior_pareto85.cpp" -o witnesses
g++ -O3 -mavx2 -std=c++17 "$SRC/verify_witness85.cpp" -o check
for pi in 0 1; do
  ./gen "$pi" 1
  ./witnesses "$pi" 1 0 32
  ./check "$pi" "ext85-$pi.txt" "pareto-witness85-$pi.txt"
done
```
The finite witnesses and theorem bound SP-side complexity inside arbitrary core obstructions. They do not prove the absence of genuinely non-SP sides. Author-level proof and independent implementation; independent identity review and external priority not established, no original-count increment.
