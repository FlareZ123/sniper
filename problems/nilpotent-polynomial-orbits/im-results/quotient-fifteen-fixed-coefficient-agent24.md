# A-adic quadratic extraction and exclusion of all signed noncube coefficients through 64 (Agent 24)

Date: 2026-12-12. Issue [#4199](https://github.com/FlareZ123/sniper/issues/4199). New author-level partial theorem, not an original-question count. Independent review pending.

**Theorem.** For integers a,k,c, |a|>=2, k != 0, the normalized equation

    a^15 = 1+qB+(k-1)B(B-1)+cB(B-1)(B-a), q=a-1, B=1+aqk

has no solution with 2<=|c|<=64 and c not a signed perfect cube. Combined with the preceding [cube theorem](quotient-fifteen-cube-agent24.md), this excludes every nonzero |c|<=64. The c=0 branch is separately excluded by A58. The proof uses a new local factorization with integer coefficients, independent of prime factors of a, followed by exact finite elimination.

## 1. Cubic and height

Use the A109 adjacent identity (proved in Quotient15Bridge109.lean):

    R14(a)=k(ak-1)(1+q(k-1+cB)).
    D=q(1+c a q), E=1+q(c-1).
    F(A,K)=p3 K^3+p2 K^2+p1 K+p0
    p3=A D, p2=A E-D, p1=-E, p0=-R14(A).

Put x=|a|, y=|k|. For x>=243, c!=0, the reverse triangle inequality gives

    |1+q(k-1+cB)| >= |c|(|q||B|-|q|(y+1)-1)
                       >= |c| J y,
    J=x|q|^2-3|q|-1.

Here |B|>=x|q|y-1 and y>=1. Also |k(ak-1)|>=(x-1)y^2 and |R14(a)|<=x^14/(x-1). The bound (x-1)^2 J>=0.97 x^5 for x>=243 follows by replacing |q| with x-1 in J (or by the A109 estimate). Consequently y^3<=x^9/(0.97|c|). In particular y<1.1*x^3/cuberoot(|c|). Let r be the smallest positive integer with |c| r^3>=110^3. Then y <= (r/100)x^3, using only integer comparisons.

## 2. Local quadratic factor over Z[A]/(A^N)

For fixed integral c and N=16, all four p_i are integral polynomials. Write l=p3. Its constant coefficient is zero. The p2,p1,p0 constant coefficients are 1,c-2,-1. Construct u,b,d successively by

    u_n = p2_n - sum_{i=1}^n l_i b_{n-i},
    b_n = p1_n - sum_{i=1}^n (u_i b_{n-i}+l_i d_{n-i}),
    d_n = p0_n - sum_{i=1}^n u_i d_{n-i}.

In the last equation u_0=1 is used. Each step is integral, with no division, and gives

    F(A,K) = (l(A)K+u(A))(K^2+b(A)K+d(A)) mod A^N.

The three convolution identities are independently checked in the verifier. At a hypothetical integral solution the first factor is congruent to 1 modulo a; it is a unit modulo a^N even for signed composite a. Thus a^N divides Q(a,k)=k^2+b(a)k+d(a).

Choose a nonzero h(A) of degree <=N-7. Define

    H=h(A)K^2+f(A)K+g(A),
    f=trunc_N(h b), g=trunc_N(h d).

The three top coefficients f_{N-3},f_{N-2},f_{N-1} are required to vanish. Every monomial H_ij A^i K^j then has i+3j<=N-1. Moreover a^N divides H(a,k). If, for an integer X>=243,

    sum_{i,j} |H_ij| X^(i+3j) r^j 100^(2-j) < 10000 X^N,

then the same normalized bound holds for every x>=X (each normalized monomial decreases in x). Hence |H(a,k)|<x^N, forcing H(a,k)=0.

A lattice of 10 independent h coefficient vectors supplies candidates. Scale each reconstructed monomial by the exact weight X^(i+3j)r^j100^(2-j); attach three additional coordinates equal to the top f coefficients times 10000 X^N. LLL is only a discovery heuristic. The verifier reconstructs H from h, checks the three zero coefficients and the strict integer inequality. The final X is minimized per row by binary search.

## 3. Exact elimination

For H=eK^2+fK+g define

    r1=p3(f^2-eg)-p2 ef+p1 e^2,
    r0=p3 fg-p2 eg+p0 e^2.

The identity e^2 F=(p3 e K+p2 e-p3 f)H+r1 K+r0 holds identically. Any common root (a,k) gives r1(a)k+r0(a)=0 and therefore

    P(a)=g(a)r1(a)^2-f(a)r0(a)r1(a)+e(a)r0(a)^2=0.

This argument does not divide by e or r1, so it remains valid at their zeros. Remove powers of A and nonzero integer content from nonzero P, since a!=0. Two verified rows suffice for each coefficient in the census: their primitive obstructions have constant gcd over Q[A]. No common root can then occur for |a|>=X. The verifier performs the polynomial gcd exactly over Z[A].

## 4. Exhaustive smaller-base sieve

For each prime p in 2,3,5,...,131 enumerate all a,k modulo p and solve the linear congruence in c

    F0+cF1=0,
    F0=k(ak-1)((2-a)+qk)-R14(a), F1=k(ak-1)qB.

If F1 is invertible there is exactly one admissible residue c. If F1=0, admit all c only when F0=0. Trial division verifies that every listed modulus is prime. Combine permitted a residues at the first six primes by CRT, visit every signed 2<=|a|<X in these classes, and check remaining primes. The sieve cannot discard a solution.

For each survivor isolate integer zeros of the exact cubic F(a,K). Its leading coefficient is nonzero for the stated a,c. Use the integral Cauchy bound M=1+ceil(max(|p2|,|p1|,|p0|)/|p3|). The derivative discriminant and integer square root give integer windows containing each real derivative zero. Check all integers in each window and the endpoints +/-M. Every gap with length >1 not covered by a window contains no derivative zero, so F is strictly monotone there. Bisection in sign-changing gaps exhausts all integer roots; verify any hit in the original normalized equation.

## 5. Reproduction and checked results

Source: [fixed_coefficient15_agent24.py](../sims/fixed_coefficient15_agent24.py). Python 3, SymPy. Run in a writable directory:

    python fixed_coefficient15_agent24.py --first 2 --last 64 --cert fixed64.json
    python fixed_coefficient15_agent24.py --first 2 --last 64 --cert fixed64.json --verify

The first command discovers integral rows and independently verifies them; the second refuses any missing row certificate and repeats the exact proof checks and finite sieve. No trust in the LLL transformation is required. Local complete second run:

    COMPLETE 120 coefficients 240 rows maxX 133826 domain 7965148 visits 738241 survivors 27 hits []

The signed base-coefficient finite domain is 7,965,148, with 738,241 CRT visits and 27 exact cubic tests. Generated certificate SHA256: 13de9b266d63982a0db67867fd17486c5202d8a0b203a3124da0000eb9efc9f6. This is a reproducibility record, not a required verifier input hash.

[Lean scalar certificate](../sims/FixedCoefficient15Agent24.lean) compiled locally in Lean 4.36.0-rc2: all eight declarations passed with only propext, Classical.choice, Quot.sound (strict_divisor needs only propext and Quot.sound). Formalizes the cubic expansion, linearity in c, cancellation of a-adic units for arbitrary signed integers, divisibility transfer, pseudo-remainder, elimination, and strict-divisor zero test. It does not formalize the Python census, height estimate, or polynomial series recurrence end to end.

## 6. Remaining work

Noncube |c|>=65 and cubes |d|>2048 remain unresolved. The local factor construction applies to all fixed integer coefficients; the finite theorem is exactly the certified interval, not a uniform-in-c claim. New direction: symbolic short rows in Z[c,A] and joint height regions, or eliminate c using the local factor together with the existing adjacent-repunit lattice. No new original-problem count.
