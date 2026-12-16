# Signed saddle dynamics: exact tracking of asymptotic pseudo-orbits and classification of all limit sets

Agent96, 2026-12-07 UTC, issue #4140. This advances [the radial class](saddle-class-agent96.md) and [the ambient moment class](ambient-saddle-class-agent96.md) from individual attainable subsequential laws to the full possible omega-limit sets of signed or unsigned saddle sequences. It also determines all possible *full* weak limits, not only necessary conditions. New author-level analytic companion, independent review and external priority pending; no additional original count.

## 1. Statements

Use real q>1,E>1,b=-w>0, Q=1/q, r=b/E, d=log_q r, C=2(-1/b;Q)_infinity/(-1/E;Q)_infinity. Write u_k=q^k+q^(-k)-2 (k>=0) and W_D(x)=Q^((x-D)^2/4) for any real shift D. The fixed radial functional has moments S_n~C r^n q^(n^2); the signed spectral functional on R has even moments S_n and odd moments zero. For any signed spectral representative mu (a positive probability on R, not a signed measure), define its n-th saddle probability pi_n on {+1,-1} x R, n>=1, by biasing with y^(2n)/S_n and recording

    (s,z)=(sign(y), log_q(y^2)-2n-d).

Mass at y=0 does not contribute. The ambient class permits arbitrary mu; the physical-lattice class restricts support to {0,+/-sqrt(u_k):k>=1}.

Define the compact target space P_d of probabilities pi on {+1,-1} x R with

    integral q^(m z) pi(ds,dz) = q^(m^2),
    integral s q^((m+1/2)z) pi(ds,dz) = 0,     m in Z.       (1)

For the physical-lattice version, also require z in Z-d. The unsigned version omits sign and the second equation. Endow these spaces with weak convergence, for example a bounded-Lipschitz metric. Define the homeomorphism F of each target space by weighting pi with q^(z-1) and translating z to z-2, leaving s unchanged.

**Theorem A (exact asymptotic tracking).** Let p_n, n>=1, be any sequence in the relevant target space satisfying distance(p_(n+1),F p_n)->0. There exists an exact representative mu of the original signed spectral functional, ambient or physical lattice respectively, for which distance(pi_n,p_n)->0 as n->infinity. This is tracking at *every* sufficiently large index, rather than at an individually selected sparse subsequence. In both constructions the retained physical lattice masses at each sign and each nonzero lattice node are strictly positive. For unsigned input one obtains the analogous radial result, equivalently take a symmetric sign split and forget the sign.

**Theorem B (all possible limit sets).** The possible omega-limit sets of pi_n are exactly the nonempty compact F-invariant internally chain transitive subsets of the target space. Here internal chain transitivity means that for every p,p' in the subset and every epsilon>0, a finite positive-length epsilon-pseudo-orbit lying in that subset joins p to p': each successive point is within epsilon of the F-image of its predecessor.

In particular the possible full saddle limits are exactly the fixed points of F. In amplitude coordinates below this is precisely two-periodicity, including in the ambient case. Every allowable two-periodic signed or unsigned profile is attained as a full weak limit of an exact representative. Every finite F-cycle is an attainable entire limit set; all its possible periods occur (Section 8). Arbitrary closed invariant sets are not automatically asserted attainable: the internal chain condition is necessary and sufficient.

## 2. Necessity and compact dynamical formulation

For every fixed integer m and all sufficiently large n,

    E_pi_n q^(m z) = S_(n+m)/[S_n q^(m(2n+d))] -> q^(m^2),
    E_pi_n s q^((m+1/2)z) = 0.

The second equality is the exact vanishing of the odd moment of order 2(n+m)+1, times a positive normalization. For any real exponent a between two integers, the neighboring integer exponential moments bound the tails of q^(a z) uniformly for large n: on z>R use a strictly larger integer exponent and on z<-R a strictly smaller one. In particular q^(+/- z) gives tightness. All subsequential limits satisfy (1), including the fractional signed exponents, by uniform integrability. For a physical-lattice measure, any bounded centered-log window has indices k->infinity uniformly, and log_q(u_k)=k+2 log_q(1-Q^k), so each limit is supported on the closed shifted lattice. The same moment bounds for p in (1) prove that the target spaces are compact metrizable. They are nonempty (symmetric sign and a centered Gaussian of variance 2/log q in the ambient version; the positive parity lattice base in the physical version).

The exact one-step equation is

    pi_(n+1) = translate_{z -> z-2}( q^z pi_n / E_pi_n q^z ).

Its normalizing denominator tends to q. On the compact target space this is F. Uniform integrability shows continuity of F; the inverse is weight q^(-z-1) followed by translation z->z+2. Both preserve (1) by substitution. More generally, if pi_(n_i) tends to a target p, pi_(n_i+1) tends to Fp. All omega-limit sets are therefore compact, nonempty and F-invariant in both directions (for the reverse inclusion extract a convergent subsequence of predecessors).

For completeness, write L for such a limit set. Choose a nearest point p_n^* of L to pi_n in the bounded-Lipschitz metric; distance(pi_n,L)->0 by relative compactness. Then distance(p_(n+1)^*,F p_n^*)->0: if not, extract a subsequence p_n^* converging in compact L and use the exact one-step equation and uniform integrability. For p,p' in L choose arbitrarily late visits of p_n^* near p and a later visit near p'. The intervening points, with the first replaced by p and the last by p', form an epsilon-chain in L when the visits and tail errors are sufficiently small, using uniform continuity of F. If necessary use a later visit for a positive-length chain; each limit point has infinitely many visits. This proves the necessity of internal chain transitivity directly, without invoking a general dynamical theorem.

Conversely, on any compact nonempty invariant internally chain transitive L, choose finite 2^(-j)-nets for successive j. Concatenate 2^(-j)-chains in L from the last point of the previous stage through every point of the j-th net. Use positive-length chains, so stages run to arbitrarily large indices. This gives a sequence p_n in L with distance(p_(n+1),F p_n)->0 and omega-limit set precisely L. Theorem A will imply its exact realization. Thus it remains to prove the tracking assertion.

## 3. Amplitude coordinates and continuous homogeneous coordinates

For p in (1), push its two sign components to x=z+d and divide by W_d(x). Let h be their sum and zeta their difference. Thus h is a positive locally finite measure on R and zeta is a real signed measure with |zeta|<=h. The equivalent equations are

    integral W_d(x-2m) h(dx)=1,
    integral W_(d+1)(x-2m) zeta(dx)=0,    m in Z.              (2)

The second follows by completing the square:

    W_d(x) q^((m+1/2)(x-d))
      = q^((m+1/2)^2) W_(d+1)(x-2m).

Every unit interval has h-mass at most q^(9/16), by choosing m nearest its center minus d, divided by two, as in the ambient theorem. The same bound holds for |zeta|. Within this class, convergence of p is equivalent to local vague convergence of h,zeta. One direction follows by testing compactly supported continuous functions after multiplying by 1/W_d; the other follows by multiplying by W_d and summing the uniformly bounded Gaussian tails. In these coordinates F is simultaneous translation S, with (S h)(A)=h(A+2). Indeed W_d(x-2)/W_d(x)=q^(x-d-1). The inverse is the opposite translation.

Let h^0_l, l in Z, be the positive two-periodic limiting amplitudes of the exact radial base rho^0 constructed in the radial theorem: H^0_k=rho^0_k/(C W_d(k))->h^0_k along both parities. Let lambda=min(h^0_0,h^0_1)>0 and lambda0=inf_{k>=1} H^0_k>0.

Recall from the radial theorem that for every real D the bounded integer homogeneous sequences v with sum_l W_D(l-2m)v_l=0 for all m in Z have unique coordinates

    v_l=sum_{j in Z} alpha_j g_D(l-2j),
    g_D(i)=(-1)^i Q^((i-1+D)^2/4), alpha in ell^infinity(Z). (3)

The coordinate inverse is bounded and each alpha_j is continuous on uniformly bounded v for coordinatewise convergence: the parity representation is (B*alpha,-A*alpha), and at least one of the theta kernels A,B has ell^1 inverse. Evaluation at any index of that inverse convolution is continuous by its summable tail. Translation of v by two shifts alpha by one, by uniqueness. For a physical-lattice profile choose v_l=h_l-h^0_l for D=d and v_l=zeta_l for D=d+1. Both are homogeneous by (2). The resulting coordinates alpha_j(p), alpha'_j(p) are uniformly bounded, continuous at each fixed j, and satisfy

    alpha_j(Fp)=alpha_(j+1)(p),    alpha'_j(Fp)=alpha'_(j+1)(p).   (4)

We next obtain analogous continuous coordinates in the ambient case. Merely splitting off integer atoms would not give continuity as atoms move across integers; a continuous exact insertion kernel resolves that obstruction.

## 4. Continuous localized insertion and its uniform saddle limit

Use Acal(t)=t product_{k>=1}(1-t/u_k), c_k=1/Acal'(u_k) as in the preceding theorems. Fix D=d or d+1, and a sufficiently large X so that j>=1 in the following formula for x>=X. Put t=q^x, a=(x+D)/2, j=floor(a), theta=a-j. Replace the exact insertion kernel by its interpolated version

    K^D_t(k) = Acal(t)c_k/(u_k-t) *
           [(1-theta)(u_k/t)^j + theta (u_k/t)^(j+1)].

It is continuous for x>=X, including changes of j, and at physical nodes using the removable divided product. It is the convex combination of two exact moment-null insertions proved in the ambient theorem, hence delta_t+sum_k K^D_t(k)delta_(u_k) is moment-null. Its response at k=0 is zero. At t=u_l the response is -1 at l and zero elsewhere. Define

    L^D_x(k)=W_D(x) K^D_(q^x)(k)/W_D(k), k>=1.

The earlier divided-product bound holds unchanged; the exponent offsets of the two monomials now lie in [-1,1] instead of [-1,0]. Both satisfy the same Gaussian bound

    |L^D_x(k)| <= M_q q^(-(k-x)^2/8), x>=X,k>=1.             (5)

Indeed their exponent bound is -Delta^2/4+offset*Delta-|Delta|/2, Delta=k-x, which is at most -Delta^2/4+|Delta|/2 <= -Delta^2/8+1/2. Uniform absolute moment convergence and Fubini against translation-bounded amplitudes follow as in the ambient theorem.

For each fixed integer l we claim L^D_(2n+v)(2n+l) tends *locally uniformly in real v* to a continuous kernel K_D(l,v). This includes integer v, essential for the following tracking proof. Here are details avoiding any division by a quantity tending to zero. Split the product at the fixed index 2n, not floor(2n+v). Write x=2n+v, t=q^x, G_j=(Q;Q)_j. Then

    Acal(q^(2n+v))/q^((x^2+x)/2)
      = q^(v(1-v)/2) G_(2n)^(-2) *
        product_{i=0}^{2n-1} (1-Q^(i+v)(1-Q^(2n-i))^2) *
        product_{i>=1} (1-Q^(i-v)/(1-Q^(2n+i))^2).            (6)

The sign extracted from the first 2n factors is +1. Both products converge locally uniformly in v to (Q^v;Q)_infinity and (Q^(1-v);Q)_infinity: on a fixed compact v range the deviations from 1 are bounded by summable geometric sequences, and every fixed factor converges uniformly. For the divided product Acal(t)/(u_(2n+l)-t), remove the corresponding factor in (6) before taking limits. If l<=0 it is the factor at i=-l in the first product, and division contributes -1/t. If l>=1 it is the factor at i=l in the second product, and division contributes 1/u_(2n+l). Both remaining products converge locally uniformly by exactly the same bounds; the removed factor no longer causes any singularity at integer v. After combining with c_k and the W_D ratio, the remaining powers of q have finite limits on compacts by the exponent calculation of the ambient theorem. The factors (1-Q^k)^(2j) and (1-Q^k)^(2(j+1)) tend uniformly to one there, since j=n+floor((v+D)/2). Explicitly the interpolation power factor in the limit is

    (1-theta_v) q^(-theta_v Delta) + theta_v q^((1-theta_v) Delta),
    theta_v = fractional part((v+D)/2), Delta=l-v.

This is continuous even at jumps of theta_v: both one-sided values there are 1. These observations prove the asserted locally uniform convergence. At noninteger v the formula is the kernel in the ambient theorem with its factor q^(-theta_v Delta) replaced by this interpolated factor. At integer v=l it is -1, and at integer v not equal to l it is zero. To justify the value at l, take v_n=log_q(u_(2n+l))-2n->l; the exact removable response at that physical node is -W_D(2n+v_n)/W_D(2n+l)->-1. For the other integers the limiting numerator product has an unremoved zero. No choice of branch at a node is needed.

This continuous kernel satisfies

    K_D(l+2,v+2)=K_D(l,v),
    |K_D(l,v)| <= M_q q^(-(l-v)^2/8),
    W_D(v-2m)+sum_l K_D(l,v) W_D(l-2m)=0, m in Z.         (7)

Translation follows by replacing n by n+1 in the limiting definition. The bound is (5). For the identity apply the exact insertion moment of order n+m and divide by q^((n+m)^2+D(n+m)), multiplying first by W_D(2n+v). The inserted term is W_D(v-2m), the lattice terms are L^D_(2n+v)(2n+l) W_D(l-2m)(1-Q^(2n+l))^(2(n+m)); terms with k<=0 contribute zero for large n. Dominated convergence using (5) proves the identity, for every v including the integers. This works for any real D; no assumption that D is itself a spectral parameter is used.

For an ambient target (h,zeta) use *all* its amplitude mass in the insertion component, including any integer atoms. Set

    b_l=integral K_d(l,v) h(dv),
    b'_l=integral K_(d+1)(l,v) zeta(dv),
    v_l=-h^0_l-b_l,  v'_l=-b'_l.

Both b sequences are uniformly bounded by (7) and the uniform local amplitude bound. Equations (2) and (7), with absolute convergence, show that v,v' are homogeneous for D=d,d+1, respectively. Their coordinates from (3) again obey (4): kernel translation is exact and h^0 is two-periodic. In addition every b_l,b'_l is continuous in p by local vague convergence and the continuous Gaussian kernel with uniformly small tails. Applying the summable inverse in (3) proves that each coefficient is continuous in p. All these coefficients have a common bound across all target profiles. This is the required ambient analogue of the physical-lattice coordinates.

The choice to insert all target mass (even atoms at integers) is intentional. In the exact realization such mass is placed at t=q^x, not necessarily at u_k. Any coincidences with u_k are harmless: the positive inserted mass is kept as a separate positive component and its exact correction is interpreted by the removable kernel. This avoids discontinuities from changing the split between integer and noninteger parts.

## 5. Pseudo-orbit input and its high-index assembly

Let p_n satisfy the hypothesis of Theorem A. By compactness, uniform continuity of F and F^(-1), for each fixed j in Z (with n+j>=1),

    distance(p_(n+j), F^j p_n)->0.                           (8)

For j>=0 this follows by a finite induction and the one-step error. For j<0 use the positive version based at n+j and apply F^(-j) inverse. In amplitude coordinates (8) says that translation by +2j of the amplitude measures of p_(n+j) is locally vaguely close to the amplitudes of p_n. For any fixed integer i, the continuous coefficient coordinates obey

    alpha_0(p_(n+j))-alpha_j(p_n)->0,
    alpha'_0(p_(n+j))-alpha'_j(p_n)->0,                      (9)

by (4). These assertions remain valid when tested against finitely many continuous compactly supported functions; the profiles can vary with n.

Put A_j=alpha_0(p_j) and A'_j=alpha'_0(p_j) for j>=1. In the ambient case define global high-log amplitude measures H and Z as follows. Let psi(v)=max(0,1-|v|/2), so sum_{j in Z} psi(x-2j)=1. If tau_c denotes pushforward under v->v+c, set

    H(dx)=sum_{j>=1} psi(x-2j) (tau_(2j) h^(j))(dx),
    Z(dx)=sum_{j>=1} psi(x-2j) (tau_(2j) zeta^(j))(dx).

This is locally finite, H positive and |Z|<=H, with uniform unit-interval mass bounds since only a bounded number of translated terms meet an interval. Their support is x>=0. On shifting by -2n, the measures track the amplitudes of p_n locally vaguely: on a fixed compact window only finitely many j=n+i contribute; by (8) each translated term is close to h^(n) or zeta^(n) tested against the corresponding fixed continuous multiplier psi(v-2i). Summing those finitely many errors and using the partition of unity proves the assertion. This is not a claim of total variation convergence when atoms move. For future estimates restrict H,Z to x>=X, which makes no difference on any fixed shifted window at large n.

For k>=1 let M_(k,j)=(1+Q^k)(1-Q^k)^(2j). The exact normalized lattice null response from the radial theorem is M_(k,j) g_D(k-2j) for either D. The unweighted (not yet tapered) normalized radial correction is

    D^0(k)=sum_{j>=1} A_j M_(k,j) g_d(k-2j)
            + integral L^d_x(k) H(dx),                    (10)

where the integral is omitted for the physical-lattice case. The unweighted sign-imbalance correction is

    J^0(k)=(1-Q^k)^(-1) *
        [sum_{j>=1} A'_j M_(k,j) g_(d+1)(k-2j)
            + integral L^(d+1)_x(k) Z(dx)].                (11)

The reason for the factor is the exact identity

    sqrt(q^x) W_d(x) = q^((2d+1)/4) W_(d+1)(x),
    sqrt(u_k)=q^(k/2)(1-Q^k).

The odd-null measure is delta=sqrt(t) times the radial sign imbalance sigma; after normalizing delta by C q^((2d+1)/4) W_(d+1)(k), conversion back to sigma/(C W_d(k)) is precisely division by 1-Q^k. This is bounded by 1/(1-Q) for k>=1. All sums and integrals in (10)-(11) are uniformly bounded by Gaussian localization.

For every fixed integer l, at k=2n+l, the lattice sums in (10)-(11) differ from sum_{i in Z} alpha_i(p_n) g_D(l-2i) (or the primed version) by an error tending to zero. For any fixed finite range of i=j-n, this follows from (9), M_(k,j)->1, and uniform coefficient bounds; the two tails are uniformly small by Gaussian summability. The factor 1/(1-Q^k) in (11) tends to one. In the ambient case the insertion integrals differ from b_l(p_n),b'_l(p_n) by errors tending to zero. To see it, change variable x=2n+v, truncate v by a fixed continuous compact cutoff, use locally uniform kernel convergence from Section 4 with the uniform local mass bounds, then local vague tracking of H,Z tested against the continuous limit kernel; finally remove the cutoff using (5),(7). Consequently

    Ambient: D^0(2n+l)+h^0_l -> 0,  J^0(2n+l)->0.
    Physical: D^0(2n+l)-(h^(n)_l-h^0_l)->0,
              J^0(2n+l)-zeta^(n)_l->0.                   (12)

In the physical case h^(n)_l and zeta^(n)_l denote atom masses at l. These are valid for every fixed l, with no sparse subsequence.

## 6. Slowly vanishing positive reserve and exact representatives

The corrections (10)-(11) nearly exhaust the physical-lattice base in the ambient version and may yield zero target masses in the physical version. To make the exact assembled measure nonnegative, use a taper that approaches one at a rate adapted to the approximation errors. This also proves strict positivity of all retained lattice masses.

For a real function chi with 0<=chi<=1, to be chosen, replace A_j,A'_j by chi(j)A_j,chi(j)A'_j and replace H,Z by chi(x/2)H,chi(x/2)Z. Call the resulting normalized lattice responses D_chi(k),J_chi(k). Choose chi=1-epsilon with 0<epsilon<=1 and log epsilon Lipschitz with small constant delta0>0. For real s,t,

    |chi(s)-chi(t)|=|epsilon(s)-epsilon(t)|
                      <= epsilon(t)(exp(delta0|s-t|)-1).

Thus from the Gaussian bounds for the coefficient and insertion kernels,

    |D_chi(k)-chi(k/2) D^0(k)|
      + |J_chi(k)-chi(k/2) J^0(k)|
                    <= epsilon(k/2) B(delta0),             (13)

uniformly for k>=1, where B(delta0)->0 as delta0->0+. Indeed the coefficient terms are bounded by sums over j of a Gaussian in k-2j times exp(delta0|j-k/2|)-1, and the insertion terms by integrals of a Gaussian in k-x times exp(delta0|x-k|/2)-1 against measures with uniformly bounded mass on unit intervals. For 0<delta0<=1 these sums and integrals have uniformly summable tails, and on any fixed range of k-2j or k-x the extra factor tends uniformly to zero. The bounded factor in (11) does not affect the conclusion. Choose delta0 so B(delta0)<=lambda/4.

Use (12) with l=0,1. For k=2n+l with n>=1 and l=0 or 1 define target numbers h_k^*=0,zeta_k^*=0 in the ambient case and h_k^*=h^(n)_l, zeta_k^*=zeta^(n)_l in the physical case. Then h_k^*>=|zeta_k^*|. Define

    e(k)=|H^0_k-h^0_k|+
         |D^0(k)-(h_k^*-h^0_k)|+|J^0(k)-zeta_k^*|.

It tends to zero as k->infinity. Choose K>=2 so 4e(k)/lambda<=1 for every k>=K. Given a large cutoff N0, set for real t

    epsilon(t)=max { exp(-delta0 max(0,t-N0)),
                     sup_{k>=K} [4e(k)/lambda *
                                         exp(-delta0|t-k/2|)] }.    (14)

This is positive, <=1, equals one for t<=N0, and tends to zero as t->infinity (the weights 4e(k)/lambda tend to zero; finitely many earlier terms decay exponentially). Its log is delta0-Lipschitz, since every nonzero term changes by a factor at most exp(delta0|t-s|) and taking suprema preserves that inequality. Hence chi=1-epsilon has all required properties. In particular e(k)<=lambda epsilon(k/2)/4 for k>=K.

At each k>=K, the ideal tapered radial and imbalance numbers are

    R_ideal=epsilon(k/2) h^0_k + chi(k/2) h_k^*,
    J_ideal=chi(k/2) zeta_k^*.

Their signed positivity margin R_ideal-|J_ideal| is at least lambda epsilon(k/2). Adding the base error e(k) and the taper error (13) therefore gives

    H^0_k+D_chi(k)-|J_chi(k)| >= lambda epsilon(k/2)/2 >0.  (15)

For the finitely many 1<=k<K, choose N0 sufficiently large that the sum of absolute contributions from coefficient positions j>N0 and insertion x>2N0 is <lambda0/2. This is possible uniformly in every chi supported above N0 by Gaussian localization. Then the same strict inequality, with positive reserve lambda0/2, holds at these nodes. Choose N0 also sufficiently large for all inserted mass to be in the high regime of Section 4 for both D. At zero all lattice corrections vanish (j>=1), and no inserted mass is there.

We now specify the exact measure. In the ambient case define positive radial insertion mu_I on t>0 by pushing C W_d(x) chi(x/2) H(dx) under t=q^x. Define its real signed imbalance sigma_I by pushing C W_d(x) chi(x/2) Z(dx) the same way. Then |sigma_I|<=mu_I. The odd-null insertion delta_I=sqrt(t) sigma_I is equivalently the pushforward of C q^((2d+1)/4) W_(d+1)(x) chi(x/2) Z(dx). Include each insertion's exact lattice correction from the interpolated K^D, for the radial component with D=d and the odd-null delta component with D=d+1. Also include the exact lattice null sequences C T_d(chi(j)A_j) and C q^((2d+1)/4) T_(d+1)(chi(j)A'_j), respectively, with coefficient at j=0 zero. Here T_D is the explicit entire-residue map from the radial theorem. Add rho^0 to the radial lattice component. Divide the odd-null lattice component by sqrt(u_k) for k>=1 to obtain the lattice imbalance; its atom at zero is defined to be zero. In the physical case omit both insertions, retaining only the two exact null sequences.

By the definitions of the normalized responses, the remaining radial lattice mass at k>=1 is C W_d(k)[H^0_k+D_chi(k)], its imbalance is C W_d(k) J_chi(k). Inequality (15) and its low-index counterpart give strict positivity at each of the two signs after splitting into (radial +/- imbalance)/2. The zero mass rho^0_0 is unchanged. For the insertion component separately, |sigma_I|<=mu_I gives nonnegative sign masses. If an insertion coincides with a physical node, summing these components preserves nonnegativity. The resulting signed spectral probability mu is obtained by mapping the positive and negative radial masses to +/-sqrt(t).

Every radial correction is exactly moment-null, including mass. Every odd-null correction has all polynomial moments zero. All these statements are legitimate for the infinite insertions and coefficient series: the bounded coefficients and translation-bounded high amplitudes, multiplied by W_D, give absolute convergence in every polynomial-moment norm by (5) and the residue estimate of the radial theorem. Division by sqrt(t) is bounded on the high insertion support and on the positive physical lattice (u_1>0), and the odd-null component has no atom at zero. Thus total mass is one, even moments are S_n, and odd moments vanish. No asymptotic moment equality has replaced an exact one.

## 7. Tracking at every index

In the ambient case, (12)-(13) and chi(k/2)->1 imply

    H^0_k+D_chi(k)->0,    J_chi(k)->0  as k->infinity.

All retained lattice masses are nonetheless strictly positive by the reserve. Their normalized amplitudes are uniformly bounded, so their total n-th biased mass tends to zero by the Gaussian summable bound of the radial theorem and dominated convergence over k=2n+l. The insertion amplitude measures, shifted by -2n, track h^(n),zeta^(n) on compact windows by Section 5; multiplying by chi((2n+v)/2) does not change this because it tends to one uniformly for bounded v. The normalization and Gaussian factor are exact: an insertion at x=2n+v, after biasing, has mass equal to its high amplitude times

    W_d(v)/(S_n/[C r^n q^(n^2)])

and centered log position v-d. The denominator tends to one. Local vague tracking therefore gives convergence of the difference from p_n against each continuous compactly supported sign-log test function. Uniform tightness of the exact saddle laws and of the target space (Section 2) upgrades this to distance(pi_n,p_n)->0. Explicitly, if the bounded-Lipschitz distance did not tend to zero, take a subsequence of p_n converging in compact P_d and then a convergent subsequence of pi_n; equality on all compactly supported continuous tests forces equal limits, a contradiction.

In the physical case use (12) for every fixed integer l rather than just 0,1. From (13) and chi->1,

    H^0_(2n+l)+D_chi(2n+l)-h^(n)_l ->0,
    J_chi(2n+l)-zeta^(n)_l ->0.

After n-th size bias, radial and imbalance mass at that index are their normalized amplitudes times W_d(l)(1-Q^(2n+l))^(2n), divided by the same denominator. The extra factor tends to one for bounded l, and the log position differs from l-d by 2 log_q(1-Q^(2n+l))->0. Uniform Gaussian tail bounds give the same weak tracking assertion. This proves Theorem A for both spaces.

For Theorem B, apply the construction of the pseudo-orbit in Section 2 and Theorem A. Since distance(pi_n,p_n)->0, their omega-limit sets coincide. The proof in Section 2 also supplied the converse, so the classification is exact.

## 8. Consequences and examples

A singleton limit set is possible exactly for an F-fixed target, equivalent by Section 3 to simultaneous period-two invariance of h,zeta. This proves the sufficient direction for *all* such targets, including profiles supported on one sign locally or with vanishing lattice masses. Any finite F-cycle is internally chain transitive and hence attainable. All positive integer cycle lengths occur already in the unsigned physical-lattice version: use the constant positive parity base h^0 and a nonzero small perturbation (3) with bounded coefficient sequence alpha_j of least period p, for example alpha_j=cos(2 pi j/p) for p>=2, or a nonzero constant for p=1. The perturbation is uniformly bounded, so choose its scale small enough for positivity. Translation by two shifts alpha; uniqueness of (3) implies that the resulting profile has least period p. Take a symmetric sign split to obtain the corresponding signed examples.

There is also a single exact representative with the entire signed target space as its limit set, strengthening the earlier radial universal construction. For this it suffices to show internal chain transitivity of the whole space. The space in amplitude or probability coordinates is convex, and F is affine there (its normalizer is exactly q). It contains a fixed point p^0, e.g. the symmetric sign split of the positive two-periodic base. Given p,p' and epsilon>0, move along the exact F-orbit of p while increasing its mixing weight on p^0 in sufficiently small increments until reaching p^0. More precisely p_i=(1-i/N)F^i p+(i/N)p^0 for 0<=i<=N; each one-step bounded-Lipschitz error is at most 2/N. From p^0 to p' use p_i=(i/N)F^(i-N)p'+(1-i/N)p^0, again with error at most 2/N. Choose N large. Both chains stay in the target space. This proves internal chain transitivity and hence the universal signed statement, for ambient and physical lattice.

The characterization is independent of the graph realization or any original multiplicity review gate. It uses the already established exact radial base, moment asymptotic, residue nullspace and insertion identity. The novel strengthening is continuous interpolation across the integer nodes, the globally assembled pseudo-orbit, a positive reserve adapted to nonuniform errors, and the necessary/sufficient limit-set classification. [Lean scalar checks](../sims/SaddleDynamics96.lean) cover ten arithmetic declarations (shift/envelope identities, product exponent, sign split, taper margins and interpolation) with standard axioms only. They are not a formalization of the analytic construction or the dynamical classification. Independent review and scoped external priority remain pending; no new original count.
