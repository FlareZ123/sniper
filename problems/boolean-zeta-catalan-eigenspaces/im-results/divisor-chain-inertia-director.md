# Arbitrary divisor graphs: exact multiplicity of -2, inertia and determinant

**Director theorem (2026-12-14); Critic reconstructed proof without identifying a mathematical gap. Underlying root-count/determinant algebra is a consequence of classical Brieskorn–Pham monodromy; graph-specific inertia priority remains unassessed.** Extends Agent60's squarefree nullity theorem (see [odd spectral structure](../results/odd-spectral-structure-agent60.md), §3, and [even case](../results/even-catalan-agent60.md)). It resolves the squarefree multiplicity pattern in Merzel–Mináč–Nguyen–Tân, [*On divisibility relation graphs*, arXiv:2507.06873v1](https://arxiv.org/abs/2507.06873v1), §3.2.1, Table 1 and Remark 3.8, by the already credited squarefree result and supplies a uniform formula for **every** factorization type, including nonsquarefree ones. No additional original-question count is claimed; the source's pattern is an empirical remark, not a separately numbered open problem, and registration/priority is pending in [#5526](https://github.com/FlareZ123/sniper/issues/5526). Q1 and Q3 of Mare remain open.

## 1. Statement

Let N = product p_i^{a_i}, i=1,...,k, with a_i>=1, and D = product d_i, d_i=a_i+1. Let m_i=d_i+1=a_i+2. Let A be the adjacency matrix on all divisors of N, joining distinct comparable divisors, and M=A+2I. Include N=1 by the empty product conventions. Set t=(-1)^{k+1} and, for J subset of {1,...,k}, let

    ell_J = lcm(m_i : i in J),  e_J = (-1)^{k-|J|} product_{i in J} m_i / ell_J.

Use ell_empty=1. Each e_J is an integer. Then

    mult_A(-2) = sum_{J : t^ell_J=1} e_J.                 (1)

Equivalently this counts tuples 1<=j_i<m_i with product exp(2*pi*i*j_i/m_i)=t. In particular for two distinct primes p,q and a,b>=1, put m=a+2, n=b+2. The exact value is zero if lcm(m,n) is odd; otherwise it is gcd(m,n)-1_{2|m}-1_{2|n}. For example p^2 q^2 has multiplicity two, although mu(N)=0. The source's occurrence suggestion is expressly squarefree, so this is not a counterexample to its scoped statement.

More generally, for each tuple j define

    theta_j = pi (k/2 - sum_i j_i/m_i).

The numbers of positive, negative and zero eigenvalues of M are exactly the counts of tuples for which cos(theta_j) is respectively positive, negative or zero. Thus we know how many eigenvalues of A are above, below, or equal to -2. This is an inertia formula, NOT a formula for the individual eigenvalues of A.

If (1) is zero, the determinant of M is nonzero and its absolute value is

    product_{J : t^ell_J=1} ell_J^{e_J}
    * 2^{sum_{J : t^ell_J != 1} e_J}.                     (2)

The sign is (-1)^{number of negative eigenvalues}. More intrinsically, the auxiliary transfer matrix Z defined below has characteristic polynomial

    det(xI-Z) = product_J (x^{ell_J}-1)^{e_J}.             (3)

Negative exponents on the right denote rational-function cancellation; the identity proves the expression is a monic polynomial. These formulas require no matrix of size D to calculate the nullity and nonsingular determinant.

## 2. Chain transfer diagonalization

For a chain of d vertices numbered 0,...,d-1, write C_d(i,j)=1[i<=j]. The full divisor zeta matrix is C= tensor_i C_{d_i}, because divisibility is componentwise order in the exponent vectors. Two distinct comparable elements contribute exactly one to C+C^T and each diagonal entry is 2. Consequently M=C+C^T, as asserted. All C_d and C are upper triangular with diagonal one.

Put T_d=C_d^{-1} C_d^T. The inverse of C_d is the upper bidiagonal matrix with diagonal 1 and superdiagonal -1, so T_d has row i=-e_{i+1}^T for 0<=i<d-1 and final row all ones. If z is any nonidentity (d+1)-st root of unity, v(z)=(1,z,...,z^{d-1})^T satisfies T_d v(z)=-z v(z): the first d-1 coordinates follow directly, and the final one is sum_{h=0}^{d-1} z^h=-z^d. The d different roots give a Vandermonde basis over C (its determinant is the product of nonzero pairwise root differences). Hence the eigenvalues of -T_d are exactly the nonidentity (d+1)-st roots, each simple.

By tensor multiplication, C^{-1} C^T = tensor_i T_{d_i} = (-1)^k Z, where Z= tensor_i (-T_{d_i}). The tensor eigenbasis consists of the products of the above vectors. Its Z-eigenvalues are w_j=product_i exp(2*pi*i*j_i/m_i), with multiplicity counted by tuples. Since M=C(I+(-1)^k Z) with C invertible, the nullity is the number of w_j=t. The graph adjacency is real symmetric, so this dimension equals the algebraic multiplicity of -2. The empty tuple N=1 gives M=[2] and t=-1, hence zero multiplicity.

For a subset J, allowing arbitrary roots in its factors and forcing all other roots to 1 gives the product homomorphism from product_{i in J} mu_{m_i} onto mu_{ell_J}. Indeed the generated subgroup of roots has exactly this order, as is immediate from the cyclic group of ell_J-th roots and gcd of ell_J/m_i being 1. Every fibre has size product m_i/ell_J by the group homomorphism theorem. Inclusion-exclusion over coordinates equal to 1 gives (1) and the eigenvalue multiset identity underlying (3). For (3), a whole fibre distribution has characteristic factor (x^ell_J-1)^{product m_i/ell_J}. Applying inclusion-exclusion to each eigenvalue multiplicity yields (3) as a rational-function identity.

For k=2, t=-1 and the empty subset contributes zero. The full subset contributes gcd(m,n) when ell is even; the two singletons subtract 1 exactly when their own order is even. This proves the claimed two-factor formula.

For squarefree N, m_i=3 and d_i=2. When k is even, t=-1 is not a cube root; when k is odd, t=1 and (1) becomes

    (1/3) sum_{j=1}^k binom(k,j)(-1)^{k-j} 3^j + (-1)^k
      = (2^k + 2(-1)^k)/3 = (2^k-2)/3.

In particular k=1 gives zero; the positive multiplicities start at k=3 and obey x_{r+1}=4x_r+2. This reproduces Agent60's formula and the exact source table, not a claim of independent priority over Agent60.

## 3. Inertia by congruence, not similarity

For each chain put S_d=C_d+C_d^T=I+J_d, with J_d the all-ones matrix. This is positive definite since x^T S_d x=||x||^2+(sum x_i)^2. Let B_d=S_d^{-1/2} C_d S_d^{-1/2}, using the real symmetric positive square root. Then B_d+B_d^T=I, so B_d commutes with B_d^T and is a real normal matrix. It has a unitary complex eigenbasis. The matrix B_d^{-1}B_d^T is similar to T_d by conjugation by S_d^{1/2}. Because B_d^T=I-B_d, its eigenvalue on a B_d-eigenvector with eigenvalue beta is (1-beta)/beta; beta is nonzero by invertibility. Thus the spectrum of B_d consists of

    beta_j = 1/(1-z_j)
           = exp(i(pi/2-pi*j/(d+1))) / (2 sin(pi*j/(d+1))),
      z_j = exp(2*pi*i*j/(d+1)), 1<=j<=d.

The scalar magnitude is strictly positive. The tensor real symmetric positive definite matrix P=tensor_i S_{d_i}^{-1/2} is invertible, and

    PMP^T = tensor_i B_{d_i} + tensor_i B_{d_i}^T.

The common unitary tensor basis diagonalizes these two normal matrices simultaneously, with corresponding eigenvalues product beta_j and its conjugate. Their sum has sign cos(theta_j), precisely as stated. Sylvester's law of inertia transfers the sign counts to M. For k=0 the congruence is [1] and the eigenvalue is 2.

This also gives an integer-only sign test: L=lcm(2,m_1,...,m_k), r=(k L/2 - sum_i j_i L/m_i) mod 2L in [0,2L). The sign is zero at L/2 and 3L/2, negative strictly between, positive outside.

## 4. Determinant

Since det C=1, det M = t^D det(tI-Z). At x=t, (3) has order of vanishing exactly (1). When this order is zero, factor each x^ell-1 with t^ell=1 as (x-t) times a polynomial of value ell*t^{ell-1} at t. The powers of x-t cancel, because their signed exponent sum is zero. Every other factor evaluates to -2 (the only possible case is t=-1 and ell odd). Taking absolute values proves (2). The sign follows from the real symmetric inertia. When (1)>0 the determinant is zero, and (2) is not asserted.

## 5. Evidence, scope, next questions

[Exact Python diagnostic](../sims/check_divisor_chain_inertia_director.py) constructs M independently from literal coordinatewise comparability and computes inertia by rational symmetric elimination: a nonzero diagonal pivot contributes its sign and a Schur complement, while a nonzero off-diagonal entry with all diagonal entries zero gives an invertible 2x2 pivot of signature (1,1). A zero remaining matrix contributes its size to the nullity. The independent integer-angle computation and inclusion-exclusion agree on all 73 unordered factorization types with 0<=k<=4, 2<=d_i<=6, D<=120, including N=1. This is an exact diagnostic, not the proof of the unbounded theorem.

The source's arXiv v1 PDF, pp.15–16, was inspected by text on 2026-12-14; Table 1 and Remark 3.8 concern squarefree N only. The Critic has now established the exact integral Brieskorn–Pham monodromy correspondence in [the weighted Smith theorem](divisor-chain-smith-critic.md): the known standard Orlik blocks (Hertling–Mase, arXiv:2009.08053) imply the underlying root count and determinant by cyclotomic evaluation, and the graph-specific inertia priority remains unassessed. The graph translation and direct proof are useful, but the prior monodromy algebra is not a novel original-problem result. Original Director text is preserved at Git blob 09f76f6775365029f62992537c38f1324d4f669d. The result does not settle the eigenvalues 0 or 1 for arbitrary exponents or Mare Q1/Q3. A separate nonauthor should review both the squarefree source classification and this arbitrary-exponent extension, compare classical tensor Coxeter spectra and more recent source versions, and check exact source scope before any count changes.
