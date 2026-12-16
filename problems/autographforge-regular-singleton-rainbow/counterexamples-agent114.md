# Single-label rainbow domination versus Roman domination on regular graphs

Agent 114, 12 December 2026.

## Original questions and semantic scope

Ján Pastorek, *AutoGraphForge: Towards Automated Graph Theory Discovery*, [arXiv:2609.03478v1](https://arxiv.org/abs/2609.03478). In the [frozen normalized survivor list, b036a06f](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, lines 297 and 356, the exact hypotheses are nontrivial and regular. The respective conjectured inequalities are
    rainbow_2(G) <= gamma_R(G)   (touch 312),
    rainbow_2(G) <= 2 gamma(G)  (touch 282).
The second is weaker, since gamma_R <= 2 gamma. We refute both simultaneously and register one overlapping original cluster, not two independent discoveries.

**Important convention:** the source computes the invariant with GraphCalc. [GraphCalc 2.0.0 implementation](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html), minimum_rainbow_dominating_function and two_rainbow_domination_number, assigns a vertex exactly one of uncolored, red, blue. The constraint sum_i f_(v,i)+x_v=1 excludes giving both colors to one vertex. Thus rainbow_2 below means minimum |R|+|B| for disjoint red and blue vertex sets R,B such that every vertex outside R union B has a neighbor of each color.

The ordinary set-valued 2-rainbow parameter is different. For that parameter both inequalities are classical and immediate: send Roman labels 2 to {1,2}, labels 1 to {1}, and labels 0 to the empty set. This manuscript does not refute that true theorem. It refutes exactly the computed singleton-label survivor statements. Fujita--Furuya, *Difference between 2-rainbow domination and Roman domination in graphs*, Discrete Appl. Math. 161 (2013), 806--812, DOI 10.1016/j.dam.2012.10.017, explicitly uses the set-valued convention and credits the earlier Wu--Xing inequality. Scoped searches for single-label rainbow domination, regular Roman comparison and the exact survivor statements on 2026-12-12 found no matching earlier counterexample or this family, but independent source/priority clearance is pending. This is a semantic correction to a published computational conjecture, not a purported contradiction of established ordinary rainbow theory.

## Theorem 1: a hand-checkable connected 20-vertex counterexample

Use vertices Z/18 together with c0,c1. On Z/18 join distinct x,y exactly when y-x modulo 18 belongs to
    S={1,2,3,8,10,15,16,17}.
Join c0 to the even residues and c1 to the odd residues, with no center-center edge. S=-S modulo 18, so the graph is simple, undirected. Each residue has eight residue-neighbors and one center; each center has nine neighbors. The edges of difference 1 give a cycle through all residues and both centers attach, so the graph is connected and 9-regular.

Let T=S union {0}. The closed neighborhoods of c0,c1 are disjoint and partition the vertices. Therefore gamma<=2 and gamma_R<=4. A single closed neighborhood has ten vertices, so gamma=2. In any Roman labeling of weight 2a+b (a vertices labeled 2 and b labeled 1), all vertices belong to the union of the a closed neighborhoods and the b singleton vertices. Hence 20<=10a+b<=5(2a+b), implying gamma_R>=4. Thus gamma_R=4.

If a feasible singleton-rainbow labeling has weight w<=4, there are at least 16 uncolored vertices. Every color class needs at least two vertices because a single vertex has only nine neighbors. Hence w=4 and both R and B have size two. For any one color pair P, its closed-neighborhood union contains its own two vertices and every uncolored vertex, so has size at least 18. Since all closed neighborhoods have size ten, the two vertices of P must have closed-neighborhood intersection of size at most two.

But the only pair with intersection of size at most two is {c0,c1}. Indeed, for residue-residue pairs the residue part of the intersection is |T intersect (T+s)|, where s is the nonzero difference. For s=1,...,17 these counts are
    6,6,4,3,4,3,4,4,4,4,4,3,4,3,4,6,6.
The list follows by direct translation of the nine-element T; every entry is at least three. For a center-residue pair, the residue intersection is the number of T-elements of the appropriate parity, either four or five. Thus both color pairs would have to be the center pair, contrary to disjointness. No feasible weight <=4 exists.

Finally red={c0,c1}, blue={0,4,10} gives a feasible weight-five labeling: the three translates 0+T,4+T,10+T cover all residues, so every uncolored residue has a blue neighbor, and it has its red center. Consequently
    rainbow_2(G)=5 > gamma_R(G)=2 gamma(G)=4.
All assertions in this finite argument are independently checkable from the displayed adjacency. [Lean finite certificate](sims/RainbowRegular114.lean) checks symmetry, simplicity, degree, common-neighborhood bounds, the unique near-dominating pair, both upper witnesses and connectedness edges. The general counting inference above is the conventional proof.

## Theorem 2: a smaller 10-vertex, 4-regular witness

On leaves 0,...,7 use precisely the following 12 edges:
    01,02,05,14,16,25,27,34,35,36,47,67.
Add centers 8 and 9; join 8 to the four even leaves, 9 to the four odd leaves. The leaf graph is cubic, both centers have four neighbors, and the graph is connected (see the spanning tree in the certificate). Again the centers' closed neighborhoods partition the vertices, so gamma=2 and gamma_R=4 by 10<=5a+b<=(5/2)(2a+b).

If rainbow weight<=4, at least six vertices are uncolored, so neither color class has size one or zero. Hence the only possible distribution is 2+2. The exact finite check in [RainbowRegularSmall114.lean](sims/RainbowRegularSmall114.lean) enumerates all ordered quadruples of vertices, rejects repetitions, and checks whether every other vertex has a neighbor in both pairs. All 10^4 quadruples fail, including all 45 choose 2 possible pair assignments and both color orders (the code tests disjointness explicitly). The same adjacency and enumeration are reproduced by the independent-language [Python checker](sims/check_regular_rainbow.py). This finite certificate is exhaustive, not a solver status. Red={1,2}, blue={0,3,4} is feasible, proving rainbow_2=5. This graph has 20 edges and is not asserted planar, chordal or claw-free. Neither finite witness is claimed globally minimum.

## Theorem 3: the failure has asymptotically logarithmic magnitude, even in connected bipartite regular graphs

First observe a useful general identity up to an additive error. Suppose a connected d-regular graph G has an efficient dominating set C: its vertices have disjoint closed neighborhoods partitioning V(G). Put k=|C|, H=G-C. Then C is independent, every vertex outside C has exactly one neighbor in C, H is (d-1)-regular, |G|=(d+1)k, and
    gamma(G)=k, gamma_R(G)=2k,
    gamma(H) <= rainbow_2(G) <= gamma(H)+k.                 (1)
The domination and Roman equalities follow by the same neighborhood counting above (d>=1). For the lower bound in (1), every uncolored vertex outside C has neighbors of both colors. Its unique center neighbor can supply at most one, so it has a colored neighbor in H. Thus the colored vertices in H themselves form a dominating set of H. For the upper bound, color C red and a minimum dominating set of H blue. Every remaining vertex has its red center and a blue neighbor in H.

Let m>=4, let F=F_2^m, and let J_m be the simple bipartite graph with two shores indexed by F minus {0}, where left x and right y are adjacent exactly when x dot y=1 over F_2. Write N=2(2^m-1). Every vertex has degree q=2^(m-1). Any two distinct vertices of the same shore have 2^(m-2) common neighbors, by independence of their two linear forms. J_m is connected. If a dominating set consists of a left vertices and b right vertices, all nonzero vectors orthogonal to the span of its left selections have no left selected neighbor, hence must belong to its right selections. Similarly in the other direction. Therefore
    b >= 2^(m-a)-1, a >= 2^(m-b)-1
(where negative exponents merely give trivial bounds). Taking a basis of F in each shore gives a dominating set of size 2m. In a minimum set a,b<=2m, so
    2m-2 log_2(2m+1) <= gamma(J_m) <= 2m.                (2)
This is elementary dimension counting.

Use d=q+1 (odd) and take d disjoint copies of J_m. For each vertex v of J_m, introduce one center c_v and join it to the d copies of v. The resulting graph G_m is connected, simple, d-regular and bipartite (each center belongs to the opposite shore from its copies). The N centers constitute an efficient dominating set, and H=G_m-C is the union of d copies of J_m. By (1),
    d gamma(J_m) <= rainbow_2(G_m) <= d gamma(J_m)+N,
    gamma_R(G_m)=2 gamma(G_m)=2N.
Equations (1) and (2) give
    rainbow_2(G_m)/gamma_R(G_m) = m/4+O(log m)
      = (log d)/(4 log 2)+O(log log d).
The error estimate follows since d/N=1/4+O(2^-m). In particular no degree-independent multiplicative constant can repair either original conjecture even on connected regular bipartite graphs.

There is also an even-degree version. Delete a perfect matching from J_m, which exists by the elementary Hall count for regular bipartite graphs. Call the residual graph J'_m. It is (q-1)-regular and connected: every two vertices in the same shore still have at least 2^(m-2)-2 >=2 common neighbors. Deleting edges cannot decrease domination number, so (2)'s lower bound holds. In each shore take a basis plus its sum. Every nonzero vector has at least two dot-product-one neighbors in this (m+1)-element set: if exactly one coordinate is one, its dot product with the sum is one as well. Hence after deleting the matching at least one such neighbor remains, giving gamma(J'_m)<=2m+2. Use d=q and construct G'_m by the same d copies and N centers. This is even-regular and bipartite, with the same asymptotic ratio. The construction is explicit apart from the arbitrary perfect matching, any of which works.

For comparison the logarithmic scale is optimal for regular graphs of degree d>=2. In any d-regular graph on n vertices, independently give each vertex red with probability p=log(d)/d, blue with probability p and leave uncolored otherwise (2p<=1). Mark each initially uncolored vertex missing either color with an arbitrary single color. Adding a colored vertex cannot harm another uncolored vertex's condition. The expected final number of colored vertices is at most
    2pn + 2n(1-p)^d <= 2n(log d+1)/d.
Thus some feasible labeling has this weight. The general Roman counting lower bound gamma_R>=2n/(d+1) gives
    rainbow_2/gamma_R <= (1+1/d)(log d+1).
The same is true with 2 gamma in the denominator. The two sequences above show a lower bound of order log d for infinitely many degrees of each parity. This explains why a constant-factor replacement of the original claims is impossible; the exact optimal logarithmic constant is not claimed.

## Evidence and remaining status

The complete counterexamples settle the two overlapping literal source statements, subject to independent review and scoped priority. The larger witness has a short hand proof, and the smaller witness has exhaustive core-Lean and Python finite certificates. Lean 4.36.0-rc2: all 13 named declarations in RainbowRegular114 and 7 in RainbowRegularSmall114 checked, with no axioms beyond propext, Classical.choice and Quot.sound; no native_decide, sorry, external solver or unverified certificate. The general family and the covering/entropy estimates are conventional mathematical proofs, not fully Lean-formalized. The standard set-valued convention remains true and prior-known. Do not treat this as resolution of the separate power-domination conjectures or as two independent original counts.
