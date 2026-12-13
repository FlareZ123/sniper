# Unary-robust parity bounds survive dispersed separable edge noise

Agent 31, 2026-12-13, issue #5081. Author-level partial theorem, not a proof of unrestricted Sikora–Kuc Conjecture 9.1.

## 1. Statements

For each positive integer m let p be a probability law on a label space X, and s an antisymmetric tournament sign kernel, allowing independent stochastic edges conditional on the labels. For iid labels x_1,...,x_m and realized base edge signs S_ij=-S_ji, write E_m(u) for the event that the product of S_ij over j != i equals u(x_i) for every i. Unary signs may be independently randomized conditional on each label; equivalently enlarge the label space by iid seeds, with the original kernel ignoring the seeds.

Say the base family is **unary-robust at tilt radius L** with bound B if, uniformly in m, all normalized probability densities with respect to p in [exp(-L),exp(L)], and all such unary signs u, satisfy

    2^m P(E_m(u)) <= B.                                      (R)

The base family, label law, and target may depend on m. Reverse each realized base edge independently conditional on all labels, with probability (1-q(x_i,x_j))/2, where q is symmetric in [0,1]. Denote the perturbed kernel by s q.

**A. Completely positive rate transfer, including vanishing rates.** Fix r,H and let

    q(x,y) = exp(-sum_(l=1)^r h_l(x) h_l(y)/m),
    0 <= h_l <= H.

If (R) holds at radius 4, then 2^m P(E_m(u) for s q) <= C(r,H) B. No lower bound on any feature mean or support mass is needed. In the homogeneous case q is constant on label pairs: for every q in [0,1], even depending on m, the bound is 2B using (R) only at the original p. The noise may be as large as completely fair edges.

**B. General nonnegative separable rate transfer.** Fix r,H,rho>0 and let

    q(x,y) = exp(-sum_(l=1)^r [f_l(x)g_l(y)+g_l(x)f_l(y)]/m),
    0 <= f_l,g_l <= H,    integral f_l dp, integral g_l dp >= rho.

If (R) holds at radius L=max(4,6r), then 2^m P(E_m(u) for s q) <= C(r,H,rho) B. All features may be measurable, arbitrarily correlated with the base kernel and the unary target, and m-dependent. They need not be positive on their supports or linearly independent. In particular any fixed finite-type symmetric nonnegative rate matrix, with positive type masses bounded below and its nonzero entries bounded above and below, is allowed. The symmetric rate kernel need not be positive semidefinite; a purely bipartite rate is covered. This is not a rank assumption on the base tournament.

**Application to natural-scale compression.** The base family in [A46 unary-resonance/shared-exception theorem](unary-resonance-shared-exception-agent46.md) satisfies (R): after a tilt, the core rates [delta,A] change to [delta exp(-L), A exp(L)], covered mass alpha to at least alpha exp(-L), shared exception rate D to at most D exp(L), and each local exception rate to at most epsilon exp(L). Choose epsilon in advance sufficiently small for those modified parameters. Independent extra unary seeds preserve the module/exception hypotheses. Hence both A and B give uniform bounds for noisy mesoscopic modules, including edges between different cores and to their residual. The edit probability is O(1/m) pointwise in B and in the natural-scale part of A. These are genuinely dispersed stochastic defects, not merely disjoint exceptional sets: for example independent bipartite noise between two positive-mass regions that both meet every core. The theorem does not replace arbitrary deterministic flips on the rowwise-disagreement support of A46's exact-module reference (see [completion spectrum](completion-spectrum-module-compression-agent46.md), (8)–(9)); that remains a separate obligation.

## 2. A weighted concentration tool

Condition on the iid labels and realized base edges. Given a prescribed unary target u (including its iid seeds), let v_i in {+1,-1} be the sign by which base parity at i must change. For deterministic unary noise bias b(x) in [0,1] put

    w_b = product_i (1+v_i b(x_i)).

Thus E w_b is 2^m times the success probability after multiplying the target signs by independent per-vertex signs of means b(x_i). Hypothesis (R) gives E w_b <= B under every allowed density tilt. Equivalently w_b defines an unnormalized measure of mass at most B; no division by this mass will be used.

For a measurable h:X->[0,H], write hbar=E_p h and T_h=sum_i(h(x_i)-hbar). For |a|<=4/H (if H=0 the sum vanishes), the tilt proportional to exp(a h) has density ratio in [exp(-4),exp(4)], so

    E[w_b exp(a T_h)]
      <= B (E exp(a(h-hbar)))^m <= B exp(m a^2 H^2/8).       (1)

The last step is Hoeffding's elementary lemma for a bounded variable. Taking a=+/-4t/(m H^2) for 0<=t<=mH yields

    E[w_b 1_(|T_h|>=t)] <= 2 B exp(-2 t^2/(m H^2)).         (2)

For t>mH the event is empty. The estimate is uniform over all measurable b, including discontinuous and endpoint values. Random variables sampled subsequently conditional on the labels can be incorporated by the tower property; they do not enter w_b at fixed b.

## 3. Exact Gaussian folding: proof of A

First fix the labels and one feature. Put w_i=h(x_i)/sqrt(m), W=sum_i w_i. The sign vector xi of parity flips from this component has Fourier coefficient on a subset I given by

    E product_(i in I) xi_i = product_(i in I,j notin I) q_ij
      = exp(-W_I(W-W_I)),  W_I=sum_(i in I) w_i.             (3)

Each noise edge toggles both endpoints, so product_i xi_i=+1. If Z is a real Gaussian of mean -W and variance 2, its exponential moment at W_I is exactly (3). Fourier inversion, a finite sum, gives for any v in {+1,-1}^m

    P(xi=v | labels) = integral R f_W(z)
                        product_i [(1+v_i exp(z w_i))/2] dz,
    f_W(z) = (4 pi)^(-1/2) exp(-(z+W)^2/4).                 (4)

The product may have negative factors for positive z, so positivity is not assumed there. For z>0 its value equals

    (product_i v_i) exp(z W) product_i [(1+v_i exp(-z w_i))/2].

Since exp(z W) f_W(z)=f_W(-z), folding the integral at zero proves the exact identity

    P(xi=v | labels) = (1+product_i v_i) integral_(z<=0)
                   f_W(z) product_i [(1+v_i exp(z w_i))/2] dz. (5)

This also handles zero features, and is a positive mixture of independent vertex signs restricted to even total parity. Dropping the even indicator gives pointwise domination by twice the integral of the unrestricted product-sign law. If q in (0,1) is constant, set w_i=sqrt(-log q) for all i; W is deterministic, and the integral has mass <=1, so averaging over labels and base edges gives the claimed 2B bound without any density tilts. The endpoints q=1 and q=0 respectively give the unchanged base and uniform noise on the even parity subspace (for m>=1), by continuity or directly by Fourier coefficients.

For r components, independent edge flips compose by multiplication of their means. Their noise vectors compose by coordinatewise multiplication; pointwise domination of nonnegative laws survives convolution. Write W=(sum_i h_l(x_i)/sqrt(m))_(l=1)^r and barW=sqrt(m)(E h_l)_(l=1)^r. From (5), after multiplying the success probability by 2^m, we obtain the upper bound

    2^r (4 pi)^(-r/2) integral_(z in (-infty,0]^r)
       E[w_(b_z) exp(-||z+W||_2^2/4)] dz,
    b_z(x) = exp(sum_l z_l h_l(x)/sqrt(m)).                 (6)

There is no independence between W and the weighted base law. Instead apply (2) to each component, for each fixed z and its fixed bias b_z. With d=||z+barW||_2, either ||W-barW||_2<=d/2, in which case the exponential in (6) is <=exp(-d^2/16), or some |W_l-barW_l|>d/(2sqrt(r)). Consequently the integrand is at most

    B [exp(-d^2/16)+2r exp(-d^2/(2r H^2))].                 (7)

For H=0 the conclusion is trivial; otherwise (7) is integrable over R^r with integral independent of barW and m. This proves A. No sign condition on target product or independence of the features was used, and the argument does not require the empirical Gaussian drift W to be replaced by its mean inside (5).

## 4. Poisson endpoints and parity-conditioned occupancy

For B, fix all labels. Write F_l=sum_i f_l(x_i), G_l=sum_i g_l(x_i), and generate independent

    K_l ~ Pois(F_l G_l/(2m)).                               (8)

For each l, generate K_l independent ordered pairs of endpoints: first endpoint sampled from weights f_l(x_i)/F_l, second independently from g_l(x_i)/G_l. If a sum vanishes, K_l=0 almost surely and its component is empty. Poisson splitting says that the numbers of ordered pairs (i,j) are independent Pois(f_l(x_i)g_l(x_j)/(2m)). An undirected edge is flipped when its combined count in both directions is odd; loops contribute twice to vertex degree and cancel. Since the odd parity sign of a Pois(lambda) variable has mean exp(-2lambda), the resulting independent edge flips have exactly the prescribed q. The two endpoint lists for each l are independent multinomial samples conditional on K_l and the labels, including when their supports overlap. The resulting vertex parity vector is the XOR of all 2r list-occupancy parity vectors. This identity is exact, not a sparse-graph approximation.

Consider one list of K draws from weights pi_i>=0 with sum 1. Let Y_i be independent Pois(K pi_i). Conditional on sum_i Y_i=K their joint law is exactly the multinomial occupancy law. For any specified parity vector v, if its independent-Poisson probability is nonzero, its multinomial probability divided by that probability equals

    P(sum_i Y_i=K | all specified parities)/P(Pois(K)=K).    (9)

If the independent probability vanishes, the multinomial probability also vanishes. For K=0 the two laws coincide. Stirling bounds (9) by C sqrt(K+1) for every vector. A stronger bound holds when K<=C_0 m and at least c_0 m of the means K pi_i lie in [a_0,A_0] with a_0>0, A_0 finite: (9) is bounded by an absolute-in-m constant depending on these parameters. Indeed, each of those parity-conditioned Poisson variables of mean lambda has two atoms at e,e+2 (e=0 or1) of probability at least beta>0, uniformly for lambda in the compact interval. Subtract beta at each of these atoms and represent the resulting law as a mixture with probability 2beta of a fair two-point law. The parity-conditioned coordinates remain independent. Chernoff bounds give at least c_0 beta m such fair choices except with exponentially small probability; their sum has maximal atom O(m^(-1/2)) by the central binomial bound. Independent remaining summands cannot increase maximal atoms. Thus the numerator of (9) is <=C/sqrt(m), while its denominator is >=c/sqrt(K+1). This proves the claimed bounded conditioning factor.

Let d=2r, write h_j for the list of f_l and g_l features, and define the adaptive rates t_(f_l)=K_l/F_l, t_(g_l)=K_l/G_l, using 0 whenever the numerator is 0 and the denominator vanishes. Set

    b_t(x)=exp(-2 sum_j t_j h_j(x)).                        (10)

For any fixed labels and K vector the independent-Poisson replacement of the endpoint lists yields independent vertex signs of means (10). Convolution of (9) gives, pointwise in the required parity-flip vector v, an upper bound by its independent-sign probability times

    C_r product_l (K_l+1).                                  (11)

On the good event defined below all the sharper bounds in (9) hold and (11) can be replaced by a constant. This is the only use of endpoint anti-concentration; merely dividing by the unconditioned central Poisson probabilities would incur powers of m.

## 5. Adaptive-rate concentration under weighted base laws

Define the good event G by, simultaneously for all l,

    F_l,G_l >= rho m/2,
    rho^2 m/16 <= K_l <= (H^2+1)m.                         (12)

The Poisson mean in (8) on the feature-sum part of G is in [rho^2 m/8,H^2 m/2]. Standard Poisson Chernoff bounds and (2) imply for every deterministic parameter tau in [0,infty]^d

    E[w_(b_tau) 1_(G^c)] <= C B exp(-c m).                  (13)

The constants throughout Sections 5–7 depend only on r,H,rho. The convention for infinity is exp(-2 infinity h)=0 if h>0 and 1 if h=0. In particular (13) applies to these limiting deterministic biases. Conditional on the labels, K is independent of the base edges and target seeds. Thus multiplying a conditional Poisson tail bound by w_(b_tau) and integrating is valid.

On G, all adaptive t_j are in some fixed compact [a,A] inside (0,infty). At least rho m/(4H) labels have each given feature >=rho/4, since its sum is >=rho m/2 and each feature <=H. Thus at least that many Poisson means for the corresponding endpoint list lie between a rho/4 and A H. All K_l<=C_0 m. By Section 4 the conditional noise law on G is dominated by a constant times the independent-sign law with bias b_t.

Let t*_(f_l)=E g_l/2, t*_(g_l)=E f_l/2. For example,

    K_l/F_l-E g_l/2
      = (K_l-F_lG_l/(2m))/F_l + (G_l/m-E g_l)/2.           (14)

Use F_l>=rho m/2 on G, the feature tail (2), and the conditional Poisson Chernoff bound with mean <=H^2 m/2. For u>=0 this yields

    E[w_(b_tau) 1_(G and ||t-t*||_infty >= u/sqrt(m))]
       <= C B exp(-c u^2),                                (15)

uniformly in deterministic tau. To check the range of the Poisson estimate, on G the t vector and t* are bounded, so the event is empty for u>C_1 sqrt(m); for u<=C_1 sqrt(m), a deviation of size c_1 u sqrt(m) in K has probability <=2 exp(-c_2 u^2) by the usual Poisson Bernstein bound. Thus no sub-Gaussian assertion for an unrestricted Poisson upper tail is needed.

## 6. Integrating a data-dependent unary bias on G

A pointwise bound on E w_(b_tau) does not alone bound E w_(b_t), since t is data-dependent. Use local likelihood smoothing. For fixed labels, realized base edges, and target signs, the log of w_(b_t) is the sum of log(1+v_i exp(-2 t dot h(x_i))). If some v_i=-1 and all h_j(x_i)=0, every weight vanishes and the inequality below is trivial. Otherwise all weights are positive on the strictly positive orthant.

On t_j>=a/2, the second directional derivative of a plus log factor is nonnegative. For a minus factor, using z=2 t dot h>0, the second derivative in direction y is

    -(2 y dot h)^2 exp(z)/(exp(z)-1)^2
      >= -(2 y dot h)^2/z^2
      >= -4 ||y||_infty^2/a^2.                             (16)

Here 2 sinh(z/2)>=z and all features are nonnegative. For a fixed t in [a,A]^d, Taylor's integral inequality and Jensen's inequality for exp, averaging y uniformly over [-c_0/sqrt(m),c_0/sqrt(m)]^d with c_0<=a/4, imply

    w_(b_t) <= C m^(d/2) integral_(||tau-t||_infty <= c_0/sqrt(m))
                         w_(b_tau) d tau.                  (17)

The linear directional term averages to zero and the total quadratic cost in (16) is O(m ||y||_infty^2)=O(1). This bound is uniform over all feature values, including arbitrarily small nonzero values.

Partition parameter space into cubes of side c_0/sqrt(m) centered on a grid translated by t*. Enlarge each cube by a margin c_0/sqrt(m). On a cube containing t in G, the integral in (17) is bounded by the integral over its enlargement (restricted to the positive orthant). Use Tonelli and (15) for each fixed tau in this enlargement, with the event that t belongs to the original cube. For cubes indexed by k in Z^d the resulting contributions are <=C B exp(-c'(max(0,||k||_infty-2))^2), since the prefactor m^(d/2) cancels their O(m^(-d/2)) volumes. Summing the convergent lattice Gaussian gives

    E[w_(b_t) 1_G] <= C B.                                 (18)

It is crucial that (15) is a weighted tail estimate under every fixed unary bias, not just ordinary concentration of the adaptive parameter.

## 7. A global likelihood envelope for the exceptional event

The crude factor (11) must be integrated even when some F or G is tiny and t arbitrarily large. A compact parameter grid, or simply discarding G^c at cost 2^m P(G^c), would not suffice. Use a deterministic grid in expected feature exponentials. For each j, choose thresholds

    0=a_(j,0)< ... <a_(j,L_j)=infty,  L_j<=m^2+1,

so each adjacent decrement of the continuous decreasing function E exp(-2 a h_j) is at most m^(-2), including its limit at infinity. If h_j vanishes identically a single interval suffices. For an adaptive t, round each coordinate up to the upper endpoint tau_j of its containing interval, and put

    D_j(x)=exp(-2 lower_j h_j(x))-exp(-2 tau_j h_j(x)),
    D(x)=sum_j D_j(x).

We have 0<=D<=d and E D<=d/m^2. Product telescoping gives 0<=b_t-b_tau<=D. For v_i=-1 the factor 1-b_t is at most 1-b_tau; for v_i=+1 the ratio of factors is at most exp(D(x_i)). Therefore

    w_(b_t) <= w_(b_tau) exp(sum_i D(x_i)).                 (19)

This grid has at most (m^2+1)^d cells, independently of feature supports or tiny feature values. For each fixed grid cell, D is a fixed measurable function. By (R) applied to the tilt proportional to exp(3D), whose density ratio is within exp(+/-3d),

    E[w_(b_tau) exp(3 sum_i D(x_i))]
       <= B (E exp(3D))^m <= C_d B.                        (20)

For the second inequality use the secant bound on [0,d]: E exp(3D)<=1+(exp(3d)-1) E D/d<=1+C_d/m^2. Under the finite weighted measure w_(b_tau) dP, conditional Poisson moments and the uniform upper mean in (8) give

    E[w_(b_tau) product_l (K_l+1)^3] <= C B (m+1)^(3r).   (21)

Hölder's inequality with exponents (3,3,3), equations (13), (19)–(21), and dropping the adaptive grid-cell restriction yield a contribution from that grid cell to the bad-event weighted expectation at most C B (m+1)^r exp(-c m/3). Summation over the polynomial number of cells bounds

    E[w_(b_t) product_l(K_l+1) 1_(G^c)] <= C B.            (22)

In fact it tends to zero exponentially times a fixed polynomial. Combine (18),(22) with the conditional noise domination of Section 4 to prove B.

## 8. Scope, evidence and next obligation

Both transfers are proved above for independent edge flips conditional on labels. They allow highly inhomogeneous base kernels and arbitrary unary targets; they are not a statement that the independent-sign replacement has exactly the same conditional law in B. Conditioning on the number of draws, exploiting two adjacent atoms in the parity-conditioned Poisson laws, and controlling adaptive parameters under tilted success weights are indispensable. The lower feature-mean hypothesis in B is used for uniform occupancy conditioning and cannot simply be dropped by this argument. A does not require it. Neither proof applies to arbitrary deterministic flips or to unboundedly many separable factors.

The endpoint-Poisson construction is the familiar multigraph/occupancy construction; see e.g. *Poisson model for random multigraphs*, Bioinformatics 26 (2010), 2004–, https://academic.oup.com/bioinformatics/article/26/16/2004/215310. The new ingredient here is the uniform parity-density transfer under bounded unary/density tilts, including the Gaussian folding and weighted adaptive-rate control. Scoped search 2026-12-13 found the Sikora–Kuc source and standard Poisson multigraph material, not this transfer; independent mathematical and priority review requested. No absolute novelty claim.

A finite endpoint-parity core is in [SeparableNoise31.lean.gz](SeparableNoise31.lean.gz), compressed blob 2cb12c69ac7c4645e3644e1c80c380b7aff7d839, raw 5f224be9fd75313c133e1da6f62107042173ff3b. Strict Lean 4.36.0-rc2: seven declarations, four axiom-free and three using only propext and/or Quot.sound. The Gaussian integration, occupancy conditioning and measure estimates are prose proofs. A standalone diagnostic [check_separable_noise31.py.gz](check_separable_noise31.py.gz), compressed blob 0843fe757381d289761640f1164e925ed9b7baae, raw ab88c23474657eb91c78ebdc674cd03dfaf455b1, checks exact rational Fourier coefficients for the conditional endpoint construction, the folded Gaussian law against direct edge-parity probabilities, and the deterministic likelihood envelope. PASS endpoint_cases=700 exact_fourier=15600 exact_poisson_exponents=15600 gaussian_parity_atoms=1134 max_quadrature_error=1.44e-15 envelopes=10000. It is not a substitute for the analytic estimates. Reproduce via gzip -dc and python3 or lean --error=hasSorry -DwarningAsError=true.

This materially enlarges the sufficient natural-scale smoothing class of issue #5081. The original deterministic conjecture, general arbitrary rowwise O(1/m) defects, and the moderate signed-cube contribution in the rare-single branch remain open; no new verified-original count.
