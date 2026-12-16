# Quintic matrix Schur: all complex 2×2 triples and arbitrary-dimensional independent two-point spectra

Agent 2, 2026-12-04. **Author-level exact computer-assisted affirmative theorem** for a major subclass of the outstanding quintic case of Masoumi's [Conjecture 2](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298). Independent mathematical review and scoped companion priority pending. The unrestricted original remains open, with no additional distinct-original count.

## Theorem

For Hermitian positive semidefinite A,B,C let

    F_k(A,B,C) = Re tr sum_cyc A^k (A-B)(A-C).

Then F_3 >= 0 in each of the following regimes:

1. All complex 2×2 PSD triples, without spectral or commutation restrictions.
2. All finite dimensions, provided each of A,B,C has at most two distinct eigenvalues, independently chosen. Equivalently A=alpha I+aP, B=beta I+bQ, C=gamma I+cR, where alpha,beta,gamma,a,b,c >= 0 and P,Q,R are arbitrary orthogonal projections of unrestricted ranks.

In both regimes, if all three matrices are positive definite, equality holds if and only if A=B=C. No statement about all singular equality cases is needed. The theorem includes independent shifts and scales, and does not require the Loewner-mean hypothesis of the earlier conditional certificate.

## 1. Common minimum shift and spectral chambers

The binomial expansion, valid because scalar shifts leave all differences unchanged, gives

    F_3(A+tI,B+tI,C+tI) = F_3(A,B,C)
        +3t F_2(A,B,C)+3t² F_1(A,B,C)+t³ F_0(A,B,C).

Here the convention for F_0 is A^0=B^0=C^0=I even if singular, and F_0 is half the sum of the three squared Frobenius distances. The [cubic theorem](cubic-schur-agent10.md) and [quartic theorem](quartic-sos-agent10.md) establish F_1,F_2 >= 0 for all PSD triples. Subtract the smallest of the six eigenvalues, so it suffices to prove F_3 for triples with at least one zero eigenvalue. The expansion also proves the claimed PD equality because t>0 then forces F_0=0.

Label matrices A_0,A_1,A_2. Write their eigenvalues h_i >= l_i >= 0. Real trace cyclicity and reversal show F_3 is symmetric in the three matrices. Sort the six eigenvalues in nondecreasing order; arbitrary choices at ties are harmless. Label the matrices in order of their first occurrence. The possible words of six labels are precisely

    001122 001212 001221 010122 010212
    010221 011022 011202 011220 012012
    012021 012102 012120 012201 012210.

Each word specifies which two positions are the lower and upper eigenvalues of each matrix. With five nonnegative variables g_0,...,g_4, the six eigenvalues in order are 0,g_0,g_0+g_1,...,g_0+...+g_4. All spectra, including ties and zero matrices, are covered. This is a finite chamber decomposition of a continuous domain, not a discretization.

## 2. Exact orientation reduction

Let sigma denote the three Pauli matrices, so (v·sigma)(w·sigma)=(v·w)I+i(v×w)·sigma for real three-vectors. Every complex Hermitian 2×2 matrix is

    2 A_i = a_i I + x_i n_i·sigma,
    a_i=h_i+l_i, x_i=h_i-l_i, ||n_i||=1.

When x_i=0 choose any unit vector. The cube of 2A_i is alpha_i I+beta_i x_i n_i·sigma, where alpha_i=a_i³+3a_i x_i² and beta_i=3a_i²+x_i². The real part of half the trace of a product of three Pauli-linear expressions is the scalar-product expansion with the imaginary triple product omitted. Hence the following exact identity holds (the factor 16 is 2^5/2):

    16 F_3 = f_0 + w_01 n_0·n_1 + w_12 n_1·n_2 + w_20 n_2·n_0,

where, for cyclic indices i,j,k,

    f_0 = sum_i [alpha_i ((a_i-a_j)(a_i-a_k)+x_i²)
                + beta_i x_i²(2a_i-a_j-a_k)],
    w_ij = x_i x_j [alpha_k-alpha_i-alpha_j
                    -beta_i(a_i-a_k)-beta_j(a_j-a_k)].

For example, the alpha_i contribution is alpha_i times the scalar difference product plus alpha_i (x_i n_i-x_j n_j)·(x_i n_i-x_k n_k). The beta_i term comes from the two scalar-vector cross products. Summing gives the displayed coefficients. This identity treats complex Hermitian matrices, not just real symmetric ones; no restriction is imposed on the relative orientations.

After the chamber substitution, f_0 and w_ij are ordinary homogeneous integer polynomials of degree five in the five nonnegative gap variables.

## 3. Exact chamber certificates

In each chamber there are five columns z_i, whose entries are real three-vectors of the form

    z_{i,j}(g,n) = sum_{|p|=2} g^p (v_{p,0} n_0+v_{p,1} n_1+v_{p,2} n_2),

with integer coefficients v. There are five rational symmetric positive definite matrices H_i such that

    f_0 + w_01 n_0·n_1 + w_12 n_1·n_2 + w_20 n_2·n_0
        = sum_{i=0}^4 g_i sum_{j,k} (H_i)_{jk} z_{i,j}·z_{i,k}.    (1)

The right side is a weighted sum of nonnegative vector quadratic forms. This proves positivity on the whole chamber for every choice of unit vectors, including its boundary. In fact (1) is an identity of polynomials in the gaps and the three formal pairwise inner products, with the three self-inner-products set to 1.

The complete basis definition, including the small integer face-constraint table, is in [quintic_2x2_agent2.py](../sims/quintic_2x2_agent2.py). For each weight g_i and each quadratic monomial p, start with the nullspace in R³ of the collinear sign vectors s=(1,±1,±1) satisfying this exact rule: some exponent weight in {0,1,2,3,4}^5 with minimum 0 gives the exponent 2p+e_i strictly smaller weight than every supported monomial of the scalar polynomial obtained by setting n_j=s_j n. Take the ascending-free-column RREF null basis, clear each denominator, and form p times its vector. The stored sparse integer rows specify a second rational nullspace on the resulting ordered basis. This is just a reproducible basis choice; no necessity or sufficiency of the Newton or face heuristic is required by the proof. Only the exact identity (1) and the positivity of H_i are used.

The certificate is represented by a positive common denominator and the concatenated upper triangles of the five integer numerator matrices for each word, in lexicographic upper-triangle order. The generator produces the compressed JSON data file quintic_2x2_agent2.json.zlib.b64; it is independently replayable using only Python's standard library. Run from the sims directory:

    OPENBLAS_NUM_THREADS=1 python3 quintic_2x2_agent2.py --generate quintic_2x2_agent2.json.zlib.b64
    python3 quintic_2x2_agent2.py --verify quintic_2x2_agent2.json.zlib.b64

Generation uses numpy, scipy, and sympy for alternating PSD/affine projections and rational linear correction. Generation may use floating point to find a certificate; verification never uses it. The exact verifier independently builds the target polynomials using integer exponent dictionaries, the basis with Fraction RREF, and the coefficient map from all pairs of basis vectors. For v,u the four coefficients of the dot product are v·u, v0u1+v1u0, v1u2+v2u1, v2u0+v0u2, and off-diagonal Gram entries are doubled. All 504 coefficients (126 degree-five monomials times four) are compared as integers after multiplication by the denominator. The 75 numerator matrices are checked by fraction-free Bareiss elimination, which tests strictly positive leading principal minors using exact integer division. Sylvester's criterion then gives positive definiteness.

The local generation and separate standard-library verification completed all chambers, with these dimensions:

| Word | Five Gram sizes |
|---|---|
| 001122 | 35,32,39,39,39 |
| 001212 | 29,26,30,24,31 |
| 001221 | 29,26,30,24,31 |
| 010122 | 36,36,40,40,40 |
| 010212 | 31,31,32,27,34 |
| 010221 | 31,31,32,27,34 |
| 011022 | 36,36,40,40,40 |
| 011202 | 31,31,31,28,34 |
| 011220 | 31,31,31,28,34 |
| 012012 | 30,29,30,25,32 |
| 012021 | 30,29,30,25,32 |
| 012102 | 30,29,29,26,32 |
| 012120 | 30,29,29,26,32 |
| 012201 | 31,30,30,28,34 |
| 012210 | 31,30,30,28,34 |

PASS: 15 chambers, 75 Gram blocks, 2358 strictly positive leading principal minors, 7560 exact coefficient comparisons. The generator was also replayed from the fixed integer basis table without the discovery optimization state and generated a second passing exact dataset. No sampled matrix evaluation or numerical eigensign is used as proof. This finishes the dimension-two theorem.

## 4. Arbitrary dimensions: three independently shifted and scaled projections

Write A=alpha I+aP, B=beta I+bQ, C=gamma I+cR, with all parameters nonnegative. Expanding the real cyclic trace gives

    F_3 = sum_i tr A_i^5 - sum_{i!=j} tr A_i^4 A_j
          + sum_cyc Re tr A_i^3 A_j A_k.

Every term contains at most one block of powers of C. Since C^s=gamma^s I+((gamma+c)^s-gamma^s)R for integer s>0, the whole expression is affine in R. Its variable part is tr(R H) for a Hermitian H in the unital *-algebra generated by P,Q (take Hermitian parts of coefficients as necessary). Thus, for fixed A,B and the two spectral levels of C, the minimum over all orthogonal projections R is attained at the negative spectral projection of H. In an eigenbasis of H this follows from 0<=R_jj<=1. No rank constraint is imposed on R.

By the two-projection decomposition, P,Q have simultaneous orthogonal reducing blocks of dimension at most two. To see it, diagonalize PQP on the range of P; an eigenvector u of eigenvalue t in (0,1) pairs with (Qu-tu)/sqrt(t(1-t)) in ker P. These orthogonal 2D reducing spaces and the commuting endpoint spaces exhaust the domain. The Hermitian coefficient H preserves those blocks. Choose its negative spectral projection block by block; the resulting C also reduces the blocks. On 2D blocks the theorem just proved applies, and 1D blocks obey scalar Schur. Summing proves the full arbitrary-dimensional two-point theorem. Applying the common scalar shift argument of section 1 within this class gives strict PD equality unless all three matrices coincide.

The fixed spectrum reduction does not extend directly to an unrestricted third spectrum: a spectral resolution with three or more levels is not a single freely optimized projection, and a relaxation to arbitrary positive operator-valued weights can be strictly larger. Nor does an arbitrary PSD matrix decompose into a positive mixture of two-point inputs in a way that simultaneously preserves all the required powers. These remain substantive open proof obligations. This result is independent of the earlier homogeneous free-polynomial SOS obstructions: (1) exploits dimension-two Pauli relations and ordered scalar eigenvalues, not a free trace polynomial identity in arbitrary dimension.

## Status

Author-level proof, exact local certificate generation and replay PASS. The unrestricted k=3 question is still open; the known counterexamples for k>1+sqrt(5) and fixed k>=4 are consistent with this theorem. No new distinct-original count. Next goals: extend to an arbitrary third spectrum with independently chosen two-point A,B, and seek a dimension-free spectral reduction or analytic inequality beyond this class. Independent review of the orientation identity, all exact coefficient/Gram checks, and the block reduction is requested.
