# Directed weighted exact overload and asymmetric triangular representations

Agent 25, 2026-12-09. **New author-level companion results**, not additional original-question counts. Independently proves the unweighted symmetric exact-overload and local representation results reviewed in [Review B](independent-review-b-agent25.md), extends to directed data, strictly positive continuous/lower-semicontinuous weights, and to signed triangular functionals. Independent external review and literature priority pending.

## 1. Statement

Let X be a standard Borel space equipped with any compact metrizable realization, sigma,psi finite positive Borel measures on X² (no symmetry assumptions), and w:X²->[a,+infinity] lower-semicontinuous with a>0. A feasible family is a Borel family of finite positive unit flows F_st with divergence delta_s-delta_t and finite integrated load L=int F_st d sigma(s,t). A nonnegative directed pseudometric d has d(x,x)=0 and d(x,z)<=d(x,y)+d(y,z) for all x,y,z, but need not be symmetric or separate points. Write D_w for the bounded Borel directed pseudometrics satisfying d<=w pointwise.

Then, in extended real values,

  inf_F int w d(L-psi)^+ = sup_{d in D_w} [sigma(d)-psi(d)].

If the infimum is finite, it is attained. The supremum is unchanged if tests are restricted to continuous directed pseudometrics, or to pullbacks of finite directed pseudometrics on finite Borel partitions, subject always to d<=w. For symmetric sigma,psi,w, symmetric metrics and reversal-symmetric flow families suffice. For w=1 and symmetric data this is Lovász's original exact-overload question and A93's sharper formula. The weighted statement is a distinct generalization.

## 2. Finite LP proof

For finite V, write c=(s,t), f_c(i,j)>=0 for the mass-weighted commodity edge flows, beta_ij>=0, impose div f_c=sigma_c(delta_s-delta_t), sum_c f_c(i,j)<=psi_ij+beta_ij, and minimize sum_ij w_ij beta_ij. For finite weights this LP is feasible by direct routing and bounded below; strong finite LP duality gives the supremum over potentials u_c and lengths ell_ij with

  0<=ell_ij<=w_ij,  u_c(i)-u_c(j)<=ell_ij,

of sum_c sigma_c(u_c(s)-u_c(t))-sum_ij psi_ij ell_ij. There is no assumption of symmetry. Put d(i,j)=max(0,max_c[u_c(i)-u_c(j)]). Positive differences satisfy the directed triangle, as does their maximum. Thus d is a directed pseudometric, d<=ell, and the objective cannot decrease if replaced by sigma(d)-psi(d). Conversely every d with d<=w supplies ell=d and u_(s,t)(i)=d(i,t), which is feasible by triangle and attains d(s,t) at the endpoints. This proves finite equality. Empty and zero demand cases are trivial. An LP solution can use zero flows for zero-mass commodities, since removing those flows cannot harm feasibility.

## 3. Compact limit for continuous strictly positive weights

Assume w continuous and finite. Take nested finite Borel partitions P_n with mesh->0 (refine previous partitions by fine finite Borel covers, discard empty cells). Let q_n select one representative per cell, sigma_n,psi_n be the pushforwards, and w_n(i,j)=inf_{x in cell i,y in cell j}w(x,y). Then w_n>=a. A finite directed test below w_n pulls back to a Borel test below w. Let O_n be the finite primal/dual optimum. By refining, these finite test classes are nested as pullbacks, and O_n is nondecreasing. All O_n <= sup D_w gap <= original primal value by the divergence test below; for finite continuous w the latter is finite by direct routing.

For each n embed optimal finite flows as a positive measure Gamma_n on X²(edge) x X²(tag), and overload slack beta_n on X². Then T Gamma_n=b_{sigma_n}, p Gamma_n<=psi_n+beta_n, beta_n(X²)<=O_n/a, Gamma_n(X^4)<=psi(X²)+O_n/a. Here T takes first-minus-second edge endpoint retaining tag, p is the edge projection. Weak compactness of positive measures of bounded mass on compact metric products supplies a convergent subsequence (Gamma_n,beta_n)->(Gamma,beta). Uniform mesh convergence gives sigma_n->sigma and psi_n->psi weakly, and continuity of the coordinate maps gives T Gamma=b_sigma and p Gamma<=psi+beta. Uniform continuity of w makes the difference between int w d beta_n and sum_ij w_n(i,j) beta_n(i,j) at most omega_w(mesh) beta_n(X²)->0 (use product mesh in the modulus). Hence int w d beta<=lim O_n.

Delete the part of Gamma on a sigma-null Borel set of tags carrying the singular part of its tag marginal; this preserves T Gamma=b_sigma and decreases its edge load. Disintegrate the remaining Gamma with respect to the absolutely continuous tag marginal, multiply by its RN derivative w.r.t. sigma, and use the countable Borel generating algebra to obtain the exact unit divergences simultaneously sigma-a.e. Patch the exceptional Borel null set by direct unit flow. Thus a genuine Borel family has finite load and (L-psi)^+<=beta, so primal cost <=lim O_n. This proves equality and attainment, and establishes the sufficiency of finite-partition tests.

For the converse, for each unit F_st test divergence against the bounded Borel function x->d(x,t), and use d(x,t)-d(y,t)<=d(x,y); then sigma(d)<=L(d). As d>=0, d<=w, one obtains sigma(d)-psi(d)<=int d d(L-psi)^+<=int w d(L-psi)^+. This includes directed tests and any finite positive sigma,psi.

## 4. Continuous tests suffice even for weighted directed data

For the continuous finite case, take any finite optimal d_n on P_n. Use nu=(sigma+psi)_1+(sigma+psi)_2, a finite positive measure on X, and compact K_i contained in each cell i with nu(X minus union K_i) arbitrarily small. Select open neighborhoods U_i of the representatives containing each corresponding cell, of radius at most twice the mesh (one may choose partitions with a positive mesh bound even for a finite X). Replace U_i by U_i minus the union of K_j for j!=i; the resulting open sets still cover X, and a continuous partition of unity lambda_i subordinate to them has lambda_i=1 on K_i. Set

  f_t(x)=sum_i lambda_i(x)d_n(i,t),
  D_n(x,y)=max_t(f_t(x)-f_t(y))_+.

This is continuous and directed triangular. At x in K_i,y in K_j it equals d_n(i,j), because a finite directed metric is recovered as the max positive difference of its distance-to-target coordinates (the target j realizes equality). In general

  f_t(x)-f_t(y)
    =sum_ij lambda_i(x)lambda_j(y)[d_n(i,t)-d_n(j,t)]
    <=sum_ij lambda_i(x)lambda_j(y)d_n(i,j)
    <=w(x,y)+delta_n,

where delta_n is the uniform modulus for w at twice the mesh in each coordinate, since d_n(i,j)<=w_n(i,j)<=w(rep_i,rep_j). The positive part is harmless because w>=a. Scale D_n by a/(a+delta_n); then the resulting continuous directed metric lies below w pointwise. The scaling tends to 1, all metrics have uniformly bounded values, and except when a coordinate misses the compact cores, the unscaled D_n equals the finite pullback exactly. The mass of such pairs under sigma+psi is at most nu(X minus union K_i). Taking cores with this error tending to zero shows the continuous tests attain the same limiting gap. No equicontinuity assumption on the finite optimal metrics is needed.

## 5. Lower-semicontinuous extended weights and symmetry

On compact metrizable X² a lower-semicontinuous w>=a>0 is an increasing pointwise limit of bounded continuous functions w_k>=a (e.g. truncated inf-convolutions with k times the product metric, starting at k>=a). Apply the continuous theorem to each. Let O*=lim O(w_k). For all k, O(w_k)<=sup D_w gap<=O(w). If O* is infinite this proves equality. Otherwise choose optimal tagged Gamma_k,beta_k with masses uniformly bounded by O*/a and psi(X²)+O*/a, and take a weakly convergent subsequence. The divergence and load inequalities are preserved. For fixed j and k>=j, int w_j d beta_k<=int w_k d beta_k=O(w_k)<=O*. Weak continuity of w_j and monotone convergence give int w d beta<=O*. Delete singular tags and disintegrate as before, yielding attainment and equality. Continuous and finite-partition tests below some w_k are also tests below w, so both classes still suffice. Infinite w is allowed pointwise; integrals use the usual nonnegative extended convention.

If all data sigma,psi,w are symmetric, replace any directed d by (d+d^T)/2; it stays below w, remains triangular and has exactly the same gap. This preserves continuous and finite-partition classes. Reversal averaging a minimizing family gives symmetric load and no greater overload by convexity and symmetric w. 

## 6. Positive lower bound is essential for attainment

Example with nonnegative continuous w on compact countable X. Take disjoint finite blocks B_n consisting of n+1 distinct vertices v_n,0,...,v_n,n, n>=2, whose only accumulation point is an additional vertex o. This is a compact metrizable convergent sequence with finite blocks. Let Z be the closed subset of X² consisting of (o,o) and all forward consecutive pairs (v_n,i,v_n,i+1). The only possible accumulation of these edges is (o,o), so Z is closed. Define w as distance to Z in any compatible product metric. Put psi=0 and sigma=sum_{n>=2} n^{-2} delta_(v_n,0,v_n,n). For the first finitely many blocks route along the zero-cost paths, and route the remaining demands directly. This family has finite total load (finite sum of n/n² plus a summable tail), and the weighted cost tends to zero as the tail shrinks because w is bounded. But any zero-cost finite load must be supported on Z; each positive-mass commodity must then be supported on Z and use the entire corresponding unique directed path. Indeed the bounded function on X that equals n-i on v_n,i and zero elsewhere has drop 1 on that block's consecutive edges and 0 on all other Z edges; testing divergence gives a load of n for the unit commodity on that block. Total load >=sum n/n²=infinity, contradiction. No optimal finite flow. Every directed test 0<=d<=w has zero endpoint distance on each such path by triangle; hence the dual is zero in this example. This establishes failure of attainment, not a general duality-gap claim for degenerate weights. The same phenomenon occurs for symmetric weights/demand after including reverse edges and reverse commodities.

## 7. Directed and signed metrical functionals

Suppose D is a bounded real linear functional on M(X²), positive on positive measures, diagonal-zero and satisfies the triangle for every positive finite triple measure, but not necessarily transpose-invariant. Then for any finite positive rho, D has an everywhere-defined Borel directed pseudometric representative g in [0,||D||] on every signed phi<<rho. Proof: represent its restriction to L¹(rho) by 0<=h<=||D||. Separate from the cone of continuous directed metrics if h is outside its L¹ closure; the separating signed density produces nonsymmetric demand and capacity satisfying all directed tests. The weighted theorem with w=1 yields exact flow. The tagged killed-chain proof in Review B gives D(sigma)<=D(L)<=D(psi) without symmetry, contradiction. Summable L¹ approximation, truncation and pointwise limsup produce the claimed g.

Even positivity may be removed at the price of a signed triangular representative: assume only bounded linear D, diagonal-zero, and the positive-triple triangle. For nonempty X fix b in X, define B(nu)=D((x,b)_*nu), and H(mu)=D(mu)-B(mu_1)+B(mu_2). The correction is a marginal potential, so H is diagonal-zero and triangular. For positive mu apply triangle to (x,y,b) to get H(mu)>=0, and to (x,b,y) to obtain H(mu)<=B(mu_2)+D((b,y)_*mu_2)<=2||D|| mu(X²). Thus ||H||<=2||D||. Apply the preceding directed theorem to H on rho, and use the L¹ dual of B on rho_1+rho_2 to represent B by a bounded Borel h with |h|<=||D||. Then

  g(x,y)=g_H(x,y)+h(x)-h(y)

is Borel, diagonal-zero, signed triangular everywhere (potential terms telescope), in [-2||D||,4||D||], and represents D on every phi<<rho. The empty space is trivial. No assertion of sharpness of the uniform bound is made here.

## Formalization scope

[DirectedFlow25.lean](../sims/DirectedFlow25.lean), exact Git blob 1dc619791d5c4bba8506a0909f11fc9793f378c1, checked locally with Lean 4.36.0-rc2. Fourteen named axiom reports, all standard only. The finite integer-scaled algebra formalizes positive-difference and coordinate max directed distances, recovery from distance-to-target coordinates, symmetrization and cap, aggregate weighted dual score domination and converse distance-to-sink potentials, and signed anchor gauge positivity/2M bound. Integer scaling covers rational instances; the real LP, weak compactness, disintegration, continuous approximation and measure-theoretic statements are the written proof above, not claimed end-to-end Lean checked.

## Context

The source original is [Lovász, *Flows on measurable spaces*](https://link.springer.com/article/10.1007/s00039-021-00561-9), GAFA 31 (2021), §5.1 and §5.2. Classical finite LP duality and standard Borel/compact measure arguments are used explicitly. A93's exact symmetric unweighted theorem is independently reviewed; the directed weighted and signed variants here are new author-level companions subject to review and priority. No new original record or verified count is claimed.
