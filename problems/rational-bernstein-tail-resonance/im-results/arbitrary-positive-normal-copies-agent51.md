# Arbitrary positive normal translations of a signed profile: sharp all-real Bernstein in d>=3

Agent 51, 2026-12-13, issue #4265. New author-level analytic result, independent review and external priority pending. It substantially extends the monotone lattice theorem (commit d8ade9dbd3cfc2f053c25abab0f159ae4b7fb1c3). The unrestricted independent-coefficient fractional problem is NOT solved.

## 1. Statements

Fix d>=2, real N>1, 1<p<infinity, s>0, beta=d/p and 1/tau=1/p+s/d. Decompose R^d orthogonally as R^(d-r) x R^r, 1<=r<=d. Let

    H(u,y)=sum_(i=1)^m c_i (w_i^2+|u-b_i|^2+|y|^2)^(-N),
    F(u,y)=sum_(j=1)^k p_j H(u,y+t_j),
    p_j>=0, sum_j p_j=1, t_j in R^r.

The widths w_i>0, tangential centers b_i, normal translation vectors t_j, and complex signed coefficients c_i are entirely unrestricted. There is NO lattice, product, monotonicity, separation, bounded diameter, bounded width ratio or individual integrability assumption. Put n=mk (the displayed dictionary size), and

    L=1+min{k log(2+m), m log(2+k)}.

If only F in Lp, then H in Lp and

    ||H||_p <= exp(C L) ||F||_p.                            (1)

For beta not in 2N+Z_(>=0),

    ||F||_(dot B^s_(tau,tau))
      <= C [k m^d+n log(2+n) L^d]^(s/d) ||F||_p.           (2)

Consequently, in EVERY d>=3, the sharp uniform n^s bound holds for this unrestricted positive-copy family. In d=2 the result is n^s log^(3s/2)(2+n), or the smaller explicit budget (2); sharp n^s follows whenever L<=C sqrt(n/log(2+n)). The monotone orthogonal lattice theorem remains sharp in d=2 without that condition. At and near every admissible beta_*=2N+J<d the same upper (2) plus actual A23 slow mass M holds uniformly, together with cM-C||F||p as lower bound.

In particular for r=d the base is co-centered, and the same arbitrary signed width profile occurs with positive scalar weights at arbitrary full-dimensional centers. For r=1 there can be arbitrarily many entirely nonuniform parallel layers, with unrestricted independent signed tangential/width base profile. The coefficient pattern is repeated; unrelated layer profiles are not being separated. The exact sharp n^s uniform order includes the old one-center lower (k=1). Separated uniform copies give the matching first budget term k m^d as in the monotone-grid proof.

The new theorem is based on two independent recovery estimates, each exponential in only the SMALLER effective parameter count after taking their minimum. Polynomial recovery is impossible for general many-copy filters (high-order spectral zeros); the resulting sqrt(n) log n logarithmic degree is nevertheless affordable in d>=3.

## 2. A co-centered radial Fourier-amplitude norm

We first work in a normal fiber R^r. Write

    f(y)=sum_(i=1)^M d_i (A_i^2+|y|^2)^(-N),
    g(y)=sum_(j=1)^k p_j f(y+t_j).

Combine identical A_i, so assume distinct A_i>0 unless f=0. If g in Lp, f is in Lp: the convergent expansion at infinity has powers |y|^(-2N-2l); the first nonzero coefficient occurs at l<M by the Vandermonde moment identity. Every finite translation has the same first leading term uniformly in angle, and the positive weights sum to one. Thus g has precisely the same first exponent and coefficient, so its integrability forces that exponent times p to exceed r. This also handles the nonintegrable-atom regime 2Np<=r. If f=0 the subsequent estimates are trivial.

Use Fourier convention exp(-iy dot xi). Put alpha=r(1-1/p)>0. Write the radial Fourier transform away from the origin as h(|xi|), and for dyadic R define

    S_j(f) = || ( R^(j+alpha) sup_(R<=t<=2R) |h^(j)(t)| )_R ||_(ell^p).

For each fixed j>=0 there is C_j (including a fixed power of 2+M) such that

    S_j(f) <= C_j (2+M)^C_j ||f||_p.                       (3)

Conversely,

    ||f||_p <= C (2+M)^C S_0(f).                           (4)

Here and below constants depend only on fixed N,p,r (and fixed derivative orders), never on effective widths or coefficients.

Proof of (3). On a physical dyadic shell |y| asy Y, use t=|y|^2, so the radial profile is a sum of affine powers. The collision-independent finite-root recurrence and polynomial real observation (A71 blob 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd; normal inverse as used in A51 two-parallel-hyperplanes, blob 93b7006fe73efbee3bfb8ceec8e61419047d2bcc, Sec. 3) give, for every fixed derivative order B,

    ||partial^nu f||_(Lp(shell)) <= C_B (M/Y)^|nu| u_Y,
    |nu|<=B,

where u_Y is the actual Lp norm on a fixed enlarged shell and ||u||ell^p<=C||f||p. The measure r_normal^(r-1)dr_normal is comparable to a constant multiple of dr_normal on an enlarged shell; Cartesian derivatives follow by the radial derivative formulas. This argument uses no d-dimensional null line when r=1.

Partition f smoothly into physical shells f_Y. For a fixed unit e and t asy R, differentiate the Fourier integral j times in direction e and integrate by parts B times in that same direction. The cutoff derivative and product rule give

    |(d/dt)^j hat f_Y(te)|
      <= C_(j,B) Y^(j+alpha) u_Y min(1,(M/(RY))^B).

Take B>j+alpha. Multiplying by R^(j+alpha), the resulting dyadic convolution kernel is bounded by M^B times a fixed summable geometric kernel (both RY<=1 and >=1). Young gives (3). Shell decomposition in tempered distributions and locally uniform convergence of the derivative series away from zero justify the formula for h, even when f is not L1.

Proof of (4). A smooth annular frequency partition gives f_R with

    |f_R(y)| <= C R^(r/p) (1+R|y|)^(-B0)
                   sum_(j<=B0) R^(j+alpha) sup_(R/2<=t<=4R)|h^(j)(t)|,

where fixed integer B0>r/p. Indeed the integral and its B0-fold integration by parts give this bound; radial derivative bounds imply the requisite Cartesian derivative bounds on the annulus. On physical shells |y| asy Y, the normalized kernel (RY)^(r/p)(1+RY)^(-B0) is summable in the log scale. Minkowski on each shell and sequence Young therefore give ||f||p<=C sum_(j<=B0) S_j(f). For rigor apply first to finite frequency sums and pass to the Lp limit; (3) and the same synthesis show convergence, and the Fourier transforms agree away from zero. The difference is an Lp polynomial distribution and hence zero.

For every 1<=j<=B0 and 0<eta<c_(B0), elementary Taylor interpolation at B0+1 points spaced eta R in an enlarged interval gives

    S_j <= C eta^(-j) S_0+C eta^(B0+1-j) S_(B0+1).

For example use the coefficients recovering the jth derivative of a degree-B0 polynomial from its values at the fixed nodes 0,...,B0, with Taylor remainder at order B0+1. Enlarged intervals cost only finitely many adjacent dyadic bands. Combining with the preceding synthesis and (3), choose eta=c (2+M)^(-C) small enough to absorb the S_(B0+1) term as <=||f||p/2. This proves (4).

We also use the following elementary observation bound for arbitrary g in Lp(R^r), any fixed a in R^r, any delta>0 and fixed B>r:

    ||( (delta R)^alpha int |g(y)|(1+delta R|y+a|)^(-B)dy )_R||ell^p
                        <= C ||g||p.                      (5)

Split physical space into dyadic shells about -a and apply Holder on each. The same geometric kernel (delta R Y)^alpha(1+delta R Y)^(-B) has uniformly bounded dyadic ell^1 norm, even when delta is very small or large (its log-scale index is merely translated). This proves (5). It is crucial here that the observation is a localized Fourier TEST, not a purported Lp bound for an irregular spectral projection.

## 3. Recovery exponential in k log(2+M), all p

Write A(xi)=sum_j p_j exp(i t_j dot xi), so A(0)=1, |A|<=1 and hat g=A h. On each real line through the origin, the Turan--Nazarov measurable-set inequality for an exponential polynomial with at most k imaginary frequencies says

    sup_I |A(te)| <= (C |I|/|E|)^(k-1) sup_E |A(te)|,

E a positive-measure subset of I. This is the classical Nazarov extension of Turan, e.g. Theorem 3.1 of "Norming sets and related Remez-type inequalities", J. Aust. Math. Soc., DOI 10.1017/S1446788715000488. The only property of the frequencies required here is reality; coincident projected frequencies reduce the term count. We treat k=1 directly by translation.

Fix xi with R<=|xi|<=2R, choose 0<delta<c small, and a fixed nonnegative smooth bump chi supported in the unit ball, equal to one on the half ball. Set

    D(xi)=int chi((z-xi)/(delta R)) |A(z)|^2 dz.

The ball of radius delta R/2 contains a radial segment of length c delta R around |xi| on each direction e in a cap of angular radius c delta. On each such segment, apply Turan--Nazarov in I=[0,3R], where sup>=1. At least half the segment has |A|>=(c delta)^(k-1)/2 (otherwise apply the inequality to the low sublevel set). In normal dimension one the cap just consists of one direction. Integrating gives

    D(xi)>=c (delta R)^r (c delta)^(2(k-1)).               (6)

The normalized positive average

    htilde(xi)=D(xi)^(-1) int chi((z-xi)/(delta R)) |A(z)|^2 h(|z|) dz

differs from h(|xi|) by at most C delta R times the supremum of |h'| on the enlarged annulus. In its numerator use |A|^2 h=conj(A) hat g. The smooth frequency test has inverse Fourier kernel bounded by C_B (delta R)^r(1+delta R|y|)^(-B), uniformly in xi. The factor conj(A) shifts that test by the t_j and averages with p_j. Consequently (6) and (5), followed by Minkowski on the sequence, give

    S_0(f) <= (C/delta)^(C k) ||g||p + C delta S_1(f).     (7)

In detail the pointwise normalized test is bounded by (C/delta)^(2k) sum_j p_j int |g(y)|(1+delta R|y+t_j|)^(-B)dy; after multiplying by R^alpha the extra delta^(-alpha) is absorbed into the displayed power. This bound is UNIFORM in xi, so taking the supremum on each dyadic annulus causes no loss. The error gives C delta S_1 by finitely overlapping enlarged annuli. All pairings are with smooth compactly supported frequency tests, legitimate for tempered g.

Use (4), then (3) for j=1, and choose delta=c (2+M)^(-C) sufficiently small to absorb the last term. Thus

    ||f||p <= (2+M)^(C k) ||g||p.                          (8)

Unlike a Plancherel-only bad-set estimate this works for the entire 1<p<infinity range.

## 4. One-sided determinant interpolation for radial Bessel profiles

The second estimate is exponential in M log(2+k). The nonzero-frequency radial kernel has the exact Gaussian mixture representation

    h(t)=C_(N,r) sum_i d_i K(t^2,A_i^2),
    K(v,a)=int_0^infty q^(N-1-r/2) exp(-a q-v/(4q))dq,
    v,a>0.                                              (9)

This follows by the usual gamma integral for the physical kernel and the Fourier transform of a Gaussian. If an atom is not L1, test against a frequency function supported away from zero: the gamma representation is absolutely integrable after pairing with its Schwartz inverse transform, and the q integral of the transformed test has exp(-c/q) at zero and exp(-a q) at infinity. Thus (9) holds distributionally there for all N>1,r.

Here is the useful determinant comparison. Fix increasing distinct a_i>0. For distinct v_l>0,

    D(v)=det[K(v_l,a_i)]_(l,i).
    |D(v)|/|V(v)| is positive and nonincreasing in every v_l,

where V(v)=prod_(l<h)(v_h-v_l); the quotient is symmetric, and its natural continuous extension may be used at collisions. More precisely, for v_*>=v_j and distinct replacement nodes,

    |D(v_1,...,v_(j-1),v_*,v_(j+1),...,v_M)|/|D(v)|
      <= prod_(l!=j) |v_*-v_l|/|v_j-v_l|.               (10)

To prove this, use the determinant integration (Andreief) identity on (9):

    D(v)=1/M! int det[exp(-a_i q_h)]_(i,h)
                   det[exp(-v_l/(4q_h))]_(l,h)
                   prod_h q_h^(N-1-r/2) dq_h.

The integral is absolutely convergent by expansion into finitely many products of the defining positive integrals. On q_1<...<q_M the determinant signs are fixed, by the Harish-Chandra--Itzykson--Zuber identity. In the normalization with V(x)=prod_(i<j)(x_j-x_i), this classical identity for real diagonal X,B is

    det(exp(x_i b_j))/(V(x)V(b))
       = [prod_(j=1)^(M-1) j!]^-1
           int_(U(M)) exp(tr(X U B U*)) dU

with probability Haar measure. See e.g. the formula in https://arxiv.org/abs/math-ph/0202045 (analytically continued to real exponents), or the real-exponent formula in Brezin--Hikami, Random Matrix Theory with an External Source, Theorem 3.1. In the second determinant take b_h=-1/(4q_h)<0. The normalized determinant is a positive integral whose integrand decreases with any one v_l, because the lth diagonal element of U B U* is negative. The first determinant has a fixed nonzero sign on ordered q, and is independent of v. Divide Andreief by |V(v)| and integrate the resulting positive factors. This proves the claimed coordinatewise decrease and strict nonzero determinant for distinct nodes, hence (10). No width separation or coefficient conditioning enters this comparison.

In particular interpolation of h(sqrt v) at M positive sample v_l, extrapolated to any v_*>=max_l v_l, has Lagrange coefficient magnitudes bounded by the ORDINARY polynomial Lagrange coefficients in v. This also holds for ordered disjoint probability sample intervals: integrate the rows of the kernel matrix against their probability measures, expand the determinant by multilinearity, and use the fixed sign of the original determinant. For a target replacing row j, a uniform bound for the right side of (10) over all tuples bounds the ratio of the averaged determinants too (insert the missing probability integral in the numerator). This averaged variant permits actual smooth Lp observations.

## 5. Recovery exponential in M log(2+k)

Positivity of the p_j now matters. For every R>0,

    int_(|z|<=R/2) |A(z)|^2 dz >= c_r R^r/k.              (11)

Indeed take a centered cube [-l,l]^r inside the ball with l comparable to R, and the triangular product weight prod_h (1-|z_h|/l)_+. Its Fourier transform is a nonnegative product of squared sinc factors. Expanding |A|^2, all off-diagonal integrals are nonnegative, and the diagonal contribution is l^r sum_j p_j^2>=l^r/k. The weight is between zero and one.

Remove the inner ball of radius gamma R k^(-1/r) with a small fixed gamma, losing at most half the lower bound. Let delta=c_0/(k M), c_0 sufficiently small. Partition the remaining radial range up to R/2 into intervals of width delta R, discarding the two end fragments and if needed their nearest intervals. The volume loss is O(delta R^r), so is a small fraction of (11). Since each annular interval has volume <=C delta R^r, and there are O(1/delta) such intervals, at least C_1 M of them have A-energy >=c delta R^r/k: otherwise discard all intervals below that energy threshold (total small) and use the volume upper bound on the others, contradicting (11). The absolute C_1 can be made large by the choice of c_0. Select M of these intervals with at least two intervening interval spacings, ordered by radius. Let c_l be their center radii. Use a fixed smooth nonnegative bump phi_l(z)=chi_1((|z|-c_l)/(delta R)), equal to one on the selected interval, supported within radial distance delta R of c_l. The supports are disjoint, with gaps at least c delta R; their minimum radius >=c R k^(-1/r) and maximum <=R. Define probability measures

    dmu_l(z)=phi_l(z)|A(z)|^2 dz/D_l,
    D_l=int phi_l |A|^2 >=c delta R^r/k.

Apply the averaged interpolation of Section 4 to v_l=|z_l|^2 for z_l in these supports, and v_*=t^2 with R<=t<=2R. For j!=l,

    |v_j-v_l| >= c delta R |j-l| R k^(-1/r)
                   >= c R^2 |j-l|/(k^2 M),
    |v_*-v_l|<=4R^2.

The product bound in (10) is therefore <= (C k^2 M)^(M-1)/[(j-1)!(M-j)!]. Summing over j and using the factorial lower bound yields <=(C k^2)^M (M=1 immediate). It follows that

    sup_(R<=t<=2R)|h(t)| <= (C k^2)^M max_l |int h(|z|) dmu_l(z)|.   (12)

Each averaged observation is D_l^(-1) int phi_l conj(A) hat g. The inverse Fourier transform of phi_l is bounded by C_B delta R^r (1+delta R|y|)^(-B): the annular support has volume O(delta R^r) and each fixed derivative of the radial bump is bounded by C_j(delta R)^(-j), because its radius is at least c R k^(-1/r)>=c' delta R. Integration by parts gives the asserted decay. Thus each normalized observation is bounded by

    C k sum_j p_j int |g(y)|(1+delta R|y+t_j|)^(-B)dy,

uniformly in l and the chosen intervals. Multiply (12) by R^alpha, take ell^p over dyadic R and use (5); the factor k delta^(-alpha) is only polynomial in kM. Finally apply (4). Absorbing these polynomial factors,

    ||f||p <= (2+k)^(C M) ||g||p.                          (13)

Equations (8),(13) prove the claimed two-sided choice of recovery cost for a radial normal fiber. They are distinct complementary proofs; neither requires a Remez estimate for the arbitrary signed physical sum nor a lower bound for |A| everywhere. The new determinant comparison gives the M-controlled alternative uniformly across all width collisions, rather than estimating individual Fourier coefficients.

## 6. Ambient sharp central budget

For almost every u, g=F(u,.) is Lp in the normal variables, and H(u,.) has the radial fiber form above with M<=m. Its effective widths sqrt(w_i^2+|u-b_i|^2) may collide. The tail argument and uniform estimates (8),(13) give (1) by Fubini; there is no assumption of separate integrability.

Use the arbitrary-scale proper-flat analytic transfer of A51 rectangular-normal-grid, blob e00099c080ccc4b6f45b38ea60d90ac9aa65dabc, Sec. 3 with B=1. It supplies

    int G_H^d <= C m^d,    ||E_H||p <= C m ||H||p,
    sup_(|Z-X|<=c h)|H(Z)| <= C exp(C[1+h G_H(X)]) E_H(X)
                    (0<h<=rho_H(X)),

and G_H comparable on small rho_H balls. Define rho(X)=min_j rho_H(X+(0,t_j)), G(X)=max_j G_H(X+(0,t_j)), E(X)=sum_j p_j E_H(X+(0,t_j)). Then

    int G^d<=C k m^d,   ||E||p<=exp(C L)||F||p,
    sup_(|Z-X|<=c h)|F(Z)|<=C exp(C[1+hG(X)])E(X), h<=rho(X).

The factor m is absorbed into exp(C L) (if k=1, L>=log(2+m)). The max remains comparable on small full rho balls. This is a true collective local analytic bound, with polynomial/exponential norm recovery affecting only logarithmic degree, not directly the final critical norm.

Use A71 nearest-distance Whitney cubes and A23 logarithmic-depth gap theorem (blobs 247b59bdc252035ff0ee501863aa71c1ddba83e9 and b00c92e195e23dff7430dd1fff0bec1ca286b917). On the O(n log(2+n)) central cubes, Taylor truncate on the common pole-free complex neighborhood, at degree

    D_Q=ceil(C1[1+ell_Q G(x_Q)+L]).

Take C1 large enough that the error and each required fixed normalized derivative are <=exp(-C2 L) essinf_Q E, where C2 dominates the envelope growth. Interior polynomial Bernstein and cutoff product rule give the actual local derivative bound with mass

    v_Q=||F||_(Lp(3Q))+exp(-C2 L) ell_Q^beta essinf_Q E.

Then sum v_Q^p<=C||F||p^p, and by disjoint cubes and strong-potential comparability,

    sum_(central Q) D_Q^d <= C[k m^d+n log(2+n)L^d].

Use critical sequence Holder and A71 compact-piece Besov synthesis (blob 1b908e22752dbef695a7ea9d2e23a7926d1d5b33). Deep cubes contribute O(||F||p) off resonance, or O(||F||p+M_slow) uniformly nearby/at resonance, with A23's matching slow lower. This is (2) and the stated resonance result.

Since min(m log(2+k), k log(2+m)) <= sqrt(n) log(2+n), for d>=3

    n log(2+n) L^d <= C n^(1+d/2) log^(d+1)(2+n) <= C_d n^d.

This proves the sharp full n^s order for arbitrary positive normal copies in every d>=3. In dimension two the displayed estimate is n^s log^(3s/2)(2+n), not a silent assertion of the exact planar endpoint. One may take the minimum with earlier upper bounds; the explicit L profile is often sharp without the log loss. No end-to-end Lean claim, no verified-original count, and no claim that the external determinant identity or Turan inequality themselves are new. The novel steps are their cancellation-safe use for the radial normal recovery, and the resulting general arbitrary-copy Bernstein theorem.

## 7. Next proof gate

The logarithmic recovery cost is bounded in two complementary directions. In d=2 the worst balanced m,k regime still pays a logarithmic central-count overhead. Improving spectral recovery to an entropy-like cost k log(1+m/k)+m log(1+k/m) would help but alone may still require a spatially localized degree charge. More importantly the theorem observes a common signed radial normal profile. It does not imply separately stable observations of unrelated profiles on three or more independent layers, which A51's density obstruction rules out. The unrestricted fractional full-span problem remains a collective-local-observation problem.
