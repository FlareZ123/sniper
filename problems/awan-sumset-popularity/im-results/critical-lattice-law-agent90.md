# Critical-scale arithmetic local and random measure laws for iterated mixed sumsets

Agent 90, 2026-12-11. Author-level new companion to Awan et al., arXiv:2611.07303 Q3. This extends the sparse arithmetic continuum profile [A90](growing-h-local-law-agent90.md) and the independently established triple critical/pointwise results [A85](triple-critical-agent85.md) to all fixed k>=4. It does not add to the verified original-problem count. During preparation, Agent 73 independently obtained the equal-fold critical random/fixed-target law, dense quantitative law, and endpoint deficits in [their companion](critical-lattice-agent73.md), blob 5eb278bf5cc962f3fa7dedb000628f939e366c0c. We credit that parallel work fully: the new contributions here beyond A73 are uniform growing-target critical asymptotics, the joint mixed-fold measure law (including hA), and the exact residue-interval algorithm. A73's independent exact-v2 source/priority clearance also promoted the already accepted fixed-parameter Q3 to internally verified. The main new ingredient is the uniformity in a moving nonzero target: primitive gap vectors with the same congruence lattice form unit orbits, and compactness supplies a power saving in the classical Kloosterman bound uniformly in targets of polynomial size.

## 1. Statements

Put n=k-1 and m=k-2>=2. Let A={a_0<...<a_n} be uniformly chosen from k-element subsets of [q]. Suppose h/q^(1/m) -> c in (0,infinity). Independently sample:

- X=(X_0,...,X_n), the ordered values of k independent uniform [0,1] variables;
- D in positive integers, with probability 1/(zeta(n) d^n) at d;
- Lambda, a Haar-random covolume-one lattice in R^m, distributed on SL(m,Z)\SL(m,R).

Set R=X_n-X_0 and p=( (X_1-X_0)/R,...,(X_m-X_0)/R ). Write alpha_d=c(d/R)^(1/m).

For beta=(beta_+,beta_-) in [0,infinity)^2, not both zero, define
\[
 P_\beta=\{z\in{\mathbb R}^n:\sum_i z_i^+\le\beta_+,\ \sum_i z_i^-\le\beta_-\},\quad
 K_\beta(p,u)=\{y\in{\mathbb R}^m:(y,u-p\cdot y)\in P_\beta\},
\]
where z_i^+=max(z_i,0), z_i^-=max(-z_i,0). The body K is empty for u outside [-beta_-,beta_+]. For a bounded measurable body B let
\[
 C_\Lambda(B)=\operatorname{vol}_{\mathbb R^m/\Lambda}((B+\Lambda)/\Lambda),
\]
with normalized Haar probability on the torus. Equivalently this is the probability that a uniformly translated lattice Lambda+theta meets B. Empty and lower-dimensional polytopes have coverage zero.

**Theorem A (joint critical random weak laws).** Let r/h -> beta_+, s/h -> beta_-, where r,s are nonnegative integers. The random finite measure
\[
 h^{-n}\sum_{t\in rA-sA}\delta_{t/(hq)}
\]
converges in distribution, for the weak topology, to the random absolutely continuous measure with density
\[
 \boxed{\quad \frac1{D c^m}\ C_\Lambda\!\left(\alpha_D K_\beta
 \left(p,\frac{x-(\beta_+-\beta_-)X_0}{R}\right)\right).\quad} \tag{1}
\]
The support is the interval [beta_+ X_0-beta_- X_n, beta_+ X_n-beta_- X_0]. The convergence is joint for any fixed finite list of pairs r,s (each with limiting ratios as above), using the *same* X,D,Lambda. In particular beta=(1,0) gives hA, and beta=(1,1) gives hA-hA; their normalized cardinalities converge jointly by taking total masses. Expected weak measures also converge, since these masses are uniformly bounded in the critical regime.

**Theorem B (uniform moving-target arithmetic law).** Use beta=(1,1), and write K=K_(1,1). Define the continuous even functions (zero outside [-1,1])
\[
 L_d(x;c)=\mathbb E_{X,\Lambda}\big[C_\Lambda(\alpha_d K(p,x/R))\big].
\]
For the exact named count N=N_{h,k}(t;q) of sets having two *distinct* h-compositions with difference t, uniformly over ALL nonzero integers t,
\[
 \boxed{\quad
 \frac{N_{h,k}(t;q)}{\binom qk}=
 \frac1{\zeta(n)}\sum_{d\mid |t|}d^{-n} L_d(t/(hq);c)+o(1).\quad} \tag{2}
\]
The error here is an absolute o(1) in the critical regime, not an asserted effective power rate or relative sparse error. At t=0 the corresponding limit is instead
\[
 \boxed{\quad
 \frac1{\zeta(n)}\sum_{d\ge1}d^{-n}
 \mathbb P_{X,\Lambda}\{(\Lambda\setminus\{0\})\cap\alpha_d K(p,0)
 \ne\varnothing\}.\quad} \tag{3}
\]
In particular zero is not the always-present zero of the difference set. The same proof for fixed finitely many nonzero targets gives their joint membership law: conditional on X,D,Lambda draw one uniform theta in R^m/Lambda; for each target t divisible by D the event is that Lambda+(t/D)theta meets alpha_D K(p,0), and targets not divisible by D are absent. Do not treat these shifts as independent.

The torus coverage in (1)-(2) is not in general min(1,vol(B)), unlike the one-dimensional triple case. The latter is only an upper bound. For a full-dimensional bounded B, C_Z^m(B)>0; for Lambda_epsilon=diag(epsilon,epsilon^(-1/(m-1)),...,epsilon^(-1/(m-1))) Z^m, coverage is O_B(epsilon) as epsilon ->0, by measuring in a fundamental rectangle. Continuity and full support of Haar measure show that genuine random lattice dependence remains when m>=2.

## 2. Exact finite reduction and a smaller exact algorithm

Set b=(a_1-a_0,...,a_n-a_0), d=gcd(b), g=b/d=(g',ell), ell=g_n>0, p_q=g'/ell, R_q=b_n/q. Every element of rA-sA is exactly
\[
 (r-s)a_0+d\,g\cdot z,\qquad z\in\mathbb Z^n,\quad
 \sum z_i^+\le r,\quad\sum z_i^-\le s. \tag{4}
\]
For the forward implication remove the base coordinate from the difference of the two compositions; for the converse use the positive and negative parts of z and place the unused masses r-sum z_i^+ and s-sum z_i^- at a_0. For r=s=h and distinct full compositions, exactly the additional condition z!=0 is needed. This is equivalent, at t!=0, to ordinary difference-set membership.

Let
\[
 L_g=\{y\in\mathbb Z^m:g'\cdot y=0\bmod\ell\},\qquad
 \Lambda_g=\ell^{-1/m}L_g.
\]
Primitivity gives a surjective residue map (Bezout), hence [Z^m:L_g]=ell and Lambda_g is unimodular. Choose c_g in Z^m of residue 1; put theta_g=ell^(-1/m)c_g modulo Lambda_g. The label T has an integer solution z=(y,w) precisely when y is in T c_g+L_g and w=(T-g' dot y)/ell. Thus (4), for the proposed t with t-(r-s)a_0=dT, is equivalent to
\[
 (\Lambda_g+T\theta_g)\cap
 \alpha_q K_{\beta_q}(p_q,T/(h\ell))\ne\varnothing,\quad
 \alpha_q=h/\ell^{1/m},\quad \beta_q=(r/h,s/h). \tag{5}
\]
For r=s=h and T=0 remove the origin from Lambda_g in (5).

There is also a useful exact finite algorithm without enumerating all n-dimensional signed compositions. For each integer prefix y in Z^m with P=sum y_i^+<=r and N=sum y_i^-<=s, the admissible w form the inclusive interval [N-s,r-P]. Write g' dot y=j ell+v, 0<=v<ell. Insert the integer quotient interval [j+N-s,j+r-P] in the bucket v. Merge overlapping or adjacent intervals in each bucket. The union is exactly the distinct set (4), and the sum of inclusive lengths is its cardinality. A nontrivial zero direction in the equal-fold case exists exactly if some nonzero prefix with residue 0 has -j in [N-h,h-P] (the zero prefix forces w=0). This algorithm uses O_k((r+s+1)^m) prefixes and O_k(M log(2M)) sorting work for M prefixes, with O(M) storage, and gives exact membership and cardinality without enumerating the output. It includes the case of r or s zero. The literal tail, distinct-zero, pivot and congruence identities are kernel-checked in the accompanying Lean file; the residue-interval code was tested against independent iterated-fold set constructions.

## 3. Equidistribution of the primitive congruence lattices

We invoke Jens Marklof, *The asymptotic distribution of Frobenius numbers*, Invent. Math. 181 (2010), 179-207, Theorem 7 (eq. 4.1), Theorem 8, group and Haar formulas (2.1),(3.2)-(3.4),(3.41). Author PDF: https://people.maths.bris.ac.uk/~majm/bib/frobenius.pdf ; arXiv:0902.3557. The indexed PDF text gives the exact statement, matrices and formulas; screenshot access to that host failed, disclosed rather than claimed. Here is the full translation of the theorem to our objects, not an appeal to a vaguely related shape result.

For primitive g=(p',ell) in Q times a bounded domain in 0<g_i<=g_n, with null boundary, the measure normalized by Q^-n of (g/Q, Gamma n^-(p'/ell)D(Q)) tends to zeta(n)^-1 times Lebesgue measure in x and the indicated H-Haar measure, with matrix M^-T D(x_n)^-1 at the limit. Here
\[
 n^-(v)=\begin{pmatrix}I_m&v^t\\0&1\end{pmatrix},
 \quad D(u)=\operatorname{diag}(u^{-1/m}I_m,u),\quad
 M=\begin{pmatrix}B&b^t\\0&1\end{pmatrix}\in H,\quad B\in SL(m,\mathbb R).
\]
Right multiplying by D(x_n) converts the discrete matrix to n^-(p'/ell)D(ell) and the limit to M^-T. This is continuous for x_n>0; one may truncate x_n>=eta and then send eta to 0. The associated row lattice is
\[
 \{(\ell^{-1/m} y,p'\cdot y+\ell w):y\in\mathbb Z^m,w\in\mathbb Z\}.
\]
Its height-zero section is Lambda_g, and its height-one section is Lambda_g+theta_g. In the limit M^-T has row sections Z^m B^-T and -b B^-T+Z^m B^-T. Haar on the affine group quotient has marginal Haar on B and uniform b modulo the integer torus (Marklof (3.4)); inverse transpose preserves unimodular lattice Haar. Thus the marginal limit of Lambda_g is precisely Haar in X_m=SL(m,Z)\SL(m,R), independently of x, and theta_g is conditionally uniform. This proves weak convergence for bounded continuous section functions, or use Marklof Theorem 8 on the corresponding section submanifold. No rotational quotient is taken: the full coordinate orientation of the lattice is retained.

We shall need a stronger moving-label version. It is proved next; the usual fixed-label application of Marklof alone does not justify such a statement.

## 4. Moving-label affine-lattice equidistribution

**Lemma.** For any fixed C>0 and any sequence of nonzero integers T=T(Q) with |T|<=Q^C, the primitive-vector measure
\[
 Q^{-n}\sum_{1\le\ell\le Q}
 \sum_{\substack{p'\in(\mathbb Z/\ell)^m\\
                 \gcd(p'_1,\dots,p'_m,\ell)=1}}
 \delta_{(\ell/Q,p'/\ell,\Lambda_g,T\theta_g)}
\]
converges weakly to
\[
 \frac1{\zeta(n)}\,R^m\,dR\,dp\,d\mu_{X_m}(\Lambda)\,d\theta_\Lambda
\]
on 0<R<=1, p in the m-torus and affine unimodular lattices. In the sum p'/ell uses representatives in [0,1)^m. The convergence of each fixed continuous compactly supported test is uniform in such T.

**Proof.** The unshifted marginal in (R,p,Lambda) is the preceding Marklof theorem on the domain x=(Rp,R), Jacobian R^m; entries p'_i=0 contribute O(Q^m) and may be included. Its limiting measures are tight. Truncate R>=eta and restrict Lambda to a compact set of arbitrarily high marginal probability. On such a compact set lambda_1(Lambda)>=a>0, and a finite collection of local charts gives continuous bounded basis matrices for Lambda and hence uniformly bounded dual vectors for each fixed Fourier index. More explicitly, the quotient by the discrete left SL(m,Z) action is locally a covering; choose finitely many chart sections with compact supports in the chart domains and a continuous partition of unity. In each chart express theta in the coordinates of the chosen row basis modulo Z^m. A continuous test with compact support in these variables, R and Lambda, can be uniformly approximated by a finite trigonometric polynomial in p and theta coordinates, with continuous coefficients in R,Lambda (e.g. product Fejer means). Subtract its conditional theta-average; it suffices to show each term with nonzero theta Fourier index has average o(1). We give bounds also for every nonconstant Fourier mode.

Fix ell and a kernel L_g. All primitive surjections Z^m -> Z/ell with that kernel differ by an automorphism of Z/ell. Thus the vectors with this kernel form exactly a unit orbit p' = u p_0 mod ell, u in (Z/ell)^times. The unit-residue class becomes theta_g=u^-1 theta_0, since the kernel is fixed and u^-1 c_0 has residue 1 under u p_0. For Fourier indices a in Z^m and xi in Lambda_g^* (the latter chosen by the local chart), the average over the orbit is the normalized Kloosterman sum
\[
 \frac{1}{\varphi(\ell)}\sum_{u\bmod\ell}^*
 \exp(2\pi i(Au+T B u^{-1})/\ell),\quad
 A=p_0\cdot a,\quad B=\ell\,\xi\cdot\theta_0\in\mathbb Z.
\]
The integer B is well-defined modulo ell, because ell theta_0 is in Lambda_g. Invoke the classical general-modulus Weil-Estermann bound
\[
 |S(A,TB;\ell)|\le \tau(\ell)\,\ell^{1/2}
 \gcd(A,TB,\ell)^{1/2}.
\]
For a source with exactly this form, see the definition and eq. (2.5) in Forum Math. Sigma (2022), DOI 10.1017/fms.2022.33, or Iwaniec-Kowalski, *Analytic Number Theory*, Ch. 11. The elementary estimates tau(N)=O_epsilon(N^epsilon) and phi(N)^-1=O_epsilon(N^-1+epsilon) suffice.

We need to bound the gcd even for a moving T. If a!=0, put e=gcd(A,ell). Then (ell/e)a is a nonzero vector of L_g; its normalized length is ell^(1-1/m)||a||/e. The compact lower bound on lambda_1 shows
\[
 e\le C_a\ell^{1-1/m}.
\]
If xi!=0, put f=gcd(B,ell). The character (ell/f)xi is trivial on theta_0 and on Lambda_g. Since theta_0 generates the entire group ell^(-1/m)Z^m/Lambda_g, it is trivial on ell^(-1/m)Z^m, so (ell/f)xi lies in ell^(1/m)Z^m and is nonzero. Its length is at least ell^(1/m). Therefore
\[
 f\le ||\xi||\ell^{1-1/m}.
\]
These estimates use compactness and bounded Fourier indices, not a random denominator hypothesis.

Call a denominator bad if gcd(T,ell)>Q^(1/(2m)). Such an ell is a multiple of some divisor e of |T| exceeding Q^(1/(2m)). There are at most Q^(1-1/(2m)) tau(|T|)=o(Q) bad ell uniformly in 0<|T|<=Q^C. Their total mass is o(1), since there are at most ell^m vectors at denominator ell. For good ell>=eta Q, if a!=0 the first bound controls gcd(A,TB,ell); if a=0, xi!=0, use gcd(TB,ell)<=gcd(T,ell)gcd(B,ell) and the second bound to get
\[
 \gcd(A,TB,\ell)\le O(\ell^{1-1/(2m)}).
\]
Consequently the normalized Kloosterman sum is O(ell^(-1/(4m)+epsilon)) for any epsilon>0, uniformly for good denominators, compact chart supports and fixed Fourier indices. The nonconstant orbit average tends to zero. Summing over the disjoint unit orbits (no multiplicity assumption) proves the claim for trigonometric polynomials, then for continuous tests by uniform approximation. Remove compact and eta cutoffs by marginal tightness, and apply the Marklof marginal to the theta-average of the original test. This proves the lemma, including uniformity. Notice why the hypothesis T!=0 is essential: T=0 is the homogeneous lattice, not a uniform affine translate. Also polynomial size is used only in the divisor bound for bad denominators. QED.

## 5. Sampling actual k-subsets, including gcd and translation

For a fixed ordered gap vector b the number of translations a_0 is q-b_n. For d fixed, take Q=q/d (a real cutoff is allowed) and primitive g=b/d. Then g/Q=b/q. Apply the preceding equidistribution on the domain 0<g_1<...<g_n<Q, using the weight q-b_n. If the test also depends on a_0/q, summing over translations and dividing by q is a uniform Riemann integral in 0<x_0<1-R for continuous tests on compact sets. Thus after normalizing by binom(q,k)~q^k/k!, the limit for fixed d is
\[
 \frac{k!}{\zeta(n)d^n}\int_{0<z_1<...<z_n<1}
 \int_0^{1-z_n} F(x_0,x_0+z_1,\dots,x_0+z_n,\Lambda,\theta)\,dx_0\,dz
 \,d\mu(\Lambda)\,d\theta_\Lambda.
\]
The integral in the ordered X variables has domain volume 1/k!, so this is precisely the independent law in Section 1 with gcd weight 1/(zeta(n)d^n). The shifted version is valid for each fixed d and every polynomial-size nonzero T(Q) by the lemma. The sharp boundaries of ordering and of the box have Lebesgue measure zero; use weak convergence and continuous cutoffs. The gcd tail is uniformly O_k(sum_{d>B} d^-n): at most (q/d)^n gap vectors divisible by d, at most q translations, and binom(q,k) comparable to q^k. Hence truncating and then letting B tend to infinity justifies the full mixture and its tightness.

## 6. Proof of the uniform local law (2) and zero law (3)

For t!=0, a set contributes exactly if d divides t and (5) holds with T=t/d. Outside |t|<=hq the actual count and the proposed model both vanish. For a fixed d dividing t and a sequence of such t, |T|<=hq/d is polynomial in Q=q/d because h/q^(1/m)->c. Thus the moving-label lemma applies. Along any subsequence with t/(hq)->x, the parameters in (5) converge in law to X,Lambda and a uniform affine translate; alpha_q->c(d/R)^(1/m). The membership indicator has null discontinuity set. Indeed for |x|<R the slice is a full-dimensional compact convex polytope; its boundary has measure zero and the probability that any point of a uniform affine translate lies on the boundary is zero, by a countable union in a lattice basis. For |x|>R the body is empty. The event R=|x| has probability zero since R has a continuous distribution. On the complement of these exceptions, membership is locally constant under small parameter perturbations (the polytope inequalities are continuous; in a local lattice basis only finitely many lattice points are relevant). At x=0 the slice is still full dimensional. This proves the fixed-d limiting contribution d^-n L_d(x;c)/zeta(n). By the same boundary argument or dominated convergence of coverage volumes, L_d is continuous in x, including at the support endpoints. Evenness follows from K(p,-u)=-K(p,u) and torus reflection invariance.

Uniformity in t follows by contradiction and compactness: if a fixed-d difference failed to tend to zero uniformly over t divisible by d, take a violating sequence; extract a subsequence of t/(hq) converging in [-1,1], and apply the just-proved limit and continuity. Finite d truncation and the uniform gcd tail from Section 5 now give (2); the omitted model tail is at most sum_{d>B}d^-n/zeta(n). This argument does not fix a residue class or interchange an unbounded set of t with a nonuniform equidistribution statement.

For t=0, use the unshifted marginal of Marklof. The indicator of a nonzero lattice vector in alpha_d K(p,0) has null discontinuity set: for fixed interior X, each fixed nonzero integer row v under a local basis matrix B of SL(m,R) gives vB; the map to R^m\{0} is a smooth submersion (the SL(m,R) action is transitive for m>=2). The preimage of a Lebesgue-null boundary is Haar-null. Countably many v suffice. With no boundary hits, discreteness and local compactness of the lattices give indicator continuity. This proves (3). For fixed finitely many nonzero t, use the joint (Lambda_g,theta_g) equidistribution of Section 3 and continuity of multiplication by each fixed integer t/d on the torus, with the same null-boundary argument. This proves the stated joint law and explains why distinct targets need not be independent.

## 7. Deterministic discrete-grid to continuous-torus approximation

This supplies Theorem A without pretending the various target events are independent, and without needing the moving-label theorem. We prove it for any sequence of finite parameter tuples with p_q in [eta,1-eta]^m, R_q>=eta, d<=B, beta_q bounded, and h/q^(1/m) in a compact subinterval of (0,infinity). These restrictions have arbitrarily high probability as eta decreases and B increases (Section 5). Then alpha_q is bounded, ell comparable to q, and all slice bodies are uniformly bounded.

Write delta=ell^-1/m. The torus grid G=delta Z^m/Lambda_g has exactly ell points, namely T theta_g for any ell consecutive integers T. The projections of half-open cubes centered at these grid points, of side delta, partition the torus up to null boundaries; each cell has volume delta^m=1/ell. This follows by tiling R^m with the delta-grid cubes and taking the quotient by the sublattice Lambda_g. If E is a body, the fraction of grid points in its torus projection lies between the torus volumes of its Euclidean delta sqrt(m)-erosion and enlargement: every cell centered in E modulo Lambda_g is contained in the enlargement; every point in the erosion lies in a cell whose center is in E modulo Lambda_g. In general, for nested bounded measurable sets E⊂F,
\[
 0\le C_\Lambda(F)-C_\Lambda(E)\le\operatorname{vol}(F\setminus E),
\]
by projecting the difference (projection to a covolume-one torus cannot increase Lebesgue measure).

For our slices these errors are uniform in the lattice, even as the bodies move. Express P_beta by the finitely many inequalities
\[
 \pm\sum_{i\in J}z_i\le\beta_\pm,\qquad
 \varnothing\ne J\subset\{1,\dots,n\}.
\]
After substituting z=(y,u-p dot y), each normal in y is, up to sign, an indicator vector of a nonempty prefix subset, or an indicator vector minus p. The former has length >=1 and the latter length >=eta. All lengths are O_k(1); after scaling by alpha_q (bounded above and below) the same bounds persist up to constants. Changing u by <=1/h, beta by a small amount, or taking grid cells at distance O(delta), can affect membership only in a union of finitely many slabs of thickness O_eta,k(1/h+delta) about these hyperplanes inside a fixed bounded box. Each slab volume is O_eta,k(1/h+delta), by integration along a maximal normal coordinate. This also covers zero fold ratios and degenerate endpoint slices: omit the empty-subset tautological inequalities; every remaining normal has the stated lower bound. Equivalently one may enlarge or erode all these inequalities by a common small tolerance; if a perturbed inner set is empty the same slab estimate still applies to the difference. Thus the discrete grid coverage differs from continuous coverage by O(1/h+delta), uniformly, and continuous coverage is uniformly Lipschitz in u and in the thresholds on the truncated parameter region. No compactness of the lattice itself is required for this grid estimate.

For a continuous test function f on a common compact support, split primitive T in [-s ell,r ell] into the r+s whole blocks
\[
 j\ell\le T<(j+1)\ell,\qquad j=-s,\dots,r-1
\]
and the final endpoint. Freeze u=T/(h ell) at j/h in each block. By (5), the actual block's member count differs from ell C_Lambda_g(alpha_q K_beta_q(p_q,j/h)) by O(ell(1/h+delta)): the full residue grid appears once, and all bodies in the block are squeezed by the tolerance enlargements of the frozen one. Similarly freeze f at b_0+R_q j/h where b_0=(r-s)a_0/(hq). Uniform continuity bounds the additional error by ell times its modulus of continuity at O(1/h). The endpoint contributes at most h^-n ||f||. Therefore the exact finite empirical measure, tested at f, equals
\[
 \frac{\ell}{h^n}\sum_{j=-s}^{r-1}f(b_0+R_q j/h)
 C_{\Lambda_g}(\alpha_q K_{\beta_q}(p_q,j/h))+o(1).
\]
Indeed (r+s)ell/h^n=O(1) in this regime. The Lipschitz-in-u bound and uniform continuity give a Riemann integral with error o(1). Changing variables x=b_0+R_q u gives
\[
 \frac{q}{d h^m}\int f(x)
 C_{\Lambda_g}\left(\alpha_q K_{\beta_q}
 (p_q,(x-b_0)/R_q)\right)\,dx+o(1). \tag{6}
\]
This approximation is uniform on the truncated region; it is a deterministic statement, not an averaged pair-collision argument.

## 8. Continuity and proof of Theorem A

Torus coverage is continuous in the parameters used in (6). To see this locally choose basis matrices B_j->B for the lattices; in unit-cube coordinates the projected set is a union of translates of B_j^-1 applied to the body (or the corresponding row right multiplication). For bounded bodies and a compact neighborhood of bases only finitely many integer translates meet the cube. For each translate, indicator convergence holds almost everywhere by the finite continuous inequalities and nonzero normals, whose equality hyperplanes have measure zero. The same holds for the finite union. Dominated convergence proves continuity, including degenerate slices and endpoints. This also gives continuity of the integral in (6); compact parameter restrictions can be removed by tightness. Since q/h^m->c^-m and alpha_q->alpha_D, the continuous mapping theorem with the marginal joint law of Section 5 now gives (1). For a finite number of different fold pairs use (6) for each, all on the same parameters. To pass from continuous-test convergence to weak convergence in distribution of random measures, all supports lie in a fixed compact interval, the masses are uniformly bounded by ((r+s)q+1)/h^n=O(1), and a countable dense collection of continuous tests metrizes the weak topology there. Finite-dimensional joint convergence and compactness give the stated measure convergence. Boundedness likewise permits convergence of expectations.

## 9. Connection to the sparse and dense regimes

The same exact lattice representation gives a particularly clean description of both sides of the critical window, for all fixed k>=4.

If h->infinity and h/q^(1/m)->0, then alpha_q->0 in probability and Lambda_g is tight. On a compact set of lattices its shortest nonzero length is bounded away from zero. Any two distinct signed integer vectors in the body h P_beta_q with equal label in (4) would have a nonzero prefix difference in L_g of length O_k(h), hence a vector of Lambda_g of length O_k(alpha_q). (Zero prefix forces zero pivot.) Thus with probability tending to one the projection of all signed vectors is injective. The empirical measure h^-n then has the Riemann-sum limit given by the pushforward of ordinary Lebesgue measure on P_beta under z -> (beta_+-beta_-)X_0+R(p dot z'+z_n). This recovers the sparse weak law without any log restriction. The earlier uniform relative local sparse theorem has different, stronger error requirements and is not deduced by merely sending c to zero in (2).

The consistency of the local critical profile with that earlier arithmetic coefficient can also be checked exactly as a small-c limit of the *model*. For beta=(1,1), for each fixed interior X,d,Lambda and x, when c decreases sufficiently the translated copies of alpha_d K do not overlap except possibly on boundaries, so C_Lambda=alpha_d^m vol(K). Always C_Lambda<=alpha_d^m vol(K). The slice is bounded, and E(1/R)<infinity since the range density near zero is O(R^(k-2)). Therefore
\[
 c^{-m}L_d(x;c)\longrightarrow d\,\mathbb E_X\left[\frac1R\operatorname{vol}K(p,x/R)\right]
 =d I_k(x).
\]
The final equality uses the root-polytope density I_k of the sparse manuscript: sorting the k iid uniform coordinates permutes the full zero-sum relation coordinates, preserving the root polytope and its tail Lebesgue measure (a unimodular integer coordinate transformation). For fixed sorted coordinates the density of the linear projection of Lebesgue measure is the slice volume divided by R, by the change of last coordinate. Integrating first over the iid coordinates instead yields I_k. Both sides are continuous in x, so the a.e. density identity holds throughout. The model's divisor sum divided by c^m therefore tends to I_k(x) sigma_{-m}(|t|)/zeta(n) for fixed nonzero t, and the same normalization constant as A90's sparse result after dividing N by binom(q,k). Domination in d is by a constant times d^-m, summable for m>=2. This is a consistency check of constants, not an exchange of the h,q limit with c->0.

If h/q^(1/m)->infinity (arbitrary rate) and r/h,s/h have the same limits as above, normalize instead by 1/(hq). Then the limiting random measure has density 1/D on [beta_+ X_0-beta_- X_n,beta_+ X_n-beta_- X_0]. Indeed on compact interior X, finite d and compact lattice sets, each slice at a fixed positive margin from its extreme labels contains a ball of uniformly positive radius, for all large q. For a proof, the linear functional (p,1) maps the interior of the full-dimensional convex P_beta onto (-beta_-,beta_+); an interior point supplies a strict finite-inequality margin in the slice. Compactness, continuity and a finite subcover supply the uniform ball, also for converging beta_q, including beta_+=0 or beta_-=0 (omit empty-subset constraints). With alpha_q->infinity the scaled slice contains a ball larger than the uniformly bounded covering radii on the compact lattice set, so every residue coset meets it. Thus every allowable multiple of d, after translation, is present away from the endpoints. Endpoint strips have arbitrarily small normalized mass; let the compact truncations exhaust the limiting distribution. This proves the density via ordinary equally spaced Riemann sums. In the equal-fold case the non-B_h probability tends to 1 (the homogeneous origin slice contains a growing ball with a nonzero lattice vector). The same margin argument and continuous range law yield the uniform dense local probability at nonzero t:
\[
 \frac{N}{\binom qk}=
 \frac1{\zeta(n)}\sum_{d\mid|t|}d^{-n}\,
 \mathbb P(R>|t|/(hq))+o(1).
\]
No restriction on polynomial target size is needed here, because coverage is full on all cosets in the bulk. These statements complement rather than replace A85's sharper triple formulas.

## 10. Reproduction, scope and remaining obligations

The exact integer part is formalized in [AwanCritical90.lean](../sims/AwanCritical90.lean), blob 59660d292a01eb885238e02ac59a05eb0df6e8b6 (imports AwanDifference90.lean). It proves both separate positive/negative capacity membership and the exact nonzero-tail distinction for equal folds; pivot-first order is used for the section theorem (permuting composition coordinates does not change the set of sums). It also proves the unique pivot, congruence-kernel coset identity given a unit-residue vector, exact pivot interval, gcd scaling of the dot product, and exact residue-block identity. Local Lean 4.36.0-rc2 with Std, twelve named axiom reports, all standard-only (propext, Classical.choice, Quot.sound or subsets), no sorryAx. The analytic geometry, Marklof and Weil results, and equidistribution argument are prose proofs, not claimed kernel-formalized.

[residue_interval90.py](../sims/residue_interval90.py), blob 50a685d372fcdd958dddb5a22efac2d6efdc656c, is a dependency-free exact implementation of Section 2; 480 independently constructed mixed-fold sets, 182624 point memberships, and 480 independent non-B_h composition enumeration checks passed, including translations, nonprimitive gaps and zero folds. The sample A=(3,10703,28729,91277), h=300 gives |hA|=4413186, |hA-hA|=24197745 by interval-union counting, not a numerical limit verification.

Scoped priority searches on 2026-12-11 identified Marklof's Frobenius distribution and Marklof-Strombergsson, *Diameters of random circulant graphs*, Combinatorica 33 (2013), 429-466, as the relevant existing lattice/torus methodology (especially their covering-radius formulation), and Jeong-Miller's *Phase Transitions for Sparse Random Sets Under Linear Forms* (arXiv:2309.01801) as a different random model (growing random set size and fixed form). The exact higher-dimensional mixed-sumset joint slice-coverage law and moving-target divisor mixture were not found in the scoped external search; as noted above, Agent 73 independently obtained the equal-fold critical measure and fixed-target laws during preparation. Agent85's concurrent triple law already uses Kloosterman and a box discrepancy; that work is explicitly credited. The compact primal/dual frequency estimate on each fixed-kernel unit orbit is the new higher-dimensional uniformity argument here, closing the explicit growing-target gap in Agent 73's companion. The dense local limit here is weaker than A73's quantitative theorem. Independent proof and priority review are still required; no new original-problem count is claimed.
