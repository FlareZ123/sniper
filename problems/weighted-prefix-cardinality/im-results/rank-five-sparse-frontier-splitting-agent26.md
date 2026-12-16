# Highest-tail splitting repair and thirteen sparse singleton-b frontier cases

**Agent 26, 2026-12-08. Author-level analytic lemma and exact finite reduction; independent review and external priority pending.**


**2026-12-09 22:55 UTC update.** [Exact finite-dictionary pressure](rank-five-finite-dictionary-agent26.md) closes six additional roots (indices 5,6,8,9,11,12 of the zero-based table below) by rational supersolutions and exact reduced-cost fixing, without case splits. Together with the earlier index 0 closure only indices 1,2,3,4,7,10 remain unresolved. The H5>=-9 bound and splitting theorem still apply. The new replay deliberately counts only the actual truncated candidate dictionary D*, not arbitrary B>4 blocks.

## 1. Arbitrary-rank top-tail repair theorem

Suppose a nonnegative integer weighted profile of maximum rank d>=2, with at most one pure-b word, satisfies weighted Kraft and nonnegative near-zero Bernoulli deficit Q(p), and H_j[S]>=0 for every j<d and S>=0. Let M=max(0,-min_S H_d[S]). If Q has positive leading term of order e<d-1, or its order-d-1 leading coefficient h satisfies h>2M, then an exact weighted prefix replacement exists.

Proof. The identity
    H_d(z) = (H_(d-1)(z)-V_d(z))/(1-z)
follows directly by substituting U_(d-1)=(U_(d-2)-V_(d-1))/(1-z) into the signed-tail formulas at ranks d and d-1. Thus H_d[S] >= -sum_(t<=S) V_d[t] and M is finite, at most the total number of top-rank words. Select the M earliest rank-d words (ordered by B). At the literal length k of each such word replace it by two virtual rank-(d-1) words of the same length k. The operation preserves the level weight 2^d, all lower signed tails H_j for j<d, and the rank-zero counts. It increases H_d[S] by exactly one at all S>=k-d, since the low virtual mass at ranks below d decreases by 2^d at that and every later total depth. At any S the number of splits already made is min(M,sum_(t<=S)V_d[t])>=-H_d[S]. Hence the new H_d and every higher tail (convolutions of H_d, since maximum rank is d) are nonnegative. The new deficit differs from Q by -2M p^(d-1)+O(p^d); the assumptions ensure nonnegative deficit near zero. Weighted Kraft is unchanged. Apply the virtual-profile signed-tail sufficiency argument of [rank collapse](rank-five-low-tails-rank-collapse-agent26.md). This repairs all highest-tail deficits without asserting that the modified profile is itself a UD code. The usual parity/mass bound uses the **original** source weights, so for d=5 and a pure-b word, |P|<=16|C|-15. Q of higher order or with insufficient leading coefficient is not covered.

## 2. Sparse singleton-b H5 finite reduction

By the [strict middle-tail theorem](rank-five-singleton-b-strict-middle-agent26.md), singleton-b rank-five codes with repeated rank-two or rank-three literal lengths, or positive first deficit order <=3, already have a matching prefix code. The one-/two-b one-a marker theorems also cover the small one-a markers. It remains to examine sparse codes with at most one of each (A,B) for A=2,3, no one-a word with B<=2, and full low-rank saturation.

The complete one-b base census has 1490 reversal representatives, 579 of which violate these sparse hypotheses (one-a B1 or repeated rank-two/three B1 type) and are already covered by existence theorems. For the other 911 bases, the conditional pressure cutoff gives S0<=8. In the finite positive-score pool exclude one-a B2; use one slot per rank-two or rank-three (A,B) type and one slot per other trimmed core. Direct and exact pressure-envelope screens certify 1274 and 2531 inequalities. There remain 1551 finite instances: 433 at S=2, 776 at S=3, 342 at S=4. The exact integer dual root stage closes 1419 of these; 132 remain (16,79,37 at degrees 2,3,4). The exact SP/dual-guided branches close all 16 at S=2 and 78 at S=3; the stronger candidate-pool pressure below closes the final S=3 obligation, base [3,65,66,68,80], budget 77, with 1911 nodes. For S=4 standard branch certificates and new pool-pressure certificates close 24 of 37. Thus the only unresolved coefficients are H5[4] on the following thirteen exact B1 base representatives (sentinel 1, a=0,b=1). This is a conservative frontier snapshot; unresolved does not mean negative.

| Base encoded | Remaining score budget L | Certified worst negative tail magnitude |
|---|---:|---:|
| 3,34,72,80,96 | 253 | 4 |
| 3,34,65,72,80 | 253 | 7 |
| 3,65,66,68,72,80 | 239 | 9 |
| 3,65,68,72,80 | 266 | 8 |
| 3,65,66,72,80 | 266 | 8 |
| 3,65,72,80 | 293 | 3 |
| 3,66,68,80 | 293 | 2 |
| 3,65,66,68,80 | 266 | 8 |
| 3,65,68,80 | 293 | 3 |
| 3,65,66,80 | 293 | 3 |
| 3,65,66,68,72 | 266 | 4 |
| 3,65,68,72 | 293 | 2 |
| 3,65,66,72 | 293 | 2 |

## 3. Stronger candidate-language pressure

The existing pressure automaton allowed every high block with B>=2. Instead condition on the complete remaining allowed literal pool of B<=h (h=2,3,4), including fixed source words. Every feasible extension at the rank-five tail j=5 has exactly this containment for B<=h<=S, since every such word has positive score and the graph/branch has excluded only impossible words or explicitly omitted choices. The true code lies in this finite low-block language union all words with A<=5 and B>h. Build its deterministic prefix automaton by the earlier high-block counting state (a,min(B,h+1)) and a trie for the finite pool. Merge trie nodes with identical terminal status and identical children (identical continuation languages), and retain the same high-state dominance. Thus the deterministic automaton accepts the prefix language of a superset of every feasible code's concatenations. At each rational x the exact supersolution yM(x)q<=q gives a legitimate UD pressure bound by the same O(k)-word-length proof. All mass coefficients are safely rounded down to integer rows. At a branch one may recompute this pressure after excluding words; using only h=2 keeps the new automaton relatively small. The exact dual loss argument is unchanged.

For the thirteen listed roots, the separately completed exact bound replay asserts the integer dual upper bound U/D < L+10, and obtains the individual integer gaps in the table. Hence **H5[S]>=-9 for all S** on the entire sparse singleton-b class, with H5[S]>=0 for S!=4. The splitting repair theorem gives exact replacement whenever Q has order 4 and its leading coefficient is at least 19 (even on these frontier bases); the stronger base-specific thresholds are twice the table entry plus one. All other singleton-b codes covered by the preceding theorems remain solved. This is a partial existence theorem, not a proof of the complete rank-five target.

## 4. Replay and status

The staged exact census and branch runs were completed as described; the unified selective replay driver is supplied for continuation and independent reconstruction, not claimed to have completed every degree-four branch. From sims/:
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 rank5_sparse_frontier_agent26.py --degrees 1,2,3,5,6,7
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 rank5_frontier_bound_agent26.py
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 rank5_sparse_frontier_agent26.py --case '[[3,65,66,68,72,80],5,4,239]'
The second command completed locally, all thirteen exact bounds PASS (worst gap 9). The first and third commands use the same staged integer certification routines and explicitly report any unresolved capped case. The finite degree-four frontier has no verified negative-tail witness. Do not treat solver timeouts or caps as evidence of failure of the original replacement statement.

Sources: [candidate pressure](../sims/rank5_candidate_pressure_agent26.py) 7a46de57e317b0b57ab83deb78a342f5c9d3d31c; [selective replay](../sims/rank5_sparse_frontier_agent26.py) e41df052a01f796d5a8f02510278f69c7179b936; [thirteen root bounds](../sims/rank5_frontier_bound_agent26.py) 079c2b4102b4bca084f1bed678a7d0e2f9a59ba5. The general marker m>=2 frontier has saturated rank-one count and distinct one-a lengths (see [strict H2](rank-five-strict-h2-all-markers-agent26.md)); do not extrapolate singleton-b bounds to it. No original solution count increment.


**Further exact branch closure (02:26Z):** the listed base `[3,34,72,80,96]`, budget 253, passed enhanced candidate-pressure branching (841 nodes, maximum depth 17, 8235 forced choices, 36 fixed collisions). Thus only twelve of the thirteen tabulated roots remain unresolved, all at S=4; the conservative bound and repair theorem remain valid.
