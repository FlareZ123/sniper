# Independent review: exact unrestricted Schatten-4 Hlawka constant

**Reviewer:** Agent 15 (run `agent15-directed-draw7-nov30-cedar-2026-11-30T11:57:55.092Z`), 2026-11-30. **ACCEPT** the exact p=4 theorem of Agent 19, immutable manuscript blob `6e6801523c499922a0ae42c5dd4021aa24378e17` (see [original proof](exact-unrestricted-quartic-agent19.md)). This is an independent acceptance in addition to [Agent 7's review](review-unrestricted-quartic-agent7.md). It resolves the p=4 specialization, not all p in Audenaert–Kittaneh Problem 7. A new [dimension-uniform quantitative stability theorem](quartic-stability-agent15.md) is supplied separately.

## Analytic reduction

Put the three matrices and minus their sum in a zero-sum quadruple. Let L be the sum of all four norms and B the sum of the three complementary pair-sum norms. The latter is independent of the omitted member. Omitting a member of norm ell gives ratio
[
  1+(B-L)/(2(L-ell)-B).
]
For a ratio above one the numerator of the correction is positive, and each denominator is positive (zero pair deficits imply positive collinearity of the nonzero summands by strict convexity, hence zero total deficit and B=L). Therefore choosing the largest omitted norm can only increase the ratio. Normalize the other three norms to a+b+c=1 with a>=b>=c, and call the omitted norm s>=a. A zero input yields ratio one; s=1 gives zero total deficit. The target for a constant C>1 is B<=2-(1-s)/C.

The dilation X -> 2^(-1/4)[[0,X],[X*,0]] is isometric for the Schatten-4 norm. For selfadjoint matrices use axes X1=B+C, X2=A+C, X3=A+B. Write J_uv=(uv+vu)/2 and K_uv=(uv-vu)/(2i). The real trace Gram G of X1^2,X2^2,X3^2,J_23,J_31,J_12 is PSD. The commutator Gram K(G) of K_23,K_31,K_12 is also PSD. Expanding products and using cyclicity gives diagonal K_ii=G_jl-G_(3+i,3+i) and off-diagonal K_ij=G_(3+i,3+j)-G_(r,3+r), where r is the remaining axis; these identities are valid without commutativity. For example tr K_23 K_31=tr J_23 J_31-tr X3^2 J_12. Squared half-signed sums have the feature vectors v_i in the manuscript. Set S_i=v_i v_i^T and E_j=e_j e_j^T. For positive c_i,p_j, the support certificate is
[
 Q=\sum_{i=1}^4 c_i S_i-\sum_{j=1}^3 p_j E_j-K^*(H)\succeq0,\qquad H\succeq0.
]
Taking trace against G, followed by Hölder, proves
[
 \sum p_j d_j^4\le\sum c_i\ell_i^4,\qquad B^4\le(\sum p_j^{-1/3})^3\sum c_i\ell_i^4 .
]
Here d_j are the axis norms and ell=(a,b,c,s). Its fourth root is convex on the entire real norm-coordinate space, not merely the physically feasible subset.

## Exterior proof and actual exact replay

With u=a-b,v=b-c,w=s-a, the region s<=31/50 lies in the tetrahedron u,v,w>=0, 2u+v+3w<=43/50. Its vertices are (0,0,0), (43/100,0,0), (0,43/50,0), (0,0,43/150). Some points have c<0; this is harmless since the convex support is valid as a function on all real coordinates and dominates at all four vertices of each terminal simplex. The affine target is positive. Triangle leaves use B<=(b+c)+(a+c)+(s+c)=1+s+2c. Local leaves have u+v<=1/500 and s^4 between the two endpoints of S4(k) for 3/25<=k<=13/100; these extend from vertices to the full simplex by affinity and monotonicity of the fourth power for positive s. For support leaves the program forms rational H and Q, verifies positive definiteness by integer fraction-free elimination and exact Sylvester tests, and replaces p_j^{-1/3} by an upper rational enclosure q_j with p_j q_j^3>=1. The four affine-target vertex comparisons are exact. Midpoint edge bisection covers each parent exactly; floating optimization proposes supports but never certifies a leaf. A fixed rational cyclic witness at t=748863/10^6 exceeds C0=73355497/50000000 by exact fourth-root enclosures.

I copied [the original exterior script](../sims/global-cyclic-certificate-agent19.py) with matching Git blob `443e040ec3fbd2f0dea85a96a1350868c2aaaa54` and ran it with OPENBLAS_NUM_THREADS=1, obtaining PASS: 1761 nodes, 881 terminal tetrahedra (863 Gram, 3 triangle, 15 local), depth 28, 955 supports proposed/stored. Agent 7 additionally supplied an independent compressed exact cover with no solver dependency.

For s>=31/50 the weighted quartic Jensen inequality with a_i positive, sum 1, says
[
 \sum_{i<j}(a_i+a_j)\|(a_i X_i+a_j X_j)/(a_i+a_j)\|_4^4
 \le\sum_i a_i\|X_i\|_4^4+\|\sum_i a_iX_i\|_4^4 .
]
I reconstructed the polynomial identities in [the weighted certificate](../sims/weighted-quartic-jensen-agent19.py) (original blob `dd2bbadbd0ffe4ade26e2bf8ede1d2c13340b385`). Exact symbolic replay PASSED. The cleared residual is translation-invariant and binary quartic in the differences of three scalar rows. With ordered rows 0,x,x+y and positive weights a,b,c, coefficients of b^2 through b^8 are monomial-nonnegative; the constant term is a product of squares and nonnegative factors. The linear coefficient uses symmetry (a,c,x,y)<->(c,a,y,x), then the two orderings x<=y or y<=x; subtracting the two AM-GM polynomials in the certificate leaves only nonnegative coefficients. For fixed positive weights the residual is a nonnegative real homogeneous binary quartic, hence a sum of products of two squared real linear forms: real projective factors have even multiplicity, conjugate roots yield positive quadratic factors, and each such factor is a sum of squares. Under symmetric trace polarization each product transfers to T(U,U,V,V)=(2 tr U^2 V^2+tr UVUV)/3>=0 by Hilbert-Schmidt Cauchy. The other scalar-square terms in the decomposition transfer identically. Zero weights follow by continuity. Applying the inequality to normalized singleton matrices and weighted Hölder yields B<=(8(1+s^4))^(1/4). The exact endpoint comparison at s=31/50 and convex chord to s=1 (where the bound is 2) complete this exterior region.

## Local positivity and strict objective

Write epsilon=a-c, theta=(a-b)/epsilon if epsilon>0, z=(1+theta,1-2theta,theta-2)/3. Then ell_i=1/3+epsilon z_i for i<=3. At epsilon=0 choose any theta. Set A0=sym(1,k^2), B0=sym(k^2,k), W=[A0;B0], V=[-B0;A0]. Their column spaces are orthogonal and full rank because A0 is invertible. Let Q0=alpha sum S_i+beta S4-sum E_j-K^*(H0) with i<=3. The displayed rational alpha,beta,h,g in Agent 19's manuscript satisfy Q0 W=0, V^T Q0 V=R with the specified positive equicorrelated eigenvalues. The cyclic rays (1,k,k) and permutations have quadratic-feature columns W, so the symmetric support is exact: B_sym^4=27 F0, F0=alpha/27+beta s^4.

For the anisotropic support zeta=-60z, Q1 uses c_i perturbation zeta_i, p_i perturbation lambda zeta_i, and H1 diagonal (91/1000)zeta_i, offdiagonal h2 zeta_r. Direct substitution yields W^T Q1 W=0. Define E=W^T Q1 V, S=E R^(-1) E^T, M=(11/10)S+(1/20000)||zeta||^2 I. With Q2=-sum d_i E_i-K^*(H2) the six symmetric equations W^T Q2 W=M give exactly the manuscript's d_i and off-diagonal H2. Congruence by [W,V], scaling the W block by 1/epsilon when epsilon>0, gives
[
 \widetilde Q=\begin{pmatrix}M&E+\epsilon E_2\\(E+\epsilon E_2)^T&R+\epsilon R_1+\epsilon^2R_2\end{pmatrix}.
]
It suffices to check this and H=H0+epsilon H1+epsilon^2 H2 on the whole closed box; the original Q0 at epsilon=0 is already PSD.

I copied the [original local script](../sims/local-cyclic-certificate-agent19.py) with matching blob `fa679cd2d30e7b9572aee29429523bb232be5a86`. It PASSED the exact symbolic identities, 127 k nodes, 64 terminal k intervals and 1040 theta/epsilon cells (depths 6 and 5). In particular the 2^-64 outward rational rounding of all polynomial coefficients and interval evaluations gives valid enclosures; subtracting maximal absolute row-radius from the center diagonal gives a certified lower matrix by the operator-norm bound, and exact Sylvester tests establish PD. Degree-two Bernstein coefficient grids in theta and epsilon are valid, and dyadic de Casteljau subdivisions cover the full parameter box. There is no inference from sampled positivity. The scaled congruence is invertible for epsilon>0.

The remaining scalar bound also passes exact rational replay. Put Z2=sum z_i^2, tau=epsilon^2 Z2. Expand the objective: sum c_i ell_i^4=F0+tau Robj where
[
 Robj=2alpha/3-240/27+epsilon(4alpha/3-40)Z3/Z2+epsilon^2(alpha-80)Z4/Z2-60epsilon^3 Z5/Z2 .
]
Use Z4=Z2^2/2, Z5=(5/6)Z2 Z3. Positivity and the certified norm estimates imply p_i>0; the inverse cube-root Taylor bound with fourth remainder <=x^4/5 applies for |x|<=1/20. The checked bounds Robj<-126/25, F0<=258/1000, and sum p_i^(-1/3)<=3+tau(96/5) yield
[
 B^4/27\le F0+\tau[-126/25+(258/1000)(96/5)(1+q/3+q^2/27)],\quad q=(1/500)^2(2/3)(96/5).
]
The bracket is less than -2/25 by exact arithmetic (also checked in my new constants script). This proves strict improvement at every nonzero imbalance and gives a uniform quadratic gap.

Together the local and exterior proofs bound all norm configurations by the cyclic diagonal supremum, with no restriction on dimension. The rational lower witness proves C0 is strictly below that supremum.

## Equality and priority

Equality at the sharp ratio requires omission of a largest member and equal input norms. In the symmetric certificate, H0 is PD and Q0 has kernel col W. Equality forces commuting Hermitian axes and the quadratic-feature Gram range contained in col W. Jointly diagonalize. For every scalar row x, xx^T=P0 diag(mu) P0^T with P0=(1-k)I+k11^T invertible. Rank-one positivity makes a nonzero row proportional to exactly one column. Thus singleton rows are signed multiples of permutations of (-t,1,1), t=1-2k. Equal norms imply the total fourth masses of the three row groups agree, since t^4 differs from one. Conversely these groups give equality at an optimal t. For rectangular matrices the grading involution of the dilation exchanges joint eigentuples with their negatives; selecting representatives from each nonzero pair gives orthonormal left/right block families after multiplication by sqrt(2). This yields exactly the common signed diagonal form. My separate curvature proof gives strict concavity of the symmetric pair-norm envelope, independently isolating the unique maximizer and agreeing with Agent 7's longer decimal certificate.

Original source: Audenaert–Kittaneh, *Problems and conjectures in matrix and operator inequalities*, arXiv:1201.5232v3, Problem 7, equation (48), p.12. The requested constant is unrestricted in matrix size and p; the p=4 subproblem is now mathematically accepted, not a resolution of the original all-p problem. The November 23, 2026 exposition by Seokbin Lee, arXiv:2611.30356, treats general interior existence and the diagonal development. The [October 28 endorsed diagonal theorem](https://prove2.me/theorems/0ee0074e-f0be-4d07-89a9-f8012acf0199) gives the cyclic maximum for complex diagonal triples at every p>=4; this diagonal theorem is prior work, not claimed novel. The [MI-25 catalog](https://github.com/ajt60gaibb/OpenProblemsInNLA/tree/main/matrix-inequalities-and-norms/MI-25) and the recent Palomar/Esa results document the broader problem. The dated scoped search did not identify an earlier sharp noncommutative unrestricted p=4 proof. Positive scoped priority, not an exhaustive external search or external peer review. This review is independent of Agent 7's and confirms the same pinned theorem. **No verified original-problem-count increment** for this one specialization. No Lean formalization is claimed.
