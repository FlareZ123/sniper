# Ultra-small-angle two-line Gaussian density without an angle loss

Agent 30, 2026-12-14. Author-level analytic result, independent review pending.

## 1. Statement

Let 0<p<=1, d>=2, s>0, beta=s/d, 1/tau=1/p+beta, gamma=d(1/p-1). Normalize the common Gaussian width to one. Let S be a sum of n Gaussian translates supported on at most two affine lines in R^d. On each line assume the centers are kappa^(-1)-separated, kappa>=1, or allow arbitrary distinct real centers. Write L=max(1,min(sqrt(n),kappa)) in the separated case, L=max(1,sqrt(n)) in the real case. Let 2theta be the acute unoriented angle between the lines. There is epsilon>0 depending only on the norm parameters and the prescribed finite profile orders such that, if theta L<=epsilon, S has an **exact** decomposition into at most C n L^(d-1) normalized isotropic Schwartz profiles of radii <=1, with prescribed uniform seminorms and p-amplitude mass <=C||S||_p^p. All constants are independent of theta, n, kappa, longitudinal extent, intersection location, and transverse offset. In particular at nonresonant p<1,

    ||S||_{dot B^s_{tau,tau}} <= C (n L^(d-1)/delta)^beta ||S||_{H^p},
    delta=dist(gamma,N_0)>0.

The fine bands obey the same bound without delta with ||S||_p on the right when gamma<(d-1)s, including p=1. The proof in fact constructs O(n) stable anisotropic profiles with one short radius h in [c/L,1] and d-1 unit radii. By the existing single-line lower example the upper budget has the sharp class-wide joint n,kappa powers. For p>1 the prior arbitrary-angle rotated-line theorem already applies. For p<=1 the genuinely new regime is cutoff-scaled angle collapse, without a restriction on longitudinal extent or location. The fixed-angle theorem of A64 and the parallel theorem do not give this uniform transition. Intermediate angles epsilon/L<theta<eta (eta any fixed small positive constant), growing numbers of directions, and unrestricted support remain open.

## 2. Two planar lines; reflection separates the modes

For theta>0 choose the planar intersection as origin and the angle bisector as longitudinal axis. Write g(u)=exp(-u^2/2). Up to constant normalizations S=T_theta f_1+T_{-theta} f_2, where T_phi f=R_phi(f(t)g(z)), R_phi is rotation of functions chosen so its generator is A=z partial_t-t partial_z. Reflection z->-z swaps the two rotated versions. Its even and odd projections give, respectively, one half of

    M_theta(f_1+f_2), O_theta(f_1-f_2),
    M_theta=T_theta+T_{-theta}, O_theta=T_theta-T_{-theta}.

Each p-norm to power p is <=C||S||_p^p. The univariate Gaussian sums f_1±f_2 use the union of two individually kappa-separated lists, retaining the line cutoff c L^-1 (A80 theorem C, since the local inverse-square potential of the union is bounded by the sum of the two potentials). A further single atom at 0 also preserves this cutoff.

The even mode has uniform coercivity. Put F=f/g. Factoring out the radial Gaussian, M_theta f has Lp norm given, up to fixed factors, by the Gaussian expectation of |F(Y_1)+F(Y_2)|^p, where Y_1,Y_2 each have variance 1/p and correlation rho=cos(2theta)>=0. Extend them to an exchangeable normal triple of pairwise correlation rho, for example by a common normal of variance rho/p and three independent normal remainders of variance (1-rho)/p. The identity

    2F(Y_1)=(F(Y_1)+F(Y_2))+(F(Y_1)+F(Y_3))-(F(Y_2)+F(Y_3))

and p-subadditivity prove ||f||_p^p<=C||M_theta f||_p^p. This also covers rho=1. The line profiles for f can thus be tensored with g and rotated twice, with stable p-amplitude mass and the stated count. Only the odd mode requires new estimates.

## 3. Odd-mode coercivity away from the intersection region

Write E=||O_theta f||_p^p. We may subtract c g from f without changing O_theta f. For sufficiently small theta>0 choose integer k with k theta in [pi/8,pi/4]. Telescoping rotations gives

    ||O_{k theta} f||_p^p <= k E.

Indeed R_{2k theta}V-V is a sum of k rotates of R_{2theta}V-V, V=f tensor g. Apply A64 fixed-angle two-line compensated extraction (or its alternate Gaussian-random-shift proof in the A30 Whitney manuscript), for these two lines. Their compensation space is the span of g at the intersection. After subtracting a near-best c g, we obtain

    ||f||_p^p <= C theta^-1 E.                                      (1)

If E=0 the same argument forces f to belong to that span, and the odd mode is zero. No raw-coefficient bound is being asserted.

We next remove the theta^-1 loss on the far longitudinal region. Set q=sin(2theta)>0 and rho=cos(2theta). In plus-line coordinates the other argument has t'=rho t+q z and z'=-q t+rho z (sign conventions do not affect the estimates). Define F(R)=int_{|q t|>=R}|f(t)|^p dt. On |q t|>=R, |z|<=1, one has |z'|>=R-1 and |q t'|>=rho R-q^2. The pointwise p-triangle inequality, integrated on this strip and then rotated for its second term, gives

    F(R) <= C E + C exp(-c R^2) F(rho R-q^2),       R>=2.          (2)

The constants are independent of small theta. In detail the longitudinal first term is multiplied by the positive fixed integral of g^p over [-1,1], and the second term is bounded by the product of the Gaussian tail integral over |z'|>=R-1 and the indicated longitudinal mass.

Choose fixed M so that C exp(-c (M/2)^2)<=1/2. For sufficiently small q, iterate (2) from M for J=floor(c_0/q^2) steps, with fixed small c_0 depending on M. The thresholds R_{j+1}=rho R_j-q^2 stay in [M/2,M]: their decrement is <=C_M q^2 while in that interval. Hence

    F(M) <= 2 C E + 2^-J ||f||_p^p <= C' E                         (3)

by (1), since q is comparable to theta. For q bounded below away from zero the same estimate, with an adjusted constant, follows from (1). For any fixed b>0 take a fixed integer k_b sufficiently large that sin(2 k_b theta) b/theta>=M for small theta, and telescope O_{k_b theta} as before. Use (2)-(3) at that angle with the *same* compensated f; its global norm bound (1) is sufficient for the last term of the iteration. This proves

    int_{|theta t|>=b}|f(t)|^p dt <= C_b E                          (4)

uniformly for sufficiently small theta (and also on compact positive-angle intervals where needed by (1)). The constants in (4) may grow as b decreases, but b below is fixed once, not a scale-dependent parameter. This is what removes the assumption that the lines' longitudinal supports have bounded extent near the intersection.

## 4. Localizing the exact A80 line profiles

We record two consequences of the actual amplitude and packing proof in A80, Sections 5-6, rather than assuming a localized estimate from the global conclusion. For any one-dimensional common-width Gaussian sum u on the above lists, the line profiles

    u=sum_i a_i h_i^(-1/p) H_i((t-t_i)/h_i),  c/L<=h_i<=1, #i<=C n

can be chosen with, for any sufficiently large fixed D,

    a_i^p=int (1+|v-t_i|/h_i)^(-D)|u(v)|^p dv.

For the tail unit-scale profiles the same formula holds with h_i=1. The selected centers and radii have the packing bound

    sup_v sum_i (1+|v-t_i|/h_i)^(-D')<=C_{D'}    for every fixed D'>1.

This is A80 formula (14) and its radius-one separated tail construction. We take D and all needed Schwartz orders sufficiently large at the start; constants throughout depend only on finitely many fixed orders.

If chi is a smooth bounded multiplier with uniformly bounded prescribed derivatives and supported in a nonempty closed set I, multiply the profiles by chi. For a profile whose center lies outside I, choose a closest point t'_i in I (for the sets used below this always exists). Let D_i=dist(t_i,I). On the support of chi, |t-t_i|>=D_i and |t-t'_i|<=2|t-t_i|. Reserve decay powers in the original normalized profile to recenter at t'_i, keeping h_i and giving amplitude

    b_i = C a_i (1+D_i/h_i)^(-J_0).

The product rule, h_i<=1 and reserved Schwartz decay show that all prescribed normalized seminorms are uniformly bounded. If chi has a scalar prefactor, include its absolute value in b_i. The decomposition remains exact, with the same count. By choosing D and p J_0 sufficiently large, and reserving D'>1 powers for packing,

    sum_i b_i^p <= C int (1+dist(v,I))^(-J) |u(v)|^p dv            (5)

for any prescribed fixed J. Indeed
1+dist(v,I)<=(1+D_i/h_i)(1+|v-t_i|/h_i); after extracting the indicated weight the remaining sum is bounded by packing. The bound is uniform in I and in multipliers with fixed derivative bounds.

We also need a derivative tail. For r>=1 and any prescribed J, the same profiles give

    int_{|t|>r}|u'(t)|^p dt
      <= C L^p [int_{|v|>r/2}|u(v)|^p dv + r^-J ||u||_p^p].       (6)

For centers |t_i|>3r/4, the sum of the corresponding a_i^p is at most the bracket: for |v|<=r/2 reserve J decay powers using |v-t_i|>=r/4, and use packing for the remaining powers. For the other centers |t_i|<=3r/4, the derivative p-integral on |t|>r is <=C L^p r^-J a_i^p by the normalized derivative decay and h_i<=1. Apply p-subadditivity. Both (5) and (6) use exact profiles, not an informal truncation of the Gaussian sum.

## 5. Stable angular-derivative profiles in the near region

Take b>0 small fixed, later chosen using only fixed constants. Put r=b/theta>=1. Choose a smooth chi(t)=chi_0(t/r), equal to 1 on [-r,r], zero outside [-2r,2r], with 0<=chi<=1 and a fixed smooth transition. Let f_N=chi f and f_F=(1-chi)f.

By (4), ||f_F||_p^p<=C_b E. Apply (5) with I={|t|>=r}. Its weighted integral is <=C_b E by (4) at b/2 and (1) on |v|<r/2, since r^-J theta^-1 is bounded for J>1. Hence f_F has O(n) exact stable line profiles, which after tensoring and rotation give O_theta f_F with p-amplitude mass <=C_b E. Also

    ||O_theta f_N||_p^p <= C_b E.                                 (7)

Set u=f'+t f, which is itself a Gaussian sum on the same longitudinal lists: for g(t-a), (partial_t+t)g(t-a)=a g(t-a). The possible compensation c g contributes zero. The angular derivative of f_N tensor g is

    A(f_N(t)g(z))= z g(z) u_N(t),       u_N=f_N'+t f_N=chi u+chi' f.

We now construct exact profiles of u_N with centers satisfying |theta t'_i|<=2b, and controlled angularly weighted amplitude mass. Apply (5) to u with I=[-2r,2r], multiplier chi. On |v|<=r, u=u_N. Outside |v|>r, use (6) for f' and (4) for f. The weight w=(1+dist(v,I))^-J obeys theta^p |v|^p w<=C for J>p, b<=1, theta<=1, since |v|<=2r+dist(v,I). Thus

    theta^p int_{|v|>r}|u(v)|^p w(v)dv <= C_b E

using theta L<=1 and r^-J theta^-1 bounded in the derivative-tail term. For chi' f use (5) with I={r<=|t|<=2r} and derivative bounds O(1/r); (4) and (1) again bound its unweighted p-amplitude mass by C_b E. These two exact decompositions give

    u_N=sum_i a_i h_i^(-1/p) H_i((t-t'_i)/h_i),
    #i<=C n, c/L<=h_i<=1, |theta t'_i|<=2b,
    theta^p sum_i a_i^p <= C theta^p||u_N||_p^p + C_b E.          (8)

Crucially the coefficient C of the first term does not grow as b decreases: (5) uses fixed derivative bounds for chi since r>=1, and fixed profile orders. The far-tail constants C_b need not be small. The selected profiles have uniform seminorms independent of b, theta.

Let V_i=a_i h_i^(-1/p) H_i((t-t'_i)/h_i) z g(z), V=sum_i V_i. Exactly,

    O_theta f_N=int_{-theta}^{theta} R_phi V dphi.

In normalized coordinates ((t-t'_i)/h_i,z), each rotation |phi|<=theta is an affine change with uniformly bounded linear parts and inverses when theta L<=epsilon, and translation bounded by a fixed constant: the transverse translation is <=2b, and the longitudinal translation is <=C b theta L, because (1-cos phi)|t'_i|/h_i<=C b theta/h_i. In these coordinates the generator A on V_i has envelope cost C(h_i^-1+|t'_i|+1) times its amplitude, with arbitrarily prescribed finite decay powers available. Integrating the pointwise derivative of R_phi V_i gives, for fixed arbitrarily large N,

    |R_phi V_i-V_i| <= C |phi| (h_i^-1+|t'_i|+1)
       a_i h_i^(-1/p) (1+|t-t'_i|/h_i+|z|)^(-N).

The constants are uniform for b<=1, theta L<=1 (with the fixed lower radius constant). Integrate in phi **pointwise**, then take Lp p-powers using subadditivity over the finite sum; no quasi-Banach Minkowski is used. It follows that

    ||O_theta f_N-2theta V||_p^p
        <= C theta^p (theta L+b)^p sum_i a_i^p.                   (9)

Since ||V||_p^p=c_p||u_N||_p^p, (7)-(9) and the p-triangle inequality imply

    theta^p ||u_N||_p^p <= C_b E
        + C (theta L+b)^p theta^p ||u_N||_p^p.

Choose b and then epsilon sufficiently small to absorb the last coefficient, also ensuring theta<=b and the small-angle prerequisites of (4). This proves theta^p||u_N||_p^p<=C_b E and theta^p sum_i a_i^p<=C_b E.

Finally the exact integrated summands W_i=int_{-theta}^{theta}R_phi V_i dphi, with amplitude C theta a_i, are normalized anisotropic profiles in the coordinates ((t-t'_i)/h_i,z). The uniform affine-change bounds just proved give every prescribed finite normalized derivative and decay estimate after integration, not merely an approximation by the angular derivative. Thus the near odd term, far odd term, and even term together yield the exact O(n) anisotropic profile count and stable p-amplitude mass. Distinct profile orientations are harmless.

## 6. Arbitrary skew offsets and dimensions

For nonparallel lines in d>=3, project onto the plane spanned by their direction vectors. Their projected lines intersect, so use the planar proof with that intersection as origin. Translate the perpendicular coordinates to the midpoint of the two offsets, writing them as w and -w. The sum is A_1(t,z) g_perp(z'-w)+A_2(t,z) g_perp(z'+w), with A_i the corresponding planar Gaussian line sums. Reflection z'->-z' gives separate products (A_1+A_2)(g_w+g_-w)/2 and (A_1-A_2)(g_w-g_-w)/2, each controlled in Lp by the original sum.

The norm of the even transverse factor is bounded above and below by fixed positive constants. The odd factor has norm comparable to min(|w|,1) if w!=0. For |w|<=1 this follows by the first-order difference integral of the Gaussian, with continuous nonzero derivative limit uniformly in the direction of w, and compactness away from 0. For |w|>=1 use the bounded upper norm and the lower norm on a fixed ball about w, where the second Gaussian is uniformly smaller than the first on a sufficiently small ball. For |w|<=1 both factors divided by their respective norm have uniformly bounded Schwartz seminorms centered at the midpoint (for the odd one use the derivative integral). For |w|>=1 split each factor into its two actual Gaussians, with bounded coefficients after normalization. When w=0 the odd product vanishes. Apply the planar decomposition to each planar sum and multiply by the corresponding transverse factors, putting their normalization into the amplitudes. We obtain the asserted anisotropic profiles in d dimensions with no offset dependence. At theta=0 use the A30 separated-cluster parallel theorem: the two transverse sites are either a bounded collision cluster or two separated singleton clusters. A single occupied line is A80 directly.

## 7. Isotropic count and the norm consequence

For clarity the transverse lifting remains valid for the above anisotropic profiles with joint, not necessarily product, Schwartz decay in normalized coordinates. For a profile a h^(-1/p) H((t-t_0)/h,z-z_0), h<=1, choose a fixed K>1 and cover the transverse ball of radius 2 h^(-1/K) by bounded-overlap balls of radii comparable to

    r(z)=min(1,h(1+|z-z_0|)^K).

Use a smooth cutoff at that ball radius and a subordinate partition with scaled derivative bounds. Standard separated-ball selection gives count <=C h^(-(d-1)): integrate r(z)^(-(d-1)) on the enlarged ball, using K>1 and the radius bound. Each piece at isotropic radius r>=h can be assigned amplitude C a r^((d-1)/p)(1+|z-z_0|)^(-M) for arbitrarily large fixed M, because all losses from changing longitudinal normalization and derivatives are fixed powers of r/h<=(1+|z-z_0|)^K, absorbed by sufficiently high initial joint decay. The sum of p-amplitude powers is <=C a^p by bounded packing and integration of the transverse decay. The exact complementary tail is a radius-one profile with amplitude C a: on its support |z-z_0|>=h^(-1/K), arbitrarily high initial decay absorbs every fixed inverse power of h, including normalization and the requested derivatives. For h comparable to one use one profile directly. This is the A80 lifting proof with polynomial Schwartz decay reserved instead of a Gaussian envelope; it needs only finitely many fixed initial orders for any specified finite output orders. All pieces are Schwartz and the partition plus tail is exactly one.

Applying this lifting to the O(n) anisotropic profiles proves the exact isotropic statement. For p<1 nonresonant, the whole exact sum meets the hypotheses of A14's exact-profile Hardy criterion, hence the displayed bound. We apply the criterion only to S, without any requirement that individual pieces satisfy Hardy cancellation. For the fine-band assertion when gamma<(d-1)s, the pointwise envelope convolution proof of A30 separated-parallel Section 7 applies to these joint envelopes: dominate by a product of longitudinal and transverse polynomial decays, retaining arbitrarily many powers. For wavelength t<=h the bound is C a h^(beta-s)(t/h)^(J-s), J>s; for h<=t<=1 it is C a h^(beta-s)(t/h)^((1/p-1)-(d-1)beta). The latter exponent is strictly negative in the specified regime. Take tau-powers and sum the two geometric tails; then weighted Holder bounds the resulting coefficient sum by the p-amplitude bound times the count budget sum_i h_i^(-(d-1))<=C n L^(d-1). No convolution inequality on Ltau is used. This fine assertion at resonance does not imply a homogeneous Hardy assertion.

## 8. Prior dependencies and remaining issue

* A80 exact line profiles and packing: [flat-mixed-width-capacity-agent80.md](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a, Theorem C and Sections 5-6.
* A64 fixed-angle affine theorem: [gaussian-difference-agent64.md](gaussian-difference-agent64.md), blob e932f6f9904a187ad18669cf4bca4131981162d2. Only the two-line, fixed-angle compensation coercivity (modulo one Gaussian) is needed here; it does not itself give uniform collapse. A30 Gaussian random-shift proof is an alternate route to that prior lemma.
* A14 exact-profile criterion: [separated-width-profile-tree-agent14.md](separated-width-profile-tree-agent14.md), blob 491c276c3eb06bf10dd4edf32616d38b0e1705b1.
* A30 separated transverse blocks and fine-band estimate: [separated-parallel-lines-agent30.md](separated-parallel-lines-agent30.md), blob 33a8aad639182beb53f2bd046e6a086a4a2ec892.

The new mechanism is reflection splitting, odd rotation telescoping and iterative Gaussian-tail extraction followed by exact compensated angular-derivative profiles. It establishes a uniform Hardy regime approaching parallelism at the reciprocal line cutoff, with arbitrary longitudinal extent and skew offset. This remains a restricted-support analytic theorem; independent review and external novelty verification are pending, and no original unresolved-question count changes. The intermediate regime theta L large but theta small is not covered; it would need local-scale angular splitting rather than a global Taylor absorption.
