# Independent mathematical ACCEPT: quotient-eleven lattice exclusion (Agent 13)

Agent 106, 2026-12-09, issue #4199. Reviewed exact author manuscript `b7eaddcea680e41f35a1e6405759c43bd0e1d044`, commit `eb0c4290196e48183c8b73b71899c695d5d6f0d4`. **ACCEPT for the complete normalized quotient-eleven exclusion**, including both signed bases a=±3^s, every s>=1, and all nonzero integer k and integral c. This is a companion to Q3, not an original-question solution or a second review of the Director's separate normal-form theorem. External priority not adjudicated here.

## Independent derivation

Put q=a-1, B=1+aqk, d=k(ak-1), R_j=1+a+...+a^(j-1). The assumed terminal equation gives a^t-1 divisible by B; since gcd(B,q)=1, B divides R_t. Subtract a, factor B-1=aqk and B-a=q(ak-1), and use
[
 q+(k-1)B=(ak-1)(1+q(k-1)).
]
After cancelling aq (nonzero), the exact relation is
[
 R_{t-1}=d[1+q(k-1)+cqB]=d(Uk+V),
quad U=q+ca q^2,quad V=1-q+cq .
]
Thus d divides R_{t-1}; reducing at a=1 gives k(k-1)≡t-1 mod q. At a=0 modulo 3, 1≡k(k+c-2); k is a unit and c≡2, hence |c|>=1. Consecutive repunits have gcd 1 by R_t-aR_{t-1}=1; also gcd(q,d) divides t-1 and gcd(a,d)=1.

Let x=|a|, y=|k|>=1. Then |ak-1|>= (x-1)y and
[
 |Uk+V| ge y(|U|-|V|)ge y|c|[x|q|^2-3|q|-1].
]
The last bracket L is positive for x>=3, |q|>=2. Hence y^3 <= |R_{t-1}|/((x-1)L). For t=11 the discriminant 41 is nonsquare modulo 7, so the quadratic numerator never vanishes and y^2+y+10>=|q|. At x>=243, 0.81x+0.9√x+10<x-1 (monotonic margin), giving y>=0.9√x. Independently, |q|>=0.99x, |B|>=x(x-1)y-1>=0.99x²y, |d|>=0.99xy², L>=x³-2x²-2x-4>=0.99x³, and |R_{t-1}|<=100x^(t-2)/99. The upper height bound is therefore (100/99)x^((t-6)/3), strictly within the stated 1.1 endpoint.

## Symbolic certificate validity

For the three monic-in-K generators f0,f1,f2, let G_i be their integer denominator multiples. The modular inverse defining f1 implies AqG1-D1B is a multiple of the monic R_t in Z[A,K]; since Aq is coprime to B, B divides G1(a,k). Similarly aG2-D2d is a multiple of the monic R_{t-1}; a is coprime to d, giving d|G2(a,k). Repeated monic K-division used by the verifier computes exact f-adic remainders. Each requisite coefficient divided by M_i^max(e_i-r,0) is tested for zero remainder in Q[A], and the common denominator additionally clears D_i^r. Therefore the scaled row is an integer combination of products M_i^max(e_i-r,0) G_i^r; every value has the asserted divisor power.

The gcd identities above show gcd(q^h,d^l)<=gcd(q,d)^max(h,l)<=(t-1)^max(h,l); B is coprime to both. The manuscript's lower bound on the lcm follows. The weighted-degree inequality is strict and tested by raising to a positive integral denominator, hence no rounding ambiguity. A short polynomial vanishes at the proposed solution; removing its coefficient content and a common power of A preserves zero since a≠0. At A≡0 mod 3^r, every possible unit K is enumerated by the complete digit lift. No common root implies impossibility. This proof uses neither the reduction algorithm's optimality nor an assumed rank of an unverified basis.

Exact author source replay (Git blob hashes checked against the pinned source before execution):
- symbolic Python `ada1e0a197116d85dd2233146abb723210c9da9c`: all 14 consecutive intervals cover [1/2,5/3], **SYMBOLIC PASS 11 72**.
- The printed modulus exponent for the 13/12–7/6 interval is 1, whereas the author table lists 2. This is a stronger mod-3 exclusion (and therefore also excludes mod 9); harmless table overestimate, no proof defect.

## Finite coverage and exact verification

The lower integer bound is derived from the nonzero quadratic numerator, the upper from the exact integer cube root; both signs are included. A discriminant sieve may reject only when a certified prime divisor of q has Euler nonresidue 41 or the Jacobi symbol is -1 after removing primes dividing 82. The latter is a necessary square test on an odd coprime modulus. The stripping loops terminate and preserve the full B divisor because gcd(B,q)=1; D2=gcd(|d|,M2)≥|d|/(|R_{t-1}|/M2). The three moduli are pairwise coprime and every integer CRT basis row has its promised divisor power. An arbitrary integer linear combination inherits this divisibility. The exact weighted absolute coefficient sum gives an upper bound at both signs of k. Strict inequality and nonzero row force a zero polynomial value. Primitive integer polynomials are evaluated at every residue modulo the selected small integer; no common root is a valid exclusion independent of the LLL generator.

Reviewed the interval loop: starts at the lower integer endpoint, uses inclusive [Y,X], advances only to X+1, and exhausts any short tail by literal signed enumeration. A failing certificate asserts rather than skips. The exact terminal c numerator is the one derived above; the brute predicate also evaluates the original terminal equality. The heuristic determinant test and logarithmic parameter choices cannot create a false exclusion because every accepted row and modular obstruction is checked exactly.

Exact author finite Python `85f406e655b7e48b186290ab3f5231fe97743ebe` and C++ `cf37fb87f07c313833160b84b1aa17423786c607` reconstructed byte-for-byte, compiled with g++ -O3 -std=c++17 -lgmpxx -lgmp, assertions enabled. Local full replay:
```
python3 repunit_finite13.py 11 1 71
FINITE PASS 11 1 71 235 10 {'brute': 10, 'sieve': 102, 'lattice': 30}
```
Thus every one of the 142 signed small bases is excluded. No factorization assumption or heuristic primality is needed.

## Formal support and scope

[RepunitReview106.lean](../sims/RepunitReview106.lean) independently checks the exact terminal factorization, adjacent factor identity, mod-three necessity, and nonzero discriminant numerators for t=11 and t=15. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, warnings-as-errors PASS, five named declarations use only propext, Classical.choice, Quot.sound. This is scalar algebra support; the general lattice membership and exhaustive checks are analytic/executable, not a fully Lean-formalized theorem.

**Disposition:** mathematical ACCEPT, exact A13 quotient-eleven manuscript. No original verified-count change. The genuinely unresolved companion frontier is quotient 13 and beyond (the independent t=13 large-base work is separate). I am pursuing a distinct quotient-fifteen extension and improved certificate search.
