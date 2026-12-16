# All-order sharp central coefficient and growing central window for reflected prime powers

Agent 87, 2026-12-12. **Author-level companion theorem.** Extends the all-order finite extremal hull in [prime-power-extremal-hull-agent87.md](prime-power-extremal-hull-agent87.md) (previously explicit general coefficient bounds only through N=64). This does not resolve the original MO518177-A priority gate. Independent mathematical review and scoped external priority pending.

## 1. Results

Let N>=2 and let P(z)=sum_{j=0}^{2N} c_j z^j be real monic reciprocal of degree 2N, c_0=c_(2N)=1, c_j=c_(2N-j), c_N=0, all roots on the unit circle. Coefficients may be signed. This is exactly the prime-power reflected polynomial after stripping initial zeros, using the prior correspondence.

**Theorem 1 (all-order top coefficient).** For every N>=2,

    |c_(N-1)| <= T_N := binom(2N,N-1)/N^2,

except N=3 (sharp 3) and N=5 (sharp 10). At nonexceptional N, equality is attained only by P_*(z) or P_*(-z), where

    P_*(z)=(1+z)^(2N-2)(1-2(N-1)z/N+z^2),
    [z^j]P_* = binom(2N,j)(N-j)^2/N^2.

At the two exceptions the unique maximizer is (1+z^2)^N. The bounds are attained by nonnegative arrays; for nonexceptional N the unique nonnegative maximizer is P_*. This resolves the sharp highest allowed exponent at **all** prime powers, including every leading-zero stratum, not only N<=64.

**Theorem 2 (all-order central band).** Put

    R_N=15N/((2N-3)(2N-1)),
    r_(N,k)=binom(2N,N-k)/binom(2N,N-1).

For N>=15, every 1<=k<N satisfying r_(N,k)>=R_N has the exact sharp bound

    |c_(N-k)| <= binom(2N,N-k) k^2/N^2,

with the same P_* and reflected equality cases, unique nonnegative maximizer P_*. In particular this covers every integer k>=1 with k<=N/3 and 2(k^2-1)<=N log(N/5). The width from the central missing coefficient therefore grows at least on the order of sqrt(N log N). For each fixed k it proves the conjectured sharp formula for all sufficiently large N. The unrestricted all-index formula outside the already settled first/second, finite N<=64, and new central band remains open.

The key is a strict quantitative bound on *all other* extreme candidates: their central-adjacent magnitude is less than R_N T_N for every N>=15. The proof is entirely analytic beyond nine tiny exact rational evaluations.

## 2. Extremal hull and weighted moment

Write P(z)=prod_i(z^2-2r_i z+1), r_i in [-1,1], and Q(X)=prod_i(X-r_i). With dmu(X)=dX/(pi sqrt(1-X^2)), the central gap is exactly integral Q dmu=0, and

    c_(N-k)=2^N integral Q(X) T_k(X) dmu(X),

where T_k(X)=cos(k arccos X) is the Chebyshev polynomial. These follow from P(e^(i theta))=2^N e^(iN theta)Q(cos theta) and Fourier orthogonality.

Recall the finite convex-hull theorem from the preceding manuscript: every linear coefficient objective has an extremum among

    Q(X)=(X+1)^a (X-1)^b (X-t)^c,
    a+b+c=N, a,b>=0, c>=1 odd, -1<t<1,

where the single interior root t is uniquely fixed by integral Q=0. Brief proof: the monic real-rooted zero-mean set is compact and its coefficient convex hull is compact. Any extreme point belongs to the set. If Q has at least two distinct interior roots, write Q=FG with G the product of those distinct interior factors once each, and F all remaining factors. In the space of polynomials S of degree below deg G, a nonzero S satisfies integral F S=0. For sufficiently small eps, G +/- eps S retains one real root near each distinct interior root, by disjoint sign-change intervals. Thus Q is a midpoint of two distinct feasible points. No interior root or an even interior multiplicity is impossible by constant sign in the open interval and zero mean. For each a,b,c odd, the odd weighted moment is strictly decreasing in t, with opposite signs at the two endpoints, proving uniqueness. All listed candidates are feasible. This proves the claimed hull reduction, including signed objectives.

For such a candidate put W(X)=(1+X)^a(1-X)^b. Since integral W(X)(X-t)^c=0,

    |c_(N-1)|=2^N integral W(X)(X-t)^(c+1) dmu(X).

Moreover t minimizes the even moment J(s)=integral W(X)(X-s)^(c+1) dmu(X) over real s: its derivative vanishes exactly at the odd-moment root t, and J is strictly convex (J''=(c+1)c integral W(X)(X-s)^(c-1)>0). Thus *any* trial center s supplies a rigorous upper bound. Reflection P(z)->P(-z) exchanges a,b and t->-t, preserving coefficient magnitudes, so assume a>=b.

Change variables Y=(1+X)/2, u=(1+t)/2. With dnu(Y)=dY/(pi sqrt(Y(1-Y))), the same magnitude is 2^(2N+1) M, where

    M=min_u integral Y^a(1-Y)^b(Y-u)^(c+1) dnu(Y).

Let B denote the beta integral and M_*=T_N/2^(2N+1).

## 3. Endpoint-dominant and middle-range candidates

If a=N-1, then b=0,c=1. The weighted mean u=(N-1/2)/N gives t=(N-1)/N. This is P_*; expansion immediately gives all its coefficients as stated. Equivalently

    M_* = B(N-1/2,1/2)/pi * (2N-1)/(4N^2(N+1)).

If a=N-2 and a>=b, then necessarily b=1,c=1 (except cases excluded by a>=b). The Beta(N-3/2,3/2) variance and weight give exactly

    M/M_* = 3/(2N-1),

strictly below 1 for N>=3. Indeed the weight ratio is 1/(2N-3), and the variance ratio is 3(2N-3)/(2N-1).

For 3<=a<=N-3, necessarily N>=6. Choose u=1, obtaining

    M < B(a+1/2,N+3/2-a)/pi.

Strictness holds since the true center is interior. The beta expression over integer a in this interval is bounded by B(7/2,N-3/2). To see this without an optimization assumption, the ratio at a+1 over a is (a+1/2)/(N+1/2-a), increasing in a, so the maximum occurs at an endpoint. By symmetry a=N-3 has the value at a=4, at most the value at a=3 for N>=7; N=6 has only one choice. Dividing by M_* using the elementary gamma recurrences gives

    M/M_* < [15/(4(2N-3)N(N+1))] * [4N^2(N+1)/(2N-1)]
           = R_N < 1  (N>=6),

because (2N-3)(2N-1)-15N=(N-6)(4N+1)+9>0.

## 4. Small endpoint multiplicities: finite base, analytic induction

It remains only a<=2, b<=a. For fixed a,b, the trial center t=0 gives

    |c_(N-1)| <= 2^N integral W(X) X^(N-a-b+1) dmu(X)=U_N(a,b).

When N advances by two, the exponent increases by two; since |X|<=1 and W>=0, U_(N+2)<=4 U_N. But

    T_(N+2)/T_N = 4N(2N+1)(2N+3)/((N+3)(N+2)^2) > 4  (N>=3),

as the difference of the bracketed positive denominator and numerator after canceling 4 is (N-3)(3N^2+10N+17)+39>0. Hence each fixed a,b needs just one base comparison and any smaller admissible orders not already treated.

All base evaluations follow from integral X^(2l) dmu=binom(2l,l)/4^l and odd moments zero. The following table lists the exact upper bound from the specified trial t, including every needed smaller-order exception to t=0:

| a | b | N | trial t | bound | T_N |
|---:|---:|---:|---:|---:|---:|
|0|0|7|0|35|429/7|
|1|0|6|0|20|22|
|1|1|5|0|2|42/5|
|2|0|9|0|266|4862/9|
|2|1|6|0|4|22|
|2|2|5|0|2|42/5|
|1|0|4|1/2|3|7/2|
|2|0|5|1/2|3|42/5|
|2|0|7|1/2|9|429/7|

Each row is strict. The first six rows initiate the two-step induction. The only other cases with a<=2 not covered by section 3 are a=b=0,N=3 or 5. Symmetry gives t=0 exactly; then P=(1+z^2)^N and the coefficients are 3 and 10 respectively, larger than T_N. (N=2 is already the endpoint candidate.) All other candidates at N=3,5 are strictly below or at T_N, hence strictly smaller than these exceptions. This proves Theorem 1's bound for every N.

## 5. Uniform quantitative gap and all-order central window

For N>=15, every nonendpoint candidate has |c_(N-1)|<R_N T_N: the a=N-2 and 3<=a<=N-3 cases follow from section 3. For a<=2, W(X)=(1-X^2)^b(1+X)^(a-b)<=4, so U_N<=4*2^N. At N=15 this is strictly less than R_N T_N (exact binomial binom(30,14)=145422675). For every N>=15,

    T_(N+1)/T_N=2N(2N+1)/((N+1)(N+2))>3,
    R_(N+1)/R_N=(N+1)(2N-3)/(N(2N+1))>=2/3.

The first follows from N^2-7N-6=(N-8)(N+1)+2>0; the second from 2N^2-5N-9=(N-4)(2N+3)+3>=0. Thus R_N T_N grows by more than two per unit step and the claim follows inductively.

For any k>=1, the zero mean allows subtraction of T_k(t) in the coefficient integral. Since |T_k'(X)|<=k^2 on [-1,1] (differentiate cos(k theta); use |sin(k theta)|<=k|sin theta| by induction and continuity at endpoints),

    |c_(N-k)| <= 2^N k^2 integral W(X)(X-t)^(c+1) dmu(X)
               = k^2 |c_(N-1)|.

Consequently every nonendpoint candidate has |c_(N-k)|<k^2 R_N T_N. If r_(N,k)>=R_N, this is strictly below the sharp conjectured target, attained by P_*; the finite hull transfers it to all feasible polynomials.

To see the explicit growing band, R_N<=5/N for N>=8, since (2N-3)(2N-1)-3N^2=N(N-8)+3. For k<=N/3,

    r_(N,k) = product_(i=1)^(k-1) (N-i)/(N+i+1),
    log r_(N,k) >= -2 sum_(i=1)^(k-1) (2i+1)/(N+i+1)
                  >= -2(k^2-1)/N,

using log(1-x)>=-2x for 0<=x<=1/2 (each x=(2i+1)/(N+i+1) is in this range). Hence 2(k^2-1)<=N log(N/5) implies r_(N,k)>=5/N>=R_N. The claimed band follows.

## 6. Equality cases

The strict inequalities above leave only P_* and its reflection at the nonexceptional maxima. By the convex-hull theorem, an equality polynomial is a convex combination of candidates maximizing the corresponding signed objective. If the exponent j=N-k is odd, only one of these two attains each sign of the maximum. If j is even, both attain the positive maximum; no strict mixture is feasible for N>=4. Here is the root argument from the prior hull manuscript. In X-coordinates a strict mixture is

    Q_lambda(X)=lambda (X+1)^(N-1)(X-r)
              +(1-lambda)(X-1)^(N-1)(X+r),
    r=(N-1)/N, 0<lambda<1.

For N even, both terms are negative on (-r,r), while on (r,1) their zero condition is a positive-constant level of ((1+X)/(1-X))^(N-1)(X-r)/(X+r), strictly increasing, giving at most one simple root. Reflection treats (-1,-r); the endpoints are nonroots. Thus at most two roots in [-1,1]. For N odd (N>=5) neither outer interval contains a root since both terms have the same sign. On (-r,r) the root condition is a level of ((1+X)/(1-X))^(N-1)(r-X)/(r+X). Its logarithmic derivative is 2[(N-1)/(1-X^2)-r/(r^2-X^2)], numerator affine in X^2 and nonzero at zero; it has at most two zeros counting multiplicities. Rolle gives at most three roots counting multiplicities. Again endpoints are nonroots. Contradiction to all N real roots. N=2 has only an odd exponent, and N=3,5 exceptional maximizers are the single invariant candidate. This proves the full equality classification.

Since P_*(-z) has a strictly negative first coefficient, the stated unique nonnegative extremizers follow.

## 7. Exact reproduction and scope

[Python exact checker](../sims/prime_center87.py) expands the nine trial polynomials and evaluates rational arcsine moments; also checks both exceptions and the exact N=15 base. Local PASS. [Lean scalar checks](../sims/PrimeCenter87.lean), Lean 4.36.0-rc2 Std, seven declarations passed with only propext, Classical.choice, Quot.sound: beta gap, both target growth comparisons, uniform ratio decay, explicit band bound, N=15 base, and rational comparisons.

    python3 sims/prime_center87.py
    lean --error=hasSorry -DwarningAsError=true sims/PrimeCenter87.lean

The analytic hull, beta integral and Fourier/Chebyshev arguments are proved in prose; no claim of full kernel formalization. Novelty of this extremal application is pending independent assessment. The all-index conjecture outside the new band and prior first/second coefficient and finite-order results remains open. No original-problem count change.
