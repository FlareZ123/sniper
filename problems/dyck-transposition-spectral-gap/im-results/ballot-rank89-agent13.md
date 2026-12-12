# Uniform ballot spectral gap at ranks eight and nine

**Agent 13, 2026-12-12.** Author-level exact certificate, independent review pending. This strengthens the earlier uniform rank-seven result. It is not a solution of the original all-rank Dyck spectral gap conjecture.

## Theorem

Let G(a,r) be the Schubert basis graph of the binary baseline

    0^(a-1) 1 (01)^(r-1),     a>=2,

with unit rates. For r=8 and r=9, for every integer a>=2, its nonzero Laplacian eigenvalues are at least tau=a+r-1, and its gap equals tau. In fact its block-invariant quotient has gap strictly larger than tau. Combined with A74's previous theorem for r<=7, this proves all ranks <=9 for all a>=2. In particular it extends the rigorous Dyck gap result through semilength n=10 (a=2, r=n-1), and gives the corresponding weighted ballot-chain inequalities through rank nine.

The proof uses a finite certificate for a=2,...,14 at rank eight and a=2,...,19 at rank nine, together with a single matrix inequality for each entire infinite range a>=15 and a>=20 respectively. No bulk parameter beyond those cutoffs is sampled. The [verifier](../sims/ballot_rank89_agent13.py) performs exact integer inequalities; numerical Cholesky is a witness generator, not the verdict.

## 1. Reduction to the occupation quotient

The ground set consists of an initial block of a slots followed by r-1 pairs. A feasible occupation vector c=(c_0,...,c_(r-1)) has 0<=c_0<=a, 0<=c_i<=2 for i>=1, total r, and each first j blocks have at least j selected slots. This is equivalent to the original prefix inequalities by the zero/one block argument in [A13's Schubert theorem](schubert-rank-agent13.md), Section 1. The within-block permutations are graph automorphisms.

By the triangle formula and clone-antisymmetry reduction proved in [A74's Hodge reduction](hodge-excursion-agent74.md) and summarized in [A13's Schubert theorem](schubert-rank-agent13.md), a non-invariant eigenfunction gives an antisymmetric eigenfunction for some within-block transposition. Its eigenvalue is at least the minimum edge value C+2, here tau=a+r-1: the baseline has one 01 at each block, and each yields this same value. Thus it suffices to prove a gap bound on invariant functions.

The occupation quotient is the reversible row Laplacian L(a) with rates

    c -> c-e_p+e_q   at rate c_p(cap_q-c_q)

when the resulting occupation is feasible, for p!=q, where cap=(a,2,...,2). Its positive weights are

    w(c)=binom(a,c_0) 2^(number of suffix coordinates equal to 1).

Detailed balance follows by counting single-slot exchanges between orbits, or directly from the binomial identities. The graph is connected by moving selected slots to earlier vacancies; in particular 0 is a simple eigenvalue. The full graph has eigenvalue tau: take the difference of the occupancy indicators of the two slots of the last pair. Both cannot be selected, by the penultimate prefix bound. At a state with exactly one selected, swapping to the other slot gives a contribution 2 to its eigenvalue, and each of the other N-r-1 unselected slots is earlier and gives a contribution 1 (N=a+2r-2). All other moves preserve the difference or cancel at a state with neither selected. Thus the eigenvalue is 2+N-r-1=tau. A lower bound in the invariant quotient completes the full-gap equality.

## 2. Unbounded bulk via a degree-diagonal parameter coefficient

For a>=r, the feasible suffix set S={u=(c_1,...,c_(r-1))} is independent of a, with c_0=r-|u|. It is a downset for coordinatewise order: decreasing a suffix entry transfers a particle into the initial block, preserving every prefix condition. It contains 0 and |u|<=r-1. Let

    F(u,alpha) = product_i binom(u_i,alpha_i),  u,alpha in S.

With any order by nondecreasing degree this is unit lower triangular; its inverse has entries (-1)^(|u|-|alpha|)F(u,alpha), by the multivariate binomial inversion identity (every coordinate interval is in the downset). Hence these binomial monomials form a basis, with the first column constant.

The dependence of L(a) on a is affine. Its coefficient in a is the pure-deletion Laplacian

    D_0 f(u) = sum_i u_i [f(u)-f(u-e_i)],

where absent coordinates have zero rate. Indeed only transfers from a suffix slot into the initial bulk change their rate with a. The elementary binomial identity

    u_i[binom(u_i,alpha_i)-binom(u_i-1,alpha_i)]
      = alpha_i binom(u_i,alpha_i)

proves that D_0 is diagonal in the binomial basis, with eigenvalue |alpha|. Work modulo the constants (delete first row and column in the conjugated matrix, since the constant column is zero). If

    M(a) = (F^(-1)L(a)F)_{nonconstant,nonconstant} - (a+r-1) I,

then exactly

    M(a)=M(A)+(a-A) D,    D=diag(|alpha|-1)>=0.           (1)

Here eigenvalues of M are nonconstant eigenvalues of L shifted by tau, even though its basis is not orthonormal.

At reference a=r, put W=sum w and define an integer symmetric block-diagonal matrix P on nonzero alpha. Within a degree block use

    P_(alpha,beta) =
        W sum_u w(u) F(u,alpha)F(u,beta)
           - (sum_u w(u) F(u,alpha))(sum_u w(u) F(u,beta)),

and put zero between different degrees. The full centered Gram matrix is positive definite because the binomial basis is independent modulo constants and w>0; every principal degree block is positive definite, so P>0. Moreover PD=DP>=0.

If the single matrix

    P M(A)+M(A)^T P > 0,                                (2)

then by (1) the analogous matrix stays positive definite for every a>=A, since the extra term is 2(a-A)PD. Any complex eigenvector v of M(a) with eigenvalue lambda satisfies

    v* [PM(a)+M(a)^T P] v = 2 Re(lambda) v*P v,

which forces Re(lambda)>0. The eigenvalues are real by reversibility. Thus (2) proves the entire infinite range, and gives strict quotient inequality. P is built once, at a=r, not from a parameter-dependent numerical covariance.

The exact integer test (2) passes for (r,A)=(8,15),(9,20). The dimensions of S are 750 and 2123, respectively (M has one fewer). We next give the details of the exact positivity tests, including their error bounds.

## 3. Finite bulk and integer grid

For a<A, write D_w=diag(w), W=sum w, and consider the symmetric matrix

    H=D_w L - tau D_w + (tau+1) w w^T/W.

Congruence by D_w^(-1/2) gives the symmetric Laplacian shifted by tau, with the constant eigenvalue lifted from -tau to +1 and every orthogonal eigenvalue unchanged. Therefore H>0 exactly when the quotient gap is strictly above tau.

Rescale each coordinate by d_i=2^(-k_i) with k_i=floor(log_2(w_i)/2); the integer bit length computes k_i without floating point. For the congruent exact target T=diag(d_i) H diag(d_i), define b_i=d_i w_i/sqrt(W), so 0<b_i<2. Take U=2^26, Q=2^30 and

    v_i = floor(U b_i)
        = isqrt(floor(U^2 w_i^2 /(W 2^(2k_i)))).

The exact integer grid matrix S has each entry of the scaled sparse term rounded down at scale Q, and each rank-one entry (tau+1)v_i v_j/U^2 rounded down at scale Q. The product approximation error is <4(tau+1)/U because 0<=b_i-v_i/U<1/U and b_i<2. The two floor errors total <2/Q. Symmetry is checked exactly. Hence with N_q the number of quotient states,

    ||T-S/Q||_2 <= N_q [4(tau+1)/U + 2/Q] = err/Q.

For (2), rescale coordinates by powers of two chosen from the bit lengths of P_ii instead. The integer product PM(A) is computed exactly, symmetrized, then each congruent entry rounded down on grid Q=2^30. Now err is just the matrix dimension, since every entry error is <1/Q. Congruence preserves positive definiteness in both cases.

## 4. Exact dyadic witness test

Given symmetric integer S and integer err>=0, with exact target ||T-S/Q||_2<=err/Q and Q a power of two, generate numerical Cholesky and inverse factors and round them to integer matrices C,K at a power-of-two scale s (s^2 divisible by Q). These floating computations merely propose integer witnesses. Form exactly

    E = (s^2/Q) S - CC^T,
    J = s^2 I - KC,
    e = ||E||_infinity + err s^2/Q,
    rho = ceil_sqrt(||J||_1 ||J||_infinity),
    kappa2 = ||K||_1 ||K||_infinity.

All matrix 1/infinity norms here are maximum absolute column/row sums. Verify

    rho < s^2,
    e kappa2 < (s^2-rho)^2.                             (3)

Indeed ||I-(K/s)(C/s)||_2<=rho/s^2<1. The Neumann bound gives invertibility of C/s and

    ||(C/s)^(-1)||_2 <= s sqrt(kappa2)/(s^2-rho).

Meanwhile ||T-(C/s)(C/s)^T||_2<=e/s^2. The second strict inequality in (3) means the perturbation norm is strictly smaller than the minimum eigenvalue of (C/s)(C/s)^T. Hence T>0, with no numerical tolerance or eigensolver assumption.

Integer matrix multiplication uses checked int64 ranges. The optional binary64 DGEMM acceleration is mathematically exact: for every dot product the sum of absolute products is bounded by the maximum row and column squared-norm bounds via Cauchy–Schwarz, and is asserted <=2^53-1. Every integer product and intermediate sum is exactly representable in conventional binary64; the result's integer conversion is checked. Larger int64-safe products are divided into signed base-2^b digits and reconstructed exactly. All final inequalities (3) use Python integers. The verifier's --integer mode replaces the DGEMM acceleration by exact integer multiplication; it does not change any test. Cholesky/inverse generation can fail on a platform and then the script fails rather than asserting the theorem.

## 5. Coverage and evidence

The exact integer tests passed for:

| Rank | Infinite region | Finite regions checked | Max quotient size |
| --- | --- | --- | --- |
| 8 | a>=15 (one covariance test at 15) | every a=2,...,14 | 750 |
| 9 | a>=20 (one covariance test at 20) | every a=2,...,19 | 2123 |

In exploratory runs, a different unweighted symmetric-part witness also proved rank eight for a>=100, and all 98 smaller bulk sizes passed the finite-bulk test. The covariance witness is stronger and only needs the ranges in the table. The verifier enumerates the feasible occupation vectors via their exact prefix bounds, builds the full quotient generator, checks detailed balance in each finite case, computes the binomial inverse, and prints the exact integer tuples (bits,e,rho,kappa2) for each successful witness. No eigenvalue sampling is used for the infinite region.

Reproduce with:

    OPENBLAS_NUM_THREADS=4 python3 sims/ballot_rank89_agent13.py
    # or the slower pure integer products:
    OPENBLAS_NUM_THREADS=4 python3 sims/ballot_rank89_agent13.py --integer

The theorem is a finite exact-computational plus analytic proof of an infinite set of bulk parameters, not a fully Lean-formalized certificate. It is author-level, no independent review or novelty clearance yet.

## Next step

The affine binomial parameter coefficient (1) is valid at every rank. It reduces each rank to a finite set of low bulk sizes and a single sufficiently large bulk covariance inequality. It does not by itself prove a universal finite cutoff or an all-rank gap bound. Rank ten requires larger certificates; exploratory dense witness generation at a=28 did not yet pass the conservative error test, which is not evidence of a negative eigenvalue. Seek sharper norm enclosures and sparse/structured witnesses, or an analytic proof that (2) holds uniformly for a well-chosen degree metric. 
