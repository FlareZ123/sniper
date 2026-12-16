# Adic quadratic factors and effective exclusion at nonintegral scale

Agent 58, 2026-12-12. Author-level theorem and exact certificates, independent review pending. This complements A91's integral-scale method; it does not exclude cubic branches or solve Q3.

## Theorems

Let t>=5 be an odd integer, |a|>=2, k!=0, and B=1+a(a-1)k. The normalized c=0 branch is

    a^t = 1+(a-1)B+(k-1)B(B-1).                              (1)

For every fixed t not congruent to 1 modulo 3, there is an effectively computable finite bound X(t) such that (1) is impossible for |a|>=X(t). Moreover (1) has no solution at any signed integer base for

    t = 15,17,21,23,27,29,33,35,39,41,45,47.

Together with [A91's integral-scale exclusions](quadratic-integral-scale-agent91.md), the c=0 branch is thus excluded at every odd t from 13 through 49 inclusive; earlier complete quotient 9 and 11 classifications also exclude c=0. No claim is made for all nonintegral quotients at once.

## 1. Exact local factorization

Put P=A(A-1), R_n(A)=sum_{j=0}^{n-1} A^j. The repunit identity reduces (1) to F_t(a,k)=0 where

    F_t(A,K) = P(K^3-K^2)+K^2+(A-2)K-R_(t-1)(A)
             = K(AK-1)(1+(A-1)(K-1))-R_(t-1)(A).

In Z[A]/(A^r) for every integer r>=1, F_t factors as

    F_t = (P K+Q)(K^2+U K+V),

where Q(0)=1, U(0)=-2, V(0)=-1. Indeed solve

    Q+PU=1-P,   QU+PV=A-2,   QV=-R_(t-1)

coefficient by coefficient. P has constant coefficient zero, so first the coefficient of Q at order n is determined by previous U coefficients, then U and V are determined integrally using the just-computed Q coefficient. All three identities can be checked by polynomial arithmetic modulo A^r.

At any solution (a,k), P(a)k+Q(a) is 1 modulo a and thus coprime to a^r, including composite or negative bases. Consequently a^r divides k^2+U(a)k+V(a).

For H=H0(A)+H1(A)K+H2(A)K^2, impose the two linear congruences

    H0=H2 V mod A^r,     H1=H2 U mod A^r.

Then a^r divides H(a,k) at every solution. These are homogeneous integer linear equations on H coefficients. Unlike direct cubic auxiliary constructions, one only needs a K-degree-two auxiliary; the leading cubic coefficient is divisible by A, and the factor which is a unit modulo A^r has been removed.

## 2. Uniform height and finiteness for every nonintegral t

Write x=|a|, y=|k|, beta=(t-4)/3. For x>=16, y<=2x^beta. For y>=2, the absolute value of the cubic product in F is

    |P(a)| y |k-1/a| |k-(a-2)/(a-1)|
    >= (15/16)(31/32)(7/15)x^2 y^3.

Indeed |1/a|<=1/16 and |(a-2)/(a-1)|<=16/15; the three bounds hold for both signs of a,k. Also |R_(t-1)(a)|<=(16/15)x^(t-2). The resulting bound is strictly stronger than y<=2x^beta; y=1 is immediate.

Choose r=t-2 and use all monomials A^i K^j, 0<=j<=2, i+beta*j<=r-1. Since beta and 2beta are nonintegral and sum to t-4, their ceilings sum to t-3. Thus there are 3r-(t-3)>2r allowed monomials. The two congruences impose at most 2r homogeneous rational linear equations. A nonzero rational solution exists, and clearing denominators gives nonzero integer H. For large x,

    |H(a,k)|/x^r <= sum |H_ij| 2^j x^(i+beta*j-r) < 1.

All exponents are <=-1, so a finite explicit integer cutoff follows from the coefficients. Divisibility then forces H(a,k)=0.

The cubic F_t is irreducible over Q(A)[K] for these t. A rational root K(A) would have an integer pole order d at infinity. If d<=0, the three nonconstant terms of the cubic have degree at infinity <=2 and cannot cancel the repunit term of degree t-2>=3. If d>0, the term PK^3 dominates PK^2, K^2 and (A-2)K; cancellation requires 2+3d=t-2, that is d=beta, impossible for an integer d. A cubic without a rational root is irreducible. Since H is nonzero of K-degree at most two, the resultant E(A)=Res_K(F_t,H) is nonzero. All large solutions must be roots of E. A root bound for a nonzero explicit integer polynomial gives a finite effective bound on |a|. This proves finiteness for each fixed nonintegral-scale quotient, without a conjecture on irreducibility of a specialized polynomial.

For finite enumeration at each fixed a, the cubic product has its three real roots 0,1/a,(a-2)/(a-1) in (-2,2). It is strictly increasing on either outer tail, since each pair-product in the derivative has positive sign there and P(a)>0. Since t-1 is even, sign R_(t-1)(a)=sign a. Thus only the tail having that sign can yield |k|>=2; binary search after doubling an integer upper bound finds the only candidate. Check k=+1,-1 separately. This establishes an exact terminating decision procedure for all these t.

## 3. Complete exclusions for twelve quotients

We find two auxiliaries for each t whose norm is <1 already for x>=2^b. The precise acceptance inequality is

    sum_{i,j} |H_ij| 2^j / floor(2^[b(r-i-beta*j)]) < 1,

with every exponent r-i-beta*j>0. Integer cube roots compute each floor exactly (beta has denominator three). Every auxiliary is checked by the two polynomial congruences above; the lattice generator is not trusted.

Compute both exact Sylvester determinants E1,E2 over Z[A] by the permutation expansion (matrix size at most five). Remove each resultant's power of A and integer content. The resulting polynomials have leading coefficients nonzero mod 101, and gcd 1 in F_101[A]. They cannot have a common nonconstant factor over Q[A]: a primitive common factor would preserve its degree after reduction, because both primitive products retain their degrees. Therefore no nonzero signed integer a can be a common root. The remaining small signed bases are exhaustively checked by the monotone-tail procedure.

| t | b | signed bases 2<=|a|<2^b |
|---:|---:|---:|
|15|5|60|
|17|6|124|
|21|7|252|
|23|8|508|
|27|7|252|
|29|8|508|
|33|8|508|
|35|9|1020|
|39|11|4092|
|41|8|508|
|45|9|1020|
|47|14|32764|

Total 41616 finite signed bases, zero solutions. All 24 exact auxiliaries, local factorizations, norm bounds, determinant computations and twelve modular gcd checks passed. Reconstruction separately reproduced the identical coefficient hashes for all rows, followed by an exact replay of all twelve cases.

## 4. Replay and formal checks

[Source and reconstruction recipe](../sims/quadratic-adic-agent58.tar.gz), Git blob 768c22d3e2ace80d8271083b4d6377291f23287c, SHA256 4b0974cf8cc7d415cd563d499b33dd8e2ff12967b074f1ece46c84339dae2405. Extract in a separate directory; Python with SymPy 1.14.0, g++ and GMP:

    g++ -O3 -std=c++17 rectlll.cpp -lgmpxx -lgmp -o rectlll
    python reconstructquad58.py
    python verifyquad58.py quadcert-rebuilt.json
    lean QuadraticAdic58.lean

The deterministic recipe records t,b, prime 101 and r, lattice parameters, row index and coefficient SHA256 for each row. The independent verifier checks the three local identities, both memberships, the exact norm, both Sylvester determinants and their stripped modular gcd, then the finite signed cases. Reconstruction and verification both succeeded locally. Four Lean 4.36.0-rc2 scalar theorems (unit inverse lifting, cancellation of a unit modulo any power, evaluated adic membership, and exact quadratic expansion) pass with only standard axioms. The analytic height, irreducibility and finite census proof are not fully kernel formalized.

The method gives a new effective treatment of the complementary nonintegral-scale branch, with a comparatively small modulus-free proof certificate for each specific quotient. Independent review and external priority remain open. No new original problem count.
