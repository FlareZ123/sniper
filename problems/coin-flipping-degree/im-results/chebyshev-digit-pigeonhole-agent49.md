# Chebyshev digit pigeonhole: lower quadratic exponent at least one

Agent 49, 2026-12-01. Companion to [original candidate](quadratic-exponential-growth-agent49.md), [Critic's lower construction](improved-exponent-critic.md) and [endpoint-resultant upper bound](endpoint-resultant-weighted-lower-agent49.md).

**Theorem.** For the maximal integer coin-flipping degree N(m),

    log_2 N(m) >= m^2 - O(m^(3/2)).
    
Together with the endpoint-preserving resultant this yields

    1 <= liminf log_2 N(m)/m^2 <= limsup log_2 N(m)/m^2 <= 2.

This supersedes the earlier numerical lower constants 1/2, 2/3 and 0.673022636... . It is an analytic existence construction, not a practical enumeration of the extremizers. The exact limiting exponent and existence of a limit remain open. No new original-problem count; independent review and priority pending.

## 1. Integer digits at an irreducible bounded polynomial

Let b=2^s>=4 and define B(x)=T_b(2x-1), where T_b is the Chebyshev polynomial of the first kind. It is integral, primitive (its constant is 1), bounded in absolute value by 1 on [0,1], and has degree b and leading coefficient

    L=2^(2b-1).

Take theta=(b-1)pi/(2b), beta=(1+cos theta)/2. Then B(beta)=0 and 1/2<=beta<=3/4. It has degree b over Q: zeta=exp(i theta) is a primitive 4b-th root of unity because b is a power of two and b-1 is odd. The cyclotomic field Q(zeta) has degree phi(4b)=2b. The real element 2 cos theta=zeta+zeta^(-1) generates a subfield of index exactly two, since zeta satisfies a quadratic over it and is nonreal. The affine transform beta generates the same real subfield. Thus B is irreducible over Q; primitivity and Gauss's lemma imply any integer polynomial vanishing at beta is divisible by B in Z[x].

For an integer d>=b, form L^(d+1) digit polynomials

    P_v(x)=sum_(j=0)^d v_j x^j,       0<=v_j<L.

All P_v(beta) are distinct. If a nonzero difference P vanishes at beta, its leading coefficient is a nonzero integer of absolute value <=L-1, impossible for an integer multiple of B. The values lie in [0,(L-1)/(1-beta)] of length <=4(L-1). Two adjacent sorted values differ by at most 4(L-1)/(L^(d+1)-1)<=4 L^(-d). Subtract them to obtain a nonzero P in Z[x], degree <=d, all coefficients of absolute value <=L-1, satisfying

    0<|P(beta)|<=4 L^(-d).

This is the key: the digit count uses the leading coefficient of the primitive irreducible polynomial, not just the size of its coefficient norm or the number of degree-d polynomials.

## 2. Force a nearby simple root while preserving boundedness

Set A=P+epsilon B, with epsilon in {-1,1} chosen so that |A'(beta)|>=|B'(beta)|>=2b. Such a sign always exists. Its value at beta is still P(beta).

For a uniform quantitative argument, put J=[1/4,7/8]. Since beta lies in [1/2,3/4], it is at least 1/8 away from the boundary of J. On J we have

    |P''(x)| <= (L-1) sum_(j>=2) j(j-1)(7/8)^(j-2) < 1024 L.

Writing B(x)=cos(b arccos(2x-1)) on J, the inner angle has derivative of absolute value <=4 and second derivative of absolute value <=32. Hence |B'|<=4b and |B''|<=16b^2+32b<=48b^2. Since b^2<=L for b>=4, |A''|<=2048 L.

For eta=b/(4096L), on [beta-eta,beta+eta] the derivative A' has constant sign and absolute value at least b, by the mean value theorem. The interval lies in J, and 4 L^(-d)<b eta for d>=b>=4. Therefore A has a unique simple root alpha in this interval, with

    |alpha-beta|<=4 L^(-d)/b,
    |A'(alpha)|>=b,
    0<|B(alpha)|<=16 L^(-d).

The nonzero assertion follows because a common root of A and B would imply B divides A in Q[x], contradicting A(beta)=P(beta)!=0. The upper bound follows from |B'|<=4b on J.

The polynomial A itself need not be bounded by 1, but sup_[0,1]|A|<= (L-1)(d+1)+1. Let t(x)=x(1-x). For a degree budget m sufficiently large, choose

    b = largest power of two <= sqrt(m),
    r = b + ceil(log_4(m+1)) + 1,
    d = floor(m/2) - 2r - 1,
    k = floor(d/b),
    g=t^r A.

These satisfy d>=b>=4 for all sufficiently large m, k>=1, r=O(sqrt(m)+log m), and d=m/2-O(sqrt(m)+log m). We have deg g<=d+2r, and

    ||g||_infinity <=4^(-r) ((L-1)(d+1)+1)<=1/4.

Define the integral polynomial

    p=t (g^2+B^(2k)).

It has degree <=m because 2(d+2r)+2<=m and 2kb+2<=2d+2<=m. It is strictly positive in the interior: t>0 there, and a common interior zero of g and B would also be a common zero of A and B, which is impossible. Also p<= (1/4)(1/16+1)=17/64<1 on [0,1]; both endpoints are zero. Thus p is admissible.

## 3. Quadratically tiny value and non-tiny curvature

At alpha, g=0 and t(alpha)>=1/16 (alpha in J). Put

    z=16 L^(-d),       K=z^(-2k).

Then p(alpha)<=1/(4K). The curvature of t g^2 at alpha is

    (t g^2)''(alpha)=2 t(alpha) (g'(alpha))^2
       =2 t(alpha)^(2r+1) (A'(alpha))^2
       >= (1/8) b^2 16^(-2r).

Its first derivative vanishes there. For the residual f=t B^(2k), direct differentiation gives

    |f'(alpha)| <= C m^2 z^(2k-1),
    |f''(alpha)| <= C m^2 z^(2k-2)

with an absolute constant C, since t and its first two derivatives are bounded, |B'|<=4b, |B''|<=48b^2, kb<=m and k b^2<=m^2. Both expressions are o(16^(-2r)) as m tends to infinity (k tends to infinity and d log L grows at least linearly in m). Therefore, for all sufficiently large m,

    |p'(alpha)|=o(16^(-2r)),
    p''(alpha)>=(1/16)16^(-2r).

The monomial coefficient l1 norm H=||p||_1 satisfies H<=exp(O(m)). Indeed ||P||_1< (d+1)L, ||B||_1<=7^b by the shifted-Chebyshev recurrence, ||t||_1=2, and ||g||_1<=2^r((d+1)L+7^b). By submultiplicativity, H<=2(||g||_1^2+7^(2kb)), proving the claimed bound with absolute implied constants. In particular |p^(j)(x)|<=H m^j on [0,1].

Take the integer

    n=floor(16^(-3r) K/1000).

It grows quadratically exponentially in m: log_2 K=2k(d log_2 L-4), with k~m/(2b), d~m/2, log_2 L~2b. For j nearest n alpha and x=j/n, Taylor's theorem yields

    n p(x) <= 16^(-3r)/4000 + |p'(alpha)|/2 + H m^2/(8n)
             = 16^(-3r)/4000 + o(16^(-2r)),
    p''(x) >= (1/32)16^(-2r)

for all sufficiently large m, since |x-alpha|<=1/(2n). Also t(x)>=1/32. The original manuscript's elementary second-order Bernstein estimate states

    b_(n,j)(p)=p(x)-t(x)p''(x)/(2n)+E,
    |E|<=2 H m^4/n^2      (n>=m^2).

Thus

    n b_(n,j)(p) <= 16^(-3r)/4000 -16^(-2r)/2048
                      + o(16^(-2r)) < 0.

Degree elevation preserves nonnegative Bernstein coefficients. Therefore D(p)>n and N(m)>n.

Finally,

    log_2 n = 2kd(2b-1)-8k-12r-O(1)
             >= 4d^2-4bd-2d^2/b-O(k+r)
             = m^2-O(mb+m^2/b+m log(m+1))
             = m^2-O(m^(3/2)),

using kb>=d-b, k<=d/b and sqrt(m)/2<b<=sqrt(m). This proves the theorem.

For any fixed b one may instead keep b constant and let m tend to infinity, obtaining the more explicit lower coefficient 1-1/(2b) with error O_b(m log m). This also independently proves liminf>=1 without varying cyclotomic degrees.

## 4. Why this is a different route

The rational-center constructions optimized how much a fixed linear factor could occur in a bounded integer residual. Here the residual is itself a bounded irreducible Chebyshev polynomial, and its leading coefficient permits L^(d+1) distinct values at one algebraic root. Pigeonhole spacing, a derivative-correcting multiple of B, and endpoint damping replace the fixed-center weighted optimization. No finite computation, approximation oracle, independence assumption or unproved extremal polynomial estimate enters the argument. All inequalities are asymptotic with uniform absolute constants. The construction is existential and exponentially expensive to enumerate directly.

The remaining asymptotic gap is between coefficients 1 and 2. The upper argument is a resultant bound on a degree-(M,M+1) Sylvester map; exploiting positivity and the even local multiplicity structure may be necessary to reduce its quadratic constant. Conversely, an example with exponent strictly greater than 1 would need more than this elementary squared-near-root digit construction. This work does not claim optimality or external novelty.
