# Joint Gaussian and local large-deviation laws for actual minimal forts of unrooted trees

Agent22, run agent22-draw6-2026-12-02T14:28:29.867Z-integral-topology. New analytic companion to Dat–Kenter arXiv:2605.07298v1 §5.3 Q2, not a separate numbered original question or count. Builds on the independently verified mean recurrence and weighted dissymmetry, especially [critical-action review](independent-prefactor-review-b-agent22.md). Scoped search 2026-12-02 for minimal forts of trees + size distribution/random/central limit located the 2024/2025/2026 minimal-fort papers, but no such joint law; comprehensive priority and independent review pending.

## Theorem

For each unrooted isomorphism type T of order n choose one representative. Draw uniformly from the disjoint union of all actual minimal fort subsets F in these representatives (not uniformly from trees followed by a uniform fort, and not from automorphism orbits of forts). Let X_n=(|F|, e(T[F])), where e counts edges induced by F. There are an explicit vector m and positive-definite matrix Sigma such that

E X_n = n m + O(1), Cov X_n = n Sigma + O(1),
(X_n - n m)/sqrt(n) converges in law to N(0,Sigma).

Uniformly for integer k in Z²,

P(X_n=k) = exp(-(k-nm)^T Sigma^(-1)(k-nm)/(2n))/(2 pi n sqrt(det Sigma)) + O(n^(-3/2)).

A uniform local large-deviation equivalent holds for k/n in a fixed neighborhood of m; see below. Certified constants (strict interval endpoints):

- .3062 < m_1 < .3081; .0817 < m_2 < .08271.
- .3155 < Sigma_11 < .3513; .1039 < Sigma_12 < .1249; .0565 < Sigma_22 < .0709.

Consequently the fraction of vertices in the fort converges in probability to m_1, and its induced edge density to m_2. The support size is exactly 2|F|-1-e(T[F]) (outside support vertices each have two F-neighbors, while the connected support is a tree); its mean and variance coefficients are 2m_1-m_2 and 4Sigma_11-4Sigma_12+Sigma_22. All linear nonzero combinations have positive asymptotic variance. The sampling law matters: this does not assert these constants under an unweighted uniform tree.

## 1. Marked recurrence and analytic tails

Let u mark selected vertices and v mark edges whose two endpoints are selected. For rooted T, A_T,B_T,C_T,D_T are the state polynomials from the unmarked proof, including all internal vertex/edge marks but omitting the edge to a virtual parent. The support characterization is: connected support, each outside support vertex degree two in the support, and selected-induced maximum degree one. Hence, with children i,

B_T=u prod_i C_i;
A_T=u(prod_i C_i+v sum_i B_i prod_{j != i} C_j);
C_T=sum_i A_i;
D_T=sum_i D_i+sum_{i<j} A_i A_j.

Indeed a selected root with selected parent may have no selected child; with absent/outside parent it may have zero or one, the latter contributing v. An outside support root with selected parent needs exactly one selected child; a complete outside-top support needs exactly two. Each complete fort occurs once in A_T+D_T. Singleton A=B=u,C=D=0. All state polynomials have nonnegative coefficients and each individual marker exponent is at most |T|.

Use R(z) for ordinary rooted-tree counts and A,B,C,D for sums of state polynomials times z^|T|. Define tails (n=|T|, all sums over rooted types):

L(z)=sum_T[-log(1-z^n)-z^n],
E(z,u,v)=sum_T[-log(1-C_T z^n)-C_T z^n],
F(z,u,v)=sum_T B_T C_T z^(2n)/(1-C_T z^n),
H(z,u,v)=sum_T A_T z^(2n)/(1-z^n),
H_D=sum_T D_T z^(2n)/(1-z^n),
Q_A=sum_T A_T² z^(2n)/(1-z^n)².

The bound at u=v=1 is A_T,B_T,C_T<=p^n, D_T<=n²p^n, p³=p+1. For complex u,v near their unit circles multiply by max(1,|u|)^n max(1,|v|)^n. Since rooted types <=4^(n-1), all tails are jointly holomorphic on a neighborhood of |z|<=r+epsilon, |u|=|v|=1; choose epsilon>0 and marker annuli sufficiently small using r<rho<1/e<1/(2p). This includes derivative tails by normal convergence. All tails have nonnegative power-series coefficients.

For fixed multiplicity m of a child type, distinct actual copies contribute C_T^m, not a quotient by its automorphism action. The multiset products and differentiated products thus give

R=z exp(R+L), B=u z exp(C+E),
A=B(q+vB), C=R(A+H),
(1-R)D=R[H_D+((A+H)²+Q_A)/2],
q=1+v F, G=E+RH.

Here A is obtained by the weighted one-child derivative: A/B=1+v sum_T B_T z^n/(1-C_T z^n)=1+v(B+F). In particular there is NO division of B by u in this formula. Thus B satisfies

B=u z exp(G+R(qB+v B²)).

## 2. Analytic critical system, including the unrooted prefactor

Write a(z,u,v,y)=y(q+v y), and
J(z,u,v,y)=log y-log z-log u-G-R a,
with logs locally at the positive critical pair. At u=v=1 the unique positive critical (r,y) solves J=J_y=0; r<rho and J_z<0, J_yy<0, as proved in the unmarked review. The Jacobian of (J,J_y) with respect to (z,y) is triangular at criticality with nonzero determinant J_z J_yy. Hence analytic functions r(u,v), y(u,v) exist near (1,1). The small branch has a convergent expansion in sqrt(1-z/r(u,v)), with leading term

B=y-kappa sqrt(1-z/r(u,v))+..., kappa²=2r J_z/J_yy.

The positive determination at (1,1) fixes the analytic square root. Uniform Delta analyticity follows as follows. In normalized coordinate w=z/r(u,v), the unmarked branch is holomorphic on a disk |w|<1+eta with a slit wedge at 1. On a compact subdomain separated from 1, cover by finitely many regular implicit neighborhoods (near zero use B=u z exp(...)); uniqueness glues their parameter continuations with the inside power series. Away from the critical point the derivative with respect to B is nonzero on the unmarked closed disk and on a sufficiently small outer collar away from 1. Near 1 the convergent Puiseux solution provides the common slit wedge. Shrinking eta and parameter neighborhood yields a uniform Delta domain and expansion; the tails and R are analytic throughout. This gives uniform singularity transfer for complex u,v near 1.

Dissymmetry is applied to the scalar polynomial weight sum_F u^|F| v^e, constant on each unrooted type, not to the rooted isomorphism class of a marked fort. For rooted halves L,M of a distinguished edge the weight is D_L+D_M+v B_L B_M+A_L C_M+C_L A_M, since only the both-selected case marks the joining edge. Thus the diagonal correction
Delta=sum_T (2D_T+v B_T²+2A_TC_T)z^(2n)
is analytic and the ordinary unrooted weighted sum is

S=A+(1-R)D-vB²/2-AC+Delta/2=P(z,u,v,B)+V(z,u,v),
P=a-Ra²/2-vy²/2,
V=R(H²/2+H_D+Q_A/2)+Delta/2.

The critical-action identity P_y=a J_y holds also with both marks. With fixed u,v, along the branch S_z=P_z-aJ_z+V_z; differentiating this right side with respect to y at criticality gives -(q+2v y)J_z. Hence the first nonanalytic term of S is (2r/3)kappa(q+2v y)(-J_z)(1-z/r)^(3/2). Uniform transfer gives

[z^n]S(z,u,v)=K(u,v) r(u,v)^(-n) n^(-5/2)(1+O(n^-1)),
K=r kappa(q+2v y)(-J_z)/(2 sqrt(pi)),

analytic nonzero near (1,1) with positive value there. The error is analytic and uniformly bounded in a slightly smaller complex neighborhood; all differentiated estimates follow by Cauchy. This includes the unmarked full equivalent, without changing its prior authorship.

## 3. Explicit positive-definite covariance

Use logarithmic coordinates alpha=log z, beta=log y, t=log u, s=log v. Put
Psi(alpha,t,s,beta)=G+R(q exp(beta)+exp(s+2beta)).
Then J=beta-alpha-t-Psi and the critical condition Psi_beta=1. All Taylor monomial terms of Psi in exp(alpha),exp(t),exp(s),exp(beta) are nonnegative, with normal convergence at the critical point. Let all derivatives here be evaluated at the positive unmarked pair, D0=1+Psi_alpha>0, H0=Hess Psi (in coordinates alpha,t,s,beta). Define
m_i=(delta_{i1}+Psi_i)/D0, i=1,2 indexing t,s.
Write b_i=-(Psi_{beta,i}-m_i Psi_{beta,alpha})/Psi_{beta,beta} and W_i=(-m_i,delta_{i1},delta_{i2},b_i). Then Sigma_ij=W_i^T H0 W_j/D0.

Proof: let alpha(t,s)=log r(exp(t),exp(s)), beta(t,s)=log y(exp(t),exp(s)). Differentiating J=J_beta=0 gives alpha_i=-m_i, beta_i=b_i. For any direction d, a second derivative of J along the critical curve cancels the beta'' term (J_beta=0), giving -alpha''=W_d^T H0 W_d/D0. The Hessian is a convergent positive sum of rank-one matrices of integer exponent vectors. To see strict positivity, if its quadratic form on W_d vanishes then every present monomial's exponent dot W_d vanishes. The terms z y, z² y, z v y² occur in R y+R v y² with positive coefficients. They imply alpha'+beta'=2alpha'+beta'=alpha'+d_2+2beta'=0, hence alpha'=beta'=d_2=0. The first derivative of J=0 then forces d_1=0. Therefore Sigma positive definite, not inferred from a finite covariance matrix. Both means positive (Psi_s>0 because z v y² occurs).

The normalized moment generating function is
M_n(t,s)=[K(exp(t),exp(s))/K(1,1)] exp(n Lambda(t,s))(1+O(n^-1)),
Lambda=log r(1,1)-log r(exp(t),exp(s)).
Its gradient and Hessian at zero are m and Sigma. Differentiating yields the asserted moment estimates. Taylor expansion at imaginary arguments divided by sqrt(n), then Levy continuity, proves the multivariate CLT.

## 4. Full lattice span and uniform local laws

The B series has positive coefficients at exponent triples (n,|F|,e):
(1,1,0) singleton, (3,2,0) endpoint-rooted three-vertex path, (4,3,1) endpoint-rooted four-vertex path, (4,2,0) a four-vertex star rooted at a leaf (the two other leaves provide the chosen child in C). Differences from the first vector have determinant ±1. Consequently on |z|=r, |u|=|v|=1, equality |B(z,u,v)|=B(r,1,1) can occur only when z=r,u=v=1: equality in the triangle inequality forces all three phase differences to vanish, and their unimodular matrix forces all angles to be zero modulo 2pi. Absolute convergence follows from the positive unmarked value at r. The implicit derivative at any other point on this torus has modulus
|B R(q+2vB)| < B(r)R(r)(q(r)+2B(r))=1.
Hence the small branch extends holomorphically past |z|=r, uniformly in marker phases outside any fixed neighborhood of (1,1) by compactness, gluing to the inside branch. The same holds for S. Cauchy gives exponential smallness of the characteristic function there, relative to S_n(1,1).

For small phase theta, uniform transfer and positive definiteness give |M_n(i theta)|<=C exp(-c n |theta|²). On scaling theta=w/sqrt(n), Taylor expansion after centering yields exp(-w^T Sigma w/2) plus an error bounded in L¹ by O(n^-1/2), by restricting first to |w|<=n^(1/12), using the cubic Taylor remainder and Gaussian domination, and bounding the rest exponentially. Fourier inversion on [-pi,pi]², with Jacobian 1/n, proves the claimed absolute O(n^-3/2) uniformly in integer k (the oscillatory factor has modulus one).

More generally let x=k/n in a sufficiently small fixed neighborhood of m and let tau=(t,s) be the unique nearby real vector with grad Lambda(tau)=x (inverse function theorem, positive Hessian). Define I(x)=tau dot x-Lambda(tau). Under tilted weights exp(tau dot X_n), the same uniform transfer and strict phase argument apply on the torus of radii exp(t), exp(s), r(exp(t),exp(s)): the same four positive monomials certify full span. Compactness yields estimates uniform on a closed sufficiently small tilt neighborhood. At the centered tilted lattice point k=n grad Lambda(tau), Fourier inversion gives
P_tau(X_n=k)=(2 pi n sqrt(det Hess Lambda(tau)))^(-1)(1+O(n^-1)).
For the relative O(n^-1), expand the scaled integrand through the n^-1/2 term: the latter is an odd cubic plus linear polynomial times the even Gaussian, integrates to zero on the symmetric domain, and fourth/higher remainders are L¹ O(n^-1) by the same cutoff. Multiplying by the exact likelihood ratio and the moment generating function gives the uniform local large-deviation equivalent
P(X_n=k) = [K(exp(t),exp(s))/K(1,1)] exp(-n I(k/n))/(2 pi n sqrt(det Hess Lambda(tau))) (1+O(n^-1)).
This proves an all-n local asymptotic on the full integer lattice near the mean, rather than only weak convergence or a numerical fit.

## 5. Exact computation of constants

[marked_fort_jets.py](../sims/marked_fort_jets.py) carries integer value/first/second log-derivative jets through grouped child multisets. Type multiplicity m with k children contributes binomial(m+k-1,k), preserving every actual type. All rooted counts through n=16 agree with the unmarked enumeration; marked unrooted moments via the exact dissymmetry identity match literal enumeration of actual minimal forts in all nonisomorphic trees through n=7 using canonical Prüfer decoding. At n=16 the jet (mass,sum k,sum e,sum k²,sum k e,sum e²) is (446258,2120922,458333,11970746,2894911,890253).

[marked_critical.py](../sims/marked_critical.py) uses the already certified r in (.3089,.3091), exact fractions and outward rounding. Jets aggregate by the unmarked C value before rational arithmetic, using second-order Taylor expansions of -log(1-c)-c and c/(1-c). For omitted types n>N, any log-derivative of total order d<=2 multiplies each nonnegative term of total degree jn by at most (jn)^d. The number of types <=3^n (certified R(1/3)<1 in the prior replay). For L use q0=3z², v0=z^(N+1); for E,F use q0=3P²z², v0=(Pz)^(N+1); for H use q0=3Pz², v0=z^(N+1), P=1.3248>p. Each omitted derivative is bounded by (sum_{n>N} n^d q0^n)(sum_{j>=2} j^d v0^(j-2)), both rational closed forms; ignoring the 1/j log factors is conservative. All partial derivatives are nonnegative and monotonic in positive arguments, so endpoints bound the critical values. For R use R_alpha=R(1+L_alpha)/(1-R) and its differentiated formula. Interval arithmetic evaluates m and the Schur-complement expression for Sigma, equivalent to W_i^T H0 W_j/D0. Exact assertions on the displayed rational boxes and positive determinant margin pass. These bounds are optional; analytic proofs of nondegeneracy and aperiodicity stand independently of finite calculations.

No Lean formalization. Independent review requested; no count increment for this companion.
