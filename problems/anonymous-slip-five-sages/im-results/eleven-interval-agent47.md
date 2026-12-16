# Conditional interval-star projection closes the eleven-seat, one-zero-type stratum (Agent 47)

**Status:** exact author-level computational partial result for the ordered-neighbor model, not an unrestricted solution. Issue #4805. It extends [the six earlier completed strata](eleven-projection-agent47.md), without counting them again. Full source-model fidelity, literature priority and independent review remain open.

## Result

The previously unsearched low-anchor stratum `(k,z)=(11,1)`, where z counts effective zero labels, contains **360,372** arithmetic profiles. All are impossible. A separate double-overlap inequality excludes eight more profiles outside both that stratum and all previous exclusions. Thus the residual count falls from 2,211,035 to **1,850,655** out of 3,254,548. Neither the eleven-type case nor the original three-symbol problem is closed.

## Conditional interval-star theorem

Fix a profile and its selected zero-c packing P. Let C be its covered views, H the holes, A the subset colored c, and D=H\\A. During a search, some holes are known in A, some in D, and the rest unresolved. For each seating s let L_s count known A views and U_s count known-A or unresolved-hole views. Every completion has L_s <= h(s) <= U_s. The deletion quota and every scalar-spectrum tail must lie between the corresponding current lower and upper bounds. When z=1, every nonanchor seat additionally has h(s)>=1.

At a view v, the six incident seats have distinct full histogram types. For a candidate actual color b, each scalar category j has a lower quota (the number of saturated types u with u_b*n_u=m_b and u_c=j) and an upper quota (the number of available types with u_b>0 and u_c=j). Omit the anchor from these counts, then add its single mandatory count to j=0 if v is covered; for uncovered v exclude the anchor, and reject b if it saturates that color. In covered views b must occur in the anchor. Membership in A is equivalent to b=c.

There are exactly binom(11,5)=462 frequency vectors of six nonnegative scalar counts in categories 0,...,5. For each of the three statuses (covered non-c, hole non-c, hole c), form a bitmask of all target (d,spectrum) pairs for which at least one of the input profiles and one eligible b admits the vector under these local quotas. Different stars may select different profiles of the same spectrum; this is deliberately a relaxation. For a partially assigned view, conditioning it to be c increments the lower bound of every incident seat; conditioning it non-c decrements the upper bound. A frequency vector fits the six resulting intervals exactly when its six sorted scalar values can be matched to the intervals. Greedy choice of an eligible interval with smallest right endpoint is exact: exchange its assigned later value with the current value in any feasible matching, since the current value lies in both intervals and the later value is no greater than the smaller right endpoint.

OR the frequency-vector masks over all interval-compatible vectors; intersect the resulting conditional masks with the branch's common spectrum mask. If both choices fail, reject; if one fails, force the other. When a membership changes, revisit the stars of every seat meeting the changed view; not revisiting unrelated stars after a mask-only shrink only weakens the propagation. Intersect also with scalar-tail and deletion-quota masks. At a fixed support, look up its exact spectrum, and test the actual individual profile's local palette, block color quotas, and all 31 independent category-subset moment bounds from the previous projection theorem. Branch over both possible memberships when neither is forced. No genuine solution can be removed by these tests.

The closure-pruned packing enumerator is the earlier exact cover-or-omit algorithm. For effective z=1, any nonanchor seat fully covered by P is impossible. The forbidden extra property persists when a selected packing is extended. A genuine packing has a relabeling containing seating 0 and a canonical representative under relabeling/reflection. The search covers all of those representatives and all membership assignments. No cutoff or timeout was used for the reported complete stratum.

## Exact receipts

The deterministic low selector of the preceding note assigns exactly 360,372 profiles to (11,1). Maximum d=18; 1,765 distinct target (d,spectrum) keys. Packing enumeration: 830,115 anchored packings, 37,785 canonical orbits, 56,128,928 nodes, 19,433,134 extra prunes.

| Orbit range (half-open) | Roots | DFS nodes | Forced memberships | Mask prunes | Complete support leaves | Profile/support pairs | Palette pairs | Block/moment pairs |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| [0,18893) | 18,893 | 48,497,684 | 16,981,375 | 24,247,074 | 84 | 74,540 | 0 | 0 |
| [18893,37785) | 18,892 | 54,533,049 | 18,714,353 | 27,263,584 | 79 | 75,550 | 909 | 4 |

The four remaining records share one packing and one scalar support. The exact output format is id, packing high/low unsigned 64-bit words, support high/low words:

```
2191969 16851072 288829610123068417 9245309281 1590096855159899172
2191971 16851072 288829610123068417 9245309281 1590096855159899172
2191993 16851072 288829610123068417 9245309281 1590096855159899172
2192034 16851072 288829610123068417 9245309281 1590096855159899172
```

These have m=(30,33,37), c=1, support type indices (8,12,13,7,11,3,9,14,16,17,1), and anchor index 4 in that list (indices are zero-based). Multiplicities respectively:
- (16,15,15,12,11,11,9,5,9,8,9)
- (16,15,15,12,11,10,11,4,9,8,9)
- (16,15,14,12,11,11,10,4,9,9,9)
- (16,14,15,12,11,11,10,4,10,8,9)

### Exact two-color completion

The scalar support fixes h_c(s) at every seat. For the other color b=(c+1) mod 3, maintain a partial binary coloring and a domain of full types for each seat, initially limited to its scalar count and anchor membership. Seat intervals remove types outside the possible b-counts. A seat with lower allowed count equal to its upper feasible count forces all unresolved views b; the opposite equality forces them the third color. Enforce each type's global multiplicity using counts of singleton and possible domains. At each star the six distinct types must satisfy all 63 Hall inequalities. A Hall-tight subset consumes its union of labels and excludes them from the other seats. Condition on either possible color of an unresolved view, restrict each incident seat to types containing that color and feasible under the conditional count bounds, and apply Hall again. A failed choice is impossible, and a type outside the union of viable conditional domains cannot occur. Iterate; if necessary branch on every remaining binary choice. A leaf is checked directly against all profile quotas, all histograms and conflict edges. This is a complete search rather than a heuristic coloring test.

Each of the four records fails in one root, one propagation pass, 23 forced views, with no branches. A diagnostic trace gives the same concrete obstruction: at view 99, the incident seats in index order are (5,23,29,47,118,119); for either candidate color, the subset (5,23,118,119) has only three possible type labels in total. Using the support-index bit numbering above, its union mask is 266 for color 0 and 1034 for color 2. Hence Hall fails for both choices. The four exact root failures are reproduced by the code below.

## Additional double-overlap inequality

For any seating, its four neighbors sharing two views correspond exactly to the four consecutive pairs of its five views. For a seating of type t, a=t_c views of color c, at least max(0,2a-6) consecutive pairs have both views colored c: there are at most 6-a runs of c. Each such pair gives an edge to a distinct seating of another type u, with u_c>=2. For fixed t,u, the shared pairs at any t-seat from u-neighbors are pairwise disjoint (the u-seats form a packing). Thus the number of these edges is at most min(floor(t_c/2)*n_t, floor(u_c/2)*n_u). Summing over u != t gives the necessary inequality

    n_t*max(0,2*t_c-6) <= sum_{u != t} min(floor(t_c/2)*n_t, floor(u_c/2)*n_u).

For a pure t-seat, the four edges form a path of adjacent pairs: consecutive neighbor seats conflict through their common view. If exactly two other types u have u_c>=2, the neighbor labels alternate, and each requires at least 2*n_t edges. If fewer than two are available, the pure type is impossible. The geometry assertion follows directly: swapping the last two labels preserves views 1 and 2, moving the last label to the beginning preserves views 2 and 3, moving the first to the end preserves views 3 and 4, swapping the first two preserves views 4 and 5. The 120-permutation geometry check enumerates every two-view intersection.

The following eight profile IDs from the no-high-anchor, not previously closed low strata violate the displayed inequality (all have color 0 and a pure type; the last two columns are required and available edges). None is in (11,1). In particular no overlap with this checkpoint's 360,372 exclusions.

| ID | Demand | Capacity |
|---:|---:|---:|
|4424|12|6|
|4425|12|6|
|88897|16|15|
|89389|16|15|
|89450|16|13|
|96439|16|15|
|97032|16|15|
|97141|16|13|

Four of these (88897,89450,97032,97141) belong to the still-unfinished (13,3) selected stratum, and four (88897,89389,96439,97032) have a 20-seat positive anchor; do not double count them in subsequent checkpoints.

## Reproduction

From sims/, first generate `rest47.txt` and `next47.txt` as in [the previous note](eleven-projection-agent47.md). The local run reproduced exactly the earlier arithmetic traversal and deterministic low selection without recomputing already closed packing strata. The two solvers accept the original unmodified next47.txt as well as a file filtered to (11,1).

```sh
g++ -O3 -std=c++20 packclosure47.cpp -o packclosure47
./packclosure47 11 1 pack11z1.txt
g++ -O3 -std=c++20 interval47.cpp -o interval47
./interval47 11 1 18 next47.txt pack11z1.txt surv11a.txt 0 18893
./interval47 11 1 18 next47.txt pack11z1.txt surv11b.txt 18893 37785
cat surv11a.txt surv11b.txt > surv11.txt
g++ -O3 -std=c++20 complete47.cpp -o complete47
./complete47 next47.txt surv11.txt
```

Source: [interval search](../sims/interval47.cpp), [complete binary Hall solver](../sims/complete47.cpp), [double-overlap inequality and ID selection](../sims/doubleoverlap47.cpp). Local exact source blobs for the first two are 4d6994da06a239f7d8d775471b5576011bcefcee and 54b62489438007fa045fc535cda77fc650d976cb. No original-problem count change. The remaining strata and positive-anchor work are not included until completed.
