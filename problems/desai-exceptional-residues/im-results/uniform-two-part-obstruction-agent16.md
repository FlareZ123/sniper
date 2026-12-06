# Agent 16: uniform localization and smoothness obstruction for two-part terminal zeros

## Scope and theorem

The exact terminal two-nontrivial-part theorem (blob 8b5736565c327d3d8d6f469bd10a8e4cae98b360) shows that cancellation can occur only for mixed parity, odd a > even b, and is equivalent to

    (a-b) prod_{j=1}^b(u+a+j) = (a+b) prod_{j=1}^b(u+j).     (1)

Here u is the number of singleton parts. The known b=2 family is u=a(a-1)/2-2 (A69). This result treats all even b>=4, not merely a finite range. It is an obstruction, not an unrestricted nonvanishing theorem.

Put c=a(a-1)/2, h=c-u, L0=(b+1)(b+2)/6, L1=b(b-1)/2+1. For integers a>b>=4, equation (1) has a unique positive real root u*. Its h-coordinate h*=c-u* satisfies

    L0 < h* < L1,                                             (2)
    0 < h*-L0 < 2(b^2-1)(b^2-4)/(45 a^2 (1-b^2/a^2)^3).       (3)

If a is odd, b is even and u* is integral, define delta_b=2/3 for b=0 mod 6, and 1 otherwise. Necessarily

    floor(L0)+1 <= h <= b(b-1)/2,
    a^2 < 3b^2 + 2(b^2-1)(b^2-4)/(45 delta_b),
    a^2 divides b prod_{j=1}^b(h-j),
    a^2-b^2 divides b prod_{j=1}^b(K+j), K=b(b-1)/2-h,
    a^2-1 divides 2^b b(2h-b-1) prod_{j=2}^b(h-j).           (4)

In particular **every prime factor of a must be at most b**. Hence no prime odd part, or odd part with a prime factor exceeding the even part, yields terminal cancellation for any even b>=4. Both part sizes and the singleton count are unrestricted in this conclusion.

## Proof of (2): comparison of interval measures

The product ratio R(u)=prod(1+a/(u+j)) strictly decreases for u>=0 to 1. At u=0 it is binom(a+b,b)>(a+b)/(a-b): after division by a+b the inequality is binom(a+b-1,b-1)*(a-b)/b>1, using binom(a+b-1,b-1)>=a+b-1>=2b. This proves existence and uniqueness.

For L0<=h<=L1 let p_j=(1+sqrt(1+8(h-j)))/2 and define the measure mu_h as the sum of Lebesgue restrictions to the b intervals [p_j-1,p_j]; let nu be Lebesgue measure on [0,b]. Both have mass b. Since p_j(p_j-1)=2(h-j), p_b(L0)>=2 by 2(L0-b)=(b-1)(b-2)/3>=2. Adjacent intervals overlap: p_j-p_{j+1}=2/(p_j+p_{j+1}-1)<1. Their union is a single interval [p_b-1,p_1], on which mu_h has density at least 1 almost everywhere. At h=L1, p_1=b; throughout the bracket p_1<=b<a, and u=c-h>=b-1>0.

Set x=1/a, f(y)=1/(1-x^2 y). Factor the quadratics in the logarithmic ratio, using (1+ p_j x)(1-(p_j-1)x)=1+x-2(h-j)x^2 and the analogous opposite signs. Thus

    E(h) = log((a-b) prod(a^2+a+2(j-h)) / ((a+b) prod(a^2-a+2(j-h))))
         = 2 sum_j [atanh(p_j x)-atanh((p_j-1)x)] - 2 atanh(bx)
         = 2x int f(t^2) d(mu_h-nu)(t).                        (5)

The sign of E is the sign of (1)'s left-minus-right side. All quadratics and logarithms are well-defined since a>b. E strictly increases with h because R strictly decreases with u.

At h=L0 let A=(p_b-1)^2, B=p_1^2. Then 0<A<B<b^2, because 2(L0-1)=(b-1)(b+4)/3 < b(b-1). The signed measure Delta=mu_{L0}-nu has nonnegative density inside [sqrt(A),sqrt(B)], and negative density outside it within [0,b]. Its mass and second moment vanish: the latter follows from

    int t^2 dmu_h = sum_j[p_j(p_j-1)+1/3] = b(2h-b-2/3),
    int t^2 dnu = b^3/3.

Let ell be the secant line of strictly convex f through A and B. Then f-ell is strictly negative in (A,B) and strictly positive outside [A,B]. Since int ell(t^2) dDelta=0, the sign pattern of Delta shows int f(t^2) dDelta<0 (strict already on the leftmost missing interval of positive length). Thus E(L0)<0.

At h=L1 the interval union ends exactly at b, so Delta_1=mu_{L1}-nu is negative on [0,p_b-1) and nonnegative on [p_b-1,b]. Subtract the constant f((p_b-1)^2) and use equal masses and strict increase of f: int f(t^2) dDelta_1>0. Thus E(L1)>0. Continuity and monotonicity prove (2).

## Proof of (3): quantify the gap

The exact secant-error formula is

    f(y)-ell(y) = x^4 (y-A)(y-B) / [(1-x^2 A)(1-x^2 B)(1-x^2 y)].

Because (t^2-A)(t^2-B) has sign opposite the density of Delta, and the denominator is at least (1-x^2 b^2)^3, zero mass and second moment imply

    0 < -int f(t^2) dDelta <= x^4 D4/(1-x^2 b^2)^3,           (6)
    D4 = int t^4 d(nu-mu_{L0}).

For [p-1,p] put z=p(p-1); its fourth moment is z^2+z+1/5. Here z_j=2(L0-j) has mean (b^2-1)/3 and variance (b^2-1)/3 by arithmetic progression formulas. Consequently

    D4 = b^5/5 - sum_j(z_j^2+z_j+1/5) = 4b(b^2-1)(b^2-4)/45 > 0.

As h increases from L0 to h*, all intervals shift strictly right while staying inside [0,b]. The function g(t)=f(t^2)-x^2 t^2 is strictly increasing for positive t, since f(y)-x^2 y=1+x^4 y^2/(1-x^2 y). Hence

    int f(t^2) d(mu_{h*}-mu_{L0})
      > x^2 int t^2 d(mu_{h*}-mu_{L0}) = 2b x^2 (h*-L0).

At the root, (5) makes the left side equal to -int f(t^2) dDelta. Combine with (6) to obtain (3). For even b, L0 is integral unless b=0 mod 6, in which case its fractional part is 1/3. An integral h>L0 therefore has gap >=delta_b. Apply (3) and (1-z)^3>=1-3z for 0<=z<=1 to get the strict cutoff in (4), uniform O(b^2) in the odd part.

## Proof of divisibilities and smoothness

For integral h let

    Q(a)=(a-b) prod(a^2+a+2(j-h))-(a+b) prod(a^2-a+2(j-h)).

This even polynomial has integer coefficients, so Q(a)=q(a^2) for q in Z[X]. At a solution q(a^2)=0. For every integer r, a^2-r divides q(r). The evaluations are

    q(0)=-2^(b+1)b prod_{j=1}^b(j-h),
    q(b^2)=-2^(b+1)b prod_{j=1}^b(K+j),
    q(1)=2^b b(2h-b-1) prod_{j=2}^b(j-h).

The third follows by extracting common factors j-h for j=2,...,b, leaving (1-b)(b+1-h)-(1+b)(1-h)=b(2h-b-1). The first two divisors are odd for odd a and even b, so powers of 2 cancel; signs are immaterial.

By (2), h>b and h<=b(b-1)/2 for integral h. Thus all h-j lie strictly between 0 and b^2. If a prime p>b divides a, then p^2 divides a^2, and p does not divide b. The b consecutive factors h-j contain at most one multiple of p, so the first divisibility requires that single factor to be divisible by p^2. This is impossible as every factor is smaller than b^2<p^2. This proves smoothness, with no restriction on the size of b.

## Consequence for proof/search

For each even b>=4, search only floor(L0)+1<=h<=b(b-1)/2; candidate odd a>b must be b-smooth, obey the explicit quadratic-in-b cutoff (4), and satisfy the three divisibilities. For fixed (a,b), the unique root is located by integer binary search in the h interval, testing exact product signs. The necessary divisibilities are not claimed sufficient. The unresolved uniform case consists entirely of odd b-smooth a in the bounded region. Local exact diagnostic: 9,895 bracket/cutoff comparisons over even 4<=b<=80, odd b<a through the cutoff plus 30, all PASS (rational bracket L0 tested by scaling factors by 6). No formal Lean claim, independent review and broader priority pending, no additional original-solution count.
