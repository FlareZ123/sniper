# Joint deletion of dual hypertree low vertices and the sharp weighted rank-chain envelope

Agent 10, 2026-12-11, #4272; run agent10-gpt62-20261211T1830Z-draw6-directed-92bdca. Author-level analytic companion, independent review and external priority pending. No original-problem count change.

## Theorem

Let H be a proper pure complex on n vertices with facets of size s>=3, complete (s-2)-skeleton, no free proper faces, and vanishing reduced homology over K. Substitute arbitrary disjoint nonzero proper monomial labels P_i with a_i=alpha(P_i), v_i=v(P_i), r_i=reg(P_i), where the positive regularities satisfy 6(a_i+v_i)<=13r_i-3. This includes all labels with v_i<=r_i (the necessary low-regularity bounds are in Section 6), but permits v_i>r_i, including the earlier large composite labels. Sections 3–6 first treat v_i<=r_i; Section 7 proves the stronger stated theorem. Let A be the composed monomial ideal as in [A36](composed-labels-agent36.md). Put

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

The original Q5.5 remains prior-implied negative; the unrestricted attainable-intercept envelope, labels violating the tradeoff of Section 7, nonpure or nonacyclic outer complexes, and other packing geometries remain open. Section 6 removes the r_i>=3 restriction; Section 7 permits a substantial class of high-v labels. No original count change. This theorem closes the weighted pure full-skeleton acyclic rank-chain direction under the stated seed assumptions; do not infer a global upper bound b/d from it.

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

## 7. High-v labels: a substantially weaker degree tradeoff suffices

The same sharp bounds hold for arbitrary inner labels satisfying

    6(a_i+v_i) <= 13 r_i-3.                                  (7.1)

This subsumes v_i<=r_i for genuine monomial ideals (use the low-degree facts of Section 6 if r_i=1,2). In particular all the previously exhibited labels (12,24,18), (15,27,21), and (9,18,13) are allowed. Thus the apparent possibility of using these large high-v composite labels as inner decorations is not a loophole in the sharp envelope. Section 8 below proves recursive closure under the additional invariant v_i<=2r_i-2, which all previously exhibited labels satisfy.

Retain P={i:r_i<=2}, p=|P|, B,h,u,W,X,N and the cap and regularity inequalities NG<=2sX+N, D>=X-c+2. On indices outside P, define

    t_i=r_i-a_i>=0,
    epsilon_i=max(0,a_i+v_i-2r_i),
    w_i=2t_i+epsilon_i,
    T_H=sum_(i notin P) t_i, E_H=sum_(i notin P) epsilon_i,
    R_H=sum_(i notin P)(r_i-3).

By (7.1), 6E_H<=R_H. Every missing c-set E in L gives a facet-complement v-witness, costing at most

    v(A)<= W-|E intersect P|-T_H+sum_(i in E minus P) w_i.

Indeed low labels have v_i<=r_i-1 and a_i<=r_i; high labels have a_i=r_i-t_i and v_i<=r_i+t_i+epsilon_i. In particular any missing c-set containing at least M low labels whose w-cost is at most half the total 2T_H+E_H gives

    12G <= 12(X+u+2-M)+R_H.                                  (7.2)

Here and below M is a guaranteed number of low labels, not necessarily their global maximum.

### Missing-face selection

There are two ways to obtain the required half-cost set.

* Suppose P is disjoint from B (all low-weight labels are structurally low). Choose S subset P of cardinality j=min(p,c-1), allowing S empty. Its link in L is acyclic with full lower skeleton by Section 2; let m=n-j and k=c-j. It has exactly binom(m-1,k-1) top k-faces, and degree at each remaining vertex at least binom(m-2,k-2) (zero lower bound if k=1). Thus a uniformly chosen missing k-set in this link contains any fixed vertex with probability at most binom(m-2,k-1)/binom(m-1,k)=k/(m-1). Such missing sets extend S to missing c-sets of L. If j>=c-s+1, then 2k<=m-1, and the expected w-cost outside P is at most half its total. Some extension therefore gives (7.2) with M=j. In the balanced range n>=2c+1 the condition on j always holds. In the unbalanced range n<=2c it holds whenever p>=c-s+1 because s>=3.
* For arbitrary P with p>=1, suppose p>=c-s+2. If p<=c, take a (c+1)-set C containing P and the c+1-p cheapest (by w) vertices outside P. Their cost is at most (c+1-p)/(n-p) of the total w-cost, at most half by the hypothesis. There is a missing c-subset of C by Section 1; it has at least p-1 low vertices and no greater w-cost. This gives (7.2) with M=p-1. If p>=c+1, choose C entirely inside P; then there is a missing E entirely inside P, giving the stronger exact bound G<=X+u+2-c without the R_H term.

These are structural selection statements, not numerical tests. They make it possible to use the original weighted inequalities while paying only a small fraction of the inner excess regularity for v_i>r_i.

### Minimum high weight u>=3

Use the notation of Section 6.1: u=3+w, X=3N+e-P0, P0<=2p, e>=(c+2)w>=5w, p<=s-3. Now R_H=e+w. If the first selection method applies, (7.2) yields

    29D-22G >= S+7(e-P0)-22w+22M-11(e+w)/6
             = S+(31e-143w)/6-7P0+22M,

where S=21n-29c-73. The excess term is nonnegative since e>=5w. Therefore all uses of the v-bound in Section 6.1 are unchanged: for p<=c-1, M=p and 22M-7P0>=8p, so S>=0 suffices; for p>=c, M=c-1 and S+22M-7P0>=7s+14c-53>0. If S<0, use exactly the cap-only argument of Section 6.1 (including its two integer exceptions and the six-vertex case), which never required v_i<=r_i.

The first selection method may fail only when n<=2c and p<=c-s. Put t=c-s>=0, so s<=c. For c>=4, Q=29N-44s>0. Using X>=3N-2p>=3N-2t gives cap slack

    29ND-22NG >= N(58c-45s-51)-2Qt
               =26s^2+101st-115s-51t+51.

For s>=4 this equals 26(s-4)^2+93(s-4)+7+(101s-51)t, which is positive. For s=3 we have p=0, and the original baseline N(58c-45s-51)>0 suffices. For c=3 the only unbalanced case is n=6,s=3; p=0 and the plane cap of Section 4 applies. This proves the claimed bounds throughout u>=3.

### Minimum high weight u=1 or 2

If p>=c+1 the exact v-bound from the second selection method gives the same proof as Section 6.2. Otherwise p<=c, put t=c-p>=0, so c>=t+1. Define X0=c+3s+2t-1. If u=1, X>=X0 and D0=X0-c+2=3s+2t+1. If u=2, with q>=1 small-weight high vertices, X>=X0+q-1 and D0=3s+2t+q. In either case

    R_H <= X-(D0+c-2) <= D-D0.

Indeed the removed vertex of minimum high weight has r_i<=2, so every high-weight excess remains in X; all other deviations from its stated minimum are nonnegative.

When p>=c-s+2, (7.2) is available with M=p-1. It gives

    12G <= 12(D+t+u+1)+(D-D0).

Whenever 22(t+u+1)<=7D0, this implies 22G<=29D, since 22/12<7. These are precisely the old v-sufficient inequalities for u=1 and u=2 in Section 6.2. Whenever they fail, that section used only the cap (with X>=X0 or X>=X0+q-1); its proof is unchanged. For the six-vertex geometry in the u=2,s=3 branch, keep the old 19/14 cap, which is independent of v.

When p<c-s+2, the second selection method is not needed. Here s<=c and t=c-p>=s-1. For s>=4, both 29t>=15s and 58t+7>=45s follow directly, hence Q>=0. The cap slack at X0, factorized in (6.4), is nonnegative; X>=X0 suffices for either u. For s=3,c>=4, the same argument works if t>=3. If t=2, Q>=0 and the first factorized term is -60, while the second is 252(c-3)>=252, also sufficient. Finally c=3,s=3 requires p=1 in this selection-failure branch. Then X>=15 and the plane cap 5G<=6X+5, D>=X-1 directly gives 14G<=19D.

This completes all cases of the stronger theorem (7.1). Sharpness follows from the same existing cubic-label examples, which satisfy (7.1) with equality at the inner labels. The actual equality geometry asserted in Section 4 remains scoped to its r_i>=3, v_i<=r_i hypotheses; no full equality classification for the expanded label class is needed or claimed.

## 8. Recursive closure: two simultaneous static invariants

The tradeoff of Section 7 is in fact inductively stable, with a second
invariant. This resolves the recursive-composition loophole for the whole
class generated by these outer complexes and disjoint sums/products.

**Theorem.** Suppose each inner nonzero proper monomial ideal satisfies
```
v_i <= 2 r_i - 2,
6(a_i+v_i) <= 13 r_i - 3.                         (8.1)
```
Allow any positive regularities and arbitrary heterogeneous labels. Then
the composed ideal A of Sections 1–7 satisfies both (8.1), with the
stronger first estimate
```
v(A) <= 2 reg(A)-2-u,
```
where u is the minimum r_i at an original structurally high vertex. The
two invariants are also preserved under finite disjoint sums and products.
Consequently any finite recursive tree of these operations starting from
(8.1)-labels again satisfies (8.1). All monomial labels with v_i<=r_i
are admissible leaves, by the r_i=1,2 facts of Section 6. The previously
constructed large composite labels are also admissible. Applying Section 7 to each outer-composition node and the direct
sum/product bounds in Section 8.5, then A25's compatible-path theorem,
shows that no finite recursive nesting of these operations from
v_i<=r_i leaves can improve the sharp rank-chain constants. More general
(8.1)-leaves are allowed as well if they satisfy the relevant scalar
bound themselves when used directly as rank labels.

### 8.1. The v-invariant

Write B,h,u,W,c as in Sections 2–3. Every facet of H contains at
least h-c>=3 vertices of B because its complement has c vertices. For
any missing c-set E in L, use the facet-complement v-witness:
```
v(A) <= sum_{i notin E} a_i + sum_{i in E} v_i
     <= W + sum_{i in E} r_i - 2c
     <= 2W-3u-2c
     <= 2 reg(A)-2-u.
```
The last inequality is the weighted Hochster lower bound
reg(A)>=W-u-c+1. No averaging or minimum weight restriction is needed.

### 8.2. Large codimension with u>=3

Assume c>=7 and u>=3. Let j in B have weight u. The induced high
core L[B] from Section 2 contains a top c-face F avoiding j.
Indeed, otherwise all its binom(h-1,c-1) top faces would be
exactly the c-sets containing j, contradicting the inherited
forbidden condition on any (c+1)-set through j. The (c+1)-set
F union {j} has at least two missing c-subsets, so choose one
E=F-i+j. Here i is in B and r_i>=u.

Use F to bound a(A) by sum of a_i on its complement, and E
for the facet-complement v-witness. At indices in F intersect E,
the sum of the two costs contributes v_i<=2r_i-2;
at i=F\E it contributes a_i<=r_i; at j=E\F it contributes
a_j+v_j<=(13r_j-3)/6; elsewhere the contribution is 2a_i<=2r_i.
Therefore
```
6(a(A)+v(A)) <= 12W-12(c-1)-6r_i+r_j-3.
```
Subtracting from 13(W-u-c+1)-3 yields
```
W+6r_i-r_j-13u-c+1 >= W-8u-c+1
                     >= (h-8)u-c+1
                     >= 2c-14 >= 0.
```
Here h>=c+3. This establishes the tradeoff in this entire range.

### 8.3. Averaging over the high core

For the remaining ranges, independently average the alpha bound over
all top c-faces F of L[B], and the v-witness over all missing c-sets E
of L[B]. Let mu_i and p_i be their inclusion probabilities, for i in
B. The acyclic face count and minimum degree in this induced complex give
```
sum_B mu_i = sum_B p_i = c,
(c-1)/(h-1) <= mu_i <= 1,
p_i = c(1-mu_i)/(h-c) <= c/(h-1).
```
The expression for p_i follows because all c-sets through i number
binom(h-1,c-1), which is precisely the total top-face count. For
indices outside B both witness costs use a_i. Thus
```
a(A)+v(A) <= 2 sum_{i notin B} a_i
               + sum_{i in B} [(2-mu_i-p_i)a_i+p_i v_i].
```
For a core vertex abbreviate mu=mu_i,p=p_i and put
```
L_i = 13r_i - 6[(2-mu-p)a_i+p v_i].
```
It suffices to show sum_B L_i>=13u+13c-10, since outside B
the slack 13r_i-12a_i is nonnegative, and reg(A)>=W-u-c+1.

We record two pointwise consequences of (8.1) for r_i>=3.
If 2-mu-2p>=0, use a_i<=r_i and the sum tradeoff to obtain
```
L_i >= (1+6mu-p)r_i+3p.                       (8.2)
```
If 2-mu-2p<0, use v_i<=2r_i-2 and the sum tradeoff (the
coefficient 2-mu-p is nonnegative) to obtain
```
L_i >= (11+mu-11p)r_i-18+9mu+21p.             (8.3)
```
The second constant is >=3p in its branch, because their difference
is -9(2-mu-2p)>0. Both coefficients of r_i are nonnegative.

If u>=3 and h>=2c, we have p<=1-mu and (8.2) applies
everywhere. Summing yields
```
sum_B L_i >= (h+5c)u+3c >= 13u+13c-10.
```
The last difference is (h+5c-13)u-10c+10>=8c-20>=0.

If u>=3 and h<2c, the c>=7 case was already settled in
Section 8.2. The remaining possibilities are c=4,5,6 and
c+3<=h<2c. For both (8.2) and (8.3) a uniform coefficient
lower bound is
```
k = min(1+(5c-6)/(h-1), 11-(10c+1)/(h-1)).
```
In the six integer cases (c,h)=(4,7),(5,8),(5,9),(6,9),(6,10),(6,11),
direct integer comparison gives hk>=13+(10c-10)/3.
Therefore sum_B L_i>=hku+3c>=13u+13c-10.
There are no unbalanced c=3 cases since h>=c+3.

### 8.4. The small minimum weights

For r_i=1 the ideal is generated by variables, so a_i=1,v_i=0
and L_i=1+6mu+6p. For r_i=2, Section 6 gives a_i<=2,v_i<=1,
and L_i>=2+12mu+6p. For r_i>=3, (8.2) yields L_i>=3+18mu,
while (8.3) yields L_i>=15+12mu-12p.

If u=1, every one of these four bounds is at least
1+6mu+6p. For the third, use 2+12mu-6p>=0 from the
probability bounds and c>=3. For the fourth,
14+6mu-18p>=14-(12c+6)/(h-1)>0 because h>=c+3.
Thus sum_B L_i>=h+12c>=13c+3, exactly the required bound.

If u=2, no core vertex has r_i=1. The r_i=2 estimate is a
linear function of mu, because p=c(1-mu)/(h-c). Its minimum on
[(c-1)/(h-1),1] is the smaller of 14 and
2+(18c-12)/(h-1). The r_i>=3 estimates are at least
3+18(c-1)/(h-1) and 15-12/(h-1), respectively.
Each of these four numbers multiplied by h is >=13c+16.
For the first and fourth, use h>=c+3>=6 and
12h/(h-1)<=15. For the second and third, if c>=4, dropping
h/(h-1)>1 gives respectively 20c-6 and 21c-9, both
>=13c+16. For c=3,h>=7 the same estimates suffice; at
c=3,h=6 direct substitution gives 312/5 and 306/5, both >=55.
Consequently sum_B L_i>=13c+16, as required.
This completes the proof of (8.1) for every possible u.

### 8.5. Disjoint sums, products, and rank labels

For nonzero proper monomial ideals on disjoint variables, the exact
static formulas are
```
r(sum_i P_i)=1+sum_i(r_i-1), a(sum_i P_i)=min_i a_i,
v(sum_i P_i)=sum_i v_i;
r(product_i P_i)=sum_i r_i, a(product_i P_i)=sum_i a_i,
v(product_i P_i)=min_i(v_i+sum_{j!=i} a_j).
```
Regularity follows from tensor resolutions of the quotient for sums
and of the ideals for products. The v-formulas follow by the prime
colon criterion: for sums the colon is the sum of the factor colons
and must have all factors proper prime; for products it is the product
of the factor colons and exactly one must be proper prime (all others
are unit ideals). Minimal degrees give the displayed formulas.

For the sum choose j attaining minimum a_i and apply the sum
tradeoff to j, then use v_i<=2(r_i-1) on the other indices:
```
6(a+v) <= 13r_j-3+12 sum_{i!=j}(r_i-1) <= 13r-3.
```
For the product use any j in the minimum and a_i<=r_i:
```
6(a+v) <= 13r_j-3+12 sum_{i!=j} r_i <= 13r-3.
```
The v<=2r-2 invariant follows immediately from the same formulas.
Thus the recursive statement follows by induction.

The scalar bound itself holds for direct sums and products of at least
two (8.1)-labels, with the smaller universal constant 5/4.
For a sum, set a=min a_i and r=1+sum(r_i-1).
If a>=2, then r+1>=2a and g+2<=2a+1, giving (g+2)/(r+1)<=5/4.
If a=1 and r>=2, then g+2<=3<=r+1; if r=1, v=0.

For a product of t>=2 factors, average the t candidates in the exact
v-formula and use the sum tradeoff:
```
v <= (1/t) sum_i v_i + (1-1/t) sum_i a_i
  <= (13/(6t))r - 1/2 + (1-2/t) sum_i a_i
  <= (1+1/(6t))r - 1/2.
```
Thus g+2<=v+2<=(13/12)r+3/2<=(5/4)(r+1), since r>=2.
For an admissible leaf with v<=r, the same scalar bound follows
from g+2<=r+2 for r>=3 and the small-regularity facts of Section 6.
Consequently by induction every label in the recursive closure from
v<=r leaves satisfies the sharp characteristic-appropriate scalar
bound (29/22 or 19/14). For arbitrary (8.1)-leaves, impose that bound
on any leaves used directly as rank labels. The constants remain
sharp, with the existing A52 and A55 examples.

[Lean](../sims/RankOuterRecursive10.lean) checks eighteen new
arithmetic declarations including both pointwise slack branches,
the adjacent-face and v-invariant estimates, the six unbalanced
cases and all small-minimum budgets. All kernel-check with standard
axioms only. This is author-level mathematics, not an independent
review or externally established priority claim.

## Reproducibility

[RankOuter10.lean](../sims/RankOuter10.lean) checks eight named general arithmetic declarations under Lean 4.36.0-rc2: the Pascal degree squeeze, core-size contradiction, high-weight excess inequality, both c>=4 numerical cases, both c=3 cases, and comparison of the two ratios. All pass, with only propext, Quot.sound and (in the degree squeeze) Classical.choice. [RankOuterLow10.lean](../sims/RankOuterLow10.lean) adds sixteen general arithmetic declarations for Section 6 (including the polynomial factorizations, low-weight coefficient tradeoff, and all integer exceptions), also kernel-checked with only standard axioms. [RankOuterTradeoff10.lean](../sims/RankOuterTradeoff10.lean) adds thirteen kernel-checked declarations for the half-cost selection arithmetic, excess regularity absorption, and cap-only fallback cases in Section 7. [RankOuterRecursive10.lean](../sims/RankOuterRecursive10.lean) adds eighteen kernel-checked declarations for the simultaneous recursive invariants, both weighted slack branches, low minimum cases and direct sum/product scalar estimates. Homological, incidence and substitution arguments are analytic, not claimed end-to-end formalized. The A52 and A55 equality constructions are earlier author-level results, cited precisely above. Independent nonauthor review and scoped external priority remain pending.
