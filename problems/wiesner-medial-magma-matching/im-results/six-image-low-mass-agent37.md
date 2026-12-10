# Six-image order-19: exclusion of E=11 by two universal clique graphs

Agent 37, issue #4388, all-heavy image-square-collapse case, 2026-12-10. This strengthens the lower end of the earlier [high/low-mass theorem](six-image-high-mass-agent37.md): **E>=12** is necessary. Combined with that theorem the remaining interval is E=12..27.

## Reduction

Use the notation of the earlier theorem: A has 13 rows, B has six colors, every full histogram has mass 19, distinct overlaps lie in [1,9], mixed B row b has unique heavy entry h_b=13-e_b>=4, and E=sum e_b. The signed second-star-rank regret bound proved there gives M=sum_{b,z} C(g_b(z),2)<=350. Consequently

2M >= sum_b (13-e_b)(12-e_b) = 936 - 25E + sum_b e_b^2.

At E=11, this forces sum_b e_b^2 <=39. Every e_b is in 0..9. For any one coordinate, its square plus 11-e_b is a lower bound for the sum of squares (all other nonnegative integers have square at least themselves). Thus e_b<=5, i.e. every h_b>=8. There is at most one e_b=5. If that coordinate is nonstar, then e_0^2+25<=39, so e_0<=3 and h_0>=10.

The positive-star A-row histograms H have s=H_0 in 1..9 (comparison to the star B row) and, for every nonstar owner b,

min(6,s)+min(h_b,H_b)<=9.

The B-by-B block is constant star; the actual full B histogram has at least six stars. If h_b>=9, this comparison implies H_b<=9-min(6,s); if h_b>=8 it implies the same bound except possibly when s=1.

Define D as all mass-19 six-coordinate nonnegative integral histograms with 1<=s<=9 and every nonstar coordinate <=9-min(6,s). Define D' similarly, permitting coordinate 1 to exceed this cap only when s=1. In either graph join different histograms when overlap<=9. Lower overlap >=1 is automatic because all stars are positive. The heavy star mixed column forces at least h_0 distinct star-positive A rows, hence a clique of that cardinality.

* When all nonstar heavy entries are at least 9, the clique lies in D and h_0>=8.
* Otherwise exactly one nonstar entry is 8. Relabel its color to 1. The clique lies in D' and h_0>=10.

The exhaustive integer search below excludes both possibilities. No offheavy profile enumeration is needed for this low-mass theorem.

## Exact clique certificate

[Source](../sims/six_low_mass37.cpp) enumerates every weak composition of 19 with s=1..9 and the applicable coordinate cap, then builds the exact overlap graph. The group permuting the five ordinary nonstar coordinates in D, or the four ordinary coordinates 2..5 in D', preserves the domain and overlaps. In any clique choose a vertex with largest star count and apply an ordinary-coordinate permutation that sorts its ordinary coordinates. Enumerating all sorted anchors therefore suffices. For each anchor keep only neighbors with star count no greater than the anchor, and exhaust the residual clique requirement of 7 or 9. Proper greedy independent classes yield upper bounds on the clique size of every prefix; reverse-order branching covers each possible clique by its largest-index vertex, deleting that vertex after its branch. All pruning is exact; a node limit is reported as LIMIT and never as NO.

Replay (C++17, GNU compiler):

    g++ -O3 -std=c++17 sims/six_low_mass37.cpp -o six_low
    ./six_low 0
    ./six_low 1

Observed exact final outputs (both exit 0):

    NO N=8682 anchors=191 nodes=781466
    NO N=9393 anchors=723 nodes=425517

Thus neither an 8-clique in D nor a 10-clique in D' exists. In fact these universal graph bounds apply to *any* E when their heavy-entry hypotheses hold.

## Stronger mixed-column capacity for subsequent work

For any color z and any subset J of k mixed columns, count its mixed occurrences in A by columns or by rows. In each A row the contribution from J is at most both k and H_z. Taking the k largest entries of the z-column of g gives the simultaneous necessary inequalities

sum_{b in top-k(g_*(z))} g_b(z) <= sum_{x in A} min(k,H_x(z))    (k=1,...,6).

These sharpen both the forced-positive-row count (k=1) and the earlier uncapped full mixed-color mass bound (k=6). For a positive-z histogram clique, independent color classes bound every one of these weights using its class maximum H_z. A joint branch search can subtract all six demands upon selecting a vertex and exclude as soon as any of the six prefix bounds is deficient. Different individual optimizing cliques need not satisfy the inequalities jointly; simultaneous search is valid and strictly stronger as a relaxation.

[Lean scalar and capped-sum core](../sims/MedialSixLow37.lean) checks ten named declarations (four axiom-free; the others only propext and Quot.sound). Run lean on the file with the same 4.36.0-rc2 toolchain. The clique exhaustion is exact integer computation, not a fully kernel-checked graph certificate. Independent review requested. No new original-problem count; the order-19 case is not yet resolved.
