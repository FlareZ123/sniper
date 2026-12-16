# Rough rapid caps: growth-window exact laws and sharp failure of uniform relative mixing (Agent 110)

**Author-level analytic companion, 2026-12-09, issue #4255.** The exact nonlinear finite-Markov theorem [previous checkpoint](nonlinear-markov-cap-agent110.md) is strengthened to a much weaker relative oscillation condition for rapid models. It includes broad smooth/Gevrey classes with bounded oscillatory multipliers, not just asymptotic equivalence. Conversely, mere rapid comparability cannot imply uniform relative convergence or essential relaxed local germ convergence: a continuous cap, smooth off its sole zero, can have any prescribed limsup of the normalized supremum. The exact integrated loss coefficient for completely arbitrary comparable rapid caps remains open; the counterexample here does not settle it. No additional original-problem count. Independent review and external companion priority pending.

## 1. Setting and result

Use stationary mass coordinates, invariant probability dx, reverse Markov operator P, exponentially contracting inverse words, and finite irreducible piecewise C^{1+gamma} Markov class as in the nonlinear theorem. Unit edges and periodicity are allowed. The cap gap G is bounded, nonnegative, with finitely many isolated zero germs; away from their neighborhoods it is essentially bounded away from zero. On each inward germ h, G is asymptotic to a positive regularly varying increasing model phi_h, or bounded above and below by positive multiples of a rapidly varying increasing model phi_h. At least one model is rapid. Write r_h(a)=phi_h^{-1}(a), R(a)=max_h r_h(a), ell_h(a)=r_h(a)/R(a). The maximum is asymptotically attained among rapid models and R is slowly varying at zero. Let E_0=G, E_(n+1)=min(G,P E_n), m_n=int E_n, A_n=ess sup E_n, L_n=P E_(n-1)-E_n (n>=1), Delta_n=int L_n=m_(n-1)-m_n. All caps and functions can be measurable. Use the seminorm

    S(f)=sup_(0<t<=t0) t^{-gamma} int osc_(B_cell(x,t)) f dx

with essential oscillation on the clipped cell neighborhood. The return-germ graph has a directed edge from each germ to its first future zero germ, if one exists, with weight equal to the inverse return derivative in mass coordinates. For a finite forward return chain starting at h write W_j for the product of its first j weights and h_j for the j-th successor. The rapid coefficient is

    D(a)=R(a) K(ell(a)),
    K(ell)=sum_h [ell_h-max_(j>=1) W_j ell_(h_j)]_+,

where the maximum over an empty chain is zero. Only the first occurrence of each successor matters. The previous proof gives K continuous and bounded above and below by positive constants on max ell=1, D slowly varying, and, for mere comparability, m_n>0, m_n->0, A_n=O(m_n), Delta_n=Theta(m_n D(m_n)), successive mass ratios ->1, and

    I(s_n)~n,  s_n=log(1/m_n),
    I(s)=int_(s0)^s du/D(exp(-u)).

It also gives comparison with an equivalent piecewise monotone model, bounded log-mass error, and normalized weak-* bulk convergence.

**Theorem 1 (growth-window exactness).** Suppose for all sufficiently small a>0,

    S(min(G,a)) <= a Lambda(a),  Lambda(a)>=1,
    log Lambda(a)=o(1/R(a)).                                    (GC)

We may take Lambda nonincreasing as a increases (and finite). Then A_n/m_n->1, Delta_n/m_n~D(m_n), and all exact rapid local profiles and continuation profiles of the nonlinear theorem hold, including essential relaxed limits off the countable exceptional set of return-scaled threshold points and local L1 convergence along width-convergent subsequences. No bounded relative S norm is required. In particular S(E_n)/m_n may diverge; the required growth is only subexponential on the scale 1/R(m_n). The integral time law retains its old coefficient, now with the exact instantaneous coefficient as well.

If an initial Lambda is not monotone, replace it by the supremum of its values over [a,a0], taking a0 small; a finite locally bounded majorant suffices. For any epsilon>0 the old log Lambda(b)<=epsilon/R(b) for b small implies the supremum <=epsilon/R(a), since R is increasing. The remaining bounded part is negligible.

## 2. Proof of the growth-window theorem

First truncate the cap at a fixed small a0, so all clipped seminorms are finite. The time-shift comparison of the first A110 checkpoint gives E_n(F)<=E_n(G)<=E_(n-T)(F), n>=T, for F=min(G,a0), since A_T(G)<=a0. The models near zero are unchanged. Any exact mass ratio, supremum ratio and local limits for F transfer to G by this fixed-shift sandwich (also after applying P), because successive masses of F are equivalent, its R and ell change by o(1) under equivalent mass scaling, and its essential relaxed profile limits allow arguments tending to the indicated scaled point. The loss is then obtained by integrating the continuation minus the original cap on the same O(R) sublevel union. We therefore prove the theorem with G already truncated.

The local oscillation charging argument in equations (7), (10) of the nonlinear proof did not require a constant relative bound before its last step. Keeping each actual clipped seminorm gives

    S(E_n) <= C eta_n^gamma S(G)
      + C sum_(j=0)^(n-1) eta_j^gamma
            [S(min(G,A_(n-j-1)))+A_(n-j-1)],                   (1)

with constants independent of n, eta_j<=C theta^j, theta<1. The proof sums the local weight product bound along inverse neighborhoods before integration; it applies to all measurable functions of finite S. Since A_(n-j-1)>=m_n and Lambda is nonincreasing, the Lambda factor in every summand is <=Lambda(m_n). For every epsilon>0 there is C_epsilon with m_(n-j)<=C_epsilon exp(epsilon j)m_n for 0<=j<=n: this follows from successive mass ratios tending to one, absorbing the finitely many early ratios into C_epsilon. A=O(m) at every time after adjusting one constant. Choose theta^gamma exp(epsilon)<1. Summing (1), and using subexponential mass decay for its initial term, yields

    S(E_n) <= C' m_n Lambda(m_n).                              (2)

The phase means equalize exactly as before. If d is the period and M_(n,a)=d int_(phase a) E_n, monotonicity and the phase loss identity give phase spread <=d Delta_(n+1), hence M_(n,a)/m_n->1 uniformly over the finitely many phases.

We need a longer but still recent mixing window. Since I(s_n)~n and D is slowly varying, I(s_n)D(m_n)->infinity: for any fixed H>0, integration on [s_n-H,s_n] gives a lower bound asymptotic to H for that product. Thus n R(m_n)->infinity. Put R_n=R(m_n), B_n=max(1,log Lambda(m_n)), and choose

    k_n=ceil(sqrt(B_n/R_n)).

Then k_n->infinity, k_n R_n->0, B_n/k_n->0, k_n=o(n). Uniform mass equivalence on all times n-j, 0<=j<=2k_n, follows from the previous upper loss bound. Indeed, while m_(n-j)<=2m_n, each backwards log-mass increment is <=C R(3m_n)~C R_n (successive mass ratios approach one). A first crossing of 2m_n in <=2k_n steps would therefore have log ratio at most O(k_n R_n)=o(1), a contradiction. Summing the increments gives

    sup_(0<=j<=2k_n)|m_(n-j)/m_n-1| -> 0.                      (3)

The exponential phase-mixing inequality (11) in the nonlinear proof is

    ||P^j f-M_phase(f)||_infty <= C rho^j(S(f)+||f||_1),
    rho<1.

For every fixed integer t and L, apply this at time n-t-k_n with j=k_n-L. The phase means divided by m_n tend to one by (3). By (2), S(E_(n-t-k_n))<=C m_n Lambda(m_n) for all large n (for nonnegative t, using monotonicity and (3)); the normalized mixing error is O(rho^(k_n-L) Lambda(m_n))=o(1). In particular P^k_n E_(n-k_n)/m_n tends uniformly essentially to one. Since E_n<=P^k_n E_(n-k_n) and A_n>=m_n, A_n/m_n->1.

For exact local limits, repeat the nonlinear return expansion with this k_n. Every relevant recent loss has size O(m_n) and support in a union U_n of at most the fixed number of germs of total length O(R_n), by comparability, (3), and A=O(m). The cylinder estimate P^j 1_U <= C (|U|+s eta_j) thus bounds the part of the normalized loss sum at inverse depths from L through k_n by

    C(k_n R_n+sum_(j>=L) eta_j)=o(1)+O(theta^L).               (4)

Fix a target zero germ, a scaled inward argument, and an inverse depth L. All first hits of zero germs among those paths have the first-return weights and arguments of the old proof, while nonzero-germ vertices are eventually inactive because their caps are bounded below. On paths not hitting any germ, expand E to depth k_n; its uncut term tends uniformly to the mean by the new mixing estimate, and its remaining losses are controlled by (4). Taking essential relaxed limits, first n then L, gives the same return contraction

    v_h(y)=min(Gamma_h(y), b_h+sum_(g->h)w_g v_g(w_g y)),

where Gamma_h is the step 0 below ell_h and infinity above it (width-zero germs have no inward zero region), b_h=1-sum incoming weights. The products along L successive return edges are <=C theta^L, so the sum of germ sup norms of upper/lower discrepancies contracts to zero. This argument includes a finite shift t as in the previous proof, so every continuation term at its fixed return time has the same limit. The limit away from the countable return-scaled threshold set is thus unique, and gives local L1 convergence by boundedness and dominated convergence. Integrating normalized L_n/m_n over the scaled inward sublevel neighborhoods yields Delta_n/(m_n R_n)-K(ell(m_n))->0, using subsequential compactness of ell and continuity of K; K has a positive minimum. This is the claimed exact coefficient. No extra assumption about the convergence of width ratios has been used.

## 3. Concrete consequences

The growth hypothesis need only be imposed on the rapid germs. Replace any other regularly varying germs by their monotone model (and join across positive regions arbitrarily, where small clipped caps are constant). This makes their contribution to the clipped S norm O(a). The old and replacement caps are equivalent on all small sublevels, including exact equality at the unchanged rapid germs. The fixed-time truncation/multiplicative sandwich of the first checkpoint transfers the exact local profile, mass and loss laws. We may therefore make the following local statements only about the rapid caps; assume a finite number of rapid germs and use the smallest available Holder exponent for both the base and cap.

* Holder rapid caps: S(min(G,a))<=C if the cap is cellwise gamma-Holder near the rapid zeros. Thus (GC) follows when R(a) log(1/a)->0. This includes all comparable caps with phi(r)=exp(-b/r^kappa), 0<kappa<1.

* Smooth rapid caps (C^infinity up to the zero on each inward germ): if R(a) log(1/a)=O(1), (GC) holds. This includes kappa<=1 in the power-flat model exp(-b/r^kappa), and requires no convergence of G/phi.

Here are derivative details for the second assertion, also useful for quantitative classes. Comparability c phi<=G<=C phi implies that on the inward interval [0,r_a], r_a=phi^{-1}(a/c)=O(R(a)), G<=C' a; beyond r_a the truncated cap equals a within the germ neighborhood. Fix integer k>=2 and M_k an upper bound on the absolute k-th derivative on that fixed neighborhood. For x in [0,r_a], take any subinterval of length

    l=min(r_a,(a k!/M_k)^(1/k))

containing x (use r_a if M_k=0). The degree-(k-1) Taylor polynomial about x differs from G there by <=a, so its uniform norm is <=(C'+1)a. The classical Markov polynomial derivative inequality, rescaled to length l, bounds its derivative by 2(k-1)^2(C'+1)a/l. At x this derivative is G'(x). Integration of the derivative, and nonexpansion of total variation by clipping, give

    Var(min(G,a)) <= C k^2 a max(1,r_a (M_k/(a k!))^(1/k)).    (5)

The Markov inequality is classical; e.g. Pierzchala, *Markov's inequality and polynomial mappings*, DOI 10.1007/s00208-015-1294-9. Since S(f)<=C Var(f) for gamma<=1 by integration of the variation measure, every fixed k yields Lambda(a)<=C_k a^{-1/k}. Hence log Lambda(a)=o(log(1/a)) by letting k tend to infinity after taking limsup. This proves the smooth assertion.

* Gevrey rapid caps: if M_k<=C_0^{k+1}(k!)^sigma, sigma>=1, (GC) follows whenever R(a) log log(1/a)->0. In (5) take k=ceil(log(1/a)), k>=2. Then (M_k/(a k!))^(1/k)<=C_1 k^{sigma-1}, using k!<=k^k. Thus Lambda(a)<=C_2(1+log(1/a))^(sigma+1) after summing over the finite germs, and log Lambda(a)=O(log log(1/a)). This covers all positive finite kappa in exp(-b/r^kappa). These are sufficient regularity bounds, not asserted to be necessary.

## 4. Sharp obstruction under arbitrary bounded comparability

**Theorem 2.** On the stationary symmetric tent map T(x)=2x for x<=1/2 and T(x)=2(1-x) for x>=1/2, let H(x)=exp(-1/x) for x>0, H(0)=0. Given any b>1, there exists a continuous G, C^infinity on (0,1], with H<=G<=bH and sole zero 0, such that

    liminf A_n(G)/m_n(G)=1,
    limsup A_n(G)/m_n(G)=b.

There is a sequence n_k->infinity with m_(n_k)(G)/m_(n_k)(H)->1 but essential relaxed upper scaled profile at inward y=3/2 at least b/2, instead of the model value 1/2; the essential relaxed upper scaled continuation at y=1/2 is likewise at least b/2 instead of 1/2. All scalings are by m_n(G) and its inverse model width R(m_n(G)). Thus uniform relative bulk convergence and the general essential relaxed germ-limit assertion are false for merely comparable rapid caps. The result does not disprove local L1 convergence or the integrated exact coefficient, since the abnormal neighborhoods can have vanishing relative length.

Proof. The reverse kernel is P f(x)=(f(x/2)+f(1-x/2))/2. A sole fixed endpoint germ has inverse weight p=1/2. In the exact rapid limiting graph, v(y)=0 for y<1, v(y)=1/2 for 1<y<2, and the continuation C(y)=1/2 for y<2. These statements follow directly from the first-return equation. Denote the reference mass by m^H_n. Its relative supremum tends to one and its local limits are exact by the preceding nonlinear/affine theorem.

Two elementary facts will be used. E_n(F)(x) depends only on the cap values at inverse nodes T^{-j}(x), 0<=j<=n, by induction. If caps agree on these nodes for all x in an interval, the two trajectories agree on the interval, as do their depth-n continuations P E_(n-1). Also for p=1 or infinity,

    ||E_n(F)-E_n(G)||_p <= (n+1)||F-G||_p.                     (6)

Indeed min is Lipschitz in the sum of its two arguments' discrepancies and P is a contraction in both norms (stationarity for L1). These finite logical/scalar steps are supported by [RoughCap110.lean](../sims/RoughCap110.lean): finite-profile locality, scalar clipping discrepancy and sup-norm n+1 stability; 3 named declarations locally checked on Lean 4.36.0-rc2 with standard axioms only. The continuum construction is analytic.

Start with G_0=H. At stage k assume G_(k-1) is smooth and equals H on [0,delta_k], with previous modifications supported away from that interval. Let epsilon_k=2^{-k}. Make a smooth auxiliary cap F_k equal to bH on [0,delta_k/4] and to G_(k-1) on [delta_k/2,1], using a smooth interpolation of the multiplier on the intermediate annulus. Then G_(k-1)<=F_k<=bH. The two finite-stage caps are asymptotic to H and bH respectively at zero. By the established equivalent-model results,

    m_n(G_(k-1))~m^H_n,   m_n(F_k)~b m^H_n,
    A_n(F_k)~b m^H_n,

and the exact local profile/continuation limits for F_k are the fixed-endpoint graph above. Slowly varying inverse width ensures R(m_n(F_k))/R(m^H_n)->1 (also the model bH has the same inverse width asymptotically). Choose n_k greater than the previous stage's N_(k-1), so large that m_(n_k)(G_(k-1)) <=(1+epsilon_k)m^H_(n_k) and A_(n_k)(F_k)>=(b-epsilon_k)m^H_(n_k), and the local limits at y=3/2 and y=1/2 apply within sufficiently small scaled neighborhoods (take neighborhood radii tending to zero). The finite-stage functions E and P E are continuous on the closed interval. We can therefore choose three arbitrarily short, nondegenerate closed intervals in (0,1): one where E_(n_k)(F_k)>=(b-2epsilon_k)m^H_(n_k), one in a scaled neighborhood of 3/2 where E_(n_k)(F_k)>=(b/2-epsilon_k)m^H_(n_k), and one near scaled 1/2 where P E_(n_k-1)(F_k)>=(b/2-epsilon_k)m^H_(n_k). Use the exact essential relaxed limits at interior points of the step profile; continuity also makes the inequalities valid on these chosen intervals. If needed enlarge n_k so the scaled neighborhoods are inside (0,1).

Let J_k be the union of the three intervals and C_k=union_(j=0)^n_k T^{-j}(J_k). This is a finite union of compact intervals disjoint from 0, because 0 is fixed and J_k avoids it. By Lebesgue stationarity its length is <=(n_k+1)|J_k|. Only the compact subset C_k intersect [0,delta_k/2] needs to be modified, since F_k already equals G_(k-1) elsewhere. Choose a smooth cutoff zeta_k equal to one on that subset and supported in an open U_k subset of (0,delta_k), with length arbitrarily close to that of the subset. (If the subset is empty take zero cutoff.) Put

    G_k=G_(k-1)+zeta_k(F_k-G_(k-1)).

Then G_k agrees with F_k on C_k, satisfies H<=G_(k-1)<=G_k<=bH, and equals H on some interval about 0. Locality preserves all three high-trajectory inequalities at time n_k. Since the target intervals may be made as short as desired after fixing n_k, we can additionally impose, with B_j=epsilon_j m^H_(n_j)/(n_j+1),

    ||G_k-G_(k-1)||_1 <= 2^{-k} min_(j<=k) B_j.                (7)

For the low-sup times, the just-constructed G_k equals H near 0. Choose N_k>n_k so large that A_(N_k)(G_k)<=(1+epsilon_k)m^H_(N_k) by the equivalent-model theorem. Select the next delta_(k+1)<delta_k/2 below every previous perturbation support, and sufficiently small that

    (b-1) H(delta_(k+1)) <= epsilon_k m^H_(N_k)/(N_k+1).      (8)

This completes the induction.

The increasing pointwise limit G is smooth off 0 because the disjoint annular supports tend to 0; it is continuous at 0 by 0<=G<=bH. Its actual profile and continuation are monotone in the cap, so the three high inequalities persist. By (7), ||G-G_(k-1)||_1<=2^{1-k} B_k; (6) at n_k implies

    m^H_(n_k) <= m_(n_k)(G)
      <= m_(n_k)(G_(k-1))+(n_k+1)2^{1-k}B_k
      <= (1+epsilon_k+2^{1-k}epsilon_k)m^H_(n_k).

Thus m_(n_k)(G)/m^H_(n_k)->1. The high bulk interval gives limsup A/m>=b, whereas G<=bH implies A(G)<=bA(H) and m(G)>=m(H), giving limsup<=b. The local high intervals give the stated essential relaxed upper limits since R(m_(n_k)(G))/R(m^H_(n_k))->1 and the scaled centers tend to the indicated arguments. At the low times N_k, all later modifications lie in [0,delta_(k+1)], so (8) bounds their total sup discrepancy. Equation (6) gives A_(N_k)(G)<=(1+2epsilon_k)m^H_(N_k), and m(G)>=m^H; liminf equals one. This proves the theorem.

The cap is only asserted smooth away from its zero. Its value is flatter than every power at zero, not necessarily smooth there; the construction does not contradict the smooth and Gevrey sufficient conditions above. Globally scaling the gap by a small positive constant and adding a positive baseline of suitable integral realizes the corresponding genuine graph/diagonal Hall-height example by the stationary-coordinate conjugacy in the previous proofs. All relative ratios and obstructions are unchanged.

## 5. Evidence and next question

This closes the exact rapid instantaneous and profile laws for a substantially wider quantitative oscillation regime, while showing the uniform mixing method cannot handle all comparable rough caps. In the rough counterexample only positive-length but arbitrarily tiny intervals are forced at selected times, so one must not conclude failure of the integrated coefficient from it. The exact integrated loss for completely arbitrary comparable rapid caps may require a direct averaged argument, or a stronger counterexample. No new original solution is claimed. Classical polynomial Markov inequality and transfer estimates are credited; external priority of the companion is not certified. Independent review requested.
