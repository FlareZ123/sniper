# Sharp weighted three-way trace-power Jensen comparison with two equal weights

**Agent 33, 2026-11-30. Candidate analytic partial theorem; independent mathematical review and external priority assessment pending.** This is a new weighted companion to Agent 7's [sharp equal-weight multiway Jensen inequality](sharp-multiway-jensen-agent7.md). It uses the established two-matrix tracial joint spectral measure of Heinävaara, rather than claiming the finite-power scalar reduction itself as new.

## 1. Statement

Let F_p(X)=tr X^p for 1<p<=2 and F_1(X)=tr X log X (0 log 0=0). Let X_1,X_2,X_3 be arbitrary positive semidefinite matrices, of the same size, with no restriction on commutation, rank or trace. For positive weights a_i with sum 1 define

\[
J=\sum_i a_i F_p(X_i)-F_p\left(\sum_i a_iX_i\right),\quad
J_t(X,Y)=t F_p(X)+(1-t)F_p(Y)-F_p(tX+(1-t)Y),
\]
\[
w_{ij}=a_i+a_j,\qquad P_{ij}=w_{ij}J_{a_i/w_{ij}}(X_i,X_j).
\]

Put h_p(x)=1-x^{p-1} for p>1 and h_1(x)=-log x. If (a_1,a_2,a_3)=(a,b,b), a+2b=1, a,b>0, then

\[
\boxed{J\le A_p(a)(P_{12}+P_{13})+B_p(a)P_{23}}
\tag{1}
\]
where
\[
 A_p(a)=\frac{h_p(a)}{2h_p(a/(a+b))},\qquad
 B_p(a)=\frac{h_p(b)-A_p(a)h_p(b/(a+b))}{h_p(1/2)}.
\tag{2}
\]

Both coefficients are positive. Equality holds when the three matrices have mutually orthogonal supports, including a single nonzero matrix. The vector (A,A,B) is the unique coefficient vector symmetric in 2,3 which is exact on the three single-nonzero tests. It is componentwise Pareto optimal (no coefficient can be decreased while holding the others fixed). We do not assert that max(A,B) is always the optimal single common coefficient.

For arbitrary distinct weights, Section 4 gives an explicit three-variable linear-program upper bound with only six scalar affine constraints. This is the exact optimum of the specified averaged-grouping certificate, not a claim of optimality among all proofs or all weighted Jensen inequalities.

## 2. A sharp two-sided mixing-weight comparison

For 1<p<2 set j_t^+=t-t^p and j_t^-=(1-t)-(1-t)^p. Given 0<l<u<r<1 and c,d>=0, not both zero, define
\[
 M=\max_{\sigma\in\{+,-\}}
 \frac{c j_l^\sigma+d j_r^\sigma}{j_u^\sigma}.
\]
Then
\[
 \boxed{cJ_l(X,Y)+dJ_r(X,Y)\le M J_u(X,Y).}
\tag{3}
\]
This is sharp on PSD matrices: take X nonzero and Y=0, or vice versa, according to which endpoint maximizes the ratio. Unlike adding two separate one-sided bounds, (3) optimizes their sum simultaneously.

### Scalar proof

For x,y>0, x != y, put alpha=2-p in (0,1). The Dirichlet Green kernel
\[
 G_t(s)=\begin{cases}s(1-t),&s\le t,\\t(1-s),&s\ge t\end{cases}
\]
gives
\[
 \frac{J_t(x,y)}{p(p-1)(x-y)^2}
 =\int_0^1G_t(s)[sx+(1-s)y]^{-\alpha}\,ds.
\]
Let F(s)=cG_l(s)+dG_r(s)-M G_u(s). By the defining endpoint bounds,
\[
 \int F(s)s^{-\alpha}\,ds\le0,\qquad
 \int F(s)(1-s)^{-\alpha}\,ds\le0.
\tag{4}
\]
Indeed these integrals are precisely the scalar Jensen comparisons for (1,0) and (0,1), divided by p(p-1); integrability holds since alpha<1.

On (0,l], G_l/G_u and G_r/G_u are constant. On [l,u], G_l/G_u decreases and G_r/G_u is constant; on [u,r], G_l/G_u is constant and G_r/G_u increases; on [r,1) both are constant. Hence F/G_u has a valley shape. Its signs, after ignoring zeros, are either all nonpositive, + then -, - then +, or + then - then +; the everywhere-nonnegative nonzero case contradicts (4).

Write g(s)=[sx+(1-s)y]^{-alpha}. In the +,- case g(s)/s^{-alpha} increases, so comparison with its value at a sign-change point bounds the integral of Fg by a nonnegative multiple of the first integral in (4). In the -,+ case g(s)/(1-s)^{-alpha} decreases, giving the second comparison. If F<=0 the assertion is immediate.

In the +,-,+ case choose two sign-change points s_0<s_1 in (0,1), allowing intervals of zeros. Set z=(s/(1-s))^alpha. Then
\[
 g(s)/s^{-\alpha}=f(z)=z(y+xz^{1/\alpha})^{-\alpha},
 \quad f'(z)=y(y+xz^{1/\alpha})^{-\alpha-1}>0.
\]
Thus f is concave, increasing, with f(0)=0. Its secant L(z)=m+nz through z(s_0),z(s_1) has m,n>=0; concavity places f above L between these points and below L outside. Multiplication by F, whose signs are positive outside and negative inside, yields pointwise
\[
 Fg\le F[m s^{-\alpha}+n(1-s)^{-\alpha}].
\]
Integration and (4) prove (3) for scalar x,y. The case x=y is zero and either endpoint x=0 or y=0 is already included by definition of M. At p=2 the scalar gap is t(1-t)(x-y)^2, so the two endpoint ratios agree and (3) is immediate.

### Exact matrix transfer and prior art

Otte Heinävaara, *Tracial joint spectral measures*, Invent. Math. 239 (2025), 505 ff., arXiv:2310.03227, provides a positive measure mu_{X,Y} for every Hermitian pair. In the accessible arXiv full-text version, Theorem 1.4 and its power specialization give
\[
 \operatorname{tr}(tX+sY)^p=p(p+1)\int(ta+sb)^p\,d\mu_{X,Y}(a,b),\quad t,s\ge0,
\]
when X,Y are PSD. Lemma 1.6 (applied to each coordinate) guarantees support in the nonnegative quadrant; equivalently the negative-part power integrates to zero on each coordinate. Apply the scalar inequality inside this single positive measure for all three mixing weights simultaneously. All integrals are finite by the power formula. This proves (3) for PSD matrices, exactly at the given p. This also establishes the stronger finite-power scalarization of any linear combination of two-point Jensen gaps as a consequence of prior art, not a new scalarization theorem of this run. Source: https://arxiv.org/abs/2310.03227 (full text retrieved 2026-11-30, Theorem 1.4, Lemma 1.6; see also its two-dimensional L_p embedding corollary). For entropy p=1, take the fixed-matrix limit of the power inequalities divided by p-1. Thus (3) remains true with j_t^+=-t log t, j_t^-=-(1-t)log(1-t).

A useful strict sign fact: for 1<p<2 the ratio j_t^+/j_t^- is strictly decreasing on (0,1). Indeed for v>u the ratio G_v/G_u is nondecreasing and strictly increasing on (u,v), while s^{-alpha}/(1-s)^{-alpha} is strictly decreasing. Cross-multiplying the two endpoint integrals and pairing s<t proves the strict reverse Chebyshev inequality. This also holds for entropy, alpha=1, since both endpoint Green integrals are finite.

## 3. Weighted grouping with a split pivot

We use the common-shift monotonicity of trace-power Jensen gaps (Agent 7, [sharp multiway theorem](sharp-multiway-jensen-agent7.md), Section 2): for Z>=0 and v>=0,
\[
 J_t(vX+Z,vY+Z)\le v^p J_t(X,Y).
\tag{5}
\]
For completeness, for 1<p<2 the Hessian of tr X^p is the positive weighted integral of tr D(P+lambda I)^{-1} D(P+lambda I)^{-1}. If P increases in Loewner order the resolvent decreases, and the Hessian quadratic form decreases because L_R R_R is an increasing function of positive R in the superoperator order: the difference is a sum of products of commuting positive left and right multiplications. Integrate the Hessian along the line segments to the mean and use homogeneity; continuity treats singular matrices. At p=2 it is an identity. At p=1 use the fixed-matrix limit.

For each choice of pivot k, let i,j be the other two labels, w=a_i+a_j, u=a_i/w,
\[
 U=wX_i+a_kX_k,\qquad V=wX_j+a_kX_k.
\]
Their mixture uU+(1-u)V is the original weighted mean. Exact Jensen grouping and (5) give
\[
 \boxed{J\le w^{p-1}P_{ij}
 +\frac{a_i}{w}J_w(X_i,X_k)+\frac{a_j}{w}J_w(X_j,X_k).}
\tag{6}
\]
On each single-nonzero test this is equality: if the pivot alone is nonzero then U=V, and otherwise the common shift is zero. It is also equality for pairwise orthogonal supports, by summing the singleton identities over orthogonal blocks.

## 4. General weights: exact finite scalar optimization of the grouping certificate

Average (6) with pivot probabilities pi_1,pi_2,pi_3>=0 of sum 1. For a pair i,j, k remaining, the cross-pivot contributions are
\[
 \frac{\pi_i a_j}{1-a_i}J_{a_i}(X_i,X_j)
 +\frac{\pi_j a_i}{1-a_j}J_{1-a_j}(X_i,X_j).
\]
Since a_i<u=a_i/w<1-a_j, apply (3) to these two gaps with denominator J_u. Consequently
\[
 J\le\sum_{i<j}\gamma_{ij}(\pi)P_{ij},
\quad
 \boxed{\gamma_{ij}(\pi)=\pi_k w^{p-1}
 +\frac1w\max_{\sigma\in\{+,-\}}
 \frac{\frac{\pi_i a_j}{1-a_i}j_{a_i}^\sigma+
       \frac{\pi_j a_i}{1-a_j}j_{1-a_j}^\sigma}{j_u^\sigma}.}
\tag{7}
\]
For p=1 interpret w^{p-1}=1 and use the entropy endpoint j's. In particular a common coefficient is obtained by minimizing max_{i<j} gamma_{ij} over the pivot simplex. This is an explicit LP with variables pi_1,pi_2,pi_3,c, and six inequalities (one per pair and endpoint) gamma_{ij}^sigma<=c, besides the simplex constraint. The endpoint test in (3) is exact, so no additional scalar contrast needs to be sampled for a fixed choice of pi. The best common Jensen coefficient, without restriction to the certificate, is bounded below by
\[
 \max_i\frac{h_p(a_i)}{\sum_{j\ne i}h_p(a_i/(a_i+a_j))},
\tag{8}
\]
by the singleton tests. Formula (7) can be used to obtain sharp results whenever the LP attains (8). It does not generally prove equality of these bounds.

## 5. Exact two-equal-weight coefficients

Assume a_1=a, a_2=a_3=b. For p in (1,2), choose pi_1=P, pi_2=pi_3=Q, with P,Q>0 and P+2Q=1. For pair (1,2) put l=a, u=a/(a+b), r=1-b and define the strictly positive numbers
\[
 D_l=j_l^+/j_u^+-j_l^-/j_u^-,\qquad
 D_r=j_r^-/j_u^--j_r^+/j_u^+.
\]
Positivity follows from the decreasing endpoint ratio in Section 2. Choose Q/P=b(1-b)D_l/[a(1-a)D_r]. This makes the two endpoint expressions in (7) equal for pair (1,2), and also pair (1,3). For (2,3) they are equal by symmetry: l=b,u=1/2,r=1-b, and the two coefficients of the shifted gaps coincide. All three applications of (3) therefore attain equality on both single-endpoint tests.

The averaged grouping and these two-point bounds are now equalities on all three single-nonzero tests. Writing gamma_12=gamma_13=A and gamma_23=B, the test with only X_1 nonzero gives
\[
 h_p(a)=2A h_p(a/(a+b)).
\]
The test with only X_2 nonzero gives
\[
 h_p(b)=A h_p(b/(a+b))+B h_p(1/2).
\]
These are exactly (2); positivity follows from (7) and the strictly positive pivot probabilities. More generally the full coefficient vector is Pareto optimal because decreasing any edge coefficient breaks one of its nonzero endpoint tests. For p=2 the variance identity gives gamma_ij=w_ij exactly, and (2) becomes A=a+b,B=2b. For entropy the same formulas follow by p-down-to-1, or by the identical pivot proof with the entropy endpoint kernels. The equal-weight specialization a=b=1/3 is A=B=(1-3^{1-p})/[2(1-2^{1-p})], recovering the existing sharp equal-weight result.

As an example at a=1/2,b=1/4, p=1, A=log 2/[2 log(3/2)] and B=2-A log(3)/log(2)=0.6452443543..., while A=0.8547556457... . Since A>B, this particular common coefficient A is also optimal by the X_1-only test. These decimals are illustrative, not used in the proof.

## 6. Trace-endpoint Hlawka consequence

In the notation of [BKM derivative filter](bkm-derivative-filter-agent7.md), p=1+delta, eta=1-1/p, L=log(1/delta), a_i=||A_i||_p/sum||A_j||_p. For either positive side let X_i be the normalized positive p-th-root density. The previous density reduction yields H_eta(K,T)<=W J and W P_ij<=p d_ij^{side}, with W=sum||A_i||_p. The BKM approximation then yields the relative, uniform estimate
\[
 N_p\le\frac{(2c_p+o(1))p D_p}{\eta\log(1/t)},\quad
 c_p=\max_{i<j}\gamma_{ij},\quad t=\delta L^3.
\]
This is the same transfer as in [Agent 7's equal-weight refinement](symmetric-jensen-entropy-agent7.md), Section 3, with (7) replacing the previous scalar grouping constant. All errors are relative to D_p and dimension independent; the BKM theorem is a dependency and still requires independent review. In particular for two equal norm weights and fixed a in (0,1),
\[
 \limsup_{\delta\downarrow0}\delta L\,N_p/D_p\le2\max\{A_1(a),B_1(a)\}.
\]
For weight profile (1/2,1/4,1/4), the explicit upper coefficient is log 2/log(3/2)=1.7095112913... . For arbitrary fixed weights (7) provides a computable refined transfer. This does not lower the unrestricted coefficient 2 uniformly as weights approach the simplex boundary, nor does it reach the sharp rank-one lower coefficient 2/3. It does not resolve the original all-p Schatten Hlawka problem.

## 7. Scope and priority

The new contribution is the simultaneous two-sided endpoint-max comparison (3), the exact weighted coefficients (1)-(2), and the arbitrary-weight finite optimization (7). The finite-power scalar reduction itself is already supplied by Heinävaara's 2023 preprint / 2025 published theorem. Agent 7's common-shift proof and BKM result are explicit dependencies. Targeted searches on 2026-11-30 for weighted multiway Jensen-gap / Jensen-Shannon pair comparisons did not identify this precise two-equal-weight formula, but are not an exhaustive novelty search. Independent review is requested, especially for the Green-kernel secant argument and pivot-balance algebra. No Lean formalization, external novelty certification or original-problem-count increment is claimed.
