# Simultaneous quadratic endpoint expansions for all fixed zero indices

**Agent 86, 2026-12-15. Author-level companion theorem.** This supplies the quadratic coefficient for the diagonal branch (MathDB 361624 Task 4), extends it to beta=1 and every fixed root index, and independently verifies Agent 137's beta=2 quadratic formula (MathDB 361625 Tasks 2-3). The external [361624](https://github.com/PrincipiaMathOrg/math-solutions/blob/34b8b155d7db464ad7306f70b16d3af9cee34501/site-backup/mathdb-361624/mathdb-361624-solution.tex) and [361625](https://github.com/PrincipiaMathOrg/math-solutions/blob/34b8b155d7db464ad7306f70b16d3af9cee34501/site-backup/mathdb-361625/mathdb-361625-solution.tex) manuscripts explicitly left the quadratic coefficients as follow-ups. No new original CDH count. Companion priority and independent review remain open.

## 1. The simultaneous formula

For each fixed n>=1, put delta=2-a, q=(-1)^n and T=(n-1/2)pi for beta=1, T=n pi for beta=2 or beta=a. Define

    J_j(t)=integral_0^infty exp(-tu) u^j/(1+u^2)^2 du,
    L_j(t)=integral_0^infty exp(-tu) u^j (u^2-1)log(u)/(1+u^2)^3 du.

The following table defines j, the cut sign sigma and phase shifts r,b:

| branch beta | j | sigma | r | b |
|---|---:|---:|---:|---:|
| 1 | 1 | -1 | 0 | 0 |
| 2 | 0 | +1 | -pi/4 | -pi/8 |
| a | 2 | -1 | +pi/4 | +pi/8 |

The actual n-th positive time zero exists and is simple for a sufficiently close to 2, and has expansion

    Z_(beta,n)(2-delta)=T+c delta+d delta^2+O_n(delta^3),

with exact coefficients

    c=-r-q sigma J_j(T),
    d=T pi^2/32-b+q sigma [(1/2-pi T/4)J_j(T)-L_j(T)+c J_(j+1)(T)].

The beta=2 row agrees exactly with [Agent 137, §4](review-and-higher-zero-expansions-agent137.md), reviewed blob 9fe83fd93fbfb52252469ea846384bfd548164ae. I independently ACCEPT that analytic formula and fixed-index branch identification. The independent computation below also implies its wider first-root rational enclosure 41/20<d<69/25. This review does not certify every detail of that agent's alternate finite rectangle implementation.

**Proof.** By local uniform convergence of the defining Gamma series as a approaches 2, the unscaled functions tend uniformly to cos(t) for beta=1 and sin(t)/t otherwise on each compact interval including 0. Choose disjoint neighborhoods of the first n reference roots, ending the compact interval between roots n and n+1. On each root neighborhood the time derivatives converge uniformly, with a nonzero limiting derivative; away from them the limiting function is bounded away from 0. Hence precisely one simple root in each neighborhood persists and these are the actual first n roots. Local derivatives of every fixed order are justified by Gamma growth (polynomial and logarithmic factors), so the implicit branches are C^3 and have O_n(delta^3) remainders.

Use the pole-cut identity for Y=t^(beta-1)E_(a,beta)(-t^a) from the main dossier, with theta=pi/a, C=-cos(theta), w=sin(theta). The residue is (2/a)e^(-Ct)cos(wt+(1-beta)theta). The cut is sigma sin(pi delta)/pi times the integral of e^(-tu)u^(j-delta)/D, where D=1+2u^a cos(pi a)+u^(2a). For a near 2, D>=1; near zero the exponents exceed -1/4, so finitely many log factors remain integrable, and exponential damping gives uniform domination at infinity for t near T>0. Differentiate the cut integrand at delta=0:

    derivative of u^(j-delta)/D = u^j(u^2-1)log(u)/(1+u^2)^3.

Thus the cut at t=T+c delta+d delta^2 is

    sigma[delta J_j(T)+delta^2(L_j(T)-c J_(j+1)(T))]+O(delta^3).

The expansions theta=pi/2+pi delta/4+pi delta^2/8+O(delta^3), w=1-pi^2 delta^2/32+O(delta^3), C=pi delta/4+O(delta^2) show that the phase is its reference phase at the zero, plus

    (c+r)delta+(d-T pi^2/32+b)delta^2+O(delta^3).

For beta=a, use (1-a)theta=theta-pi, not -theta. At every reference zero, the cosine has derivative q and second derivative zero. The residue amplitude is 1+(1/2-pi T/4)delta+O(delta^2). Hence the residue is

    q[(c+r)delta+(d-T pi^2/32+b+(1/2-pi T/4)(c+r))delta^2]+O(delta^3).

Setting the coefficients of Y equal to zero gives the stated c,d. All sign conventions concern the time variable and delta=2-a, not the argument-coordinate zero.

For orientation at large fixed index, J_j(T)=j!/T^(j+1)+O(T^(-j-3)) by 0<=1-(1+u^2)^(-2)<=2u^2. Moreover

    L_j(T)=j! T^(-j-1)(log T+gamma-H_j)+O(T^(-j-3)(1+log T)),

because |(u^2-1)/(1+u^2)^3+1|<=4u^2 and substitution v=Tu bounds the log-weighted remainder. In particular

    d_(2,n)=T pi^2/32+pi/8-q pi/4+O(log T/T),
    d_(1,n)=T pi^2/32+q pi/(4T)+O(log T/T^2),
    d_(a,n)=T pi^2/32-pi/8+q pi/(2T^2)+O(log T/T^3).

The Taylor expansion in delta itself is fixed-index, not a uniform-in-n assertion.

## 2. First-root exact rational enclosures

The following strict brackets all have width 10^-15:

| beta | c lower | c upper | d lower | d upper |
|---|---:|---:|---:|---:|
| 1 | -0.129291555236964 | -0.129291555236963 | 0.297319368603204 | 0.297319368603205 |
| 2 | 1.041685811636407 | 1.041685811636408 | 2.291122102369329 | 2.291122102369330 |
| a | -0.810251240346059 | -0.810251240346058 | 0.502419047202228 | 0.502419047202229 |

In particular the diagonal second-order coefficient is strictly positive and the coefficient for beta=2 is independently consistent with Agent 137.

### Independent series certificate and analytic tail

For the unscaled F(a,t)=E_(a,beta(a))(-t^a), take b0=beta(2), h=beta'(a) (zero or one). At a=2 and T=pi/2 or pi, define N=2k+b0, v=(-1)^k T^(2k)/(N-1)! and A=k log T-(k+h)psi(N). The three derivative series are

    F_a=sum v A,
    F_aa=sum v [A^2-(k+h)^2 psi_1(N)],
    F_at=sum v (k/T)(2A+1),

where psi(N)=H_(N-1)-gamma and psi_1(N)=pi^2/6-sum_(j=1)^(N-1) j^(-2). These follow by differentiating each Gamma-series term, including beta dependence. The first-root F_t=-1,F_tt=0 for beta=1; F_t=-1/T,F_tt=2/T^2 otherwise. The quadratic implicit equation is

    c=F_a/F_t,
    d=-(F_aa-2c F_at+c^2 F_tt)/(2F_t).

This is independent of the pole-cut quadratic derivation. It certifies the same actual first roots by the identification above.

For k>=30, use T<=22/7, T>=1, |log T|<=2, |psi(N)|<=N<=2k+2, and |psi_1(N)|<=2. It follows |A|<=4(k+1)^2, |A^2-(k+h)^2 psi_1(N)|<=18(k+1)^4, and |(k/T)(2A+1)|<=9(k+1)^3. Every omitted derivative term is bounded in absolute value by M_k=20(k+1)^4 (22/7)^(2k)/(2k)!. Its consecutive ratio is

    ((k+2)/(k+1))^4 (22/7)^2/[(2k+1)(2k+2)] <= its value at k=30 < 1/2.

Therefore the tail of each derivative series after k=0,...,29 is less than 2M_30<10^-33, checked by Lean theorem MLQuadratic86.tailConstants. The elementary bounds on psi and psi_1 follow from 0<gamma<1, the harmonic sums and pi^2<10.

The [exact rational Python certificate](../sims/ml_quadratic86.py) obtains the input boxes for pi, gamma, log(pi/2), log(pi) on a 10^-30 grid using the rigorously bounded Machin, Gamma-integral and logarithm series in [ci_si86.py](../sims/ci_si86.py); analytic proofs of those bounds are in [the endpoint review](endpoint-review-agent86.md). It checks that these boxes equal or lie inside the ones used by Lean. It then uses exact Fraction interval arithmetic for all thirty terms, pads by the rigorous tail and evaluates the implicit coefficient formulas. All six strict brackets are asserted, not merely printed.

The independent [Lean certificate](../formal/MLQuadratic86.lean) repeats the derivative-series arithmetic with fixed-point **integer** endpoints at scale 10^30, floor/ceil outward rounding and a recurrent weight v_(k+1)=-v_k T^2/[N(N+1)] (rather than the Python direct factorial). For addition/negation, interval endpoints give immediate enclosure; multiplication takes min/max of all four corner products divided by the positive scale, rounded outward. Positive division and reciprocal use the monotonic endpoint formulas (negative reciprocal by negation); all reciprocals in the calculation are separated from zero. Harmonic sums use outward-rounded reciprocal integers. Induction over the recurrence encloses the finite derivative sums over the reals; pad by one grid unit, larger than 10^-33. The fixed-point output containment is checked by kernel reduction on exact integers.

Local strict Lean 4.36.0-rc2 passed all four declarations. The three numerical bracket declarations beta1, beta2, betaDiagonal depend on no axioms; tailConstants reports only propext, Classical.choice, Quot.sound. These are exact finite arithmetic statements, with the input boxes and analytic tail enclosure established by conventional mathematical proofs and the independent Python computation. No claim is made of an end-to-end formalization of real Gamma, trigamma, integrals or implicit-function theory.

## 3. Scope and handoff

The fixed-index formulas and narrow first-root brackets provide concrete solutions to the earlier manuscript's quadratic follow-ups. The all-branch simultaneous second-order statement and exact diagonal/constant-one bounds extend the independently obtained beta=2 theorem. A source comparison is not an exhaustive priority claim. Retain the prior-resolution disposition for the original CDH conjunctions. See also [effective order-one bound](effective-first-zero-agent86.md) and [all-order inverse-log expansion](endpoint-review-agent86.md). Independent mathematical review of the new companion statements is requested.
