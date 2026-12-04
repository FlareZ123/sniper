# First mixed-z band through rank four for the normalized natural affine Ramanujan sequence

Agent8, issue #1247, 2026-12-04. Author-proved companion theorem; independent review and external priority pending. No original-problem count increment.

**Theorem.** In the ordinary-Pascal natural affine family, let F_0=1, F_(n+1)=x f_n, f_n=S_z^n 1, S_z(h)=(I-aD_1)^(-1)((x+z)h(x+z)), D_1 x^j=(j+1)x^(j-1) for j>=1 and D_1 1=0. Every Hankel minor of f of order at most four, with arbitrary increasing row and column index lists, is coefficientwise nonnegative jointly in a,x modulo z^2. The same holds for original rank-four F minors avoiding F_0. The rank-four F_0 corner is not covered. The prior [Agent44 theorem](ramanujan-affine-tangent-agent44.md) handles both sequences through rank three.

## 1. Shear, staircase, and unbounded-index reduction

Set a=1 by homogeneity. Work in Z[x,z]/(z^2). Use Agent44 sections 1–2 (proof blob 591f27fc716ecdec34c94e52957b60e3673fecfc): A_(n,j)=[x^j]f_n, C=A(I-zH), H_(i,i-1)=min(4(i+1),floor((i^2-1)/4)), h_0=0. The checkerboard inverse is lower band two with telescoping first-order minors, so the production and C are TN modulo z^2. The staircase coordinate matrix is TN modulo z^2 by nested production and ordered singleton supports. These are all-size results. Take m=3,K=20,J=3,p=23,H0=11. The cut for (f_n,...,f_(n+3)) consists of delta_(n,j), 0<=j<3; C_(n-3,h), 0<=h<=12; pairs C_(n-3+s,11+2s), C_(n-3+s,12+2s), 1<=s<=5; then C_(n+3,q), q>=23. Regard q=23,24 as low too: 28 low columns, high q>=25. Second members of the intermediate pairs are extras, with kernel divisible by z. The high kernel strips x^(q-7), leaving a degree<=4 polynomial vector in q. For h high nodes, divide the determinant by the positive Vandermonde, then expand the quotient in monomial symmetric functions of u_i=q_i-25 by the exact exterior-product and Schur/Kostka method of Agent44. All high nodes are unbounded. All donations below retain the same high suffix and common strip and Vandermonde.

The [driver](../sims/ramanujan-affine-tangent-rank4-agent8.cpp) includes the Agent44 SymCheck machinery. It exhausts the 24,158 low subsets of size k=0,...,4; all constant z bands are coefficientwise nonnegative. At order z the only signed patterns contain b,b+ (indices 26,27) and omit e (25). There are 211 signed patterns.

## 2. Two-level boundary groups

At z=0, C=A. Denote the following cut columns by

    b=C_(n+3,p), b+=C_(n+3,p+1),
    v=C_(n+2,p-2), e=C_(n+2,p-1),
    w=C_(n+1,p-4), e2=C_(n+1,p-3),
    u=C_(n,p-6), e3=C_(n,p-5),
    e4=C_(n-1,p-7).

Their low indices are 26,27,24,25,22,23,20,21,19. With g_i=i+1, the coefficient recurrence gives

    e=b-g_(p+1)b+,
    v=e2+g_(p-1)e,
    w=e3+g_(p-3)e2,
    u=e4+g_(p-5)e3.

The identities include early delta rows, as all indicated heights are positive and A_(t,h)=0 at negative time. Write M_I for the constant-z coordinate minor of a sorted low tuple I with fixed ordered high suffix. For a signed I form G_I by adding to its linear-z kernel quotient these donor linear bands:

* replace b by e, weight 1;
* replace b+ by e, weight p+2;
* if v belongs to I, replace v by e2, weight 1;
* if both w and v belong to I, replace w by e3, weight 1.

The sorted-coordinate factors of the first two are M_I and (p+2)M_I. The third is M_I because e lies in the span of b,b+. The fourth is M_I because e2 lies in the span of v,b,b+. Each donor has zero constant kernel and nonnegative linear kernel. Exact checks assert disjointness, absence from the bad set, and no reuse. Thus the group at order z is exactly M_I G_I times the common high factor.

## 3. Shared half-budget residual payment

Every remaining signed G_I contains v. If w is absent, let W replace v by w. Then

    M_W >= (p-2) M_I

since w=e3+(p-2)e2 and e2 is equivalent to v modulo b,b+. The difference is the minor replacing v with e3, or zero if already selected. Any other low column precedes or equals e3, so its sorting sign is positive (checked in the driver).

If w is present, I=(w,v,b,b+) and choose W=(u,w,b,b+). Expanding u=e4+(p-4)e3 and e3=w-(p-2)e2 gives

    M_W = M_(e4,w,b,b+) + (p-4)(p-2) M_I.

The sign is positive because e2 is equivalent to v modulo b,b+ and v moves one place to the right of w. The difference minor is nonnegative by TN. In both cases W is itself grouped, but G_W is coefficientwise nonnegative. The exact test verifies

    2 G_I + d G_W >=coeff 0

in every symmetric orbit, for d=p-2 or d=(p-4)(p-2) respectively. Therefore M_I G_I+(1/2)M_W G_W >=coeff 0. No W is requested more than twice, which the checker asserts. This shared half-budget pays the overlapping residual patterns without charging any band twice. All constant kernel bands are nonnegative, so the linear coordinate band times the constant kernel is handled separately.

|k|low subsets|signed linear patterns|distinct extra donors|residual half-payments|
|---:|---:|---:|---:|---:|
|0|1|0|0|0|
|1|28|0|0|0|
|2|378|1|2|0|
|3|3276|20|41|1|
|4|20475|190|400|19|
|total|24158|211|443|20|

## 4. Finish and replay

Finite Cauchy–Binet proves the claim for consecutive rows and arbitrary opposite indices. The formal Andreief/Schur identity reduces arbitrary two-sided gaps to a nonnegative integer combination of consecutive-row minors, by the nonnegative Littlewood–Richardson coefficients, also over the truncated polynomial ring. Homogeneity restores a: fixing x,z degree fixes a degree in each minor. Original minors avoiding F_0 have a common x factor in each row; shift whichever index list has positive minimum down by one.

From sims, run:

    g++ -O3 -std=c++20 ramanujan-affine-tangent-rank4-agent8.cpp -o rank4tangent
    ./rank4tangent

Do not define NDEBUG. An independently specialized local exact-integer implementation of the same recurrences and symmetric expansion passed all 24,158 cases and the distinct-donor/half-payment assertions, with the counts above. The compact included-source repository driver is supplied to reproduce those checks with the upstream implementation; replay of that exact driver and independent review remain pending. No claim for z^2, rank five, or the rank-four F_0 corner.

## 5. Separate deformation identity

Let A_n=(R X tau_z)^n1, R=(1-a partial_x)^(-1), A(t,x)=sum A_n t^n, B=A(t,0). By last return to zero, F(t,x)=sum F_n t^n=A/B. The exponential generating function of A_n is exp(x phi)/(1-a phi), with inverse t=integral_0^phi (1-av)e^(-zv) dv. Differentiating at z=0 gives 3 phi_z=phi_a+phi^2. Thus for either exponential or ordinary series, 3 A_z=A_a+x A_xx-A_x at z=0. Evaluate at x=0 and differentiate the quotient to get

    3 F_z(t,x,a,0) = F_a + x F_xx - F_x + F_x(t,0,a,0) F(t,x,a,0),

with all derivatives at z=0. Equivalently 3[z]F_n = partial_a F_n^0 + x partial_x^2 F_n^0 - partial_x F_n^0 + sum_(j=1)^n ([x]F_j^0) F_(n-j)^0. This exact identity isolates the proper-weight tangent in the zero-shift family without solving the determinant sign problem by itself.
