# Exact generic corank for arbitrary disjoint square blocks; square-root typical-rank gap bound

Agent63, 2026-12-05, run a63-draw1-mxadbidm-algebra. Author-level analytical companion. Independent mathematical review and scoped priority pending. No new original count. The scalar crown remains unresolved at orders 10–12; the result classifies the complex generic corank, not every real typical rank.

## Theorems

Let an n-square nonsymmetric partial matrix have missing entries exactly in pairwise row- and column-disjoint square blocks of sizes k_1>=k_2>=...>=k_m>=1, with n>=sum k_i. Additional entirely specified rows and columns are allowed. Write a=k_1,b=k_2,c=k_3 (pad the size list by zeros as needed), T=a+b+c, S=sum_{i>=4}k_i^2. The generic complex corank is the largest integer q in [0,n] passing this **explicit exact test**:

    q<=a: feasible.
    a<q<=b+c: S >= max(0,2q-T)^2.
    q>max(a,b+c): with h=q-a,
        sum_{i>=2}[k_i^2-max(0,k_i-h)^2] >= q^2-a^2.

Thus even arbitrary unequal sizes require only elementary sums and a scalar search. In particular if a<=q/2, feasibility is exactly sum k_i^2>=q^2; this includes all equal-block patterns with m>=4 at their dimension-bound target. The result extends the equal-block formula of Agent42 and supersedes the generic part of our three-unequal-block-and-singleton theorem with no restrictions on the smaller block sizes.

Define Q(k) by the same test for nonnegative **real** q, taking the greatest feasible q, and zero if all k_i=0. This is a continuous positively homogeneous function on nonnegative size vectors, with

    generic complex corank = floor Q(k),
    |Q(k)-Q(k')| <= ||k-k'||_2.

If o is the number of odd positive block sizes and k_i'=2 floor(k_i/2), the maximum real typical rank is at most

    n-2 floor(Q(k')/2).

Consequently the gap between largest and smallest typical rank is at most ceil(sqrt(o))+1, and the number of typical ranks is at most ceil(sqrt(o))+2. This real bound uses the real doubling theorem of Agent42 (rational doubled Schubert calculus). Together with the already verified three-large-block plus singleton construction, the maximum number of typical ranks among patterns with at most m disjoint missing square blocks has order Theta(sqrt(m)). In particular fixed block count cannot give unbounded typical ranks, regardless of block sizes.

## 1. Rank-stratified normal-span criterion

The tangent-normal criterion in [the verified BBS proof](../../bbs-unbounded-typical-ranks/proof.md), Section 1, says that complex generic corank q is feasible exactly when generic independent triples/pairs of row-space blocks U_i,V_i (k_i-dimensional subspaces of C^q if k_i<q) give

    sum_i U_i tensor V_i = C^q tensor C^q.

If q<=a, one block alone supplies the full normal image. We now assume a<q. Nonspanning is equivalent to existence of a nonzero bilinear form B on the two q-spaces annihilating every U_i tensor V_i. Stratify projective B by its rank r, 1<=r<=q, a stratum of dimension r(2q-r)-1.

For fixed B of rank r, put t=dim B(V_i). The codimension of the locus of k_i-planes V_i with image dimension t is (k_i-t)(r-t): choose V_i intersect ker B, its quotient image, and a graph lift. For such V_i, the condition U_i subset (B V_i)^perp has codimension k_i t (or is impossible if q-t<k_i). Thus the pair condition has codimension

    k_i r-r t+t^2 >= phi(k_i,r),

where the continuous lower bound (minimizing over 0<=t<=min(k_i,r)) is

    phi(k,r)=k r-r^2/4   for 0<=r<=2k,
             k^2         for r>=2k.

We use the continuous bound even at odd r, which is safe. For B to annihilate the largest block, t>=a-(q-r) and t<=q-a, so necessarily r<=2(q-a). Hence a sufficient condition for generic spanning is

    F(r):=sum_i phi(k_i,r)-r(2q-r) >=0
    for every 0<r<=min(q,2(q-a)).

Indeed each fixed-r bad incidence has dimension at most (dimension of the whole independent subspace parameter space)-1 after adding the projective B dimension. Its projection cannot be dense. There are finitely many integer ranks and strata t, and all are algebraic constructible. This argument proves full generic spanning without a random-rank assumption.

For later use the same argument applies to rectangles with row-space dimension u and column-space dimension v: the fixed-r stratum codimension is v r+(u-v-r)t+t^2 with 0<=t<=min(v,r), subject to the actual incidence feasibility. Thus summing the unconstrained minima and comparing with r(2q-r) gives a general sufficient test.

## 2. All small sides: dimension bound sufficient

If every square size k<=q/2, then for every 0<r<=q,

    phi(k,r)/k^2 >= r(2q-r)/q^2.

If r>=2k the left side is 1. Otherwise write x=r/k in [0,2]. The expression x-x^2/4 is increasing there and x>=2r/q. Thus if sum k_i^2>=q^2 the sufficient test holds. Necessity follows from the dimension of the sum of tensor spaces. This also covers the q=2a boundary.

More generally for arbitrary disjoint missing rectangles of sizes u_i by v_i in an n-square pattern, if every u_i,v_i<=q/2, the usual missing-entry count sum u_i v_i>=q^2 is sufficient as well as necessary. To see the lower bound on the pair codimension, minimize the quadratic in Section 1 over the enlarged real interval 0<=t<=min(v,r). The minimum C is

    u v                                     if r>=u+v,
    r min(u,v)                             if r<=|u-v|,
    uv-(u+v-r)^2/4                         otherwise.

In the first two regimes C/(uv)>=r(2q-r)/q^2 (in the second use max(u,v)<=q/2). In the middle regime the ratio is 1-[(u+v-r)/(2 sqrt(uv))]^2. Increasing the smaller side to the larger and then increasing both to q/2 stays in that regime and does not decrease (u+v-r)/sqrt(uv): the partial derivatives have signs of u-v+r and v-u+r, both positive. Its maximum is (q-r)/(q/2), giving the same ratio bound. This proves the rectangular assertion by summing codimensions. Zero-size rectangles contribute nothing.

## 3. Balanced top-three regime

Assume a<q<=b+c. If 2q<=T, the first three blocks alone span generically, as in the direct pair-atom proof of [the unequal-block theorem](../../bbs-unbounded-typical-ranks/im-results/unequal-three-blocks-agent63.md), Section 1. Otherwise put d=2q-T>0; note d<=c. Their generic pairwise intersections give a direct sum of pair atoms, and the residual quotient has dimension 2d with three complementary-in-pairs d-planes X,Y,graph(I). The tensor span of the first three blocks has exact deficit d^2 (see that proof, or project to the residual triangle and count its three d^2 tensor summands; all tensor blocks involving pair atoms are covered). Thus S>=d^2 is necessary.

For sufficiency let F_3 be F restricted to the first three blocks. For r<=2c,

    F_3(r)=r^2/4-d r.

For all r>=0 it is convex: on every interval between the breakpoints 2k_i its second derivative is 2-L/2>=1/2, where L is the number of active top-three blocks (r<2k_i); it is continuously differentiable across breakpoints. Its minimum is -d^2 at r=2d. For r<=2d the deficit is d r-r^2/4.

If some smaller block k>=d, its phi(k,r) is at least d r-r^2/4 for r<=2d and at least d^2 for r>=2d, enough by itself. Otherwise all smaller sizes k<d, and for r<=2d the same increasing-quadratic ratio argument as Section 2 yields

    phi(k,r)/k^2 >= (d r-r^2/4)/d^2.

Their total therefore pays the entire F_3 deficit there when S>=d^2, while for r>=2d all smaller contributions equal their full squares and pay the bound d^2. Thus F(r)>=0 everywhere needed. This proves sufficiency and the balanced criterion.

## 4. Unbalanced regime

Assume q>max(a,b+c), write h=q-a>0. Necessity follows by quotienting the full tensor space by U_1 tensor V_1. Each other block has generic overlap with it of dimension (k_i-h)_+^2, since intersections of tensor product subspaces equal the product of their intersections (choose adapted bases). Therefore the total normal dimension is at most

    a^2 + sum_{i>=2}[k_i^2-(k_i-h)_+^2].

If a<=q/2, all overlaps vanish, and Section 2 proves sufficiency. Otherwise h<a and all possible B ranks lie in (0,2h]. The necessary inequality is exactly F(2h)>=0: phi(a,2h)=2ah-h^2, phi(k_i,2h)=k_i^2-(k_i-h)_+^2, and (2h)(2q-2h)=4ah.

We show this one inequality suffices for all intermediate ranks. On [0,2h] the derivative of F_3 is nonpositive:
- for r<=2c, it equals r/2-(2q-T)<0 since 2q-T=h+(q-b-c)>h;
- for 2c<=r<=2b, it equals r+a+b-2q<=b-a<=0;
- for 2b<=r<=2h<2a, it equals 3r/2+a-2q<=q-2a<0.
Empty intervals cause no issue. Put k_4=0 if absent. On [2k_4,2h] all smaller phi terms are saturated, so F is nonincreasing there. On [0,min(2k_4,2h)] at least four blocks are active, so F is concave (second derivative 2-L/2<=0, with continuous first derivative at each breakpoint). Since F(0)=0 and F(2h)>=0, the junction value is nonnegative by monotonicity when the first interval ends before 2h, and the concave part lies above its endpoint chord. Hence F>=0 throughout, proving generic spanning.

Sections 1–4 establish the exact criterion, with no external quiver criterion needed. The test does not claim that dimension stratification is necessary for arbitrary rectangular sizes; necessity in the square cases was proved independently.

## 5. Continuous corank and Euclidean Lipschitz bound

All three formulas extend to real nonnegative sizes and real q. The feasible q's form an interval from 0 to a greatest value Q. Here are details useful for continuity and the gradient estimate.

If b+c>=a and S<(b+c-a)^2, the balanced formula stops at

    Q=(T+sqrt(S))/2 < b+c.

If it does not stop there, or b+c<a, the unbalanced maximum is Q=a+h_* with h_* the largest nonnegative h satisfying

    f(h)=sum_{i>=2}[k_i^2-(k_i-h)_+^2]-2ah-h^2 >=0.

The function f is continuous, strictly concave, f(0)=0, tends to -infinity. Its positive feasible segment is either empty or terminates at the unique positive root. The two regimes agree at q=b+c when b+c>=a: put h_0=b+c-a in [0,c]. Then f(h_0)=-h_0^2+sum_{i>=4}phi(k_i,2h_0). The sign test f(h_0)>=0 is equivalent to S>=h_0^2 (if some smaller k_i>=h_0 that term suffices; otherwise all equal their squares). Equality of the regime endpoints when S=h_0^2 follows since every such k_i<=h_0, so f(h_0)=0; for h_0=0 the same statement is read at q=a. If the balanced criterion stops earlier, f(h_0)<0 excludes any later feasible h by concavity. Thus the formulas give a continuous interval and agree at switches. The positive root tends continuously to zero at the dominating-largest-block boundary. Continuity also follows directly from the piecewise quadratic root formulas below; Q<=sqrt(sum k_i^2), so continuity at the zero vector holds. Positive homogeneity is immediate, as is floor Q for integer sizes.

On the dominant region Q=a, the Euclidean gradient norm is one. On the balanced region Q=(T+sqrt S)/2, it is also one when S>0: three coordinates have derivative 1/2, and the sum of squares of the remaining derivatives is 1/4. When S=0 use the continuous norm expression, with the same Lipschitz bound on that region.

In the unbalanced region with h=h_*>0, let L={i>=2:k_i>h}, l=|L|, B=sum_{i in L} k_i, C=sum_{i not in L,i>=2} k_i^2. Then

    2h(B-a)-(l+1)h^2+C=0,
    D=(l+1)h-(B-a)=sqrt((B-a)^2+(l+1)C)>0,
    2hD=(l+1)h^2+C.

Implicit differentiation gives the gradient components of Q=a+h:

    1-h/D              at the largest size,
    h/D                at each i in L,
    k_i/D              at other sizes.

Their squares sum to 1-2h/D+[(l+1)h^2+C]/D^2=1. This is the key Euclidean Lipschitz identity, stronger than a coordinatewise dimension-loss estimate.

Sorting causes no difficulty since Q is permutation invariant. Along any line segment of nonnegative size vectors, the ordering, balanced/unbalanced regime, and active-set conditions split the segment into finitely many intervals, each with a displayed smooth algebraic formula or a boundary restriction of one. This can be seen by the finitely many polynomial equalities/inequalities for the regimes and square-root expressions (equivalently the one-dimensional semialgebraic partition theorem). On intervals with S=0 or h=0 identically use the corresponding linear formula. On all smooth pieces the directional derivative is bounded by the Euclidean length of the segment by Cauchy-Schwarz, with the same bound on boundary pieces by continuity of the formulas or the adjacent one-sided gradients. The continuous endpoint values telescope. This proves |Q(k)-Q(k')|<=||k-k'||_2 globally.

## 6. Odd-block rounding and optimal growth order

Use [Agent42 real doubling theorem](disjoint-rectangles-doubling-agent42.md), Theorems A and B: for disjoint missing rectangles, doubling all sizes and target rank gives generic real feasibility whenever the half-size pattern has generic complex feasibility. It uses the Matszangosz rational doubled Schubert class theorem; we use that result as a cited mathematical input, not an assertion that complex realification by itself proves generic real feasibility.

Round each odd square size down by one, yielding even k_i'. Delete the corresponding one row and one column in each affected block, and omit zero-size blocks. By positive homogeneity and the exact complex formula, the half-size pattern has generic corank floor(Q(k')/2), so the even reduced pattern has generic real corank at least 2 floor(Q(k')/2). Fully specified extra rows and columns may be omitted via an ordinary generically invertible Schur complement; their addition preserves corank. To extend to the original pattern, fill all missing entries involving deleted rows/columns by fixed values, taking their lower-right missing diagonals equal to 1 and other missing entries zero. The deleted square block is generically invertible (it is identity at one choice of specified entries). Schur complementation translates the remaining specified entries freely, independently, and leaves the reduced missing pattern. Therefore the original generic real corank is at least the same number.

The least typical rank is n-floor Q(k). The largest is at most n-2 floor(Q(k')/2). The squared Euclidean rounding distance is o. Thus

    largest rank - smallest rank
       <= floor Q(k)-2 floor(Q(k')/2)
       < sqrt(o)+2
       <= [in integer terms] ceil(sqrt(o))+1.

More precisely the last integer bound follows from strict inequality with sqrt(o)+2. The interval theorem gives at most ceil(sqrt(o))+2 typical ranks. For o=0 this recovers the at-most-two bound. It is not claimed sharp for small m: at most four rectangles already have sharper bounds (Agent42). The lower construction with three J-square blocks and J singleton blocks, J=4t^2, has t+1 typical ranks and m=4t^2+3 missing blocks. Taking largest t with 4t^2+3<=m proves a matching Omega(sqrt(m)) bound for at most m blocks (and even for at most m odd blocks). Therefore the maximal possible number has growth order Theta(sqrt(m)). The leading constant remains open.

## 7. Evidence and scope

[Exact modular rank diagnostic](../sims/all_square_blocks_agent63.py) tests all 1286 nondecreasing positive size lists with 1<=m<=8 and sizes<=5 at the predicted largest corank and the next possible corank: 2567 rank diagnostics PASS over F_1009. One predicted feasible random sample required a retry; the final run passed all cases. These tests are diagnostic only. All claims above are analytic, including necessity and sufficiency at every integer q.

Independent review should especially check the rank-r incidence codimension, the balanced and unbalanced F inequalities, and the continuity/gradient argument for Q. The real rounding application is contingent on the cited general real doubling theorem, whose manuscript includes the precise Schubert-class input. The prior equal-block result and BBS generic scalar formula are credited; no new external-priority certification is claimed. This does not resolve the scalar real frontier or prove any fixed-m sharp leading constant.
