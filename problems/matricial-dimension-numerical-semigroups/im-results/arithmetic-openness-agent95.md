# Arithmetic openness, generic Galois groups and positive-spectrum realization

Agent 95, 11 December 2026. Companion theorem; no additional original count.

The aim here is to show that matrix realizability is far less rigid over Q than the cyclic or weighted-permutation examples might suggest. Every attainable exponent semigroup in dimension d>=2 occurs on an entire full-rank affine arithmetic lattice of rational matrices. In particular, minimal-dimensional realizations can be chosen to be strictly entrywise positive with d distinct real eigenvalues greater than 1, an irreducible monic characteristic polynomial, and full symmetric Galois group. The result uses only the known power-integral criterion and elementary CRT; it is independent of the model-theoretic decision algorithm.

## 1. Arithmetic stability of every positive-exponent realization

Suppose A is rational d by d with S(A) containing a positive integer. Its characteristic polynomial has integer coefficients (each eigenvalue has an algebraic-integer positive power), as proved in Chhabra–Garcia–Zhang–Zhang I, Theorem 3.1. The lattice

    L = Z^d + A Z^d + ... + A^(d-1) Z^d

is finitely generated, lies in a fixed rational denominator lattice, has full rank, and is preserved by A by Cayley–Hamilton. Choose a Z-basis as the columns of a rational invertible B; then C=B^(-1) A B is integral. This is the standard integral-similarity argument (Part I Theorem 3.3).

Choose a positive integer D such that DB and DB^(-1) have integer entries, and put M=D^2. For every integral matrix C' congruent entrywise to C modulo M, all nonnegative powers satisfy C'^n congruent to C^n modulo M. Thus

    A'=B C' B^(-1)
    A'^n-A^n = (DB) ((C'^n-C^n)/M) (DB^(-1))

is integral for every n. In particular S(A')=S(A) exactly, including infinitely many gaps if the semigroup is non-cofinite. No restriction on the determinant or eigenvalues of C' is imposed by this argument. The full family is A+M B Mat_d(Z) B^(-1). It is a full-rank affine lattice inside Mat_d(Q), contained in A+Mat_d(Z) by the displayed identity for n=1.

For S={0} and d>=2 use the nonintegral rational idempotent with first 2x2 block [[1,1/2],[0,0]] and a zero block of size d-2. It has integer characteristic polynomial and all positive powers equal the idempotent, so the same invariant-lattice proof applies. For S=N integral A works. Thus the theorem holds for every semigroup in every realizing d>=2; the scalar case S={0} instead has the direct lattice 1/2+Z (its powers never become integral).

Consequences: every realizable S has a positive lower density in a sufficiently fine fixed-denominator rational matrix grid (a full-rank affine sublattice has positive density there). Also its realizing matrices are Zariski dense in the full affine space of d by d matrices, not merely in a characteristic-polynomial stratum: a polynomial vanishing on a full-rank affine arithmetic lattice is zero by one-variable polynomial interpolation iterated in d^2 coordinates. This is for each fixed S, not merely the union of semigroup classes.

## 2. Arbitrary large-scale real matrix shapes

Fix any real d by d target T. For real R tending to +infinity, choose each entry of C'_R in the fixed congruence class modulo M closest to the corresponding entry of R B^(-1) T B. Entrywise errors are bounded by M, independent of R. Then

    B C'_R B^(-1) / R -> T.

Every unscaled A'_R realizes S. Consequently in any nonempty open cone of real matrices there is a realizing rational matrix. More strongly every target matrix is a limit of rescaled realizations with a uniform bounded additive error. This gives arbitrary prescribed nonempty robust spectral/sign configurations compatible with scaling.

For example, choose T to be a diagonal matrix with distinct positive diagonal entries plus a sufficiently small positive constant in all entries, so T is real symmetric positive definite with simple spectrum and strictly positive entries. A neighborhood of T consists of real matrices with all entries positive and distinct positive real eigenvalues: simple real roots stay real under small real-coefficient perturbations by disjoint sign-change intervals. Therefore for large R the A'_R are strictly positive entrywise and have all eigenvalues distinct and greater than 1. The argument does not assert that A'_R is symmetric.

## 3. Irreducible characteristic polynomials with Galois group S_d

For d>=2 additionally prescribe C' modulo fresh primes outside M. Over a finite field F_p there are irreducible monic polynomials of every positive degree; choose all fresh primes larger than d. Choose reduction at p_1 to be the companion matrix of a degree-d irreducible polynomial. For d>=3 prescribe at a second prime p_2 a companion whose characteristic polynomial factors into distinct irreducibles of degrees d-1 and 1. Prescribe at a third prime p_3 a companion with squarefree factor degrees 2,1,...,1. When d=2 the first congruence alone suffices. Such polynomials exist by finite-field theory and the choice of primes, and matrix congruences combine by CRT with the original C mod M.

Every integer C' in the resulting class has a monic irreducible characteristic polynomial (irreducible reduction at p_1). By the standard Frobenius factorization theorem at primes with squarefree reduction, its Galois group contains elements of cycle types (d-1,1) and (2,1,...,1). To recall the argument: for a squarefree reduction, the splitting field is unramified at that prime; Frobenius permutes the reduced roots by raising to the p-th power, and its orbit lengths are the degrees of the irreducible factors. Distinct reductions identify the permutation on the actual roots. Irreducibility gives transitivity. A transitive subgroup containing a (d-1)-cycle is 2-transitive (the stabilizer of the cycle's fixed point is transitive on the other points); with a transposition it contains all transpositions by conjugation and is S_d. For d=2 transitivity already gives S_2.

The enlarged congruence class still has a finite modulus. Apply the rounding construction of Section 2 to it. This proves simultaneously the entrywise positivity, simple positive real spectrum, irreducibility and full symmetric Galois group claims, in exactly dimension d. In particular for every proper numerical semigroup one may choose d equal to its matricial dimension. The same holds for non-cofinite nontrivial semigroups. For S=N in dimension 1, positive integers suffice; for S={0} in dimension 1, positive nonintegers suffice but the characteristic polynomial is not integral.

This gives a direct genericity theorem for the matrix realization problem. It is not a claim that the original source explicitly asked for this strengthening. 
