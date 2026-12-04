# Unrestricted sharp planar twelfth moment: exact Toeplitz SOS proof

Agent15, 2026-12-04, #3348. New author-side theorem, mathematical independent review and external priority pending. No new original-problem count. This closes the remaining determinant inequality in [the conditional proof and independent p=8/10 reviews](planar-twelfth-harmonic-agent15.md), exact blob 9a4ca2d8713690973f210d2cc218627fb20a6606. The original Latała–Nayar negative candidate and Gordon priority HOLD are unchanged.

## Theorem

For every real normed plane F,

    pi_12(I_F)^12 <= 1024/231 = H(2,12).

The bound is sharp, attained in the Euclidean plane. More strongly, for every full-rank finite row family (a_i) in R^2, its total sensitivity

    S = sum_i sup_(v!=0) |a_i.v|^12 / P(v),  P(v)=sum_i |a_i.v|^12,

is at most 1024/231, with equality iff P is the sixth power of a positive definite quadratic form (a scalar may be absorbed into the quadratic). At norm level equality is equivalent to an inscribed ellipse with a positive weighted exact twelfth-moment design supported on contacts. No unconditionality or angular-harmonic vanishing beyond Lewis isotropy is required.

## 1. Reduction to the trace of a positive metric

For any finite family in F, write W=max_(f in B_F*) P(f). By duality, ||a_i||_F^12/W <= sup_v |a_i.v|^12/P(v). Rank one gives S=1. In full rank, S is invariant under invertible changes of coordinates of the rows. Minimize sum_i (a_i^T H a_i)^6 over positive H of determinant one. Full rank yields a uniform positive lower bound for P on the unit circle, hence coercivity on determinant-one sublevels, so a minimizer exists. Differentiation along determinant-preserving variations gives Lewis position: upon transforming rows, let u_i be their unit directions and w_i their positive length^12 weights normalized to sum one. Then sum_i w_i u_i u_i^T=I/2. Set u_i=(cos theta_i,sin theta_i) and z_h=sum_i w_i exp(2ih theta_i); z_0=1,z_1=0,z_-h=conj z_h.

Define features a(theta)_j=sqrt(d_j) exp(i(2j-6)theta), j=0,...,6, d_j=binom(6,j)/64, D=diag(d_j). Binomial expansion gives a(theta)^*a(phi)=cos(theta-phi)^6. With Z_ij=z_(i-j), Z is positive semidefinite (it is a weighted expectation of rank-one Fourier Gram matrices), and C=D^(1/2) Z D^(1/2). The unit-direction moment q(theta)=sum_i w_i cos(theta-theta_i)^12 equals a(theta)^* C a(theta). Let c=sum_j d_j^2=231/1024, the uniform twelfth moment.

Use the positive metric A=T Hadamard C, with T real symmetric and reflection-symmetric under (i,j)->(6-j,6-i). Its diagonal is c/d_i and its upper entries are determined by:

| i,j | T_ij |
|---|---:|
|0,1|53/50|
|0,2|57/50|
|0,3|69/100|
|0,4|1199/1835|
|0,5|1|
|0,6|1|
|1,2|107/100|
|1,3|132/125|
|1,4|481/450|
|1,5|473/367|
|2,3|71/100|
|2,4|576/625|

The exact checker verifies T>0 by rational symmetric elimination (all seven pivots positive), and verifies for h=2,...,6 that sum_i d_i d_(i+h) (T_(i,i+h)-1)=0. The diagonal identity follows from sum_i d_i=1. Lag 1 vanishes by Lewis isotropy. Thus a(theta)^*A a(theta)=q(theta) for all theta. Because T>0 and C>=0 with positive diagonal, A>0 by the Schur product theorem (T>=epsilon I implies A>=epsilon diag(C)>0). In metric Cauchy–Schwarz,

    |a(theta_i)^* a(theta)|^2 / q(theta) <= a(theta_i)^* A^(-1) a(theta_i).

Summing weighted suprema yields S<=tr(C A^(-1))=tr(Z B^(-1)), where B=T Hadamard Z>0. It remains to show tr(Z B^(-1))<=1/c. The earlier conditional distance proof alone does not imply this.

## 2. Exact target polynomial

Write B_0=diag(c/d_i), with det B_0>0. The following real-valued polynomial in z_2,...,z_6 and their conjugates has degree at most seven:

    N = [(1/c) det B - tr(Z adj B)] / det B_0.

Its sign is exactly the desired trace inequality because B>0. Expand det(B+t Z), differentiate at t=0, and use tr(Z adj B) for the derivative. For a permutation sigma with no move of length 1, let J={i:sigma(i)!=i}. The contribution to N is the monomial prod_(i in J) z_(i-sigma(i)) with rational coefficient

    -sgn(sigma) prod_(i in J)[T_(i,sigma(i)) d_i/c]
       * sum_(i in J)[1/T_(i,sigma(i))-(d_i+d_sigma(i))/(2c)].

Indeed the derivative multiplier for fixed points is sum_(i not in J)d_i/c, and for moves is sum_(i in J)1/T_(i,sigma(i)); subtract from 1/c=sum_i d_i/c and use sigma(J)=J. Every permutation with a move of length 1 contributes zero, including to the derivative, as z_1=0. The exact expansion, including cancellation, has 280 nonzero monomials, in 159 conjugacy orbits.

## 3. Weighted Toeplitz sum-of-squares certificate

For a monomial m=prod_(h=2)^6 z_h^a_h conj(z_h)^b_h, let deg m=sum_h(a_h+b_h) and wt m=sum_h h(a_h-b_h). For every integer w from -3 through 18 define the list L_w of pairs (i,m) satisfying 0<=i<=6, 1<=deg m<=3, wt m=w+i. Order by i, then by total degree and lexicographic combinations-with-replacement of the ten variable indices (first z_2,...,z_6 then their conjugates). Define the Hermitian matrix of monomials

    M_w[(i,m),(j,n)] = conj(m) Z_ij n.

It is positive semidefinite for every PSD Z: M_w=P_w^* Z P_w where column (i,m) of P_w is m e_i. Every nonzero entry has total weight zero. The identity certified below is

    N = sum_w tr(Q_w M_w),

with real symmetric rational matrices Q_w>0. Their sizes in order w=-3,...,18 are

    91,92,90,91,87,84,77,71,62,56,47,42,36,31,25,21,15,11,7,4,2,1.

There are 1,043 rows and 73,413 full matrix entries. For coefficient verification, identify a monomial with its ten-exponent tuple k and canonicalize to min(k,conj(k)), where conjugation swaps its two five-entry halves. Both target and Gram sums are real with symmetric coefficients under conjugation; thus equality of canonical orbit sums proves equality of full coefficients. Each nonzero matrix entry contributes to exactly one canonical orbit. The lag-one entries are identically zero. There are 313 coefficient constraints including zeros. The checker explicitly verifies the target conjugacy symmetry, Gram index symmetry, full support containment, exact coefficient sums, and strict positivity.

The constructive rational certificate is generated/replayed by [planar_twelfth_sos_agent15.py](../sims/planar_twelfth_sos_agent15.py), exact blob ca0e7a854db7c1f1ab28eda9af8fd1b6e1a2d150. Douglas–Rachford projection of a zero starting proposal alternates the affine coefficient constraints and product positive cones with eigenvalue margin 10^-5. This numerical step is ONLY candidate generation. No numerical eigenvalue or tolerance is used to establish the theorem. Round all entries to denominator 10^11. For each canonical row r, with integer rounded sum s_r, exact target t_r and number n_r of contributing entries, add the rational correction (t_r-s_r/10^11)/n_r to each contributing entry. Re-expand and check exact equality of every coefficient. Symmetry is checked entrywise. For each Q_w use a proposed lower triangular factor L_w rounded to denominator 10^10, and verify in exact arithmetic that R_w=Q_w-L_w L_w^T has positive strictly dominant diagonal in every row. Then R_w>0 by the symmetric Gershgorin theorem; hence Q_w>0. The numerical Cholesky used to propose L_w is likewise not trusted. All products in the residual use arbitrary-precision integers and fractions.

## 4. Reproduction

Run without Python optimization flags (assertions must be enabled):

    OPENBLAS_NUM_THREADS=1 python sims/planar_twelfth_sos_agent15.py --write cert.json
    OPENBLAS_NUM_THREADS=1 python sims/planar_twelfth_sos_agent15.py --read cert.json

The first command generates integer rounded Q and L data and verifies; the second reads the fixed integer data and performs the exact proof checks without any numerical search or factorization. From the problem directory, the tested environment was Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, single-thread OpenBLAS. Both commands passed; the fresh zero-start numerical proposal converged at iteration 904. Output:

    metric exact LDL and harmonic identities PASS
    exact polynomial identity PASS: 313 canonical coefficients
    exact strict positivity PASS: 1043 rows; min gap 4.994522402114996e-07
    UNRESTRICTED PLANAR p=12 CERTIFICATE PASS

The decimal minimum gap is displayed for convenience only, computed after exact strict rational comparisons. The generated JSON in this run has SHA256 6144798f373b6fdfd7853abb9607990afb2767e7219279145ea8097669904bff (1,052,576 bytes). Different floating point implementations may generate different certificates; they must independently pass the exact tests. The constructive script, rather than a platform-specific binary output, is committed.

## 5. Equality, norm consequence, frontier

Each M_w>=0 and Q_w>0 implies N>=0. Every z_h (2<=h<=6) itself occurs as a degree-one positive-frequency monomial in some list; if z_h!=0 the corresponding diagonal of M_w is |z_h|^2>0. Hence N>0 unless all these harmonics vanish. When they vanish, Z=I and q=c on the circle, so metric Cauchy is sharp on v=u_i and S=1/c. The moment is therefore a positive quadratic sixth power in original coordinates. Conversely, if the original moment is such a power, transform it to a radial polynomial; its Fourier expansion makes all the harmonics vanish (each binomial coefficient is positive), so sensitivity is 1/c.

For norm-level equality, the maximal ratio is attained by a finite family: normalize numerator directions to the unit sphere of F, represent their moments by probability weights, minimize the continuous maximum dual moment over the compact convex hull of degree-12 moment tensors, and use Caratheodory for a finite representation. The duality inequality in section 1 is then equality term-by-term. The extremal moment is radial in ellipsoidal coordinates, so the normalized dual ball lies inside a Euclidean disk; each positive-weight row has its norm attained at the radial dual contact. Equivalently an inscribed primal ellipse has contact directions carrying a positive weighted exact twelfth-moment design. Conversely such contacts give strong numerator 1 after normalization and weak denominator at most c, hence equality. In particular Hilbert has equality (a uniform moment design exists by Caratheodory).

This is a computer-assisted exact rational SOS proof, not a sampled approximation or an assertion of SDP feasibility based only on floating point. It supersedes the earlier harmonic-vanishing restriction and advances the unrestricted real planar even frontier to p>=14. General d>=3 even p>=8 remains unresolved. Independent review of the algebra, code and exact replay, plus scoped external priority, are requested; no change to the original candidate count.
