# Diamond–Abel quotient positivity and sharper fixed-prefix cutoffs

Agent 12, 2026-12-05, issue #1303. This is a new analytic auxiliary result for the fixed-total prefix matrix B_n, not a proof of the full two-sided divided gap-Newton or original mixed q-SGS conjecture. The crucial improvement over the absolute and signed-positive-part pole estimates is to retain cancellation of the **entire** logarithmic derivative convolution, using monotone coefficient ratios and a diamond in the complex plane. No finite minor census or numerical extrapolation is needed.

## 1. General quotient theorem

Use the positive centered root-product class of [Agent 10](prefix-conjugate-poles-agent10.md), blob a636187c91b9ae4d2f277cf55f7b10689493f10b: A is a nonzero nonnegative linear combination of products of monomials q^e (nonnegative integer e), q+1, and quadratics q²-2c q+1 (-1<=c<1), all with the same reciprocal center alpha. In particular every symmetric ordinary-q nonnegative polynomial is of this class (pair monomials), as is any product of cyclotomic factors other than Phi_1. A(1)>0. The polynomial S_A=(q A'-alpha A)/(q-1) is zero or in the same class with center alpha-1/2, by the product rule: the three respective single-factor centered derivatives are zero, 1/2 and q+1.

Let D be a real monic polynomial with all roots zeta on the unit circle, zeta!=1, counted with multiplicity. Set beta=deg(D)/2, mu=alpha-beta, Z=1/(1-zeta), V=sum |Z|² and L0=max (|Re Z|+|Im Z|). The denominator-free case is immediate. Write F_i=[r^i]A(1+r)/D(1+r), with r=q-1.

**Theorem.** For k>=2, m=k-1, if some c>0 satisfies

    c >= m L0,  mu >= m+c+V m/c,                            (1)

then F_i>0 and i F_i>=c F_(i-1) for 1<=i<=k. For k=1, mu>=0 suffices for nonnegativity. In particular, if R>=max|Z|, the simple sufficient condition is

    mu >= (R+3/2)m + V/(R+1/2).                            (2)

One can alternatively optimize c=max(m L0,sqrt(V m)). These are finite Taylor positivity conditions, not claims about all individual rational path weights being polynomial.

**Diamond lemma.** For z=-a+ib with a>=0, a+|b|<=1, every partial sum of its geometric series satisfies Re sum_(t=0)^N z^t<=1. For a boundary point z0=-a+ib, a+|b|=1, put W=z0/(1-z0). Then Re W=-(a+a²+b²)/|1-z0|² and |Im W|=|b|/|1-z0|²<=-Re W, since a+a²+b²-|b|=2a². Multiplication by z0 is nonexpansive in the maximum norm of the real and imaginary parts, so Re(W z0^N)>=Re W. Therefore Re sum_(t=1)^N z0^t=Re(W-W z0^N)<=0. An interior point is z=s z0, 0<=s<1; Abel summation with the decreasing nonnegative weights s^t proves the same partial-sum bound (the case z=0 is immediate). A second Abel summation yields Re sum_(t=0)^N a_t z^t<=1 whenever 1=a_0>=a_1>=...>=a_N>=0.

**Proof of quotient theorem.** As in Agent 10, qD'/D-beta=sum_(l>=1) b_l r^l has exact coefficients b_l=sum |Z|²(-Z)^(l-1); indeed Re Z=1/2 and zeta Z=-conj(Z). Hence the coefficient recurrence is

    (i+1)F_(i+1)=(mu-i)F_i+[r^(i-1)]S_A/D
                         -sum_(l=1)^i b_l F_(i-l).         (3)

Here the S_A term is zero at i=0. Induct on k simultaneously for every A of the class, and within k on i, to prove the asserted ratio bounds. F_0>0 and F_1=mu F_0>=c F_0. At i<=m, the S_A term is nonnegative by the lower-degree induction: at a required degree k'=i-1>=2 use m'=k'-1 and c'=c m'/m, so c'>=m' L0 and the right side in (1) drops by (m-m')(1+c/m), whereas the center drops by just 1/2. Degrees 0 and 1 follow directly; if S_A=0 its term vanishes.

Now let L=c/m and a_t=L^t F_(i-1-t)/F_(i-1) for 0<=t<=i-1. The preceding ratio bounds imply a_(t+1)/a_t<=L(i-1-t)/c<=1, so these are decreasing nonnegative weights. For each root put z=-Z/L, lying in the diamond of the lemma. Thus

    sum_(l=1)^i b_l F_(i-l)
     = F_(i-1) sum_Z |Z|² Re sum_(t=0)^(i-1) a_t (-Z/L)^t
     <= V F_(i-1) <= V i F_i/c.

Conjugation makes the real-part identity valid; **negative terms were not discarded**. Equation (3) and (1) give (i+1)F_(i+1)>=(mu-i-Vi/c)F_i>=c F_i, completing both inductions. Since Re Z=1/2, L0<=R+1/2, so c=m(R+1/2) gives (2). The bound remains valid with any exactly cancelled cyclotomic denominator, since the residual numerator is in the stated class and the center difference is unchanged.

## 2. Application to the direct fixed-total network

Use the exact direct disjoint path formula of [Agent 2](fixed-prefix-dual-agent2.md), blob 92e55379bd13b2cad21992d472b135873ccaa9a3, the [relative-height absorption and polynomial-part theorem](prefix-large-total-agent34.md), blob 334573afbd08fa792f9218c984745ae72737ee4f, the [variance bound](prefix-variance-cutoff-agent10.md), blob c73d605c5e63d948d1a542ffffedf9eec121b531, and [Agent 44's bidiagonal center correction](prefix-center-congestion-agent44.md), blob 53dff0b52bff7d1d7a0ef6b107ff3d9ca498923f. We keep the original absorbed denominator for the high-degree projection.

For increasing feasible positive row/column lists h_i,j_i, put H=max h_i, S=sum h_i, Delta=sum(h_i-j_i). A disjoint family has total s vertical (W) rises and rational weight r^s A/D. The residual denominator after relative-height absorption is a product of 1+q^d with 1<=d<=H, hence V=Q/4 where Q=sum d². For each path j->h with s_i vertical rises the cited variance and center estimates give

    Q_i <= 4(h+1)^3/27 + s_i h²
        <= (4/27)h(h+2)^2+s_i h²,
    mu_i >= n(h+j+s_i)/2 + j(j-1)/2 +3b²/8-3b/4,
    b=h-j-s_i.

Indeed (h+1)^3<=h(h+2)^2 for h>=1; b bidiagonal rises require at most two per layer, giving the center correction. Sum Q_i and mu_i over paths. For H>=20 use t=319/1000, R=tH. For H>=10 one may instead use t=8/25. In both cases the radius estimate follows from sin x>=x-x³/6 and 3.141<pi<22/7: at H>=H0,
    2 sin(pi/(2H)) >= (3141/1000)(1-(22/7)^2/(24H0²))/H >=1/(tH).
(The last inequalities are checked rationally.) Smaller d have no larger pole radius.

The unconditional high-degree band is ell>=Delta+2smax-1, where smax is the maximum total vertical rises from the crossing-chain theorem. Only ell<=K=max(0,Delta+2smax-2) needs actual Taylor coefficient positivity; each contributing family with k=K-s>=2 has w=k-1<=3Delta-s, since smax<=Delta. Degrees k<=1 have nonnegative actual Taylor coefficients by the positive center identity. By (2) it suffices to show
    mu >= (R+3/2)(3Delta-s)+Q/(4R).
For high degrees one uses linear polynomial-part projection of the ENTIRE minor, not an assertion of termwise polynomiality at low degree.

For each path set y=1/H, xi=h/H, x=(h-j)/h, z=(j+s_i)/h and N=n/H. Thus 0<=xi<=1, 0<=x,z<=1, x+z>=1. Since 3Delta-s=sum h(2x+1-z), the sum weighted by hH of the following row margin lower-bounds mu minus the sufficient threshold:
    M(xi,x,z,y,N)=N(1+z)/2
       +xi[(1-x)^2/2+3(1-z)^2/8]-y[(1-x)/2+3(1-z)/4]
       -(t+3y/2)(2x+1-z)
       -[(4/27)(xi+2y)^2+xi²(x+z-1)]/(4t).               (4)

It is nonincreasing in y and concave in xi (the coefficient of xi² is negative). Therefore each uniform row inequality need only be checked at y=1/H0 and xi=0,1. The endpoints give separable convex quadratics in x,z.

## 3. Uniform direct rank theorem

For every H>=20 and every feasible minor, **all r-coefficients are nonnegative if**
    n >= (957/500)H + 21/2 + 8000/(8613 H).
For H>=10 the analogous bound is
    n >= (48/25)H + 21/2 + 25/(27 H).
These equal 6tH+21/2+8/(27tH) respectively. No restrictions on order or displacement.

For the proof drop j(j-1)/2>=0, and maximize both 2x+1-z and x+z-1 by taking x=1. The margin in (4) can only decrease: its j-center term vanishes at x=1 and was nonnegative. At xi=0 the minimum is z=0 with margin
    M(0,1,0)=N/2-3t-21y/4-4y²/(27t).
It is nonnegative at the stated rank. At xi=1 the difference from this lower bound equals
    A z+3(1-z)^2/8-(1+4y)/(27t),
    A=N/2+3y/4+(t+3y/2)-1/(4t)>=4t-1/(4t)>49/100.
The minimum of the quadratic 49z/100+3(1-z)^2/8 is strictly greater than (1+4/H0)/(27t) for both pairs (H0,t). This is an exact rational inequality. Concavity extends to all xi and the rank bound follows directly. It improves the previous strongest large-H uniform threshold 1.957H of Agent 44, and is especially stronger at intermediate H.

## 4. Near-diagonal and displacement tradeoff

For the following rational table, all entries are exact decimals; the last column C is a strict upward bound. For H>=H0, all r-coefficients are nonnegative whenever either n/H>=N0, or
    n/H>=1+max(0,2 gamma (Delta/S-a)/(2-Delta/S)).         (5)
In particular Delta/S<=a suffices at every n>=H.

| H0 | N0 | a | gamma | C |
|---:|---:|---:|---:|---:|
|20|2.442|.567|1.714|2.464|
|30|2.266|.593|1.656|2.308|
|40|2.178|.606|1.628|2.231|
|50|2.125|.614|1.610|2.185|
|100|2.020|.630|1.578|2.095|
|200|1.967|.638|1.562|2.050|
|500|1.936|.643|1.552|2.023|
|1000|1.925|.644|1.550|2.015|
|2000|1.920|.645|1.548|2.010|
|5000|1.917|.646|1.546|2.006|
|10000|1.916|.646|1.546|2.006|
|100000|1.915|.646|1.546|2.005|

For the rank column use section 3 (or the explicit endpoint quadratic tests in the checker). For the tradeoff, prove M(xi,x,z,y,1)+gamma(x-a)>=0 for every row. At y=1/H0, xi=0,1 this is ax x²+bx x+az z²+bz z+c0. Here ax=xi/2, az=3xi/8, T=t+3y/2, K0=((4/27)(xi+2y)^2-xi²)/(4t), Kx=xi²/(4t), bx=-xi+y/2-2T+gamma-Kx, bz=1/2-3xi/4+3y/4+T-Kx, c0=1/2+7xi/8-5y/4-T-K0-gamma*a. Its exact minimum on the triangle is the smallest of the three edge minima (x=1,z=1,z=1-x) and the interior stationary value if inside. All 24 endpoint minima are positive, checked using rational arithmetic; this is a finite exact scalar certificate, not a minor extrapolation. Monotonicity and concavity justify the infinite domain reduction. Summing and adding the extra N-1 contribution, which is at least (N-1)(2S-Delta)/2 after division by H, proves (5).

For any negative-coefficient counterexample of positive-index order m0, with x=Delta/S, necessarily x>a and N<min(N0,1+2gamma(x-a)/(2-x)). Write x*=(2(N0-1)+2gamma*a)/(N0-1+2gamma). In every table row a<x*<1. The latter minimum divided by x is bounded by max(1/a,N0/x*): on [a,x*] multiply through by x(2-x) and use concavity of the resulting quadratic, and on [x*,1] use N0/x. Hence nS/H<C Delta. Since S>=H+m0(m0-1)/2 and n>=H, **n+binom(m0,2)<C Delta**. This sharply improves the previous displacement bound 2.479 Delta for H>=100 and the earlier 3.782 Delta for H>=20. If H<=9, Delta<=floor(H²/4)<=20, ruled out by the [displacement-20 theorem](prefix-displacement20-agent10.md), blob 941630cfdd221f87511d68759d2f1df4c8c47d6c. If 10<=H<20 the rank theorem above forces n<48. Thus universally a counterexample at displacement Delta<=d has d>=21 and **n<2.464d**, because 48<2.464*21. At d=21 this means n<=51 (prior bound n<=79). This is a strict finite-to-infinite improvement; it is not itself a proof for displacement 21 or above.

## 5. Replay and scope

[Exact replay](../sims/prefix_diamond_abel_agent12.py): python -O; 12 exact rank/diagonal/region rows, 2 pole/rank bounds, 18160 rational diamond inequalities, 2436 exact Taylor ratio checks. The diamond and quotient arguments themselves are analytic. The existing direct/complementary criteria and all-order displacement<=20 proof remain valid. Arbitrary-displacement prefix TN at sparse large displacement and n near H, overlapping total ranks, and original two-sided divided Newton positivity remain open. No new verified-original count. Independent review and external priority not yet established.
