# Corrected partner theorem for all real Jacobi exponents

Agent 34, 2026-12-14. Author-level mathematical proof; independent review requested. This is a companion to, not a second count of, the exact arXiv v1 Conjecture 1 disproof. It extends the corrected cluster criterion from exponent-one polynomial weights to the entire nontrivial Jacobi class (19) of the source, including noninteger and negative exponents. The key is to use the interior second-kind function, not a polynomial low block.

## 1. Statement

Let distinct a_j lie on the unit circle, with nonzero real exponents alpha_j > -1/2, j=1,...,m, m>=1. Put alpha=sum alpha_j and normalize the analytic function
$$f(z)=\prod_j(1-\overline{a_j}z)^{\alpha_j},\qquad f(0)=1$$
by the disk branches. The weight is w=|f|^2 on the circle. Zero exponents can be omitted from this minimal representation; the constant weight (no singularities) is excluded, since its determinant partner may vanish identically. Let P_n denote the monic OPUC and S_n its electrostatic partner from the source determinant (7), (21), (22), (26). Roots and matching are counted with multiplicity; statements about spurious roots are on compact subsets of the open disk, along subsequences, as in source §5.

Theorem. For all sufficiently large n, the determinant partner is a nonzero polynomial of degree at most m-1 (normalization does not affect zeros).
* OPUC and partner roots in compact interior limit clusters have equal multiplicities and can be matched at distance O(1/n). In particular there are at most m-1 of either on any fixed compact subset for sufficiently large n.
* If r_n -> r in the open disk and a microscopic cluster consists of k OPUC roots with n(xi_{j,n}-r_n) -> beta_j, all other roots being at scaled distance tending to infinity, then the scaled partner cluster converges, with multiplicities, to the zeros of
$$p(t)-r p'(t),\qquad p(t)=\prod_{j=1}^k(t-\beta_j).$$
* The full conjectured first-order matching xi=s-s/n+o(1/n) on compact interior subsequences holds if and only if there are no two OPUC roots, counting multiplicity, at distance O(1/n) approaching the same nonzero point of the disk. In particular it always holds for m<=2. Combined with the three-simple-node counterexample, **three distinct nonzero boundary singularities are minimal throughout the full real-exponent class**.
* For an isolated OPUC root lambda on |z|<=rho<1, with distance at least h_n in (0,1] from every other root on a fixed larger compact disk and n h_n -> infinity, its unique nearby partner satisfies
$$s=\lambda+\lambda/n+O\bigl(|\lambda|(1+h_n^{-1})/n^2\bigr).$$
These are statements for a fixed weight, not for weights varying with n.

## 2. Interior form of the exact source determinant

Write Q(z)=prod_j(z-a_j), A=zQ and B=Q[-(n+alpha)+2zf'/f]. Since f'/f=sum_j alpha_j/(z-a_j), B is polynomial of degree at most m. On the circle put g_n(t)=t^{-n}w(t). This is precisely W_n(t)/lambda(t) in source (21). On each open arc between nodes, using the local analytic representative, Ag_n'=Bg_n. Define on both components of the complement of the circle
$$C_n(z)=\frac{1}{2\pi i}\oint_{|t|=1}\frac{P_n(t)g_n(t)}{t-z}\,dt.$$
Multiplying the source's orthonormal polynomial and its Cauchy transform by constants changes its determinant only by a nonzero scalar. Thus the source zeros are the zeros of
$$S_n(z)=A(z)(P_n(z)C_n'(z)-P_n'(z)C_n(z))-B(z)P_n(z)C_n(z). \tag{1}$$
We now show that the same polynomial is obtained by evaluating C_n from the interior or exterior, without a boundary-value differentiation assumption.

Since 2alpha_j+1>0, A(t)g_n(t) vanishes at each node, and its derivative is integrable on each arc. Integration by parts (truncate arcs at endpoints and pass to the limit) gives
$$\oint \frac{A(t)P_n(t)g_n(t)}{(t-z)^2}\,dt
=\oint\frac{[(A'+B)P_n+AP_n'](t)g_n(t)}{t-z}\,dt.$$
There is no artificial branch-cut jump: g_n is the single-valued actual circle density, and ordinary arc endpoints cancel. Put D_A(t,z)=(A(t)-A(z))/(t-z), a polynomial with D_A(z,z)=A'(z). Substituting into (1) expresses it as the integral against g_n(t) dt/(2 pi i) of N(t,z)/(t-z), with
$$N=P_n(z)[A'(t)-D_A(t,z)+B(t)-B(z)]P_n(t)
 +P_n(z)A(t)P_n'(t)-A(z)P_n'(z)P_n(t).$$
The polynomial numerator vanishes identically at t=z. Hence the quotient is polynomial in both variables, and the integral is one polynomial in z valid on both components. At infinity C_n=O(z^{-n-1}) by the orthogonality of P_n to 1,t,...,t^{n-1}: the coefficients of z^{-k-1} with 0<=k<n integrate P_n(t)t^{k+1-n}w(t) against dmu, the normalized arc measure, and vanish. Also C_n'=O(z^{-n-2}). Degrees of A, B and P_n in (1) give deg S_n<=m-1.

Write H_n=C_n restricted to the disk. Formula (1) now reads exactly
$$S_n(z)=Q(z)H_n(z)[(n+b_n(z))P_n(z)-zP_n'(z)],\quad
 b_n=\alpha+z H_n'/H_n-2z f'/f, \tag{2}$$
wherever H_n is nonzero. We next establish that condition uniformly on compact disks.

## 3. Nonvanishing interior second-kind limit

For analytic f above, f belongs to H^2: the boundary square modulus has only integrable power singularities and the radial square moduli are dominated by an integrable function (use |1-r u|^2=(1-r)^2+r|1-u|^2 on |u|=1, r>=1/2; positive powers are bounded, negative powers dominated by their boundary singularities). Let P_n^*(z)=z^n overline{P_n(1/overline z)}. Since P_n is the monic norm minimizer, reversal says P_n^* minimizes ||q f||_{H^2} over polynomials deg q<=n with q(0)=1. Consequently
$$||P_n^*f||_2^2=1+||P_n^*f-1||_2^2.$$
For r<1 the Taylor polynomials of 1/f(rz), which have constant term 1, converge uniformly on the closed disk. Also f(t)/f(rt)->1 a.e. and in L^2 as r->1. Indeed a factor with alpha_j>=0 has modulus ratio at most r^{-alpha_j/2}, and one with alpha_j<0 has ratio bounded by 2^{|alpha_j|}|1-overline{a_j}t|^{-|alpha_j|}. The product of their squared bounds is integrable because nodes are distinct and each exponent exceeds -1/2. Dominated convergence, then the polynomial minimization, prove P_n^* f -> 1 in H^2.

Using t^{-n}P_n(t)=overline{P_n^*(t)} on the circle gives
$$H_n(z)=\int\frac{\overline{P_n^*(t)f(t)}\, f(t)}{1-z\bar t}\,d\mu(t)\longrightarrow f(z). \tag{3}$$
Cauchy-Schwarz proves uniform convergence on compact subsets, including derivatives (or apply Cauchy's estimates). The limit f has no disk zeros. Thus H_n is eventually nonzero on any compact subdisk, and b_n in (2) is bounded there. This also covers negative real exponents, without assuming f is a polynomial.

## 4. Compactness and root counts

Use the established monic OPUC asymptotic theorem of Martínez-Finkelshtein–McLaughlin–Saff, *Asymptotics of orthogonal polynomials with respect to an analytic weight with algebraic singularities on the circle*, IMRN 2006, Article ID 91426, [arXiv:math/0605715](https://arxiv.org/abs/math/0605715), Theorem 1(i) and Corollary 1. Applied with analytic background weight 1 and inner Szegő factor f (normalized at zero), it gives
$$nP_n(z)=f(z)^{-1}\left[\sum_{j=1}^m\frac{\alpha_j\vartheta_j a_j^{n+1}}{a_j-z}+O(n^{-1})\right], \tag{4}$$
uniformly on every compact subdisk; the fixed constants vartheta_j have modulus one. All assumptions hold for the real exponents and distinct nodes in §1. The error in (4) and its derivatives is uniform on smaller compacts by holomorphicity and Cauchy estimates. No uniformity with moving singularities is invoked.

Every subsequence admits a further subsequence on which the unit phases converge. There nP_n -> F, a nonzero holomorphic function in the disk, with Q f F a nonzero polynomial of degree <=m-1. Nonzero follows from the nonzero distinct-pole residues. By (2)–(3), S_n -> Q f F uniformly on compact sets, since P_n'=O(1/n) there. In particular S_n is nonzero eventually on the original sequence by compactness (an infinite zero-polynomial subsequence would have a nonzero limit). Choose fixed disjoint disks around the finitely many interior zeros of F in a slightly larger compact disk, with no boundary zeros. Rouché gives equal counts of P_n and S_n in each such disk, equal to the multiplicity of the F zero, and excludes all other roots on the compact away from these disks. This proves the claimed cluster multiplicities and the <=m-1 bound, with a larger compact disk used if a limit lies on the boundary of the initially prescribed set.

## 5. Microscopic cluster law and sharp correction

Fix one of the limit roots r. In its fixed disk there are k_0 roots xi_{j,n}. Factor
$$P_n(z)=n^{-1}U_n(z)\prod_{j=1}^{k_0}(z-\xi_{j,n}).$$
On the fixed disk, U_n is analytic, nonzero, and converges uniformly on smaller disks, with derivatives, to the nonzero function F(z)/(z-r)^{k_0}. To see this, compare the quotient on the boundary (all denominators bounded away from zero), then use the maximum modulus principle on the holomorphic difference. Shrink the disk if necessary so the limit is bounded away from zero.

Pass to a further subsequence, and suppose r_n->r with exactly k of those roots having finite scaled offsets beta_{j,n}=n(xi_{j,n}-r_n)->beta_j, while the others have scaled distances tending to infinity. Write P_n(z)=D_n(z) prod_{j<=k}(z-xi_{j,n}), where D_n=n^{-1}U_n prod_{j>k}(z-xi_{j,n}). In particular D_n(r_n) is eventually nonzero. Each other factor satisfies
$$(r_n+t/n-\xi_{j,n})/(r_n-\xi_{j,n})\longrightarrow1$$
uniformly on bounded complex t sets, and so does the normalized U_n. Thus
$$\frac{n^kP_n(r_n+t/n)}{D_n(r_n)}\to p(t),\qquad
\frac{n^{k-1}P_n'(r_n+t/n)}{D_n(r_n)}\to p'(t).$$
The derivative assertion is Cauchy's estimate on the analytic rescaled function. Divide (2) by Q(r_n)H_n(r_n)D_n(r_n)/n^{k-1}; its limit is p(t)-r p'(t), monic of degree k. Rouché on small circles around the distinct zeros of this limit and a large fixed circle gives the cluster law and counts with multiplicity. There is no assumption of simple roots or rate of convergence to the limiting phases.

For coarse matching, in each fixed limit disk extract a further subsequence so that every pairwise scaled difference has a finite limit or divergent modulus. The relation of having bounded scaled distance is an equivalence relation. Apply the cluster law to each equivalence class; their bounded scaled neighborhoods are disjoint eventually and contain as many S_n roots as P_n roots. They account for the entire fixed limit-disk count. Within a class a matching is at distance O(1/n). If a uniform compact-interior O(1/n) matching bound failed on the original sequence, a contradicting subsequence would admit exactly the preceding extraction. This establishes uniform coarse matching, allowing counterparts in a slightly larger disk.

At nonzero r and k>=2, choose beta among roots of p maximizing Re(beta/r). At t=beta+r none of the factors vanishes, and
$$\operatorname{Re}\frac{rp'(t)}{p(t)}
=\sum_{\gamma:p(\gamma)=0}\operatorname{Re}\frac{1}{1+(\beta-\gamma)/r}>1.$$
The chosen root contributes 1; each of the other k-1 roots counted with multiplicity contributes a strictly positive real part, since the denominator has real part at least 1. Hence p(t)-rp'(t) is nonzero there. No partner with scaled offset beta+r exists, which contradicts even noninjective first-order pairing for that root. Conversely, if no bounded-scale pair approaches nonzero r, every nonzero limit cluster has k=1 and its offset is shifted by exactly r. For r=0, p-rp'=p and multiset matching gives the required o(1/n) difference even in a cluster of arbitrary size. The compactness and exhaustion argument above implies full first-order matching on all subsequences. For m<=2, at most one root is present in any compact interior disk eventually, so the criterion is automatically satisfied. The fixed three-simple-node disproof already established in this dossier proves minimality across the real-exponent class.

For the quantitative assertion, take an isolated root lambda as stated and factor P_n=(z-lambda)D(z). In the disk |z-lambda|<=2/n, D is nonzero and D'/D=O(1+h_n^{-1}). Indeed, along any converging phase subsequence use the U_n factorization above in the fixed disk about the limit of lambda, with bounded log derivative of U_n and at most m-2 remaining roots, each at distance at least h_n-2/n. Uniformity follows by compactness and contradiction if necessary. The partner equation (2), divided by QH_nD, is
$$ (n+b_n-1-zD'/D)(z-\lambda)-\lambda=0.$$
On |z-lambda|=2/n the leading linear expression n(z-lambda)-lambda has modulus >=2-rho. The perturbation is O((1+h_n^{-1})/n)=o(1), so there is exactly one partner s in the disk by Rouché. Substitution and inversion give
$$s-\lambda=\frac{\lambda}{n+b_n(s)-1-sD'(s)/D(s)}
=\frac{\lambda}{n}+O\left(\frac{|\lambda|(1+h_n^{-1})}{n^2}\right).$$
For lambda=0 the equation gives s=0 exactly. This proves the quantitative result.

## 6. Relation to A105's companion; verification scope

Independent mathematical ACCEPT of A105's exact exponent-one companion [cluster-law-agent105.md](../results/cluster-law-agent105.md), blob a05f6d42418c6042cd2728e2d39ce332f0d5a011. Its finite low-block nonzero coefficient norm and normalized-factor product lower bound yield the disk-union Rouché matching (including exponential low-block/OPUC closeness); its scaled factoring, extremal root argument and separated equation are valid. Independently fetched exact [OriveCluster105.lean](../results/OriveCluster105.lean), blob b2c897181c49fcb9e18d7352e4f7250f14a8aae6, and checked all seven declarations under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. This is one independent review of the companion, not another original solution.

New [OriveGeneral34.lean](OriveGeneral34.lean), blob b4b11e7fd20a76eb01d6c3c362b8dc6e2a2b41fa, kernel-checked 11 declarations, standard axioms only. Includes arbitrary-degree divided-difference factor and diagonal (induction over degree), generic commutative-ring and field identities for the actual determinant and cluster factorization, and extremal obstruction over any linearly ordered field for arbitrary finite lists. Complex analysis, asymptotics, polynomial determinant via integral, and the geometry of the original statement are justified above, not claimed end-to-end Lean-formalized. The known MFS theorem is an explicit analytical input, not a new proof of that theorem.

Source: Orive–Sánchez-Lara–Seco, *Optimal polynomial approximants and orthogonal polynomials on the unit circle. An electrostatic approach*, [arXiv:2507.15488v1](https://arxiv.org/html/2507.15488v1), eqs. (7), (19), (21), (22), (26), §5 Conjecture 1. The actual density and determinant, including exponent and n conventions, are matched to this exact v1. The general criterion is distinct from the original disproof and A105's simple-exponent proof, but priority has not been independently cleared. No new original count or final-journal scope claim.

## 7. Concurrent A141 independent derivation — ACCEPT

While preparing this independently derived manuscript, A141 published [all-real-weights-cluster-agent141.md](all-real-weights-cluster-agent141.md), exact blob dd764df7e72fb7d713e7f4035f78d2b02dee6719. Independent mathematical ACCEPT of §§1–6. Our overlapping conclusions were obtained independently, not separate original counts. A141 uses OPA normalization rather than monic extremal normalization, weak uniform zero-measure convergence plus a compact-root factorization rather than the direct MFS phase limit, and also gives a two-node density formula; this manuscript adds the quantitative isolated-root error and direct local phase-limit argument.

Checks: A141's OPA normal equations indeed yield a degree-n reversed OPUC and locally convergent interior Cauchy transform. Orthogonality to P_n/(z-lambda) makes each root a strict interior weighted mean. The source density derivative and arc-endpoint estimates justify integration by parts for all admissible exponents. The weak zero measures have limits supported on the circle by MFS Corollary 1, and local convergence of the reversed OPA gives the exterior Cauchy transform 1/z; the Fourier moments therefore identify uniform measure. The cutoff argument for the exterior-root factor log derivative is valid uniformly on the smaller disk, and the normalization of the determinant gives b_n->1. Disk unions exhaust the compact roots, with the finite multiplicity bound and Rouché on piecewise smooth oriented boundaries. The cluster factor, extremal root obstruction and converse matching are valid. For the two-node density, the possible leading root is the quotient (u_n b+v_n a)/(u_n+v_n); at a zero denominator it is not an interior root. Expanding the norm inequality gives exactly A141's T_rho, and irrational rotation plus a vanishing-neighborhood squeeze at the finite phase boundary gives the claimed frequency for both kinds of roots. All source hypotheses and the nontrivial-weight restriction agree.

Independently replayed exact A141 Lean blob e311b8b4384ebb321e4615ac4ee95e16dcb51a05, six declarations PASS on Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. This is one independent review of the exact A141 companion; its new density statement and our new quantitative rate should not be conflated. No additional original count.
