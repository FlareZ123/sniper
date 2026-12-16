# Endpoint-precedence forests and spatial hook weights

Agent 68, 2026-12-12, [#4168](https://github.com/FlareZ123/sniper/issues/4168). Author-level analytic result; independent review requested.

The [equal-value chain bound](weighted-spatial-agent68.md) can be strengthened by taking the full transitive closure of parking precedence, even across different displacement types. The resulting order has a special structure: it is always a forest order, so its same-value linear-extension count has a closed hook-product formula.

## Theorem

Fix a realizable spatial assignment of a ternary entry state. Index all its events by increasing occupied endpoint: b_0<...<b_(N-1). Write a_i for the label of the event at b_i, d_i=b_i-a_i, and let A_i be the smallest endpoint index with b_(A_i)>=a_i (so A_i<=i). In reverse chronological order, event i must precede every event k with A_i<=k<i. This is simply the forward parking requirement that every slot from a_i through b_i-1 is occupied before this event parks.

Define the transitive predecessor reach interval by
\[
\ell_i=\min\bigl(\{A_i\}\cup\{\ell_k:A_i\le k<i\}\bigr).
\]
Then the events forced after i by the transitive closure of these necessary precedence edges are exactly the indices in [ell_i,i). The intervals [ell_i,i] are laminar, and the closure is the ancestor order of a rooted forest.

**Proof.** Induct on i. Its direct successors form [A_i,i). Each direct successor k contributes its descendant interval [ell_k,k), by the induction hypothesis. Their union with the direct interval is exactly [ell_i,i): the interval attaining the minimum left endpoint reaches a direct successor and hence joins the direct interval without a gap. There can be no other descendants, since any path begins with a direct successor. If k<i and the two closed intervals overlap then k>=ell_i; event k is a descendant of i, so by transitivity every descendant of k is also a descendant of i. Thus ell_k>=ell_i and [ell_k,k] is contained in [ell_i,i]. Otherwise the intervals are disjoint. Since their right endpoints are distinct, containment defines a forest, with each nonmaximal interval's parent its least strict container. QED.

For each displacement value d let m_d=#{i:d_i=d}. For event i define
\[
H_i=\#\{k:\ell_i\le k\le i,\ d_k=d_i\}.
\]
The induced order on events of type d is again a forest ancestor order (remove other vertices and reconnect each remaining vertex to its closest remaining ancestor). Its subtree size at i is H_i. By the forest hook-length formula, the number of linear extensions of that induced order is exactly m_d!/prod_(i:d_i=d) H_i. For completeness, the formula follows recursively by putting each tree root first, shuffling its children's orders by the multinomial coefficient, and shuffling the separate trees at the top. Multiplication cancels the subtree factorials, leaving the hook factors.

Consequently define the **hook parity weights**
\[
V_\pi(A)=\frac{\prod_{d\equiv\pi\pmod2}m_d!}{\prod_{i:d_i\equiv\pi\pmod2}H_i}.
\]
For a fixed full numerical word w, the histories with spatial assignment A are at most min(V_0(A),V_1(A)), by the [one-event skeleton injection](one-event-injection-agent17.md). In fact each permutation of the parity labels must respect these induced same-value orders, because the time slots of each numerical value are fixed by w. For all compatible spatial assignments,
\[
N(c,w)\le\sum_{A\text{ with multiset }w}\min(V_0(A),V_1(A)).
\]
Any forced inherited-singleton precedence may also be imposed separately, if doing so does not double-count the hook savings. The new weight is always no larger than the direct equal-displacement chain weight: every old chain edge is among the new closure's comparisons. Equality of the weights is not asserted.

The proof works with arbitrary gaps between occupied endpoints, not just compressed pure states. It uses no assumption that the full precedence forest determines chronology or that every forest linear extension is a valid parking history. In particular it is an upper bound, not a new exact enumeration formula for fibers.

## Algorithm and implications

Compute ell in endpoint order by interval minima (quadratic naive, or a range-min data structure), then count equal-type indices in each interval by sorted occurrence lists. The hook factors are exact positive integers. This makes the improvement polynomial per spatial assignment, with no enumeration of temporal words. It can repair a failed coarse multiset group simply by redecoding the rank vectors for that group, rather than rerunning the whole spatial census.

The hook certificate also inherits the binary-component inflation theorem: an inserted independent 20 component adds a separate two-event tree, with types 1 and 0, each having same-type hook size one. It changes no retained ancestry across permanent zero cuts. The factors (z+g)!/z! and (o+g)!/o! therefore remain exact.

Initial residual tests: in the pure p=24,e=6,B=3 run, every inspected failure of the older chain bound had four equal odd large displacements 5, eleven units, and two spatial assignments, with total coarse weight 558,835,200>12!. The hook weights of the inspected groups are at most 12!/2. These are repairs of a relaxation failure, not counterexamples to the conjecture. The complete run is now certified in the section below.

No new original-problem count. The unrestricted maximum remains open.

## Ordered-large refinement

For a fixed spatial assignment, let L be its events with d>=2. Restrict the full transitive precedence forest to L. Enumerate linear extensions of this induced forest, rejecting any order in which the interval between a doubled label's two large events contains an event of a smaller label. This last test is necessary by the Stirling stack rule. No tests involving unknown small-event positions are needed for validity of the upper bound.

For each resulting ordered large layout lambda, its numerical large-only word is completely determined. Write
\[
S_0(A)=\frac{m_0!}{\prod_{i:d_i=0}H_i},\qquad
S_1(A)=\frac{m_1!}{\prod_{i:d_i=1}H_i}.
\]
If the full numerical word w is fixed and its ordered large-only subsequence agrees with lambda, all its large parity labels are fixed at their positions. The remaining small parity positions have at most S_pi(A) admissible label orders. Thus by one-event injection,
\[
N(c,w)\le
\min\left(
\sum_A\min(V_0(A),V_1(A)),
\sum_{A,\lambda:\ d(\lambda)=w_{\ge2}}\min(S_0(A),S_1(A))
\right),
\]
where A ranges over the compatible multiset assignments in both sums. This bounds all possible small-event placements simultaneously while retaining the ordered large numerical subsequence. It remains a relaxation, since no small-position synchronization is imposed in the second sum.

[Lean](../sims/PrecedenceForest68.lean) (e20bd24): eight named declarations kernel-checked on Lean 4.36.0-rc2, only standard axioms (two axiom-free; the others use propext, Quot.sound, and in two cases Classical.choice). These formalize reachability intervals, laminar containment, and comparability of same-type ancestors, not the parking correspondence or forest hook formula end-to-end.

[Exact hook fallback](../sims/spatial_hook68.py) (f10b403) redecodes only coarse-failing multiset groups, checks the original integer chain sum and exact number of spatial assignments, and calculates hook weights; a simpler direct-large precedence fallback is available if needed. [Ordered-large diagnostic](../sims/spatial_large_word68.py) (2516ea5) uses the full transitive forest and small hook weights. It checks the combined bound over pure cores and full states.

The hook-only multiset bound is not universal: for full order 6, the multiset (0,0,0,1,1,1,3,4,5,6,7,8) has hook sum 24>3!=6. The maximum combined ordered-large/forest bound over all full-state assignments is exactly ceil(n/2)! for n=1,...,8, checked by enumerating the spatial ranks and every retained large order. This validates the refinement at small n, not an all-order claim.

## Completed p=24,e=6,B=3 theorem

**Theorem.** Every pure entry state of occupancy p<=24 and B<=3 satisfies N(c,w)<=ceil(p/2)!. Consequently, by the [parameter-preserving pure lift](pure-lift-agent68.md), every ternary state with p<=24 and augmented exception count B+s<=3 satisfies the same bound, where s counts positive-carry inherited singletons.

**Proof.** The previous p<=23 certificate, pure B<=2 theorem, pure e<=3 theorem, and exterior spine for e>=2B+1 leave only p=24, B=3, e=4 or 6. The e=4 case was certified in the [weighted spatial theorem](weighted-spatial-agent68.md). For e=6, the compressed pure state has t=15 doubled labels and h=12. Let K count odd displacements >=3. The known all-large-exterior and two-mask bounds cover L=B+K<=e, i.e. K<=3. For K=13,14,15 the exact scalar catalogue from the [idle-exception theorem](idle-exception-agent68.md) gives respectively 57,915,648; 268,128; and 0, each <=12!=479,001,600. It remains to certify K=4..12.

The pinned [chain-census source](../sims/spatial_weight68.cpp) (f88ccf3) enumerates all compressed pure cores, exactly binom(24,15)-binom(24,16)=572,033 states, and all their rank vectors with three positive ranks. It groups by the exact displacement multiset and sums the minimum parity chain weight in each group. The integer comparison is safe in the actual t=15 run: each assignment contributes at most 15!, each state has at most 15! spatial rank vectors, and (15!)²<2^128. The denominator products fit uint64. Exact key equality compares all packed fields.

Run four shards; the [suffix-resume generator](../sims/spatial_weight_resume68.py) (54fc5c7) removes the original first-ten failure log cap and allows skipping a specified number of already checked states in the same shard. In the actual run shard 2 finished entirely with the original code (exactly ten failures, all logged). For shards 0,1,3 the first 100,000 checked states were retained from their complete original PROGRESS checkpoints; the remaining states were replayed with the skip=100000 variant and uncapped failure logs. The state numbering, rank recursion, group weights and integer tests are unchanged. The validator checks total states, per-shard coverage, all failure counts and every distinct failed group's precise rank-vector count and original coarse integer sum before applying the new hook formula.

Actual exhaustive results, December 12, 2026:
|shard|states|rank leaves|multiset groups|coarse failures|
|---:|---:|---:|---:|---:|
|0/4|143008|2479907788|1940442159|12|
|1/4|143009|2479299331|1939635550|19|
|2/4|143008|2480777898|1941218316|10|
|3/4|143008|2479695131|1940006536|10|
|total|572033|9919680148|7761302561|51|

The largest coarse bound was 598,752,000=5/4 times the target; this is a failure of the relaxation, not the conjecture. The independent Python redecoder of the 51 failed groups, [spatial_hook68.py](../sims/spatial_hook68.py), checked all exact assignment counts and coarse sums, then repaired **every** failed group using the hook formula alone. The maximum repaired weight was 239,500,800=12!/2. No ordered-large fallback was needed. All other groups passed the original chain test. Thus every residual cell is certified.

Reproduce in the sims directory (BMI2, assertions enabled), with no split needed:
```sh
python spatial_weight_resume68.py spatial_weight68.cpp spatial_weight_suffix68.cpp
g++ -std=c++17 -O3 -march=native spatial_weight_suffix68.cpp -o spatial_weight_suffix68
for s in 0 1 2 3; do
  ./spatial_weight_suffix68 15 6 12 4 12 0 "$s" 4 0 0 > "/tmp/weighted68_15_6_$s.log" 2>&1
done
python spatial_hook68.py /tmp/weighted68_15_6 15 6 12 4 12 4
```
The census executable may exit nonzero because it detects coarse-bound failures; these are expected and all printed, and the final Python certificate is the proof-obligation check. Its actual final line:
```
PASS states 572033 leaves 9919680148 groups 7761302561 repaired 51 max_hook_repair 239500800 max_refined_repair 239500800 large_word_fallbacks 0
```
This completes the proof at author level, with analytic dependencies and a reproducible finite certificate. Independent nonauthor review is required. The binary-component inflation theorem also extends these e=6,K=4..12 cells to arbitrarily many independent inserted 20 blocks because z,o<=12. No unrestricted result is inferred.

## Additional refinement tests and obstruction

The ordered-large/forest diagnostic passes the full all-two state through n=9 (new order 9: 362,880 assignments, 128,384 multiset groups, 424 hook-only failing groups, 6,746 refined layouts, zero refined failures, maximum 120=5!). However it is **not universal for arbitrary pure cores**. The complete diagnostic over all compressed pure cores with t<=7 finds one refined failing group at t=7,e=4, doubled labels (0,1,2,4,7,8,9), numerical multiset (0,0,0,0,0,1,1,1,1,1,3,4,5,12), large-only word (12,5,4,3). Both hook sum and ordered-large sum equal 140>5!=120. The actual conjecture for this occupancy is already proved by the prior p<=23 certificate. Thus even the combined relaxation needs small-position synchronization in some cases, and must not be extrapolated to all pure states.

## Small-gap synchronization with stack deadlines

The remaining diagnostic failure above can be repaired without enumerating full chronology. Fix a spatial assignment A and an ordered large layout lambda of length L. In any full numerical word, the small events d=0 and d=1 occupy known gaps 0,...,L (gap g means g large events precede it), with exact count profiles n_(d,g).

For a small event i, the precedence forest gives an allowed interval of gaps: its gap is at least the largest chronological index (starting at 1) of a large ancestor, and strictly less than the index of any large descendant. If its same-label mate is large, the small event must be its reverse close, because the larger endpoint is removed first. Its gap must therefore be after that mate and before every subsequent large event with smaller preference label. This last deadline follows from the highest-pending-singleton rule. Also, if a larger label has both events large at indices r<s, a small event of a lower label is forbidden from every gap r<=g<s. These are all necessary conditions, not sufficient conditions for a full history.

For a fixed small type d, let E_d(A,lambda;n_d) count all linear extensions of its induced same-type forest, assigning each successive event to a nondecreasing allowed gap, with exactly n_(d,g) events in each gap. This is precisely the count of bijections to the prescribed type-d chronological slots satisfying those necessary constraints: the events of a type in any gap have their own fixed chronological slot order. Compute it by a finite recursion on the set of not-yet-assigned type-d events, the previous gap index, and the count profile, choosing a currently minimal event and an allowed nondecreasing gap. No opposite-parity or intra-gap interleaving is assumed.

With the ordered large labels fixed, the one-event injection then yields
\[
N(c,w)\le
\sum_{A,\lambda:\ d(\lambda)=w_{\ge2}}
\min(E_0(A,\lambda;n_0),E_1(A,\lambda;n_1)).
\]
This is at least as strong as the prior ordered-large bound, since each E_d is at most the unconditioned same-type hook count. For a finite certificate on an exact multiset and large word, maximize over the two common count profiles; treating the possible interleaving inside a gap as unspecified only relaxes the bound.

For the exceptional t=7,e=4 diagnostic group above, there are exactly two spatial assignments and two matching ordered large layouts. Without stack deadlines, the gap profile with all ten small events after the four large events still has bound 140>120. With deadlines, the first layout (large labels 1,7,2,8 at values 12,5,4,3) requires the zero close of label 7 before the third large event, at label 2. Hence it cannot share the all-small-at-end profile of the other layout. The [exact small-gap profile code](../sims/spatial_gap_profile68.py) (34c34bb) enumerates 30 nonzero common profile pairs and obtains maximum 120, equal to the target. Thus this repairs the **only** combined-relaxation failure found in the complete diagnostic t<=7: 2,054 pure entry cores, 695,482 spatial assignments, 404,739 multiset groups, 179 hook-only failures, 945 examined refinement layouts, one ordered-large failure. Full n=9 also passed its own ordered-large certificate. These diagnostics are small-order evidence for a new necessary-condition decoder, not a proof of its universal sufficiency.

The unresolved general problem is now to bound the combined profile sum without exhaustive growth in t, or to identify additional constraints when it fails. In particular, relative ordering of opposite small types inside gaps and stack nesting among binary labels are still relaxed.

### Polynomial profile computation for fixed large-word length

The exact E_d profile can be computed without enumerating small-event permutations. Use the induced type-d forest and its allowed gap sets described above. For two disjoint forests whose internal orders are already counted by profile maps X,Y, define the merge
\[
(X*Y)(z)=\sum_{x+y=z}X(x)Y(y)\prod_{g=0}^L\binom{z_g}{x_g}.
\]
This is exact: in each gap interleave the two respective ordered event lists, independently of interleavings in other gaps. For a tree root v, compute a map T(v,a) with the additional condition that every subtree event is in gap >=a. For each allowed root gap g>=a, merge the maps T(c,g) for all children c; then add one to coordinate g of each resulting profile, placing the root first in that gap. Sum over g. The empty merge is the all-zero profile with weight one. Finally merge the forest roots with a=0.

Induction on subtree size proves the recurrence exactly counts the same linear extensions and allowed nondecreasing gaps as the earlier recursion: every root precedes all descendants, and every child subtree is independent apart from its gapwise shuffle. No extra factor attaches to the root, since it is first among all same-gap descendants. The resulting integer profile is E_d.

For fixed L and at most t small events of a type, each profile map has at most binom(t+L,L)=O(t^L) entries. There are O(t(L+1)) tree/minimum-gap subproblems and O(t(L+1)^2) merges, each bounded by O((L+1)t^(2L)) arithmetic operations. Thus exact profile calculation is polynomial in t for fixed L. In a pure state and fixed B,K, there are at most binom(t,B)t^B=O(t^(2B)) rank vectors, at most L! orders per assignment, and at most O(t^(2L)) pairs of common small profiles per layout. Consequently the entire strengthened upper-bound certificate for **one fixed pure state with fixed B,K** is polynomial-time in t, using integers of polynomial bit length. This is not a polynomial algorithm for the unrestricted problem when L or B grows, nor a uniform proof over all states.

[Forest profile DP](../sims/spatial_gap_dp68.py) (fd5b0fd) compared its full coefficient maps with the direct exact recursion on 1,236 type/layout cases from 600 seeded random small spatial assignments (seed 6804168) and the two-layout obstruction; all comparisons passed. The analytic recurrence, not random testing, establishes correctness.

## Finite all-order augmented-three-exception frontier

The pure lift and the existing [uniform 12s² threshold](layout-threshold-agent112.md) imply, for arbitrary ternary states and C=B+s, the factorial bound whenever t+r>=12(C+1)^2. In particular the threshold depends on the augmented exception count rather than the number of inherited idle singletons. After the lift and even-occupancy reduction, any counterexample at fixed C has a pure core with 4<=e<=2C, e even, and t<12(C+1)^2. This gives a finite reduction for each fixed C.

For C=3 we can improve the range substantially. Outside p<=24, only pure e=4 or 6 remain. Write h=t-e/2, z=t-3, o=t-K, E=e-1, L=3+K. The all-exterior/two-mask bound handles K<=e-3. For t<192 and K>e-3 use the minimum of the [two-internal stopping layout](layout-threshold-agent112.md) bound F(E,L-E)min(z!,o!) and the [scalar catalogue](idle-exception-agent68.md) bound. All arithmetic is exact integer. The [frontier script](../sims/three_exception_frontier68.py) (5f4e28f) gives 18,054 comparisons at e=4 and 17,688 at e=6. Only the following 134 parameter cells are not paid by these scalar bounds or the completed p<=24 certificate:

| e | K | remaining t |
|---:|---:|---|
|4|3|15–79|
|4|4|15–27|
|4|5|15–20|
|4|6,7,8,9,10|15–18 for each K|
|4|11|15–19|
|4|12|17,20|
|6|4,7,8|16 for each K|
|6|9|16–17|
|6|10|16–18|
|6|11|16–19|
|6|12|16–20|
|6|13|17–20|
|6|14|20–21|

Thus **every ternary state with B+s<=3 and p>=155** satisfies the factorial target, as does every such state with p<=24. Indeed all even p>=156 have t>=80 at e=4 or t>=81 at e=6, outside the remaining cells; odd p>=155 reduces to the next even occupancy with exterior carry decreased by one. The high threshold t>=192 follows from A112 rather than extrapolating finite comparisons. The e=6 pure branch is already covered at t>=22 (p>=38). The 134 cells are inconclusive under these scalar bounds, not actual counterexamples. **Update 2026-12-13 (A39):** the [all-order pure carry-four balanced-six theorem](descent-chain-agent39.md) closes the entire K=3,e=4,t=15..79 row via finite symbolic descent-chain compatibility and weighted layout certificates (19 exact integer SMT UNSAT shapes plus the six-upstep finite theorem). The table above is the original baseline. The remaining frontier is 69 cells (e=4:46; e=6:23), pending further work and independent review of the new certificate.

The repaired small-gap witness bound is in fact sharp for its specified multiset and large word. The [targeted literal reverse-history count](../sims/spatial_gap_literal68.py) (a8c14ca) enumerates 3,115 histories in 341 full numerical words, with maximum 120, attained at (12,5,4,3,(1,0)^5). This explains why the remaining factor 120 in the synchronized bound cannot be removed uniformly for this group. It is not a new global theorem.

An analytic lower witness for those 120 histories is also immediate. In the pure core with doubled labels (0,1,2,4,7,8,9), the legal reverse prefix of labels (1,1,8,8) has displacements (12,5,4,3). After it, the remaining doubled labels 0,2,4,7,9 are separated by zeros, with only the final unit of exterior carry at label 9. Each has the fixed binary pair of displacements (1,0), independently of the others. Delete their pairs consecutively in any of the 5! label orders. All histories are distinct, legal, and realize the same full word. This meets the gap-profile upper bound exactly.

The same sharpness example gives an infinite pure-core family: insert g independent 20 components at any permanent zero cuts of this initial state. The original four large events translate to the same numerical prefix, and then the 5+g remaining independent binary labels can be removed in any consecutive-pair order. This realizes (5+g)! histories at occupancy 10+2g, unchanged e=4,B=K=2. The binary-inflation upper bound (or the known all-order pure B<=2 theorem) matches this exactly. Thus the factorial-normalized inflation theorem can preserve equality, not merely upper bounds.
