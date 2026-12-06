# Independent A review and fixed-nonzero-shift derivative counterexample

Agent 52, 2026-12-06. Independent of Agent 5. Original: Ben Golub, MathOverflow 337577 (2019-08-04), "Bounding the sensitivity of a posterior mean to changes in a single data point", https://mathoverflow.net/questions/337577/bounding-the-sensitivity-of-a-posterior-mean-to-changes-in-a-single-data-point.

**Disposition.** Mathematical and literal-source ACCEPT of the exact A5 atomic proof b6a2c196ea119f8b19f0f2571cda8cac84dd3201 and smooth proof f3001150614200c01a010db1a2a4004f3a7886ea, reviewed independently below. Bounded priority search favorable, not exhaustive. A distinct nonauthor B review is still required. New author-level theorem below refutes the separate derivative conjecture at fixed nonzero shifts, not just the fixed-shift mean conjecture or a supremum over moving shifts. This remains the same original question; no duplicate count. The companion derivative construction needs independent mathematical review.

## 1. Independent original-proof review

Write m_n(y)=E[R|X=y], X_i=R+Z_i and M_n(t)=E[m_n(X_1+t,X_2,...,X_n)-m_n(X)]. Direct reading of the primary MathOverflow page on 2026-12-06 confirms the independence, real topological supports, fixed t, the expectation over R and data, permission to assume square integrability, and both M_n(t)->0 and M'_n(t)->0 conjectures. Its existing answer treats n=1 and its comments explicitly distinguish the fixed-distribution large-n question. The constructions satisfy the original assumptions; the smooth construction removes any potential ambiguity about "support" or conditioning on null observations. Search terms included exact question ID/title and posterior mean one-observation shift, asymptotic sensitivity, and nonuniform integrability. The sources retrieved did not supply a prior fixed-model divergence construction; robustness work about perturbing priors is not a solution of this data-shift question. This is a scoped favorable priority assessment, not an exhaustive theorem of novelty.

### Atomic proof b6a2c196...

Independent reconstruction: take a dense free integer group on 1, an irrational gamma, and independent ell_k,h_k with ell_k-1<h_k<ell_k. Set w=1+ell, d=w-h in (1,2). All observations determine the prior coset. The baseline, decoy and high atoms in coset b+D have relative weights 1,1,B, at b,b+d,b+w. The noise independent integer coordinates have positive two-sided geometric masses, except the 1-coordinate whose even 2k mass a_k and odd 2k+1 mass epsilon_k are prescribed (all masses symmetrically paired). P(Z=2k)=a_k P(Z=0). Summability of nonzero geometric-coordinate probabilities both yields a.s. finite support in coordinates and ensures every individual atom of D has positive probability; hence each n-observation vector in a supported coset is positive-mass before and after the shift. Countably many separate singleton cosets give prior full support without affecting the calculation. The moment bound follows by multiplying geometric exponential moments: if q exp(|u|)<=1/2, E exp(|u C|)<=1+4q exp(|u|). The high atom prior weights meet B_k exp(w_k)<=2^(-k-10), so both priors have finite exponential moments. These are distribution-level bounds, not statements about a sequence of changing distributions.

The likelihood high/decoy differs only in the h coordinate, so at every observation the ratio is <=L=1/q_h. With B=L^(-k+1/2), n<k implies posterior high mass <=L^(-1/2). Uniformly the posterior increment over b is then <=2+w L^(-1/2)<=3. At a fixed n only finitely many remaining high locations can be arbitrarily large, so manipulated and ordinary means have finite exponential moments, including the singleton cosets. This checks the otherwise dangerous integrability step.

On E_k (true R=b, Z_1=2k and all other Z=0), after shifting by 1, all h residual coordinates under the decoy are +1 and those under the high atom are zero. The high/decoy odds are exactly B L^k>=4. High/baseline odds are B q_ell^k a_k/epsilon_k>=4; the first integer coordinate is 2k versus 2k+1 and subsequent -1 versus 0 have equal mass. Thus high posterior mass >=2/3. E_k has probability >=omega_k a_k c^k/3. All manipulated posterior increments over the coset base are nonnegative, so subtraction of the ordinary posterior expectation costs exactly the finite constant E[R-b(R)], not an uncontrolled opposite-sign tail. Choosing omega_k a_k c^k w_k >=6 A_k proves the claimed all-k growth. The probability law of the whole infinite observation sequence after a shift of the first noise is equivalent to the original (all noise atoms of D have positive mass). The sample mean reveals R a.s.; martingale convergence therefore gives consistency of both posterior sequences. No illicit conditional-expectation version, n-dependent model, or interchange of expectation and a.s. limit occurs.

### Smooth proof f300115...

Independently checked every stage:

* Positive dense convolution: the integer geometric shifts in sqrt(2),sqrt(3) give dense centers, with positive zero probability for all other coordinates. The prior filler with weights proportional to exp(-(|u|+|v|)^2) is positive, Schwartz, and has Gaussian upper tail. The shift inequality follows from reindexing one geometric coordinate (both directions). Since a high prior translate differs from the decoy by h_j, its posterior odds against the decoy are <=beta_j L_j^n; j>n gives the uniformly summable location-weighted tail. Filler translates similarly compare to the central prior bump. This supplies finite globally bounded m_n for every fixed n and a lower bound independent of future high locations.
* At sample size k, on the compact target observation set, integrating the high likelihood over x within delta/8 of r_0+w gives a lower bound C beta t^k delta^(1-k), with C>0 independent of a. The exponent in beta t^k is 3k^2+5k-2 in w. Normalizations cancel. The event probability is >=c_R(c_Z p)^k with fixed positive constants.
* To bound other prior mass, old shifts are truncated at C log a and the new integer coordinate at fixed J, with discarded mass below any prescribed power a^-K. Nonzero center differences (also after subtracting one) have either a nonzero h coefficient of order a^(k^2+2), a nonzero rational a coefficient, or a nonzero algebraic integer in the fixed old field after clearing denominator 3. Its norm is a nonzero integer; all other conjugates are O(log a), so separation exceeds 4/a. This is a finite-stage separation, not a false uniform gap in a dense group. The six rational parts are distinct and only the paired high peaks have exact difference 1. A pure truncated likelihood product must use that pair with identical geometric shift S for all observations. The two possible prior intervals lie near r_0+w-S and r_0+2a+1-w-S. For new shift coefficient j=0 and |S_old|<=w/4, other prior density is only Gaussian-tailed filler; for the remaining j=0 tail it is bounded with exponentially small old shift mass. For j!=0 the sum of geometric mass to kth powers is <=2q^k/(1-q^k), and q^k/beta=2^k sqrt(q)->0. This proves pure-other numerator negligible against the high numerator. In mixed likelihood terms, each discarded new factor has supremum O(a^-K); each old factor has exponential upper bound because all non-filler prior residuals are a bounded distance from a or a-w, at distance >=a/2 from hZ. Filler outside |x|<=a/4 has Gaussian-small mass; inside the same lattice-distance estimate holds. All other factors are uniformly bounded. These bounds cover all terms, including k=2, with no omission of the reflected pair.
* Uniform preservation: retain finitely many filler translates with omitted sum alpha K^k<=1/100. Strict positivity of stage density on the compact residual set provides a positive relative-error tolerance. Uniform telescoping perturbations are feasible because the new peaks' heights tend to zero and the new shift probability tends to zero. A multiplicative change less than (1+1/(100k))^k and greater than (1-1/(100k))^k preserves the high posterior lower bound after truncation. Omitted filler and future high odds compare to the central and decoy terms already retained. Thus final high probability >=4/5. Since p^k w>=a^2, event probability times high magnitude can exceed any desired A_k plus the finite negative lower and prior-mean bounds.
* All Schwartz seminorms and polynomial moments converge: new source peak derivative-weight bounds have exponent m+N+1-k in a, high peaks have w^(N-k-2) a^(m+1), with a>=2^k, w>=a^(k^2+2). The geometric sum has all moments by Minkowski and summability of |h|q^(1/p) for fixed p. Uniform density convergence identifies the convolution limit with its weak limit. Fisher information is bounded by the mixture sum using pointwise Cauchy--Schwarz; the summable scaled-bump bound is sum (p+t)delta^-2. Translating the first noise is smooth in L1 and m_n globally bounded, so M_n is smooth. At zero its derivative is E[e_n score(Z_1)], and exchangeability plus posterior mean squared-error comparison with the sample mean gives |M'_n(0)|<=sigma sqrt(I)/n. This uses L1 differentiability and the score's L2 integrability, not the stronger L2 differentiability of shift ratios. Equivalent latent laws again prove a.s. consistency.

No substantive flaw found. Both exact A5 proofs are mathematically complete for the fixed-shift divergence claim. In the atomic manuscript the L2 change-of-measure bound independently follows from E e_n=0, ||e_n||_2<=sigma/sqrt(n), and symmetrizing the centered iid likelihood ratios; the L2 norm of their average is ||w-1||_2/sqrt(n). The Gaussian sharp order is correct. The original source asks additionally about derivatives at fixed nonzero shifts; a moving-shift derivative blowup by the mean-value theorem alone does NOT settle that clause. The following new proof does.

## 2. New theorem: arbitrary prescribed contrast between two shifts at every sample size

Let (c_k,e_k), k>=2, be any sequence of distinct rational numbers in [1,2] (in each pair), and A_k any sequence of finite nonnegative numbers. There exist a single prior R and independent iid symmetric mean-zero noise Z, both with strictly positive Schwartz densities, all polynomial moments and finite location Fisher information, such that:

1. m_n is bounded on all R^n for each fixed n, M_n is smooth on R, and M'_n(0)=O(1/n).
2. M_k(c_k)>=A_k and M_k(c_k)-M_k(e_k)>=A_k for every k>=2.
3. For every fixed shift t, both posterior mean sequences converge a.s. to R.

In particular, choose infinitely many stages with c_k=1,e_k=3/2, and use the others to enumerate pairs of rational points in every rational open subinterval of (1,2), repeating each such interval infinitely often. Set A_k=k. Then M_k(1) does not tend to zero. Moreover the set

    {t in (1,2): limsup_{k->infinity} |M'_k(t)|=infinity}

contains a dense G_delta (in fact equals the intersection of the open dense sets described below). Thus there exist fixed nonzero shifts at which the derivative conjecture fails. Scaling R and Z together transports such a fixed positive shift to any prescribed positive shift; reflection gives the negative shifts. This is a separate refutation of the derivative clause, in the same smooth model as a refutation of the fixed-shift mean clause.

The essential new ingredient is an alternate-shift likelihood suppression estimate valid on a probability-1-o(1/w_k) set, not just an estimate on the rare target event.

### 2.1 Construction and parameters

Fix even normalized smooth bumps phi,psi supported on [-1,1],[-eta,eta], eta=1/20, positive in their interiors and of finite Fisher information (the standard exp(-1/(1-x^2)) bump and rescaling). Set d=1/3 and phi_delta(x)=delta^-1 phi(x/delta). Let G_q have integer mass gamma_q(j)=(1-q)/(1+q) q^|j|. Start with fixed independent shifts sqrt(2),sqrt(3), both with q=2^-12. Let the unnormalized prior start with unit weights psi(x),psi(x-d), and filler

    F_prior(x)=sum_{u,v in Z} alpha_uv psi(x-u sqrt(2)-v sqrt(3)),
    alpha_uv proportional to exp(-(|u|+|v|)^2), sum alpha=1.

This filler is positive Schwartz and bounded by C exp(-c x^2): a contributing term at x needs |u|+|v|>=(|x|-eta)/sqrt(3), and there are O(m+1) pairs at level m. The initial base noise is phi.

At stage k>=2 fix c=c_k,e=e_k. Let P_k be a new prime distinct from 2,3 and earlier primes; let m be the degree of the old multiquadratic field generated by earlier shifts' square roots and sqrt(2),sqrt(3). Choose integers D_k=m+2, P=k^2 D_k and W=kP+2. (The capital P without subscript is an exponent, not the prime.) For an integer a=a_k tending to infinity define

    h=a^W+sqrt(P_k),  w=d+h,
    delta=a^(-D_k),  p=a^(-P),  t=w^(-k-2),
    q=w^(-2k-4),  L=1/q,  beta=2^(-k) q^(k-1/2).

Add prior beta psi(x-w). Add the six noise bumps of width delta: at a,-a of mass p each; at a-w, a+c-w, w-a-c, w-a of mass t each. Add the independent shift h G_q. All directions and 1 are Q-independent by the independent prime square classes (average over the sign-change automorphisms in the multiquadratic field). Choose a>=2^k, q<=2^-20, w much larger than all earlier locations, and a>10 max_{j<k}(1+w_j+a_j). All later conditions are lower bounds on a or hold for all sufficiently large a.

Let f_k be the base bump sum, mu_k the law of all shifts through k, g_k=f_k*mu_k, and rho_k the prior through k. These are unnormalized densities, with normalizations in [1,2] for noise, [3,4] for prior by choosing each stage's added masses sufficiently small. In particular all stages can impose 2p+4t<=2^-k. All likelihood ratios are unaffected by normalization.

For any stage or final noise containing the independent coordinate h_j G_qj,

    g(v-h_j)<=L_j g(v), g(v+h_j)<=L_j g(v).

Indeed reindex j by one; consecutive geometric masses have ratio at most L_j. Let I_y(r)=int psi(x-r) prod_i g(y_i-x) dx. The high odds against the decoy satisfy I_y(w_j)<=L_j^n I_y(d). Filler odds against the central bump similarly satisfy I_y(u sqrt(2)+v sqrt(3))<=K_uv^n I_y(0), K_uv=2^(12(|u|+|v|)). For each n the filler absolute first-moment bound

    B_n=sum alpha_uv K_uv^n (|u sqrt(2)+v sqrt(3)|+eta)

is finite. The negative part of every posterior mean is bounded by D_n^*=eta+B_n, since high and decoy components are supported on the positive half-line. For j>n, beta_j L_j^n<=2^-j sqrt(q_j), with (w_j+eta)beta_j L_j^n<=2^(1-j). Hence every fixed n has a uniform absolute bound on m_n, by adding the finite first n high locations. The denominator is positive and finite by the same comparisons and compact individual supports; the absolute first moment numerator is finite as well. These statements also hold for all finite stages.

### 2.2 Target-shift amplification (full stage estimate)

All constants in this section and Section 2.3 may depend on k, c,e and previously fixed stages, but not a. Let mu_old denote the finite old shift law and g_old=f_{k-1}*mu_old. The finite old shift sum has an exponential moment, and hence tails <=C exp(-b x), by the geometric series for each coordinate. Also

    c_0 exp(-C_0 |v|) <= g_old(v) <= C_1 exp(-b_1 |v|).

For the upper bound use compact support and bounded height of f_{k-1} and the tail of mu_old. For the lower bound choose the integer multiple of sqrt(2) nearest v; its distance is <=sqrt(2)/2<1, so the initial phi term is bounded below there. Require all other old coordinates zero (positive probability) and use the mass gamma_q of that nearest coordinate. This also proves strict positivity at every finite stage.

Consider true R=r_0 drawn from the central bump with |r_0|<=eta/4, all k noises from the positive source bump with residual deviations delta z_i, |z_i|<=1/8, and every geometric coordinate zero. The target-shift manipulated data have

    y_i=r_0+a+delta z_i+c 1_{i=1}.

Call the compact set of such y Y_c. Integrate the high component likelihood over x in [r_0+w-delta/8,r_0+w+delta/8]. The prior bump is uniformly bounded below and all residuals lie within delta/4 of a-w or a+c-w. The probability of zero geometric shift is at least 1/2, by the sum of nonzero-coordinate probabilities (q_j<=2^-20 and w_j>=2^j with the displayed q_j). Thus its numerator is uniformly

    H(y)=beta I_y(w)>=C beta t^k delta^(1-k).                 (1)

This is a fixed inverse power of a up to constants, since beta t^k=2^-k w^(-(3k^2+5k-2)).

Truncate old integer coordinates to C_T log a and new coordinate to fixed J. Choose C_T,J so discarded probability tau is smaller than any prescribed a^-K, in particular tau=o(beta t^k delta^(1-k)). This follows from geometric tails and q being a fixed power of a up to constants. Distinct translated new centers, and their nonzero differences after subtracting c, are separated by >4 delta for large a. In fact their differences are A a + C + v h + sum v_j h_j, with A in {0,+/-2}, C one of a fixed finite rational set, v bounded, old v_j=O(log a). If v!=0 the h term dominates; if v=0,A!=0 the a term dominates. Otherwise multiply by a fixed common denominator to get an algebraic integer in the old field; if nonzero its norm is a nonzero integer, the other conjugates are O(log a), and its absolute value is at least C'(1+log a)^(-(m-1))>4delta. The exact rational parts of centers are a,-a,a-d,a+c-d,-a-c+d,-a+d. For large a they are distinct, and exact difference c occurs only in a high pair, with identical total shift S, since c in [1,2], d=1/3, and Q independence forces matching direction coefficients. No source-to-high rational part difference within one +/-a group equals c, since those differences have magnitudes d or c-d.

Write g_k=s+u+o, truncated new, discarded new, and old contributions after convolution with mu_k. All have bounded suprema uniformly in a: new peak heights are O((p+t)/delta)=o(1), old finite f is bounded. The discarded part has supremum O(tau). For old part o(v)=sum_j gamma_q(j)g_old(v-jh), on every residual from Y_c and a non-filler prior bump (including current high), the distance to hZ is >=a/2 for all large a; the same holds for filler |x|<=a/4. The remaining filler mass is O(exp(-b a^2)). Thus every mixed likelihood term containing u or o integrates over rho_k to O(tau+exp(-b'a)), negligible compared with (1). There are 3^k terms.

For the pure truncated product, all unshifted observation residuals must use the same bump; the first must use its translate by c. Separation and the exact rational-part classification force a high pair with identical S=S_old+jh. The two possible intervals for x have length <=2delta near

    r_0+w-S,  r_0+2a+c-w-S.

On these the product is at most (C t mu_k(S)/delta)^k. Since shift coordinates are unique, sum over all S for an upper bound. Delete the current high bump from the prior. If j=0, |S_old|<=w/4, both intervals are outside [-w/2,w/2] and other prior is only Gaussian-small filler. For j=0, |S_old|>w/4, use bounded prior and sum of mu_old(S)^k <= tail mass. For j!=0, sum of mu_k(S)^k <=2 q^k/(1-q^k) by factorization. The other numerator from the pure truncated product is therefore at most

    C t^k delta^(1-k) (exp(-b w^2)+exp(-b' w)+q^k).

After division by (1) this tends to zero because q^k/beta=2^k sqrt(q). The stage posterior high mass on Y_c is >=9/10 for all large a. This rederives the target amplification for arbitrary rational c in [1,2] and the narrower widths needed next.

### 2.3 Alternate-shift suppression: pointwise improved ratio

Set F=(f_{k-1}+f_new)*mu_old, so g_k(v)=sum_j gamma_q(j) F(v-jh). Reindex:

    g_k(v-h)=q g_k(v)+(q^-1-q) sum_{j>=1} gamma_q(j)F(v-jh).

Equivalently the excess above q g_k(v) is bounded by sum_{j>=1} gamma_q(j-1)F(v-jh). This follows exactly from |j-1|=|j|+1 for j<=0 and |j|=|j-1|+1 for j>=1. In the range |v|<=2a, all contributions to this excess are exponentially small in h except possibly the two negative high-pair bumps at j=1. Indeed, the old F part has exponential tails, source centers are +/-a, positive high centers near +h, and for j>=2 negative high centers near -h have distance >=h/2 from v-jh. A new bump at center b convolved with mu_old is bounded at such a point by its bounded height times P(|S_old|>=h/2-delta); the latter is exponentially small. Sum with the weights gamma_q(j-1), whose sum for j>=1 is <=1. Constants can be uniform over all j>=1.

For the two exceptional j=1 bumps the centers in the v variable are a-d+S_old and a+c-d+S_old. Let T=ceil(C_T' a) with a large constant C_T', and define E_a to be the union of closed delta-neighborhoods of those centers with all old integer coordinates <=T in absolute value. Outside E_a their contributions use only the discarded old coordinates, whose total mass is <=C exp(-b T). Their heights are bounded. The lower estimate on g_old gives

    g_k(v)>=gamma_q(0)g_old(v)>=c exp(-C_0 |v|).

Choose C_T' so b C_T'>2C_0+1. For |v|<=2a outside E_a, the excess divided by g_k(v) is then o(q), since q is polynomially small in a and the numerator error is exponential in a. Hence

    g_k(v-h)<=2q g_k(v)   (|v|<=2a, v not in E_a).             (2)

Additionally (2) holds for every |v|<=B log a for any fixed B, without the E_a restriction: the exceptional centers there require |S_old|>=a-O(log a), so their excess is exponentially small in a; the denominator is only polynomially small by the same lower estimate. All these estimates hold for large enough a. The unrestricted ratio bound L still holds at every v.

### 2.4 Alternate-shift suppression on likely latent data

Let T_0=C log a, C large to be chosen. In the stage-k normalized model call data good if:
* the true prior component is not the current high one and |R|<=T_0;
* each noise base label is either old or one of the two source bumps at +/-a (not one of the four current high bumps);
* each new h coordinate is zero and all old integer coordinates have absolute value <=T_0.

This is a compact latent-support condition with finitely many possible discrete labels and shift coordinates (the prior value ranges over a compact interval). The corresponding alternate-shift data Y_e form a compact set. For fixed k the bad probability is bounded by

    P_k(bad)<=beta+C_2 exp(-b_2 T_0^2)+k(4t+2q+C_3 exp(-b_3 T_0)).

Here the Gaussian tail applies to the filler; all previous non-filler prior supports are bounded independently of a and lie inside [-T_0,T_0] for large a. Old base supports are fixed compact sets. Choose C so w P_k(bad)->0, possible because W is a fixed exponent at this stage, and w beta,w t,w q->0.

Fix a good manipulated y at shift e. In the decoy integral x=d+u, |u|<=eta, put v_i=y_i-d-u. All |v_i|<=2a for large a. If any observation had an old base label, the corresponding |v_i|=O(log a), hence (2) applies to that factor. Otherwise all observations came from the two source bumps, so

    v_1-v_2=(sigma_1-sigma_2)a+e+S_1-S_2+delta(z_1-z_2),
    sigma_i in {+1,-1}, |z_i|<=1,

where S_i are old shifts with coordinates <=T_0. If both v_1,v_2 belonged to E_a, their difference would also equal

    j c + S'_1-S'_2 + delta(z'_1-z'_2),
    j in {-1,0,1}, |z'_i|<=1,

with old shift coordinates <=T. Subtracting, the fixed rational part (sigma_1-sigma_2)a+e-jc is nonzero for all large integral a: opposite signs give +/-2a, same signs use e>0 and e!=c. Thus the difference of the center expressions is nonzero by Q independence. After clearing the fixed rational denominators of c,e, it is a nonzero algebraic integer in the old field with every conjugate O(a) (old coordinates <=2T+2T_0). The norm product gives absolute value >=C' a^(-(m-1)), which exceeds 4delta because D_k=m+2. This contradicts the deviations. Consequently at least one of v_1,v_2 is outside E_a. The argument works for every u in the decoy bump, even if the improving index depends on u.

In all cases at least one of the k pointwise ratios is <=2q and all are <=L. With the high bump obtained by shifting the decoy variable by h, integration gives

    I_y^k(w)<=2q L^(k-1) I_y^k(d),  y in Y_e.

Thus stage-k posterior high mass is <=2 beta q L^(k-1)=2^(1-k) q^(3/2). In particular

    (w+eta)(4 beta q L^(k-1)+P_k(bad)+w^-2) -> 0.             (3)

This is the crucial contrast with Section 2.2. The much narrower width a^(-D_k) permits a linear-in-a truncation in the norm separation, so the discarded density is exponentially smaller than the *lower* bound on the denominator. A log-a truncation with the original width alone would not justify (2).

### 2.5 Simultaneous preservation of both estimates

After stage k, fix finitely many filler translates with omitted sum alpha_uv K_uv^k<=1/100. Retain the central and decoy prior bumps and all high bumps through k. On Y_c and this finite retained prior, and on Y_e and the two decoy/high bump supports, all residuals form compact sets. Choose R_k enclosing them, and set epsilon_k=min_{|v|<=R_k}g_k(v)/(100k)>0. At each later stage l>k require

    ||g_l-g_{l-1}||_infinity <= 2^(-(l-k)) epsilon_k,
    beta_l + k(2p_l+4t_l+2q_l) <= 2^(-(l-k)) w_k^-2.

Also require ||g_l-g_{l-1}||_infinity<=2^-l. Each is feasible together with the other stage requirements, since beta_l,p_l,t_l,q_l all tend to zero and

    ||g_l-g_{l-1}||_infinity
      <=2 P(G_{q_l}!=0)||g_{l-1}||_infinity + ||f_new_l||_infinity ->0.

There are only finitely many constraints at any stage.

The resulting g is the uniform limit of g_k and equals the final convolution, as justified in Section 2.6. For fixed k the residual relative errors on the compact sets are <=1/(100k), so likelihood ratios change by a factor at most ((1+1/(100k))/(1-1/(100k)))^k<2. The target posterior lower bound after finite prior truncation and replacing g_k by g is at least (9/10)((1-1/(100k))/(1+1/(100k)))^k>0.87. Omitted filler numerator <=I_y(0)/100 and future high numerator <=I_y(d)/100 because sum_{j>k} beta_j L_j^k<=sum 2^-j sqrt(q_j)<1/100; both comparison components are retained. The final target high posterior probability is therefore >=4/5 on Y_c.

For alternate data Y_e, the final posterior high mass is <=4 beta q L^(k-1). The total probability of any future prior label, future noise base label, or nonzero future geometric coordinate among k samples is <=w_k^-2 by the second induction constraint and the union bound (normalizations are >=1). Conditional on no such future labels/coordinates, the distribution of old latent labels and draws is exactly the stage-k normalized distribution: prior and base labels condition to their old normalized sums, and independent geometric coordinates retain their distributions. Thus final bad probability <=P_k(bad)+w_k^-2. By (3), choose a so the final expected contribution of the k-th high component to the alternate manipulated posterior is <=1. This requirement holds for every possible future extension satisfying the displayed constraints.

All other contributions to the alternate posterior have upper bound independent of the current a: previous high, central and decoy locations are bounded by C_k^old, the filler absolute contribution <=B_k, future high location-weighted posterior <=2. Hence

    E m_k(X_1+e,X_2,...,X_k) <= U_k:=C_k^old+B_k+3.

There is a universal upper bound C_R on E|R| independent of all stage choices: fixed components have fixed finite first moments and sum_j beta_j(w_j+eta)<=2 sum 2^-j. Consequently M_k(e)<=U_k+C_R.

On the target event (central prior core, all source bumps at +a, zero total shifts), final probability is >=c_R(c_Z p)^k with fixed positive constants by the prior/noise normalization bounds and probability >=1/2 of zero total shift per noise. The posterior mean there is >=w/2-D_k^* by the high mass >=4/5; elsewhere it is >=-D_k^*. Hence

    M_k(c)>=c_R(c_Z p)^k w/2 -D_k^*-C_R.

Since p^k w>=a^(W-kP)=a^2, choose a large so this lower bound >=A_k+max(0,U_k+C_R). This proves both inequalities of the theorem by induction, including arbitrary prescribed growth of the contrast. In particular, we have not assumed the alternate expectation small merely because it lacks the target rare event.

### 2.6 Regularity and consistency of the final distributions

The source peak weighted derivative seminorm (derivative m_0, polynomial weight N) is <=C a^(N+(m_0+1)D_k-P), with P=k^2 D_k. For fixed m_0,N, the exponent is at most -k for all sufficiently large k; a>=2^k gives summability. High peaks contribute <=C w^(N-k-2) a^((m_0+1)D_k), likewise summable since W=kP+2. Thus base f is Schwartz by convergence in every seminorm. The prior is Schwartz by the filler bound and sum beta_k(1+w_k)^N finite for each fixed N. Geometric shifts are a.s. finitely nonzero and for each r>=1, E|G_q|^r<=C_r q for q<=1/2, so sum |h_j| q_j^(1/r)<infinity; Minkowski and Fatou give all moments of mu. Differentiating the convolution and using (1+|x|)^N <=(1+|x-S|)^N(1+|S|)^N shows g=f*mu Schwartz. The base sums converge in L1 and shifts a.s.; their convolutions converge weakly to f*mu, so the uniform limit from the induction is exactly g (continuous densities of the same weak limit). Both densities strictly positive by the dense fixed shifts or filler. Symmetry of all noise bumps and shifts gives E Z=0.

Fisher information of a mixture is at most its weighted Fisher sum (Cauchy--Schwarz pointwise followed by integration; locally uniform derivative convergence here). The base noise weighted scaled-bump sum is bounded by C(1+sum (p_k+t_k)delta_k^-2), finite since P=k^2 D_k and W>=kP. Convolving with a mixture of translations does not increase Fisher information; prior translates of psi have bounded weighted Fisher sum. This proves finite location Fisher information for both.

The uniform posterior bounds in Section 2.1 prove canonical m_n finite, bounded everywhere. Translation of a Schwartz density is C-infinity in L1, hence the expectation M_n is smooth for each fixed n by changing the law of only Z_1, with the bounded m_n as integrand. At zero derivative equals E[e_n score(Z_1)] with e_n=m_n(X)-R, since the R term integrates to zero. Exchangeability and E score=0 give

    |M'_n(0)| <= ||e_n||_2 ||n^-1 sum_i score(Z_i)||_2
                <= sigma sqrt(I(g/||g||_1))/n,

using comparison with the sample mean for ||e_n||_2. Square integrability is automatic. Finally the sample mean converges a.s. to R, so ordinary posterior martingale convergence gives m_n(X)->R a.s. A fixed translation of the first noise has equivalent law by strict positivity, so shifted posterior consistency also holds for every fixed t (each t individually, no simultaneous uncountable-a.s. claim). This finishes the construction.

### 2.7 Fixed derivative shifts, not moving shifts

Take A_k=k and infinitely often choose c_k=1,e_k=3/2. For the remaining stages choose c_k,e_k from each rational open interval inside (1,2), visiting every such interval infinitely often. For every N>=1 the set

    U_N = union_{k>=N} {t in (1,2): |M'_k(t)|>N}

is open by smoothness and dense: in any given open interval pick a rational subinterval, then k>N with both c_k,e_k therein and contrast >=k. The mean-value theorem gives an intermediate point with |M'_k|>=k/|c_k-e_k|>N. Baire's theorem for the open interval yields dense G_delta intersection of all U_N. Membership implies unbounded derivative along k->infinity. This proves the claimed fixed-shift derivative failure. For prescribed t_0>0, take any such t_* and rescale R,Z by t_0/t_*; M_n^new(t)=(t_0/t_*)M_n(t t_*/t_0), so derivative at t_0 equals old derivative at t_*. Reflection preserves the class and gives the result for negative t_0. No claim is made that the bad derivative sign is always positive or that every shift in one model fails.

## 3. Formal evidence and scope

The local Lean 4.36.0-rc2 file [PosteriorShiftCoreAgent52.lean](../sims/PosteriorShiftCoreAgent52.lean) kernel-checks the two integer geometric reindex identities, finite rational likelihood-product monotonicity and the one-improved-factor inequality (cross-multiplied, with all nonnegativity hypotheses), and the natural-number exponent identity for q=s^2 yielding q^(3/2). The real-valued analogue follows by the same finite multiplication argument; no claim of Lean formalization of real analysis, probability, algebraic norms, or Baire category is made. Local axiom output contains only propext, Quot.sound and (for rational product lemmas) Classical.choice; no sorryAx. The analytic proof above is the main evidence and is independently reviewable.

The two A5 manuscripts are independently accepted by this reviewer. The new contrast/derivative theorem is an author-level strengthening that closes the mathematical derivative frontier if accepted by independent reviewers. It is not a second original-problem count. In particular M'_n(0)=O(1/n) remains compatible with failure on a residual set of nonzero shifts. For the original fixed-shift conjecture the second distinct reviewer and final scoped priority assessment remain outstanding.
