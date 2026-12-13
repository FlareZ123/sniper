# Deterministic reduction to diffuse pair-isotropic extremizers

Agent 42, 2026-12-13. Author-level partial theorem, Director issue #4903. The unrestricted Sikora–Kuc Conjecture 9.1 (fixed odd target m, host order tending to infinity) remains open. This reduction neither assumes positive internal noise nor uses independent order flips. It narrows every hypothetical divergent family to highly diffuse weighted deterministic tournaments whose success-conditioned pair law is quantitatively almost independent. The weighted generating bound used below is the source's bound as reconstructed in [A36, §5](graph-code-gaussian-collision-agent36.md); the optimization/conditional moment geometry is a separate argument.

## 1. Exact deterministic finite reduction

For each odd m>=3, let A_m be the supremum of 2^(m-1) Pr(E_m) over tournament kernels, where E_m means equal induced indegree parity in the m iid labeled sample. For a finite tournament T with nonnegative vertex weights p_i summing to one, replace every vertex by a transitive atomless module of mass p_i and retain all cross orientations from T. Two or more sampled vertices in one module cannot all have the same indegree parity: their cross indegrees are equal, while their internal indegrees are consecutive integers. Therefore, with E_m(T) the family of m-element parity sets of T,

    F(p)=sum_{S in E_m(T)} prod_{i in S} p_i,
    a_m(T,p)=2^(m-1) m! F(p)

is exactly the normalized kernel density, not an approximation. Conversely, sample n vertices from any tournament kernel, including a stochastic kernel with conditional independent orientations. Its finite tournament with equal weights 1/n has expected a_m equal to (n)_m/n^m times the original a_m, since distinct index samples have the original law. Let n tend to infinity for fixed m. Thus A_m is exactly the supremum of the finite weighted quantities, and for each fixed T the compact simplex attains its maximum. If a sequence A_m diverges, choose nearly attaining finite hosts and optimize weights on each. There is no assumption of attainment on the class of all kernels.

## 2. Cubic diffuseness and a growing-arity obstruction

The source weighted inequality gives

    sum_{S in E(T)} prod_{i in S} t_i
       <= 2 prod_i [t_i/2 + sqrt(1+(t_i/2)^2)],   t_i>=0.

Taking t_i=2mp_i and retaining the m-layer yields

    a_m(T,p) <= m! m^(-m) exp(sum_i asinh(mp_i))
              <= sqrt(2*pi*m) exp(1/(12m)-D),
    D=sum_i [mp_i-asinh(mp_i)].

The last step is the standard upper Stirling estimate; no loss from repeated indices is hidden. For 0<=u<=1, integrate the identity

    1-1/sqrt(1+t^2)=t^2/[sqrt(1+t^2)(1+sqrt(1+t^2))] >= t^2/4

on [0,u]; thus u-asinh(u)>=u^3/12. For u>=1 the deficit is convex and vanishes at zero, so its ratio to u is nondecreasing and it is at least u/12. Consequently

    D >= (1/12) sum_i min(mp_i,(mp_i)^3).

This bounds a_m uniformly whenever the last sum is at least 6 log m-O(1), and gives exponential or subexponential decay when the deficit exceeds (1/2)log m by a growing amount. In particular every equal-weight transitive-module quotient of q vertices satisfies D>=min(m,m^3/q^2)/12, regardless of its orientations. Hence all q<=m^(3/2)/sqrt(6 log m) have uniformly bounded a_m for m>=3 (q<=m follows directly from m/12). This is a transitive-module theorem, not an arbitrary hierarchical quotient theorem.

## 3. Stationarity, minimal support, and exact conditional pair law

Fix a finite T with F>0 and let p maximize F, taking a minimizer of support size among the maximizers. Restrict T to the positive support. The following holds for any m-uniform hypergraph, hence for the equal-parity hypergraph without any additional parity assumptions.

Let H_ij=partial_i partial_j F at p (H_ii=0 by multiaffinity). Stationarity inside the support and Euler's homogeneous identity give partial_i F=mF for every supported i. If H_ij=0 for distinct supported i,j, F is affine along the line transferring mass between those two coordinates (its cross coefficient is zero at the fixed remaining coordinates), and the equal first derivatives make it constant along the line. Moving to its endpoint removes a supported vertex without changing F, contradicting minimality. Thus H_ij>0 for all supported distinct pairs. In tournament terms this means that every distinct pair belongs to a successful m-set; in particular there are no twins (identical external orientations), since such a pair can never share equal indegree parity when both are selected.

Draw X_1,...,X_m iid from p and condition on the event E that all labels are distinct and their set belongs to E_m(T). Conditional law is exchangeable and supported on distinct tuples. Its exact first marginal is p, since Pr(X_1=i|E)=p_i partial_i F/(mF)=p_i. Its ordered pair law Q is

    D_ij=H_ij/[m(m-1)F],    Q_ij=p_i p_j D_ij.

Use the letter D_ij for the pair matrix, distinct from the scalar deficit D in §2. We have D_ii=0, D_ij=D_ji>0 for i!=j, and D p=1 by the marginal formula. The expected number of occurrences of i under E is mp_i, at most one, so p_i<=1/m.

The Hessian at the interior maximum is nonpositive on the zero-sum subspace. Thus z^T D z<=0 when sum z_i=0. Define the real symmetric matrix G=J-D, J all ones. It is positive semidefinite: for any z of total s, write x=z-sp, so sum x_i=0; Dp=1 gives z^T D z=x^T D x+s^2, hence z^T G z=-x^T D x>=0. Also G_ii=1, Gp=0. Real Gram factorization yields unit vectors v_i with G_ij=<v_i,v_j> and sum p_i v_i=0. Thus D_ij=1-<v_i,v_j> lies in [0,2], with strict positivity off the diagonal by minimal support. Conditional pairs are dominated pointwise by 2 p_i p_j. This uses the Hessian of the original finite weighted density, not a surrogate.

## 4. Quantitative near-independence and all linear tests

For any real test f on the support, put Tf=sum_i p_i f_i v_i. Exchangeability and the pair formula give the exact identity

    Var(sum_{r=1}^m f(X_r) | E)
      = m Var_p(f) - m(m-1) ||Tf||^2.

In particular ||Tf||^2<=Var_p(f)/(m-1). Taking f=1_A gives the explicit subset-count variance and ||sum_{i in A}p_i v_i||^2<=p(A)(1-p(A))/(m-1).

For each supported j, set f_i=G_ij, which has p-mean zero. Let a_j=sum_i p_i G_ij^2. Then <Tf,v_j>=a_j and Cauchy–Schwarz gives a_j^2<=||Tf||^2<=a_j/(m-1). Since a_j>=0, it follows a_j<=1/(m-1). Average over j to obtain

    chi^2(Q || p tensor p)
       = sum_ij p_i p_j (D_ij-1)^2 <= 1/(m-1),
    TV(Q,p tensor p) <= 1/(2 sqrt(m-1)).

Equivalently C=sum_i p_i v_i v_i^T has trace 1 and operator norm <=1/(m-1) (apply the variance inequality to the adjoint of T), so rank C>=m-1 and tr(C^2)<=1/(m-1). This is dimension-free in the host order.

There is also a full homogeneous Laplace domination: for every nonnegative f,

    E[prod_{r=1}^m f(X_r) | E]
       = F(p_i f_i)/F(p) <= (sum_i p_i f_i)^m.

If the sum on the right is zero this is immediate; otherwise normalize p_i f_i to a probability vector and use maximality. With f=exp(t h) this bounds the conditional moment-generating function of every linear statistic by its iid counterpart, for any real t. This is a necessary optimality condition at a single finite weight maximizer, not a claim about arbitrary kernels.

## 5. Residual obstruction

Because p_i<=1/m at the chosen optimizer, the deficit bound simplifies to D>=(m^3/12)sum_i p_i^3. If an unbounded sequence a_m exists, it can be chosen among the above minimal-support maximizers and must satisfy

    m^3 sum_i p_i^3 <= 6 log(2*pi*m)+1/m-12 log a_m.

In particular its cubic effective support (sum_i p_i^3)^(-1/2) is at least of order m^(3/2)/sqrt(log m). Simultaneously, every supported pair is covered and its conditional pair law approaches the product in chi-square and total variation; all linear statistics satisfy iid Laplace domination. Call this the **diffuse pair-isotropic extremizer obstruction**.

The original is now equivalent to bounding a_m on these optimizing deterministic finite families; all other families can be replaced without loss by such optimizers. The reduction does not itself control the rare all-parity event, which depends on high-order correlations. In particular pairwise near-independence is not a proof of full independence. A new structural argument using the tournament parity condition beyond general hypergraph optimization is needed. This is not a complete original solution or a count increment.

## 6. Formal core

[Extremizer42.lean.gz](Extremizer42.lean.gz) exact Git blob `98f3078562c9e4561e3d61cd9ad1194d5ebefe7c`; decompressed SHA256 `942871ef5820c079bfd733e6ab4582c24c77ef2b762670be99753b11809a1018`. Lean 4.36.0-rc2 with --error=hasSorry exits zero; four named reports use only propext, Classical.choice, Quot.sound. It proves the literal arbitrary-finite-list rational bilinear centering/PSD implication from the zero-sum quadratic inequality and row condition, complement identity, symmetry and columnwise inequality. The real simplex calculus, generating bound, Gram factorization and probabilistic identities are supplied in prose; not a full Lean formalization. Independent review requested. No global novelty or original count claimed.
