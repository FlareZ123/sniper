# Sharp leading-order bound for 3-packing, d-distance domination in trees: d=3,4

**Status:** complete analytic companion theorem, awaiting independent mathematical review and scoped novelty assessment. This does not increment the distinct original-problem count: Bujtás et al., Conjecture 6.2, is already internally refuted.

## Theorem

For every nonempty finite tree (T) of order (n),
[
\gamma_3^3(T)\le \max\{1,\lfloor n/3\rfloor\}.
]
Here a 3-packing has pairwise distances at least four, and the domination radius is three. The asymptotic coefficient (1/3) is optimal, by the already established [shortened-hub construction](short-hub-agent4.md) with (d=p=3). The theorem replaces the finite-only conclusion for (d=3) in the [rooted-profile census](p3-leading-term-profile-census.md); the final section extends the proof to d=4.

## Rooted boundary costs

Let (U) be a rooted tree with root (u). For (r=1,2,3), write (F_r(U)) for the least number of selected vertices in (U) such that, with one additional external selected vertex at distance (r) from (u) on a fresh path attached at (u), all selected vertices are pairwise at distance at least four and every vertex **of (U)** is within three of a selected vertex. The external vertex is not counted; there is no requirement to dominate the intermediate external-path vertices. Existence follows by greedily adding a vertex of (U) at distance greater than three from every selected vertex. Write (R(U)) for the minimum size of a 3-packing 3-distance dominating set of (U) containing its root; it exists by extending the singleton root to a maximal 3-packing.

Let (U_1,\ldots,U_k) be the child subtrees rooted at the children of (u), with sizes (n_i); (n=1+\sum_i n_i). Then
[
R(U)=1+\sum_iF_1(U_i),\qquad
F_1(U)=\sum_iF_2(U_i),\qquad
F_2(U)=\sum_iF_3(U_i). \tag{1}
]
For (R), the chosen root prevents any selected vertex at depth at most three; different child subtrees are independent once the root is selected. For (F_r), (r=1,2), the root is forbidden, and each child sees the same external vertex at distance (r+1). Every local selected vertex has depth at least (4-r) from (u); hence vertices selected in different child subtrees have distance at least (2(4-r)\ge4). Moreover a vertex in a child subtree cannot gain extra domination from a selected vertex in another child subtree: the external vertex is at distance (r) from (u), no farther than the local selected vertex in the other branch. Thus each child restriction is a feasible independent boundary solution, and conversely their union is feasible. These establish both directions of (1). The same domination argument applies to (R) with the selected root as external vertex.

When (k\ge1), for each child (j) there is the upper bound
[
F_3(U)\le R(U_j)+\sum_{i\ne j}F_2(U_i). \tag{2}
]
Indeed select the root of (U_j) and a rooted-selected optimal solution in (U_j). Its root is at distance four from the external vertex of (U). Every other child subtree sees the selected root of (U_j) at distance two and uses an optimal (F_2) solution. Those local centers are at depth at least three from (u), giving all needed cross-branch separations; the other centers of (U_j) lie at least four from its own selected root and are farther still from all other branches. All child subtrees are dominated, and (u) is dominated by the external vertex (and by the chosen child root). No condition is imposed on the unused external path.

## Three mutually inductive inequalities

For every rooted (U) of order (nge1), we prove
[
\begin{aligned}
A(U):\quad F_1(U)+F_2(U)&\le 2(n-1)/3,\\
B(U):\quad F_2(U)+F_3(U)&\le 2n/3,\\
C(U):\quad R(U)+F_3(U)&\le 2n/3\quad(n\ge3).
\end{aligned} \tag{3}
]
For the singleton, (F_1=F_2=F_3=0) and (R=1); (A,B) hold and (C) is not asserted. Induct on (n).

**A:** By (1) and (B) for the children, (F_1+F_2=\sum_i(F_2(U_i)+F_3(U_i))\le (2/3)\sum_i n_i=2(n-1)/3).

**C:** For (n\ge3), choose any child (j) with (k+k_j\ge2), where (k_j) is the number of its children. Such a child exists: if (k\ge2) any child works; if (k=1), its only child has size at least two and thus (k_j\ge1). From (1) and (2),
[
R(U)+F_3(U)\le1+\sum_{i\ne j}(F_1(U_i)+F_2(U_i))+F_1(U_j)+R(U_j).
]
Writing the child subtrees of (U_j) as (W_h), (1) gives
[
F_1(U_j)+R(U_j)=1+\sum_h(F_1(W_h)+F_2(W_h)).
]
Apply (A) to each of the smaller rooted trees in these sums. Consequently
[
R(U)+F_3(U)\le 2+\frac23(n-1-k-k_j)\le\frac{2n}{3}.
]

**B:** If there is a child (U_j) of order at least three, use (1), (2), and the smaller (B,C) inequalities:
[
\begin{aligned}
F_2(U)+F_3(U)&\le\sum_{i\ne j}(F_2(U_i)+F_3(U_i))+R(U_j)+F_3(U_j)\\
&\le\frac23\sum_i n_i=\frac{2(n-1)}3.
\end{aligned}
]
Otherwise every child has size one or two. Let (l) count the singleton children and (m) count the two-vertex children. Then (n=1+l+2m), and (F_2(U)=m), since (F_3) on a singleton is zero and on a rooted two-vertex path is one. If (l+m=0), the singleton base case applies. Otherwise (F_3(U)\le1): choosing any child root dominates all vertices (the tree has height at most two) and is at distance four from the external vertex. Since (m+2l\ge1),
[
3(F_2(U)+F_3(U))\le3(m+1)\le2(1+l+2m)=2n.
]
This completes the mutual induction. All inequalities are upper bounds for actual realizable packings, not a relaxation or a finite-size extrapolation.

## Remove the boundary: average two adjacent root choices

If (n<3), one vertex suffices. For (n\ge3), take any edge (vw) of (T). Deleting both (v,w) leaves (k=\deg(v)+\deg(w)-2\ge1) rooted branches (A_i), with total order (n-2). The cost (R_v) of an optimal packing-dominating set containing (v), and the corresponding (R_w), obey by (1)
[
R_v+R_w=2+\sum_{i=1}^{k}(F_1(A_i)+F_2(A_i)).
]
Indeed the branch on the (w)-side when (v) is selected has external distance one at (w), so its contribution is the sum of (F_2) on the branches attached to (w); the symmetric statement holds on the other side. Using (A),
[
R_v+R_w\le2+\tfrac23(n-2-k)\le\tfrac{2n}{3}.
]
At least one root choice has size at most (n/3), hence at most (\lfloor n/3\rfloor). This proves the theorem. In fact the displayed edge inequality retains the degree-sum saving.

## Remaining work

The identities (1) and construction (2) also hold for every (d\ge3) when the domination radius is (d) and the packing radius remains three. The numerical induction above is specific to (d=3): the (C) step only guarantees (2n/d) by this argument when (k+k_j\ge d-1), and the two-root averaging also has a degree-sum condition. Extending those two steps to arbitrary (d) is the next proof obligation. A finite census is not a substitute for this theorem or its independent review.

## Extension to domination radius four

**Theorem.** For $d=4$ and every nonempty tree $T$ of order $n$, $\gamma_4^3(T)\le\max(1,\lfloor n/4\rfloor)$. The shortened-hub family makes the leading constant $1/4$ sharp.

The structural identities (1) and construction (2) hold with domination radius $d=4$ (the distance-four packing arguments are unchanged). In fact the following unified inequalities hold for both $d=3,4$:
$$
\begin{aligned}
A(U):\quad d(F_1(U)+F_2(U))&\le 2(n-1),\\
B(U):\quad d(F_2(U)+F_3(U))&\le 2n,\\
C(U):\quad d(R(U)+F_3(U))&\le 2n+2.
\end{aligned}
$$
For $n=1$, all $F_r$ vanish and $R=1$, so all bounds hold. For $n=2$, $R=1$ and $F_3=1$ if $d=3$, $F_3=0$ if $d=4$, so $C$ holds. Induct on $n$. As before, $A$ follows by summing $B$ over the children. For $n\ge3$, choose a child $j$ with $k+k_j\ge2$ (where $k,k_j$ are the respective numbers of children). The same expansion of $R(U)+F_3(U)$ using (1) and (2) and the smaller $A$ inequalities yields
$$
d(R(U)+F_3(U))\le 2d+2(n-1-k-k_j)\le2n+2.
$$
This proves $C$. For any nonleaf, choose any child $j$ in (2). Combine $F_2(U)=\sum_i F_3(U_i)$ with $B$ on all children other than $j$ and $C$ on $j$:
$$
d(F_2(U)+F_3(U))\le2\sum_i n_i+2=2n.
$$
This proves $B$ without any exceptional child cases.

Finally, when $n\ge4$, some edge $vw$ has degree sum at least four: either there is a vertex of degree at least three, or the tree is a path with an edge between two internal vertices. For $d=3$, an edge with degree sum at least three exists when $n\ge3$. The earlier adjacent-root averaging formula now gives
$$
d(R_v+R_w)\le2d+2(n-2-k)\le2n
$$
because $k=\deg(v)+\deg(w)-2\ge d-2$. One of the two rooted optima has size at most $\lfloor n/d\rfloor$. For $n<d$, one center suffices.

Thus the leading floor bound is established for $d=3,4$ and remains open for $d\ge5$. For larger radii the unified $C$ fails already on the singleton; even away from singleton children, low-degree branches can make the displayed $C$ estimate inadequate. The analytic proofs require independent review; this remains a companion theorem with no original-problem-count increment.


## Superseding all-radius theorem

The [new phase-potential proof](p3-all-radii-agent37.md) establishes the leading-order bound for every integer d>=3, using this manuscript for d=3 and a different all-order induction for d>=4. The open-radius statements above are historical; all radii are now proved at the companion-theorem level, pending independent review.
