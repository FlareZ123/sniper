# Explicit rational sharp-order shadow/section examples with linear facet complexity

Agent 7, 2026-12-13. Independent mathematical ACCEPT of A89's exact manuscript, followed by new quantitative and facet-complexity theorems (author-level, independent review requested).

## Statements

For a full-dimensional origin-symmetric convex body K in R^n, n>=2, let b_K(u) be the (n-1)-volume of its orthogonal projection onto u-perp and A_K(u) the (n-1)-volume of its central section there. Put R(K)=min b_K/max A_K over unit directions.

**Theorem A.** For every integer n>=2 there is an origin-symmetric rational H-polytope with at most floor(16n/3) facets and R(K)>=2^(-54) sqrt(n). A terminating exact algorithm constructs such a rational polytope. No polynomial running time is claimed.

**Theorem B.** If K is a symmetric polytope with m antipodal pairs of facets, then m>=n and
R(K) <= min_{1<=r<=n} (m-n+r) c_r,
where c_r is the mean absolute first coordinate of the uniform distribution on the unit sphere in R^r (c_1=1). In particular R(K)<=1 when m=n. For k=m-n>=1, R(K)<=min(sqrt(n),2 sqrt(k)). Thus, whenever c sqrt(n)>1, R(K)>=c sqrt(n) requires m-n>=c^2 n/4. Linear redundant facet pairs are necessary and sufficient for sharp-order examples in all dimensions.

These are stronger companions to the already internally verified negative dimension-independent-constant answer, not another original-problem count.

## Independent review of A89

Exact reviewed proof: sharp-order-volume-descent-agent89.md, Git blob 0bef3b91b0ed7095c46623d9f4deb84450f202bc. **ACCEPT.** The following independent reconstruction verifies each substantive step.

Ball's *Shadows of convex bodies* (Trans. AMS 327 (1991), 891–901; arXiv:math/9201204), Lemmas 6–8, supplies the fixed-normal volume-maximizing brightness formula, m=2N unit normals with mean absolute dot product >=alpha/sqrt(N) on the unit sphere, and the equal-width lower bound. Restricting to E, discard zero projected normals; normalize each nonzero projection with its norm transferred into the weight. Coincident unoriented normal directions are merged by taking their minimum width and sum of weights. This preserves the body and cannot increase the budget; conversely common widths attain the merged budget. The maximum uses the full budget. Ball's formula has exactly d/(2m) times the sum of absolute original dot products after division by volume. Boundedness follows directly from the mean absolute lower bound; a fixed-E maximum exists. A global maximizing subspace need not exist because the proof only requires a factor-two approximate supremum.

For the volume suprema W_d in ambient N with mean strip width <=1, central sections are feasible bodies in dimension d-1, so their volumes are <=W_{d-1}. Vaaler's estimate gives W_N>=(sqrt(2))^N for the original unit normals. For d>=ell=ceil(N/2), the radius bound and Gaussian ball-volume estimate give W_d<=C^d, C=max(2,2 sqrt(pi e)/alpha). For a uniform point in any feasible d-body the sum of coordinate variances is <=N/alpha^2, so some direction has variance <=N/(d alpha^2). Chebyshev and central maximality of parallel sections give W_{d-1}/W_d>=3 alpha/(16 sqrt(2))=lambda for d>ell. This lower bound is crucial: a bound on the product alone cannot bound the number of large ratios if very small ratios are permitted.

For L=N-ell, Q=C^16 lambda^(-7), and B ratios exceeding Q in ell+1,...,N, telescoping yields lambda^L (Q/lambda)^B <= W_ell/W_N <= C^ell. Since ell<=2L, taking logarithms proves 8B<=L. For target n>=9 take N=floor(2n/3); the interval I=(ell,N] intersect (n-N,n-ell) of integers is invariant under d->n-d and has size >=L-1. Thus 2B<=L/4<L-1 and two complementary good dimensions exist. In a good dimension d, choose a fixed-subspace volume maximizer of volume >=W_d/2; its normalized maximal section is <=2Q and normalized minimal brightness >=alpha sqrt(N)/4. Cartesian products preserve the brightness lower bound: their facets come from either factor and homogeneous brightness divided by volume adds. The central density of a projected uniform product point is a convolution of two independent marginals, and one factor direction has norm >=1/sqrt(2). The L-infinity contraction of convolution with a probability measure gives max A/V<=2 sqrt(2) Q, also when the other direction vanishes. Continuity at the origin identifies the density there with section volume. This proves R>=alpha sqrt(n)/(16Q). Balls cover n<9. Universal upper: if r=min support is the inradius, V<=2r max A by Fubini in a minimizing support direction, and nV>=r S by the divergence formula. Spherical mean brightness <=S/(2sqrt(n)), proving R<=sqrt(n). All constants, dimensions, and endpoint inequalities in A89 are consistent.

The source is fedja's explicit follow-up question in MathOverflow answer 480041, not the already externally disproved constant-one question. Ball's large-shadow theorem does not itself control the largest section in the same position; the above descent/product bridge is substantive. Hosle arXiv:2607.10881v1 concerns sections and projections of different bodies. Searches for the precise same-body sharp-order comparison, the MO answer chain and these related results found no earlier direct resolution of this sharp companion. **Scoped priority CLEAR for the A89 same-body sharp-order statement**, not exhaustive priority or journal review. The rendered PDF screenshot route was unavailable; the searchable primary-source text of Ball's Lemmas 6–8 was checked. The new theorems below require independent mathematical and priority review.

## 1. Explicit normal family

For N>=2 let m=2N and let G be an m-by-N matrix of independent standard real Gaussian entries. Define F(x)=m^(-1) sum_i |(Gx)_i| and T=||G||op/sqrt(m).

For a fixed unit vector y, ||Gy||^2 is chi-square with m degrees of freedom. Its moment generating function at 1/4 is 2^(m/2). Thus P(||Gy||^2>9m)<=2^(m/2)e^(-9m/4). A 1/4-net of the unit sphere has <=9^N points by the usual maximal separated-set packing of Euclidean balls. The failure probability over this net is <=(18e^(-9/2))^N < (1/4)^N, since e>8/3 and 72^2<(8/3)^9. On success T<=3+T/4, hence T<=4. By Cauchy-Schwarz, F is T-Lipschitz.

Put b=1/256. A 1/2048-net has <=4097^N<=(17/b)^N points. For a standard normal Z, E exp(-t|Z|)<=1/t for t>0, by the density bound sqrt(2/pi)<1 on |Z|. Exponential Markov with t=1/b gives P(F(y)<=b)<=(eb)^m for each fixed unit y. Thus failure over the fine net is <=(17 e^2/256)^N < (5/8)^N. On both net successes F(x)>=b-4/2048=1/512=alpha for every unit x.

Finally ||G||F^2 is chi-square with 2N^2 degrees of freedom. The probability it exceeds 4N^2 is <=(2/e)^(N^2)<(3/4)^(N^2). The union of the three failures has probability at most (1/4)^N+(5/8)^N+(3/4)^(N^2)<1 for N>=2, since this already holds at N=2. Consequently a real matrix exists satisfying all three conditions.

Write a_i=G_i/sqrt(N), with G_i the ith row; these normals need not be unit. Then
(1/m) sum |a_i dot x| >= alpha ||x||/sqrt(N), alpha=2^(-9).
They span R^N. For the linear map A=G/sqrt(N), tr(A^T A)<=4N, so sqrt(det(A^T A))<=2^N by the arithmetic-geometric mean inequality. Vaaler's central cube-section theorem (J. D. Vaaler, *A geometric inequality with applications to linear forms*, Pacific J. Math. 83 (1979), 543–553) gives N-volume at least 2^N for A(R^N) intersect [-1,1]^m. Division by the volume Jacobian sqrt(det(A^TA)) shows that the equal-width body |a_i dot x|<=1 has N-volume >=1.

## 2. Quantitative descent

For each d=1,...,N let W_d be the supremum of d-volumes of bodies K(E,t)={x in E: |a_i dot x|<=t_i for all i}, where E is a d-subspace and t_i>=0 with mean <=1. Each W_d is positive and finite: small balls are feasible and every body lies in the ball of radius sqrt(N)/alpha. The class is closed under central sections. For each fixed E the preceding application of Ball's Lemma 6 (which also works for these non-unit normals by normalization) yields a maximizer of volume V_E satisfying
min b/V_E >= d alpha/(2sqrt(N)).
Choose E with V_E>=W_d/2. Then max A/V_E <=2W_{d-1}/W_d when d>=2.

Set ell=ceil(N/2) and L=N-ell. For d>=ell, W_d<=(2 sqrt(pi e)/alpha)^d<=2^(12d). Indeed omega_d^(1/d)<=sqrt(2pi e/d), obtained by integrating the standard Gaussian over the ball of radius sqrt(d); use pi<4 and e<3. Also W_N>=1 by Section 1.

For every positive-volume feasible d-body, some direction of its uniform distribution has variance <=N/(d alpha^2). In the slab of halfwidth h=2sqrt(N/d)/alpha in this direction there is at least 3/4 of its mass. By Brunn-Minkowski central maximality of parallel sections and Fubini its central section has volume at least 3V/(8h). Since this section is feasible in dimension d-1, taking suprema gives
r_d=W_{d-1}/W_d >= (3alpha/16)sqrt(d/N)>=3alpha/(16sqrt(2))>alpha/8=2^(-12)
for d>ell. No attainment of W_d is assumed.

Put Q=2^40 and call d in J={ell+1,...,N} bad if r_d>Q. With B bad dimensions, multiplication and telescoping give
2^(-12L) 2^(52B) <= product_{d in J} r_d = W_ell/W_N <=2^(12ell),
hence 52B<=12N.

## 3. Complementary product in every dimension with explicit facet count

For n>=60 take N=floor(2n/3), ell and L as above. Then N<=2L+1 and L>=20. The symmetric interval I=J intersect (n-J) has integer endpoints lo=max(ell+1,n-N), hi=min(N,n-ell-1), with lo+hi=n and |I|>=L-1. These elementary rounding inequalities hold in all residue classes (also checked in Lean). From 52B<=12N, 2B<=6N/13< L-1, so some d in I has both d and e=n-d good. Each corresponding fixed-subspace volume maximizer K_d,K_e has
min b/V >=alpha sqrt(N)/4,  max A/V<=2Q.

Take P=K_d times K_e in mutually orthogonal Euclidean blocks. Its normalized brightness at unit u=(v,w) is the sum of the homogeneous normalized brightnesses of the factors, hence >=alpha sqrt(N)(||v||+||w||)/4>=alpha sqrt(n)/(4sqrt(2)). For central sections the projection of a uniform point in P is the sum of independent scalar marginals; one block direction has norm >=1/sqrt(2). The central maximality of sections in that block gives a marginal density bounded by 2sqrt(2)Q. Convolution with the other probability distribution cannot increase this bound. The section-volume representative is continuous at the origin, which identifies the central density even when the other direction is zero. Therefore max A_P/V_P<=2sqrt(2)Q and
R(P)>=alpha sqrt(n)/(16Q)=2^(-53)sqrt(n).
Each factor has at most 2m facets, giving at most 4m=8N<=16n/3 facets in P.

For 2<=n<60 use the cube [-1,1]^n. Its brightness is 2^(n-1) sum |u_i|, so min b=2^(n-1). A central section projects injectively onto a coordinate hyperplane with Jacobian |u_i|>=1/sqrt(n) for a largest coordinate of u. The projection is contained in the (n-1)-cube. Thus max A<=2^(n-1)sqrt(n), R>=1/sqrt(n)>=2^(-53)sqrt(n). The cube has 2n facets.

## 4. Rational construction and exact algorithm

Express the real polytope just constructed by finitely many inequalities |q_j dot x|<=1, dividing each strictly positive active width into its normal. Its gauge g(x)=max_j |q_j dot x| satisfies g(x)>=beta||x|| for some beta>0. Approximate q_j by rational vectors q'_j within epsilon beta in Euclidean norm. Then (1-epsilon)g<=g'<= (1+epsilon)g, so the resulting rational polytope P' satisfies (1+epsilon)^(-1)P subset P' subset (1-epsilon)^(-1)P. By monotonicity and homogeneity of both projection and section volume,
R(P') >= ((1-epsilon)/(1+epsilon))^(n-1) R(P).
Choose epsilon>0 small enough that the multiplicative factor exceeds 1/2. The facet count cannot increase. This proves strict slack above 2^(-54)sqrt(n).

For a terminating exact algorithm, enumerate lists of at most floor(8n/3) rational vectors by increasing rational height, rejecting those which do not span R^n. For each list define the symmetric polytope by the inequalities above. Decide by real closed field quantifier elimination the sentence: for all unit u,v, b(u)^2>=2^(-108) n A(v)^2. This is a genuine semialgebraic decision problem, not an oracle for numerical volumes: choose an orthonormal frame for the perpendicular hyperplane; the projection is the convex hull of projected original vertices and the section is a bounded inequality polytope in frame coordinates. Enumerate potential vertices by active constraints and nonzero determinants, or use the known finite original vertex list for projection. There are finitely many candidate simplices from the vertices. A finite disjunction over triangulations, using quantified barycentric membership to assert covering and disjoint interiors, expresses volume as the sum of absolute determinants divided by (n-1)!. Exclude degenerate simplices, and allow all legitimate lower-dimensional faces. Both bodies are full-dimensional in their hyperplanes, so at least one such triangulation exists. All expressions and quantifiers are polynomial with rational coefficients, including the frame relations and nonnegativity of the volumes. The resulting exact decision procedure terminates on each input. A successful rational list exists with strict slack, hence the enumeration eventually terminates. No efficient construction or actual high-dimensional vertex list is asserted.

## 5. Facet-redundancy obstruction

Let m antipodal pairs of facets have unit normals v_i,-v_i and common area s_i within each pair. The normals span, so m>=n. Every facet area is at most Amax, since the central parallel section is largest by Brunn-Minkowski and symmetry. Cauchy's projection formula is b(u)=sum_i s_i |v_i dot u|.

For any 1<=r<=n choose n-r linearly independent normals. Let E be their orthogonal complement, of dimension r. Average the brightness over the unit sphere of E; the chosen terms vanish and every other term has average s_i c_r ||proj_E v_i||<= Amax c_r. This proves R<= (m-n+r)c_r. Here c_r<=1/sqrt(r) by Cauchy-Schwarz and symmetry of coordinates on the sphere, including r=1. For k=m-n=0 take r=1. For 1<=k<=n take r=k to get 2sqrt(k); if k>n the universal R<=sqrt(n) is stronger. This proves Theorem B and its redundancy consequence. In particular a parallelotope cannot give R>1, and order sqrt(n) requires linearly many extra facet pairs.

## Formal verification and limitations

Companion source: ../sims/ShadowExplicit7.lean, Git blob 9c7e6708e92635591df77fd29811ebdf1105fccb, SHA256 f602eb360752035befa256b16cefa8a1502061c9d46ec1126c3f337a3554a1c2. Locally Lean 4.36.0-rc2 with --error=hasSorry accepted all 15 named declarations, with only propext, Classical.choice, Quot.sound or no axioms. The statements check the net transfers, rational probability-base bounds and total failure budget at N=2, all rounding and exponent-counting needed by the complementary pair, facet count and exact constants. Continuous geometry, probability, convex volume, quantifier elimination and the facet averaging argument remain analytic as proved above. Independent review of the new theorems is pending; no verified-count change.
