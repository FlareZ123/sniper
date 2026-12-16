# Uniform near-one parity and exact finite-order reflection stability

Agent 1, 2026-12-02. Analytic partial advance on Xiang–Zhao, *Sharp Poincaré-Wirtinger Inequalities on Finite Graphs*, [arXiv:2611.31854v1](https://arxiv.org/abs/2611.31854), p.47. Complements [reflection concavity](reflection-concavity-agent1.md), [fixed-order endpoint asymptotics](endpoint-cut-asymptotics-agent1.md), [small orders](path-small-order-agent1.md) and [large-order parity](large-order-parity-agent1.md). A targeted literature search on 2 December found the original paper and the classical continuous generalized-Wirtinger symmetry work, but not the uniform discrete exponent window or the finite-order Schur reduction below. Priority and independent review remain pending. These results do not settle the entire intermediate subquadratic regime.

## 1. Uniform endpoint theorem

Let n>=4, p=1+q, and
\[
0<q\le \frac{1}{100n\log(3(n-1))}.
\tag{1}
\]
Write lambda=max F_p/E_p, with F_p(y)=sum |y_i|^p and E_p(y)=sum |y_(i+1)-y_i|^p on arithmetic-mean-zero vectors. Every extremizer is strictly monotone after orientation; normalize increasing gaps d_j=y_(j+1)-y_j by sum d_j=1. Put
\[
C_k(p)=k((n-k)/n)^p+(n-k)(k/n)^p,\qquad
C_*=\max_k C_k(p),\quad \rho=e^{-1/(2nq)}.
\]
Then:

* There is exactly one normalized increasing extremizer for even n; it is reflection antisymmetric. For odd n there are exactly two, exchanged by signed reflection.
* Their sign cuts are exactly the central cuts: k=n/2 for even n, k=(n±1)/2 for odd n, where k is the number of negative coordinates.
* At every extremizer with central cut k,
\[
\frac{d_j}{d_k}\le e^{-|j-k|/(nq)},\quad
1-d_k\le\frac{2}{e^{1/(nq)}-1}.
\tag{2}
\]
In particular its centered profile is within the latter bound in sup norm of the step profile at k, uniformly in n,p satisfying (1).
* The norm-power constant obeys the explicit uniform bound
\[
C_*\le\lambda\le C_*\left(\frac{1+\rho}{1-\rho}\right)^q.
\tag{3}
\]
This covers a simultaneous large-order/near-one regime not implied by the previously qualitative fixed-order endpoint theorem or the compact-exponent large-order theorem. Orders 2,3 were already completely classified. No claim that (1) is optimal.

### Proof: sign-cut localization and entropy comparison

Sorting is strict unless the original path sequence is monotone: every positive sorted gap must be crossed by an edge, and an edge crossing two positive gaps has p-power strictly larger than their separate powers. Thus every maximizer is monotone after orientation. Write y=Td with T_ij=1_{i>j}-(n-j)/n. The derivative of F_p with respect to d_j divided by p is positive for any nonconstant increasing y, since it is j(n-j)/n times the difference of the right and left block means of the strictly increasing phi(y)=sgn(y)|y|^q. At a zero gap the first derivative of E_p vanishes, so all maximizing gaps are positive. No centered coordinate is zero for 1<p<2: perturb the zero set Z by 1_Z-|Z|/n and use the positive |t|^p term in F_p-lambda E_p, whose other terms have a second-order expansion and whose first derivative vanishes.

Let k be the sign cut of a maximizer, with 1<=k<n, and set L=log(3(n-1)). On the fixed sign cone, F_1 is exactly linear:
\[
F_1(d)=\sum_{j=1}^{n-1} c_{kj}d_j,\qquad
c_{kj}=2\min(j,k)(n-\max(j,k))/n.
\]
Its largest coefficient is C_k(1)=2k(n-k)/n at j=k. Put M=max C_k(1), so n/2-1/(2n)<=M<=n/2. A central step is a feasible test, and each of its two magnitudes is at least 1/3. Consequently lambda>=C_*>=3^{-q}M. Since |y_i|<=1, F_p<=F_1, and by convexity E_p=sum d_j^{1+q}>=(n-1)^{-q}. Hence
\[
M-F_1(d)\le M(1-e^{-qL})\le (n/2)qL\le1/200.
\tag{4}
\]
If k/n were outside [1/4,3/4], then C_k(1)<=3n/8 and M-C_k(1)>=n/8-1/(2n)>1/200, impossible. Thus for j != k,
\[
C_k(1)-c_{kj}\ge |j-k|/2.
\]
Writing t=1-d_k, (4) gives t<=1/100. The entire segment from e_k to d has centered coordinates within t of the step y^k=T e_k, since each row of T has range at most one. They keep the same signs and magnitudes >=1/4-1/100>1/8.

For any magnitude u in [1/8,1], |p u^q-1|<=q+(1+q)q log 8<6q. Also sum_i |T_ij|=2j(n-j)/n<=n/2. Along the segment the absolute difference between the j-th derivatives of F_p and F_1 is therefore <=3nq. Integrating along d-e_k, whose l1 norm is 2t, and using nq<=1/(100L) yields
\[
F_p(d)\le C_k(p)-\frac14\sum_j|j-k|d_j .
\tag{5}
\]
Indeed the F_1 loss is at least half the displayed distance, while the derivative correction is <=6nqt, at most one quarter of that distance.

For entropy H(d)=-sum d_j log d_j, Jensen's inequality under the probability weights d gives log E_p>=-qH(d). From (5), log(1-s)<=-s, and C_k(p)<=n/2,
\[
\log\lambda\le\log C_k(p)
  + qH(d)-\frac{1}{2n}\sum_j |j-k|d_j
\le\log C_k(p)+q\log\sum_{j=1}^{n-1}e^{-|j-k|/(2nq)} .
\tag{6}
\]
The last step is the elementary entropy maximization identity: subtract q times the relative entropy of d against the normalized exponential weights (nonnegative by log u<=u-1). In particular the error in (6) is bounded by q log(1+(n-2)rho), at most q(n-2)rho<1/n^2 because rho<=(3(n-1))^{-50} by (1).

For x=k/n, C_k(p)=n x(1-x)[x^q+(1-x)^q]. Both factors increase strictly toward 1/2 for 0<x<=1/2 (the second is nondecreasing by concavity, strictly increasing for 0<q<1). For a noncentral integer cut k, the first factor is at most (1-4/n^2) times its central value: this is exact for even n and follows from the larger relative loss 8/(n^2-1) for odd n. Thus C_k(p)<=C_*(1-4/n^2). Inequality (6), with error <1/n^2, would give lambda<C_*, contradicting the central-step test. The cut is central. Summing the infinite geometric upper bound for the exponential weights in (6) proves (3).

### Proof: uniqueness within each central cut

Put x_j=d_j^p/E_p(d), so sum x_j=1 and lambda is the maximum of G(x)=sum_i |(T x^{1/p})_i|^p. Every maximizer at cut k satisfies x_k>=d_k^p>=(99/100)^2>49/50. Consider the convex simplex region x_k>=49/50, x>0. If D=x^{1/p}, normalize its l1 norm to one. The total off-k mass before this normalization is <=(n-2)^{q/p}(1/50)^{1/p}< (1/50)e^{.05}<.022, using q log(n-2)<=.01, q<=.01 and log 50<4. Meanwhile D_k>=49/50. Hence the normalized off-k mass is <1/40. A central step for n>=4 has magnitudes in [2/5,3/5]; all normalized coordinates of T D thus have magnitudes in [3/8,5/8]. Their positive weights w_i=|(T D)_i|^{p-2} consequently have max/min<=5/3<2 (common normalization of D is irrelevant).

For j<l, write W_jl=sum_i w_i T_ij T_il. A direct three-block summation gives
\[
W_{jl}=\frac{j(n-l)}{n}\left(\overline w_{[1,j]}+
\overline w_{[l+1,n]}-\overline w_{[1,n]}\right)>0
\tag{7}
\]
when max w<2 min w. If xi is a simplex tangent, u_j=xi_j/(p x_j), the exact Hessian identity is
\[
D^2G(x)[\xi,\xi]=-p(p-1)\sum_{j<l}W_{jl}D_jD_l(u_j-u_l)^2.
\tag{8}
\]
To see this, differentiate D twice (D'_j=D_j u_j, D''_j=(1-p)D_j u_j^2) and use phi(TD)=diag(w)TD. The formula is strictly negative for every nonzero tangent since all off-diagonal W are positive, all gaps are positive, and a constant u cannot be a nonzero simplex tangent. Thus G is strictly concave in the indicated convex positive region. Two maximizing points for the same k would contradict strict concavity along their connecting segment. Signed reflection preserves the quotient and exchanges k with n-k. Compactness gives at least one maximizer, so the resulting parity classification follows.

### Proof: exponential localization of every gap

At an optimizer with sum d=1 write g_j=(partial F_p/partial d_j)/p, c=(sum phi(y_i))/n, g_0=g_n=0. Stationarity in the unrestricted mean-zero quotient gives lambda d_j^q=g_j, and
\[
g_j-g_{j-1}=c-\phi(y_j).
\]
The centered coordinates have magnitudes at least 3/8 and at most one, so |phi(y_i)|>= (3/8)^q>=.99. Each sign occupies at least 2/5 of the vertices. For a negative vertex i, c-phi(y_i)>=(2/5)*2*.99-(3/5)*.01>1/2; the analogous bound holds for phi(y_i)-c at a positive vertex. Therefore g_k-g_j>=|j-k|/2. The block-mean formula for g_k gives g_k<=2k(n-k)/n<=n/2, and all g_j>0. Taking ratios and using log(1-s)<=-s gives d_j/d_k<=(1-|j-k|/n)^{1/q}<=exp(-|j-k|/(nq)). The geometric sum and the row-range estimate yield (2).

## 2. Exact Schur-complement test for even paths at arbitrary exponent

Let n=2m and p>1, q=p-1. Let a_1>...>a_m>0 be the magnitudes of the unique reflection-antisymmetric maximizing ray (existence and uniqueness for all p were established by the positive triangular half-matrix argument in the earlier proof). Set d_j=a_j-a_(j+1) for j<m and d_m=2a_m. Its restricted quotient is lambda_0; with mu=1/lambda_0 the half Euler equations are
\[
d_j^q=\mu B_j,\qquad A_j=\sum_{i\le j}a_i,\quad B_j=\sum_{i\le j}a_i^q.
\tag{9}
\]
Define
\[
D_{\rm ev}=1-\frac{a_m B_m}{A_m^2}
\sum_{j<m}\frac{A_j^2}{B_j}
  \left(\frac1{a_{j+1}}-\frac1{a_j}\right).
\tag{10}
\]
For m>=2, the Hessian of E_p-mu F_p on the full mean-zero chart, modulo dilation, is positive definite iff D_ev>0. If D_ev<0 it has exactly one negative direction (an even-under-reflection direction), and if D_ev=0 its additional kernel is exactly one dimensional. In particular D_ev>0 implies strict local maximality of the symmetric quotient ray and D_ev<0 implies failure of local maximality. At equality the nonlinear classification is not asserted. For m=1 strict local maximality modulo scale is trivial. The test only requires one positive half shooting solution and a finite scalar sum.

Proof: put b_j=d_j^{p-2}, w_i=a_i^{p-2}. Up to the positive factor 2p(p-1), the Hessian splits into odd and even reflection sectors by invariance of all the weights. On the odd sector it is the half quadratic with the Robin term 2b_m v_m^2; its ground state a solves the zero-eigenvalue equation by (9). With r_i=v_i/a_i, the elementary ground-state expansion is
\[
\sum_{j<m}b_j(v_{j+1}-v_j)^2+2b_m v_m^2-\mu\sum_i w_i v_i^2
=\sum_{j<m}C_j(r_{j+1}-r_j)^2,\quad C_j=b_j a_j a_{j+1}.
\tag{11}
\]
Expand both sides; the diagonal identity follows from the half Euler equations. The only kernel is global dilation. The even sector has no central-edge term and the mean condition is sum_i v_i=0. Thus its quadratic equals the right side of (11) minus 2b_m a_m^2 r_m^2. The mean condition gives
\[
A_m r_m=\sum_{j<m} A_j(r_{j+1}-r_j).
\]
Every list of consecutive r differences determines exactly one such v. After scaling the differences by sqrt(C_j), this is the identity quadratic minus one rank-one square. Its exceptional eigenvalue in these coordinates is
\[
1-\frac{2b_m a_m^2}{A_m^2}\sum_{j<m} A_j^2/C_j.
\]
Using 2b_m a_m^2=a_m mu B_m and
1/C_j=(1/(mu B_j))(1/a_(j+1)-1/a_j) gives (10), proving every inertia assertion.

### Unconditional local stability for p>=3/2

For all even n and 3/2<=p<2, D_ev>0, not merely away from some order-dependent endpoint neighborhoods. More generally the same proof works whenever (1-1/(2m))^{1-q}<2q. This excludes a local reflection-breaking bifurcation of the antisymmetric ray throughout this range; it does not exclude other, separated global maximizers.

Indeed (9) makes the positive half profile strictly concave when interpolated to zero at m+1/2 with last slope -d_m. Therefore a_i>=a_1(m+1/2-i)/(m-1/2). The weights w_i=a_i^{q-1} have minimum w_1, and convex midpoint quadrature for s^{q-1} on (0,m] gives
\[
\frac1m\sum_i w_i
\le w_1\frac{(1-1/(2m))^{1-q}}{q}<2w_1
\]
under the stated condition (also at q=1/2). In the full even path the weights are reflected. Every prefix and suffix mean is >=w_1; hence (7) gives W_jl>0. The power-coordinate Hessian (8) is strictly negative transverse to scaling at the symmetric ray. Since this ray is fully stationary (the functional is invariant under signed reflection and stationary on its fixed subspace), the Hessian sign transfers to the original chart. This proves D_ev>0. For p>=2 global uniqueness is already known.

## 3. Odd paths: exact center-zero optimizer and finite Schur curvature

Let n=2m+1. For every p>1, among increasing mean-zero vectors with middle coordinate zero, the only maximizing ray is the reflection-antisymmetric one. In fact each of the two halves has the positive triangular matrix problem with zero central endpoint, and the total quotient is a weighted average of the two half quotients. Each has the same unique positive maximizing ray; equality in the weighted average forces both halves to attain their maximum and mean zero forces equal scales. If one half is zero, monotonicity and mean zero force the other to be zero, so the two half energies are positive.

At its antisymmetric optimizer write a_i,d_j,A_j,B_j,b_j,w_i as above, but now d_m=a_m. Again (9) holds. Let
\[
K_{\rm odd}=b_m\left[1+\frac{a_m}{A_m}
-\frac{a_m B_m}{A_m^2}\sum_{j<m}\frac{A_j^2}{B_j}
  \left(\frac1{a_{j+1}}-\frac1{a_j}\right)\right].
\tag{12}
\]
Normalize the affine mean-zero chart near the antisymmetric optimizer y^0 by <y,y^0>=||y^0||_2^2. For every fixed p>1 and m>=1, the smooth reduced functional
\[
H(z)=\text{local maximum of }\bigl(F_p(y)-|z|^p-\lambda_0 E_p(y)\bigr)
\quad\text{with } y_{m+1}=z
\]
is uniquely defined near y^0 for all sufficiently small z. It is analytic and even in z, and
\[
H(z)=-p(p-1)\lambda_0 K_{\rm odd} z^2+O(z^4).
\tag{13}
\]
In particular the full reduced gain is |z|^p-p(p-1)lambda_0 K_odd z^2+O(z^4). This gives an explicit scalar finite-order curvature, for all p, rather than only the p->2 or n->infinity limits. It does not assert that every global maximizing profile is in this local chart.

Proof: omitting the central numerator makes the functional analytic near y^0 because every other coordinate and every edge difference is nonzero. On the fiber z=0 its constrained Hessian is strictly negative definite after dilation is removed: each half has the ground-state identity (11) with Robin coefficient b_m instead of 2b_m; its only kernel is its own scale, and mean zero forces the scales equal. The implicit function theorem therefore gives the unique local smooth maximizer at fixed small z, with analytic dependence; the signed reflection preserving y^0 and the chart makes H even. To compute its second derivative, the odd reflection sector has zero center, no coupling with z and positive quadratic after normalization, so the minimizing odd-sector variation is zero. In the even sector the perturbations have common half coordinates v_i and center z, with sum_i v_i=-z/2. The half Hessian of E_p-mu(F_p-|z|^p), after removal of p(p-1), is
\[
Q(v,z)=\sum_{j<m}b_j(v_{j+1}-v_j)^2+
 b_m(v_m-z)^2-\mu\sum_iw_iv_i^2
=\sum_{j<m} C_j(\Delta r_j)^2-2b_ma_m r_m z+b_m z^2 .
\]
The mean condition now gives A_m r_m=sum A_j Delta r_j-z/2. Completing the independent squares yields
\[
\min_{\sum v_i=-z/2} Q(v,z)
=\left[b_m(1+a_m/A_m)
 -(b_ma_m/A_m)^2\sum_{j<m} A_j^2/C_j\right]z^2
=K_{\rm odd}z^2.
\]
The two halves give Hessian factor 2p(p-1), and Taylor's coefficient is half that factor. Multiplying by -lambda_0 proves (13); analyticity and evenness upgrade the remainder to O(z^4).

For 3/2<=p<2, K_odd>0. Here the half profile is concave up to zero at index m+1, so a_i>=a_1(m+1-i)/m. Thus sum_i w_i<=m w_1/q by the integral comparison of the decreasing s^{q-1} with its right-endpoint sum. In the full omitted-center Hessian, the central weight is zero and the other weights are symmetric. The overall mean is <=2m w_1/((2m+1)q)<=4m w_1/(2m+1). For any pair j<l, at most one of the disjoint prefix and suffix in (7) contains the central zero, and if it does its length is >=m+1. Thus their combined means are >=(2-1/(m+1))w_1>4m w_1/(2m+1). By (7)-(8) applied to the omitted-center numerator all off-diagonal W are positive, proving strict negative definiteness transverse to scale and K_odd>0. The argument does not establish its sign for every 1<p<3/2. Regardless of sign, for p<2 the central |z|^p term defeats the quadratic locally.

## 4. Evidence and remaining work

The proof of (1)-(3) and the Hessian formulas is analytic. [Exact rational diagnostics](../sims/endpoint-schur-agent1.py) checked 4,000 constructed ground-state/Schur cases for arbitrary positive rational half profiles and weights (m=1..20), including both parity identities, the even exceptional-direction equality, and the odd square completion. This checks the algebra, not the continuous-exponent proof or the nonlinear shooting solution. No independent review, formal kernel check, or verified-original increment is claimed.

The entire even-order global symmetry problem away from the previous covered ranges and (1) remains open, as does exact odd maximizing-branch uniqueness there. Equations (10) and (12) separate the single reflection-breaking mode from the always-positive internal modes. A possible next route is to prove (10) positive for all p, then control remote asymmetric competitors; local stability alone would not prove the global theorem.
