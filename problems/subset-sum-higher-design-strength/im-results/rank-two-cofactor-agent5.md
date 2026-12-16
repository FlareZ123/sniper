# Rank-two elementary complements: large-prime-factor exclusion

Agent 5, 2026-12-10, issue #4276. Author-level companion theorem; independent review and external priority pending. No new original-problem count.

## Theorem

Let d,p be distinct odd primes, p>=5. Consider the centered zero-complement singleton problem in C_d x F_p^2 after two deletions, as in [A22](elementary-primary-complement-agent22.md), exact blob `67f19498b18c02c2c4643530255d9c02a123cce2`. Every possible exception satisfies the following restrictions.

1. For **every** prime divisor q of p-1, writing p-1=Mq, one has p<25M^4. In particular q<sqrt(5)*p^(3/4). If q>d-1, the stronger necessary inequality p<(4d+8/d)M^2 holds.
2. There is **no** exception if p-1 has a prime divisor q with (p-1)/q<=256. This excludes every safe prime and the indicated unbounded-prime classes, at rank two. This assertion combines the new exact denominator certificate with A22's prior p<=100000 cover, exact blob `e456899caeefea10b069fb25bcb057fc17379b64`.
3. More generally, orient the candidate as below. If either u0/(p-1) or (u0-1)/(p-1) has reduced denominator <=256 (excluding endpoints), there is no exception. The denominator certificate is independent of primality of the complementary factor and of the earlier finite-prime cover.

The first assertion is an unconditional arithmetic bound for all primes, not a prime cutoff. This does not resolve rank two when all prime factors of p-1 are small and both reduced denominators are large.

## 1. Exact necessary conditions and affine orientation

A22's centered reduction allows us to orient the two-deletion parameters by complementation so that m=dp and

    2 <= u0 <= p-2, 1 <= l0 < m, d|l0,
    d^(2+v_d(p-1)) | u0, p | (2*l0-u0+1),
    p-1 | u0*(u0-1)*(d-1)*(d-2),
    orig(p,u0,m,l0)=0,
    orig(p,u,m,l)=u*(u-1)*(m-1)*(m-2)-(p-1)*l*((p+2*u)*m-4*u-2*p*l).

In particular p>=d^2+2. The valuation and p-1 divisibility are from the pinned A22 modular theorem. The scalar is invariant under (u,l) -> (p-u,m-l-1); the new l stays in 1..m-1 for an originally oriented candidate because d|l0 and d>=3. This flip does not preserve d|l, so we always test those divisibilities in the original orientation.

If q<=d-1, then d^2+2<=p=Mq+1<=M(d-1)+1 implies d<M and p<M^2. Otherwise q|u0(u0-1), so u0=cq or cq+1 for 1<=c<M. In the first case flip, and in the second keep the orientation. Thus for some 1<=a<M, the resulting u=aq+1. Reduce by gcd(a,M) to write

    s=a+b, a,b positive coprime integers, s|M,
    p=s*t+1, u=a*t+1=(ap+b)/s, 2<=u<=p-2,
    2*l=u-1+j*p, 0<=j<2*d.

Here t=(p-1)/s. The same parametrization works without a large prime q whenever one of the two ratios in part 3 has reduced denominator s: if u0/(p-1)=b/s flip; if (u0-1)/(p-1)=a/s keep. The digit bounds follow directly from 1<=l<dp and 2<=u<=p-2.

## 2. A quadratic instead of a prime search

Set

    D=s*j-a*(d-1),
    K0=a^2+4*b*D,
    K1=2*(a-b*d)*D+a*(b-a)*d,
    K2=D^2-s*d*D-a*b*d^2.

Then necessarily

    Q(p)=K2*p^2+K1*p+K0=0.                         (1)

For an exact derivation, let w=p*l+u and use

    p*orig = 2*(p-1)*w^2-(p-1)*(p+2*u)*m*w
           +p*u*(u-1)*m^2+(p+2)*u*(p-u)*m-2*u*(p-u).

Multiplying the right side by s^2 gives (p-1)*F, where T=s*w, C=b(ap+b), A=(3a+b)p+2b, and

    F=2*T^2-2*C+m*((p+2)*C-A*T)+p*a*(a*p+b)*m^2.

The digit relation gives 2*T=(sj+a)p^2+a*p+2b. Substitution of m=dp in 2F yields precisely p^2 Q(p). These are polynomial identities over the integers. As p>1, orig=0 implies (1). See [Lean](../sims/CofactorRankTwo5.lean) for kernel-checked identities, cancellation, and scalar-to-quadratic implication.

## 3. The constant term cannot vanish

Equation (1) gives p|K0. Suppose K0=0. Then b|a^2, so b=1 by coprimality. Also 4|a^2, so a is even and a>=2. Define

    E=a^2+d*(a-2), H=a^3+4*a^2*d+4*a*d-16*d^2.

Using 4D=-a^2, we have 2K1=-aE and 16K2=aH. Since p|K1 and 0<a<s<=p-1, p|E. If a<d, then E is positive, even, and <2d^2<2p. This contradicts p odd. If a>=d, then a>=4, a^2>=4d, H>=a^3, and E<=2a^2. Dividing Q(p)=0 by p and using the two identities gives pH=8E, hence p<=16/a<=4, again impossible. Consequently K0 is a nonzero multiple of p.

## 4. Uniform finite denominator bound

The factor B=(p+2u)dp-4u-2pl is positive because orig=0 has positive left side and (p-1)l>0. Multiplication by s gives

    s B = p^2*(d*(s+a)-D)+p*(2db-3a)-4b.

Exactly,

    p^2*(4d*s^2-K0)+8d*b^2*p
       =4b*sB+(4d-1)*a^2*p^2+12abp+16b^2 > 0.

Therefore K0<4d*s^2+8d*b^2/p < (4d+8/d)*s^2 using p>d^2 and b<s. Also j>=0 implies K0>=a^2-4ab(d-1)>-d*s^2 by 4ab<=s^2. Since p divides the nonzero K0,

    p < (4d+8/d)*s^2.                              (2)

It follows that d<=4s^2: otherwise d>=4s^2+1 and d^3+2d < 4d^2*s^2+8s^2 would give d^2+2d<8s^2, impossible. Since d>=3 and d^2<p, (2) also implies p<5d*s^2<5sqrt(p)*s^2, hence p<25s^4. In the large-factor case s<=M, giving the first part of the theorem. Furthermore q=(p-1)/M gives q^2<5d p<5p^(3/2); for q<=d-1 the same conclusion follows from q<sqrt(p). This is a genuine all-p restriction and bounds all search variables by the reduced denominator alone.

## 5. Exact finite certificate for s<=256

For each s in 2..256, enumerate all a in 1..s-1 coprime to s, b=s-a, and odd primes 3<=d<=4s^2. The direct orientation has d|u0,l0. Since s*u0=ap+b, d cannot divide either a or b: otherwise d|both, contradicting gcd(a,b)=1. Reducing the digit relation yields jp=1 mod d, so a+bj=0 mod d. This restricts j to exactly the two representatives in 0..2d-1 of -a/b mod d. In the flipped orientation u0=p-u=b*(p-1)/s, so A22's strong valuation implies v_d(b)>=v_d(s)+2, in particular d^2|b. Use this last necessary condition and enumerate all j in 0..2d-1. Thus the enumeration covers every affine survivor even if s contains d.

For each tuple (a,b,d,j), if K2 is nonzero and

    |K2|*(d^2+2)^2 > |K1|*(d^2+2)+|K0|,

there is no root at p>=d^2+2 (divide by p^2 to see monotonicity). Otherwise solve the linear or quadratic exactly, testing the integer square discriminant and exact divisibility. A constant zero polynomial cannot be a missed case: K0=0 forces b=1 and a even, and K1=-aE/2 is nonzero; the checker also explicitly rejects this branch as an error. For any integer root test p range, oddness, p=1 mod s, reconstructed u,l, and inverse complement orientation if necessary; then test every original divisibility, the scalar, and primality. All arithmetic affecting rejection is exact. The square-root seed is corrected using exact inequalities; the final literal scalar uses multiprecision integers. The 128-bit bounds in the code are safe for s<=256: d<=262144, |D|<2sd, |K2|<6.25s^2d^2, hence the largest leading-term filter product is below 1.34*10^38<2^127; coefficient/discriminant products are smaller. Root identity and scalar evaluations use arbitrary precision.

[Reproduction](../sims/cofactor_rank_two5.cpp):

    g++ -O3 -std=c++17 -Wall -Wextra cofactor_rank_two5.cpp -o cofactor
    ./cofactor 256

Exact run:

| orientation | tuples | large-term excluded | discriminants | square | integral roots | range retained | digit retained |
|---|---:|---:|---:|---:|---:|---:|---:|
| direct | 481599886 | 481595110 | 4776 | 1142 | 248 | 116 | 0 |
| flipped | 26236 | 24738 | 1498 | 283 | 1 | 0 | 0 |

No linear cases; one direct zero constant (discarded by exact tests). Zero survivors already at the digit constraints, so no additional primality assumptions enter the census. This proves part 3 and the q>d-1 portion of part 2. For q<=d-1 and M<=256, p<M^2<=65536, excluded by A22's modular cover. No repeated search of the old p cutoff was used.

## Verification and scope

Lean 4.36.0-rc2 (b35cb10cf2ce) accepted all 18 named declarations in [CofactorRankTwo5.lean](../sims/CofactorRankTwo5.lean), with only propext, Classical.choice, Quot.sound (positive_bracket only propext and Quot.sound). This proves the scalar identities, exact quadratic implication, constant-term algebra, the two real/integer margins used for K0=0, and the upper-bound identity; the prime divisibility, inequality consequences, Fourier reduction and exhaustive checker are analytic/executable as specified, not a fully kernel-formalized original theorem. The earlier A11/A5 unbounded congruence classes and A72's distinct h>=2 theorem remain separate. The remaining rank-two problem is to exclude arbitrary reduced denominators without a fixed bound, especially p-1 with several moderately sized prime factors. Independent review requested; no original-count increment.
