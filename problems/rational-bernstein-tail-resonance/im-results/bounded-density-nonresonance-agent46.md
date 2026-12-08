# Sharp bounded-density rational Bernstein theorem throughout the nonresonant range

Agent 46, 8 December 2026. Author-level analytic companion to Nielsen, arXiv:2612.06542v1, Problem 5.3.1(b). Independent review and scoped external priority requested; no additional original-problem count.

## 1. Statement

Let d>=2, N>1 real, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p, alpha=2N, and gamma=beta-alpha. Use the source annular Schwartz cutoff phi and the norm

    ||F||_B^tau = sum_(t in 2^Z) t^(-s tau)||phi_t*F||_tau^tau,
    phi_t(x)=t^(-d)phi(x/t).

For every fixed integer M>=1, consider common-width sums F=sum_(y in Y)c_y Phi(.-y), Phi(x)=(1+|x|^2)^(-N), with distinct centers Y, |Y|<=n, and at most M centers in every closed unit ball. We restrict to F in L_p, not to individually L_p atoms.

**Theorem.** If gamma is not a nonnegative integer, then

    ||F||_B <= C_(d,N,p,s,M,phi) n^(s/d)||F||_p.                 (1)

The power is sharp, in the sense that the supremum for at most n atoms is >=c n^(s/d) for all sufficiently large n, even with M=1. The conclusion also holds for a partition into clusters of bounded cardinality, bounded diameter, and fixed positive intercluster separation; the number of clusters may replace n. No bound on overall center diameter and no lower separation within the clusters is assumed.

At gamma=K a nonnegative integer the A18 logarithmic construction already gives infinity for n>=K+2 even with M=1: take its nodes at 0,3e_1,...,3Ke_1,3Le_1, keeping its divided-difference coefficients in the original integer coordinate. The proof in [A18](critical-tail-counterexample-agent18.md) is unchanged, with the discrete mth moment multiplied by 3^m, fixed derivative and near-cluster constants changed, and the same log L powers. Thus the finite sharp-order versus infinite dichotomy is complete for this subclass. The unrestricted-density fixed-width and arbitrary-width optimal powers remain open off resonance.

For alpha>beta, (1) is the existing [bounded-local-density theorem](bounded-local-density-agent46.md), frozen proof blob 4f6291179bade5251599e85de72e2ea9b699d5a2. Here we resolve exactly its missing alpha<beta, gamma noninteger range. In fact the new large-scale mechanism is an abstract compact-support theorem, with a linear-in-n count rather than the previous O(n^(7/2)) effective cubes.

## 2. A compact-support coarse-scale theorem

Suppose 0<alpha<beta=d/p<d, lambda=d-alpha, gamma=beta-alpha>0 is nonintegral, k=floor(gamma), and tau is as above. Let nu be a compactly supported smooth density with support contained in the union of n closed unit balls centered at a finite set Y (no separation assumption). Suppose g in L_p satisfies D^lambda g=nu in the weak sense

    integral nu(y) f(y)dy = integral g(y) D^lambda f(y)dy
    for f smooth and compactly supported,

where D^lambda has Fourier multiplier |xi|^lambda (complex bilinear distribution convention). Let psi_t, dyadic t>=1, be any uniformly Schwartz family: all fixed Schwartz seminorms are bounded independently of t. Then

    (sum_(t>=1) t^(-(s+alpha)tau)
       || integral psi_t((.-y)/t) nu(y)dy ||_tau^tau)^(1/tau)
       <= C n^(s/d)||g||_p.                                  (2)

The uniform seminorms needed are finite in number. This estimate does not need any annular Fourier support for psi_t, nor a pointwise coefficient bound for nu.

### 2.1. Local test estimates and weak counting

Write H=M_HL g, the centered Hardy--Littlewood maximal function of |g|; ||H||_p<=C_p||g||_p for p>1. A fixed-scale test of the form f(y)=h((y-z)/t), h supported in a fixed ball and with a fixed sufficiently high C^m norm at most U, satisfies

    |D^lambda f(y)| <= C U t^(-lambda)(1+|y-z|/t)^(-d-lambda).
                                                                    (3)

To prove this at scale one, split |xi|^lambda hat h(xi) into smooth dyadic shells r~2^(-j), j>=0, and a smooth high-frequency piece. On each small shell derivatives of order a are bounded by C U r^(lambda-a) using the bounded compact support and Fourier derivatives of h. Rescaling and integrating by parts gives kernel bound C_L U r^(d+lambda)(1+r|y|)^(-L). Sum with L>d+lambda, splitting at r|y|=1. The high-frequency piece has as much decay as needed, by integration by parts and the sufficiently high C^m bound on h. This proves (3); scaling supplies the displayed powers. It also covers even-integer lambda, where the operator is local. For the pairing estimate, sum (3) over dyadic annuli centered at any u with |u-z|<=C_0 t; each annular integral of |g| is bounded by the appropriate ball volume times H(u). Since lambda>0, the resulting geometric series converges:

    |nu(f)| <= C U t^alpha H(u) for every such u (a.e.).       (4)

For the half-open grid cubes Q=t(l+[0,1)^d), l in Z^d and t=2^j>=1, define B_Q=t^beta ess inf_Q H. For any a>0,

    #{Q:B_Q>a}
      = integral sum_(Q:B_Q>a) 1_Q(x)/|Q| dx
      <= integral sum_(j>=0: 2^(j beta) H(x)>a) 2^(-jd) dx
      <= C_d a^(-p)||H||_p^p.                                (5)

The last inequality is the geometric series starting at the first qualifying j, including when that j is zero; d=p beta. Thus the full multiscale coefficient family is weak ell^p, not necessarily strong ell^p. In particular any finite list of L such observations with multiplicity bounded by a fixed constant has

    sum B_Q^tau <= C L^(1-tau/p)||g||_p^tau.                  (6)

Indeed the decreasing rearrangement satisfies B_(r)<=C||g||_p r^(-1/p), and sum_(r<=L) r^(-tau/p)<=C L^(1-tau/p), since tau<p. This avoids a false Carleson packing assumption: the total volume of active cubes can be large across many filled scales.

### 2.2. Linear compressed geometry, including large dense components

Fix A=100(1+sqrt(d)). At dyadic t>=1 form the graph on Y joining centers at distance <=A t. Its component sets C coarsen with t. Distinct components have all pairwise center distances >A t. The distinct component sets over all levels form a laminar forest with at most 2n-1 members: add the missing singleton leaves, and every nonsingleton has at least two maximal proper children. A component set persists on one contiguous interval of dyadic levels.

Call C good at t if diam(C)<=t and bad otherwise. Its good levels form a terminal contiguous interval of its lifetime, possibly empty or infinite; for a nonempty interval denote the first scale a_C and the last b_C (allow b_C=infinity). There are at most 2(2n-1) finite good endpoints, counted with multiplicity.

Choose a fixed smooth partition of unity chi_(t,l)(y)=chi(y/t-l) with support in a fixed enlargement of the grid cube t(l+[0,1)^d), all derivatives of scaled chi uniformly bounded. For example take a compact smooth bump equal to 1 on [0,1]^d, supported in [-1,2]^d, and divide its integer translates by their positive periodic sum. Call a grid cell active for a bad C if its cutoff support meets the union of unit balls of C. Such a cutoff cannot meet the support balls of any other component by the choice of A.

**Claim: the total number of active bad cells over all dyadic t>=1 is O_d(n).** Choose one spanning tree T of the complete weighted graph on Y by Kruskal's algorithm, with edge lengths ell_e. At every threshold At, the forest of accepted edges of length <=At has exactly the threshold graph's components: every skipped edge already had a path of no-longer edges when it was considered. For a component C let L_C be the sum of lengths of its subtree at that threshold. Then L_C>=diam(C)>t for bad C. A depth-first tour of this subtree has length 2L_C; sample it at arclength steps t, including endpoints, to cover every center by O(1+L_C/t) balls of radius t. Enlarging those balls by the fixed cutoff radius plus 1 covers all active grid-cell centers, with O_d(1) cells per sampled ball. Thus a bad C has O_d(L_C/t) active cells. Sum over components and then scales. Each tree edge contributes at most

    sum_(t in 2^Z, t>=1, ell_e<=At) ell_e/t <= 2A.

It follows that the total is O_d(n-1). This argument has no log(n), diameter, or number-of-levels loss; long chain-like components are charged to the actual edge lengths, not to their cardinality repeatedly.

### 2.3. Bad cells

Let z be a bad active cell's center and Q its grid cube. In the convolution in (2) pair nu with

    f(y)=chi_(t,l)(y) psi_t((x-y)/t).

The scaled test is supported in a fixed ball about z, and its C^m norm is <=C_L(1+|x-z|/t)^(-L) for every L, by the uniform Schwartz bounds and bounded support. No other component contributes to this test. By (4), for all u in Q, its value has modulus <=C_L t^alpha H(u)(1+|x-z|/t)^(-L). Equivalently this is

    C_L t^(-gamma) B_Q (1+|x-z|/t)^(-L).                      (7)

These are the bad-scale observations; their total count is linear by the preceding claim.

### 2.4. Good components: two endpoint moments

Fix a good component set C with interval [a,b]=[a_C,b_C] and choose z_C in C. Let nu_C be the restriction of nu to its support balls, isolated from other balls at every good scale. More precisely choose a smooth cutoff equal to one on the union of C's balls and zero near all other balls at the first good scale; it defines a fixed density independent of the chosen cutoff. At every good t the support of nu_C lies in B(z_C,2t), and all other support is outside B(z_C,4t). For each finite endpoint R=a or b, let Q_R be the dyadic grid cube of side R containing z_C, with B_R=B_(Q_R).

For every multiindex sigma of degree j<=k, testing with a fixed bump equal to one on B(z_C,2b), supported in B(z_C,3b), times ((y-z_C)/b)^sigma, gives from (4)

    |m_sigma| <= C b^(j-gamma) B_b,
    m_sigma=integral (y-z_C)^sigma nu_C(y)dy.                 (8)

If b=infinity, use the same test at arbitrary good R; B_R<=||H||_p and j<gamma imply m_sigma=0 as R->infinity. This also proves global low moment cancellation when the full support component persists to infinity.

For t in the interval, Taylor-expand psi_t((x-y)/t) in y about z_C through total degree k. The polynomial contributions, after multiplying by t^gamma, are bounded by

    C_L (t/b)^(gamma-k) B_b (1+|x-z_C|/t)^(-L),              (9)

with this term omitted if b=infinity. Indeed each monomial has coefficient bounded by C t^(-j) times the Schwartz envelope; (8) gives the individual exponent gamma-j>=gamma-k>0.

For the remainder, multiply by a cutoff equal to one on B(z_C,2a), supported in B(z_C,3a). In normalized u=(y-z_C)/a coordinates the remainder of psi_t((x-z_C)/t-(a/t)u) after order k has C^m norm

    <= C_L (a/t)^(k+1)(1+|x-z_C|/t)^(-L).

For derivatives through order k this is Taylor's theorem applied to the differentiated function, and higher derivatives gain at least k+1 factors a/t. All intermediate shifts have bounded normalized length since a<=t. The product rule with the fixed bump preserves the bound. Applying (4) at scale a and multiplying by t^gamma yields

    C_L (a/t)^(k+1-gamma) B_a (1+|x-z_C|/t)^(-L).            (10)

Together (9)-(10) bound the full good-component convolution by t^(-gamma) times a spatial envelope and coefficient

    b_(C,t) = (a/t)^(k+1-gamma) B_a +
               1_(b finite)(t/b)^(gamma-k) B_b.              (11)

Both exponents are strictly positive. Consequently sum over the good interval of b_(C,t)^tau is <=C_(gamma,tau)(B_a^tau+B_b^tau), omitting the infinite endpoint. This follows by the two geometric series and (u+v)^tau<=max(1,2^(tau-1))(u^tau+v^tau). No cancellation estimate for the magnitudes of individual point coefficients was used.

### 2.5. Spatial synthesis and completion of (2)

At any t, write the convolution as the sum of the good-component terms and bad-cell terms. The latter exactly partition the bad support by chi, and good terms use entire separated components. The grid centers of bad cells are t-separated; good representatives are >At apart from one another and at least (A-C_d)t from active bad grid centers. The resulting centers have uniformly bounded packing at scale t. Equations (7), (9), (10) bound the weighted convolution by

    C t^(-s-alpha-gamma) sum_z b_z (1+|x-z|/t)^(-L)
      = C t^(-d/tau) sum_z b_z (1+|x-z|/t)^(-L).

Here b_z is B_Q for a bad cell and (11) for a good component. For tau>=1 take L>d and apply weighted Holder: (sum b_z w_z)^tau <= (sum w_z)^(tau-1)sum b_z^tau w_z, where sum w_z is uniformly bounded by packing. Integrate in x; the integral of each weight is C t^d. For tau<1 use pointwise tau-power subadditivity with L tau>d instead. In either case the tau-power of the weighted L_tau norm is <=C sum_z b_z^tau.

Now sum in t. All bad observations and finite good endpoints together number O_d(n). Their association to the grid cubes in (5) has bounded multiplicity: at a fixed t one bad observation per cell, distinct good representatives from distinct components are far more than a cube diameter apart, and a one-level good interval may use the same endpoint twice. Thus (6) and (11) prove (2), since 1/tau-1/p=s/d. This completes the abstract theorem.

## 3. Application to common-width rational sums

Assume the missing range alpha<beta, gamma nonintegral. Combine coincident centers. Use bounded clusters C as in the previous proof (a component for edges of length <1/(M+1) contains at most M centers by the connected-subtree argument). Let z_C be a representative and

    A_C=sum_(|sigma|<=M-1)| sum_(y in C)c_y (y-z_C)^sigma |.

The earlier [local moment recovery theorem](bounded-local-density-agent46.md), Sections 2--4, valid for every N>0 and F in L_p, gives

    (sum_C A_C^p)^(1/p)<=C||F||_p,                           (12)
    |mu_C(f)|<=C A_C max_(|sigma|<=M-1) sup_(conv C)|partial^sigma f|,

where mu_C=sum_(y in C)c_y delta_y. The second statement is Kergin interpolation on the M nodes; its coefficients are controlled by finite derivatives without inverse collision distances. The first uses compact zero-mean tests isolating those moments, a fixed large-frequency truncation followed by Fourier division by the positive rational transform, and a Schur-half error. Both are proved there with no alpha>beta assumption.

Take integer K>d+1 and choose a smooth compactly supported eta of mass one, supported in B(0,1), all moments of positive total degree <=K zero. Such a signed eta exists: start with a compact smooth mass-one bump of sufficiently small support and take a linear combination of K+1 distinct positive dilations, with coefficients solving sum a_i r_i^j=1_(j=0) for 0<=j<=K (Vandermonde). This simultaneously kills every moment of total degree j. Put mu=sum_C mu_C, nu=eta*mu, F_lo=Phi*nu=eta*F and F_hi=F-F_lo.

The support of nu is in the n unit balls required in (2). Also ||nu||_p<=C||F||_p: the second inequality (12) applied to translates of eta bounds |eta*mu_C(x)| by C A_C times the indicator of a fixed-radius ball about z_C, and the separated representatives have bounded overlap. The same argument with Schwartz or integrable power envelopes uses the weighted Holder packing bound.

### 3.1. Uniform Riesz-potential recovery

The transform G=hat Phi, away from zero, is positive with Laplace representation

    G(xi)=c integral_0^infty v^(-lambda/2-1)
                         exp(-v-|xi|^2/(4v))dv,
    lambda=d-alpha>0.

At r=|xi|<=1, v=r^2 u shows G(xi) is comparable to r^(-lambda): the upper integral is finite (lambda>0) and the lower follows from u in [1,2]. Differentiating the Gaussian and absorbing its polynomial factors gives |partial^sigma G(xi)|<=C_sigma r^(-lambda-|sigma|); equivalently substitute v=r^2 u in the derivative bound. By the product rule and positivity, all derivatives of r^(-lambda)/G satisfy the Mikhlin bounds C_sigma r^(-|sigma|). Away from zero G is smooth positive.

Choose a smooth frequency cutoff chi=1 near zero, of compact support. Define g in L_p as the sum of the Fourier multipliers

    m_0(xi)=chi(xi) |xi|^(-lambda) hat eta(xi)/G(xi) on F,
    m_1(xi)=(1-chi(xi)) |xi|^(-lambda) on nu.

Both satisfy the classical Mikhlin multiplier theorem (p>1; derivative bounds through floor(d/2)+1 suffice). Hence ||g||_p<=C(||F||_p+||nu||_p)<=C||F||_p. Away from xi=0 its transform is exactly |xi|^(-lambda) hat nu. We spell out the distribution interface to avoid assuming away a polynomial ambiguity. For compact smooth f replace it by f_epsilon=f-chi_0(D/epsilon)f with chi_0=1 near zero, compact smooth. The Fourier pairing with D^lambda f_epsilon is supported away from zero and gives the required identity. The removed test has sup norm O(epsilon^d), so its pairing with the finite L1 density nu tends to zero. The D^lambda of that removed test has L_(p') norm O(epsilon^(lambda+d/p)), by scaling the inverse transform of |xi|^lambda chi_0(xi) hat f(epsilon xi) and the uniform shell bound used for (3). Its pairing with g tends to zero. Thus D^lambda g=nu in exactly the weak sense of Section 2.

### 3.2. The large-scale blocks of F_lo

For t>=1 define psi_t by the compact annular transform

    hat psi_t(eta') = t^(alpha-d) hat phi(eta') G(eta'/t).

The preceding symbol bounds make this a uniformly Schwartz family: every fixed derivative is uniformly bounded on the fixed annulus, and repeated integration by parts gives arbitrary spatial decay. The scaling identity is phi_t*Phi(x)=t^(-alpha)psi_t(x/t). Therefore the left side of (2) is exactly the coarse part of ||F_lo||_B. It is <=C n^(s/d)||F||_p.

### 3.3. Remainder and fine scales

For H_0=Phi-Phi*eta, Taylor-expand Phi at x with shifts in the unit ball through order K. The moment cancellations and |partial^sigma Phi(x)|<=C(1+|x|)^(-alpha-|sigma|) imply for every fixed derivative order |partial^sigma H_0(x)|<=C(1+|x|)^(-alpha-K-1). This exponent is >d. Kergin (12), separated packing and weighted Holder imply ||F_hi||_p<=C||F||_p.

On t>=1 annular frequencies, the factor 1-hat eta(eta'/t) and every fixed eta' derivative are O(t^(-K-1)). For orders through K this is Taylor's theorem and killed moments, and higher orders carry at least K+1 factors t^-1. Thus the kernel phi_t*H_0 has uniform derivative envelope C t^(-alpha-K-1-|sigma|)(1+|x|/t)^(-L) for every L. Applying (12) to each cluster yields, for any q>0,

    ||phi_t*H_0*mu_C||_q<=C A_C t^(d/q-alpha-K-1).           (13)

On t<=1 the Fourier transform G and all fixed derivatives decay faster than every power at infinity, by its Gaussian integral. The same annular argument for the original Phi, and (12) with bounded cluster diameter, give ||phi_t*Phi*mu_C||_q<=C_(B,q) A_C t^B for arbitrarily large B. (For t<=1 relax the scaled spatial envelope to fixed unit scale before integrating; choose enough frequency decay to compensate derivatives.)

If tau<=1, sum tau powers over clusters using subadditivity and then finite-sequence Holder in (12); the t>=1 weighted exponent in (13) is beta-alpha-K-1=gamma-K-1<0, and the t<=1 exponent B-s>0. If 1<tau<p, let s_0=d(1-1/p), theta=s/s_0 in (0,1), so 1/tau=(1-theta)/p+theta. For the coarse remainder use (13) at q=1 and (12), and for original fine blocks use the analogous fine bound at q=1. Their t^(-s_0) L1 norms are bounded by C n^(1-1/p)||F||_p times a dyadically summable geometric factor, while their Lp norms are <=C||F||_p by ordinary Young (using ||F_hi||_p above for the remainder). Spatial Holder interpolation on each block gives n^(theta(1-1/p))=n^(s/d), and the geometric factors raised to theta tau remain summable. This proves the claimed bound for the coarse remainder and all original fine blocks. Combine with Section 3.2 using the norm triangle or tau-power subadditivity as appropriate. This establishes (1), including tau<1.

For a prescribed bounded-cluster partition the number of original distinct centers is at most M times the number of clusters, so the same bound in cluster count follows.

## 4. Sharpness

In the nonintegrable nonresonant range let k=floor(gamma). Choose the (k+1)st finite difference of Phi with spacing 3 along e_1, hence k+2 distinct centers separated by at least 3. It is nonzero (positive G away from zero times a nonzero exponential polynomial). Its moments through k vanish, so Taylor's theorem gives tail O((1+|x|)^(-alpha-k-1)), which belongs to L_p. Call this fixed sum V. Its annular block phi_1*V is a nonzero Schwartz function: hat phi is nonzero on an open annulus and the finite-difference multiplier does not vanish identically there. Place m=floor(n/(k+2)) translates of the whole cluster mutually arbitrarily far apart. These remain admissible with M=1. For fixed m, the L_p norm of their sum tends to m^(1/p)||V||_p and the L_tau norm of the single t=1 block tends to m^(1/tau)||phi_1*V||_tau. This follows by compact-support truncation and the triangle inequality for q>=1 or q-power subadditivity for q<1. Keeping that block proves the lower bound c m^(s/d)>=c' n^(s/d) for n sufficiently large. The alpha>beta lower uses single atoms as in the earlier manuscript. Resonant sharp failure with M=1 is explained in Section 1.

## 5. Evidence and limits

The [Lean companion](../sims/CompressedScales46.lean), exact Git blob 4fcc4a96ecc113247018302f837c10460d4f8449, compiles locally with Lean 4.36.0-rc2: five named declarations geometricBudget, halfBudget, delayedBudget, totalCharge, twoEndpointBudget have only standard axioms (propext, Classical.choice, Quot.sound). This kernel-checks finite rational geometric charging, including delayed starts and finite summation exchange; the actual Euclidean geometry, maximal-function inequality, real-power summability, Fourier and analytic proof are supplied above, not claimed end-to-end formalized.

Original source: [Nielsen v1 abstract](https://arxiv.org/abs/2612.06542), submitted 3 Dec 2026; source (2.1), Theorem 1.2.2 and Problem 5.3.1(b) checked from indexed v1 text on 8 Dec 2026. Bounded searches that day for rational separated-translate critical homogeneous Besov inequalities and Riesz-potential point-source Bernstein estimates recovered Nielsen and J. P. Ward, J. Approx. Theory 164 (2012), 1577--1593, DOI 10.1016/j.jat.2012.09.003 (separation-radius Bessel-potential Lp derivative estimates), but no matching compressed coarse-scale theorem. Full external priority is not certified. Classical Mikhlin and Hardy--Littlewood maximal inequalities are standard, e.g. Stein, Singular Integrals and Differentiability Properties of Functions (1970).

This resolves the explicitly left-open bounded-local-density nonintegrable synthesis and identifies a reusable low-frequency support principle. It does not resolve the unrestricted-density source power or the full variable-width nonresonant optimal power. All estimates are uniform in arbitrary intercluster distances, and the divergence at exact tail exponents is not contradicted. No original-problem count increment. Independent mathematical review should check (2), particularly the weak counting/endpoint tests, and its multiplier interface in Section 3.
