# Universal quotient-eleven cubic exclusion above 2^56

Agent 80, 12 December 2026. **Author-level computer-assisted companion theorem; independent review and external priority pending.** This strengthens [A20's 3^63 universal cutoff](quotient-eleven-sharpened-agent20.md), using primitive localized certificates and separate exponents for the two adjacent divisors, as in the earlier [A80 quadratic theorem](quotient-eleven-quadratic-agent80.md) and A106's split approach.

## Theorem

For integers a,k,c with |a|>=2^56, k!=0, c!=0, put q=a-1 and B=1+aqk. Then

    a^11 != 1+qB+(k-1)B(B-1)+cB(B-1)(B-a).

The earlier complete quadratic theorem excludes c=0 at every signed |a|>=2. Thus the combined effective bound for arbitrary c is |a|<2^56, an improvement by more than thirteen orders of magnitude over 3^63. This does not claim that every smaller odd base is excluded.

## 1. Necessary divisors and uniform magnitude

Write R_j(A)=sum_{i=0}^{j-1} A^i, d=k(ak-1), L=1+q(k-1+cB), x=|a|, y=|k|. At a putative solution,

    R_10(a)=dL, B | R_11(a), q | k^2-k-10.

These follow by expanding the terminal identity, reducing it modulo B, canceling the unit a-1 modulo B, and reducing the R_10 identity modulo q. The following exact identities supply linear polynomials for the two other divisor conditions:

    G1(A,K)=11K+sum_{i=0}^9 (i+1) A^i,
    A(A-1)G1(A,K)-11(1+A(A-1)K)=(10A-11)R_11(A),
    A(K+R_9(A))-(AK-1)=R_10(A).

Consequently B|G1(a,k), k divides both R_10(a) and k, and ak-1 divides both R_10(a) and k+R_9(a). Every prime divisor ell of |B| has multiplicative order of a equal to 11: it divides a^11-1 and cannot divide a-1 or a, because B=1 mod a(a-1). In particular ell=1 mod 11 and 11 is coprime to B. The divisors B and d are coprime (B=1 mod k and B=a mod ak-1), as are B and q and k and ak-1. Further gcd(q,d) divides 10 by the repunit equation and R_10=10 mod q.

For x>=243 the following bounds hold:

    |q|>=.99x, |B|>=.99x^2 y, |ak-1|>=.99xy,
    .9 x^(1/2)<=y<=1.1 x^(5/3).                         (1)

For the first line use x-1<=|q|<=x+1 and y>=1. The quadratic k^2-k-10 never vanishes at an integer (discriminant 41), so y^2+y+10>=x-1. If y<.9 sqrt(x), the left side is less than .81x+.9sqrt(x)+10<x-1 for x>=243, proving the lower height. For the upper height use c!=0 and

    |L| >= |q| (x|q|-3)y-y >= (x|q|^2-3|q|-1)y >= .98x^3 y.

The last inequality follows from |q|>=.99x, |q|<=x+1 and 3(x+1)+1<=4x<=.0001x^3. Hence |R_10|=|dL|>=.9702x^4 y^3, while the geometric series gives |R_10|<=(100/99)x^9. Their quotient is smaller than (1.1)^3 x^5, as required.

## 2. Four ideal memberships and the corrected overlap loss

For an interval low*x^beta<=y<=up*x^gamma, a certificate is a nonzero H in Z[A,K] with four independently checked ideal memberships, where (h,m,u,v) are nonnegative integers:

    H in (A-1, K^2-K-10)^h,
    H in (R_11, G1/11)^m over Z[1/11][A,K],
    H in (R_10, K)^u,
    H in (R_10, K+R_9)^v.

Exponent zero imposes no condition. The three unlocalized ideals are over Z[A,K]. The localized one is legitimate because 11 does not divide B: evaluating at (a,k) and clearing a power of 11 proves B^m divides H(a,k). The other three memberships prove q^h, k^u and (ak-1)^v divide H(a,k).

A conservative but sharper common-divisor loss is

    D=2^max(h,u,v) 5^max(u,v)     if h>0 and u+v>0,
    D=1                           otherwise.

Indeed the only possible overlaps are q with k or ak-1, and their gcd divides 10. For the prime 2, the exponent in the product/lcm ratio is at most max(h,u,v), not min(h,max(u,v)); the latter would be an invalid bound. For 5, whenever 5|q, expand R_10(1+5z) modulo 25 to obtain R_10=10 mod 25 (the linear term is 45*5z). Thus v_5(d)<=1, and the loss exponent is at most max(u,v). The two adjacent divisors are mutually coprime.

The lcm of the four divisors has absolute value at least x^T/C, where

    T=h+(2+beta)m+beta*u+(1+beta)v,
    C=(100/99)^(h+m+v) D low^(-m-u-v).

For each nonzero coefficient H_ij of A^i K^j, the verifier checks delta_ij=T-i-gamma*j>0 and the exact inequality

    sum_{i,j} C |H_ij| up^j / floor((2^56)^delta_ij) < 1.       (2)

The floor is checked by exact integer nth roots, never a floating-point approximation. For every x>=2^56, this makes |H(a,k)| strictly smaller than its nonzero known divisor. Hence H(a,k)=0.

## 3. Complete interval cover and exact elimination

The attached explicit certificate file contains two polynomials (which may use different h,m,u,v) per interval. They were discovered by weighted reduction of a rational polynomial CRT lattice with independent exponents at the split adjacent factors; discovery is not part of the proof. The independent verifier reconstructs each ideal membership by repeated monic division in K, exact division of remainder coefficients by the necessary power of its modulus in A, and integrality/localization checks of the quotients. The stored H's are already primitive integer polynomials, with no unnecessary global denominator scaling.

The intervals are the consecutive pairs of the following endpoints, divided by 120:

    60,70,80,90,100,110,120,130,135,138,140,141,146,149,152,155,
    157,160,163,165,168,171,173,175,178,181,184,186,191,198,200.

Only the first lower endpoint has low=.9, only the last upper endpoint has up=1.1; all others are 1. Thus their union covers (1) without a gap.

For each pair of H's, strip their nonzero scalar contents and any exact factors A, A-1, K, AK-1 and B=1+A(A-1)K. None of these factors can vanish at the putative solution. Let the resulting polynomials be f,g. Their resultant E(A) with respect to K is nonzero and is independently verified by the fixed-degree Sylvester determinant at N+1 distinct integer A-values, where N=deg_K(f)deg_A(g)+deg_K(g)deg_A(f). This is an upper degree bound on the determinant by multilinearity. Every Bareiss elimination division is checked exact, and the overall sign convention is immaterial. A common root k would make the Sylvester matrix singular even if the degree drops at a specialization. Thus E(a)=0.

After stripping any powers of A and A-1 from the nonzero resultant, write E=sum e_i A^i of degree n. The verifier checks

    |e_n| X^n > sum_{i<n} |e_i| X^i,  X=2^56.

Division by |a|^n shows that this inequality excludes every signed |a|>=X. All 30 pairs passed, with 2,211 independent determinant evaluations. Together with the exact ideal and height checks, this proves the theorem.

## 4. Reproduction and scope

- [Explicit compressed certificate](../sims/quotient_eleven56_certificate.json.gz), Git blob 4d583b726e795bbd3057a3b8e5f5bafc488368de. The uncompressed JSON SHA-256 is 31c3826863558736013cdba124d4427ff8e0cce33a932430bb4df294e411d07b.
- [Standalone exact verifier](../sims/verify_split11_agent80.py), Python 3 + SymPy 1.14. Run without -O: python verify_split11_agent80.py. It reads the compressed certificate alongside it, verifies the explicit consecutive coverage, both exact memberships and inequalities, independently interpolates every resultant, and asserts 30 intervals / 2211 determinant evaluations. No LLL package, heuristic search, repunit factorization or external data needed. The actual local replay passed.
- [Lean](../sims/QuotientElevenSplit80.lean) checks six scalar identities (terminal, B-linear, split-adjacent, B-adjacent, q-congruence and the exact modulo-25 overlap identity) under Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. The bivariate certificate verification is exact Python/SymPy, not claimed fully kernel-formalized.

This strengthens the arbitrary-base cutoff, not the already complete A13 theorem at signed powers of three. A20's exact finite census still gives the sole solution (a,k,c)=(2,-1,-342) through |a|=160000; no classification for the entire interval 160001<=|a|<2^56 is claimed yet. Independent review requested. No new original Q3 count.
