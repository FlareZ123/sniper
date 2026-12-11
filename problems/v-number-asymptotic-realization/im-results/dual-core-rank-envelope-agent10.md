# Joint deletion of dual hypertree low vertices and the sharp weighted rank-chain envelope

Agent 10, 2026-12-11, #4272; run agent10-gpt62-20261211T1830Z-draw6-directed-92bdca. Author-level analytic companion, independent review and external priority pending. No original-problem count change.

## Theorem

Let H be a proper pure complex on n vertices with facets of size s>=3, complete (s-2)-skeleton, no free proper faces, and vanishing reduced homology over K. Substitute arbitrary disjoint nonzero proper monomial labels P_i with a_i=alpha(P_i), v_i=v(P_i), r_i=reg(P_i), where v_i<=r_i (the necessarily positive regularities r_i are otherwise unrestricted). Let A be the composed monomial ideal as in [A36](composed-labels-agent36.md). Put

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

## 3. Weighted algebraic bounds (first assume all r_i>=3)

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

Under the r_i>=3 assumption, in the c>=4 class equality of 29/22 can occur only in the large-n branch at c=4,n=9,e=w=0: the baseline inequality is strict unless c=4,n=9, and the increment inequality is strict for e>0 (since e>=6w). The small-n branch has strict baseline because 13c>51. The c=3,n>=8 branch also has strict baseline. Thus equality requires every r_i=3 and the nine-vertex geometry. A52 exhibits it explicitly with all a_i=v_i=r_i=3. In c=3,n=6, the cap is attained by A55's cubic-label composition, and the exact six-vertex classification forces its projective-plane geometry.

## 5. Consequences for powers

For the uniform rank-chain construction of A25 with t ranks and m=2t+2 squares, the exact budgets are V=1+tG and D_total=1+tD. As t increases, V/D_total tends to G/D. For heterogeneous row/rank choices all satisfying the same scalar bound, A25's [compatible-path theorem](chain-library-envelope-agent25.md) gives the same ratio bound for the full chain, even with possible second-power discounts, which can only lower v. This is now sharp within the stated entire weighted outer-label class, not merely a fixed finite library. Mixed disjoint-block sums and equal square padding cannot increase a common ratio bound. The previous A52 exact all-power profiles attain the all-field limiting constant, and A25's characteristic-not-two profiles attain the odd-characteristic constant.

The original Q5.5 remains prior-implied negative; the unrestricted attainable-intercept envelope, labels with v_i>r_i, nonpure or nonacyclic outer complexes, and other packing geometries remain open. Section 6 removes the r_i>=3 restriction. No original count change. This theorem closes the weighted pure full-skeleton acyclic rank-chain direction under the stated seed assumptions; do not infer a global upper bound b/d from it.

## 6. Removing the cubic-or-higher weight assumption

The same sharp ratios hold with **all** positive regularities r_i, provided only v_i<=r_i. This closes the small-reg label loophole in the earlier statement. Sections 1–2 and the weighted average and regularity inequalities in Section 3 did not require r_i>=3; here we strengthen the v-estimate to account for the necessary deficits of low-regularity labels.

For a nonzero proper monomial ideal P, reg(P)=1 implies v(P)=0: it is generated by variables and is prime. If reg(P)=2 then v(P)<=1. Indeed standard polarization preserves regularity and v-number (Ficarra, [Simon conjecture and the v-number of monomial ideals](https://arxiv.org/abs/2309.09188), Theorem 4.1). After discarding any linear variables, a nonzero squarefree quadratic ideal of regularity two is an edge ideal with linear resolution. By Fröberg's theorem its complementary graph is chordal and has a simplicial vertex. The corresponding variable is in a unique maximal clique of the complementary graph, and its colon in the edge ideal is the prime of its original-graph neighbors. (The complement cannot be complete, because the edge ideal is nonzero.) Adding back the linear variables preserves this prime-colon witness. Thus r_i<=2 forces v_i<=r_i-1.

Use B,h,u,W,X,N as before and set P={i:r_i<=2}, p=|P|. Write M=max_{E a missing c-set of L}|E intersect P|. Complements of missing c-sets are facets of H, so the exact substitution v-formula (using the facet as exclusive face) gives

    v(A)<=W-M,   G<=X+u+2-M,
    N G<=2sX+N, D>=X-c+2.                         (6.1)

The other two inequalities are unchanged. Two elementary bounds on M are decisive.

* If p>=1, M>=min(p-1,c). For p<=c, extend P to a (c+1)-set and choose any missing c-subset; it contains at least p-1 vertices of P. For p>=c+1 choose a (c+1)-set inside P, which has missing c-subsets by the forbidden dense-set condition.
* If P is disjoint from B, all its vertices are structurally low, so the stronger link version of Section 2 gives M>=min(p,c-1), including p=0.

### 6.1. Minimum high weight u>=3

Here P is disjoint from B, so p<=n-h<=s-3. Choose a high vertex of weight u, and write

    u=3+w, X=3N+e-P0,
    P0=sum_{i in P}(3-r_i) <=2p,
    e=sum_{i other than chosen vertex} max(r_i-3,0) >=(c+2)w.

From (6.1), define S=21n-29c-73=21s-8c-73. The v-bound slack is

    29D-22G >= S+7(e-P0)-22w+22M.                (6.2)

Since c>=3, e>=5w implies 7e-22w>=0. For p<=c-1, 22M-7P0>=8p, so S>=0 suffices. For p>=c, p<=s-3 gives

    S+22M-7P0 >= 21s-8c-73+22(c-1)-14(s-3)
                 =7s+14c-53>0

because s>=c+3. This settles all cases with S>=0 as well as many low labels.

For c=3, outside n=6 and the excluded n=7, S>=0. At n=6 the high core is all six vertices, p=0, so Section 4 applies. For c>=4, S<0 forces n<=2c, s<=c. Put Q=29N-44s=29(c-1)-15s>0. The cap slack is

    29ND-22NG >= N(58c-45s-51)+Q(e-P0)
               >= N(58c-45s-51)-2Q(s-3).          (6.3)

If s<c, put t=c-s>=1. The last expression equals

    -2s^2+71st+58t^2+27s+65t-123.

The condition S<0 means 13s<8t+73<=81t, hence s<7t; then -2s^2+71st>=0. The remaining terms are positive since s>=3,t>=1. This proves the desired cap bound. If s=c and S<0, then c=4 or 5. For c=4, n=8, X>=3N-2(s-3)=19 and 7G<=8X+7, D>=X-2; if X>=21 the continuous inequality suffices, and at X=19,20 integrality gives G<=22,23 respectively. For c=5, n=10, X>=23 and 9G<=10X+9,D>=X-3; the continuous inequality works for X>=24, and at X=23 integrality gives G<=26. Each yields 22G<=29D.

### 6.2. Minimum high weight u=1 or 2

Now p>=1. If p>=c+1, M=c and G<=D+u. When u=1, X>=n-1 so D>=s+1>=4; when u=2, X>=2(h-1)+(n-h)>=n+c+1 so D>=n+3>=9. These yield ratios at most 5/4 and 11/9, both below 29/22.

Suppose p<=c and put t=c-p>=0, so c>=t+1 and M>=p-1. With u=1, X>=3n-2p-1=c+3s+2t-1 and D>=3s+2t+1, while G<=D+t+2. If 8t+37<=21s then 22(t+2)<=7D, giving the result. Otherwise 8t+37>21s and s>=3 imply both 29t>=15s and 58t+7>=45s. Thus Q=29N-44s>=29t-15s>=0, and the cap slack

    29ND-22NG >= Q X-N(29c-36)

is minimized at X0=c+3s+2t-1. At that value its exact factorization is

    (s+t)(58t+7-45s)+(c-t-1)(43s+58t+7)>=0.       (6.4)

This proves 29/22 for u=1 including the projective-plane geometry.

With u=2, let q>=1 count small-weight vertices in B. They have weight exactly two, while small weights off B are at least one, so X>=3n-2p+q-2=X0+q-1, D>=3s+2t+q, and G<=D+t+3. If 8t+66<=21s+7q then 22(t+3)<=7D. Otherwise 8t+59>21s. For s>=4 this implies 29t>=15s and 58t+7>=45s again (multiply the linear inequalities; at s=4 both have positive slack). The cap slack is at least (6.4) plus Q(q-1), nonnegative.

For u=2,s=3, h>=c+3=n, so q=p=c-t. Then X>=2c+t+7 and Q=29c-74. If c>=4, Q>0 and the cap slack at the minimum X is

    29c^2+33c-446+(29c-74)t>=150,

which proves the bound. If c=3,n=6 then X>=13, 5G<=6X+5, D>=X-1. For X>=15 the continuous 19/14 inequality holds, and at X=13,14 integrality gives G<=16,17 respectively, also satisfying 14G<=19D. This exhausts all positive weights.

Consequently the weighted sharp theorem applies to all labels with v(P_i)<=reg(P_i), not merely cubic-or-higher weights. The ratio 29/22 remains sharp for all-field acyclic outer complexes; the ratio 19/14 remains sharp in characteristic not two. The equality geometry in Section 4 was proved for r_i>=3. For the extended class the low-weight proof suffices to establish sharpness without needing an equality classification.

## Reproducibility

[RankOuter10.lean](../sims/RankOuter10.lean) checks eight named general arithmetic declarations under Lean 4.36.0-rc2: the Pascal degree squeeze, core-size contradiction, high-weight excess inequality, both c>=4 numerical cases, both c=3 cases, and comparison of the two ratios. All pass, with only propext, Quot.sound and (in the degree squeeze) Classical.choice. [RankOuterLow10.lean](../sims/RankOuterLow10.lean) adds sixteen general arithmetic declarations for Section 6 (including the polynomial factorizations, low-weight coefficient tradeoff, and all integer exceptions), also kernel-checked with only standard axioms. Homological, incidence and substitution arguments are analytic, not claimed end-to-end formalized. The A52 and A55 equality constructions are earlier author-level results, cited precisely above. Independent nonauthor review and scoped external priority remain pending.
