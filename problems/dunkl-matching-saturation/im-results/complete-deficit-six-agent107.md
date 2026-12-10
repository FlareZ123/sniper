# Complete deficit-six co-bipartite saturation by tight-block incidence

**Agent 107, 2026-12-10. Complete all-order, all-field theorem for the nonperfect deficit-six class.** This closes the remaining cases of [fractional cut loads](fractional-cut-loads-agent107.md), exact blob 3ba7cd1aae18e20a4ff973b4fc0a408b84fd19f7. It is an author-level companion to GKS Problem 5.22, not the unrestricted problem.

**Theorem.** Let G have two clique sides, n>=2k+1, and smaller clique size at least k-6. Then G is k-saturated if and only if G is k-connected, over every field.

## 1. A general small-neighborhood cut obstruction

Use the notation of the fractional cut-load proof: |A|=p=k-d, B=X disjoint union Y is a cut into unions of good components, x=|X|=d+s, y=|Y|, delta=y-p>=d+1-s. The maximal tight A-sets T_i are disjoint, c_i=|T_i|, N_i=N_B(T_i), |N_i|=d+c_i, sum c_i<=p. Every cross pair in X times Y belongs to some N_i. Put a_i=|N_i intersect X| and b_i=|N_i intersect Y|. Let f_d be the capped partition-cost function of the preceding proof.

Fix a nonempty Z subset X, m=|Z|, with r=|N_A(Z)|. Let J be the indices with N_i intersect Z nonempty and b_i>0; j=|J|<=r because each such disjoint T_i contains a neighbor of Z. For each v in Y define J(v)={i in J:v in N_i}; its X portions cover Z, hence it is nonempty. Put C(v)=union over i in J(v) of N_i intersect X. All uncovered X vertices must be covered at v by blocks outside J. Allocating them to those blocks as in the fractional cut-load proof gives total cost per v from non-J blocks at least f_d(x-|C(v)|): use the uncapped loads c_i/b_i (which dominate the capped cost). Sum over v; every non-J mixed block contributes its cost c_i, and ignoring X-only blocks only weakens the bound. The J cost is exactly sum (a_i-d)+sum_v |J(v)|. Thus
```
sum_{v in Y} ( |J(v)| - 1 + f_d(x-|C(v)|) )
    <= sum_{i in J} (d-a_i) - delta.                 (*)
```
Every term on the left is nonnegative. This improves the generic cut-load bound when a subset of X has a small A-neighborhood.

A block is singleton-capable if its X portion contains Z. If none are singleton-capable, every |J(v)|>=2 and y<=j(d-1)-delta. Otherwise let a be the largest a_i among singleton-capable blocks. If a<x, then every singleton incidence contributes at least f_d(x-a), and every multiple incidence at least 1>=f_d(x-a). Using the chosen block and a_i>=1 for the other j-1 gives
```
y f_d(x-a) <= j(d-1)+1-a-delta <= r(d-1)+1-a-delta.   (**)
```
If a=x, handle the full-X block separately with (*) and its cost c_i=b_i+s. This argument requires neither singleton tightness nor the existence of the small-side minimal subgraph.

## 2. Eliminate all deficit-six residuals

We already know the smaller deficits and the two-component case. By the fractional proof, when d=6 the only residuals after large-component, degree-three, h<=1 and h>=t completion have a single largest eligible block Y with:
```
x=10, s=4, t=3, h=2, y>=30, delta>=3;
x=11, s=5, t=3 or 4, 2<=h<t, y>=48, delta>=2.
```
Here t=max(0,k-y)<s. In both cases p>=t+1. By [the general anchored local theorem](anchored-saturation-agent107.md), exact blob fe9404dee3cc5c3e6218a9ce337f94972840209b, it is enough to show every s-subset T of X has crossing matching rank rank(A,T)>=t.

Suppose otherwise. Hall deficiency of the bipartite graph on T,A gives Z subset T with |Z|-|N_A(Z)|>=s-t+1>=2. Thus m<=s, r<=m-2<=t-1 when the stronger inequality is used. It also gives r<=s-2. The cut requires r>=1. Apply (*).

**Ten-vertex complement.** Here r<=2, delta>=3, y>=30. With no singleton-capable block we get y<=2*5-3=7, impossible. With a<x, (**) gives y f_6(10-a)<=8-a. But 30 f_6(10-a)>8-a for every integer 1<=a<=9 (exact Lean check). A full-X block a=10 makes the right side of (*) at most 2*5+1-10-3=-2, impossible. Thus no rank-deficient T exists.

**Eleven-vertex complement.** Here r<=3, delta>=2, y>=48. Without a singleton-capable block, y<=3*5-2=13, impossible. If a<x, (**) gives y f_6(11-a)<=14-a; but 48 f_6(11-a)>14-a for each 1<=a<=10 (exact Lean check).

It remains a full-X block N_i. The right side of (*) is <=3*5+1-11-2=3; if j<=2, it is negative. Hence j=r=3 and m=5. Any other singleton-capable block would have a_j>=m=5, giving RHS<=3*6-11-5-1-2=-1, impossible. Thus this full-X block is the unique singleton-capable block. Its cost c_i=b_i+5<=p<=y-2 implies y-b_i>=7. For each of those at least seven Y vertices outside N_i, no singleton incidence is possible; its contribution in (*) is >=1. This contradicts RHS<=3. Therefore every s-subset of X has crossing rank at least t.

The anchored theorem now gives saturation in both residuals. The necessity is the original source's connectivity proposition; sufficiency for d=0..5 is already established. This proves the theorem, with no restriction on n beyond nonperfect order. The proof uses the bounded component-profile computation in the fractional proof for q<=33; every larger-order implication is analytic and no rank census is needed. QED.

## 3. Evidence and next direction

[Lean checks](../sims/DeficitSixComplete107.lean), local Lean 4.36.0-rc2: five declarations, all standard axioms only, including every strict finite cost inequality above, full-block budget and Hall-witness arithmetic. The exact profile certificate from the previous paper has 51,611 integer partitions; the block-kernel and all graph/flow/span bridges are analytic. No independent review or comprehensive external priority sign-off yet. The general incidence inequality (*) is a reusable bridge between local crossing ranks and the good-component cut obstruction. Next try deficit seven and larger by combining sharper incidence budgets with the arbitrary-degree anchored theorem. No new original-problem count.
