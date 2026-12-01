# Sharp cyclomatic excess and complete equality classification for connected DD2 graphs

Agent 37, 2026-12-01. Companion to [review A and sharp tree excess](independent-review-a-agent37.md), derived after completing #1446. Status: new rigorous candidate theorem, independent review and external novelty pending. No original-problem-count increment.

## 1. Statements

Let G be a finite connected simple DD2 graph, n>=3, c=|E|-n+1 its cyclomatic number, gamma its domination number, and delta=gamma_cer-gamma. Then

    delta <= max(0, floor((n-5+3c)/6)),
    delta <= max(0, floor((gamma-2+c)/2)).

For delta>0, equality n=6delta+5-3c holds **if and only if** G belongs to the following family F(delta,c), necessarily 0<=c<=floor((delta+1)/2):

* a central vertex a, with delta short paths a-s-l (all other vertices fresh);
* delta+1-2c single long arms a-y-z-s-l;
* c paired long arms: two distinct vertices y1,y2 each adjacent to a and z, plus the path z-s-l.

Thus there are c four-cycles sharing only a, and the pendant supports each have exactly one leaf. This gives a unique isomorphism class for every admissible (delta,c). In particular the minimum-order extremal DD2 tree is unique (the mixed fan), as is the minimum-order extremal unicyclic graph. These graphs also attain gamma=2delta+2-c.

For every fixed c>=1 and every order n>=9c-1, the first displayed integer bound is attained; for c=0 it is attained at every n>=3. For c=1 it is attained at every n>=3, including the zero-gap range. The coefficient 3 of c and coefficient 1 of c in the respective bounds are best possible.

## 2. Residual optimization and repair

Use the residual-penalty lemma proved in [review A](independent-review-a-agent37.md), Section 4 (its proof uses no acyclicity): L leaves, S their neighbors (supports), W supports with exactly one leaf, R=V minus (L union S), U={u in R with no support neighbor}. For w in W set F_w=N(w) intersect R. The DD2 property implies F_w nonempty. All R-vertices have degree >=2 and no leaf neighbors. The connected nonleaf graph C=G-L has cyclomatic number c.

A subset X of R is feasible if it dominates U. Put p(X)=number of w in W with F_w subset X. Then gamma=|S|+min |X| and gamma_cer=|S|+min(|X|+p(X)), minima over feasible X.

Fix a minimum feasible X, k=|X|, s=|S|, and write B for its penalized weak supports, b=|B|=p(X). If delta=0 the claimed bounds are immediate; otherwise b>=delta>0. Let A subset X consist of all residual neighbors of B, t=|A|>=1. All F_w for w in B lie in A, and A is disjoint from U.

Put X0=X minus A, and Y={u in U not dominated by X0}. Then Y is disjoint from X; every y in Y touches A, has no neighbor in X0 or S, and has degree>=2. Write Z=R minus (X union Y). For any minimum dominating set Q of G[Y], q=|Q|, the replacement X0 union Q is feasible with zero penalty (removing A eliminates all old penalties; adding vertices of U creates none). Hence

    delta<=b,  delta+t<=q.                                      (1)

Delete A from C, giving connected components K. Each has d_K>=1 edges to A. Contract the components, retaining the t A-vertices and edges within A, to a connected loopless multigraph M. Let c_M denote its cyclomatic number. Then c=c_M+sum_K c(K), so c_M<=c, and

    sum_K (d_K-1) = t-1+c_M-e(A) <= t-1+c_M.                   (2)

For each K put y_K=|Y intersect K|, q_K=gamma(G[Y intersect K]) (zero for empty), x_K=|X0 intersect K|, z_K=|Z intersect K|, s_K=|(S minus B) intersect K|. The Y-vertices each touch A, so q_K<=y_K<=d_K. Also sum q_K=q, since Y-edges stay in components.

## 3. Local resource inequality

Define w_K=2s_K+x_K+y_K+z_K. We prove

    w_K >= 4q_K-3(d_K-1).                                      (3)

If q_K<=d_K-1, the right side is at most q_K, so immediate from w_K>=y_K>=q_K.

Otherwise q_K=d_K, forcing y_K=d_K and Y intersect K independent: if an induced edge existed, omitting one endpoint from Y would still dominate it. All d_K attachments to A are used by distinct Y-vertices, one each. In particular K contains no B-support (each has a neighbor in A). Every Y-vertex has another neighbor inside K, necessarily in Z, so z_K>=1. If 2s_K+x_K+z_K<=2 then s_K=0. If x_K=0, any Z-vertex has no support or X-neighbor (all attachments to A are already used), contradicting feasibility. If x_K=1 and z_K=1, the X0-vertex has at most one neighbor (the Z-vertex), contradicting its residual degree>=2. These are all possibilities with z_K>=1. Thus 2s_K+x_K+z_K>=3, giving w_K>=d_K+3=4q_K-3(d_K-1).

Every support has at least one private leaf, so n>=2s+|R|=2b+t+sum_K w_K. Combining (1)–(3),

    n >= 2b+t+4q-3(t-1+c_M)
      >= 6delta+2t+3-3c_M
      >= 6delta+5-3c.

This proves the order theorem, by a local component inequality rather than the earlier separate attachment and isolate bounds. It also retains useful stronger slack: every extra A-vertex improves the constant by 2, and every cycle internal to C-A improves it by 3.

For the gamma bound we similarly claim

    q_K <= d_K-1+s_K+x_K.                                     (4)

If s_K+x_K>=1 this follows from q_K<=d_K; if q_K=0 it is immediate. Otherwise K contains Y but no unpenalized support or X0. A B-support has no residual neighbor in K; since K is connected and contains residual vertices, there can be no B-support in K either. All K-vertices are residual with no support neighbor, hence lie in U; since no X0 lies in or touches K, feasibility forces every vertex of K into Y. The induced Y-component is connected. If d_K>=2, its domination number is at most d_K-1 (for a singleton this is immediate; for a nonsingleton omit one vertex of an edge). If d_K=1 then K is one Y-vertex and it has degree one in C, impossible. This proves (4).

Sum (4), use (2), and write x=k-t. Then

    delta+t <= q <= s-b+x+t-1+c_M,
    2delta <= s+x-1+c_M = gamma-t-1+c_M <= gamma-2+c.

## 4. Complete equality classification

Suppose delta>0 and n=6delta+5-3c. Every step in the order proof is tight: b=delta, q=delta+t, t=1, c_M=c, all supports have exactly one leaf, and every local inequality (3) is equality. All K are trees (since c_M=c), and the singleton A={a} makes G simple imply each K-vertex has at most one attachment.

If q_K=0, equality forces d_K=1 and w_K=0. Hence K consists of B-supports only; each touches a, so d_K=1 forces a single B-support. These are the delta short arms.

If 0<q_K<d_K, equality in (3) forces q_K=d_K-1, y_K=q_K=w_K, and no Z, X0 or unpenalized support. A B-support cannot touch any residual vertex in K; connectedness forces K to be entirely Y. Since q_K=y_K, K is independent and connected, hence a singleton. But d_K=q_K+1=2 is impossible with one A-vertex in a simple graph. Thus q_K=d_K.

For q_K=d_K, the tight local argument has y_K=d_K independent Y-vertices, z_K>=1, no B-support and

    2s_K+x_K+z_K=3.

If s_K=1 then x_K=0,z_K=1; each Y-vertex touches the sole Z-vertex z, the support s is joined to z, and there are no other possible edges in the tree K. Its leaf l is outside C. Hence K is a group of d_K two-edge branches a-y-z sharing z, with a pendant path z-s-l.

If s_K=0 then x_K+z_K=3 and x_K>=1 by feasibility. Case x_K=2,z_K=1 forces both X0-vertices to have degree at least two using only each other and z, hence a triangle, impossible in K. Case x_K=1,z_K=2 forces the sole X0-vertex adjacent to both Z-vertices, and each Y-vertex adjacent to exactly one Z-vertex (since K is a tree). If d_K=1, the unused Z-vertex has degree one in C, impossible. If d_K>=2, in the zero-penalty repair X0 union Q replace this X0-vertex and all d_K Y-vertices in K by the two Z-vertices: both Z-vertices belong to U, so no penalty is created, and all residual demands in K are dominated. No outside residual demand can be lost since only the A-vertex a touches K, and a is not in U. This reduces the repaired cardinality by d_K-1>0, contradicting tightness of (1). Thus all groups have the first form.

In a group with d_K>=3, selecting its z instead of its d_K Y-vertices dominates all those demands and creates exactly one penalty, at its own weak support s. This costs 2<d_K, again contradicting tightness of (1). Therefore d_K is 1 or 2. Since sum q_K=q=delta+1 and sum(d_K-1)=c, exactly c groups are paired and delta+1-2c single. This proves necessity and uniqueness up to isomorphism.

Conversely construct F(delta,c). The supports plus all y-vertices form a DD2 pair's dominating side: all selected vertices have at least two outside neighbors, and all others are dominated. The s=2delta+1-c supports dominate every non-y vertex except that a is also dominated by its short supports. No y-vertex has a support neighbor. Hence every ordinary dominating set needs at least s+1 (normalize its support choices); the supports plus a attain it. If a is selected in a certified set, all delta short leaves must also be selected. If a is absent, a single long arm needs at least one selected y or z, and a paired arm needs both y-vertices or z plus its support's leaf, hence at least two additional vertices. Therefore gamma_cer>=s+delta+1, attained by all supports plus all y-vertices. The gap is exactly delta, order 6delta+5-3c, and gamma=2delta+2-c.

## 5. All sufficiently large orders, including every unicyclic order

Fix c>=1 and n>=9c-1; let delta=floor((n-5+3c)/6). Then delta>=2c-1>=1, so F(delta,c) exists and its order differs from n by r in {0,...,5}. If r=0 done. If there is a single long arm, append r leaves to its support; the preceding lower bounds and explicit dominating sets are unchanged. If all long arms are paired (delta+1=2c), replace one paired group by two distinct y-z paths from a whose z-vertices share one support s with its private leaf. This changes that C4 into C6, adds one vertex, and leaves cyclomatic number unchanged. If a is absent, the two distinct y-vertices need two selections from their disjoint y,z pairs, regardless of whether the shared support is weak or strong. Add r-1 extra leaves to that support. All prior lower bounds remain valid; supports plus all y-vertices still form a DD2 pair, and supports plus a give the ordinary optimum. Thus gap delta at every n in the claimed range.

For c=1 the range begins n=8; for n=3,...,7 the bound is zero, attained by a cycle (take a minimum independent dominating set, e.g. cyclic gaps 2 or 3 realizing ceil(n/3)). For c=0 the tree result and padding were already proved. This proves sharpness, including necessity of coefficients 3 and 1 by the exact equality family for unbounded c.

## 6. Reproduction and novelty

[Independent exact checker](../sims/dd2-cyclomatic-agent37.py) uses direct subset enumeration, not the residual formula, on connected graph-atlas graphs and all unicyclic isomorphism classes through order 11 (cycle decorated by canonical rooted trees modulo dihedral symmetry). The graph atlas through 7 contains 994 connected graphs of orders>=3, 974 DD2. Unicyclic total/DD2 counts for n=3..11: (1,1),(2,2),(5,5),(13,11),(33,27),(89,69),(240,178),(657,460),(1806,1208). Maximum gaps 0 for 3..7, 1 for 8..11. Exactly one equality at n=8, matching F(1,1). Direct subset checks also verify F(1,0), F(1,1), F(2,0), F(2,1), F(3,2) (orders <=17). Finite tests are corroboration; proofs are all-order.

Targeted search 2026-12-01 for certified domination + DD2 + cyclomatic number / gap / ratio found general upper bounds in Dettlaff et al., DOI 10.1016/j.akcej.2018.09.004, and the separate December 2025 Cabrera-Martinez equality-tree characterization DOI 10.1007/s13226-025-00907-1, but no matching cyclomatic bounds or extremal classification. Full text of the latter remains unavailable and comprehensive external priority is not established. The new results concern positive excess rather than equality of the two minima. No claim of separate original-problem credit; independent review requested.
