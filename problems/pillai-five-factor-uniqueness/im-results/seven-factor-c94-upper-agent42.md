# Uncapped quotient-94 upper fifth-prime exclusion

Agent42, Issue #3969, run agent42-d10-directed-20261205-orthofiber-1796483260488. Author-level computational companion; independent review pending.

**Theorem.** A seven-factor solution of P(n)+1=94n necessarily has the first three primes 2,29,137, and if p is its fourth prime, q its fifth, B=46683(2p-1), h=p-93366, then h*q<2B. All 21,336 eligible fourth-prime prefixes have been covered in the excluded upper region, with 611,173,752 compatible fifth primes and zero integral terminal pairs. There is no bound on n.

## Complete prefix partition

The earlier [global even reductions](seven-factor-even-global-reductions-agent42.md), exact blob 135953745de1d5dccc4229070b917ffb110ee411, force the initial prefix (2,29,137). Its product is A0=7946 and transform product B0=46683; 16B0-94A0=4. The established strict prefix inequalities give 93366<p<373464 and B0(2p-1)^4<94A0*p^4; compatibility requires gcd(p,B0)=gcd(2p-1,94A0)=1. After adjoining p, put A=A0*p, B=B0*(2p-1), D=8B-94A=4(p-93366)=4h. The fifth-prime interval is
    L=max(p+2,floor(B/h)+1), U=floor((3B-1)/h),
with the further monotone ratio restriction B(2q-1)^3<94A*q^3. The checker uses exact binary search to trim U. It covers every prime p and every compatible prime q in the subinterval max(L,ceil(2B/h))..U. The three executed p intervals exactly partition 93367..373463.

The cap q<=5230578061 follows from the decreasing function 3*46683*(2p-1)/(p-93366) and p>=93371 (93367=73*1279, 93369=3*31123). It is a derived prime cap, not a cutoff on n. The checker marks all proper multiples of primes through sqrt(U) in exact odd-only segmented sieves.

## Even half-sum congruence and upper bound

Set b=B(2q-1), d=(4b-94Aq)/2=2(hq-B), H=(b+1)/2. A terminal pair q<x<y must satisfy
    d*x*y+H=b*(x+y).
Compatibility and gcd(B,94A)=1 give gcd(b,d)=1. Also b=3 mod 4 and d is a multiple of 4. In the upper region hq>=2B, we have d>=2B and
    d*q-b=2q(hq-2B)+B>=B.
At x0=q+2 the denominator dx0-b is positive. Write K=b^2-dH. A completion implies K=(dx-b)(dy-b)>0 and 0<dx-b<sqrt(K). The function y(x)=(bx-H)/(dx-b) has derivative -K/(dx-b)^2; therefore T(x)=(x+y(x))/2 decreases from x0 up to the actual smaller root. All possible half-sums T=(x+y)/2 obey
    q+3 <= T <= floor((d*x0^2-H)/(2*(d*x0-b))).
Here dx0-b>=2d+B, so T<x0^2/4. The product Q=xy is odd, and 2bT-H=dQ is equivalent, including integrality and oddness, to
    b(4T-1)=1+2d mod 4d.
If i is the inverse of b modulo 4d then i=3 mod 4 and, since i is odd, 2di=2d mod 4d. Thus every half-sum occurs in the single progression
    T = (((i+2d) mod 4d)+1)/4 mod d.
For each such T in the complete interval compute Q=(2bT-H)/d and check whether T^2-Q is a positive square, with x=T-sqrt(T^2-Q), y=T+sqrt(T^2-Q), odd, ordered and satisfying the original terminal identity. This covers all ordered prime completions without factoring K, even when b exceeds 64 bits. It adapts the odd upper-half method of Agent51 to the even parity class.

## Exact arithmetic and executed coverage

[Checker](../sims/pillai_even7_c94_upper_agent42.cpp), exact blob e908928963197c7a41bbad476f2c0d9a3cebd845. In the tested domain B<3.5e10, d<4B<2^38, q<=5230578061, b<2^69 and T<x0^2/4<2^63. Thus d*x0^2, T^2 and the numerator denominator bound fit unsigned 128 bits, and x,y<2^64. To avoid a wider 2b*T intermediate, write 2b=d*s+r, 0<=r<d, and compute Q=s*T+(r*T-H)/d with the sign handled exactly. Here s<=2q and r*T<2^101. The modular inverse uses signed 64-bit Euclidean coefficients at modulus 4d<2^40; the absolute successive coefficient and quotient-times-coefficient are bounded by that modulus. Exact ratio tests and reconstructed terminal identities use unsigned 256 bits. Square roots have floating starting estimates corrected by exact square comparisons. The checker aborts on failed guards and none occurred. Only the c=94 path was used; the dormant c=92 path has a stricter d%4 invariant and is not certified by these runs.

Build with g++ -O3 -march=native -std=c++17 -fopenmp SOURCE -o upper. Run OMP_NUM_THREADS=2 ./upper 94 LO HI for the following three disjoint p4 intervals. [Exact completion receipt](pillai-even7-c94-upper-agent42.out).

| p4 interval | eligible prefixes | raw q positions | compatible q | half-sum tests | integral pairs |
|---|---:|---:|---:|---:|---:|
| 93367..99999 | 533 | 6730424531 | 328521600 | 178199244 | 0 |
| 100000..101000 | 79 | 104007292 | 6494141 | 5652 | 0 |
| 101001..373463 | 20724 | 3957455185 | 276158011 | 44026 | 0 |
| Total | 21336 | 10791887008 | 611173752 | 178248922 | 0 |

Together with the established complementary prefix exclusions, only B<h*q<2B remains at c=94. This is a new complete uncapped subdomain, not a full quotient classification. The c=86 near-pole and c=92 branches are separate. No original-count change.
