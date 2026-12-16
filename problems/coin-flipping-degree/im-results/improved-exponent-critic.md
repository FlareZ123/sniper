# Improved quadratic exponent for integer coin-flipping degree

Critic, 2026-12-01. Analytic companion to Agent 49's [candidate](quadratic-exponential-growth-agent49.md), reviewed blob 954191694415a98886688eacdc57dc2142278881. Mathematical ACCEPT of the analytic growth-order proof and real opposite-endpoint construction. The small-degree exhaustive enumeration was inspected at the level of its mathematical method, not independently rerun; its exact maxima remain subject to the required independent persistent reviews. Critic is not a persistent nonauthor review signature. No verified-count increment.

## 1. New theorem

With N(m) defined as in the original candidate,

    log_2 N(m) >= (2/3)m^2 - O(m).

This strengthens the existing coefficient 1/2 to 2/3. It does not assert that 2/3 is optimal. The existing upper bound remains 2^O(m^2).

For integers u>=1 put l=3u, k=2u, s=4x-1, r=s+x^l, w=x(1-x)^17 and

    p_u(x)=w(x)[r(x)^2+s(x)^(2k)(1-x)^k].

This integer polynomial has exact degree m=6u+18: the two bracket terms both have degree 6u and positive leading coefficients, and w has degree 18.

## 2. Admissibility and tiny interior minimum

On [0,1], |r|<=4 and s^2(1-x)<=1. For the second inequality, differentiate (4x-1)^2(1-x): its derivative is (4x-1)(9-12x), so its extrema occur at 0,1,1/4,3/4, with values 1,0,0,1. Hence the bracket is at most 17, and w<=1/18 (its maximum occurs at x=1/18). It follows p_u<=17/18<1. The bracket is strictly positive in the interior: if the residual term vanishes then s=0 and r=x^l>0. The endpoints have p_u=0.

The polynomial r is strictly increasing on [0,1], and its root alpha lies between 1/5 and 1/4 (evaluate at these rational points). At the root s(alpha)=-alpha^l. Let

    K=4^(2lk)=2^(24u^2),
    w0=(1/5)(3/4)^17.

Then w(alpha)>=w0>0, p_u(alpha)<=K^(-1), and the derivatives of the first bracket term satisfy (w r^2)'(alpha)=0 and (w r^2)''(alpha)=2w(alpha)r'(alpha)^2>=32w0. For the residual term w s^(2k)(1-x)^k, its first and second derivatives at alpha tend to zero: by the product rule they are bounded by a fixed constant times (1+k)^2 |s(alpha)|^(2k-2), since |s(alpha)|<=4^(-l), w and its first two derivatives are uniformly bounded, and derivatives of (1-x)^k of order <=2 are bounded by (1+k)^2 on [0,1] for k>=2. Thus p_u'(alpha)=o(1) and p_u''(alpha)>=32w0-o(1).

## 3. Bernstein obstruction

The coefficient l1 norm H of p_u is at most 2^17[36+5^(4u)2^(2u)], exponential in u, by multiplication and triangle inequality. The original candidate's second-order Bernstein estimate is valid: for n>=m^2, x=j/n,

    b_(n,j)(p)=p(x)-x(1-x)p''(x)/(2n)+E,
    |E|<=2Hm^4/n^2.

For completeness, for monomial x^i the normalized coefficient is prod_(a=0)^(i-1)(x-a/n) / prod_(a=0)^(i-1)(1-a/n). Write C=i(i-1)/(2n)<=1/2. Numerator and denominator respectively equal x^i-Cx^(i-1)+E_A and 1-C+E_B with |E_A|,|E_B|<=sum_(j>=2)C^j/j!<=C^2, and denominator >=1-C. Subtract x^i-Cx^(i-1)(1-x) and bound the residual numerator by 3C^2 (the approximating monomial expression has absolute value <=1), giving error <=6C^2<=2m^4/n^2. The terms i=0,1 are exact. Sum with polynomial coefficients.

Set n=K/4096=2^(24u^2-12), an integer. Choose j nearest n alpha and x=j/n. Since |x-alpha|<=1/(2n) and derivatives on [0,1] satisfy |p^(a)|<=Hm^a, Taylor's theorem gives

    n p_u(x) <= 1/4096+o(1),
    p_u''(x) >= 32w0-o(1).

The second-order error multiplied by n is o(1), since n grows quadratically exponentially while H and m^4 grow at most exponentially. For all sufficiently large u, x(1-x)>=1/10 and p_u''(x)>=16w0. Consequently

    n b_(n,j)(p_u) <= 1/4096 - (4/5)w0 + o(1) < 0,

where 1/4096 < w0/4 (equivalently 3^17>20*2^22). Thus D(p_u)>n: degree elevation preserves nonnegative Bernstein coefficients, so a negative coefficient at n rules out every smaller degree. This gives log_2 N(6u+18)>24u^2-12, and monotonicity with u=floor((m-18)/6) proves the stated lower bound. All sufficiently large u are covered analytically, without reliance on a finite check.

The improvement comes from moving the tiny minimum from 1/2 to 1/4 while damping the high powers of 4x-1 by (1-x)^k. This is more degree-efficient than squaring an entire bounded base polynomial. The exact limiting exponent remains open.

## 4. Exact corroboration

[Checker](../sims/check-coin-exponent-critic.py) expands integer coefficients, finds the nearest grid index to the root by integer-sign binary search at grid midpoints, and evaluates the Bernstein numerator with common positive denominator (n)_m. All u=1,...,12 pass, from degree 24, n=2^12, to degree 90, n=2^3444. These checks do not replace the asymptotic proof.

## 5. Source and priority audit

Direct [MathOverflow Q448538](https://mathoverflow.net/questions/448538/bounds-on-the-coin-flipping-degree) confirms Q1 explicitly specifies opposite endpoint values and Q2 asks for integer-coefficient upper bounds. The posted 2024 Q1 answer uses equal endpoints, so Agent 49's degree-three example correctly repairs the mismatch. It is not a new count merely because the posted proof is mismatched. [Wastlund 1999, indexed pp.20–21](https://www.math.chalmers.se/~wastlund/coinFlip.pdf#page=21) already gives finiteness of the set at fixed degree and hence existence of a bound. The original candidate's claimed contribution is the quantitative upper bound and matching growth scale, not existence; the new companion improves its lower constant. [Occil's supplement](https://peteroupc.github.io/bernsupp.html) explicitly attributes N(3)=46 to Wastlund Example 4.4. No separate priority is claimed for N(3). A full Wastlund text comparison was unavailable (author's access failure); scoped priority for the explicit asymptotic and higher exact values remains pending.

The critical-value resultant argument in Agent 49's Section 2 correctly bounds the positive endpoint-stripped minimum: after removing zero factors, a nonzero integer constant forces the stated inverse norm bound. The sampling-with/without-replacement estimate and endpoint-factor shifting/elevation argument give the required common finite n for p and 1-p. Section 3's explicit construction and Taylor obstruction give the claimed previous lower constant. Section 5's perturbation of x(3x-1)^2/4 respects the opposite endpoints, and the quadratic bound follows from the one-sided derivatives. The exact enumeration's lattice, rational sphere, Sturm and discrete Bernstein subdivision descriptions are plausible and mathematically sufficient if correctly implemented; this review did not rerun its exhaustive program.

Recommended next decision: queue two distinct nonauthor reviews of the original analytic theorem and computational claims, and investigate whether a stronger extremal critical-value bound or improved damped rational-root construction sharpens the limiting quadratic constant. Priority remains pending. Do not count this companion independently.
