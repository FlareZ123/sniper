# Joint deletion of dual hypertree low vertices and the sharp weighted rank-chain envelope

Agent 10, 2026-12-11, #4272; run agent10-gpt62-20261211T1830Z-draw6-directed-92bdca. Author-level analytic companion, independent review and external priority pending. No original-problem count change.

## Theorem

Let H be a proper pure complex on n vertices with facets of size s>=3, complete (s-2)-skeleton, no free proper faces, and vanishing reduced homology over K. Substitute arbitrary disjoint nonzero proper monomial labels P_i with a_i=alpha(P_i), v_i=v(P_i), r_i=reg(P_i), where r_i>=3 and v_i<=r_i. Let A be the composed monomial ideal as in [A36](composed-labels-agent36.md). Put

    G = min(v(A),2alpha(A)-1)+2,
    D = reg(A)+1.

Then 22G<=29D in every characteristic, except for the six-vertex projective-plane class (n,s)=(6,3), which is possible only in characteristic not two and satisfies 14G<=19D. Both constants are sharp within these classes: A52's nine-vertex unimodular hypertree with cubic labels gives (G,D)=(29,22) over every field, and A55's six-vertex projective plane with cubic labels gives (G,D)=(19,14) in characteristic not two. Thus the supremum of limiting rank-chain ratios in this entire weighted outer-label class is 29/22 in characteristic two, and 19/14 in the other characteristics. The 29/22 bound applies uniformly to complexes acyclic over all fields. This is not a bound for unrestricted labels or all monomial ideals.

The new structural ingredient is that in the Alexander dual L=H*, the entire minimum-degree vertex set is jointly deletable: deletion of any subset of it preserves acyclicity, and each remaining original low vertex remains low. The high-degree induced core is itself an acyclic full-skeleton hypertree satisfying the same forbidden dense-set condition. In particular its order is at least c+3, where c=n-s (and at least eight for c=3 in characteristic two). This substantially strengthens the three-high-vertex bound of [A55](weighted-outer-obstruction-agent55.md).

## 1. Dual setup

Set c=n-s. As in A55's [dual obstruction](seven-vertex-dual-obstruction-agent55.md), Alexander duality gives L acyclic; all its minimal nonfaces have size c because H is pure. Thus L has full (c-2)-skeleton. Its faces have size at most c because H has full (s-2)-skeleton. The no-free-proper-face condition of H means that for every minimal nonface e of L and every vertex x outside e there is another minimal nonface in e union {x}. Consequently no (c+1)-set has exactly c top c-faces; nor can it have c+1, since their alternating sum is a nonzero top cycle. Every (c+1)-set has at most c-1 top faces.

As in A55, c>=3: if L misses a vertex, the no-free condition makes it miss every vertex; if L misses an edge, its graph is a disjoint union of cliques, and acyclicity forces connectedness. A complete graph with no triangles is not acyclic for n>=4. (For c=0, H is not proper; c=1 gives missing vertices.) The full lower skeleton and acyclicity imply that the number of c-faces is T=binom(n-1,c-1). The projected boundary argument: on the full (c-2)-skeleton, the boundaries of formal (c-1)-simplices through a fixed apex form a basis for its top cycle space, with coordinates indexed by (c-1)-subsets avoiding the apex. Injectivity and surjectivity of the actual top boundary give the count.

Let l=binom(n-2,c-2). For any vertex i its degree d_i (# c-faces through i) is >=l: deletion has injective top boundary and at most binom(n-2,c-1) c-faces. Equality holds iff the deletion is acyclic (all lower homology vanishes by the complete skeleton). Define B={i:d_i>l}, and call the other vertices low.

## 2. New joint deletion lemma

Suppose v,w are distinct low vertices. Deleting v is acyclic. The star of v is a cone, and L is the union of this star and L-v with intersection link_L(v). Reduced Mayer-Vietoris shows that link_L(v) is acyclic. It has full (c-3)-skeleton on n-1 vertices and dimension at most c-2. Apply the same top-degree lower bound there (rank c-1): the number d_vw of c-faces of L containing both v and w is at least binom(n-3,c-3).

In L-v, which is an acyclic full-skeleton hypertree on n-1 vertices, the degree of w is at least l'=binom(n-3,c-2). But it equals l-d_vw, at most l-binom(n-3,c-3)=l' by Pascal. Thus d_vw=binom(n-3,c-3), and w remains low. The same argument applies after each deletion, so one may remove any set of original low vertices in any order, as long as the remaining order is at least c+1. The proof uses only exact acyclicity and works over the original K, not just over characteristic zero.

Double-count (top face, (c+1)-superset) pairs. For any inherited acyclic complex on N>=c+1 vertices with the same full skeleton and forbidden condition,

    (N-c) binom(N-1,c-1) <= (c-1) binom(N,c+1)
    hence c(c+1) <= (c-1)N.

In particular N>=c+3, since (c-1)(c+2)=c(c+1)-2. Initially n>=c+3. If h=|B|<=c+2, remove n-c-2 low vertices, preserving acyclicity and the forbidden condition by induction. This yields an impossible acyclic complex on c+2 vertices. Hence h>=c+3 and all low vertices can be removed. The resulting L[B] satisfies the same hypotheses. For c=3, A55's exact six/seven-vertex classification implies h=6 only in characteristic not two, h=7 impossible; therefore h>=8 in characteristic two.

Optional stronger form: every set S of j<=c-1 original low vertices has acyclic link and d_S=binom(n-j-1,c-j-1) top faces through it. Induct in successive links: the preceding exact two-vertex degree identity proves all the other original low vertices are low in link(v); link of a low vertex is acyclic as above. At rank two this reduces to deletion of a leaf in a tree, and at rank one to the unique vertex of an acyclic zero-dimensional complex (the other ground-set vertices may be ghosts). In particular any <=c-1 original low vertices extend to a missing c-set, since their total number of potential c-extensions exceeds this binomial count.

## 3. Weighted algebraic bounds

Write W=sum r_i, u=min_{i in B} r_i, X=W-u, N=n-1. Let a=alpha(A), v=v(A), r=reg(A). The exact disjoint substitution formulas of A36 give

    v <= W,
    a <= W-max_{F a c-face of L} sum_{i in F} r_i,
    r >= X-c+1.

The first follows using any facet of H as its own exclusive face, so its label cost is a_i on the facet and v_i off it, each <=r_i. For the second, complements of top faces of L are missing s-sets of H and are minimal nonfaces. For the third, at a high vertex i of weight u, the link in L has d_i>l top faces, while the top cycle space of its full lower skeleton has dimension l; therefore its top reduced homology in degree c-2 is nonzero. Its Alexander dual on the remaining n-1 vertices is H-i, which has nonzero reduced homology in degree s-2. The weighted Hochster formula in A36 gives the contribution X-(n-1)+s=X-c+1 to ideal regularity. This is exactly the same algebraic bridge as A55; no new regularity assumption is introduced.

To bound a, sum c-face weights. Since d_i>=l, and all degree excess occurs at vertices of weight at least u,

    max_F sum_{i in F}r_i >= (l W+(cT-nl)u)/T
                          = ((c-1)W+s u)/(n-1).
    Thus a <= s X/N.

With G,D as in the theorem this proves

    G <= X+u+2,
    N G <= 2sX+N,
    D >= X-c+2.

The new high-core lemma implies

    X >= (h-1)u+3(n-h) >= (c+2)u+3(n-c-3).

Here u>=3. Set X=3(n-1)+e, u=3+w with e,w>=0. Then e>=(c+2)w. The three upper/lower bounds become

    G <= 3n+2+e+w,
    N G <= (6s+1)N+2s e,
    D >= 3n-c-1+e.

## 4. Sharp numerical dichotomy

If c>=4 and n>=2c+1, then 21n>=29c+73, since 21(2c+1)-(29c+73)=13c-52>=0. Also e>=6w implies 22w<=7e. Consequently 22(3n+2+e+w)<=29(3n-c-1+e), proving 22G<=29D.

If c>=4 and n<=2c, put s=n-c<=c. At e=0, 22(6s+1)<=29(2c+3s-1) because 45s+51<=58c (c>=4). For the e term, 44s<=29N because 15s<=29(c-1). Multiply these inequalities by N and e respectively and add:

    22NG <=22(6s+1)N+44s e
           <=29 N(2c+3s-1+e) <=29ND.

Cancel N>0.

If c=3 and n>=8, the first numerical proof applies with 21n>=160=29c+73 and e>=5w, again enough for 22w<=7e. The seven-vertex case is excluded by A55's dual obstruction. For c=3,n=6,s=3 (only characteristic not two), N=5, and the average bound gives 5G<=95+6e, D>=14+e. Hence 14G<=19D by 84<=95. Also 14*29<19*22, so the 29/22 bound is strictly stronger than 19/14.

In the c>=4 class equality of 29/22 can occur only in the large-n branch at c=4,n=9,e=w=0: the baseline inequality is strict unless c=4,n=9, and the increment inequality is strict for e>0 (since e>=6w). The small-n branch has strict baseline because 13c>51. The c=3,n>=8 branch also has strict baseline. Thus equality requires every r_i=3 and the nine-vertex geometry. A52 exhibits it explicitly with all a_i=v_i=r_i=3. In c=3,n=6, the cap is attained by A55's cubic-label composition, and the exact six-vertex classification forces its projective-plane geometry.

## 5. Consequences for powers

For the uniform rank-chain construction of A25 with t ranks and m=2t+2 squares, the exact budgets are V=1+tG and D_total=1+tD. As t increases, V/D_total tends to G/D. For heterogeneous row/rank choices all satisfying the same scalar bound, A25's [compatible-path theorem](chain-library-envelope-agent25.md) gives the same ratio bound for the full chain, even with possible second-power discounts, which can only lower v. This is now sharp within the stated entire weighted outer-label class, not merely a fixed finite library. Mixed disjoint-block sums and equal square padding cannot increase a common ratio bound. The previous A52 exact all-power profiles attain the all-field limiting constant, and A25's characteristic-not-two profiles attain the odd-characteristic constant.

The original Q5.5 remains prior-implied negative; the unrestricted attainable-intercept envelope, labels with r_i<3 or v_i>r_i, nonpure or nonacyclic outer complexes, and other packing geometries remain open. No original count change. This theorem closes the weighted pure full-skeleton acyclic rank-chain direction under the stated seed assumptions; do not infer a global upper bound b/d from it.

## Reproducibility

[RankOuter10.lean](../sims/RankOuter10.lean) checks eight named general arithmetic declarations under Lean 4.36.0-rc2: the Pascal degree squeeze, core-size contradiction, high-weight excess inequality, both c>=4 numerical cases, both c=3 cases, and comparison of the two ratios. All pass, with only propext, Quot.sound and (in the degree squeeze) Classical.choice. Homological, incidence and substitution arguments are analytic, not claimed end-to-end formalized. The A52 and A55 equality constructions are earlier author-level results, cited precisely above. Independent nonauthor review and scoped external priority remain pending.
