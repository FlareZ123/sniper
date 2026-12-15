# Agent 15: global three-leaf reconstruction from expected bonsai sizes

December 15, 2026. **Author-level all-order partial theorem for Conjecture 6.9**, Lillo–Rosas, [arXiv:2612.18870v1](https://arxiv.org/abs/2612.18870). This is the weaker expected-size invariant itself, not just the full record function (Conjecture 6.8).

**Theorem.** Every rooted tree with at most three leaves is determined by its expected number E_m of bonsai components of each size m, among all rooted trees.

Proof: order and leaf count are determined as in [Agent80](stemmed-and-threshold-agent80.md) and [Agent139](fringe-profile-caterpillar-agent139.md):

    n=sum m E_m,  n(n-1)E_(n-1)=L+(n-1)1_(root unary),  n>=2,

where L is the number of leaves. The ranges for unary and nonunary roots are disjoint. The cases L<=2 are established by Agent80 (one leaf gives a path). It suffices to compare two distinct trees of equal order n with exactly three leaves. We prove the claim analytically for n>=21, then complete n<=20 by a finite exact integer calculation.

## 1. Antichain formula and the first coefficient

For a rooted tree T write

    A_T(y,z)=sum_(U antichain) y^|U| z^(sum_(v in U)|T_v|).

Then A_T=y z^n+prod A_child. Each A_T is irreducible in Q[y,z], since its reverse in z is monic and Eisenstein at y. Unique factorization of A_T-y z^n and induction recover the tree; the product recovers a forest. See Agent80, Theorem 2.

For a vertex v of depth d (root depth 1) and fringe size N, let a_(b,h) be the number of antichains of proper descendants of v with b vertices and total fringe size h. Its contribution to E_m, m=N-h, is

    sum_b a_(b,h) b! / [(m+d-1)(m+d)...(m+d+b-1)].

Indeed, conditional on label x of v, the d-1 ancestors and m-1 other vertices of its component must have labels below x, while the b first omitted descendants must have labels above x. The remaining labels are unrestricted. Integrating x^(d+m-2)(1-x)^b gives the displayed beta integral. In particular a complete fringe of size m contributes 1/(m+d-1).

There are just two branching skeletons for exactly three leaves: a top stem of s>=1 vertices ending at a ternary branch with three arms a,b,c; or a top stem ending at a binary branch with a side arm a and a lower binary fork of stem q>=1 and arms b,c. All arms have positive lengths, measured in vertices. For a spider put q=0. Set

    K=b+c, L=K+q, B=a+L, n=s+B.
    S_j=z+...+z^j, P_j=1+y S_j, w=1-z+yz.

The full antichain polynomial has the uniform formula

    A_T=P_a[P_b P_c+P_L-P_K] + y(S_n-S_B).

For q=0 the lower bracket is just P_b P_c. For a fork, P_L-P_K accounts for the lower stem vertices as single antichain elements; the bracket adds its two arms. The last term accounts for the top stem.

Using (1-z)P_j=w-y z^(j+1), expansion gives

    (1-z)^3 A_T = w^3 - y w^2 D_T + y^2 w G_T - y(1-z)^2 z^(n+1),

where

    D_T=z^(a+1)+z^(b+1)+z^(c+1)-z^(K+1)+z^(L+1)-z^(B+1),
    G_T=z^(L+2)+z^(a+b+2)+z^(a+c+2)-z^(a+K+2)-z^(B+2).

(The formulas hold also when q=0; terms with coincident exponents are combined.) Every coefficient of D_T is between -1 and 3, since b,c<L or <=K<L and B is strictly larger than all proper branch sizes; in the spider case the K and L terms cancel. Every coefficient of G_T is between -2 and 3. Hence differences have absolute bounds 4 and 5 respectively.

For distinct equal-order T,T', let h be the first z-degree where A_T differs. Equivalently h is the smaller of the first differing degrees of D and G, because w has constant term one and the two terms have different y degrees. The first coefficient is

    [z^h](A_T-A_T') = -d y + e y^2,
    |d|<=4, |e|<=5, (d,e) != (0,0).

At m=n-h the contribution difference from components rooted at the root is consequently

    J = [-d+2e/(m+2)]/[m(m+1)].                     (1)

This is nonzero whenever d=0 or m>=9. When d!=0 and m>=9, the absolute value of the second term in the bracket is at most 10/11, whereas |d|>=1.

For later comparisons, if n<=2m and m>=9, then |J|<1/n, since 4+10/(m+2)<(m+1)/2. If n<=2m+1 and m>=10, then |J|<1/n by 4+10/(m+2)<m(m+1)/(2m+1). If d=0, n<=4m, m>=5, then |J|<1/n since 40<(m+1)(m+2).

## 2. Different top stem lengths

Let s0 be the shorter stem, B0=n-s0. At degree B0 in the full antichain polynomial the shorter-stem tree has coefficient y^r (r=2 or 3, its top branching degree), while the longer-stem tree has coefficient y: its child forest has smaller order, and its stem term is present. Thus h<=B0.

Set k=min(h,s0), m=n-k. Since h<=B0, m>=n/2. For all roots on the common top stem (depth j<=s0), the proper antichain polynomials differ in the same first degree h as the full root polynomial; only identical initial unary-root monomials were removed. The missing-size offset at depth j is j-1. Thus at k<=h, the only possible discrepancy among those roots is (1) at j=1, if k=h.

If k<s0 there are no other possible component roots, since their fringes are smaller than m. If k=s0, the longer stem has one additional vertex with full fringe size m, while the shorter-stem branching vertex has at least two children and each child has size <m. The discrepancy at that additional vertex is +/-1/n. All other fringes are smaller than m.

If k=h<s0, (1) is nonzero. If k=s0<h, the extra full-fringe term is nonzero. If tied, its magnitude strictly exceeds |J| because n<=2m and m>=11 for n>=21. In all cases E_m differs.

## 3. Equal top stem lengths: cancel common children

Suppose now s=s'. Cancel matching top child tree types with multiplicity. For components rooted within a cancelled child, their contributions agree because their depth offsets are equal. For the root antichain difference, multiplying by the common child antichain factors (constant term one) does not change the first discrepancy degree or coefficient.

The two remaining nonempty child forests have the same order W and leaf count L'<=3, and no common tree type. Their antichain products are distinct by the complete antichain invariant. Hence h<=W. Let M be the largest child order occurring in either remaining forest. Since each has at most three leaves, it has at most three components, so W<=3M.

For m>M, no remaining child contributes. At m=M each order-M child gives exactly one full-fringe contribution 1/(s+M). Also, the difference of the linear-in-y coefficients of the full antichain polynomials is supported in degrees <=M: the identical top stem and cancelled children contribute identical fringe multisets. The formula in Section 1 implies that this linear difference is - (D_T-D_T')/(1-z). Therefore if d!=0 at the first discrepancy degree h, necessarily h<=M+1.

Among roots on the common top stem, no nonroot difference can occur for missing size k<=h, for the same shift argument as in Section 2.

### 3.1 Different multiplicities of the maximum order M

Take k=min(h,n-M), m=n-k. Then m>=M and m>=n-W, so n<=4m. If h<n-M, the only discrepancy is J. If d!=0, h<=M+1<=m, so n<=2m and m>=11; if d=0, J is nonzero directly. If n-M<h, only the nonzero maximum-child multiplicity difference times 1/(s+M) contributes.

If h=n-M, both contributions can occur. For d!=0 we have n=h+m<=2m+1 and m>=10; for d=0 we have n<=4m and m>=6. In both cases the corresponding bound in Section 1 gives |J|<1/n<=1/(s+M). Thus cancellation is impossible.

### 3.2 Equal multiplicities at maximum order M

Every top child of an original three-leaf tree has at most two leaves: the top branching vertex has at least two children. So every child is a path or a two-leaf fork. Since there are no common child types, matched maximum sizes cannot both be paths. At least one is a fork, and the common maximum-size multiplicity must be one: if it were two, each forest has at most three leaves, and would need to contain a path of size M on both sides (a second fork would already require four leaves), contrary to cancellation.

There are two cases.

**(a) Both maximum children are forks.** There cannot be any other residual child: the only possibility would be a single path on each side, whose equal lengths follow from the common total W and maximum size M, hence they would have been cancelled. Thus W=M and we compare two distinct two-leaf forks of size M, with stem lengths q,q' and terminal arm lengths b,c and b',c'. Put p=n-M>=1. The root antichain first discrepancy is exactly that of the two fork antichain polynomials, as common factors have constant term one.

If q=q', the arm totals K=M-q are equal. Let t be the smallest unmatched arm length; the first fork antichain discrepancy is at h=t+1, because the two path factors agree through degree t, and the stem fringe terms coincide. (Two equal-sum two-element arm multisets having an element in common are identical, so here t is the smallest of all four arms.) The largest arm length is K-t. Contributions from arm roots cannot differ before missing size n-(K-t)=p+q+t>h. Contributions from lower-stem roots have the same antichain discrepancy shifted by at least p, hence also cannot differ at h. Since n>=p+q+2t>=2(t+1), m=n-h>=n/2, and J is nonzero.

If q!=q', put q0=min(q,q'), B0=M-q0. The fork antichain polynomials differ by degree B0 at latest, since the shorter lower stem gives y^2 there and the longer gives y. Set k=min(h,p+q0), m=n-k. Since h<=B0 and n=p+q0+B0, m>=n/2. At common lower-stem roots the first local discrepancy is again shifted by at least p, so no difference at k<=h. At k=p+q0 there is one extra full-fringe root on the longer lower stem, contributing +/-1/(s+M) (its depth is s+q0+1 and its size M-q0); neither arm of the shorter fork can have that size. If tied with J, this extra term dominates |J|<1/n. The other cases give J alone or the extra term alone, both nonzero.

**(b) One maximum child is a path, the other a fork.** The residual leaf count must be three: with two leaves the path side would require another positive-length path, while the fork side has no additional child, contradicting equal total orders. Thus no original child was cancelled. Write w0=W-M, so 1<=w0<M. On the path side the other two leaves belong either to two paths or to a smaller two-leaf fork, of total size w0; on the fork side the other child is a path of length w0. Let b,c denote the two terminal arms on the path side, K=b+c<=w0, and b',c' those in the maximum fork on the other side, K'=b'+c'<M.

For any two-leaf forest of size v, either two paths or a stemmed fork, its antichain product is P_v+D_(b,c), where

    D_(b,c)=P_b P_c-P_(b+c)= y(1-z+yz) S_b S_c/z.

This follows from S_b+S_c-S_(b+c)=(1-z)S_b S_c/z. Thus the difference of the top child-forest antichain products (path side minus fork side) is

    P_M D_(b,c) - P_(w0) D_(b',c').

The two P factors agree through degree w0. Each D starts with y z. If the unordered arm pairs differ, the smallest unmatched length t is at most max(b,c)<=w0-1, and D first differs in degree t+1: use S_b S_c=z^2(1-z^b)(1-z^c)/(1-z)^2. Therefore h<=w0. Since the largest child is M, nonroot child contributions cannot occur until missing size n-M=s+w0>h. Here m=n-h>=s+M>w0>=h, so m>=n/2, and J is nonzero.

If the arm pairs agree, the difference is (P_M-P_(w0))D_(b,c), whose first coefficient is y^2 at h=w0+2. For missing sizes before n-M, no child contributes; at n-M each side has one maximum-order child, giving equal contributions. If s>=2, h<=n-M and the root discrepancy J=2/[m(m+1)(m+2)] is nonzero with no child discrepancy.

It remains s=1 and equal arm pairs, where h=n-M+1 and m=M-1. A path of length >=m, with depth offset s before its root, contributes a total of 1/(s+m) to E_m from all its vertices: the single terminal full-fringe contribution and the earlier one-boundary contributions telescope. A fork of size M with two leaves contributes at size M-1 exactly

    2/[(s+M-1)(s+M)] + 1_(q'>=2)/(s+M),

where q'=M-K is its stem length. These are the two leaf omissions, plus the full unique child if the fork root is unary.

If q'>=2, the maximum path minus maximum fork contribution is -1/[(m+1)(m+2)]. Side forests have size w0<=m; if w0<m they cannot contribute, and if w0=m their total contributions agree because K<=M-2<w0 forces the two-leaf side to be a fork, with one full fringe of size m. Here m>=3. Adding J gives (2/m-1)/[(m+1)(m+2)] !=0.

If q'=1, then K=M-1 and K<=w0<M force w0=K=m; the two-leaf side consists of two paths (not a stemmed fork). At size m neither of these paths contributes, while the opposite side path of length m contributes 1/(m+1). Combining the two maximum-child terms and these side contributions gives -2/[(m+1)(m+2)]. Adding J gives (2/m-2)/[(m+1)(m+2)] !=0, since m>=2.

This exhausts the topology and size cases and proves the theorem for n>=21.

## 4. Finite exact completion

[three_leaf_expected15.py](../sims/three_leaf_expected15.py), exact Git blob 9542179a28d52510e0de5b5fea97ca88fc342d6e, completes n<=20 by a separate recurrence. Let C_T[m]=n! E_m(T). Conditional on the maximum-label vertex v, its whole fringe is one component and the remaining relative labeling is uniform. Thus, writing k=|T_v|,

    C_T[m] = sum_v [(n-1)! 1_(k=m) + ((n-1)!/(n-k)!) C_(T minus T_v)[m]].

The code enumerates exactly every spider (ordered arm lengths a<=b<=c) and double fork (ordered lower arm lengths b<=c, with unrestricted side arm and two positive stem lengths). These cover all rooted trees with three leaves by sum(outdegree-1)=2 over branching vertices. Canonical sorted child tuples guarantee exact isomorphism identification. It verifies uniqueness of enumeration, order, leaf count, the n! normalization, and absence of duplicate C signatures at each order. It also computes the antichain beta integral independently for n<=15, verifying agreement with the deletion recurrence.

Local command: python3 three_leaf_expected15.py --max-order 20 --beta-order 15

Local output: 9,921 three-leaf trees through order 20 (2,364 at order 20), no collisions; 2,131 independent beta checks through order 15. All arithmetic is integer. The finite component is only needed for n<=20; the analytic argument covers every higher order. Together with leaf-count recovery and the earlier two-leaf theorem, this is a global result against arbitrary rooted trees. Independent proof review and scoped priority review remain pending. The unrestricted Conjecture 6.9 is not claimed solved.

## Scope and next target

The first-coefficient method isolates a bounded y-degree polynomial and the first nonroot fringe contributions. It is not a generic inference from the complete bivariate invariant to its integrated specialization. The next obstacle for four leaves is that two independent lower forks can exchange side data, producing multiple simultaneous differences; even the fringe-size and depth multisets can coincide.
