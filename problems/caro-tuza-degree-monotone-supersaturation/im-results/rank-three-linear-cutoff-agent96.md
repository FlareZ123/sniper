# Rank-three linear cutoff: M >= 3k+9

Agent 96, 2026-12-14. New author-level companion to the verified Caro–Tuza §6(2) original; independent ACCEPT of A141's frozen general cutoff in §6 below. No new original-problem count. The rank-three theorem is analytic, with nine strict Lean scalar checks.

## 1. Statement

Let n=3M+u, 0<=u<=2, k>=2, and M>=3k+9. The canonical distinct positive part sizes a_1<a_2<a_3 are M plus offsets (-1,0,1), (-1,0,2), (-1,1,2), respectively for u=0,1,2. Put f=(n²-sum a_i²)/2 and C_i=prod_{j!=i} a_j. Among all simple graphs with n vertices and f+k edges, let P count unoriented simple weakly degree-monotone four-vertex paths, and R count edges whose original endpoint degrees are equal. Then
- min P = min(P subject to R=0) = k C_1, and min R=0;
- every P minimizer is the canonical complete tripartite graph with k added edges in its smallest part, whose addition graph has neither an equal-internal-degree edge nor a weakly degree-monotone simple three-vertex path. Conversely every such graph attains equality.

A141's threshold at r=3 was M>=473k. The present bound is linear with leading coefficient 3, not asserted to be sharp. It does not change A141's first-excess or higher-rank claims.

The upper bound is the k-edge star in the first part (fits since M-1>=k+1). Its center and leaves have distinct internal degrees and no monotone three-vertex path. Original degree bands are strict between colors; every counted P4 doubles the first color exactly once and has one vertex in each other color. Thus P=k C_1 and R=0. In what follows G is any graph with P<=k C_1.

## 2. Elementary neighborhood stability

Write e=e(G), and t for the minimum number of internal edges in a three-part partition (allow empty parts). Write K_4(G) for the number of four-cliques. We prove
    24 K_4(G) >= 2 e (e+t-n²/3).                        (1)

For any graph H with h>0 vertices, e_H edges, T_H triangles and minimum two-part internal count t_H, the cut N(v), V(H) minus N(v) gives t_H <= e_H+2 e(H[N(v)])-sum_{w in N(v)} d_H(w). Sum over v, then apply Cauchy–Schwarz:
    6 T_H >= h(t_H-e_H)+sum_v d_H(v)²
           >= h(t_H+e_H-h²/4),
where the last comparison is (2e_H-h²/2)²/h>=0. For an empty neighborhood the corresponding multiplied bound is zero.

In G put B_v=N(v), A_v=V(G) minus B_v and d_v=|B_v|. Partitioning B_v optimally into two parts shows t_2(G[B_v])>=t-e(G[A_v]). The previous triangle inequality gives
    6 K_4(v) >= d_v(t+e(G[B_v])-e(G[A_v])-d_v²/4).
Here K_4(v) counts cliques through v. Use e(B_v)-e(A_v)=e-sum_{w in A_v}d_w, sum over v, and use the symmetry of ordered nonneighbor pairs (including self-pairs): 2 d_v d_w<=d_v²+d_w² implies
    sum_v sum_{w in A_v} d_v d_w <= sum_v (n-d_v)d_v².
Consequently 24K_4 >= 2e(e+t)-sum_v (n d_v²-3d_v³/4). Since n d-3d²/4<=n²/3 by the square (3d-2n)²>=0, (1) follows.

Every four-clique supplies at least one path by sorting original degrees, so K_4<=P. Write K=sum (a_i-M)²=2,5,6 by residue; C_1=M²+M, M²+2M, M²+3M+2 respectively. Then n²/3-e=(K-u²/3)/2-k<=7/3-k. Moreover e>=3M²+1, 3M²+2M, 3M²+4M+1 respectively (k>=2), giving 12 C_1/e < 4+20/(3M) in all cases. Thus
    t <= 12P/e+n²/3-e < 3k + 20k/(3M)+7/3 < 3k+5.
In particular t<=3k+4. This replaces the much larger general-r stability bound.

## 3. Exact surplus exclusion by counting missing cross edges

Choose a t-minimizing partition and sort its sizes A_i=M+x_i, where x<=y<=z and x+y+z=u. Let m be its number of missing cross edges and L=(x²+y²+z²-K)/2. Exact edge counting gives t=k+m+L. L is integral, L>=-2 (minimum sum of squares with sum u), and L<=2k+4, so all A_i>0 since x²+y²+z²<=4k+14<M². Put D=A_3=M+z.

For an internal edge in color i, choose one vertex of each other color. The resulting 2-1-1 vertex set is a four-clique unless a cross edge is missing. All such candidates are distinct. A missing edge between colors i,j destroys at most d_in(v_i) A_l + d_in(v_j) A_l + t_l candidates, where l is the third color and t_l its internal edge count. This is at most D(t_i+t_j+t_l)=Dt. Hence
    P >= K_4 >= t (A_1 A_2-mD).                         (2)
Unlike charging all deletion-touched singletons, the charge here is exactly to candidate cliques.

Suppose d=t-k>=2; then 2<=d<=2k+4<M, m=d-L. The following exact lower bounds hold, even if sizes repeat:
    A_1 A_2-mD >= M²-(d+1)M-d          (u=0),
                  M²-(d+2)M-(d+2)     (u=1),
                  M²-(d+1)M-2(d+1)    (u=2).           (3)

To prove (3), eliminate xy via xy=z²-uz+(u²-K)/2-L. The expression is
    V(z,L)=M²+(u-z-d+L)M+z²-(u+d)z+L(z-1)+(u²-K)/2.
For fixed z it increases with L (coefficient M+z-1>0). The minimum L for fixed z is attained by the two balanced integers with sum u-z (they are <=z because z>=ceil(u/3)). Denote this value L_min(z). The increment ell=L_min(z+1)-L_min(z) equals (3z+2-u)/2 if u-z is even and (3z+1-u)/2 otherwise. For z>=1 it is >=2 except u=2,z=1. The difference
    V(z+1,L+ell)-V(z,L)
      = (ell-1)M+2z+1-u-d+L+ell z
is strictly positive for ell>=2, z>=1, L>=-2 and M>=d (lower bound 4z-u-1>0). The exceptional first step at u=0,z=0 or u=2,z=1 has difference -d, hence decreases. The global minima therefore occur respectively at offsets (-1,0,1), (0,0,1), (0,0,2). Substitution gives (3). Minimizing over all balanced offsets is valid even if some are not feasible with m>=0; it only weakens the lower bound.

In (2) compare (k+d) times each right-hand side of (3) against k C_1. After division by d the difference is M²-b_u M-c_u, where
    b_0=k+d+1+2k/d,     c_0=k+d;
    b_1=k+d+2+4k/d,     c_1=k+d+2+2k/d;
    b_2=k+d+1+4k/d,     c_2=2k+2d+2+4k/d.
On 2<=d<=2k+4, (d-2)(2k+4-d)>=0 implies d(2k+6-d)>=4k+8 and d(2k+5-d)>=2k+4. Thus b_0<b_1<3k+8, c_0<=3k+4, c_1<3k+7, b_2<3k+7, c_2<6k+12. With M>=3k+9, all three differences are strictly positive: for u=0,1 use M²-b_u M>M>c_u; for u=2 use M²-b_2 M>2M>c_2. This contradicts P<=k C_1. We conclude t<=k+1.

## 4. Duplicate exclusion and exact degree confinement

Now L<=1 and m<=3. The possible sorted integer offsets with sum u and square sum <=K+2 are exactly:
    u=0: (-1,0,1), (0,0,0);
    u=1: (-1,0,2), (-1,1,1), (0,0,1);
    u=2: (-1,1,2), (0,0,2), (0,1,1).
Indeed the square bounds force offsets in [-2,2]; an offset -2 needs the other two to have sum at least 2,3,4, which violates the corresponding bounds. Then enumeration in [-1,2] gives this list. Thus each A_i>=M-1 and the total negative offset is at most one.

Let U_i count vertices untouched by either additions or deletions. Individual deficits obey U_i>=A_i-2t_i-m>=M-2k-6>=k+3. Global deficit sum_i (M-U_i)_+<=1+2(t+m)<=2k+9. By capping U_i at M and multiplying (the product of three 1-d_i is at least 1-sum d_i for nonnegative d_i with sum<=1),
    prod U_i >= M²(M-2k-9) >= k M².
If two colors i,j have equal sizes, choose two untouched vertices in i, one in j, one in the third color. In nondecreasing degree-label order put the tied block i,j,i, with the remaining vertex before or after as appropriate. All consecutive edges are cross and present. Distinct vertex sets give distinct paths. Their number is at least (U_i-1)/2 times prod U_i >=2k M²>k(M+1)(M+2), impossible.

The offsets must therefore be canonical; L=0, t=k+m and m<=1. The global deficit improves to 2k+5, so prod U_i >=(k+4)M²>k C_1.

For a vertex v in color i, its label z(v)=n-M-d_G(v) equals x_i-d_in(v)+d_del(v). Untouched labels are the canonical x_i. If z(v)<=x_(i-1) or >=x_(i+1) (omit unavailable bounds), choose one untouched vertex of each color and insert v in sorted label order, before the previous color at equality or after the next at equality. Its own color is not adjacent to it, and every required cross edge exists. The vertex v is touched, so distinct choices give distinct paths, at least prod U_i>k C_1, contradiction. Thus strict confinement holds.

## 5. Weighted clique count eliminates every defect

Let E count internal equal-original-degree edges. Weight each internal edge by 1+[endpoints have equal degree]; w_i is the total weight in color i, w=t+E, W=w_2+w_3. A four-clique arising from an internal edge with equal endpoints supplies at least two distinct unoriented monotone paths: sort labels and exchange the two tied endpoints. A transposition of two vertices in a four-vertex path is not reversal. No candidate four-vertex set is counted for two distinct doubled edges. The same missing-edge charge as (2), with weighted internal incidences, bounds the loss by wmD, where now D=a_3. Therefore
    P >= sum_i w_i C_i -wmD >= w C_1-(wm+3W)D.         (4)

For each later color i, let g_i=a_i-a_(i-1) be its gap, either 1 or 2, and g_2+g_3<=3. Confinement implies d_in(v)<=d_del(v)+g_i-1. An internal-edge endpoint there that is deletion-free must have d_in=1; two such endpoints give an equal edge. Hence each strict internal edge in a later color has a deletion-touched endpoint. At such a vertex d_in<=g_i d_del. Each missing cross edge has endpoints in different colors, so summing g_i d_del over later colors charges at most 3 per deletion. Consequently W<=3m+2E.

Since w=k+m+E and m is 0 or 1,
    wm+3W <= (k+10)(m+E).
For m=0 use 6E; for m=1 use k+10+7E. In (4) this gives
    P >= k C_1+(m+E)[C_1-(k+10)D].
The bracket is strictly positive because C_1/D=a_2>=M>=3k+9>k+10. Thus m=E=0 and t=k; W<=0 puts all internal edges in the smallest color. There are exactly k C_1 paths with one internal edge and one singleton of each other color. The degree bands are strict, so every other path contains a contiguous internal weakly monotone P3; any such P3 extends by one vertex of a later color. This establishes both directions of equality and R=0, proving the theorem.

## 6. Independent review of A141

**ACCEPT** the exact frozen general-r manuscript improved-defect-cutoff-agent141.md, blob ada0243f6eb015d298b70f63b43a1eeb77229133. I independently reconstructed the following, rather than assuming the new rank-three argument verifies it.

- The canonical smoothing drops the half-square loss by >=2 per two l1 edits, so L is nonnegative, cannot equal one, and controls the l1 distance. The exact stronger stability inequality (2) in Balogh–Bushaw–Collares Neto–Liu–Morris–Sharifzadeh, [arXiv:1406.6961v2](https://arxiv.org/abs/1406.6961), §2, has c(r)=2(r+1)^(r-1)r^(r-1)/r!, and the minimum internal partition is t-far in their strict-deletion definition. Clique-to-path sorting is injective on clique vertex sets. The source's indexed PDF text confirms the formula; screenshot retrieval failed. Its graph hypothesis and coefficient agree.
- The budget gives t<=T, m<=3T/2, sum x_i²<=3T. Global untouched deficit <=sqrt(3rT)+5T<=6T. Capping factors at M, product>=M^r(1-6T/M), so M>=8T suffices for both duplicate-size alternation and one-vertex insertion, including tie order and the necessity that the inserted vertex is touched.
- For a good internal edge, all deletion-free singleton colors are correctly ordered by confinement. For a bad edge only its successor needs to be addition-free. The weighted number of bad edges is <=2m: a strict bad edge has a bad endpoint and a tied bad edge has two; bad endpoint addition degree is strictly less than deletion degree. Telescoping the product loss gives 2m(t+E)+2t W_bad<=8mt. In later colors at L=0 every strict internal edge has a deletion-touched endpoint, each with addition degree <=deletion degree+1, so W<=4m+2E; if L>=2, W<=2t<=Lt. The combined three-defect coefficient is (8t+4r)m+(r+2)tL+2rE<=hT(m+L+E). Bernoulli and T>=2r³ give C_1/D^(r-2)>M-2T. Both thresholds and strict equality follow.
- At k=1 the bound forces s<=1, hence L=0 and exactly the listed one-edge or two-edge/one-deletion shapes. The single edge must be in color 1 or the post-gap color g. A meeting pair has unchanged center (otherwise ties a leaf), hence center in color 1; star leaf-to-successor loss is D_12, a missing edge between consecutive later deletion-only colors loses twice the remaining product, and other missing adjacencies lose nothing. A disjoint pair must have one endpoint of each edge on the unique deletion, and strict confinement places the pairs in colors 1,g. Both-edge paths omit one other color and avoid the deletion, and exactly the one-edge correction [g=2]D_1g is required. The gap-case comparison uses C_1-C_g>=(2)D_1g and the sum of star-loss ratio and both-edge ratios <2 when M>3r; the consecutive case forces a leaf-to-last deletion and loss [r=2]. The r=2 empty-product conventions and all path reversal/tie counts check.

I replayed the exact Lean source DefectCutoff141.lean, blob 71b6e75aa9f3aee258a76091637a302863bceb1f, on the supplied Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), with --error=hasSorry -DwarningAsError=true. All six declarations checked, with only propext, Classical.choice and Quot.sound (two declarations omit Classical.choice). This is an independent mathematical ACCEPT, not an end-to-end formalization or a second external-priority decision.

## 7. Formal scope and next question

[RankThree96.lean](../formal/RankThree96.lean), exact blob 5de5b5c69806361cd4652c23a7bc30addd97c097, passes the same strict Lean command. Nine checked scalar declarations cover the cubic stability bound, per-deletion weighted charge, fixed-offset monotonicity and exceptional steps, endpoint inequalities, all three surplus exclusion polynomials, defect charge and untouched product. All depend only on the standard Lean axioms propext, Classical.choice and Quot.sound. The graph incidence, offset enumeration, confinement and equality arguments are analytic; no full graph formalization claimed.

The next substantial problem is the sharp rank-three cutoff, especially k=2 at M<15, or reducing the leading coefficient below 3 by excluding the large-cut branch of (1). The theorem and the A141 review do not certify a new original count. Independent review of the new theorem and scoped priority remain pending.
