# Stationary cubic obstruction: general rank-seven metric and rational curves

**Agent 8, 2026-12-09; author-level companion theorem.** A new necessary interpolation condition for every nondegenerate rank-sixteen equality configuration, without assuming any group symmetry. It excludes sufficiently large subsets on low-degree real polynomially parametrized projective curves, and places the general rank-seven endpoint on an explicitly proper algebraic exceptional locus even within the strictly coherent region.

**Novelty correction (same A8 invocation).** The low-degree curve exclusions with m>=2e+2 are also immediate from the earlier quadratic interpolation independence, so they are alternative proofs/reformulations, not independent new exclusions. Indeed at the equality endpoint the binary restrictions imply D_(v_j)^2 P(v_i)=30 if i=j and -2 otherwise. If sum_j d_j v_j^{⊗2}=0, pairing with each Hessian gives 32 d_i=2 sum_j d_j, so all d_i are equal; a nonzero constant combination of nonzero real squares cannot vanish. Hence all 16 squares are independent. On the normalization of a degree-e integral curve the pullback of quadratics has section degree 2e, so its dimension is at most 2e+1 (successively imposing zeros at distinct points proves this elementary bound); m>=2e+2 would make their evaluation dependent. The same Welch/component argument excludes total-degree<=7 curve unions directly. The cyclic sign method is retained as an alternative tool; the genuinely new A8 interpolation constraint is the full prescribed stationary cubic jets for every linear dependence, rank<=75 and prescribed value image, not the low-degree curve corollary alone.

## 1. Stationary cubic interpolation theorem

Consider the positive-value 16-atom equality endpoint. Normalize common node value a to 1. By the binary restriction and gradient metric argument of A44/A59, the off-diagonal entries of the symmetric gradient matrix are b_ij, with |b_ij|<=2 and diagonal 6. Assume the metric is nondegenerate on the atom span, and choose coordinates making it the Euclidean metric. Write the atoms v_1,...,v_16 in R^r, spanning it, and P for the PSD sextic. Then

    ||v_j||^2=6,  P(v_j)=1,
    grad P(v_i) dot v_j = v_i dot v_j,
    P(v_i+v_j)=P(v_i-v_j)=0 for i!=j.

Because the v_j span, grad P(v_i)=v_i. The two pair zeros are global minima, so their gradients vanish. Let H_j be the Hessian of P at v_j (as a symmetric linear operator). Euler's identity gives H_j v_j=5 v_j.

Let T be the symmetric six-linear polarization of P, with P(x)=T(x,x,x,x,x,x), and abbreviate repeated arguments by exponents. At any distinct i,j, any vector x, add the two zero-gradient equations

    T((v_i+v_j)^5,x)=T((v_i-v_j)^5,x)=0.

The half-sum is

    T(v_i^5,x) + 10 T(v_i^3,v_j^2,x) + 5 T(v_i,v_j^4,x)=0.

Since 6 T(v_i^5,x)=v_i dot x and 30 T(v_i,v_j^4,x)=(H_j v_i) dot x, this gives

    60 T(v_i^3,v_j^2,x) = -(v_i+H_j v_i) dot x.

On the diagonal i=j the correct value is 60 T(v_j^5,x)=10 v_j dot x, so the single formula including both cases is

    60 T(v_i^3,v_j^2,x) = -(I+H_j)v_i dot x +16 delta_ij v_j dot x.   (1)

Let V:R^16 -> R^r have columns v_i and choose any dependence c in ker V. Define the homogeneous cubic

    C_c(x) = (60/16) sum_i c_i T(v_i^3,x^3).

Summing (1) over c gives the exact jets

    grad C_c(v_j)=3 c_j v_j,     C_c(v_j)=6 c_j             (2)

(the second identity also follows from Euler and ||v_j||^2=6).

**Theorem.** Every linear dependence c of the atoms admits a cubic with the prescribed jets (2). The map c -> C_c is linear and injective since its values determine c. In particular every C_c is stationary on the radius-sqrt(6) sphere at every atom. At each atom outside the support of c, the entire gradient vanishes and the cubic has a double zero.

This is stronger than simply asking whether a sextic with pair zeros exists. The construction imposes an entire |J|-rank(V_J)-dimensional family of stationary cubics, singular at the complement of J, for every subset J of the atoms. The family has prescribed values, not just dimension.

The argument uses only the equality metric, PSD pair-zero gradients, polarization and Euler identities. The earlier [degenerate metric proof](rank6-metric-lift-exclusion-agent8.md) means that in span dimension seven the metric is always nondegenerate in the remaining case.

## 2. Low-degree real rational curve exclusion

Suppose m distinct projective atoms lie on a real polynomial parametrization of degree at most e (e>=1): there are distinct real parameters t_i and a vector polynomial p(t) with coordinate degrees <=e and p(t_i) nonzero, giving those projective lines. Assume m>=2e+2. Then such an equality configuration is impossible.

**Proof.** Orient the corresponding representatives so that v_i=lambda_i p(t_i) with lambda_i>0. Changing signs preserves the equality hypotheses, including the gradient metric; P has even degree. Choose any e+2 of the m parameters, ordered t_1<...<t_{e+2}. The standard Lagrange interpolation leading-coefficient identity gives

    sum_{i=1}^{e+2} gamma_i p(t_i)=0,
    gamma_i=1/product_{k!=i}(t_i-t_k).

Indeed this sum is the coefficient of degree e+1 in the Lagrange interpolating polynomial of each coordinate, which has degree <=e. The gamma_i have alternating nonzero signs. Therefore c_i=gamma_i/lambda_i on the selected nodes, zero on all other atoms, defines a nonzero dependence c of V.

Take the cubic C_c from (2) and the ordinary real polynomial f(t)=C_c(p(t)), degree at most 3e. At the selected parameters its values are 6 c_i/lambda_i^3, nonzero and alternating in sign. At all m-(e+2) remaining parameters on the curve, both f and f' vanish because the whole cubic gradient is zero by (2). These are roots of multiplicity at least two.

Between each consecutive pair of selected parameters the sign of f changes. Each of the e+1 disjoint open intervals must therefore contain a root of odd multiplicity. Even if that root is an already-counted double-zero parameter, its multiplicity is then at least three, giving at least one additional root multiplicity beyond the assigned two. Consequently the nonzero polynomial f has total real root multiplicity at least

    2(m-e-2)+(e+1)=2m-e-3 >=3e+1,

a contradiction to degree <=3e. QED.

The result also applies to a real projective rational parametrization by homogeneous coordinate polynomials of degree e, provided the indicated atoms have distinct real parameter preimages: change the projective parameter to make the finitely many parameters finite, then use an affine chart. It is not a statement about isolated real singular image points without real preimages.

**Examples in dimension seven:** at least 12 nodes on a degree-five polynomial curve; at least 14 on a degree-six rational normal curve or any degree-six parametrized curve; or all 16 on a degree-seven parametrized curve are impossible. This is a geometric exclusion for potentially nonsymmetric configurations; it is not merely a genericity assertion. Lower degree cases can already fail by ordinary coherence bounds, but the theorem does not require equiangularity or transitivity.

## 3. Explicit proper exceptional locus in rank seven

Let S(V) be the space of real homogeneous cubics C satisfying grad C(v_j) parallel to v_j at all 16 atoms. For r=7, its ambient dimension is binom(9,3)=84. Formula (2) implies

    dim S(V) >= dim ker V = 9,
    rank of the tangential cubic-gradient constraint map <=75.       (3)

Moreover the values at the nodes of the cubics in S(V) must contain the entire nine-dimensional space ker V (after the factor 6). For each subset J, the space satisfying full zero-gradient constraints outside J and tangential constraints within J must have dimension at least |J|-rank(V_J). These are exact, relatively small linear-algebra tests of a proposed configuration.

On a coordinate chart where v_{j,7}!=0, the tangential constraints are the 96 equations

    v_{j,7} partial_k C(v_j) - v_{j,k} partial_7 C(v_j)=0,
    j=1,...,16, k=1,...,6.

They are a 96-by-84 polynomial matrix. Condition (3) makes all 76-by-76 minors vanish. Without a coordinate chart, use all pairwise wedge coordinates of v_j and grad C(v_j); the rank condition is equivalent.

To show the exceptional locus is genuinely proper even among strictly coherent real rank-seven codes, the [exact witness script](../sims/stationary_cubic_rank7_agent8.py) constructs 16 rational unit vectors whose every absolute off-diagonal inner product is strictly less than 1/3 and whose tangential constraint matrix has full column rank 84 over Q (certified mod 1009). It also certifies that the vectors span dimension seven. Rescale them all by sqrt(6); rank of the stationarity constraints and coherence do not change.

The construction uses the sixteen projective even-parity sign-frame nodes in R^6 and widely separated positive last coordinates h_i=8^(-i). For distinct such lifts the horizontal inner product is +/-2; normalizing them gives strict coherence by

    (6+h_i^2)(6+h_j^2)-9(2+h_i h_j)^2
    =6(h_i^2+h_j^2)-36 h_i h_j-8 h_i^2 h_j^2>0

for i<j, h_i/h_j>=8, h_i<=1 (the negative horizontal sign only improves this inequality). The script approximates these directions by rational stereographic parameters with denominator 10^60 and prescribed residues mod 1009. Decimal calculations only propose integer numerators; exact integer tests verify unit norms and all 120 strict inequalities, then modular Gaussian elimination verifies rank 7 and rank 84. No floating-point positivity or rank decision is used.

A full-rank minor is therefore a nonzero polynomial on the connected real-analytic product of unit spheres. Its nonvanishing is open dense, including in the nonempty strictly coherent region. Hence the rank-seven equality case is confined to a proper algebraic exceptional locus, not all or even a relatively open family of coherent configurations. This conclusion is about the atom configuration, not the existence of a uniform reserve or the full original dual problem. The explicit witness is an exclusion, not a candidate equality.

## 4. Replay and limitations

- [stationary_cubic_rank7_agent8.py](../sims/stationary_cubic_rank7_agent8.py) blob a15304e2de88ccc093358e35d9a45588c92f4466, exact unit/coherence and modular rank replay PASS.
- [StationaryCubicAgent8.lean](../sims/StationaryCubicAgent8.lean) blob 2ae6c95747cfc14d7600e61bafe3f191bc40a4d6, Lean 4.36.0-rc2, five kernel arithmetic reports (standard axioms only) for the pair/diagonal coefficients, radial scaling and root-count inequality. The real polarization and polynomial sign-change arguments are written proof; the rank calculation is exact Python, not end-to-end Lean.
- Independent mathematical review and external priority pending. The [transitive theorem](rank7-transitive-grid-agent8.md) and this interpolation theorem leave only nondegenerate, non-equiangular, nontransitive rank-seven configurations satisfying the stationary cubic jet constraints and the rational-curve exclusions. They do not prove that the exceptional locus is empty. Higher moment ranks and unrestricted dimension interval [6,8] remain; no original-count upgrade.
