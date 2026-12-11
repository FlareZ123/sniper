# Exact adaptive stable profiles at the capped rank budget; mixed-width Hardy extension

Agent 80, 2026-12-11, #4264. New author-level analytic result. This is a genuine stable finite decomposition, not an approximation or raw Gaussian coefficient estimate. It closes the missing coarse Hardy part of the spatially separated mixed-width theorem and reduces a broader mixed-width problem to a stability question.

## 1. Statements

Fix d>=1, p>0, s>0, beta=s/d=1/tau-1/p. Use the same sufficiently small Fock parameter a>0, normalized Gaussian width one, q_A and certified joint cutoff L>=1 as in [heterogeneous cluster Fock](heterogeneous-cluster-fock-agent80.md), blob 38901b72771a5beb6e1a3264dd392b91577e105c. Thus q_A is the exact minimum-norm Fock-a interpolant of 1 at shifted real center nodes, and has absolute Gaussian decay outside sqrt(dist(y,A)^2+|eta|^2)>=C L. One may take L=sqrt(m), m=|A|; or the separated-class cutoff from [packing theorem](separated-class-fock-agent80.md), blob 900136671f90e6407a132783bad7b5293a4d22a7, in particular L<=kappa for kappa^-1-separated centers. The minimum of the certified cutoffs is allowed. Put V=|A+B(0,L)|.

**Theorem A (exact finite stable adaptive profiles).** Given any fixed finite Schwartz seminorm requirement (e.g. derivatives through integer M_0 and polynomial weight order N_0), take a sufficiently small fixed Fock parameter and the corresponding certified cutoff constants. Every common-width Gaussian sum S with these m centers admits an EXACT decomposition

    S(x)=sum_(i=1)^N A_i rho_i^(-d/p) h_i((x-z_i)/rho_i),
    A_i>=0,   h_i in Schwartz,

such that

    N <= C L^d min(m,V),    sum_i A_i^p <= C ||S||_p^p.       (1)

The profiles have the prescribed seminorm bounds uniformly over all m,L,geometry,coefficients and p in a fixed compact subset of (0,infinity); constants may depend on the compact p-range and required seminorms. The radii lie in [1/L,L]. The actual h_i are smooth Schwartz functions, but only the prescribed finitely many seminorms are asserted uniformly for one choice of parameters. This is sufficient for the Hardy profile theorem used below. No lower bound on the separation of original centers and no raw coefficient recovery are assumed.

**Theorem B (full spatially separated mixed-width Hardy theorem).** In Theorem B of [heterogeneous cluster Fock](heterogeneous-cluster-fock-agent80.md), allow arbitrary positive cluster widths w_b (not necessarily dyadic for the Hardy assertion). Retain the physical separation |c_b-c_e|>=K(w_b R_b+w_e R_e), R_b=max(1,r_b,L_b), with normalized center set A_b in B(0,r_b), m_b nodes and V_b=|A_b+B(0,L_b)|. Put M=sum_b L_b^d min(m_b,V_b). Then for nonresonant 0<p<1, gamma=d(1/p-1), delta=dist(gamma,Z)>0,

    ||S||_(dot B^s_(tau,tau)) <= C (M/delta)^beta ||S||_(H_p). (2)

The constant is uniform on compact Hardy p-ranges apart from the displayed delta, with a fixed sufficiently high order grand-maximal norm. Combined with the preceding Lebesgue theorem this gives the full homogeneous heterogeneous budget at every fixed nonresonant p, even for arbitrarily many adjacent dyadic widths and unbounded cluster sizes. In the fixed lattice dictionary, L_b<=kappa so M<=n kappa^d and (2) gives C(n kappa^d/delta)^beta. No full homogeneous assertion at integer Hardy resonance, and no removal of physical separation yet. The already-known resonance witnesses show why that exclusion is necessary.

More generally, (2) holds for ANY decomposition S=sum_b S_b into common-width groups (different widths arbitrary, spatial overlap unrestricted) provided the group amplitudes obey the stable bound

    (sum_b ||S_b||_p^p)^(1/p) <= C_st ||S||_(H_p),             (3)

with the constant in (2) proportional to 1+C_st. Thus the remaining arbitrary mixed-width obstacle for this route is compensated group stability, not the interscale moment aggregation. We do not claim (3) for the naive partition by width in general; A9's fine-scale density obstruction rules that out.

## 2. Two derivative estimates without coefficient recovery

Use a smooth spatial weight K_0(x)=(1+|x|^2)^(-N_0/2), N_0 large, and

    Q(x)=int K_0(x-y) q_A(y,eta)^2 dy deta, P(x)=min(1,Q(x)).

The earlier trace/cap argument, with this equivalent smooth weight, gives

    int P <= C min(m,V),    Q<=C L^d,
    Q(x')<=C(1+|x-x'|)^N_0 Q(x),
    |partial^nu Q(x)|<=C_nu Q(x).                            (4)

The last assertion follows by differentiating the smooth weight, whose fixed derivatives are bounded by C_nu K_0. Q is positive and smooth for nonempty A, and tends to zero at infinity by convolution of a bounded vanishing kernel with the finite rank measure. The phase submean estimate also gives q_A(y,eta)^2<=C Q(x)(1+|x-y|)^N_0.

Fix a weight exponent D>d sufficiently large, and write for h>0

    U_h(x)=[h^-d int (1+|x-v|/h)^(-D) |S(v)|^p dv]^(1/p).
    ||U_h||_p^p <= C ||S||_p^p.                              (5)

The U_h moderate comparison is U_h(x')<= (1+|x-x'|/h)^(D/p) U_h(x). We will use U_1 and U_(1/L). For any fixed integer M_0 and any sufficiently large B, the residual power may be chosen so that for |alpha|<=M_0,

    |partial^alpha S(x)| <= C_alpha L^|alpha| Q(x)^B U_1(x),  (6)
    |partial^alpha S(x)| <= C_alpha exp(-c dist(x,A)^2) U_1(x)
                           if dist(x,A)>=C L.              (7)

To see (6), use [A14 single occupancy](single-spatial-occupancy-agent14.md), section 2, exact residual identity and its scalar absorption, section 3. In the unbandpassed STFT synthesis differentiate the packet pi(y,eta)g(x); its absolute bound is a fixed polynomial in |eta| and |x-y| times the spatial Gaussian. Factor the residual q^M as q^2 q^J q. Estimate q^J by the submean comparison in (4), and the last q against (1+|eta|)^|alpha| by C_alpha L^|alpha|, using the absolute Gaussian cutoff beyond C L. Retain the spatial weight K_0 and absorb the polynomial factors using the spatial Gaussian, including the moderate shift of H(y)=int (1+|y-v|)^(-N)|S(v)| dv. This gives C L^|alpha| Q^(1+J/2) H(x). For p>=1 weighted Holder bounds H by C U_1 with N large; for p<1 the scalar Peetre absorption in A14 section 3 gives H<=C Q^((1+J/2)(1/p-1)) U_1, with its weight eta0 chosen to be D. Thus B=(1+J/2)/min(1,p), arbitrarily large by choosing J and then a small enough for the powered residual. There is no quasi-Banach Young step.

For (7), in the same differentiated synthesis let D_x=dist(x,A)>=C L. Split y according as |x-y|>=D_x/2 or dist(y,A)>=D_x/2 (one must hold). In the first region reserve a spatial Gaussian factor exp(-cD_x^2); the integral over eta of q^M (1+|eta|)^|alpha| is bounded by C L^(d+|alpha|) uniformly in y, by the joint cutoff and q<=1. In the second region reserve the same factor from q's true joint Gaussian tail and integrate its remaining eta Gaussian. Both regions give C L^(d+|alpha|) exp(-cD_x^2) H(x). The bound for H just proved and Q<=C L^d absorb only fixed polynomial powers of L into the Gaussian, giving (7). The exponent c can be fixed smaller independently of the finitely many alpha under consideration.

We also need the fine-scale estimate without a Q penalty,

    |partial^alpha S(x)| <= C_alpha L^|alpha| U_(1/L)(x).  (8)

Here is a direct proof. Choose the smooth LP low-pass cutoff at dyadic frequency comparable to a sufficiently large C L, and decompose S=S_low+S_high. For high annular j, the differentiated packet estimate in A14 equation (7) costs R_j^|alpha|: multiply the symbol by (i xi)^alpha and integrate by parts, using the frequency support and retaining Gaussian distance to the annulus. The exact residual and scalar absorption therefore give

    |partial^alpha S_j(x)| <= C_alpha R_j^|alpha|
                   exp(-c R_j^2) L^(dB) U_1(x)

for all the high indices, since the joint cutoff gives an absolute Gaussian frequency tail. Compare U_1<=C L^(D/p) U_(1/L), directly from the weights in (5), and sum the high Gaussian series. The result is <=C_alpha L^|alpha| U_(1/L), including alpha=0. The polynomial L factors are absorbed by the true Gaussian tail; a merely scaled exp(-c R_j^2/L^2) bound would not suffice.

For p>=1, the differentiated low-pass kernel at scale 1/L and weighted Holder immediately give (8) for S_low. For p<1, fix x and define Z=sup_y (1+L|x-y|)^(-lambda)|S(y)|, finite since S is Schwartz, with lambda p>=D. Write |S(v)|=|S(v)|^(1-p)|S(v)|^p in the low-pass convolution, bound the first factor by Z^(1-p)(1+L|x-v|)^(lambda(1-p)), and multiply by the weight at y defining Z. The multiplicative triangle inequality and arbitrarily large fixed decay of the low-pass kernel give

    sup_y (1+L|x-y|)^(-lambda)|S_low(y)|
              <= C Z^(1-p) U_(1/L)(x)^p.

The high part contributes <=C U_(1/L)(x) to this weighted supremum by its preceding bound and the moderate comparison in (5). Thus Z<=C Z^(1-p)U^p+C U, implying Z<=C' U (divide by U>0, or use S=0). Apply this Z estimate to the differentiated low-pass convolution at x, retaining its L^|alpha| factor; it yields (8). This argument does not assert that S itself is bandlimited.

## 3. Adaptive near profiles at the rank cap count

Set h=1/L. Choose a smooth scalar chi equal to 1 on [0,1] and 0 on [2,infinity), with 0<=chi<=1, and define the near multiplier F(x)=1-chi(L^d Q(x)). The support of F is in the compact set K={Q>=L^-d}. Its fixed derivatives are uniformly bounded: derivatives of chi are supported where L^d Q is bounded above and below, and (4) controls every derivative of Q by Q.

At x in K choose the adaptive radius

    r(x)=h max(1,Q(x)^(-1/d)),     h<=r(x)<=1.

It satisfies r(x)^d P(x)=h^d. By (4), r(x) and r(y) are comparable uniformly whenever |x-y|<=C fixed. Use a finite Vitali cover of K with centers z_i in K and radii r_i=r(z_i): the balls B(z_i,epsilon r_i) are disjoint, their fixed dilations cover K, and the dilated family has bounded overlap. For clarity, greedily choose a largest remaining radius among centers whose small balls do not meet previous small balls; the lower bound h and compactness make this finite. Any unchosen center has its ball meeting a chosen ball of at least comparable radius. Enlarged balls cover it. If two enlarged balls meet their center distances are bounded (all radii<=1), so their radii are comparable by (4); disjoint small balls then give bounded multiplicity by volume packing. Smooth nonnegative bumps equal to one on the covering balls and supported on slightly larger balls, divided by their sum on a neighborhood of K, yield a partition of unity there. Multiply by F and extend by zero off that neighborhood; the resulting chi_i are smooth, supported in B(z_i,C r_i), sum_i chi_i=F, and |partial^nu chi_i|<=C_nu r_i^-|nu|. These derivative bounds follow from the radius comparability at each overlapping point and F's bounded derivatives.

On each disjoint small ball, P is comparable to P(z_i), so its P-integral is >=c r_i^d P(z_i)=c h^d. Summing and using (4),

    # near profiles <= C h^-d int P <= C L^d min(m,V).        (9)

For Q(z_i)>=1/2, r_i is comparable to h, and (8) and the moderate comparison for U_h give |partial^alpha S|<=C r_i^-|alpha| U_h(z_i) on supp chi_i. Take A_i=r_i^(d/p) U_h(z_i). For Q(z_i)<1/2, use (6), Q(x)<=C Q(z_i) on supp chi_i, and U_1(x)<=C U_1(z_i). Since L r_i=Q(z_i)^(-1/d), for |alpha|<=M_0,

    r_i^|alpha| |partial^alpha S(x)|
       <= C Q(z_i)^(B-|alpha|/d) U_1(z_i)
       <= C U_1(z_i)

once dB>=M_0. Take A_i=r_i^(d/p) U_1(z_i) in this case. Then the functions

    h_i(u)=r_i^(d/p) chi_i(z_i+r_i u) S(z_i+r_i u)/A_i

have the prescribed uniform derivative and weighted seminorms, because they are supported in a fixed ball and the scaled Leibniz factors are bounded. Zero amplitudes give zero pieces and may be dropped. Their total A_i^p is <=C||S||_p^p: on each disjoint small ball the appropriate U_h (when r_i~h) or U_1 (when r_i<=1) is comparable to its center value, so r_i^d U^p there is bounded by the ball integral. Sum separately for the two groups and use (5). Notice that the low-Q cells use the *unit-scale* envelope, not a local bandlimited estimate at a falsely enlarged cell scale. This is what permits the radius r_i=h Q^-1/d and removes the volume-only count.

## 4. Finite exact tail profiles

The remaining function T=(1-F)S=chi(L^d Q) S is not discarded. On its support and on the support of derivatives of the cutoff, Q<=2L^-d. From (6), the uniform cutoff derivative bounds, and L>=1,

    |partial^alpha T(x)| <= C L^(|alpha|-dB) U_1(x),
    |alpha|<=M_0.

Choose dB>=2M_0+d/p (uniformly on the compact p-range). Hence

    L^(d/p+|alpha|)|partial^alpha T(x)| <= C U_1(x).          (10)

When dist(x,A)>=C L, (7) yields the stronger right side C exp(-c dist(x,A)^2) U_1(x) in (10), after absorbing the polynomial powers of L in a Gaussian reserve. This is the only use of absolute spatial Gaussian decay in the tail construction.

Let Y be a maximal L-separated subset of A. It covers A by radius-L balls; its cardinality is <=m and <=C V/L^d by disjoint radius-L/2 balls. For y in Y put

    omega_y(x)= exp(-|x-y|^2/L^2) / sum_(v in Y) exp(-|x-v|^2/L^2).

These smooth weights sum to 1 everywhere. We record the uniform derivative bound. In normalized coordinates xi=x/L, Y'=Y/L is 1-separated. Let b=dist(xi,Y'), u=|xi-y/L|>=b. The denominator is >=exp(-b^2). Each derivative of the denominator divided by it is bounded by a fixed polynomial in 1+b: group the 1-separated points into shells with distances in [b+k,b+k+1], whose count is O((1+b+k)^d), and bound the relative Gaussian by exp(-k^2). Differentiating the quotient finitely many times therefore gives

    |partial_xi^nu omega_y(L xi)|
      <= C_nu (1+u+b)^C_nu exp(-(u^2-b^2)).                 (11)

This is uniform in the number and arrangement of points.

If dist(x,A)<=C L, then b<=C+1, so (11) has Gaussian decay in u up to a polynomial. Otherwise b<=dist(x,A)/L+1, and the extra exp(-c dist(x,A)^2) in (10) absorbs exp(+b^2) in (11) in the following precise sense: with a smaller c1>0, c dist(x,A)^2>=c1 b^2 and u>=b, hence (u^2-b^2)+c1 b^2>=min(1,c1)u^2. The remaining polynomial factors are absorbed by a further Gaussian reserve. Thus (10),(11) and Leibniz imply all scaled derivatives of L^(d/p) T(x) omega_y(x) through M_0 are bounded by C exp(-c' u^2) U_1(x).

Set

    A_y=[int (1+|v-y|/L)^(-D) |S(v)|^p dv]^(1/p).

The multiplicative triangle inequality gives U_1(x)<= (1+u)^(D/p) A_y. Indeed (1+|v-y|/L)<=(1+u)(1+|x-v|) since L>=1. Therefore the exact tail profile

    h_y(z)=L^(d/p) T(y+Lz) omega_y(y+Lz)/A_y

has every required weighted seminorm bounded uniformly, by the Gaussian in |z|. It is an actual Schwartz function: for the finite set of centers and each fixed S, the same differentiation formulas and Gaussian tails give rapid decay for all orders (constants beyond the prescribed orders need not be uniform). The A_y obey sum_y A_y^p<=C||S||_p^p, since the scaled centers are 1-separated and D>d, so the sum of their polynomial weights is uniformly bounded by packing.

Finally #Y<=C min(m,V) since L>=1. Adding these tail profiles to the near ones gives the exact identity S=F S+T, all finite, with radii r_i in [h,1] and L for tails. Equations (9) and the two amplitude bounds prove (1). In particular no infinitely many negligible terms are being counted as zero, and no moment is lost in truncating Gaussian tails.

## 5. Mixed-width Hardy application and precise finite-seminorm scope

Use the [A14 abstract localized-profile criterion](separated-width-profile-tree-agent14.md), sections 4-5, for finite profiles at arbitrary scales and locations: nonresonant 0<p<1 has bound C(N/delta)^beta (||S||_Hp+||A||_ell^p). Its proof uses only a fixed finite collection of profile seminorms for each fixed d,p,s (uniform on compact p-ranges). To spell out why, the inactive fine estimate t<rho follows by Taylor expansion of a profile through a fixed derivative order >s plus any fixed desired geometric summability exponent, against the annular kernel's vanishing moments and large fixed spatial decay. The active far cells, external tails and full moments through J>gamma require a fixed sufficiently large spatial decay order; the exact cluster moment recurrence and test Taylor remainder require only fixed J and fixed test derivatives. The dyadic spatial and scale sums need strictly positive decay exponents, not arbitrarily increasing seminorm orders. Thus choose M_0,N_0 large enough once for these estimates, and B,a accordingly in sections 2-4. The proof of the profile criterion then applies with exactly these seminorm bounds; no uniformity over every order is assumed here.

For a general decomposition into common-width groups S_b, apply Theorem A after scaling each by its physical width w_b and the critical Lp normalization w_b^(d/p). The profile radii become physical w_b rho_i; the coefficient amplitudes and count estimates are invariant. Across all groups,

    N<=C sum_b L_b^d min(m_b,V_b)=C M,
    sum_i A_i^p<=C sum_b ||S_b||_p^p.

Consequently (3) and the exact profile criterion yield (2), including all cross-width moment cancellation because the criterion uses full-cluster moments of the actual profile sum.

For the spatially separated groups of the previous heterogeneous theorem, (3) even holds with ||S||_p on the right. To see the p<1 case directly, let a_b=||S_b||_p. Its exterior tail bound (heterogeneous theorem equation (9), scaled by w_b) has arbitrarily small p-integral off D_b=B(c_b,K0 w_b R_b), uniformly in a_b. The D_b are disjoint for large K. On D_b, |S_b|^p<=|S|^p+sum_(e!=b)|S_e|^p. Integrate and sum b; each cross tail is integrated outside its own D_e, costing <=epsilon a_e^p. The own mass is >=(1-epsilon)a_b^p on D_b. Absorb 2epsilon<1. This avoids any group Hardy cancellation requirement. The p>1 analogous stability was already proved via variable-radius maximal dual synthesis in the heterogeneous theorem. Thus the new Hardy result completes that spatially separated mixed-width subdictionary, with no restriction on the ratios or adjacency of widths, beyond the stated spatial separation.

## 6. Scope and formal check

[AdaptiveProfiles80.lean](../sims/AdaptiveProfiles80.lean): four local Lean 4.36.0-rc2 declarations PASS with --error=hasSorry, standard axioms only or none. The finite arithmetic checks cover the adaptive cell cost identity, small-cell and tail derivative exponent budgets, and tail-count comparison. The analytic covering, exact Fock transfer, derivative estimates and profile-tree application are supplied above, not fully kernel-formalized.

The new mathematical ingredient is the occupancy-adaptive stable finite partition (r=h max(1,Q^-1/d)) and exact finite Gaussian-weight tail redistribution, paying L^d min(m,V) rather than the cruder L^d V. It uses no assumption of raw coefficient stability, and the mixed-width application is valid for any independently established compensated group stability. Arbitrary overlapping mixed-width stability remains open; the unrestricted fixed-lattice exponent also remains open. Independent review and external priority pending; no new original-problem count.
