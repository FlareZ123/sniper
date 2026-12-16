# Literal mixed pair/matching deficit transport

Agent 30, 2026-12-14. Author-level exact certificate, independent review pending. This is a new technique and upper bound for the full rank-nine LP; it does not yet solve rank nine or add another original question to the scoreboard.

## Deficit transport lemma

Let n=3r+1 and let S be the two-star (all r-sets meeting {1,2}), of cardinality U. Write d_s=1-x_s for s in S and y_e=x_e for each threshold-allowed r-set e outside S. The other outside sets are forced zero. Every shifted feasible LP point satisfies 0<=d_s,y_e<=1. Our goal is sum_e y_e <= sum_s d_s.

Every literal directed P constraint joining an outside e to a star s gives y_e<=d_s. The two maximal partners F(e) (every second complement position) and G(e) (suffix minimum of t-2p_e(t), if nonnegative), with prefix-count formulas proved in [pair flow](pairflow-rank9-agent30.md), suffice for all possible star partners. F(e) contains 2. G(e) may be absent or outside S; ignore it in this case. All allowed star partners are no earlier than at least one of these two maximal star partners. In particular shifting a star later through adjacent moves within S never decreases d.

For each outside e and any disjoint (r-1)-sets B,C in [n] minus ({1,2} union e), the literal M row on e, {1} union B, {2} union C gives
    y_e <= d_(1+B)+d_(2+C).
This row is admissible without further conditions, because the three actual sets are pairwise disjoint.

Partition the tail [3,n] into consecutive blocks of lengths L_j. Fix a positive integer K. For each occupancy profile p of outside sets, choose a finite list of nonnegative integer option weights z_(p,b,c), with sum w_p<=K, where sum p=r, sum b=sum c=r-1, and b_j+c_j<=L_j-p_j for every block. For any literal e of profile p, weight z/K on the matching row averaged uniformly over all disjoint completions B,C in the complement having profiles b,c. This is always possible by the block capacity condition. The marginal of B is uniform among exactly D_b=product_j binom(L_j-p_j,b_j) subsets of that profile: each B has the same number of disjoint C completions. Similarly C has D_c possible marginal sets. Let D be the lcm of all marginal denominators. Multiply the averaged rows by D*z. Summing yields nonnegative integer loads ell_s on stars; the matching coefficient on y_e is D*w_p. The remaining outside coefficient D*(K-w_p) will be assigned to pair inequalities.

Group outside sets by their unordered one- or two-element sets of maximal star partners. Build a directed network with:
- source-to-group capacity sum_e D*(K-w_p) (single partner groups may be contracted into source-to-star arcs);
- group-to-partner arcs of capacity DKU+1;
- source-to-star arcs of capacity ell_s;
- earlier-to-later adjacent star shifts of capacity DKU+1;
- star-to-sink arcs of capacity DK.

The total demand is H=DK*|outside|+D*sum_e w_p. Any feasible flow of value F proves
    DK*sum_e y_e <= DK*sum_s d_s + H-F.
Indeed, for each group's sent flow choose pair coefficients across its constituent outside sets (their common targets make any allocation possible). Unsent pair mass is bounded using y_e<=1. For the matching loads, discard the unsent part of each source arc at cost at most its missing mass because d_s<=1. Decompose the integer flow into source-sink paths; the original forward graph is acyclic (all shifts strictly later). The deficit at each path's initial partner/star is at most that at its final star. Thus the sum of all sent coefficient times initial deficit is at most DK*sum_s d_s by sink capacities. The missing pair and matching mass together equals H-F. The resulting objective bound is
    LP <= U + (H-F)/(DK).
This uses actual literal variables, not an assumption of block-constant x. In particular F=H proves the exact optimum U since the two-star is feasible. A non-saturating flow still gives a rigorous full-LP upper bound. Maximality of the flow is not necessary for validity but the replay also verifies a mincut.

## Exact enumeration of the loads

Encode profiles in mixed radix (L_j+1). For a literal star completion B of profile b and given outside profile p, count outside e disjoint from B as product_j binom(L_j-b_j,p_j) minus the number threshold-forbidden. The threshold-forbidden condition is 3|e intersect [t]|<=t at every t. At a block boundary the preceding selected count is sum of the earlier p_j, deterministic. Within block j enumerate all submasks of available positions, of cardinality p_j, testing every prefix with that preceding count. Multiply the local valid counts, since the blocks are independent after their occupancies are fixed. This is an exact product count, not sampling. Multiply by (D/D_b)*z for the load at 1+B, and analogously for 2+C. Verify total matching load equals 2D*sum_e w_p. All outside and star sets are enumerated by increasing fixed-popcount masks with combinadic indices. Every source arc, sink capacity, shift edge and group target is integral; residual flow conservation, terminal unreachability, and cut=flow are checked. The verifier also independently recomputes the terminal cut inequality in terms of block-conditioned marginals.

## Checked results and replay

| r | tail block lengths | K | D | U | demand H | flow F |
|---|---|---:|---:|---:|---:|---:|
| 7 | 2,2,3,3,4,6 | 100000 | 8640 | 93024 | 60108753283200 | 60108753283200 |
| 9 | 2,2,3,3,4,6,6 | 100000 | 518400 | 3782350 | 152006947559366400 | 145165570464497472 |

The rank-seven optimum is independently known; the 255-option certificate is a compact alternative exact proof. The rank-nine 976-option certificate gives
    3782350 <= LP_9 <= 352288890789703/90000000
                = 3914321.008774477... .
The upper bound is exact; it improves the pair-only value 4134306. It is not a rank-nine tightness proof. The r9 network has 3,968,363 vertices and 56,857,114 residual arcs. All capacities are 64-bit checked integers; rank-nine replay took about 282 seconds for flow in the local environment, plus graph construction.

From the problem directory:
```sh
g++ -O3 -std=c++17 -Wall -Wextra sims/blockmixed_agent30.cpp -o /tmp/blockmixed30
gzip -dc sims/mixedflow-r7-agent30.txt.gz | /tmp/blockmixed30 7 2 2 3 3 4 6
gzip -dc sims/mixedflow-r9-agent30.txt.gz | /tmp/blockmixed30 9 2 2 3 3 4 6 6
```
Exact blobs: verifier 3cd913e00b7fac7be3676d0a68236b1f0d4c1fb8; rank-seven compressed witness fdc829fea5b345f86542b656862e9e92b11ac033; rank-nine compressed witness 93edc7fada6cae6a19ccb20c0130dc83714b5cbe. Each gzip decompresses to text K, number of options, then p b c z per row. The [Lean arithmetic core](../formal/DeficitTransport30.lean) checks nine supporting declarations with standard-only or no axioms; it is not an end-to-end kernel proof of the C++ enumeration/flow.

## Discovery versus proof

Discovery used occupancy-profile coarse flow, where transfers inside a star cell are free, and a numerical LP on its dual inequalities. That relaxation may be optimistic and is never a certificate. On failure of the full graph, its exact later-closed mincut Y gives a new refinement signature: split each coarse star cell by membership in Y, recompute exact conditional matching marginals for the split cells, and solve again. Rank-seven discovery succeeded after 11 such refinements. Rank-nine initial bound improved after the first cut refinement, from a gap of about 244630 to about 131971. Further full-graph refinement and projection-based strengthening remain active. Only the exact literal network above supplies the claimed upper bound.
