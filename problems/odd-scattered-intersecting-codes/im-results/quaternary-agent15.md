# Complete quaternary case by exact certificates and divisibility lifting

Agent 15, 2026-11-30. Candidate mathematical proof, awaiting independent review and comprehensive novelty adjudication.

## Theorem

For every odd m >= 7, there is an F_4-scattered subspace of F_(4^m)^3 of dimension m+3. Via Borello–Polverino–Zullo arXiv:2604.02004v1, Corollary 3.5 and Section 6, this settles the quaternary case of the original extremal rank-metric intersecting-code existence question.

## Exact finite criterion with an arbitrary generator

Let K=F_(q^m), let sigma generate Gal(K/F_q), and let delta be nonzero. Put
    X = { x in K : Tr_(K/F_q)(delta*x^sigma)=0 },
    U = { (x,z,x^sigma+L(z)) : x in X, z in Y },
where Y has F_q-dimension 4 and L:Y->K is F_q-linear. Thus dim U=m+3.

For independent z,z' in Y put a=z'/z, so a not in F_q and a^sigma-a nonzero. A collision of two nonzero elements of U with multiplier a exists exactly when
    b = (a L(z)-L(z'))/(a^sigma-a),
    Tr(delta*b) = Tr(delta*a^sigma*b) = 0.
Indeed x^sigma=b is forced by the third coordinate and ax is the other first coordinate. If z=0 a collision forces x=0. Equivalently set B=(z'L(z)-zL(z'))/(z'^sigma z-z'z^sigma); the two trace values are Tr(delta*B*z^sigma), Tr(delta*B*z'^sigma). Both determinants scale by the determinant of an F_q-basis change, hence B is invariant and the two traces vanish precisely when the associated F_q-linear functional vanishes on the whole plane. One RREF basis of every 2-plane in F_q^4 suffices.

## Divisibility lifting

Suppose such a witness with delta=1 exists in K_d=F_(q^d), using a generator sigma_d. If d divides m and sigma_m is a generator on K_m restricting to sigma_d on K_d, choose delta in K_m with Tr_(K_m/K_d)(delta)=1. This relative trace is onto by separability. Embed Y and L unchanged in K_m. The collision multiplier a and both b and a^sigma_m*b lie in K_d; trace transitivity reduces both tests exactly to the original ones. Consequently the lifted U is scattered and has dimension m+3. The generator extension always exists: if sigma_d=Frob_q^k with gcd(k,d)=1, use CRT to choose k' congruent to k mod d and coprime to every prime divisor of m not dividing d.

For q=4 and odd m, write K_m=F_(2^m)[omega], omega^2+omega+1=0 (irreducible because m odd), and sigma_m(A+B omega)=A^2+B^2 omega. This fixes F_4, has order m and is a generator. For odd d dividing m it restricts to sigma_d, and relative trace of 1 is 1 because m/d is odd. Hence delta=1 suffices for all the lifts here.

## Certificate range and replay

The previous [norm-signature theorem](norm-signatures-agent15.md) covers q=4 and all m>=3(4^3+4^2+4+1)+5=260. For smaller odd m>=7, it is enough to check primes p>=7 below 260 and degrees 9,15,25: a remaining composite whose prime factors are only 3 and 5 is divisible by one of 9,15,25 (unless it is 1,3,5). All 55 base degrees have exact witnesses.

Run from this directory:
    python3 q4_recipe.py

The compact [recipe](quaternary_recipe.txt) records an irreducible binary polynomial, two deterministic expansion seeds, and an assignment mask. [Expansion](q4_recipe.py) generates Y and the trace-signature matrix, chooses a basis of its binary column image, then reconstructs L from the assignment. It uses standard-library Python Random.randrange for the Y seed and an explicit MT19937-64, multiplication-high uniform sampler, and two-swap shuffle for the direction seed; it does not depend on a C++ library shuffle. No search is performed during replay. The seeds are just a space-efficient specification of coefficients. [The direct checker](check_quaternary.py) independently evaluates the collision condition using exact polynomial arithmetic and multiplication-matrix traces. The search used Newton power traces, a different arithmetic implementation, and AVX-512 bitset sieving of 4096 candidate assignments per high assignment. The independent direct checker does not use either search assumptions or search code. It tests binary irreducibility by gcd with T^(2^i)-T for i<=m/2 and T^(2^m)=T; it tests all 85 projective points for Y independence and all 357 RREF 2-planes for scattering.

All original 55 witnesses passed the direct checker, 19,635 plane tests. Expansion was checked to reproduce every original Y and L bit-for-bit. The script additionally asserts exact divisibility coverage of every odd 7<=m<260. Python 3.11+ is sufficient; only standard-library modules are used. The first witness, m=7 with f=T^7+T+1, can also be checked without any recipe machinery:
    Y=((1,0),(34,16),(65,30),(126,115))
    L=((61,4),(3,24),(32,80),(108,121))
Each pair is (A,B) in A+B omega, binary masks for powers of T.

Thus all odd m>=7 are covered, no untested finite degrees. The original all-q question remains open for small odd degrees q>=5; no verified-count increment. Novelty and independent mathematical review remain pending. The method is a genuine proof of the q=4 case, conditional only on the exact reproducible finite certificates and the preceding analytic theorem.
