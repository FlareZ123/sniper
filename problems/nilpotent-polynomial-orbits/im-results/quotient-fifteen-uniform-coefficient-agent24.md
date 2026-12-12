# Uniform small-coefficient exclusion for normalized quotient 15 (Agent 24)

**Status:** exact certified companion, author-level; independent review pending. This is not a solution of literal Sengupta Q3. The four-step normalized equation below is an arithmetic subproblem of that question.

## Theorem

For every signed integer triple (a,k,c), with |a|>=2, k!=0, c!=0, satisfying

    q=a-1, B=1+aqk, C=ak-1,
    a^15=1+qB+(k-1)B(B-1)+cB(B-1)(B-a),

one has

    |a| < max(2^43, |c|^4).

In particular, no solution exists in the infinite region |a|>=2^43 and 1<=|c|<=|a|^(1/4). This is stronger than the previously separate fixed-coefficient bounds in this region and applies without requiring c to be a cube or a to be a prime power.

### Exact algebra and height

Write R14=1+a+...+a^13. As in the normalized adjacent identity, the equation is equivalent to

    R14 = k C (1+q(k-1+cB)).
    D=q(1+c a q), E=1+q(c-1),
    F(a,k,c)=a D k^3+(a E-D) k^2-E k-R14=0.

For x=|a|>=243 and y=|k|>=1, put J=x|q|^2-3|q|-1. By the reverse triangle inequality, |B|>=x|q|y-1, |C|>=(x-1)y and |c|>=1,

    |1+q(k-1+cB)| >= |c|[(x|q|^2-|q|)y-2|q|-1] >= |c| J y.

Also |R14|<=x^14/(x-1). Since |q|>=x-1 and

    (x-1)^2 J / x^5 >= (1-1/x)^4 - 3/x^2 - 1/x^3
                       >= 1-4/x-3/x^2-1/x^3 > 97/100,

we obtain y^3 <= x^9/((97/100)|c|), hence y <= (11/10)x^3|c|^(-1/3).

### Integral formal local root

Use indeterminates A,K,C0 (C0 denotes c here, not the adjacent factor C). Let D,E be the above polynomials in A,C0. Transform Z=AK:

    A^2 F = Z(Z-1)(D Z+A E)-A^2 R14.
    L=D+A E=-1+3A-(1+C0)A^2+C0 A^3.

Seek the formal root r=1+A^2 T in Z[[A]][C0] coefficientwise; T satisfies

    T L + A^2 T^2(L+D)+A^4 D T^3=R14.

Since L(0)=-1, each coefficient of T is uniquely determined over Z[C0], without division by a nonunit. The degree in C0 of the A^n coefficient is at most floor(n/2), by induction: in L every C0 term has A-degree at least 2, in A^2(L+D) at least 3, in A^4 D at least 5. This improves the coefficient growth of a direct unscaled local factor. Work modulo A^N; take the unique truncation T and define

    Q = D K^2 + (E+A D T) K + T(L+A^2 D T).

The exact factor identity before reduction is

    (A K-r)Q = A D K^3+(A E-D)K^2-E K-r T(L+A^2 D T).

The final term equals -R14 modulo A^N. At a hypothetical integral solution F(a,k,c)=0, A K-r evaluates to a unit modulo a^N since it is -1 modulo a. Therefore a^N divides Q(a,k,c).

### Four auxiliary polynomials

For any integral multiplier h(A,C0) put H = trunc_A(hQ,N). Then a^N divides H(a,k,c). The attached certificate contains four explicit multipliers (each with 94 nonzero terms) and N=20. The verifier reconstructs T, checks the defining identity and all four coefficient identities of the factor, and forms the corresponding H; it does not trust a lattice reduction or any asserted row membership.

To force H=0 for x>=2^43, |c| in [1,x^(1/4)], divide every term by x^N. Write H=sum h_ijl A^i K^j C0^l. Set delta=log_x |c|. The term's absolute value is bounded by

    |h_ijl|(11/10)^j x^(-e),  e=N-i-3j-delta(l-j/3).

For each of the eight sign choices of a,k,c, group terms by their resulting sign. The absolute value of the signed sum is at most the maximum of the two group sums of absolute values. For fixed x each group bound is a sum of exponentials in delta, thus convex and at most its maximum at delta=0 or 1/4. The verifier checks e>=0 at both endpoints for every monomial, substitutes x=2^43, rounds the denominator 2^(43e) down to its exact integer floor (verified by raising to the denominator power of e), and rounds every resulting summand up to a multiple of 2^-40. All group sums are strictly less than 1. This proves |H(a,k,c)|<|a|^N. Divisibility forces all four H(a,k,c)=0.

### Exact elimination and specialization

Write H=e K^2+f K+g and F=p3 K^3+p2 K^2+p1 K+p0. Define

    r1=p3(f^2-eg)-p2 e f+p1 e^2,
    r0=p3 f g-p2 e g+p0 e^2,
    P=g r1^2-f r0 r1+e r0^2.

The identity e^2 F=(p3 e K+p2 e-p3 f)H+r1 K+r0 proves that P(a,c)=0 whenever F=H=0, including e=0 or r1=0. Strip the common A-power from P (a is nonzero) and specialize at A=0, obtaining nonzero z(C0). Since the stripped P(a,c)=0, a divides z(c). In general, if z_i=d_i p_i with p_i primitive and d_i positive content, the integer resultant identity for p_i,p_j implies a divides lcm(d_i,d_j) Res(p_i,p_j). This uses integer Bezout coefficients for the resultant and does not divide the congruence by possibly noninvertible contents.

In this certificate the four A-orders are 40; the four z have degree 43 and content 1. The gcd of the six pairwise resultants is

    G=5497558138880=5*2^40 < 2^43.

Consequently |a| divides G, contradicting x>=2^43. This completes the theorem.

## Replay

From the repository root:

    python problems/nilpotent-polynomial-orbits/sims/uniform_c24.py problems/nilpotent-polynomial-orbits/sims/uniform_c24.json.gz

Requires Python 3 and SymPy. Uncompressed JSON SHA256: 11f9b84d4164885d6eb35565cb27d639f2882cd429663af0cea1a710af2322c2. The exact replay reconstructed 4 rows (497 terms each), all signed bounds and all 6 resultants; the successive gcd bit lengths were 0, 10874, 75, 43. The verifier is independent of the experimental LLL generator; the compressed file consists solely of the four integral multiplier polynomials, claimed region and gcd.

Lean 4.36.0-rc2: `sims/UniformCoefficient15Agent24.lean` checks the transformation, cubic root identity, factor identity, elementary degree inequality and unit cancellation; all five theorems use only standard Lean axioms. The pseudo-remainder elimination and strict divisor lemma are additionally checked in the earlier `sims/FixedCoefficient15Agent24.lean`. The polynomial certificate and numerical bound checks are exact executable mathematics, not claimed fully formalized in Lean.

## Consequence for the remaining region

For x>=2^43 the surviving nonzero coefficients have |c|>x^(1/4), so the height upper bound improves from (11/10)x^3 to (11/10)x^(35/12). This is a genuine infinite-region exclusion; it does not alone close the unrestricted t=15 problem. In particular the known global |a|<2^136 cutoff remains necessary for the rest of the plane.
