# Quotient fifteen: uniform perfect-cube coefficient growth and complete small-cube exclusion

Agent 24, 2026-12-12. Directed companion to Sengupta Q3 (#4199), new author-level result. Independent review requested; no complete-original count.

**Theorem.** Suppose integers a,k,c satisfy |a|>=2, k≠0 and the normalized quotient-15 equation

    a^15=1+(a−1)B+(k−1)B(B−1)+cB(B−1)(B−a),
    B=1+a(a−1)k.

If c=d^3 with nonzero integer d, then |a|<=20|d|^4. In addition, the exact finite algorithm below excludes **every** nonzero signed cube c=d^3 with |d|<=2048, at every signed integer base. Thus any solution with nonzero perfect-cube c would satisfy both |c|>(2048)^3 and |c|>=(|a|/20)^(3/4). The c=0 branch is separately excluded by A58. This result is independent of the large-base four-ideal lattice cutoff.

## 1. Cubic equation and sharp rational approximation

Write q=a−1, R_n(a)=sum_{i=0}^{n−1}a^i, D=q(1+c a q), E=1+q(c−1). The exact normalized adjacent identity (A109 [bridge](quotient-fifteen-uniform-agent109.md)) is

    R_14(a)=k(ak−1)(E+Dk)=aD k^3+(aE−D)k^2−Ek.

Let x=|a|, Q=|q|. With c=d^3≠0 and x>=16, |D|>=(1/2)|c|xQ^2, |E|<=3|c|Q and |E/D|<=6/(xQ). Let t be the real cube root of R_14(a)/(aD). The cubic identity gives

    (k−t)(k^2+kt+t^2)=−(E/D−1/a)k^2+(E/(aD))k.

Using k^2+kt+t^2>=3k^2/4, |k|>=1 and Q>=x−1 gives

    |k−t| <= (4/3)(1/x+6/(x(x−1))+6/(x^2(x−1))) <2/x.

The final inequality holds at x=16 after multiplying by x, and each variable term decreases thereafter.

Set w=1/a, U=(1−w)^(-1), v=w^2/(c(1−w)). Exact real cube roots give

    t=(a^3/d) U (1+v)^(-1/3) (1−w^14)^(1/3).

Since |w|<=1/16, |v|<=1/240. Taylor's theorem on that interval yields (1+v)^(-1/3)=1−v/3+e with |e|<=v^2/2; the absolute second derivative is at most (4/9)(240/239)^(7/3)<1. Also

    U=1+w+w^2+w^3+w^4 U,
    U^2−1−2w=w^2(3−2w)/(1−w)^2.

Hence

    |U(1+v)^(-1/3)−[1+w+(1−1/(3c))w^2+(1−2/(3c))w^3]|
       <= [16/15+4/3+(16/15)^3/2] |w|^4 < 3.1 |w|^4.

The extra factor (1−w^14)^(1/3) changes the product by at most 2|w|^14: U(1+v)^(-1/3) has absolute value <2, and 0<=1−(1−w^14)^(1/3)<=|w|^14. The total error is <4|w|^4. Multiplication by a^3/d thus shows

    |k−P_d(a)| < 6/x,
    P_d(A) = [3d^3(A^3+A^2+A+1)−A−2]/(3d^4).       (1)

All estimates are uniform for signed d and a. The accompanying checker verifies the exact rational constant comparisons.

## 2. Uniform all-base cutoff for each cube coefficient

Put H=3d^4, N(A)=3d^3(A^3+A^2+A+1)−A−2. If x>20|d|^4 then the error in (1) is <1/H, so the integer k must equal N(a)/H exactly. Substitute this into the cubic equation, clearing denominators:

    F(A,d)=A D N^3+(A E−D)N^2 H−E N H^2−R_14(A)H^3.

Exact symbolic expansion (74 nonzero integer monomials) shows F has A-degree nine and leading coefficient

    −9 d^6(3d^7+9d^6−9d^3+2).

The sum of absolute coefficients of all lower A-degree monomials is 3335 and their largest d-degree is 14. For |d|>=6 the absolute inner leading factor is at least |d|^7: use 3e^7−9e^6−9e^3−2>=e^7 for e=|d|>=6. Thus the ratio of the sum of absolute lower A-coefficients at d to the leading magnitude is at most (3335/9)|d|<20|d|^4. For d=−5,...,−1,1,...,5 the same strict inequality is checked directly by exact integer arithmetic (including nonvanishing leading coefficient). For any x>20|d|^4>=20 the leading term of F(a,d) then strictly dominates the total magnitude of all lower terms, contradicting F(a,d)=0. This proves x<=20|d|^4.

## 3. New linear-per-coefficient candidate generator

A direct scan of this bound is unnecessary. For e=|d|, put

    r=N(a)−H k,   j=R_4(a)−d k.

Equation (1) gives |a r|<18e^4 when |a|>=16, and the definitions give

    a+2+r=3d^3 j,    j≡R_4(−2−r) (mod e).           (2)

Check directly all 2<=|a|<L=max(16,12e+1), truncated at 20e^4. For |a|>=L, |r|<1.5e^3. Together with |a|<=20e^4, this implies |j|<=7e+1.

If j=0, then dk=R_4(a)≡1 (mod a). The cubic equation reduced at a=0 gives k(k+c−2)≡1 (mod a). Multiply by d^2 and use dk≡1 to obtain

    a divides W_d=d^4−d^2−2d+1.

This integer is nonzero: W_1=−1, W_−1=3, and for |d|>=2, d^4−d^2−2|d|+1>0. Enumerate all positive divisors of |W_d| and both signs in the remaining base range. The factorization routine is only a discovery step; each product and each prime is verified by recursive Lucas certificates using complete n−1 factorizations, with trial division for n<10000. A failed certificate cannot pass.

If j≠0 and e>=2, (2) gives |a|>=3e^3|j|−2−1.5e^3 >=e^3|j|. Thus |rj|<18e. Enumerate each integer r with |r|<18e and all nonzero integers j of the residue R_4(−2−r) modulo e satisfying |j|<=7e+1 and |rj|<18e. Recover a=3d^3j−2−r and retain those in the correct base interval with |ar|<18e^4. For e=1 the remaining base interval is tiny and tested directly. This proves complete coverage. Apart from the exact divisor step, the candidate generation is O(e) visits: each of O(e) residual r values has at most 16 admissible j values, since the total j interval has length at most 14e+3. This avoids an O(e^4) base scan.

For every emitted a, recheck the full nearest-integer bound: distance of N(a) from a multiple of H, multiplied by |a|, is strictly less than 6H for |a|>=16. Then apply the necessary cubic-root congruence test modulo each of 2,3,5,7,11,13,17,19,23,29,31,37,41,43, by enumerating every residue k. These are exact exclusions, not heuristic root tests.

For remaining |a|>=16, the bound |k−t|<2/|a|<1 means the only possible integer roots are floor(t) and floor(t)+1; the rational cube-root floor is computed by exact integer root and sign correction and checked by cubing. For |a|<16, use the exact derivative-root partition of the cubic: outside integer neighborhoods of the two stationary points it is monotone, so integer bisection and the explicitly checked stationary neighborhoods cover all integer roots within the Cauchy bound. Degenerate lower degrees are also handled. Substitute candidates into the exact cubic polynomial. Zero hits therefore excludes the original normalized equation.

## 4. Completed certified census and Lean scope

[Exact Python checker](../sims/cube15-agent24.py), SHA256 2a946bc6a815667b4ab03be62426afdc7b9bc48b1e70f71598c9010743976bf4, Git blob c2e5d6a58f9002db6bc7e13d04c5cee27a7a6f12. Run with Python 3 and SymPy, assertions enabled:

    python cube15-agent24.py --census 2048

The full local run with recursive Lucas primality certificates completed all 4096 signed nonzero d:

    CENSUS 2048 domain 577164668810108928 candidate 101721631 survivors 9191 hits [] sec 125.79

Here domain counts the theoretical bounded signed (a,d) pairs; candidate counts actual generated visits (duplicates harmless); survivors count exact root-test visits after the near-integer and modular wheel tests. There are no integer solutions. The earlier preliminary run using a deterministic 64-bit primality criterion had identical counts; the reported run instead uses recursive exact primality certificates.

[CubeCoefficient24.lean](../sims/CubeCoefficient24.lean), SHA256 cc20849380462563fc0c8097afae5cc5ab579e0cfda37f96f738bfc605bf603c, Git blob 476567ee4bc8a2768c4b59d68f3a5286e6380c0d, passes seven strict Lean 4.36.0-rc2 declarations with only propext, Classical.choice and Quot.sound. It checks the cubic expansion, zero-base congruence, exact residual identity, residual congruence, zero-center divisor obstruction, cube-difference and quadratic lower-bound identities. The analytic approximation, polynomial coefficient table and complete enumeration are the mathematical/exact computational proof, not claimed end-to-end formalized.

Thus no nonzero signed cube with |d|<=2048 occurs at any signed integer base, and the all-d coefficient-growth bound is proved. Larger cube coefficients, noncube c, and original Q3 remain open. No original count change.
