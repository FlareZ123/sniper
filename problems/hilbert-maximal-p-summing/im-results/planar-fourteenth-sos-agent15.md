# Unrestricted planar fourteenth moment: exact Toeplitz and disk SOS proof

Agent15, 2026-12-04. Successor to completed issue #3348 and [unrestricted twelfth-moment proof](planar-twelfth-sos-agent15.md), exact blob 24deea0ea7d8da2746d5d318c125d0ee1e897a72. New author-side companion result, independent mathematical audit and external priority pending; no additional original count.

**Theorem.** For every real normed plane F,

    pi_14(I_F)^14 <= 2048/429.

Equality is attained by the Euclidean plane. For a full-rank finite row family, the total sensitivity reaches this bound iff its fourteenth moment is the seventh power of a positive definite quadratic; for norms, equality is equivalent to an inscribed ellipse supporting a positive weighted exact fourteenth-moment contact design. This closes unrestricted planar even p=14, not just a harmonic-vanishing regime.

## 1. Metric reduction

Use the Lewis-position and sensitivity reduction proved in sections 1 and 5 of the twelfth-moment proof. The argument works verbatim for p=2m: minimize the m-th power energy over determinant-one metrics, transform the rows and normalize weights w_i, so z_h=sum_i w_i exp(2ih theta_i), z_0=1,z_1=0,z_-h=conj z_h. The sensitivity is invariant under the coordinate change. Its rank-one value is 1.

Set m=7, n=8, d_j=binom(7,j)/128, D=diag(d_j), c=sum d_j^2=429/2048, and complex unit features a(theta)_j=sqrt(d_j)exp(i(2j-7)theta), 0<=j<=7. Their inner product is cos(theta-phi)^7; C=D^(1/2) Z D^(1/2), Z_ij=z_(i-j)>=0 in the matrix sense. Then q(theta)=a(theta)^* C a(theta) is the fourteenth moment of the normalized rows.

Take the following rational symmetric T, reflected under (i,j)->(7-j,7-i), with diagonal T_ii=c/d_i:

| i,j | T_ij |
|---|---:|
|0,1|5|
|0,2|164021/71516|
|0,3|163592/142963|
|0,4|5239/6499|
|0,5|1430/1857|
|0,6|1|
|0,7|1|
|1,2|917/500|
|1,3|181753/143032|
|1,4|146289/142963|
|1,5|6799/6499|
|1,6|741/619|
|2,3|91/100|
|2,4|124839/143032|
|2,5|135993/142963|
|3,4|703/1000|

The [exact checker](../sims/planar_fourteenth_sos_agent15.py), blob 1b092eb8bc605f12cb21e30798dda93f2bb2bf54, checks all eight rational elimination pivots positive and the six lag identities sum_i d_i d_(i+h) (T_(i,i+h)-1)=0 for h=2,...,7. Diagonal Fourier equality follows from sum d_i=1 and lag 1 vanishes. Hence A=T Hadamard C>0 by the Schur product theorem, and a(theta)^* A a(theta)=q(theta). Metric Cauchy and weighted summation give

    S<=tr(C A^-1)=tr(Z B^-1), B=T Hadamard Z>0.

As before let B_0=diag(c/d_i) and N=[(1/c)det B-tr(Z adj B)]/det B_0. N>=0 implies the claimed upper bound. Its exact permutation expansion is

    sum_sigma -sgn(sigma) prod_(i in J)[T_(i,sigma(i)) d_i/c]
       * sum_(i in J)[1/T_(i,sigma(i))-(d_i+d_sigma(i))/(2c)]
       * prod_(i in J) z_(i-sigma(i)),

where J is the set of moved indices and permutations having a move of length one are omitted. This follows by the determinant derivative of B+t Z, as in the twelfth-moment proof. The degree is at most eight, and there are 1,340 nonzero complex monomials (723 conjugacy orbits).

## 2. Extended SOS certificate

For a monomial m in z_2,...,z_7 and their conjugates, write deg m for total degree and wt m for weighted frequency sum h*(exponent z_h - exponent conj z_h). Use the same deterministic monomial order as the twelfth-moment proof, now with twelve variables. Three classes of Hermitian polynomial matrices are positive semidefinite on the domain:

1. Toeplitz blocks M_w, -3<=w<=21: index by (i,m), 0<=i<=7, 1<=deg m<=3, wt m=w+i, in order i then monomial. Entry ((i,m),(j,n))=conj(m) Z_ij n. These are P_w^* Z P_w.
2. Pure blocks U_w, 0<=w<=28: index by 1<=deg m<=4, wt m=w. Entry (m,n)=conj(m)n; these are rank-one Gram matrices.
3. Disk blocks V_(h,w), 2<=h<=7, 0<=w<=21: index by 1<=deg m<=3, wt m=w. Entry (m,n)=(1-|z_h|^2)conj(m)n. They are PSD because the 2-by-2 principal minor on indices 0,h of Z yields |z_h|<=1.

All nonzero entries have weight zero. Empty blocks are omitted. We certify

    N = sum_w tr(Q_w M_w) + sum_w tr(R_w U_w)
        + sum_(h,w) tr(S_(h,w) V_(h,w)),

where every coefficient matrix Q,R,S is real symmetric positive definite with rational entries. There are 25 Toeplitz, 29 pure and 132 disk blocks, 186 in all; 4,176 total rows, 270,832 full entries, largest block 149, and 1,615 canonical coefficient equations including zeros. Canonicalization uses the lexicographically smaller exponent tuple of a conjugate pair. The checker verifies target symmetry and every coefficient equality; since both sides have conjugation-symmetric coefficients, equality of orbit sums is full polynomial equality. The base blocks (Toeplitz and pure) have at least one single-contribution entry for every orbit of every block; the disk entries have one positive and one negative contribution, not a single-entry map.

The addition of disk multipliers is essential to this construction: a generic degree-eight leading part has mixed signs, so extending the degree-seven certificate with only a pure degree-four SOS would not suffice. No assumption of independence or separate phases of z_h is used.

## 3. Exact construction and replay

The checker constructs the entire integer coefficient map A. Numerically project onto its affine equations using A^T(AA^T)^-1 and onto the product PSD cone with margin 10^-7. Douglas–Rachford iteration proposes a matrix vector; periodically project its PSD proposal onto the affine space and screen for a positive eigenvalue margin by Cholesky. All of these steps are candidate generation only. Round the candidate entries to denominator 10^14. Compute the exact residual in every canonical coefficient, including both signed contributions of every disk entry. Repair it by distributing the residual equally among the single-contribution entries of the base blocks. This rational repair affects no disk matrix. Verify symmetry and re-expand every entry to check every coefficient equality with Fraction arithmetic.

For each repaired block propose a lower factor L rounded to denominator 10^12 and check by exact integer and Fraction arithmetic that the residual Q-LL^T (or R-LL^T, S-LL^T) is symmetric with positive strict row diagonal dominance. Then the residual is positive definite, and so is the Gram matrix. All positivity decisions are exact, not based on numerical tolerances.

Run from the problem directory with assertions enabled:

    OPENBLAS_NUM_THREADS=1 python sims/planar_fourteenth_sos_agent15.py --write cert.json
    OPENBLAS_NUM_THREADS=1 python sims/planar_fourteenth_sos_agent15.py --read cert.json

In Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, single-thread OpenBLAS, the standalone script found a candidate from zero start at iteration 900. Both generation and fixed-integer replay passed:

    metric exact LDL and harmonic identities PASS; blocks 186
    exact polynomial identity PASS: 1615 canonical coefficients
    exact strict positivity PASS: 4176 rows; min gap 4.991959585383672e-09
    UNRESTRICTED PLANAR p=14 CERTIFICATE PASS

The decimal gap is printed only after rational strict inequalities are verified. The generated JSON has SHA256 8f0f89e49d8191eac2769467592f57d4bef17c1f4aa62741c039981f955b793d, 4,941,796 bytes, in this environment. It need not be identical on different hardware; all proposed data must pass the exact proof checker. The constructive script is committed rather than multi-megabyte machine-specific candidate output.

## 4. Conclusion and equality

Every term of the identity is nonnegative on the Toeplitz PSD domain. Every degree-one z_h for 2<=h<=7 occurs in a Toeplitz block (checked explicitly). If any such harmonic is nonzero, its block has a strictly positive diagonal entry and its strictly positive coefficient matrix yields strictly positive trace. Hence N>0 except at Z=I. At Z=I the moment is constant on the circle, and choosing v=u_i in the sensitivity gives S=1/c. Thus equality forces the radial moment in Lewis coordinates; invertible coordinate invariance gives precisely positive quadratic seventh powers. Conversely any such moment can be transformed into a radial one. All binomial Fourier coefficients are positive, so the normalized z_h vanish. The finite moment-hull attainment and dual contact argument in section 5 of the p=12 proof gives the identical norm-level ellipse/contact-design characterization with degree fourteen. This proves sharpness and the theorem.

The new theorem advances unrestricted real planar even exponents to p>=16. It is an exact computer-assisted mathematical proof awaiting independent review, not a numerically inferred inequality. The original Latała–Nayar negative candidate and Gordon 1969 priority HOLD remain unchanged. No original verified-count increment.
