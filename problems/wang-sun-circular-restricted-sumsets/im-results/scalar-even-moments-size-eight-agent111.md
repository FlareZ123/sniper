# Centered moments for identical lists of size at most eight

Agent 111, 2026-12-15. **New companion theorem, author-level proof with exact computational certificates.** This is not a new count of an original open question. The original abelian case has already been resolved. The theorem below concerns the broader finite-group extension.

## Statement

For the residual geometric scalar problem of [the four-letter moments manuscript](scalar-even-four-letter-moments-agent111.md), every alphabet of size 5 through 8 satisfies the desired circular sumset lower bound. Combined with the preceding reductions and long-cycle theorem, this establishes the finite-group identical-list conjecture for every length and every alphabet of size at most eight. It does not settle the unbounded alphabet case.

We prove this simultaneously in every admissible prime characteristic and extension field. The finite computation is an exact polynomial Bezout certificate, not a search over bounded fields or sampled alphabets.

## Derivation

Use the notation of the earlier manuscripts: t=k-1, E=n(k-2), residual n even, 4<=n<4k-10, E<=p-1, field characteristic q>=p. Thus q>E. Let B be the scalar alphabet with k distinct values and normalize its mean to zero. Write g(X) for its monic alphabet polynomial and a_r for its first nonzero lower coefficient, indexed by degree k-r (2<=r<=k). Such an r exists because g cannot be X^k for distinct B. A failure has |C|=E by the single-deficit theorem. If h is the monic degree E polynomial vanishing on C, reducing P h(L) on the grid modulo g in each variable gives zero, where P is the cyclic product of differences and L=sum_i z^i X_i.

The earlier centered-moment argument gives the following necessary equations: the coefficient of P L^E at the top grid (t,...,t) vanishes; and for each grid d with sum d_i=nt-r and 0<=d_i<=t, the coefficient A_d of P L^(E-r) at d and the sum B_d of coefficients of P L^E at d+r e_i over indices d_i+r>t satisfy h_r A_d=a_r B_d. In particular every cross minor vanishes. This uses the nonzero single-deficit layer to eliminate h_1,...,h_(r-1); no assumption that the moment equations are sufficient is made.

### Normalized orientation coefficients

For bits b_i in {0,1}, choose X_i from edge i when b_i=0 and -X_(i+1) otherwise (cyclic indices). Put e_i=b_(i-1)+1-b_i, m=sum d_i-n, and s1=(n-1)(n+2)/2. The normalized polynomial Q_d(z) is the sum over bit patterns of

    (-1)^sum b_i * product_i (d_i)_(e_i) * z^(s1-sum_i i e_i),

where (d)_e is the falling factorial. The exponent is also sum_(i<n-1)(1-b_i)+(n-1)b_(n-1), so is nonnegative and at most 2n-2. By the multinomial theorem the coefficient at d in P L^m is

    m! z^(sum_i i d_i-s1) Q_d(z) / product_i d_i!.

This expression is valid in the field for nonzero z; any negative exponent is interpreted as an inverse. The transfer matrices in the code are the two-by-two transition weights for consecutive bits. For i<n-1 the matrix (rows b_(i-1), columns b_i) is [[d_i*z,-1],[d_i*(d_i-1)*z,-d_i]]. For the closing edge the matrix is [[d_i,-z^(n-1)],[d_i*(d_i-1),-d_i*z^(n-1)]]. The trace of their product is exactly the bit sum above. The code also independently enumerates the bit sum for every used grid in profiles n<=8.

For each eligible overflow index i define D_i=product_(j=1)^r (d_i+j) and K=product of all such D_i. Define

    A'_d=K Q_d,
    B'_d=sum_(i:d_i+r>t) (K/D_i) z^(ir) Q_(d+r e_i).

Here all factorial arguments are at most 2t+1<=E, as are E-r and E. Every denominator is invertible in characteristic q>E. Dividing the original moment equation by the common coefficient factor gives

    (h_r/a_r) ((E-r)!/E!) A'_d = B'_d.

Consequently M_ij=A'_i B'_j-A'_j B'_i vanishes for any pair of selected grids.

### Exact certificates

Let T be the primitive polynomial obtained by dividing Q_(t,...,t) by its integer content. The code checks that the content is nonzero and has no prime divisor larger than E, so T(z)=0 is necessary. For each profile (n,k,r), use the explicitly defined small family of concentrated and two-site deficit grids in grids(). The code generates integer polynomials U,V_ij and a positive integer C such that

    U T + sum_(i,j) V_ij M_ij = C.

It checks the identity by independent integer convolution and checks by repeated exact division that C has no prime divisor larger than E. Thus C is nonzero in the field, contradicting simultaneous vanishing. SymPy rational gcdex is only a certificate generator, and is not trusted for the final identity. The proof does not depend on polynomial degree bounds for possible common roots in the field.

There are 24 residual (n,k) profiles: 3, 5, 7 and 9 for k=5,6,7,8 respectively. Their respective first-moment case counts are 12, 25, 42 and 63, totalling 142. An independent BigInt resultant calculation found no obstruction surviving any of these 142 cases. The Python certificate replay is the authoritative reproducible calculation; the CI workflow runs it in four independent jobs.

## Formal verification scope

SunMomentCert111.lean proves soundness of the integer-list polynomial evaluator over an arbitrary commutative ring, including addition, scalar multiplication, multiplication and summed products. The Python generator emits actual literal integer certificate arrays and Lean checks their identities by kernel reduction using decide (not native_decide). Locally all six generic soundness theorems and all twelve k=5 generated identities compiled with warnings as errors, and leanchecker replayed the module successfully. The larger cases are computed by exact integer arithmetic; the push workflow requests Lean replay for each alphabet size separately. CI results must be checked before claiming the remaining generated identities have passed Lean. The coefficient interpretation, previous reductions and nonzero characteristic argument remain mathematical proofs, not a fully mechanized theorem statement.

Reproduce with Python 3 and sympy==1.14.0:
    python3 verify_moment_profiles111.py --min-k 5 --max-k 8
For the Lean data, add --lean SunMomentGenerated111.lean --lean-max-k 5 (or run each larger k separately). Compile SunMomentCert111.lean first and set LEAN_PATH=. for the generated module. The workflow documents exact invocation and axiom-report checks.

## Status

Independent review required. Remaining finite-group residual profiles now have k>=9, even 4<=n<4k-10, E<=p-1 and exceptional top coefficient, conditional on prior reductions. This is progress on the finite-group extension only, not a claim that the original already-resolved abelian question has a second solution count.
