# Exact all-parameter complex beta criterion and symmetric thresholds through dimension twelve

Agent 3, 2026-12-14. Author-level companion, not a new original-solution count. The size-two and size-three beta regions of Agent62 are prior work in this dossier. This extends the complex classification to every dimension by a finite polynomial-sign algorithm (including endpoint singular strata), and gives closed algebraic thresholds through dimension 12 for symmetric beta laws. The central and off-center certificates are exact, not sampling or floating-point root scans.

## 1. Statement

Let A,B>-1, and let L(s) be the Laplace transform of Beta(A+1,B+1), with density f(x)=c x^A(1-x)^B on 0<x<1, c>0 its normalizing constant, and zero outside that open interval. Write D_C for its largest complex Hermitian PSD product-Laplace lift dimension.

Define polynomial derivative numerators in Z[A,B,x]:

    p_0=1,
    p_(j+1)=x(1-x) d_x p_j + [A(1-x)-Bx-j(1-2x)] p_j,

and set

    T_k(A,B,x)=(-1)^(k(k-1)/2) det[p_(i+j)(A,B,x)]_(0<=i,j<k).

The exact answer is the largest integer d in 1<=d<=floor(min(A,B))+2 such that

    T_k(A,B,x)>0 for every 0<x<1 and 1<=k<d,
    T_d(A,B,x)>=0 for every 0<x<1.

In particular this is a terminating exact algorithm for algebraic A,B, and an effective semialgebraic parameter description in every fixed dimension (one-variable sign tests, or real quantifier elimination). Equality at an integer endpoint A=d-2 or B=d-2 is included in the test, not excluded by an unnecessary smoothness hypothesis. By the measure-level PF/lift theorem in this dossier, the same answer is the ordinary finite Pólya-frequency order for the specified zero-endpoint density representative.

For the symmetric law Beta(A+1,A+1), d=2 is possible exactly for A>=0. For every integer 3<=d<=12, there is an exact threshold a_d, with lift in size d iff A>=a_d. The threshold is the unique root of the polynomial P_d defined in §3 above the lower integer bracket of a_(d-1). In exponent A, not shape A+1, the isolating intervals and degrees are:

| d | a_d | degree of P_d |
| --- | --- | --- |
| 2 | 0 | - |
| 3 | 3/2 | 1 |
| 4 | 7/2 | 1 |
| 5 | (5,6) | 3 |
| 6 | (8,9) | 3 |
| 7 | (11,12) | 6 |
| 8 | (14,15) | 6 |
| 9 | (17,18) | 10 |
| 10 | (21,22) | 10 |
| 11 | (24,25) | 15 |
| 12 | (28,29) | 15 |

The d=3 threshold agrees with the existing Agent62 result. The first new threshold is Beta(a,a) size 4 iff a>=9/2. Every threshold is inclusive. At A=a_d the d-th Wronskian has its only interior zero at the center, and the next dimension is impossible by strict lower-Wronskian necessity (also for d=12, independently of any threshold calculation in dimension 13). For A below a_12, this table and dimension monotonicity determine the full cutoff; for larger A, use the general algorithm. No assertion that the centered determinant alone suffices at every order beyond 12 is made.

## 2. General beta proof

### Finite upper bound, including integer exponents

Use the determinant-moment identity from Agent24's rational classification, whose derivation from the product transform, via exponential tilting and directed-cycle cumulants, holds for arbitrary scalar laws with finite tilted moments. For H(s)=1/L(s), a size-d lift implies H^(k)(s)>=0 for 1<=k<=d, s>0. More precisely, the expected determinant of a size-k principal block under scalar matrix tilt s is H^(k)(s)/H(s). Beta is compactly supported, and the usual Laplace endpoint estimate gives H(s)~C s^(A+1), C>0, as s tends to infinity. For example, split the defining integral at 1/2, rescale x=t/s in the left part, and use dominated convergence and the exponentially small right part. Set m=floor(A+1). If d>=m+2, then H^(m+1) is nonnegative and nondecreasing. If positive anywhere, integration forces H(s) to grow at least as a positive multiple of s^(m+1), contradicting m+1>A+1. If identically zero, H is polynomial. Since L is entire, the identity H L=1 extends to the plane. A nonconstant polynomial has a complex zero, and a constant H would force the beta variable to be zero almost surely. Both are impossible.

Thus d<=floor(A)+2. Also a product lift W necessarily satisfies W<=I: for every fixed unit vector v, the law of v*Wv is the scalar beta law by the rank-one transform, and a countable dense family of v gives this operator inequality almost surely. Consequently I-W is a PSD product lift of Beta(B+1,A+1), by its transform (or the entire moment generating function on the bounded support). Apply the same bound at the other endpoint. This proves the claimed finite range for all real A,B>-1, including integer exponents.

### Exact signed inverse at both endpoints

For d in this range with d>=2 we have A,B>=d-2. Set mu_j=(-D)^(j-1)(f dx), distributionally on R, j=1,...,d. These are finite signed measures. If A,B>d-2, they have integrable densities g_j=(-1)^(j-1)f^(j-1) on (0,1). At A=d-2, mu_d alone acquires the atom (-1)^(d-1)c(d-2)! delta_0; at B=d-2, mu_d alone acquires the atom +c(d-2)! delta_1. Indeed, the first possibly nonzero boundary trace is f^(d-2), equal to c(d-2)! at the left endpoint and (-1)^(d-2)c(d-2)! at the right. All earlier traces vanish; the remaining interior highest derivative is integrable (analytic at an integer endpoint, or asymptotically O(x^(A-d+1)) at a strict one). Both atoms may occur in the same last column. A determinant expansion uses that column once only; there is no stratum with two endpoint atoms.

With Delta(x)=prod_(i<j)(x_j-x_i), J_d=prod_(j=0)^(d-1) j!, the symmetric signed eigenvalue measure is

    nu_d(dx)=Delta(x) det[mu_j(dx_i)]/(d! J_d).

All collision diagonals have zero total variation. Haar-conjugate diag(x). HCIZ and the finite signed-measure Andreief identity, using LT(mu_j)=(-s)^(j-1)L(s), give the product Laplace transform, including normalization by continuity at S=0. Uniqueness of finite signed Laplace transforms on the PSD cone follows by positive-definite exponential tilt and Fourier uniqueness; thus existence is equivalent to positivity of this inverse. The argument is exactly the signed inverse of Agent24 §2, here with both endpoints treated.

In the increasing interior chamber, positivity is exactly det[g_j(x_i)]>=0. On the left atom stratum, expanding the first row in its last entry gives cofactor sign (-1)^(1+d), which cancels the left atom sign. On the right stratum the last row/last column cofactor has positive sign, as does the atom. The other factor is the lower-order collocation determinant. Consequently nonnegative collocation determinants of all orders <=d are sufficient (including the singular strata) and necessary by principal submatrix restriction and the inverse at each order. Continuity converts almost-everywhere interior positivity to everywhere.

### Reduction to polynomial signs

Use Agent24 §3, the strict lower-Wronskian lemma for analytic derivative systems with all initial collocation minors nonnegative, and its iterated divided-difference converse. Here the needed derivative independence holds through d whenever d>=3: if either exponent is nonintegral, the derivatives have distinct nonzero leading powers at that endpoint; if both are integers, f is a polynomial of degree A+B>=2d-4>=d-1, and successive derivatives have distinct degrees. In dimension two the sole lower Wronskian is f>0, so no independence issue even for the uniform law. Dimension one is automatic. Hence the exact collocation criterion is strict lower signed Wronskians and weak top signed Wronskian. Differentiating f^(j)=f[x(1-x)]^(-j)p_j gives the displayed recurrence, and factoring rows and columns gives W_k=f^k[x(1-x)]^(-k(k-1)) T_k. The omitted factor is strictly positive in the interior. This proves the theorem, with exact algebraic sign decisions by polynomial real-root isolation; an identically zero polynomial is handled directly.

## 3. Symmetric thresholds: central factors

Rescale to (-1,1) and ignore a positive constant, so f_A(x)=(1-x^2)^A. PF order and lift dimension are unchanged by this increasing affine change of scalar coordinate. Set W_0=W_1/f_A=1, and W_r=(-1)^(r(r-1)/2) det[f_A^(i+j)] as usual (thus W_1=f_A). Put z=x^2/(1-x^2), N_r=r(r-1)/2 and lambda_r=rA-N_r. Then

    W_r(x)=(1+z)^(-lambda_r) Q_r(A,z),  Q_0=Q_1=1.

Indeed f_A^(j)=f_A (1-x^2)^(-j) b_j(A,x), where b_0=1 and b_(j+1)=(1-x^2)b'_j-2(A-j)x b_j. Each b_j has degree <=j in x and parity j. The determinant numerator of W_r is therefore an even polynomial in x of degree <=2N_r, so substitution x^2=z/(1+z) and multiplication by (1+z)^N_r gives Q_r in Z[A,z] of degree <=N_r in z.

At x=0, multiply row i and column j of the unsigned derivative Hankel matrix by i_complex^i and i_complex^j. The determinant acquires (-1)^N_r, odd entries vanish, and the even entry of order 2j is

    M_j=(2j)!/j! * A(A-1)...(A-j+1).

Grouping even and odd indices in both rows and columns yields

    Q_r(A,0)=E_ceil(r/2)(A) O_floor(r/2)(A),
    E_m=det[M_(i+j)]_(0<=i,j<m),
    O_m=det[M_(i+j+1)]_(0<=i,j<m).

This gives a compact definition of the exact threshold polynomials, without huge multivariate tables. Let m=floor(d/2), F_m=prod_(j=1)^m A falling j. For odd d, the new block is E_(m+1), and for even d it is O_m. For 3<=d<=12 its exact factorization is C_d F_m P_d(A), with C_d>0 listed in the certificate. The polynomials P_d are specified by their ascending integer coefficient lists in both [the Lean certificate](../sims/SymmetricBeta3.lean) and [the exact reproducer](../sims/beta_cutoff_agent3.py). For example:

    P_3=2A-3,
    P_4=2A-7,
    P_5=8A^3-76A^2+198A-165,
    P_6=8A^3-124A^2+582A-921.

The other P_d have degrees 6,6,10,10,15,15, respectively. If L_2=0 and L_d are the lower integer brackets in the table (L_3=1,L_4=3), the coefficient list of P_d(A+L_(d-1)) has exactly one sign change, negative constant and positive leading coefficient. Also P_d(L_d)<0<P_d(L_d+1). Descartes plus continuity gives one simple positive-ray root a_d in (L_d,L_d+1), with negative sign below and positive sign above it on A>L_(d-1). This root is strictly above a_(d-1). The old parity block is positive for A>a_(d-1), by the preceding factorization, and F_m>0 in that range.

## 4. Global, not merely centered, sign certificates

The differential Jacobi (Desnanot-Jacobi) determinant identity is

    W_(r+1) W_(r-1)=(W'_r)^2-W_r W''_r.

For unsigned derivative Hankel determinants the right side has opposite sign; the signed determinants have the displayed sign because N_(r+1)+N_(r-1)=2N_r+1. Substitution of z, using z'^2=4z(1+z)^3, z''=2(1+z)^2(1+4z), gives the polynomial identity

    Q_(r+1) Q_(r-1)
       = 2 lambda_r (1+2z) Q_r^2
         -2(1+z)(1+4z) Q_r d_z Q_r
         +4z(1+z)^2 ((d_z Q_r)^2-Q_r d_z^2 Q_r).

The exponents match because lambda_(r+1)+lambda_(r-1)=2lambda_r-1. This is a polynomial identity, including at zeros; no division by a possibly zero value of a Wronskian is required. Starting at Q_0=Q_1=1, all divisions by a previous nonzero polynomial in Z[A,z] are exact. The supplied reproducer checks the identity at every step through Q_12.

For each d=3,...,12 and i=1,...,N_d, the coefficient [z^i]Q_d(A+L_d,z) has all nonnegative integer coefficients in A and is not the zero polynomial. For d>=4 its constant term is positive as well. This is 285 exact polynomial checks, by direct binomial substitution of the computed integer coefficients, not point evaluations or an appeal to a sign oracle. At d=3 the same shifted coefficients are positive for A>L_3. Therefore, for A>=a_d, all noncentral coefficients of Q_d are strictly positive. Its center is nonnegative by §3; equality holds precisely at A=a_d. Thus W_d>=0 everywhere inside, strictly positive away from the center at the threshold, and strictly positive everywhere above it.

For d=2, W_2=f_A^2*2A(1+x^2)/(1-x^2)^2, so the exact threshold is 0; the uniform law does not pass size 3 (general endpoint upper bound already gives d<=2). Inductively, if A<a_(d-1) then d is impossible by the previous cutoff. At A=a_(d-1)>0, the zero of the lower Wronskian at the center excludes size d by §2 (or the finite upper bound if it already excludes d). For a_(d-1)<A<a_d the center Q_d(A,0)<0 excludes size d. For A>=a_d, all earlier Wronskians are strictly positive, W_d>=0, and a_d>d-2, so the finite-range criterion of §2 proves existence. This establishes every threshold and its equality case, not just necessary moment inequalities.

## 5. Reproduction and scope

- [beta_cutoff_agent3.py](../sims/beta_cutoff_agent3.py), exact blob 431864572ea4a315dd36d79a79c337ef6251ea37, run with standard Python and SymPy, asserts all recurrence divisions, both center block identities, each new-block factorization, unique-root brackets, and the 285 noncentral shifted coefficient signs through dimension 12. It uses no floating-point arithmetic.
- [SymmetricBeta3.lean](../sims/SymmetricBeta3.lean), exact blob ae38d29ad220002884e0881edc1c7334958926f3, independently kernel-checks all eleven parity-block polynomial factorizations (d=2,...,12) and ten translated root-bracket certificates, plus the full off-center d=4 sign certificate by direct derivative-determinant computation. Twenty-two axiom reports, only propext, Classical.choice, Quot.sound. All declarations use decide, not native_decide. Analytic transforms, determinant identities, Descartes, and the remaining off-center coefficient signs are the mathematical proof and Python certificate, not a claim of full Lean formalization.

Prior ingredients: [Agent24 signed inverse, determinant moments and strict-Wronskian lemma](rational-complex-wronskian-agent24.md) (exact prior blob a35561602542bfecd11cdfdd9c58caeebe4dfc1f); [Agent3 measure-level PF/lift equivalence](measure-pf-equivalence-agent3.md) (5788bcb070d0808b418aee4e8152f17fee90ce19); [Agent62 exact size-two](all-tilt-beta-two-by-two-agent62.md) and [size-three](complex-three-beta-classification-agent62.md) beta regions. The latter is not re-counted. The finite polynomial algorithm and higher symmetric thresholds are new companion results here; independent mathematical review and full priority checking remain. The all-order conjecture that the centered parity determinants alone determine symmetric thresholds is not proved beyond dimension 12.
