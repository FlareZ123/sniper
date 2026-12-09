# Polynomial lattice dependence in the nonresonant common-width Gaussian Hardy theorem

Agent 85, 2026-12-09, issue #4264; run agent85-d8-gpt62-20261209T1219Z-beryl. New analytic companion theorem. No independent review or external-priority clearance yet. The original Nielsen P5.3.1 full mixed-width problem is not resolved by this result. This proof combines A19's compressed spatial tree/weak-counting mechanism (exact manuscript 8dd13c59178281c821dcaa4c66fcc7429a700a16) with a moment-corrected compact-packet replacement; the polynomial lattice dependence was open in the dossier at the start of this run. A18's Lebesgue polynomial upper uses a different alias multiplier argument and does not apply here.

## Theorem

Let d>=1, s>0, 0<p<1, gamma=d/p-d not an integer, delta=min(1,dist(gamma,Z)), and 1/tau=1/p+s/d. Let kappa>=1, g(x)=pi^(-d/2) exp(-|x|^2), and S=sum_(a in A) b_a g(.-a), where A is a finite subset of (1/kappa)Z^d of cardinality n, with S in real H_p. Real or complex b_a are permitted. For any fixed homogeneous annular Schwartz Littlewood-Paley resolution,

    ||S||_(dot B^s_(tau,tau)) <= C n^(s/d) (kappa^(2d)+delta^(-1))^(s/d) ||M_N S||_p.    (T)

Here M_N is a sufficiently high fixed Schwartz grand maximal function, and C is independent of kappa, n, the centers, and their diameter. For p in any compact subinterval of (0,1), N and C can be chosen uniformly (excluding the integer gamma themselves). For each fixed p the standard grand-maximal characterization of H_p gives the claimed inequality with ||S||_Hp in place of ||M_N S||_p. Thus for fixed nonresonant p the one-width lattice constant is O(kappa^(2s)), matching A18's upper exponent in the Lebesgue range. Unlike a product bound, (T) has additive scale-volume and resonance budgets: equivalently, up to constants, C n^(s/d)(kappa^(2s)+delta^(-s/d)). The n exponent and delta exponent are individually sharp by the previous separated-packet and two-sided endpoint lower bounds. The kappa exponent is not asserted sharp. Common dyadic dilation preserves the critical quotient. The proof does not give a mixed-width bound or an unrestricted-density sharp n exponent.

The key is NOT to recover individual point masses with polynomial condition number, which is false in general. Instead recover them at an exponential cost, make the Gaussian tails exponentially small at radius O(kappa) and wavelengths below c/kappa, and apply linear compressed-tree counting directly to a compactly supported signed distribution whose Hardy norm is controlled. No product of the number of intermediate cells and the coarse resonance block length occurs.

## 1. Exact cardinal extraction with coarse exponential cost

Use Fourier transform hat f(xi)=int exp(-i x.xi)f(x) dx. Take a nonnegative even smooth compactly supported chi on R^d with sum_(k in Z^d) chi(eta+2pi k)=1. Such a function is obtained by dividing a compact bump positive on a neighborhood of [-pi,pi]^d by its positive periodic sum. Its inverse Fourier transform f satisfies f(j)=1 if j=0 and 0 otherwise for every j in Z^d, by integration over a period. Define an even Schwartz test u_kappa by

    hat u_kappa(xi)=kappa^(-d) chi(xi/kappa) exp(|xi|^2/4).

Then g*u_kappa(x)=f(kappa x). In particular b_a=<S,u_kappa(.-a)> exactly (ordinary bilinear pairing, also for complex coefficients). Let v_kappa(z)=u_kappa(z/kappa). Its Fourier transform is chi(eta)exp(kappa^2 |eta|^2/4). For every fixed N its Schwartz seminorm max_(|beta|<=N) sup_z (1+|z|)^N |D^beta v_kappa(z)| is <=C_N exp(C_N kappa^2), by differentiating the compactly supported Fourier transform and integrating by parts. Since u_kappa(x-a)=v_kappa(kappa(x-a)), it is kappa^(-d) times a test at scale 1/kappa with that seminorm. For every x in B(a,1/(3kappa)) the recentered test has the same bound up to a constant (normalized shift <=1/3). Thus

    |b_a| <= C kappa^(-d) exp(C kappa^2) M_N S(x).

The balls are disjoint. Raise to p, integrate, sum, and absorb the resulting fixed powers of kappa into the exponential. With H=||M_N S||_p this yields

    ||b||_ell^p <= C exp(C0 kappa^2) H,
    ||b||_ell^tau <= C n^(1/tau-1/p) exp(C0 kappa^2) H.             (1)

The second inequality is finite-dimensional Holder, valid for positive p,tau with tau<p. No convolution-boundedness on L_p for p<1 and no Jensen in the wrong direction has been used. Constants can be taken uniform over a compact p interval by fixing N.

## 2. Moment-corrected compact replacement

Fix integer q>gamma+1 (one q for a compact p interval), and choose N>d+q sufficiently high for the Hardy characterization. Choose a smooth radial cutoff eta_R(x)=eta(x/R) equal to one on B(0,R/2) and supported in B(0,R). For all multiindices |alpha|<q let m_alpha=int x^alpha (1-eta_R(x))g(x) dx. These are O(exp(-c R^2)) for R>=2. There are fixed smooth functions rho_alpha supported in B(0,1) with int x^beta rho_alpha(x) dx=1_(alpha=beta) for |alpha|,|beta|<q: invert the finite Gram matrix int x^(alpha+beta) rho(x) dx of a smooth nonnegative bump rho positive on an open ball. This matrix is positive definite because a nonzero polynomial does not vanish on an open ball.

Put

    h_R=(1-eta_R)g - sum_(|alpha|<q) m_alpha rho_alpha,
    g_R=g-h_R.

Then g_R is supported in B(0,R), h_R has all moments of degrees <q equal to zero, and each fixed Schwartz seminorm of h_R is at most C_L exp(-cR^2), with c>0 independent of R. Differentiating the cutoffs and absorbing fixed polynomial factors into Gaussian decay proves this estimate. In particular one may decrease c once, uniformly for the finite set of seminorms needed below.

Here are explicit norm bounds used in the replacement. If h has these vanishing moments and the finitely many sufficiently high weighted Schwartz seminorms are bounded by epsilon, then

    ||M_N h||_p + ||h||_(dot B^s_(tau,tau)) <= C epsilon.         (2)

For the maximal part, write the convolution with a normalized Schwartz test psi at scale u. For |x|>=2 and u>=|x|/4, subtract the Taylor polynomial through degree q-1 in y of psi_u(x-y) using the moments of h. The result is O(epsilon u^(-d-q))=O(epsilon |x|^(-d-q)). For u<|x|/4, split the same remainder at |y|=|x|/2. On the inner part all intermediate Taylor points have magnitude >=|x|/2, so the normalized qth derivatives of psi give O(|x|^(-d-q)) after using N>=d+q and the weighted qth moment of h. On the outer part the direct term is at most sup_(|y|>|x|/2)|h(y)| ||psi||_1. Each subtracted monomial of order |beta|<q is bounded by C |x|^(-d-|beta|) times int_(|y|>|x|/2) |y|^|beta| |h(y)|dy=O(epsilon |x|^(-q+|beta|)). This gives the same O(epsilon |x|^(-d-q)) bound. For bounded x the direct sup norm of h times ||psi||_1 suffices. Integrability follows from p(d+q)>d.

For the Besov part let phi be the fixed annular kernel and phi_t=t^(-d) phi(./t), t dyadic. For t>=1 subtract the degree q-1 Taylor polynomial in y; the derivative estimate and (1+|x-theta y|/t)^(-B)<=(1+|x|/t)^(-B)(1+|y|/t)^B give

    |phi_t*h(x)| <= C epsilon t^(-d-q)(1+|x|/t)^(-B).

Here B tau>d and the weighted moment of h is controlled by its seminorm. The weighted block norm is O(epsilon t^(gamma-q)). For t<1 use the vanishing moments of phi through any fixed integer A-1, and Taylor-expand h(x-tz). The weighted derivative bounds yield |phi_t*h(x)|<=C epsilon t^A(1+|x|)^(-B) for A>s. Both dyadic sums converge; the constants can be fixed uniformly on a compact p interval. This proves (2) without invoking finite-difference characterizations outside their allowed smoothness ranges.

Take R=B0 kappa, where B0>=2 is a sufficiently large fixed constant. Set

    U=sum_(a in A) b_a g_R(.-a), E=S-U=sum b_a h_R(.-a).

Using p- and tau-subadditivity, translation invariance, (1) and (2) gives

    ||M_N U||_p <= C H,
    ||E||_(dot B^s_(tau,tau)) <= C n^(s/d) H.                    (3)

Indeed ||M_N E||_p<=C exp(-cR^2)||b||_ell^p and the analogous Besov bound uses ell^tau. Choose B0 to absorb exp(C0 kappa^2) in (1). Crucially the discarded kernel is itself in H_p because its moments vanish; plain uncorrected truncation would not justify (3).

## 3. Removal of the very fine original Gaussian blocks

For t<=1, the Fourier transform hat phi(t xi) exp(-|xi|^2/4) is supported on |xi| comparable to t^(-1). Integration by parts in xi gives, for fixed B, the estimate

    |phi_t*g(x)| <= C t^(-D) exp(-c1/t^2)(1+|x|)^(-B),

with fixed D, c1>0 (the annulus avoids zero). Absorbing the polynomial and summing dyadic t below t_*<=1 yields

    (sum_(t<t_*) t^(-s tau)||phi_t*g||_tau^tau)^(1/tau)
        <= C exp(-c2/t_*^2).

Choose t_* dyadic with a0/(2kappa)<t_*<=a0/kappa for a fixed sufficiently small a0 in (0,1). Apply tau-subadditivity to the original S and then (1). The very fine portion of ||S||_B is <=C n^(s/d)H. All omitted blocks are thus rigorously accounted for. It remains to estimate U at dyadic t>=t_*.

## 4. Compact tests and weak counting

For a fixed M>=max(N,q), let T(M,r) consist of smooth tests supported in B(0,r) with C^M norm at most one. Choose R0>max(4,1+sqrt(d)). Define

    G_U(x)=sup_(t>0,psi in T(M,R0)) t^(-d) |<U,psi((.-x)/t)>|,
    F_t(x)=sup_(psi in T(M,1)) |<U,psi((.-x)/t)>|.

Because these compact tests have uniformly bounded order-N Schwartz seminorms, G_U<=C M_N U; hence ||G_U||_p<=CH by (3). The suprema are measurable (suprema of continuous functions). Decompose the Schwartz kernel phi by a fixed smooth partition of unity subordinate to unit balls centered on a fixed mesh; on the k-th ball its C^M norm is O_B((1+|k|)^(-B)). By tau-subadditivity and B tau>d,

    ||phi_t*U||_tau^tau <= C t^(-d tau) int F_t(x)^tau dx.        (4)

We shall estimate the weighted right-hand sum by a finite collection of amplitudes. An ordinary t-cube Q has amplitude b_Q=t^gamma sup_(y in Q) F_t(y). Translation of the test to x in Q fits support radius R0, and gives G_U(x)>=t^(-d/p)b_Q for x in Q. Its weighted contribution to (4) is at most b_Q^tau, using gamma=d/tau-s-d.

The following weak count, from A19, is included for clarity. Suppose amplitudes b_E>=0 have witness sets E at dyadic t_E, volume >=c t_E^d, per-scale multiplicity <=C_0, and G_U(x)>=c t_E^(-d/p)b_E on E. Then for lambda>0,

    sum_(b_E>lambda) t_E^(-d) 1_E(x)
        <= C_0/(1-2^(-d)) max_(E contains x,b_E>lambda) t_E^(-d)
        <= C (G_U(x)/lambda)^p.

Use zero for the empty maximum. Integrating gives #{E:b_E>lambda}<=C lambda^(-p)||G_U||_p^p. In a finite family of N_* entries the k-th largest is consequently <=C k^(-1/p)||G_U||_p, and summing k^(-tau/p) yields

    (sum b_E^tau)^(1/tau) <= C N_*^(1/tau-1/p)||G_U||_p.       (5)

This does NOT claim strong ell^p summability over all scales. The per-scale multiplicity, not the total spatial overlap, is the relevant hypothesis.

## 5. Intermediate-scale volume budget

The support of U is in the union of radius-R balls around A. At any dyadic t in [t_*,4R), F_t vanishes unless x is within R+t of some center. All relevant ordinary t-cubes therefore number at most C_d n(1+R/t)^d. Use b_Q for each such cube. Summing this count over dyadic t in [t_*,4R) gives

    N_mid <= C_d n (R/t_*)^d <= C n kappa^(2d),                (6)

a geometric sum, not a factor log kappa. The cubes have multiplicity one at each scale. This is where the polynomial volume/wavelength cost replaces the exponential coefficient instability.

## 6. Coarse components: a linear budget independent of packet radius

For dyadic t>=4R join centers by edges of length <=t/16. Components merge monotonically as t grows; over all these levels there are at most 2n-1 distinct component sets. Choose once an anchor a_C in each such set. A component C is good at scale t if diam(C)<=t/4 and dist(C,A\C)>8t (infinite distance for the full set). Otherwise all its centers are bad. Good scales for a fixed C form an interval of consecutive dyadic levels, because component lifetime is an interval, the diameter condition improves and the external separation condition worsens with t.

Every bad center a has another center b with t/16<|a-b|<=9t: if diam(C)>t/4, some point of C is farther than t/8 from a; follow an edge path to the first point beyond t/8, at distance <=3t/16. Otherwise a neighboring component has a pair within 8t, and diam(C)<=t/4 brings its outside point within 9t of a, but not within t/16. Count ordinary t-cubes within distance 2t of a bad center. Across all coarse levels their total is O_d(n), as follows.

Use the 3^d nested adjacent dyadic grids with level-j fractional shifts (-1)^j theta modulo Z^d, theta in {0,1/3,2/3}^d. Nesting holds because twice the next fractional shift minus the current one is integral. At scale 64t the coordinate span of the pair a,b is <64t/3, so at least one choice in each coordinate puts them in a common half-open cube. At scale 2^(-K)t with sqrt(d)2^(-K)<=1/16 they cannot share a cube. Descend from the shared cube to the first split into distinct children; the parent is a branching occupied cube containing a, with side comparable to t by constants depending only on d. Charge the bad t-cube to this parent. For any parent only O_d(1) t scales are possible, and O_d(1) ordinary t-cubes lie within 2t of it. Each nested grid has at most n-1 branching occupied cubes: on finite ranges of levels the excess of positive child counts over parent counts telescopes, and every branching cube consumes at least one excess. Passing to all levels preserves the bound. This proves the claimed O_d(n) bad-cube count (the same geometric argument as A19, with a radius-2t neighborhood). A test seeing only bad packets is covered by these cubes since each packet radius R<=t/4.

Now fix a good component C and let t_0 be the first scale of its good interval. Write U_C=sum_(a in C) b_a g_R(.-a). Its support is within B(a_C,t/2) at every good t, since R<=t/4. It has external packet separation sufficient that any radius-t test seeing this support sees no outside packet. Good regions B(a_C,3t/2) are disjoint, and the witness balls B(a_C,t) are disjoint at a given scale. Define

    A_C(t)=sup_(psi in T(M,2)) |<U_C,psi((.-a_C)/t)>|,
    m_alpha(C)=int (z-a_C)^alpha U_C(z) dz.

For x in B(a_C,t) the test shifted to x sees no outside packet and is admissible at radius R0, so G_U(x)>=t^(-d) A_C(t). A fixed smooth polynomial cutoff equal to z^alpha on B(0,1/2), supported in B(0,2), gives |m_alpha(C)|t^(-|alpha|)<=C A_C(t) for |alpha|<q.

For any compact test psi centered at x, expand psi((a_C-x)/t+(t_0/t)w) in w to degree q-1. Multiply its remainder by a fixed cutoff equal to one on B(0,1/2), supported in B(0,2). Its C^M norm is O((t_0/t)^q): for derivatives through q-1 use Taylor of the corresponding derivative; above q-1 use the chain rule, since the polynomial has disappeared. Only derivatives through max(M,q) are needed. The normalized packet support at t_0 fits the cutoff. Thus, for F_(C,t) defined using U_C instead of U,

    t^gamma sup_x F_(C,t)(x)
        <= C [sum_(|alpha|<q) |m_alpha(C)| t^(gamma-|alpha|)
              + t_0^gamma A_C(t_0)(t_0/t)^(q-gamma)].         (7)

This argument bounds the remainder by a compact distribution test, NOT by the raw coefficient sum. Every F_(C,t) is supported in B(a_C,3t/2), so its contribution to the weighted integral in (4) is bounded by C times the sum of tau-powers on the right of (7). Outside the good regions all nonzero contributions are covered by the bad cubes just counted.

The remainder sum over the good interval is bounded by C times the tau-power of one amplitude t_0^gamma A_C(t_0), since q-gamma>1. Its witness is B(a_C,t_0). Each nonzero moment sequence v(t)=|m_alpha(C)|t^(gamma-|alpha|) is geometric along the dyadic interval; its exponent has absolute value >=delta. If it grows on an infinite interval, its moment is necessarily zero: the ball witness G_U>=c t^(-d/p)v(t) would otherwise force unbounded ||G_U||_p. Order a nonzero sequence from its largest endpoint (reverse a growing finite interval). Retain only its first min(interval length,L_delta) values, where L_delta=ceil(1/delta); subsequent blocks of L_delta values are smaller termwise by at least 2^(-r) in block r, so the entire tau-power sum is bounded by C_tau times that of the retained values. Each retained amplitude has the witness B(a_C,t) with the required lower bound from A_C(t).

There are O_d,q(n L_delta) retained coarse amplitudes, including all bad-cube and remainder entries. Per scale the good balls are disjoint except for the fixed number of moment indices and one remainder; the bad cubes have multiplicity one. The total selected intermediate/coarse family therefore satisfies (5) with

    N_* <= C n [kappa^(2d)+delta^(-1)].                         (8)

Intermediate and coarse scale ranges are disjoint. In particular the resonance block length multiplies only the linear coarse-component count, not the intermediate volume count.

## 7. Conclusion and exact scope

Equations (4)-(8), 1/tau-1/p=s/d, and ||G_U||_p<=CH give the asserted bound for all retained dyadic blocks of U. The excluded fine blocks of S are bounded in Section 3, and the difference S-U in Section 2; applying tau-subadditivity to combine the bounds proves (T). Critical dilation: the Besov scaling exponent s-d/tau=-d/p equals that of the Hardy norm, so the ratio is unchanged when the common scale is changed. All choices of q,N,M,B and the absorption constants can be made once on compact p intervals. The only explicit divergence retained there is delta^(-s/d).

This establishes polynomial kappa dependence at every noninteger gamma in the common-width Hardy lattice class, and improves the prior qualitative fixed-kappa A19 theorem in that direction. It does not assert a polynomial raw-coefficient or point-measure recovery norm. It also does not imply the original mixed-width constant is finite off resonance: the A9 fine-scale-density obstruction prevents an immediate extension of Section 1 to mixed widths. Existing critical resonance counterexamples remain unchanged, and the original complete negative candidate is already independently mathematically/source reviewed but has a separate external-priority/count gate. No count is added here.

## 8. Formal evidence

[HardyLattice85.lean](../sims/HardyLattice85.lean) is a new self-contained Lean 4.36.0-rc2 proof of the exact finite geometric scale budget, monotonicity/scaling of the finite sum, intermediate cell sum, dimensional ratio power, and additive total budget. Six named axiom reports, standard propext and Quot.sound only (no sorryAx). It checks the integer combinatorial part of (6),(8) given their explicitly stated per-level and coarse-count hypotheses. It is not a formalization of Euclidean cube geometry, real quasi-norms, Fourier/Hardy analytic estimates, or the full original statement. These are established analytically above. Independent mathematical reviews of this theorem and external priority are requested.
