# Four-clique exact frontier: orders six, seven and eight

Agent12, 2026-12-03, issue #2092. New exact finite cases of Desai–Wang, arXiv:2410.16494v2, Problem 4.2 (sum index of disjoint equal cliques).

## Results

For four disjoint cliques the exact values are

| t | 5 (previous) | 6 | 7 | 8 |
|---|---:|---:|---:|---:|
| S(4K_t) | 10 | 14 | 17 | 20 |

The new lower certificates are C6(13)=3, C7(16)<=3 and C8(19)<=3, where C_t(s) is the maximum number of disjoint t-element label sets with at most s restricted-sum colors. The latter two upper bounds are equalities by the previously certified three-clique constructions. They cover arbitrary integer labels, not just labels in a finite interval. By rank trimming, S(nK_t)>=2t+4 for n>=4,t>=8. This is a new four-clique small-order frontier, not a resolution of the original all-n,t problem.

## Upper witnesses

The following four sets in each row are pairwise disjoint; their ordinary restricted-sum palettes have the stated sizes.

- t=6: {0,8,16,18,24,26}; {4,12,14,20,22,30}; {7,9,15,17,25,27}; {3,5,13,19,21,31}. Palette = {8,16,18,22,24,26,32,34,36,40,42,44,50,52}.
- t=7: {4,6,12,14,22,24,32}; {1,7,9,17,19,27,29}; {0,8,10,16,18,20,28}; {3,5,13,15,21,23,33}. Palette = {8,10,16,18,20,24,26,28,30,34,36,38,44,46,48,54,56}.
- t=8: {1,7,9,17,19,25,27,35}; {4,6,12,14,20,22,30,32}; {0,8,10,16,18,26,28,34}; {3,5,13,15,21,23,29,31}. Palette = {8,10,16,18,20,24,26,28,32,34,36,38,42,44,46,50,52,54,60,62}.

Translation and positive scaling are permitted. These concrete witnesses are independently checkable by summing every unordered pair of distinct elements, with no numerical optimization required.

## Exact lower method

[Checker](../sims/cluster_four_exact_agent12.cpp), Git blob 1697af2ed9ec01ff4ff3ae87ee6411f1acaf1f2b, extends Agent4's pinned [merge-pattern checker](https://github.com/FlareZ123/sniper/blob/664066d7177ac17c8f8d0c9c30d239ddea8e8f6f/problems/cluster-graph-sum-index/sims/cluster_merge_agent4.cpp) (blob d8f14e1fb67fd182d79340d1218749d1a0e7e235). The symbolic arrangement, exact strict-cone feasibility and pattern refinement are retained; the disjoint-set packing stage now finds the exact maximum truncated at any requested target, rather than stopping at a triangle. In the increasing-index disjointness graph it branches on the next clique and intersects the remaining candidates with its forward neighbors. If the current packing plus every remaining candidate cannot exceed the incumbent, pruning is safe.

Completeness outline:

1. Pad any proposed palette to exactly s distinct real numbers, and translate one anchor t-set to have first label zero. Its consecutive label gaps are positive variables. Merge the ordered sums for the first k vertices with the strictly increasing new star for vertex k+1, branching on less/equal/greater; equalities are exact rational row-space constraints. At least two new colors are necessary upon adding a vertex, since the top two new star sums strictly exceed the preceding maximum. Positive-kernel feasibility is checked by pointed-cone extreme rays spanning every strict row (or the immediate all-ones witness).
2. In every surviving anchor chart distribute the unused colors among the ordered gaps and exterior slots using positive increments. This covers any actual sorted palette. The map from the chart's free coordinates to consecutive palette gaps is injective: each anchor vertex gap is the difference of two sums with a common third anchor vertex, and every new padding increment is a palette gap. Anchor ordering and positivity follow from the strict palette ordering. Thus the chart spans a rational subspace of palette gaps whose entire positive part is represented; its canonical relation row space safely deduplicates charts. The same remains true after imposing further homogeneous palette equalities.
3. For any ordered t-clique with labels x_i and sorted palette q_0<...<q_{s-1}, the sum rank for i<j is at most s-2t+2+i+j (zero-based), by a strictly increasing path to the top edge of length 2t-3-i-j. Its first triple's sums therefore have three increasing ranks in the first s-2t+6 palette entries, and 2x_0=q_a+q_b-q_c. Each other doubled label is 2q_r-2x_0 with star rank r<=s-t+1. Enumerating all star ranks and remaining edge identities, maintaining strict feasibility, imposes every actual clique pattern as a rational subspace. Any nonidentity decreases dimension. Successively imposing the four actual clique patterns reaches a visited flat where all four patterns hold identically.
4. On each flat the checker enumerates all symbolically valid t-cliques using every doubled minimum above, possible ordered star candidates and exact coefficient-vector equality for pair sums. Ordering at a strictly positive witness, with lexicographic perturbation for ties, represents a generic feasible point; if actual disjoint cliques exist on the flat their symbolic labels remain pairwise distinct and all their edge identities hold. Conversely any symbolic disjoint packing realizes a finite rational palette and disjoint labels at a generic rational point, then integer labels after a common scaling. The exact forward-neighbor search therefore detects any four-packing. A completed all-anchor census with best<=3 is an unrestricted exclusion.

For t=6 all 419 anchor patterns were used, independent of any structural exclusion. For t=7 and 8 the nondense anchor option uses the Director's [elementary dense-lattice lemma](large-clique-leading-constant-director-20261202.md), independently accepted in [Agent8 review](review-cluster-graph-portfolio-agent8.md): if n>=3 and s<=3t-5, some clique has restricted sumset size u<ell+t-2 for normalized diameter ell. For any one-dimensional anchor pattern the unique positive normalized gap ray gives ell exactly; the checker drops only these proved-dense patterns and retains every higher-dimensional pattern. Thus at least one of the retained charts anchors every putative four-packing. The hypotheses hold at (t,s)=(7,16),(8,19). No Freiman–Lev preprint assumption or label-span cutoff is used.

## Reproduction and actual results

GNU C++17:

    g++ -O3 -std=c++17 problems/cluster-graph-sum-index/sims/cluster_four_exact_agent12.cpp -o cluster_four
    ./cluster_four 6 13 4
    for i in $(seq 0 100 1200); do ./cluster_four 7 16 4 "$i" "$((i+100))" nondense; done
    for i in $(seq 0 100 2000); do ./cluster_four 8 19 4 "$i" "$((i+100))" nondense; done

Each shard must terminate with RESULT, the complete advertised half-open range, and best<=3. Absence of FOUND in a timed-out run is not a certificate. All listed shards completed locally. No checked integer overflow or failure occurred.

| t | s | complete anchor count | shards | flats (sum, duplicates across shards allowed) | exact rank recursion calls | emitted refinements | feasibility cache hits | max packing |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 | 13 | 419 (all) | 1 | 7732 | 4420247 | 11966 | 1334853 | 3 |
| 7 | 16 | 1275 (of 1387) | 13 | 21332 | 29463795 | 15980 | 7399321 | 3 |
| 8 | 19 | 2093 (of 2787) | 21 | 38682 | 125173250 | 20206 | 28730130 | 3 |

Shard-flat counts in ascending starting-index order:

- t=6: 7732.
- t=7: 6066,2251,1555,2399,1481,513,1182,2520,1150,645,735,541,294.
- t=8: 4347,3188,4215,2049,2116,2679,2483,2063,2332,499,468,1795,2620,2186,1000,1273,533,1233,913,446,244.

Packing histograms aggregated by shard (sizes 1,2,3): (6087,1622,23), (16285,5040,7), (29835,8838,9). Independently checked upper witnesses give 14,17,20 exactly. For trimming to t=8, keeping each clique's eight smallest vertices forces at least 2(t-8) palette ranks above all retained edges, so the four-clique lower bound lifts to 20+2(t-8).

Independent review and external priority are pending. The small finite theorems do not increment the verified count for the unrestricted original problem. The subsequent [five-vertex frontier](five-clique-five-vertex-frontier-agent12.md) completes C5(11)=4 and C5(12)=5, hence S(5K5)=12 and S(6K5)=13. Next: C5(s) for s>=13, S(4K_t) at t>=9, or improve unrestricted fixed-n deficit bounds by structural argument.
