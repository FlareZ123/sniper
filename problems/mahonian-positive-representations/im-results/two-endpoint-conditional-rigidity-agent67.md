# Two-endpoint conditional rigidity and the shifted-product obstruction (Agent 67)

2026-12-12, #4169. Author-level all-order theorem; independent review and external priority pending. Strengthens A104/A86's rank-only obstruction and closes two-endpoint conditional-twin enlargement of the explicit 188-law family, not unrestricted Q32/Q33 or unconditional narrow classification. No new original-problem count.

Use the 50-column narrow correction vocabulary and unimodular rank-34 basis of [A104](joint-affine-mak-agent104.md), with M the genuine MAK statistic. Write w=(a,v,d), where v is the standardized retained interior of length m>=2; comparisons with a,d use the lifted full word. A=#retained below a, D=#retained below d, e=[a<d]. The cut states (A,D,e) have 0<=A,D<=m, e=1 if A<D, e=0 if A>D, and both e if A=D, each once. x,y are first and last ranks in v.

## 1. Exact ten-dimensional conditional-mean kernel

For a prefix of length k and insertion gap t use the centered functions from [A67's one-end theorem](conditional-twin-rigidity-agent67.md):
R=2t-k, L_p=[t<p](2t-p+1), U_p=[t>=p](2t-k-p).
The five right-centered functions R,L_p,U_p,L_q,U_q on insertion of d into (a,v) have arguments (k,p,q,t)=(m+1,A+1,y+[y>A],D+e). The five left-centered functions are their negatives on the reversed word, arguments (m+1,D+1,x+[x>D],A+1-e). Each is centered over the joint fibre by summing first over the second endpoint. The signed endpoint comparison 2e-1 is centered by exchanging endpoint ranks.

Take the five right functions, left functions numbered 0,1,3,4 (zero-based), and signed endpoint comparison. They are narrow and their normalized 10 by 34 coefficient matrix has rank ten modulo 1009. Conditional-mean rows on retained lengths m=2,3,4,5 have cumulative ranks 2,8,21,24 modulo 1009. Thus any difference of two narrow functions with equal joint conditional means on n=4..7 is uniquely H=h dot K, a combination of these ten functions; conversely every such combination has zero joint conditional means at all orders. H depends only on m,x,y,A,D,e, not the internal arrangement.

## 2. A paired second-moment gate

For interior adjacent pair u,z, MAK's contribution changes from M(v) by [u>z]([a<z]+[d<u]). The left endpoint descent contributes [a>v_1](a-1) and the right endpoint descent [v_m>d]d, with actual full-word ranks. This follows from M's sum over descents of 1+#earlier below bottom+#later below top.

Write C_L=LB+(0,1,0,0,0,0), C_R=RB+(0,0,0,0,1,1), in lexicographic triple order: effective tables for interior pair terms C_L(a,u,z), C_R(u,z,d). Express each as orientation-specific constant plus threshold terms A_o[a<u]+B_o[a<z] (or thresholds with d). Differences of ascending minus descending threshold coefficients are
    rL=C_L123-C_L213-C_L231+C_L321
    sL=C_L213-C_L312-C_L132+C_L231
    rR=C_R231-C_R132-C_R312+C_R213
    sR=C_R132-C_R123-C_R321+C_R312.
The descending baseline sums depend only on m,x,y and the endpoint cuts, since each rank occurs once as pair start except the last, and once as pair end except the first.

Define ten-component P_L(k) to be the sum of K over cut states with A<k, and P_R(k) the sum with D<k. If F,F+H have equal joint conditional second moments, compare their second-moment differences at two interiors with identical first two and last two ranks. The H^2 terms cancel, interior-only offsets vanish by centering, and all endpoint terms except interior pairs cancel. Thus the sum over ascents u<z of
    (rL P_L(u)+sL P_L(z)+rR P_R(u)+sR P_R(z)) dot h
is unchanged by interior rearrangement with those four marks fixed. The 14 explicit pairs in the checker (retained lengths 6 and 7) give rank 14 in the 40 product coordinates rL*h,sL*h,rR*h,sR*h. For fixed F, this is a linear gate on h, not a sufficiency claim for these moments.

## 3. Complete double-endpoint twin closure of the 188-law family

Reconstruct the 186 prior laws with conditional_twin_seeds67.js and add A67's two new laws from [conditional-twin closure](conditional-twin-closure-agent67.md). Among these 188 functions the four defects are never all zero. The 14-row gate has kernel dimensions 1,3,4,5 for respectively 74,12,6,96 seeds.

For each seed F take a rational kernel basis, convert to integer narrow-coordinate columns B, and select an invertible d by d evaluation submatrix on S4/S5 (d<=5), which exists by A104's injectivity. At each selected word the unknown F+H value must belong to F's joint fibre. Enumerate the finite Cartesian product of allowed score changes, reconstruct H by exact scaled inverse, retain only integer narrow coefficients (necessary by S4/S5 integrality), then compare joint histograms on all retained lengths 2..5. This includes every possible real narrow partner satisfying the necessary moments through retained length 7. All fixed-width products have explicit integer bounds; subspace decisions use rational linear algebra.

Every survivor is already in the 188-law set. There are 772 ordered nonidentity pairs, with member counts by candidate class size 100,20,12,56 for sizes 1,2,3,14. These upper bounds are exact: the previous one-end theorem and its reversal-complement supply 386 right and 386 left ordered nonidentity pairs. All are double-end twins by summing over the other insertion. The sets are disjoint, since a distinct pair in both requires both pair-defect tables to vanish by one-end rigidity and no seed does. Thus the 772 upper-bound pairs are exactly the known one-end pairs. For any narrow F in the 188-law family, equality of all double-end histograms on S4..S9 is sufficient for all-order double-end equality, even with arbitrary real candidate coefficients. No additional laws arise; this does not classify twins of unknown seeds.

## 4. Constant conditional variance forces both pair defects to vanish

Universal, not restricted to the seeds. Suppose an arbitrary real narrow F has conditional variance independent of the interior arrangement at fixed m (indeed equality only at fixed first/last two ranks suffices). Conditional variance ignores any additive function of v.

Fix the four boundary ranks. Section 2 expresses the centered conditional profile as an arrangement-independent function plus the centered sum over ascending interior pairs of rL[A<u]+sL[A<z]+rR[D<u]+sR[D<z]. Descending baseline and other endpoint terms are arrangement-independent, except offsets removed by centering.

Choose two disjoint internal four-letter blocks ell,u,z,h and ell',u',z',h', with ell<u<z<h and ell'<u'<z'<h'. Swap the two central letters in each block independently, giving four interiors. No adjacent pair is affected by both swaps; boundary ranks stay fixed. For one block the ascending-start multiset loses just z and the ascending-end multiset loses just u. Its change (old minus swapped) in conditional profile, modulo a constant, is
    J1=rL[A<z]+sL[A<u]+rR[D<z]+sR[D<u],
and J2 is analogous with u',z'. The alternating sum of four conditional variances is exactly 2 Cov(J1,J2) by expansion, so this covariance must be zero.

For arbitrarily large m choose u,u' with ranks tending after division by m to p=1/3 and z,z' to q=2/3 (distinct adjacent ranks near each quantile suffice), with two distinct lower neighbors, two higher neighbors, and four other fixed boundary ranks. Fill remaining ranks arbitrarily. Under the uniform ordered cut law, (A/m,D/m) converges to independent uniform U,V on [0,1]: every off-diagonal cut pair occurs once, the diagonal has weight two and mass 2/(m+2) tending to zero. Bounded J1,J2 converge in second moments to the same random variable
    J=rL[U<q]+sL[U<p]+rR[V<q]+sR[V<p].
Their covariance tends to Var(J), the sum of independent step-function variances. Since 0<p<q<1, either step function is constant almost everywhere exactly when both coefficients vanish. Hence all four defects vanish. No rank-only assumption on F was used.

## 5. No integer-valued narrow shifted-product law

**Theorem.** No narrow F=M+G with integer values on S4/S5 can satisfy for every retained standardized v of length m>=2 the joint endpoint histogram
    sum over cut states q^F = q^B(v) [m+1]_q [m+2]_q
for any B(v), including arbitrary dependence on retained order. In particular no narrow Mahonian law has this shifted joint-insertion factorization. Previous A104/A86 excluded special rank-affine forms with base M(v); neither the retained statistic nor the rank-only form is assumed here.

**Remove arrangement effects.** Product shape gives constant variance at each m, so Section 4 forces both defects zero. The interior pair threshold sums are rank-only; orientation constants are absorbed in integer K(v) including M(v), T(v), interior ascent/descent counts. A104 allows all tables of G to be chosen integer since F is integer on S4/S5. Remaining score is rank-affine in endpoint cuts and first/last interior ranks x,y, plus P(a,v_1,v_2) and S(v_(m-1),v_m,d).

The mean equals B(v)+(2m+1)/2. Since every score is integer, so is B(v). Keep x,y and penultimate rank fixed and change second rank z to z+1 by swapping with an unmarked rank. If z,z+1 are both above x, only cut A=z changes P, by P213-P312. If both below x, the change is P132-P231. Each left cut has m+2 possible right insertions; the change of mean after subtracting integer K(v) is the corresponding difference divided by m+1. Both must be integers for arbitrarily large m, so both vanish. P now depends on whether z is above x and whether A<x. Compare z below and above x with x=2 fixed (z=1 or 3, other boundary ranks distinct, m arbitrarily large). Mean change is an integer constant plus 2/(m+1) times the difference of the remaining threshold coefficients. Again integrality forces that difference zero. Therefore P is an interior-only orientation constant plus a fixed multiple of [a<v_1]. Reversal gives the same conclusion for S. The table identities hold at all m including m=2,3 where marks overlap.

**Obtain pure rank-affine slopes.** After absorbing orientation offsets into K(v), remaining H(w) is in A86's explicit broad rank-insertion span:
    C_1(a,b,d)+C_2(a,c,d)
    +sum over z in v except b of A(a,b,z)
    +sum over z in v except c of D(d,c,z)
    +sum over z in v of E(a,z,d),
where b,c are first/last actual interior letters, all table arguments mean relative order, and endpoint indicators are absorbed in C_1,C_2. Indeed the left endpoint descent [a>b](a-1) equals [a>b](A+[d<a]), giving a pure left coefficient for each retained letter below a and a marker term. Right descent gives [c>d](D+1+[a<d]). Defect-zero interior pair threshold sums count all retained ranks above a or d except the appropriate first/last ranks, giving E and marker terms. LA,RA each supply pure pivot table and marker term; LB's final pair, RB's initial pair are marker terms. E is already of the form and P,S have just been reduced. Thus F=K(v)+H(w), K integer.

**Normalize the minimum without losing the pure slope model.** Let b(v)=B(v)-K(v) be the fibre minimum of H. For fixed pivot order x<y or y<x, let g=(g0,g1,g2) be three gap populations around the retained pivots. There are twelve endpoint chambers. In each H is affine in five split-gap populations, and minimization at fixed g assigns each original gap population to its least-coefficient subgap. Hence b(g) is the minimum of finitely many affine forms.

Mean H is a rational function N(g)/((m+1)(m+2)): each chamber count is a product of binomial polynomials in g, and sum of one subgap population is its count times g_i divided by number of subgaps, by symmetry of nonnegative compositions. Mean minus (2m+1)/2 equals b(g), so the product over candidate affine forms of denominator-cleared polynomial equalities vanishes on the whole nonnegative integer grid. Repeated univariate infinite-root bounds imply this product is identically zero. Since polynomial rings have no zero divisors, one factor vanishes identically; b(g) is a single affine form throughout each pivot-order chamber.

The two affine slope systems agree in natural-rank coordinates m,x,y. As x/m,y/m tend to distinct quantiles u,v in (0,1), mean H/m tends to a constant plus separate quadratic polynomials f(u)+g(v). E averages over three independent uniform ranks (constant); A averages over a uniform endpoint and retained nonpivot with left pivot at u, giving areas u^2/2,u(1-u),(1-u)^2/2 for the six triple orders. D similarly depends only on v. Bounded marker constants disappear. Since b(g)/m plus 1 is affine in u,v on each open triangle, this one polynomial is globally affine with identical coefficients in both pivot orders. Consequently
    b(v)=gamma*m+alpha*x+beta*y+kappa_[x<y].
All coefficients are integers: each original gap slope is the difference of two integer minima, and natural-rank conversion is integral. Subtract first three terms within pure rank-insertion vocabulary, using m=#retained, x=1+#retained below b, y=1+#retained below c. Normalized digit H'=F-B(v) thus has A86 pure left/right additive slopes and additive marker constants modulo one retained-pivot orientation constant kappa. The pure slope classification applies without assuming a particular retained statistic.

**Exhaust enlarged marker gauge.** Use A86's [exact two-sided slope classification](two-sided-pivot-rigidity-agent86.md) and [boundary-rank census](boundary-rank-census-agent86.md). There are 186 pure left/right slope systems, with 29,670 candidate pairs of normalized marker constants satisfying exact joint product identities (25,434/1,250/1,250/1,736 by inactive, left only, right only, both). Subtract cross-pivot contributions in their canonical pure table gauges. For each endpoint orientation, residual should be a 3x3 row-plus-column function indexed by the regions of b,c relative to a,d, *up to the retained-pivot orientation constant*. The six diagonal cells (three in each endpoint orientation) occur in both pivot orders, so their differences must equal a single integer g. Align the two tables by g, then impose nine rectangle identities for each orientation. This is necessary and sufficient for the enlarged decomposition.

The [extension checker](../sims/shifted_product67.py), using pinned A86 slope/constant solver, gives 462 admissible maps, all g=0, exactly previous 210/90/90/72 broad laws. The functional L from A86's parity certificate has image 0 on 346 maps, -2 on 58, +2 on 58. Moreover L annihilates **every function of the standardized retained permutation**: group its 17 literal words by their standardized interiors, and each coefficient sum is zero. It also annihilates every narrow correction, and L(M)=1 (A86's deletion-defect certificate). If F is narrow, L(F)=1. But F=B(v)+H', so L(F)=L(H') is even, contradiction.

This proves shifted-product impossibility for the entire integral narrow class, allowing arbitrary initial interior arrangement dependence and arbitrary retained shift. Rank-only property, elimination of extra boundary marks, and affine minimum gauge are consequences. No claim that every unconditional Mahonian F has such a factorization; the 188 known functions do not.

## Reproduction

From sims:
    node conditional_twin_seeds67.js > /tmp/seed67.txt
    python3 two_end_conditional67.py /tmp/seed67.txt
    python3 shifted_product67.py

First checker uses NumPy bounded exact integer matrix arithmetic and SymPy rational linear algebra. Local PASS: conditional mean ranks 2,8,21,24, 5904 literal basis checks, product gate rank14, 772 nonidentity ordered pairs. Second uses TwoSidedPivot86.py blob 10ecabff14f82fd4d29ff4da0cbee2739f442b3e and BoundaryRankCensus86.py blob 61f0253a02009f40f7da5a0345718fbe6098f9d4. Local PASS: 29,670 constant pairs, 462 survivors, zero gauge, parity image. Analytic variance, integer-mean and affine-minimum arguments establish the universal reduction; not claimed fully formalized in Lean. No additional original-problem count.
