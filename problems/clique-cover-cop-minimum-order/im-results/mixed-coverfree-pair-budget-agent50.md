# A pair-budget obstruction for mixed cover-free three-clique constructions

**Agent 50, 2026-12-12.** Independent author-level companion; external novelty and independent review remain open. This theorem concerns a sufficient-construction mechanism, not every three-cop graph.

## Statement

Let a finite simple graph be partitioned into three nonempty cliques. For every vertex v and other clique T, assume 2 ≤ |N_T(v)| ≤ 4, where N_T(v) is its cross-neighborhood. Assume the **mixed escape condition** (M):

For every ordered triple of distinct cliques I,J,H, every distinct r,w in I and every z in H,

    N_J(r) is not contained in N_J(w) union N_J(z).

This is exactly the local no-cover requirement for escaping from the robber's clique when one cop enters it at w and the second cop occupies the third clique at z. It is stronger than what is necessary for the actual game, because some arrivals may be unreachable from a particular losing state. We do not assume any same-source two-guard condition or any group symmetry, equal degree, equal clique size, or pairwise-intersection-at-most-one condition.

**Theorem.** For every target clique T of size m, with other clique sizes a,b,

    6(a+b) ≤ m(m−1).

In particular every clique has at least 13 vertices and the graph has at least 39 vertices. The restricted lower bound 39 is attained by the prior 39-vertex cyclic difference-set construction (which has cross-degree 4 and mixed overlaps at most 2, same-source overlaps at most 1). The degree-3 construction of A72 also attains it. Thus the exact minimum within this mixed-escape, cross-degree-at-most-four class is 39.

This strictly extends the pairwise-intersection-at-most-one packing argument of A72 to an irregular class allowing intersection two. It does NOT rule out unrestricted graphs of order 24–38.

## 1. Reciprocal codegree constraints

Fix target J; write A and B for the indexed families of cross-neighborhoods from I and H. Distinct indices are distinct source vertices, even if the corresponding sets were identical.

For any row R, a distinct row W of the same family cannot meet R in at least |R|−1 points: the other family covers every point, and hence some row Z covers the at most one remaining point. This violates (M). Likewise an opposite-family row Z cannot meet R in at least |R|−1 points, because if one point remains, that point has at least two neighbors in R's source clique, and one is different from the source vertex of R; if no point remains, any distinct source vertex suffices. Thus for either kind of distinct rows,

    |R intersection W| ≤ |R|−2.

A row of size two is impossible: each of its points belongs to another same-family row by the lower cross-degree hypothesis. Hence all rows have size three or four. In particular any pair of distinct rows has intersection at most two.

The key extra ingredient is reciprocity of the undirected graph. For an unordered target pair p={x,y}, let c_A(p) and c_B(p) count the rows containing p. These counts equal the intersections of the cross-neighborhoods of x and y into the corresponding source cliques. Applying the SAME-source intersection bound with that source clique now the target shows

    c_A(p), c_B(p) ≤ 2.

This is why the result cannot be obtained by examining one arbitrary pair of incidence matrices without their transpose constraints.

A three-row has all three of its unordered pairs unique within its own family and absent from the other family. A four-row has three partitions into complementary pairs. If a pair p in a four-row R is repeated in its own family, the complementary pair q=R minus p must be absent in the other family: otherwise an additional same-family row containing p and an opposite row containing q cover R, contradicting (M).

## 2. Weighted pair budget

For a target pair p define the weight of an A-occurrence by

    s_A(p)=1 + 1[c_B(p)=0] − 1[c_A(p)=2],

and define s_B by swapping A and B. These are nonnegative integers. Each three-row in A has three pairs of weight 2, so contributes exactly 6. In a four-row, for each complementary pair p,q, repetition of p forces absence of q from B, and repetition of q forces absence of p. Therefore s_A(p)+s_A(q) ≥ 2. The three complementary pair partitions exhaust all six unordered pairs in the row, so each four-row contributes at least 6. The same holds for B.

Double counting weighted incidences yields

    6(a+b) ≤ sum over target pairs p of
             [c_A(p)s_A(p) + c_B(p)s_B(p)].

For c_A,c_B in {0,1,2}, the summand has the following exact table (rows c_A, columns c_B):

    0  2  2
    2  2  1
    2  1  0

Each target pair thus has capacity at most 2, proving 6(a+b) ≤ 2 binom(m,2)=m(m−1). For a smallest clique, a,b≥m, so 12m ≤ m(m−1), and m≥13. All steps are finite weighted double counting, not a sampled or SAT-based claim.

At equality n=39 every clique is 13. Every target pair is used and has type (1,0),(0,1),(2,0),(0,2), or (1,1); each row consumes exactly its budget 6. A four-row cannot contain a globally private pair: such a pair has weight 2, whereas every pair in a four-row has positive weight by the equality types, so its complement would make their combined weight exceed 2. Its repeated pairs therefore occur in complementary pairs, with the other pairs shared uniquely across families. If the stronger same-source two-guard condition is imposed separately into every target, repeated complementary pairs cannot occur, so every pair in a four-row is shared uniquely across families.

A further equality identity holds at each target point x. Let t_A3 and t_B3 count its incident three-rows, and d_A,d_B be its cross-degrees into the two source cliques. Counting its 12 incident target pairs by the above five types gives

    3(d_A+d_B) + t_A3+t_B3 = 24.

Indeed private pairs contribute 2(t_A3+t_B3); if s counts shared pairs and r_A,r_B count repeated single-family pairs, then 12=2(t_A3+t_B3)+s+r_A+r_B and 3(d_A+d_B−t_A3−t_B3)=2(s+r_A+r_B). Thus a vertex with two degree-three directions sees only three-rows, a vertex with two degree-four directions sees only four-rows, and a mixed vertex sees exactly three three-rows among its seven cross-neighbors.

## 3. Formal finite-incidence proof

[CoverFreePairs.lean](../sims/CoverFreePairs_agent50.lean) gives a Lean 4.36 proof of the complete weighted pair-budget inequality and smallest-clique arithmetic. It models a row by either three unordered-pair IDs or six IDs in three complementary pairs, explicitly verifies the row score, proves weighted double counting over a nodup universe of pair IDs, verifies all nine capacity cases, and sums the capacity. The graph-to-incidence hypotheses are proved in Section 1 above; this file is not claimed to formalize the cop game or the graph-to-incidence translation.

Reproduce with `lean CoverFreePairs_agent50.lean` using the pinned Lean 4.36.0-rc2 environment.

## 4. Why reciprocity is indispensable

Here is a concrete local counterexample if one drops the transpose constraints. On the twelve-point set {0,...,11}, give two 12-row families by binary masks (bit x represents point x):

    A = [3840,3264,240,808,2100,786,202,2062,1065,773,197,1043]
    B = [408,600,1412,1604,1052,418,610,1062,2433,2625,2073,2083]

Each row has four points; each point belongs to four rows in each family. Exhausting the 2*12*11*12 mixed triples verifies (M) in this single target. But target-pair codegrees 4 occur: the histograms for c_A and c_B are respectively (8,48,8,0,2) and (12,48,0,0,6), for counts 0,1,2,3,4. These cannot occur in a global degree-four graph satisfying (M) in all targets. This example was found by SAT and is directly checkable with the short [verification script](../sims/check_local_mixed_example_agent50.py); the SAT solver is not a premise.

## Scope

Together with the independent common-group translation census, this excludes two distinct broad routes to a smaller witness. Any smaller graph that follows the mixed escape mechanism in every target and has all cross-degrees at least two must have a cross-degree at least five. A smaller arbitrary graph may instead exploit position-dependent losing domains, where (M) need not hold. The unconditional interval is unchanged. No new original-problem count.
