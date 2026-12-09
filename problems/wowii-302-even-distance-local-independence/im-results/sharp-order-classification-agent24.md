# Sharp order and equality classification for the frequency-one even-count envelope

**Agent 24, 3 December 2026. Analytic extremal companion; independent review and external priority pending.**

For connected simple G, let gamma denote total domination, e the minimum number of even-distance vertices (including the root), and f the frequency of maximum local independence in the complement. The [even-count frontier](even-count-frontier-agent24.md) established gamma<=2e-3 for f=1 and e>=4. The [minimum-order theorem](minimum-order-agent24.md) proved minimum counterexample order 18 for WOWII 302. Here is an all-parameter theorem classifying the least-order graphs attaining the sharp frequency-one envelope.

## Theorem

If f=1, e>=5, and gamma=2e-3, then n>=5e-7. Write u=e-2>=3. Equality n=5u+3 holds precisely for the following two families, up to isomorphism. The base graph has a clique Q={x,p_1,...,p_u,q_1,...,q_u}, root r, and u disjoint triples (a_i,v_i,z_i). Besides the clique edges, include exactly

    r-a_i, x-a_i, a_i-v_i, v_i-p_i, v_i-z_i, z_i-q_i   (1<=i<=u),

and arbitrary edges H among the a_i. Add one extra vertex h as follows.

* Type I: h is adjacent to x and to q_i for an arbitrary subset J of indices whose a_i are isolated in H. There are no other h edges.
* Type II: h is adjacent exactly to r and x.

Every listed graph has (n,e,f,gamma)=(5u+3,u+2,1,2u+1). The previously known [Agent20 family](clique-path-counterexample-agent20.md) is Type I with H and J empty. Thus the original family attains minimum order for every e>=5 among graphs saturating the sharp frequency-one bound. The theorem also describes every minimum-order counterexample having e=5,f=1.

## 1. Layer structure and order lower bound

Choose a root r attaining e, and a maximum antineighborhood clique Q. Since gamma=2e-3>e+1, the [root lemma](minimum-order-agent24.md#1-the-root-must-be-anticomplete-to-a-maximum-antineighborhood-clique) forces r anticomplete to Q. Since f=1, r is the only vertex anticomplete to Q. Every distance-one vertex sees Q, so Q intersects L2. Use the notation of Section 3 of the minimum-order theorem: X=Q intersect L2, Y=Q intersect L3, U=L2 minus X, V=L4, A=L1, and B0,B1 partition L3 minus Y according to whether the vertex has no neighbor in X or does have one. No vertex lies beyond L4. Write c=|X|, l=|A|, y=|Y|, b0=|B0|, b1=|B1|, and v=|V|. Then e=1+c+|U|+v. The clique has size at least gamma-1 by choosing Q and one neighbor of r.

The earlier covering construction gives gamma<=e-1+s where s is the minimum number of A vertices covering U (take s=1 if U empty). Indeed select all L2, s such A vertices and one Y neighbor of each V vertex. Since gamma=2e-3, s>=e-2. Also c>=1 and |U|<=e-2. Thus c=1, V empty, |U|=s=e-2=u, X={x}, l>=u, and every A vertex sees x and at most one U vertex. Each U has an A predecessor.

There is no edge of G[L2] incident with U: otherwise all L2 and at most u-1 A vertices (one for each other U) would totally dominate, of size <=2u, since x sees every A and all L3 have L2 predecessors. Thus L2 is independent, and each U sees Y. Each B0 has a U predecessor and sees Y. The second covering construction chooses x, an A predecessor of any U_i, and one Y neighbor of every other U vertex and every B0 vertex. This totally dominates, so 2u+1=gamma<=2+(u-1)+b0=u+b0+1, hence b0>=u. The clique-size bound gives y>=2u-1. Moreover n=u+2+l+y+b0+b1.

If b0=u, the open neighborhoods of all 2u targets U union B0 are pairwise disjoint, not merely their intersections with Y. For if two targets have a common neighbor anywhere, choose i outside the pair (possible because u>=3). Select x and an A predecessor of U_i, the common neighbor of those two targets, and one Y neighbor for each of the other u-1+b0-2 targets. The selected set dominates all vertices: x and the chosen A dominate Q,A,r,B1; the remaining choices dominate every U and B0. Its size is at most 2u, contradiction. In particular y>=2u.

If b0>=u+1, we still have y>=2u-1. Both alternatives give n>=5u+2. At equality l=u,b1=0 necessarily. Then every A has a unique U neighbor and the A-U edges form a matching. Select all U, an A predecessor of one U_i, and one Y neighbor of each other U. This set has size 2u and totally dominates: all A see U, all B0 see U, B1 is empty, x sees the chosen A, all Y see the selected Y (a selected Y also sees its U), and the root sees the chosen A. Contradiction. Thus n>=5u+3=5e-7.

## 2. Equality forces exactly u vertices in B0

Assume n=5u+3. If b0>=u+1, the bounds imply l>=u, y>=2u-1, and b0>=u+1. If l=u,b1=0, the preceding size-2u set still works, independent of b0 and y. Hence l+b1>=u+1. It follows b0=u+1,y=2u-1 and l+b1=u+1.

For each i, the set {x,a_i} (where a_i is any A predecessor of U_i) together with all of Y totally dominates. In fact every y0 in Y must have a private target in (U minus {U_i}) union B0: a target whose sole Y neighbor is y0. Otherwise we could omit y0 and obtain a total dominating set of size 2u. Since |Y|=2u-1>|B0|=u+1 (u>=3), some y0 has no private B0 target. It must therefore have at least two private U targets, for the deletion of any one U_i cannot remove its last private target. On the other hand, b0=u+1 and every B0 has a U predecessor; some U sees two distinct B0 vertices. This gives two disjoint target pairs with common neighbors, one pair in U and one in B0. Choose i outside the U pair. Starting with x,a_i, cover the two pairs with their common neighbors and all remaining targets in (U minus {U_i}) union B0 by one Y neighbor each. The 2u targets need at most 2u-2 choices, giving total size <=2u. Contradiction. Therefore b0=u.

Now y>=2u and l>=u; if l=u,b1=0, again the size-2u set works. Since n=5u+3, necessarily y=2u, l+b1=u+1. The disjoint open neighborhoods of all U union B0 imply the following exact structure:

* Every U and every B0 has a unique Y neighbor, and the 2u distinct neighbors exhaust Y. Denote the U neighbors p_i, the B0 neighbors q_i.
* Every B0 has a U predecessor, and each U sees at most one B0 (by disjointness). Thus the U-B0 edges form a perfect matching; label the pairs v_i,z_i. No edges are present between distinct B0 vertices because each B0 already sees its matched U target and cannot see another target. The L2 set is independent as above.
* Every A vertex sees r,x and at most one U; every U has an A predecessor. A cannot see Y or B0 by layer differences. Edges among A vertices are not yet restricted.

It remains to analyze the sole additional vertex: either l=u,b1=1, or l=u+1,b1=0.

## 3. Type I: one vertex h in B1

Here the A-U edges form a perfect matching, labeled a_i-v_i. The B1 vertex h sees x and no vertex in A (layer differences). It cannot see any U or any p_i: if it sees a U, use all U, a_j, and one p_i for each i!=j, which dominates h and all other vertices in size 2u. If it sees p_i choose j!=i and use the same set. It cannot see a B0 vertex z_i either: use all U, choose z_i as the odd neighbor of v_i, choose a_j for some j!=i, and p_k for every k distinct from i,j. This set of size 2u dominates h via z_i, the root via a_j, Q via at least one selected p_k (u>=3), all A via U, all B0 via U, and all U via their assigned odd neighbors. Selected p_k see v_k; selected z_i sees v_i. Therefore h sees only x and possibly some q_i.

Let J={i:h sees q_i}. If i in J and a_i has an A neighbor a_j, then a size-2u total dominating set is obtained as follows: select q_i instead of v_i, all other U vertices, select a_j as odd neighbor of v_j, and p_k for every k!=j (including p_i). The root sees a_j, a_i sees a_j, each other A sees its U, z_i sees q_i and other B0 see U, v_i sees p_i and the other U see their assigned odd neighbors. All Q are dominated because both q_i and p_i are selected, and h sees q_i. This contradiction proves that every a_i indexed by J is isolated in H=G[A]. All remaining edges are exactly as in Type I.

## 4. Type II: one additional vertex h in A

Here B1 is empty. If every A vertex has a U neighbor, then the all-U plus u odd-neighbor construction again gives a size-2u total dominating set. Therefore some A vertex h has no U neighbor. Since every U has a predecessor, the other u A vertices match U perfectly. If h has an A neighbor a_i, choose a_i as the odd neighbor of v_i in the all-U construction; h would be dominated and the same size-2u set works. Thus h sees no A vertex. All A vertices see r and x, and by layer differences h sees no L3 vertex. Hence h has exactly the neighbors r,x, giving Type II.

## 5. Sufficiency and exact parameter values

For either displayed family, the graph is connected, simple and of order 5u+3. The indicated Q is the unique maximum clique: every outside vertex has degree at most u+2, so any clique containing such a vertex has size at most u+3<2u+1=|Q| (u>=3). Every outside vertex other than r sees Q, and r is anticomplete to it. Hence the maximum antineighborhood clique size is 2u+1 and f=1.

The 2u open neighborhoods N(v_i)={a_i,p_i,z_i} and N(z_i)={v_i,q_i} are pairwise disjoint. Any total dominating set has at least 2u members and if it has exactly 2u it chooses precisely one vertex from each listed neighborhood, with no other selected vertices. In Type II h sees only r,x, neither selectable in such a set. In Type I h can only be dominated by a selected q_i with i in J (since x is not selectable). That prevents selection of v_i, leaving a_i undominated because its only neighbors are r,x,v_i by isolation in H. Thus size 2u is impossible in both types. Conversely x,a_1, all q_i, and all p_i except p_1 totally dominate in size 2u+1: x dominates Q,A and h; a_1 dominates r,v_1,x; the q_i dominate z_i, and the remaining p_i dominate the remaining v_i. Therefore gamma=2u+1.

From r the even-distance vertices are precisely r,x,v_1,...,v_u. Hence e<=u+2. The earlier universal gamma<=2e-3 for f=1,e>=4, together with the e<=3 bounds, gives e>=u+2. Consequently e=u+2 and all four parameters have the claimed values.

This completes the order bound and the classification. It does not assert that every minimum-order counterexample has f=1,e=5; the other possible frequency/even-count pairs at order 18 are a separate problem. No distinct original-problem count increment.

Independent standard-library diagnostic: [sharp_order_classification_agent24.py](../sims/sharp_order_classification_agent24.py), 1160 exhaustive H/J/Type configurations for u=3,4 and 320 seeded samples for u=5,6,7,8. 305 valid and 1175 forbidden configurations, all PASS (the forbidden ones have gamma<=2u). The proof does not depend on these checks.
