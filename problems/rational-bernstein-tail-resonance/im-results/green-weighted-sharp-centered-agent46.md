# Half-plane Green estimates: improved full-dictionary upper and sharp co-centered order

Agent 46, 8 December 2026. Nielsen arXiv:2612.06542v1, Problem 5.3.1(b). Author-level mathematical companion, independent review and external priority requested. No additional original count.

## 1. Statements

Let d>=2, integer N>=2, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. The homogeneous Besov norm uses Nielsen's Schwartz annular cutoff phi and all dyadic scales. Let

    F(x)=sum_(i=1)^n c_i (w_i^2+|x-b_i|^2)^(-N),   w_i>0, c_i complex,

and assume F in Lp. Constants below depend only on d,N,p,s and the fixed cutoff.

**Theorem A (unrestricted improvement).** If beta is not in 2N+Z_(>=0),

    ||F||_B <= C n^s (n log(n+1))^(s/d) ||F||_p.               (1)

This improves the previous exponent s(1+2/d) to s(1+1/d) with a logarithmic factor. In particular it applies when 2Np>d and to all cancellation-dependent nonresonant parameters. The exact missing-tail obstruction of A18 remains at beta=2N+K. Sharp unrestricted order is not established.

**Theorem B (sharp centered order).** If all b_i coincide, and beta is not in 2N+2Z_(>=0), then

    ||F||_B <= C n^s ||F||_p.                                  (2)

The previously proved [radial Chebyshev lower](real-rational-finiteness-radial-lower-agent46.md), Sections 7–8, gives the reverse order c n^s for large n, even with arbitrarily close widths and real coefficients. Thus the centered dictionary has sharp order n^s without any separation, including odd K=beta-2N>=0. At even K=2m>=0 the exact infinity threshold is n=m+2 by the [Director centered obstruction](../../gaussian-lattice-bernstein/im-results/centered-scale-resonance-director.md) and [A19 atom rigidity](global-atom-rigidity-agent19.md); there are no nonzero centered Lp sums with fewer atoms. This settles the entire centered growth classification for integer N. It is not a solution to the unrestricted sharp-power question. The all-real-N fixed-n theorem remains separate.

The new ingredients are a weighted analytic majorant in the slit plane, an averaged Poisson kernel with a logarithmic singularity, an amortized spanning-tree edge charge, and a scale-dependent pole density for radial differentiation. The rational assumption is used to cancel poles by integral Blaschke powers; no unjustified fractional-power extension is made.

## 2. Weighted half-plane majorant

Fix b_* in R^d and a unit direction omega. Set f(z)=F(b_*+z omega), the rational complexification, and L_i=(w_i^2+|b_i-b_*|^2)^(1/2). Each quadratic z^2-2 omega.(b_i-b_*) z+L_i^2 has two nonreal conjugate roots p_(i,+),p_(i,-), both of modulus L_i. List these roots with multiplicity N, allowing repetitions. Define the nonnegative boundary function

    H(x)=e^(beta x)|f(e^x)|,    A=||H||_(Lp(R)).

For almost every omega, A is finite by polar Fubini, and integral_S A^p d omega=||F||_p^p. We may fix such a direction. The identically zero case is immediate. Otherwise f has a nonzero leading Laurent term at infinity, of some integral decay order h>=2N. Finiteness of A implies h>beta. Also f is holomorphic near zero, since every L_i>0.

Map the plane slit along [0,infinity) to the right half-plane by u=sqrt(-z), with Re u>0. For each listed pole p_j put u_j=sqrt(-p_j) in that half-plane. The analytic function

    G(u)=u^(2beta) f(-u^2) prod_j [(u-u_j)/(u+conj(u_j))]

uses the holomorphic branch of u^(2beta) on Re u>0. It is bounded: the product cancels all rational poles (even a repeated or already canceled pole is harmless), it is continuous up to the imaginary boundary away from zero, and it tends to zero at zero and infinity, by beta>0 and h>beta. At u=i t its boundary modulus is H(log(t^2)), with zero value at t=0. Subharmonicity of |G| and the half-plane Poisson formula for a bounded holomorphic function give, for z off the positive ray,

    |z|^beta |f(z)| <= exp(g(z)) integral_R P_u(t) H(log(t^2)) dt,   (3)
    P_u(t)=(Re u)/(pi[(t-Im u)^2+(Re u)^2]),
    g(z)=sum_j log |(u+conj(u_j))/(u-u_j)|.

For example, the inequality follows by taking the Poisson extension of the bounded continuous boundary modulus and applying the maximum principle on the compactified half-plane; |G| tends to zero at infinity. No boundary coefficient estimates or sign assumptions on c_i are involved. The exact Green identity is

    log |(u+conj(v))/(u-v)|
       = (1/2) log(1+4 Re(u) Re(v)/|u-v|^2)
       <= 2 Re(u) Re(v)/|u-v|^2.                             (4)

## 3. Circle-averaged Poisson kernel and logarithmic gap lengths

Suppose at radius R every L_i<=R/16 or L_i>=16R. Put

    D(R)=N sum_i sqrt(R L_i)/(R+L_i).

For |z|=R, the reverse triangle inequality gives |u-u_j|>=|sqrt R-sqrt L_i|>=c(sqrt R+sqrt L_i). Thus by (4), g(z)<=C D(R), uniformly in omega and angle. We need the mean modulus on the circle, not an exponentially expensive supremum continuation.

For z=R exp(i theta), 0<theta<2pi, u=sqrt R exp(i varphi) with varphi=(theta-pi)/2. Average P_u over theta; writing v=t/sqrt R gives

    (1/(2pi)) integral_(0)^(2pi) P_u(t) dtheta
      = 1/(pi^2 sqrt R) integral_(-1)^1 [1+v^2-2v a]^(-1) da
      = 1/(pi^2 sqrt R |v|) log((1+|v|)/|1-|v||).

The formula is understood by its limit at v=0 and almost everywhere at |v|=1. The substitution a=sin(varphi) gives the first equality. Changing variables y=log(t^2/R), on both signs of t, shows that the averaged Poisson integral is exactly

    integral_R K(y) H(log R+y) dy,
    K(y)=pi^(-2) log((1+exp(y/2))/|1-exp(y/2)|).

This nonnegative kernel is O(1+|log |y||) for |y|<=1, and O(exp(-|y|/2)) outside. Thus K in L_(p') for every finite p' (our p>1). Tonelli and Holder in (3) yield

    R^beta (1/(2pi)) integral_(0)^(2pi) |f(R exp(i theta))| dtheta
      <= C_p exp(C D(R)) A.                                (5)

The positive real endpoint has measure zero and all circles considered avoid poles. If the Laurent coefficient a_l(omega) is defined on a pole-free annulus containing that circle, Cauchy's formula and (5), followed by Lp on the sphere, imply

    ||a_l||_(Lp(S)) R^(l+beta) <= C_p exp(C D(R)) ||F||_p.    (6)

The same argument for one centered radial f gives the scalar version with A=||H||_p, without the sphere. The Laurent support is exactly confined to l>=0 or l<=-2N: split the sum into near atoms (holomorphic at infinity after factoring z^(-2N)) and far atoms (holomorphic at zero). For co-centered sums the expansion is even, so the support is 2Z_(>=0) union {-2N-2j:j>=0}. These are containments, not assertions that every coefficient is nonzero.

Consider a contiguous dyadic interval k_-<=k<=k_+ on which the same near set has L_i<=2^k/16 and the same far set L_i>=16*2^k. Endpoints may be infinite if the corresponding near or far set is empty. Choose h=ceil(2 log_2(n+1))+4. At any k with k>=k_-+h and k<=k_+-h, omitting an infinite-endpoint inequality, D(2^k)<=N n 2^(-h/2)/4<=C_N. Indeed each near root is at most 2^(k_-)/16 and each far root at least 16*2^(k_+). Thus (6) has a uniform constant at all these inner radii, independent of n, centers, widths, and gap lengths.

Let delta=min(beta,dist(beta,2N+Z_(>=0)))>0 for Theorem A, and use 2N+2Z_(>=0) in Theorem B. Then |l+beta|>=delta for every allowed exponent. In the nonempty inner interval use its lower endpoint k_L=k_-+h to bound coefficients with l+beta<0, and its upper endpoint k_U=k_+-h for l+beta>0. At an infinite upper endpoint the latter coefficients vanish in Lp by taking R to infinity in (6); at an infinite lower endpoint the negative ones vanish by taking R to zero. At each k at distance at least three from both finite inner endpoints, for r in [2^(k-1),2^(k+2)], Minkowski and the geometric sums of allowed exponents give

    r^beta ||F(b_*+r omega)||_(Lp(S))
      <= C_delta [2^(-delta(k-k_L))+2^(-delta(k_U-k))]||F||_p.  (7)

Omit the absent-endpoint term. For the scalar centered variant the same bound holds with |f| and A. To justify the series, bound the sum of Lp norms by its convergent geometric majorant, then use pointwise Laurent convergence and Fatou. The exponent steps are at least one and ratios r/2^k_L and 2^k_U/r at least two. Integration in dr/r (p beta=d) gives exactly the same bound up to a constant on the annular Lp mass for 2^(k-1)<=|x-b_*|<=2^(k+2). Thus only O(log(n+1)) layers at each gap endpoint are lost, including the additional cutoff distance h'=ceil(C_(delta,tau) log_2(n+1))+3 used to make the sum over O(n) gaps uniformly small. Short gaps with no inner interval have at most 2h+O(1) levels. This replaces the earlier exponential circle-supremum cost and O(n) layers per gap.

## 4. Amortized tree charge, arbitrary centers

Use the adaptive Whitney cubes of [earlier integer proof](integer-rational-nonresonance-agent46.md), Sections 2–3, exact blob 57db13446938b68c875927052bf052ad6f81cda8. For clarity, rho_i(x)=(w_i^2+|x-b_i|^2)^(1/2), rho=min_i rho_i; Q are maximal dyadic half-open cubes with ell_Q<=a inf_Q rho, a=1/(100 sqrt d). They partition space, ell_Q comparable to rho(x_Q), inflated 3Q bounded overlap. Set u_Q=||F||_(Lp(3Q)). The earlier local common-denominator Taylor approximation and interior polynomial Bernstein estimate apply unchanged, and the same Besov synthesis (including tau<1) gives

    sum_Q u_Q^p <= C ||F||_p^p,
    ||F||_B <= C n^s (sum_Q u_Q^tau)^(1/tau).                  (8)

We improve the cube sum. At threshold t, active vertices have w_i<=t, edges between active vertices with |b_i-b_j|<=t. Their distinct component sets C are laminar, at most 2n-1, with lifetimes [B_C,E_C), E_C=infinity for the full set. At birth, all widths <=B_C and centers connected by edges of length <=B_C, so diameter <=(|C|-1)B_C. For j outside C and i in C, max(w_j,|b_j-b_i|)>=E_C; otherwise they would connect strictly before death. These are the elementary merge properties proved in Section 5 of the previous manuscript.

Assign Q to its least minimizing label i at x_Q and the dyadic R=2^k with R<=rho(x_Q)<2R; take C the active component of i at threshold 2R. Thus B_C<=2R<E_C, center x_Q within 2R of b_i, ell_Q comparable to R. Unlike the earlier |C|B_C estimate, build one global spanning tree T by Kruskal on the complete graph with edge threshold t_(ij)=max(w_i,w_j,|b_i-b_j|). At every t, the accepted edges with t_e<=t span exactly the components of the threshold graph: a rejected edge had its endpoints already connected at that threshold. Inactive vertices are isolated, so the same holds on active components. T has n-1 edges (empty for n=1). For a component C at 2R, its internal T edges of threshold <=2R form a spanning tree whose total Euclidean length is at most sum_(e in T[C],t_e<=2R) t_e. Traverse that tree depth-first, sample at arclength steps R; the centers are covered by at most C(1+sum t_e/R) balls of radius R. Volume packing of disjoint Q with comparable sides therefore gives

    #Q assigned to (C,k) <= C_d (1+sum_(e in T[C],t_e<=2R) t_e/R).   (9)

At birth the T edges span C, hence all its internal tree edges have t_e<=B_C. At each fixed k any e belongs to at most one active C. Summing the second term of (9) over ANY subfamily of (C,k) groups gives at most

    sum_(e in T) sum_(k:2^k>=t_e/2) t_e/2^k <= 4(n-1).       (10)

The inner geometric series starts with a term <=2. This is the amortized edge charge; the naive sum of |C| over a long nested chain is not needed.

Good scales for C are 16n B_C<=R<=E_C/16 (ignore infinite upper limit). They form one contiguous interval, possibly empty or infinite. For a representative b_* in C, its L_i<=n B_C<=R/16 for i in C and L_j>=E_C>=16R for j outside C. For such a cube 3Q is inside R/2<=|x-b_*|<=4R: the minimizing center has w_i<=B_C<=R/16, so its distance from x_Q is between sqrt(R^2-(R/16)^2) and 2R; shift by <=R/16 to b_* and by <=(3/2)sqrt d ell_Q<=.03R to any x in 3Q. Also (9) is O_d(1) on good scales since total t_e<= (|C|-1)B_C.

A non-good scale in a lifetime satisfies either B_C/2<=R<16n B_C or E_C/16<R<E_C/2. There are O(log(n+1)) such k per component, including the case of an empty good interval. Declare central all non-good groups, and good groups within h+h' layers of a finite good endpoint, where h,h' are in Section 3 (increase h' by an absolute fixed constant if needed). The number of groups is O(n log(n+1)); (9)–(10) give the same bound on the number M of their cubes. By Holder and (8),

    sum_central u_Q^tau <= M^(1-tau/p)(sum_Q u_Q^p)^(tau/p).

For the remaining good groups (7) and the uniform cube multiplicity apply. Sum the tau powers of the geometric tails over all gaps, at most C n 2^(-delta tau h') ||F||_p^tau. Choose the fixed multiplier in h' so this is O(||F||_p^tau). This also works for tau<1, using (a+b)^tau<=C_tau(a^tau+b^tau). Therefore

    (sum_Q u_Q^tau)^(1/tau) <= C (n log(n+1))^(1/tau-1/p) ||F||_p.

Combine (8) and 1/tau-1/p=s/d to prove (1).

## 5. Centered local derivative estimate with summable pole density

Translate the common center to zero and write f(r)=sum_i c_i(w_i^2+r^2)^(-N), H(x)=e^(beta x)|f(e^x)|. For dyadic R define

    D_R=N sum_i sqrt(R w_i)/(R+w_i),  m_R=1+D_R,
    K_0 H(x)=M_loc H(x)+ integral_R exp(-|x-y|/2) H(y)dy,

where M_loc is the centered Hardy-Littlewood maximal restricted to interval radii <=2. Set

    U_R=(integral_(log(R/4))^(log(8R)) |K_0 H(x)|^p dx)^(1/p).

We prove for each nonnegative integer j

    (integral_(R/2)^(4R) |f^(j)(r)|^p r^(d-1)dr)^(1/p)
         <= C_j (m_R/R)^j U_R.                              (11)

The half-plane majorant (3) applies, with poles p_j=+/- i w_i. Take delta_R=R/(64 m_R), r in [R/2,4R], z=r+delta_R exp(i theta). The poles lift to u_j of arguments +/-pi/4, whereas u=sqrt(-z) has argument within a small absolute angle of +/-pi/2. Therefore |u-u_j|^2>=c(R+w_i) by the cosine rule, and Re u<=C delta_R/sqrt R by the exact identity (Re u)^2=(|z|-Re z)/2. By (4), g(z)<=C (delta_R/R) D_R<=C. This is independent of n and uses the actual pole density rather than n.

For u=a+i b off the boundary, |b| comparable to sqrt R, a/|b|<=c_0<1. Set x_0=log(b^2), epsilon=a/|b|. In the Poisson integral use t=+/- |b| exp((y-x_0)/2), distinguishing the sign matching b. The two log-variable densities are

    (1/(2pi)) epsilon v/[epsilon^2+(v-1)^2],
    (1/(2pi)) epsilon v/[epsilon^2+(v+1)^2],  v=exp((y-x_0)/2).

When |y-x_0|<=1 the first is <=C epsilon/(epsilon^2+(y-x_0)^2), and the second <=C. On the complement both are <=C exp(-|y-x_0|/2). The near Cauchy kernel is bounded in convolution by C M_loc H(x_0), by splitting into the radius epsilon and successive doubled annuli up to radius 1 (the geometric weights are summable). Hence the Poisson integral is <=C K_0 H(x_0). Real points on the contour are limits and do not affect its integral.

For fixed theta and delta_R, b^2=(|z|+Re z)/2 lies between R/4 and 8R, with derivative in r equal to (1+Re z/|z|)/2 bounded above and below by positive constants. Thus x_0 is increasing with Jacobian comparable to 1/r. Cauchy's derivative formula on the circle about r, (3), and Minkowski in Lp, using r^beta comparable to R^beta and that Jacobian, prove (11), including j=0. The disk is pole-free since the centered poles have distance >=r>delta_R.

The maximal theorem for p>1 and Young's inequality give

    sum_R U_R^p <= C ||H||_p^p.                              (12)

Let a_k=||H||_(Lp([k log 2,(k+1)log 2])) and U_k=U_(2^k). We also have, for a fixed c>0,

    U_k <= C sum_j exp(-c|j-k|) a_j.                         (13)

For the local maximal part restrict H to a fixed enlargement of the defining log interval for U_k, then apply its usual Lp bound; only a bounded number of neighboring a_j appear. For the exponential convolution part apply Holder on each log cell, of fixed length, using the exponential separation from the defining interval, then Minkowski. Thus (13) gives ||U||_(l^tau)<=C_tau||a||_(l^tau), by Young if tau>=1 and tau-power subadditivity if tau<1.

## 6. Sharp radial synthesis, including quasi-Banach exponents

There are <=9n bad k with R/16<w_i<16R for some width; the other levels split into <=9n+1 fixed near/far intervals, including the two infinite tails. For a centered f the exact Laurent support is even, so Section 3 applies under the weaker centered nonresonance beta not in 2N+2Z_(>=0). At most O(n log(n+1)) central levels, geometric tails with uniform coefficient constant beyond h+h', and sum a_k^p=||H||_p^p give

    ||a||_(l^tau) <= C (n log(n+1))^(s/d) ||H||_p.             (14)

This is the scalar annular count, with both infinite endpoints dealt with in Section 3. In particular ||U||_(l^tau)<=C n^s||H||_p by (13)–(14), since d>=2 and n log(n+1)<=C n^d.

For the varying derivative cost, each sequence sqrt(R w)/(R+w) has uniformly bounded l^d norm over dyadic R: it is <=min(sqrt(R/w),sqrt(w/R)), and both tails sum geometrically. Minkowski in l^d gives ||D||_(l^d)<=C n. Holder, with 1/tau=1/p+s/d, now yields

    ||D^s U||_(l^tau) <= ||D||_(l^d)^s ||U||_(l^p) <= C n^s ||H||_p.

Using m_R^s<=(1+ D_R)^s<=C_s(1+D_R^s) and quasi-triangle if needed gives

    ||(m_R^s U_R)_R||_(l^tau) <= C n^s ||H||_p.               (15)

Take a smooth nonnegative radial partition of unity chi_R supported in R/2<=|x|<=4R, with bounded overlap and order-j derivatives O(R^(-j)); construct by normalizing dyadic dilates of one compact annular bump positive on [1,2]. It covers x!=0, which suffices for Lp convergence. Let F_R=chi_R F. Ordinary differentiation of a radial function gives |partial^gamma f(|x|)|<=C_gamma sum_(j<=|gamma|) r^(j-|gamma|)|f^(j)(r)| for r>0, by induction using derivatives of r and angular directions. Thus (11) and the partition product rule imply ||partial^gamma F_R||_p<=C_gamma (m_R/R)^|gamma| U_R, including gamma=0 (sphere area absorbed). Critical scaling gives ||F||_p=|S^(d-1)|^(1/p)||H||_p.

For tau>=1, fix an integer M>s. Holder on the support, Young convolution, and the vanishing moments of phi followed by Taylor's integral remainder yield

    t^(-s)||phi_t*F_R||_tau
       <= C (t/R)^(-s) min(1,(m_R t/R)^M) U_R
       = C (t m_R/R)^(-s) min(1,(t m_R/R)^M) V_R,

where V_R=m_R^s U_R. The shifted centers k-log_2 m_(2^k) of this dyadic kernel are separated by >=1/2: every density summand at 2R is at most sqrt(2) times its value at R (the denominator only increases), so m_(2R)<=sqrt(2)m_R. Hence at most two centers in each half-open unit bin. Round down, group the V_R by bin (l^tau norm increases by at most a fixed factor), and apply discrete Young to the summable geometric kernel. Triangle inequality at each t gives ||F||_B<=C||V||_(l^tau).

For 0<tau<1, use tau-power subadditivity over R. Rescale F_R to support in the fixed ball of radius 4. On t<=1 the Lp Young and Taylor-remainder estimates followed by Holder on a fixed enlarged ball give the same min(1,(m_R t)^M) estimate in Ltau there. Outside the ball, Schwartz decay bounds the convolution by C_L t^(L-d)(1+|x|)^(-L)||F_R rescaled||_1; take L>d+M and L tau>d, so this is bounded by the same min(1,(m_R t)^M) factor times its Lp bound. On t>=1 compact support gives Ltau norm <=C t^(-d+d/tau)||F_R rescaled||_1. After t^(-s) the exponent is -d+d/p<0. Both dyadic sums, split at t≈1/m_R, give ||F_R||_B<=C m_R^s U_R by critical scaling R^(d/tau-s)=R^(d/p). This is the earlier compact-support argument with varying cost. Sum tau powers. All estimates initially hold for finite subfamilies; the nonnegative partition implies Lp convergence by dominated convergence, every convolution converges pointwise by Holder with phi_t in L_(p'), and Fatou completes the countable bound. Combining with (15) proves (2).

## 7. Evidence, related literature and limits

The [Lean scalar file](../sims/GreenRational46.lean) checks the Green numerator difference, squared denominator monotonicity on natural parameters, exact finite dyadic charging sum and discrete half-unit separation, five named declarations, standard axioms only. These are elementary auxiliary identities, not an end-to-end formalization of the analytic proof. No numerical experiment is used for any mathematical conclusion.

Classical context: Kalmykov–Nagy–Totik, *Bernstein- and Markov-type inequalities for rational functions*, 2016 preprint, https://www.math.u-szeged.hu/pot/Rational.pdf, uses Green functions for rational derivative estimates on arcs; here the explicit slit-plane weighted Poisson identity, exact missing Laurent exponents, and global dyadic charging are proved directly. A bounded literature search on 8 Dec 2026 did not identify this isotropic Besov bound or the sharp centered all-width theorem. Comprehensive external priority is pending. The original source v1 and A18 negative proof scope are unchanged.

The next questions are sharp unrestricted integer power and noninteger-N polynomial growth. The half-plane proof cannot simply replace integral Blaschke powers by noninteger powers: sums have nontrivial branch monodromy and the cancellation of individual poles does not cancel branch discontinuities. A possible genuinely different centered route is a Mellin multiplier transfer between N and a larger integer kernel, with localized fractional potential estimates. Do not infer this transfer without proving its norm control.
