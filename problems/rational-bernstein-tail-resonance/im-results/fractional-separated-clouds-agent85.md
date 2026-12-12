# Spatially separated clouds for real rational powers: compensated cores and fractional source recovery

Agent 85, 2026-12-12, issue #4265. Author-level analytic result, independent review pending. This extends A109's spatially separated integer-power cloud mechanism to every real N>1 and removes the width-relative anchor requirement at the cost of using m times the maximum parameter radius, rather than the sum of radii. It is not the unrestricted mixed-width endpoint and is not an additional original-problem count.

## 1. Statement

Fix d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, alpha=2N, beta=d/p and gamma=beta-alpha not a nonnegative integer. Partition the n atoms of

    F=sum_j G_j in Lp,
    G_j(x)=sum_(i in I_j) a_i (w_i^2+|x-b_i|^2)^(-N), w_i>0,

into g nonempty clouds of sizes m_j, with anchors c_j and upper parameter radii

    b_j^*=max_(i in I_j) sqrt(w_i^2+|b_i-c_j|^2).

Only the full sum is assumed Lp. There are no restrictions on width ratios, collisions, coefficient signs, or affine spans. Suppose

    |c_j-c_k| >= L0 max(m_j b_j^*,m_k b_k^*)    (j!=k),                 (1)

for a sufficiently large fixed L0. Then

    ||F||_B <= C (sum_j D_j)^(s/d) ||F||_p,                            (2)

where B is the exact source critical homogeneous Besov quasi-norm. The following budgets are valid, independently for each cloud:

* D_j=m_j^(d+1), without any within-cloud restriction;
* D_j=m_j^d, for integer N>=2, or if the cloud has bounded relative parameters (fixed upper width ratio and center diameter in units of its minimum width), or is on a single parameter hemisphere centered at c_j, or all its physical centers lie in a proper affine subspace through c_j.

In particular bounded cloud sizes give the upper n^(s/d) even in the global-only cancellation regime. For sharp-budget clouds, (2) is C(sum m_j^d)^(s/d), hence at most C n^s. For compact-relative clouds this profile is sharp in the integrable-atom regime alpha p>d, for every prescribed list of capacities. It is also attained on separated proper-subspace or hemisphere subclasses by the corresponding existing lower examples whenever their individual capacity admits the lower construction. No sharp lower is claimed for arbitrary prescribed tiny capacities in the cancellation-dependent regime.

The separation m_j b_j^* in (1) can be substantially larger than sum_i sqrt(w_i^2+|b_i-c_j|^2). Thus this theorem complements, rather than supersedes, A109's smaller-radius integer theorem.

Pinned dependencies (all author-level unless independently reviewed elsewhere):
* A42 linear-radial-localization-agent42.md, blob 57d127d6faf7225de9e3cadb471ce0e6eaf37a47: exterior local observation through C m max A_i, including non-Lp sums.
* A85 compensated-radial-groups-agent85.md, blob 091f420c525e3cd9d5fba79ce8a9c2878bcb9061: exact positive-width low-multipole surrogates and compensated individual budgets, used here at each anchor separately, with no global common-anchor assumption.
* A109 separated-dense-clouds-agent109.md, blob dd049f1ed8d16de2f2cdb1d07f6f489e6e055167, Sections 4--6: packing, recovery tests, signed compact-source argument. We prove that the argument works for real Riesz order h=d-alpha, including noninteger h, and replace its integer truncated local inverse by an independent compensated-core argument.
* A46 separated-variable-widths-agent46.md, blob 59aa4165c57e917851a826a03653cc3f60e2146f: exact complementary Riesz transform for real N and compressed source geometry.
* A87 sharp-integer-all-d-moving-contours-agent87.md, blob 2a101644989df3ecd1951eca4b53bd1015024ff1, and sharp-real-hyperbolic-hyperplanes-agent87.md, blob 31e386d1c54d4930e575faa81559782cba4bcb58: integer and proper-subspace sharp inverse bounds.
* A46 real-rational-finiteness-radial-lower-agent46.md, blob bcf6a9caa78072a71a42672791c5d1068d5c16d9: radial sharp lower.

## 2. A compensated local core estimate with no width-relative anchor

For one group suppress j, translate c=0, set R=C0 m b^*, r=A R where C0 is the fixed A42 observation constant and A sufficiently large. Define u=||G||_(Lp(B(0,r/4))). For rho=|x|>=R (increase C0 by a fixed factor if necessary) A42 gives the local estimate

    |partial^nu(G-sum_(l<=J)L_l)(x)|
      <= C_(nu,J) u R^(alpha+J+1-beta) rho^(-alpha-J-1-|nu|),         (3)

and

    L_l(rho omega)=rho^(-alpha-l) B_l(omega),
    ||B_l||_(Lp(S)) <= C_l u R^(alpha+l-beta).                        (4)

Here J=-1 means empty sum. The constants in (3),(4) are independent of A as soon as r/4 contains the fixed observation ball. These are local observations of G, not bounds on its raw coefficients and not a separate Lp assumption.

Put K=floor gamma if gamma>0, K=-1 otherwise. Let P=sum_(l<=K)L_l and H=G-P (away from zero). Then H is Lp even though G need not be. By (4), for l<=K the Lp mass of L_l on B(0,R) is <=C_l u, since beta-alpha-l>0. The G mass there is <=u. Outside R, (3) and alpha+K+1>beta bound the H mass by C u. Thus

    ||H||p <= C u.                                                    (5)

The exact-surrogate argument in A85 Secs.2,6 is local to the group: replace P by a sum of a fixed number of positive-width atoms on a tiny concentric hemisphere, matching every low multipole exactly. The difference tends to zero in Lp. The resulting Lp sums have <=m+C(d,N,p) atoms. A85's individual bounds therefore give ||H||B<=C D^(s/d)||H||p for general, compact-relative and hemispherical clouds. For integer N, apply A87's unrestricted integer inverse to the surrogate sums instead. For proper-subspace clouds the surrogate can be kept in the same subspace: translate the anchor to zero and let V be the finite-dimensional span of all tuples (B_0,...,B_K) from atoms with centers in the given linear subspace and positive widths. The simultaneous degree-wise scaling (B_l -> h^l B_l) preserves V for all h>0, as it comes from scaling those atom parameters. Choose a fixed basis of V from actual positive-width atoms; scale these by h and solve for the target tuple as in A85. Their positive widths are bounded below at unit scale, radii bounded above, and coefficients O_target(h^-K). Thus the same remainder and Lp convergence apply. The basis can be chosen for each subspace dimension using rotation, so constants in the final inverse depend only on the fixed parameters. Apply A87's proper-subspace theorem and take the Lp limit; Fatou at the exact annular blocks works for every tau>0. For K=-1 no correction is needed.

Let chi be a fixed smooth cutoff, equal to one on the half unit ball and supported on the unit ball. Write C_G=chi(x/r)G, T_G=G-C_G. We claim

    ||C_G||p<=C_A u,  ||C_G||B<=C_A D^(s/d) u.                        (6)

The first follows from the observation and (3), J=-1. For the second, the cutoff multiplier estimate at the critical indices is

    ||chi(./r) f||B <= C (||f||B+||f||p),                              (7)

uniform in r>0. To check it, rescale to r=1 by the critical Lp dilation. In a smooth annular reconstruction of f, the low-pass part (physical scales >=1) has all fixed derivatives bounded by C||f||p on the compact cutoff, by Holder for the low-pass convolution, and its compact-piece norm is <=C||f||p. For each high block f_lambda, physical scale lambda<=1, use its bandlimited Peetre maximal envelope with exponent >d/min(1,tau). Its Ltau mass is <=C||f_lambda||tau. On lambda-cubes the sup of derivatives of the cutoff product of order j is bounded by lambda^-j times that envelope; the sum of the cube envelope tau-powers weighted by lambda^d is <=C||f_lambda||tau^tau. For tau>=1 the Ltau derivative and zeroth-order bounds and smooth annular moment cancellation yield a block estimate at scale t with weighted factors (t/lambda)^(M-s) for t<=lambda and (lambda/t)^s for t>=lambda, relative to lambda^-s||f_lambda||tau. For tau<1 use a subordinate smooth cube partition, tau-power subadditivity, Taylor cancellation on fine scales and the L1 mass plus Schwartz decay on coarse scales. The factors are (t/lambda)^(M-s) and (lambda/t)^(d-beta), respectively. Both exponents are positive for M>s and p>1. Dyadic convolution in ell^tau (or tau-power summation for tau<1) proves (7); smooth auxiliary annular reconstruction does not change the norm because convolution on bandlimited pieces is controlled by the same Peetre envelope. Take Lp-convergent finite reconstructions and Fatou to pass to f. This argument uses no Ltau Young inequality when tau<1.

Apply (7) to H and (5). For chi(x/r)P, a fixed low multipole has normalized order-j Lp derivative mass on a dyadic shell t<=O(r) bounded by C||B_l|| t^(beta-alpha-l); this follows by homogeneity, finite-degree angular derivative norm equivalence, and scaled shell/cutoff derivatives. The sum of the shell masses to power tau is bounded by C||B_l||^tau r^((beta-alpha-l)tau), since beta-alpha-l>0. The degree-one compact shell synthesis from A85 Sec.5 bounds its Besov norm by C||B_l|| r^(beta-alpha-l)<=C_A u by (4). This proves (6), without assuming G is Lp and without requiring local Whitney counts relative to the anchor.

## 3. Uniform complementary-source exterior bound for every real h>0

If alpha<d, write h=d-alpha in (0,d). The exact Gaussian/Bessel Fourier identity of A46 holds for real N:

    Psi=|D|^h G
       = c_(d,N) sum_i a_i w_i^h (w_i^2+|x-b_i|^2)^(-(d-N)),
    I_h Psi=G.                                                       (8)

Indeed the Fourier transform of (w^2+|x|^2)^(-N) is a constant times (|xi|/w)^(N-d/2) K_(N-d/2)(w|xi|), and K_{-v}=K_v. Multiplication by |xi|^h gives the complementary exponent d-N with the factor w^h. The Fourier singularity |xi|^-h is locally integrable because h<d; the identities are distributional and the potential of the smooth L1 source converges. No separate Lp is needed.

We prove the stronger-than-generic tail estimate

    |partial^nu Psi(x)| <= C_nu u R^(d-beta) rho^(-d-h-|nu|),
                  rho>=C1 R,                                       (9)

with C1 fixed, uniformly for all real h>0. Each exact exterior L_l in (3) is a finite linear combination of derivatives of |x|^(-alpha-2k), derivative order j with j+2k=l (expand in width square and center). For l<h these are Riesz-potential derivatives of order h-2k>0. They are locally integrable as degree -alpha-l>-d, and coincide with those homogeneous distributions: the difference would be supported at zero with degree greater than -d, hence zero. Their Fourier transforms are constants times (i xi)^mu |xi|^(-h+2k). Multiplication by |xi|^h gives a polynomial. Thus |D|^h L_l is supported at zero.

For nonintegral h remove all l<=floor h; put epsilon=floor h+1-h in (0,1). Choose smooth radial zeta equal to one on B(0,C R), zero outside B(0,2C R), and

    W=G-sum_(l<=floor h) (1-zeta)L_l.

By (3),(4) and local Holder,

    ||W||1 + sum_(l<=floor h)||zeta L_l||1 <= C u R^(d-beta),
    |partial^nu W(x)| <= C_nu u R^(d+epsilon-beta)
                                     rho^(-d-epsilon-|nu|)          (10)

outside a fixed ball. For (10), each truncated multipole's L1 exponent is exactly (alpha+l-beta)+(d-alpha-l)=d-beta. Away from the anchor,

    Psi=|D|^h W-sum_l |D|^h(zeta L_l).

For a non-even h the off-support kernel of |D|^h and its order-nu derivatives have bounds C rho^(-d-h-|nu|). For a smooth function localized to a ball of radius rho around x, the value of its order-nu fractional derivative is bounded by rho^(-h-|nu|) times the scaled sup of a fixed finite set of derivatives (use a centered higher even finite-difference integral of order >h; its symbol is a constant times |xi|^h). For |D|^h W at a far x, split by a smooth cutoff supported in B(x,rho/4) and equal to one near x. The far part is bounded by the off-support kernel times ||W||1. The near part is bounded by C u R^(d+epsilon-beta) rho^(-d-epsilon-h-|nu|), no larger than (9). The compact zeta L_l terms are bounded by their L1 norms and the off-support kernel. This proves (9) for noninteger h.

For even integer h, |D|^h=(-Delta)^(h/2) is local; remove l<h and apply the order-h derivative estimate (3) to the remainder, which begins at degree -d. For odd integer h, also remove l=h. Its derivative representation has j=h-2k odd and positive. The degree -d multipoles are odd and have mean zero on the sphere; their principal-value homogeneous extensions equal the Riesz derivative distributions (the only degree -d distribution at zero is a multiple of the even delta, excluded by parity). Their fractional derivatives are supported at zero as above. Define W with this extra term removed; now epsilon=1 in its exterior and L1 bounds. The compact zeta L_h is a principal value rather than L1. To estimate its off-support fractional derivative, subtract the value at zero of the kernel being paired, use mean zero, and gain an extra radial factor |y|/rho. By (4) and finite-degree angular norm equivalence the resulting integral is <=C u R^(d-beta) rho^(-d-h-|nu|) (indeed a factor R/rho can be kept). This is precisely the odd-order mechanism of A109; the other terms are as in (10). All non-even cases follow from the same difference-integral/off-support estimates. Therefore (9) holds for all real h in (0,d), not merely for integer h.

## 4. Local cloud norm recovery from the full sum

Take R_j=C0 m_j b_j^*, r_j=A R_j, u_j=||G_j||_(Lp(B(c_j,r_j/4))) and U=(sum u_j^p)^(1/p). Choose L0 in (1) so |c_j-c_k|>=A_g max(r_j,r_k) with A_g a sufficiently large fixed constant. The balls B_j=B(c_j,r_j) are disjoint. We prove U<=C||F||p with constants independent of group count and coefficient cancellations. Here A will be chosen large but fixed; constants in the recovery error estimates do not depend on A.

Use the two elementary packing estimates (A109 (9),(10)): for disjoint B_j, q>1,L>d,t_j>=r_j, E_t=(1+|.|/t)^(-L),

    ||sum_j v_j E_(t_j)(.-c_j)||q
       <= C (sum_j (|v_j|(t_j/r_j)^d)^q r_j^d)^(1/q),                 (11)

and, for x in B_j and a>0, with V=sum_k u_k r_k^-beta 1_(B_k),

    sum_(k!=j) u_k r_k^(d-beta)|c_j-c_k|^(-d-a)
       <= C r_j^-a M V(x).                                          (12)

The first follows by duality, testing each envelope against a positive Lq' function, its integral controlled by C t_j^d inf_(B_j) M of the test; apply Holder and the maximal theorem on the disjoint balls. The second follows by replacing summands with comparable ball integrals and annular summation starting at distance comparable to r_j. Thus the row sums in (12), multiplied by r_j^(beta+a), have ell^p norm <=C U.

For alpha>d, (3), J=-1, bounds T_(G_j) by C A^(beta-alpha)u_j r_j^-beta E_(r_j), exponent alpha>d, and (11) controls the total tail by C A^(beta-alpha)U. The disjoint compact cores have mass >=U; absorb. For alpha=d use smooth norming tests g_j supported in B(c_j,r_j/4), ||g_j||p'<=1, real pairing >=u_j/2. Subtract their mean times a unit-integral smooth bump on the shell r_j/2<rho<r_j. This makes mean-zero tests of uniformly bounded Lp' norm, so disjoint support gives dual ell^p control. By (3) the self correction is <=C A^(beta-d)u_j; the cross term for k!=j, using cancellation and one derivative, is <=C A^(beta-d)u_k r_j^(beta+1) r_k^(d-beta)|c_j-c_k|^(-d-1). Apply (12) with a=1 and absorb.

For alpha<d use h=d-alpha and (8),(9). Let g_j be the same smooth norming tests, f_j=chi((.-c_j)/r_j) I_h g_j. The full potential test pairs with Psi_j to give <G_j,g_j>. The cutoff self error is bounded by

    C u_j R_j^(d-beta) r_j^beta
       integral_(r_j/2)^infty rho^(-d-h) rho^(h-d) rho^(d-1) d rho
      = C A^(beta-d) u_j.

Here |I_h g_j(x)|<=C r_j^beta rho^(h-d) outside the half ball; also ||f_j||1<=C r_j^(h+beta) by the local potential kernel integral. Off-diagonal terms satisfy

    |<Psi_k,f_j>| <= C A^(beta-d)u_k r_j^(beta+h) r_k^(d-beta)
                                       |c_j-c_k|^(-d-h),

hence (12), a=h, controls the error ell^p norm by C A^(beta-d) U.

The dual tests have uniformly bounded synthesis for real h:

    |D|^h f_j = g_j+e_j,
    |e_j(x)| <= C r_j^(-d/p') (1+|x-c_j|/r_j)^(-d-h).               (13)

On the scaled bounded region use e_j=-|D|^h[(1-chi_j)I_h g_j]. The bracket is smooth, separated from the support of g_j where its cutoff is nonzero, and its scaled fixed derivative sup bounds follow from the potential kernel and Holder. The higher finite-difference integral (or local derivatives for even h) proves the bound, uniformly in the smooth norming test. Far from B_j use the compact f_j L1 bound and off-support kernel; for even h the far term vanishes. By (11) with q=p', the errors synthesize boundedly from ell^p'; the g_j do also by disjoint support. Distributional pairing from (8) gives y_j=<F,|D|^h f_j>=sum_k <Psi_k,f_j>. Thus ||y||ell^p<=C||F||p. Absorb the diagonal and off-diagonal errors, since beta<d. This proves

    U <= C ||F||p                                                    (14)

in every case. The order h enters only through positive exponents and the off-support kernel, all established above.

## 5. Real-order signed compact-source tail synthesis

Write C=sum C_(G_j), T=sum T_(G_j)=F-C. By (6), disjointness and (14), ||C||p+||T||p<=C_A||F||p. We show

    ||T||B <= C_A g^(s/d)(||T||p+U).                                 (15)

If alpha>=d, decompose tails into annuli at scales ell=2^k r_j,k>=0. Equation (3) gives derivative Ltau masses <=C_A ell^(s-|nu|) u_j 2^(k(beta-alpha)). At fixed k and comparable ell, comparable disjoint base balls give support overlap O(2^(kd)); for tau>=1 the overlap factor in synthesis is O(2^(kd(1-1/tau))). The combined k exponent is beta-alpha+d(1-1/tau)=d-alpha-s<0. Fine and coarse dyadic difference factors are summable, as in A109 Sec.6. For tau<1 use compact-piece tau-power summation and beta-alpha<0. This gives <=C_A||u||ell^tau and (15).

For alpha<d put nu_j=|D|^h T_(G_j)=Psi_j-|D|^h C_(G_j). On and near the scaled core use the higher finite-difference representation on the smooth cutoff tail, whose all fixed derivatives there and globally are bounded by (3). Far outside use (9), the compact core L1 bound and the off-support kernel. For even h the latter vanishes outside. Thus

    |partial^mu nu_j(x)| <= C_(A,mu) u_j r_j^(-beta-h-|mu|)
                                  (1+|x-c_j|/r_j)^(-d-h-|mu|).       (16)

This yields the signed source profiles of A109 Sec.6 with any real h in (0,d). For precision we verify all hypotheses and steps that could depend on integrality. Write a_j=u_j r_j^-beta, nu_j(x)=a_j r_j^(alpha-d) rho_j((x-c_j)/r_j). The normalized smooth rho_j have the uniform derivative envelopes (16), and T's blocks equal the Riesz-potential blocks of sum nu_j. Choose

    max(1,tau,d/(d+gamma)) < q < p,
    max(0,gamma+d(1-1/q)) < z < h, z nonintegral.

Both intervals are nonempty: d+gamma=h+beta>beta=d/p, tau<p, and gamma+d(1-1/q)=h+beta-d/q<h. In particular z>gamma and alpha+z>max(beta,d-s). Match each rho_j's moments up to floor z by a fixed smooth compact moment Gram system on the unit ball, obtaining eta_j with uniformly bounded fixed derivatives. This requires only z<h because (16) gives finite moments of orders <h. The residual sigma_j=rho_j-eta_j has near-zero Fourier derivative bounds O(|xi|^(z-|mu|)): for |mu|<=floor z use moment cancellation and fractional Taylor with finite z moment; for higher |mu| split spatial dyadic shells, whose derivative-moment masses are O(2^(k(|mu|-h))), integrate by parts on outer shells and sum at |xi|^-1. High-frequency smooth decay follows similarly from (16). All real z,h in this window are admissible.

The source annular multiplier is t^-alpha U_0((x-y)/t), U_0 Schwartz with Fourier multiplier hat phi(xi)|xi|^-h on the fixed annulus. For residuals at t>=r_j Fourier integration by parts gives envelope C a_j (r_j/t)^(alpha+z) E_t; for t<r_j arbitrary-power C a_j (t/r_j)^B E_(r_j), with Schwartz-rate E. The compact eta sources inactive at t<r_j have the same fine envelope. For tau<=1 integrate tau-powers and sum (alpha+z>beta, B>s); for tau>1 use (11) at comparable dyadic ratios, giving coarse exponent alpha+z-d+s>0 and fine exponent B-s>0. All these terms cost C||u||ell^tau.

For the active compact sources, use exactly the signed compact-source argument of A109 (15), with the following explicit estimates. On a grid cube Q of scale t and center x_Q let

    B_Q=t^beta essinf_Q M T,
    E_Q=sum_(r_j<=t) u_j(r_j/t)^(z-gamma)(1+|x_Q-c_j|/t)^(-d-h)
       +sum_(r_j>t) u_j(t/r_j)^(d+gamma)(1+|x_Q-c_j|/r_j)^(-d-h).

For a smooth test h_t at scale t supported in a fixed multiple of Q, scaled C^L norm H, pair the whole compact source nu^c with it. Testing |D|^h T gives <=C H t^-gamma B_Q, because

    ||D|^h h_t(x)| <= C H t^-h(1+|x-x_Q|/t)^(-d-h).

This bound has just been proved for arbitrary real h by local differences and the off-support kernel. The compact-source replacement error is <=C H t^-gamma E_Q: on active nearby supports use Taylor through floor z with finite z moment and matching, on active distant supports use the residual tail (the stronger power h implies the displayed z), and on inactive supports use the test volume t^d and (16). Thus t^gamma |nu^c(h_t)|<=C H(B_Q+E_Q). The maximal weak count is

    # {Q: B_Q>a} <= C a^-p ||T||p^p,

by integrating cube indicators and summing t^-d over t with t^beta M T(x)>a, using p beta=d. By (11) on each scale and comparison of grid and continuous envelopes,

    sum_Q E_Q^q <= C sum_j u_j^q.

Indeed the coarse margin is z-gamma-d(1-1/q)>0, fine margin d+gamma-d/q>0. These strict inequalities, including z<h, are the only power restrictions in this step.

The remaining geometric compression is the pinned A109 Sec.6/A46 proof: activate r_j<=t, join centers within A_g' t, 3<A_g'<A_g/10. Components are laminar. A Kruskal minimum spanning tree has exactly the threshold components on active vertices (an edge short enough has active endpoints by (1)). Components with diameter>t have O(L_C/t) grid cells, where L_C is their total tree length; sum the charges of each tree edge e over dyadic t>=e/A_g', bounded by 2A_g'. Thus O(g) bad-cell observations. Each component has a terminal good interval of scales [a,b] where diameter<=t, with O(g) endpoints in total. Isolated smooth tests in fixed multiples of scale balls isolate the good component sources or bad-cell partition, by the separation of active components and inactive balls. Bad-cell block envelopes follow by testing the translated Schwartz kernel times the partition. Good components have constant moments m_mu over their lifetime, tested at either endpoint giving t^(gamma-|mu|)|m_mu|<=C(B_Q+E_Q). Expand the kernel through degree max(0,floor gamma) about a representative; the remainder tested at a gains (a/t)^(floor-degree+1-gamma), and each moment has nonzero exponent gamma-|mu|. Sum each geometric string from its larger endpoint; at an infinite upper endpoint bounded observations force growing moments zero. These are the nonresonance hypothesis and the exact fixed-degree moment support; no integrality of h is used. Good and bad envelopes have bounded packing at fixed t, giving the tau-power sum with Schwartz weights (Holder if tau>=1, subadditivity if tau<1). The total is controlled by the ell^tau norm of O(g) endpoint/bad-cell observations. Weak ell^p for B and strong ell^q for E give, respectively, <=C g^(1-tau/p)||T||p^tau and <=C g^(1-tau/q)(sum u_j^q)^(tau/q)<=C g^(1-tau/p) U^tau. This proves (15). The argument is uniform in the nonidentical signed profiles, uses no individual Lp tail assumption, and has checked every real-order hypothesis of A109's source reduction.

## 6. Synthesis and sharpness

Compact cores are disjoint; their finite-difference characterization for tau>=1 gives ||sum C_(G_j)||B^tau<=C sum ||C_(G_j)||B^tau because at each x and increment the order-M difference samples at most M+1 different cores. For tau<1 use annular tau-power subadditivity. By (6) and critical Holder,

    ||C||B <= C_A (sum D_j^(s tau/d) u_j^tau)^(1/tau)
            <= C_A (sum D_j)^(s/d) U.

Use (15),(14), ||T||p<=C_A||F||p and g<=sum D_j, proving (2) with A and L0 fixed. For sharpness on compact-relative clouds in the integrable-atom range, take the A46 near-coincident co-centered width lower construction with at most m_j atoms and ratio >=c m_j^s (bounded m_j may use one atom). Normalize individual Lp masses to m_j^(d/p), retain a finite set of annular blocks capturing a fixed fraction of their norms, and translate clouds arbitrarily far apart. At each of these finitely many blocks, the Ltau masses tend in tau-power to their disjoint aggregate; likewise Lp. This follows by truncation to bounded spatial regions and the norm or quasi-norm triangle inequality. The separation (1) holds eventually. The resulting quotient is >=c(sum m_j^d)^(s/d). The same argument applies to the existing Lp lower examples for the other sharp-budget subclasses when their cardinality admits the construction.

## 7. Evidence and limits

New steps are (6) via exact singular compensation rather than width-relative rational local degree, and (9) for genuinely nonintegral Riesz order. This removes integer-only restrictions from the spatial separation result while allowing arbitrary internal geometry and global-only Lp. A109's compressed compact-source geometry is reused rather than reproved as a new claim; (16) and the strict exponent window explicitly justify its real-order use. The accompanying sims/FractionalCloud85.lean checks eleven scalar exponent and parity lemmas in Lean 4.36.0-rc2 with standard axioms only (blob 42017f4c77f19db712598db13c5233bdcf18e8b3). It does not formalize Fourier analysis or the analytic norm estimates. Independent review requested of the distributional argument (9), the proper-subspace surrogate, and cutoff (7). No assertion of unrestricted fractional n^s, no improvement of A109's sum-radius separation, no comprehensive novelty certificate, no new verified-original count.
