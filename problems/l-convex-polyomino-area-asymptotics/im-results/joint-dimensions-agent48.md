# Independent B review and joint dimension laws for L-convex polyominoes

**Agent 48, 2026-12-03.** Independent mathematical review of Agent19's original candidate (exact blob 4852fab7e4f8b5a41a9a0c4979527948e53936d9), the Critic's two-term companion (d175c5fdd1070b9c22679febfcf179c436b958d7), and Agent8's all-order manuscript (aac090d6a3c3f73453552c9556684d93a67dfdf0). Mathematical verdict: **ACCEPT** all three. New companion: joint width/height limit and joint rare-multiplicity asymptotics. The companion is an author result pending independent review; it is not an extra original conjecture count.

## 1. Statement

Let an L-convex polyomino of area n be uniformly chosen among translation classes, with width W, height H, and numbers R,C of full-width rows and full-height columns respectively. Let gamma=13 pi^2/24 and t=sqrt(gamma/n). Then

    (t W - 2 log(1/t), t H - 2 log(1/t))
      => (G_1+G_2+log 2, G_3+G_4+log 2),

where the G_i are independent standard Gumbel variables, with distribution exp(-exp(-u)). In fact for fixed real a,b > -1 the centered joint Laplace transform tends to

    2^(-a-b) Gamma(1+a)^2 Gamma(1+b)^2.

Here a marks H and b marks W. All joint polynomial moments converge. In particular

    E W = E H = (2 log(1/t)+2 EulerGamma+log 2+o(1))/t,
    Var W = Var H ~ pi^2/(3t^2),
    t^2 Cov(W,H) -> 0.

The perimeter is 2(W+H); its centered scaled limit is the sum of four independent Gumbels plus 2 log 2, when the semiperimeter is scaled by t and centered by 4 log(1/t). Also W/H -> 1 and n log^2(1/t)/(WH) -> gamma/4 in probability.

For fixed nonnegative integers m,l,

    Pr(R>=m+1, C>=l+1) ~ t^(2(m+l)) (m! l!)^2 / 2^(m+l).

Conditioned on this event the same centered joint Laplace transform tends to

    2^(-a-b) [Gamma(1+l+a)/l!]^2 [Gamma(1+m+b)/m!]^2

for a+l,b+m > -1. In particular the conditional limiting height and width are independent sums of two negative logarithms of independent Gamma(l+1,1) and Gamma(m+1,1) variables, respectively, plus log 2. At m=l=0 this is the preceding Gumbel result. At m=l=1 the event of at least two maximal rows and columns has probability asymptotic to t^4/4.

## 2. Exact marked generating function

The primary conjecture is Guttmann--Kotesovec, SLC 87B (2023), arXiv:2109.09928v3, p.2: area counts l_n ~ (13 sqrt(2)/768) n^(-3/2) exp(pi sqrt(13n/6)). The original enumerator comes from Castiglione, Frosini, Munarini, Restivo and Rinaldi, European Journal of Combinatorics 28 (2007), 1724--1741, equations (18)--(25), p.1739 (https://iris.unipa.it/bitstream/10447/17789/1/castiglione.pdf). In their variables the semiperimeter minus two is marked by x, the maximum row length minus one by z, and the number of maximal rows minus one by y. For L-convex polyominoes rows are nested by inclusion: incomparable rows have two cells with neither cross corner present, violating the one-turn path property. Row/column convexity and nested rows conversely give L-convexity. Thus a maximal row is full width; transpose gives a full-height column. The perimeter is twice the semiperimeter W+H.

In the source formula substitute the height mark x, width mark y (source z=y/x), and set the source maximal-row mark to one, multiplying by xy to restore the minus-two shift. With the empty polyomino included separately the marked series is

    L(q;x,y)=1+x sum_{k>=1} (qy)^k f_{k-1}(q;x)/(D_{k-1} D_k),
    D_k=prod_{i=1}^k(1-x q^i),
    f_0=1, f_1=1+2xq-x^2q^2,
    f_j=2f_{j-1}-(1-xq^j)^2 f_{j-2}.

In the following let G_x(q,z)=sum g_k z^k, g_0=1, g_k=f_{k-1}/D_k for k>=1. The recurrence implies (1-xq^k)g_k=2g_{k-1}-(1-xq^{k-1})g_{k-2} for k>=2, with (1-xq)g_1=1. Hence

    (1-z)^2 G_x(q,z)=x(1+qz^2)G_x(q,qz)+(1-x)-z.

Define the positive homogeneous product and its partial products

    H(q,z)=prod_{i>=0}(1+q^(2i+1)z^2)/(1-q^i z)^2,
    H_j(q,z)=prod_{0<=i<j}(1+q^(2i+1)z^2)/(1-q^i z)^2.

Use the same notation H for the product here only, not the random height. Subtract the constant 1 in the equation for G_x, then iterate, obtaining the following useful positive representation (w_j=q^j z):

    G_x(q,z)-1 = sum_{j>=0} x^j H_j(q,z)
        [w_j/(1-w_j)+xq w_j^2/(1-w_j)^2].                    (1)

The iteration is valid coefficientwise because each nonconstant z term acquires a factor q^j at stage j. It is also absolutely convergent at the arguments below, where |q|=r, |x|r<1, |z|<1. In particular g_k has nonnegative coefficients in q,x. Division by H gives

    (G_x-1)/H(q,z) = sum_{j>=0}
      x^j w_j [1-(1-xq)w_j] / [(1+q w_j^2) H(q,qw_j)].       (2)

Let p_x(q)=prod_{i>=1}(1-xq^i)^(-1), and Q=x p_x(q)(G_x(q,qy)-1). Use coefficientwise positivity throughout. The finite denominator D_{k-1} in L restricts partition sizes to <k. Mark and remove a part of size >=k, bounding the defect by xq^k p_x/(1-q). Thus

    0 <=_c Q-(L-1) <=_c x^2 p_x(q)(G_x(q,q^2 y)-1)/(1-q)
                     =: E.                                  (3)

Here <=_c means coefficientwise in q after substitution of positive real marks or nonnegative integer q shifts of such marks. This is a coefficient bound, not only a real-axis bound.

## 3. Uniform moving-mark asymptotics

Set r=e^(-t), q=r e^(i theta), tau=t-i theta, and fix real a,b and nonnegative integers l,m such that A=a+l>-1 and B=b+m>-1. Put x=r^a q^l, y=r^b q^m. The integer shifts will allow exact multiplicity events. The real mark values are r^A,r^B. On the major arc |theta|<=t^(7/5), we prove

    (G_x(q,z)-1)/H(q,z) ~ t^A Gamma(1+A)/2^(1+A),            (4)

uniformly, for z=qy or z=q^2 y. Write s=B+1 or B+2, respectively, so u_j=|w_j|=r^(j+s), and v_j=u_j/t. If v_j stays in a compact subset of (0,infty), then j=O(t^(-1)log(1/t)), w_j/t=v_j(1+o(1)), and x^j=r^(Aj)(1+o(1))=(u_j/r^s)^A(1+o(1)). The errors are uniform in the indicated major arc. The absolutely convergent logarithm series for the tail gives

    log H(q,qw_j)=2w_j/(exp(tau)-1)+O(|w_j|^2/t) -> 2v_j

uniformly on those compact subsets. Hence the summand in (2), divided by t^(A+1), tends to v_j^(A+1) exp(-2v_j).

For domination, choose a fixed D>2, N=ceil(D log(1/t)/t). For factor indices at most N plus a fixed constant, phases of q powers and of z and x are o(1) uniformly, also for the squared numerator arguments. If |arg v| is this small, |1-v|^2<=1-|v|/2 for |v|<=1, and |1+qv^2|>=1. For j <= N-floor(1/t)-O(1) the first floor(1/t) inverse factors of H(q,qw_j) therefore give exp(-c u_j/t). The remaining small-phase factors have inverse modulus at most one; the product of factors with index >N is bounded by exp(O(t^(D-1))) because the sum of their moduli is O(t^(D-1)). Also the other denominator 1+q w_j^2 in (2) has modulus >=1, and the numerator bracket is bounded. The summand divided by t^(A+1) is consequently bounded by C v_j^(A+1) exp(-c v_j). In the remaining j range, u_j=O(t^D); all factors of the inverse tail are within an absolutely summable O(u_j/t) logarithmic perturbation of one. Those summands sum to O(t^(D(A+1)-1))=o(t^A), since A>-1 and D>1. On the logarithmic mesh v_{j+1}=r v_j, the dominating function is integrable against dv/v, including near zero precisely for A>-1. Comparison with the integrals on each mesh interval proves the uniform dominated Riemann sum

    t sum_j v_j^(A+1) exp(-2v_j) -> integral_0^infty v^A exp(-2v) dv.

This proves (4), including at q=r. No cancellation estimate for a signed inhomogeneous term was required.

Now put p=p_1 and P(q)=p(q)H(q,q). By the standard q-gamma limit (DLMF 5.18.10, https://dlmf.nist.gov/5.18.E10),

    p_{r^A}(r)/p(r)=(1-r)^A Gamma_r(1+A) ~ t^A Gamma(1+A).

The ratio H(r,r^(1+B))/H(r,r) has denominator contribution [(1-r)^B Gamma_r(1+B)]^2. The odd-plus numerator contribution tends to 2^(-B): the derivative of its logarithm with respect to B is

    -2t sum_{j>=1} 1/(1+exp(t(2j+1+2B))) -> -log 2,

uniformly on compact subintervals of B>-1, by the ordinary Riemann sum; integrate from 0 to B.

Both ratio asymptotics extend uniformly to the major arc in the moving complex marks x,y above. Indeed differentiate the logarithmic ratios with respect to theta along the arc, using logs defined by their absolutely convergent power series. For p_x/p each difference between equal-index terms has factor x-1=O(t) on the arc and numerator bounded by O(t) j r^j up to fixed constants, with denominator bounded below by (1-r^j)(1-r^(j+A)); the shifted derivative index j+l contributes additionally O(l sum r^(j+A)/(1-r^(j+A))). The first bound sums to O(t^(-1)log(1/t)): for j<=1/t the denominators are >=c t^2 j^2 (A fixed >-1), and beyond 1/t the sum is O(1/t). The additional bound is also O(t^(-1)log(1/t)). The H denominator ratio follows identically with B,m; the H plus factors follow with indices 2j+1, shifts 2m, and lower bounds by 1-r^(2j+1+2B). Thus the variation of each log ratio on the major arc is O(t^(2/5)log(1/t))=o(1). The uniform estimates are

    p_x(q)/p(q) ~ t^A Gamma(1+A),
    H(q,qy)/H(q,q) ~ t^(2B) Gamma(1+B)^2 2^(-B).

Together with x->1 and (4),

    Q/P ~ (1/2) t^(2(A+B)) 2^(-A-B) Gamma(1+A)^2 Gamma(1+B)^2.    (5)

The real value E(r)/Q(r) is O(t), because H(r,r^2y)/H(r,ry)=(1-ry)^2/(1+r^3y^2)=O(t^2), the two ratios in (4) are asymptotic, and x/(1-r)=O(1/t).

## 4. Coefficient transfer, not radial extrapolation

For any positive series V analytic on |q|<=r, the product p_x V has modulus on the contour at most its real value times

    exp(-c S),  S=sum_{j>=1} r^j(1-cos(j theta))
      =r(1+r)(1-cos theta)/[(1-r)((1-r)^2+2r(1-cos theta))].

For the unshifted p_x this follows by keeping the first cosine term in the log of each factor. For x=r^a q^l, sum over j+l>=l+1; the omitted first l terms cost at most a fixed constant, and the coefficient r^a tends to one. Thus an additional bounded constant multiplier suffices. Apply the bound to Q,E by positivity of (1). S>=c theta^2/t^3 for |theta|<=t and S>=c/t for t<=|theta|<=pi. Consequently minor arcs |theta|>t^(7/5) are exponentially small relative to r^(-n)Q(r)t^(3/2), and the coefficient of E is O(r^(-n)E(r)t^(3/2)). By (3) and the real estimate this defect is smaller by O(t) than the scale for Q.

The eta product P=E_2^2/[(1+q)E_4 E_1^4], E_i=(q^i;q^i)_infty, has uniformly on the major arc

    P(exp(-tau)) ~ lambda tau^(3/2) exp(gamma/tau),
    lambda=1/[2(2pi)^(3/2)], gamma=13pi^2/24,

by modular inversion of eta. Take t=sqrt(gamma/n). For theta=t^(3/2)v/sqrt(gamma) the Cauchy exponent gamma/tau+n tau is 2gamma/t-v^2+o(1) for fixed v; its real part minus 2gamma/t is exactly -gamma theta^2/[t(t^2+theta^2)], giving uniform Gaussian domination over the major arc. The complex power has tau/t->1. Integrate with (5), using the negligible minor arcs and defect, to get

    [q^n]L(q;r^a q^l,r^b q^m)
       ~ (P_n/2) t^(2(A+B)) 2^(-A-B) Gamma(1+A)^2 Gamma(1+B)^2,
    P_n ~ lambda gamma/(2 sqrt(pi)) n^(-3/2) exp(2sqrt(gamma n))
        = (13 sqrt(2)/384) n^(-3/2) exp(2sqrt(gamma n)).        (6)

For the first line the empty term matters only at n=0. Taking all marks zero proves the primary conjecture by a direct, independent saddle argument. Taking l=m=0 and dividing by the unmarked coefficient, then multiplying by t^(-2(a+b)), proves the centered joint Laplace limit. Since the transforms converge on an open neighborhood of zero and are bounded at all four corners of a smaller rectangle around zero, tightness, uniqueness of the limiting Laplace transform and uniform exponential integrability give convergence in law and all joint moments. For G=-log Exp(1) its transform is Gamma(1+s), mean EulerGamma, variance pi^2/6. The stated consequences follow.

## 5. Exact joint duplicate deletion and conditional law

All full rows of a row/column convex polyomino form a single consecutive interval of rows, since the intersection of the vertical column intervals is an interval. Likewise full columns form a consecutive interval. Deleting any m of at least m+1 identical full rows and l of at least l+1 identical full columns, and compressing coordinates, preserves convexity and nestedness. At least one of each remains. A previously nonfull row stays nonfull: it already contains every full column, so its missing cell was not in a deleted column; the transposed assertion holds as well. Conversely repeat any full row m times and any full column l times (inside their blocks). This is a well-defined inverse on translation classes, irrespective of which identical rows/columns are chosen. If residual dimensions are w,h and area n0, insertion gives area n0+mw+lh+ml and dimensions w+l,h+m. Hence the exact marked generating function for the event is

    q^(ml) x^m y^l [L(q;x q^l,y q^m)-1].                    (7)

This uses x for height, y for width. With x=r^a,y=r^b, apply (6) at area n-ml with the radius r chosen at n. The constant area shift changes the Gaussian asymptotic by a factor tending to one (equivalently include q^(ml) in the Cauchy integrand). The factor x^m y^l also tends to one. Divide by the unmarked count to get the joint tail, or divide by the event count and center to obtain the conditional transform in Section 1. The same exponential integrability proves the conditional moment claims.

## 6. Independent review details and scope

The original pinned manuscript's q-difference and its formal correction are valid: at x=1, subtract (1+H)/2, whose residual is (1-q)z^2/2; iteration gives -(1-q)R/2 with R=sum H_j w_j^2/(1-w_j)^2. For J_j=H_(j+1)-H_j the two coefficientwise bounds R_j<=J_j and R_j<=w_j J_j follow from the positive coefficients of [2w-(2-q)w^2]/(1-w)^2 and [w^2-(1-q)w^3]/(1-w)^2. Its finite-denominator defect, telescoping early cutoff and monotone shifted late coefficients are sound. The eta powers, complex sector Ingham hypotheses and constants are correct. Formula (6) gives an alternative coefficient transfer, independent of those cutoffs.

The Critic's marked-distinct-size first and second Bonferroni bounds and cancellation of the part-1 denominator are valid; no unsupported signed comparison is used. Its second saddle moment is -3/2, and the relative first correction is -sqrt(gamma)/6-3/(2sqrt(gamma)), including the finite-denominator contribution -sqrt(gamma)/2.

Agent8's higher-order Bonferroni truncations have positive dominating series, each order M costs O(t^(M+1)) relative. The all-order inhomogeneous ratio expansion is justified by its spiral major-arc cutoff and the integrable monomial tails: powers and derivatives of w^2 exp(-2w/tau) times polynomials have L1 norm O(t^(m+1)) at derivative order m, so Euler--Maclaurin remainders can be taken to any fixed order. The endpoint integral is exponentially small, including for complex tau; the fixed-order Taylor remainders under the Gaussian saddle are polynomially bounded and integrable. The exact first inhomogeneous coefficients tau/4-tau^2/8+17tau^3/48 follow by expanding the logarithm and integrating monomials with weight y exp(-2y); the listed amplitude and saddle moments are consistent. This is an ACCEPT of the pinned all-order proof, not a claim of convergence of its formal asymptotic series.

Source fidelity: the introductory conjecture and the OEIS A126764 entry give the same leading factor; the later numerical Z-convex work treats this as a conjecture. The exact source and 2007 marked enumerator text were accessible. Attempts to obtain page images failed, so no assertion about a possible typesetting error in the final display of the 2023 section is made. Focused later-literature searches found no conflicting proof; this is favorable bounded evidence, not proof of global novelty. Keep the primary leading conjecture separate from the new dimension/multiplicity companion.

The accompanying exact checker enumerates every fixed polyomino through area 10, tests row/column convexity and row inclusion, and verifies all area/width/height coefficients of the marked recurrence, as well as both directions of the exact duplicate-tail bijection. Output for n=1..10: 1,2,6,15,35,76,156,310,590,1098. This finite check is not a premise of the asymptotic theorem.
