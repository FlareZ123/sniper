# Sharp mixed-width Bernstein bounds under signed hyperplane or hemisphere separation
Agent 51, 2026-12-13, Director issue #4265. Author-level analytic proof; independent mathematical review and scoped external priority pending.

## 1. Statements

Let d>=2, real N>1, 1<p<infinity, beta=d/p, s>0, 1/tau=1/p+s/d. Consider

    F(x)=sum_(i=1)^n c_i (w_i^2+|x-b_i|^2)^(-N),   w_i>0,
    F in Lp.

No separate atom or group integrability is presumed. Fix a phase margin kappa0>0 and a unit complex number zeta. After a translation and rotation let a_i be the signed normal coordinate of b_i relative to a hyperplane.

**Flat separation theorem.** Suppose for every a_i!=0,

    Re(conj(zeta) sign(a_i)c_i) >= kappa0 |c_i|.        (1)

Coefficients with centers on the separating plane are arbitrary complex numbers, with arbitrary cancellations. All centers, widths, distances to the plane, diameter and collisions are unrestricted. Off beta-2N in Z_(>=0),

    ||F||_(dot B^s_(tau,tau)) <= C n^s ||F||p.          (2)

The constant depends only on fixed d,N,p,s,kappa0. At and near any admissible resonance beta_*=2N+K<d, K a nonnegative integer, the A23 actual slow mass M_slow of the augmented dictionary below satisfies uniformly

    c M_slow-C||F||p <= ||F||B <= C(n^s||F||p+M_slow). (3)

Hence for delta=|beta-beta_*|>0 the upper is C[n^s+(n/delta)^(s/d)]||F||p. For real coefficients (1) includes every sum whose positive and negative off-plane centers lie in opposite half spaces; arbitrary coefficients can remain on the plane. No bound on the number of off-plane centers is imposed.

**Hemisphere separation theorem.** Fix any anchor and positive radius, normalized by translation and dilation to 0 and 1. Put A_i=sqrt(w_i^2+|b_i|^2). Instead of (1) suppose for every A_i!=1,

    Re(conj(zeta) sign(A_i^2-1)c_i) >= kappa0 |c_i|.    (4)

The atoms on A_i=1 may have arbitrary complex coefficients. If beta<2N, (2) holds with **arbitrary parameter radius ratios**, including all admissible p in dimension two. If instead all A_i belong to [(2+n)^(-A),(2+n)^A] for any fixed A>=0, then (2) holds at every nonresonant p, and (3) holds uniformly at/near every admissible resonance. Constants in the latter assertions may also depend on A. At the conformal exponent beta=N the conclusion is also an immediate Möbius transfer of the flat theorem, but the proof here covers the entire integrable-atom regime beta<2N, not just that exponent.

Both sharp n^s orders are worst-case sharp: use the known co-centered width lower within the separating flat (A46) and the known single-hemisphere lower (A87). No statement that every coefficient-restricted subconfiguration realizes that lower is intended. These are new sufficient classes for the unrestricted strong endpoint, not a proof for arbitrary phases/centers or arbitrary nonintegrable-atom radial spread.

Pinned inputs: A71 null-coordinate analytic observation and linear degree 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd; A71 Whitney and mixed-multipole synthesis 1b908e22752dbef695a7ea9d2e23a7926d1d5b33; A87 optimized strong potential and proper-flat analytic transfer c567902ea2184164043148436a9fb4f2a2d21260 and 31e386d1c54d4930e575faa81559782cba4bcb58; A23 logarithmic-depth gaps 247b59bdc252035ff0ee501863aa71c1ddba83e9 and uniform slow profile b00c92e195e23dff7430dd1fff0bec1ca286b917; A51 arbitrary-scale flat analytic transfer [rectangular-normal-grid-agent51.md](rectangular-normal-grid-agent51.md), Section 3, blob e00099c080ccc4b6f45b38ea60d90ac9aa65dabc; A51 safe Kelvin charts, augmented strong potential, closed-cube Nikolskii estimate, and unweighted log-cylinder localization [two-concentric-hemispheres-agent51.md](two-concentric-hemispheres-agent51.md), Sections 2--4, blob 8c85332036c1a6509bb7b57a030dc222cfce190a. The new steps are exact midpoint projection, common phase domination of the entire reflected remainder, and a global weighted sphere envelope which does not require the outlier radii to be comparable.

## 2. A scalar midpoint observation and its complex local form

Let f(t)=t^(-N) for t>0. If q1,q2>0, m=(q1+q2)/2, then by monotonicity,

    |f(q1)-f(m)| <= |f(q1)-f(q2)|.                    (5)

Also for u,v>0,

    |u^(-N)-v^(-N)| asy min(u,v)^(-N)
                              min(1,|u-v|/min(u,v)), (6)

with constants depending only on N. Divide by the smaller denominator and use 1-(1+t)^(-N) asy min(1,t). In particular (6) applies to (q1,m) and to (q1,q2).

All denominators below are positive multiples of real positive-width quadratics. On a complex ball |Z-X|<=c rho(X), where rho is the minimum normalized distance sqrt(w^2+|X-b|^2) to all involved atoms, each denominator differs from its real value at X by at most a fixed small relative constant: expand the square, bounding the linear term by 2|X-b||Z-X| and the quadratic term by |Z-X|^2. The same holds for any convex combination of the denominators. Thus the fractional powers use their holomorphic branch in the right half plane. If R_i(Z)=q1(Z)^(-N)-m(Z)^(-N), the segment integral and the separate-term bound give

    sup |R_i(Z)| <= C min(q1(X),m(X))^(-N)
        min(1, sup|q2(Z)-q1(Z)| / min(q1(X),m(X))).     (7)

One may use min(q1,q2) instead, but the displayed smaller class of denominators is particularly useful globally. The constants are independent of positive scalar multiples of the quadratics. On a real ball of radius c' rho(X), all the corresponding real denominator values are comparable to their center values, including their minima.

The common geometric dictionary throughout includes every original, reflected and midpoint atom (with zero coefficients when not present in the actual F). It has at most 3n atoms. Both the nearest-distance Whitney geometry and the A23 deep-gap masses are for this dictionary; the actual F remains unchanged.

## 3. Flat separation: exact projection and a degree-one remainder

Take the separating plane y=0, x=(u,y), b_i=(b_i',a_i). Let

    Q_i=w_i^2+|u-b_i'|^2+y^2+a_i^2,
    q1_i=Q_i-2a_i y,  q2_i=Q_i+2a_i y.

Reflection JF(u,y)=F(u,-y) interchanges q1 and q2. Their midpoint Q_i is exactly the denominator of a plane atom with center (b_i',0) and width sqrt(w_i^2+a_i^2)>0. Keep atoms with a_i=0 unchanged. Replace every other atom by Q_i^(-N) with its coefficient c_i, obtaining the genuine n-term plane sum H. Then

    R=F-H=sum_i c_i R_i, R_i=q1_i^(-N)-Q_i^(-N),
    O=(F-JF)/2.

For y>0, the signs of both q1_i^(-N)-q2_i^(-N) and R_i are sign(a_i). Under (1), their complex coefficient-weighted contributions lie in the same fixed phase sector. For y<0 all signs reverse together. Thus for every real x,

    sum_i |c_i| |R_i(x)| <= 2 kappa0^(-1)|O(x)|,
    sum_i |c_i| |R_i(x)| <= kappa0^(-1)|R(x)|.         (8)

At y=0 both sides vanish. In particular ||R||p<=C||O||p<=C||F||p and ||H||p<=C||F||p; these are actual sums, not a coefficient recovery. They hold even when some individual original atoms are outside Lp. If the odd component's first tail order is nonintegrable, (1) simply prevents any nonzero off-plane contribution of that type.

We strengthen (8) to a local complex observation. For real X=(u,y), put rho=nearest distance in the augmented dictionary. For Z in the complex c rho ball,

    |q2_i(Z)-q1_i(Z)| <= C |a_i| (|y|+rho).

Choose a real ball of radius rho/64 centered at X+(rho/8) sign_0(y)e_d (sign_0(0)=1). On this ball |y'|>=c(|y|+rho); its points are within rho/4 of X, so all denominators in (7) are comparable. Equation (6) applied to (q1_i,Q_i) at every such X' bounds the right side of (7) by C |R_i(X')|. The SAME ball works for all i. By the second inequality of (8),

    sup_(|Z-X|<=c rho)|R(Z)| <= C |R(X')|

for every X' in the ball. Choose 1<q<p. Average the qth power on that ball and use the ordinary ambient maximal operator to get

    sup |R(Z)| <= C E_R(X),
    E_R=(M_HL |R|^q)^(1/q), ||E_R||p <= C||F||p.     (9)

No directional maximal bound, inverse of coefficient signs, or factor n occurs in (9).

For H use the pinned A51 arbitrary-scale proper-flat observation with B=1 (Section 3), which is the weighted integer-reference beta transfer. It gives a strong optimized potential G_H, locally comparable on small nearest-distance balls, int G_H^d<=C n^d, and an envelope E_H with

    sup_(|Z-X|<=c h)|H(Z)|
          <= C exp(C[1+h G_H(X)]) E_H(X)
    (0<h<=rho_H(X)),  ||E_H||p <= C n||H||p.          (10)

Here rho_H is the nearest distance of the midpoint/plane dictionary; rho<=rho_H. All constants are uniform on compact p subintervals of (1,infinity). Therefore (9)--(10) give the full F the local strong-degree observation with envelope norm <=C n||F||p and degree charge rho G_H. The potential is comparable on small full-dictionary rho balls. Section 6 below completes (2)--(3).

## 4. Hemisphere separation: midpoint projection and local remainder

Normalize the parameter hemisphere to unit radius. The Kelvin involution J_N F(x)=|x|^(-2N)F(x/|x|^2) sends a single denominator to

    q1_i(x)=r^2+A_i^2-2b_i dot x,
    q2_i(x)=1+A_i^2 r^2-2b_i dot x,
    r=|x|.

In fact q2_i=A_i^2[(w_i/A_i^2)^2+|x-b_i/A_i^2|^2], so it is an admissible positive multiple of a quadratic. Its midpoint with q1 is

    m_i=C_i(r^2+1)-2b_i dot x, C_i=(1+A_i^2)/2.

This is C_i times a genuine unit-hemisphere denominator with center b_i/C_i and width sqrt(1-|b_i|^2/C_i^2). Positivity follows from |b_i|<A_i<=C_i. Replace by m_i^(-N), keeping the factor C_i^(-N) in its coefficient, to obtain H on the unit hemisphere. For original atoms on A_i=1 the replacement is exact. Put R_i=q1_i^(-N)-m_i^(-N), R=F-H, O=(F-J_N F)/2. Since

    q2_i-q1_i=(A_i^2-1)(r^2-1),

both differences have sign sign(A_i^2-1) outside the unit sphere, and the opposite sign inside. Therefore (4) gives both pointwise inequalities (8) verbatim, but initially we only assert their local versions and do NOT assume J_N bounded on physical Lp. In particular R itself, away from r=1, is a phase-aligned sum of its individual midpoint remainders even if F and H have arbitrarily large cancellations.

The local complex estimate (9), with E_R obtained from |R|, is valid whenever R is in Lp, and its truncated version is valid on any region whose fixed-factor enlargement contains the common real balls used below. To prove this, the augmented dictionary contains midpoint atoms on the unit hemisphere, hence rho<=r+1. For the complex rho-ball,

    |q2_i(Z)-q1_i(Z)| <= C |A_i^2-1| [|r^2-1|+(r+rho)rho].

There is a common real ball of radius c1 rho within distance c2 rho (c2<1/4) of X on which

    ||X'|^2-1| >= c3 [|r^2-1|+(r+rho)rho].             (11)

For r>=1, displace radially outward by rho/8 and use a ball of radius rho/64. For 1/2<=r<1, displace inward by c4 rho and take radius c4 rho/8; choose c4 sufficiently small so r' stays >=r/2 (rho<=r+1<=3r), and r^2-r'^2>=c r rho. For r<1/2, a small ball centered at X stays inside radius 3/4 because rho<=3/2; the right hand side of (11) is bounded by an absolute constant while the left is bounded below. These estimates also handle X=0, with no radial direction needed there. All denominator values at X' remain comparable to their values at X. Thus (6) applied to (q1_i,m_i), (7) and (11) give sup |R_i|<=C|R_i(X')| for every i, on a common positive-volume real ball. Phase domination by |R(X')| and the maximal estimate yield (9) whenever the latter norm exists. This uses actual R rather than its Kelvin-odd part in the global estimate; the distinction removes a potentially arbitrarily large nonconformal inversion loss.

## 5. Raw shell observation and its global physical envelope

Let t=log r, theta=x/r, G(t,theta)=e^(Nt) F(e^t theta). Every finite rational sum has finite unweighted cylindrical norm, including raw non-Lp sums, because of its two exponential tails. Write Hcal=e^(Nt)H(e^t theta), Rcal and Ocal similarly. Then Ocal=(G(t)-G(-t))/2, and the first inequality of (8) bounds |Rcal| by C|Ocal| pointwise. Hcal is an even cosh profile with unit parameter radius. Its Lp cylindrical mass is localized to |t|<=C log(2+n), with at least half the total there. This is the one-sided A23 exponential-dual logarithmic localization used in Section 2 of the pinned A51 two-concentric proof: at the fixed inner/outer radial endpoints the two strings have rates N+j>0; A71 analytic observation from a fixed annulus bounds normalized coefficients exp(Cn) times the cylinder norm; truncate at degree Cn with small relative error and apply the exact half-line dual estimate. It is an estimate on H alone, whose atom radii are ALL one, so it makes no assumption on the radii of the original outliers.

On this strip the factors e^(+-(beta-N)t) are polynomial in 2+n. Since the strip is reflection invariant and H=F-R, (8) implies

    S:=||Hcal||_(Lp(dt dtheta))
       <= C||Hcal||_(Lp(strip))
       <= (2+n)^C ||F||p.                            (12)

This is the key to treating an unbounded outlier scale spread: recover the raw one-shell projection from a logarithmic strip, not by using a global Lp norm of the nonconformal Kelvin transform.

We now give the required physical local analytic observation for a raw unit-hemisphere sum H with finite S. Define rho_H from that shell dictionary. Use the augmented-anchor potential G^* in A51 two-concentric Section 3, where

    D_ij=w_i+w_j+|b_i-b_j|,
    G_j^*(y)=sum_i min(rho_i(y),D_ij)/rho_i(y)^2,
    G^*=min_j G_j^*,   int (G^*)^d<=C n^d.

The pinned Jensen/d-tuple proof gives this strong bound and local comparability. For |y|<=1 choose three safe Kelvin chart poles e as in that proof. In particular each chosen e has distance to every augmented shell parameter >=c n^(-1/(d-1)), and for every y and anchor b_j some chart has |y-e| asy 1 and |b_j-e|>=c. The norm and exponent comparison are uniform. Under Z=(y-e)/|y-e|^2 the transformed sum f_e is on a proper plane; its normalized normal coordinate is v=e dot Z+1/2. For the chosen anchor, the primed optimized potential and inverse nearest distance are bounded by C(rho_H(y)^(-1)+G_j^*(y)) by the exact inverted-distance comparison (6) of that proof. The Kelvin scalar and coordinate derivatives are uniformly bounded on the safe part of the unit ball.

For completeness the weighted plane observation needed here is exactly A51 two-concentric Section 4 with P=N, B=1 and tangential weight omega_0(u)=(1+|u|)^(-kappa), max(0,d-2Np)<kappa<d-1; if beta<2N choose kappa=0. It proves

    ||f_e||_(Lp(omega_0)) <= (2+n)^C S

using the closed-cube Nikolskii removal near y=0 and the chart pole e. The arbitrary-scale plane transfer gives envelopes E_e in this same norm, with at most an extra Cn factor, and local analytic exponent h' L'. On the safe chart part Z is bounded, so omega_0 is comparable to one and the Kelvin Jacobian is comparable to one. Pull the finite set of envelopes back, using any chart safe for the minimizing anchor at y. Adding their safe restrictions yields E_in with

    sup_(|z-y|<=c h)|H(z)| <= C exp(C[1+h G^*(y)]) E_in(y)
    (|y|<=1, 0<h<=rho_H(y)),
    ||E_in||_(Lp(unit ball)) <= (2+n)^C S.             (13)

All chart factors are bounded (not polynomial) in the geometric exponent. For any h<=rho_H choose the image observation scale a sufficiently small fixed multiple of h; normalized distances in the chosen chart are >=c rho_H. This proves (13) also at arbitrarily small h.

Outside the unit sphere the exact one-hemisphere symmetry H(x)=r^(-2N)H(x/r^2) transports (13), including complex local neighborhoods by the holomorphic map z->z/(z dot z) on a small ball relative to r. Indeed rho_H(Ix)=rho_H(x)/r, rho_H(x)<=r+1<=2r, and the displacement is O(h/r^2) with h<=rho_H(x). Define

    J_H(x)=G^*(x)                         (r<=1),
           r^(-2) G^*(Ix)                 (r>=1),
    E_H(x)=E_in(x)                        (r<=1),
           r^(-2N) E_in(Ix)               (r>=1).

Then

    sup_(|z-x|<=c h)|H(z)| <= C exp(C[1+h J_H(x)]) E_H(x)
                           (0<h<=rho_H(x)),           (14)
    int J_H^d <= 2 int_(unit ball) (G^*)^d <= C n^d.

The budget follows from the inversion Jacobian r^(-2d). J_H is locally comparable on small rho_H balls, including across r=1: the two maps to the unit ball agree at the sphere, distances are comparable by the exact hemisphere distance relation, and G^* is comparable on small nearest-distance balls. The Kelvin scalar in (14) is comparable to r^(-2N) throughout the complex ball; the base term h' /rho_H(Ix) is bounded.

If beta<2N, we need E_H in physical Lp globally. The only possible issue is E_in close to the origin in the transformed outer norm

    int_(r>=1) |E_H(x)|^p dx
       = int_(|y|<=1) |E_in(y)|^p |y|^(2Np-2d)dy.

We prove the uniform bound sup_(|y|<=1/4) E_in(y) <= (2+n)^C S. In every safe Kelvin chart used there, Z is bounded and its normal coordinate v=(|y|^2-1)/(2|y-e|^2) has |v|>=c. Since beta<2N we used kappa=0, so the plane envelope construction in A51 rectangular-grid Section 3 is unweighted. Set M=ceil(N), b=M-N in [0,1), W=|v|^(2b) R_M (the integer reference of f_e), and V=(M_HL |W|^q)^(1/q), 1<q<p. That proof gives ||W||p<=Cn||f_e||p. At any point (u,v') with |v'|>=c, all normalized reference distances are >=|v'|. Apply A71's local analytic observation and its closed-cube Nikolskii consequence on a cube of side c'|v'| centered there. On it |v|^(2b) is comparable to |v'|^(2b), so

    sup_(ball radius c''|v'|) |W|
       <= C n^C |v'|^(-beta) ||W||p.

Here the local inverse works for any smaller observation radius up to the nearest distance (rescale and use the same uniform pole-free recurrence). For averaging balls larger than c''|v'|, Holder with q<p gives the same bound without n^C; small balls use the sup. Therefore V(u,v')<=C n^C |v'|^(-beta)||W||p. The beta-lowering plane envelope for b>0 is, up to fixed constants,

    E_e(u,v)=int_0^infty l^(b-1)(v^2+l)^(-b)
             V(u,sign(v)sqrt(v^2+l)) dl.

For |v|>=c the preceding bound, then l=v^2 z, gives a finite constant times n^C |v|^(-beta)||W||p, since int_0^infty z^(b-1)(1+z)^(-b-beta/2)dz is finite. For b=0 E_e=V directly. Thus E_in is bounded as asserted near zero. As 2Np-2d>-d when beta<2N, its inverted norm is finite with the bound

    ||E_H||p <= (2+n)^C S.                            (15)

The constants can depend on the fixed positive gap 2N-beta. By (14) on the real axis ||H||p<=C||E_H||p; then R=F-H in Lp with ||R||p<=(2+n)^C||F||p by (12),(15). Use the global positive remainder observation (9), and add (14) at h=rho<=rho_H. This gives the full F the strong analytic degree charge rho J_H, with envelope norm polynomial in n times ||F||p, for arbitrary outlier radii and beta<2N.

If beta>=2N but the parameter spread is polynomial, keep the same envelope (13)--(14) with the tangential weight allowed above. We make no global separate physical Lp claim. The augmented dictionary's radii (original, inverses, and midpoint radii) belong to [a,b0] with a>=M0^(-A), b0<=M0^A, M0=2+n. On the middle annulus a/4<=r<=128 b0, and fixed-factor enlargements, rho<=C r. The norm of E_H there is polynomial in n times S: on the inner piece use (13), on the outer piece the inverted weight is bounded polynomially because |y|>=1/(C b0). On the same annulus R=F-H has polynomial physical Lp norm (by (12)--(14)). The positive real balls in Section 4 stay in a fixed-factor enlargement since rho<=C r (near r=0 choose the ball constant small in relation to this bound). The truncated maximal envelope formed from R times the indicator of the enlarged annulus thus has polynomial Lp norm and gives (9) on the middle region. Combine with (14) there. All constants can be uniform near an admissible resonance, taking one q>1 below the p range and one tangential kappa in the allowed range for the compact neighborhood. The direct bound (15), which would diverge at beta=2N, is NOT used in this polynomial-spread case.

## 6. Sharp central synthesis and the complement in the polynomial-spread case

Write L0=2+n. Apply the A23 logarithmic-depth gap theorem to the augmented original dictionary (at most 3n entries), using its small nearest-distance Whitney cubes Q, side ell_Q comparable to rho. There are O(n log L0) central cubes; in deep gaps the off-resonant degree-one derivative masses have ell^tau norm <=C||F||p. In a compact neighborhood of an admissible beta_* the uniform slow theorem instead gives these masses as actual slow-mode annular masses plus a summable small error, and the matching lower sampling inequality. The slow profile M_slow is the ell^tau norm of the Lp masses of the unique homogeneous order-K near multipoles on those logarithmically deep gap annuli, exactly as defined by A23 for this augmented dictionary. In particular its ell^p mass is controlled by ||F||p.

On a central cube with the local observations (9)--(10) or (9),(14), denote the corresponding strong potential by J (G_H in the flat case). It is comparable on small full rho balls and int J^d<=C n^d. The combined envelope E has physical Lp norm <=L0^C||F||p on the relevant region. Choose Taylor degree

    D_Q=ceil(C1[1+ell_Q J(x_Q)+log L0]).

The complex observation at a.e. base point of Q contains a common fixed enlarged polydisk about its center, by the small Whitney proportionality. Taylor truncation on a smaller cube and Cauchy estimates give error, including each fixed normalized derivative, <=L0^(-T) essinf_Q E for arbitrarily large fixed T, increasing C1. Interior polynomial Bernstein and the smooth cutoff product rule bound order-j derivative masses of the localized F by (D_Q/ell_Q)^j times

    v_Q=||F||_(Lp(3Q))+L0^(-T) ell_Q^beta essinf_Q E.

For T large, bounded overlap gives sum v_Q^p<=C||F||p^p. Crucially this is the ACTUAL local mass of F, not the polynomially inflated sum of its two projected components. By disjoint cubes and local comparability,

    sum D_Q^d <= C[n log^(d+1)L0+int J^d] <= C n^d

because d>=2.

These estimates cover every central cube in the flat theorem and in the integrable-atom hemisphere theorem. In the remaining polynomial-spread case they cover the middle annulus (and fixed enlargements). The inner region r<a/4 has rho asy a and only O(1) cubes; the generic A71 degree n local inverse suffices there. In the outer region r>128 b0 there are O(1) cubes per dyadic layer r asy 2^k 16 b0, k>=3, since rho asy r. A71's exterior coefficient observation at 16 b0 gives normalized exp(Cn)||F||p coefficient bounds for the full F's Laurent multipoles. Global Lp forces all terms with 2N+j<=beta to vanish. Truncate at L=J0+ceil(C n/(k+1)), J0>max(0,beta-2N) with a fixed extra margin (uniform on the compact p neighborhood). The high omitted terms have normalized analytic error <=exp(-n) 2^(-delta0 k)||F||p for fixed delta0>0 by geometric summation. The retained model is a homogeneous-power common denominator times a polynomial of degree O(L); use the pinned A71 mixed-multipole local inverse with degree O(1+L), actual F mass plus this error. The central outer degree charge is <=C[n log L0+n^d sum_(k>=3)(k+1)^(-d)]<=C n^d, and the error masses are p-summable. Noncentral cubes use the A23 gap theorem, not this generic estimate. Boundary cubes use the fixed enlarged middle annulus. Thus the complement adds only O(n^d) to the central budget, with actual mass control.

Finally the A71 critical compact-piece Besov synthesis and sequence Holder at 1/tau=1/p+s/d yield central contribution <=C (sum D_Q^d)^(s/d)(sum v_Q^p)^(1/p)<=C n^s||F||p, including tau<1. The A23 noncentral masses give (2); near or at resonance they give the M_slow term and the lower sampling inequality (3). The A23 slow length estimate M_slow<=C(n/delta)^(s/d)||F||p for delta>0 gives the advertised near-resonance upper. No step requires all original atoms or all raw groups to be separately integrable.

## 7. Scope and review gates

This handles arbitrarily many off-plane atoms of any widths and locations, including full affine span and arbitrary coefficient cancellations on the separating surface, provided the off-surface coefficient phases align after multiplication by the signed side. The radial version applies at beta<2N with unbounded spread by recovering the projected shell from a logarithmic strip; its global positive remainder estimate uses R itself, not the unbounded weighted Kelvin-odd norm. For beta>=2N and unbounded radial spread the raw shell and residual may have cancelling nonintegrable tails, so (15) and the global residual maximal estimate cannot be asserted. The polynomial-spread version handles that regime locally, including exact resonance. No unrestricted phase theorem, three-independent-layer extraction, or new original-problem count.

The scalar midpoint, difference, positive-width and Kelvin identities are checked in sims/PhaseMidpoint51.lean using Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all eleven reports contain only propext, Classical.choice, Quot.sound. These are rational scalar algebra/order checks; the real/complex analytic estimates and the phase argument are not end-to-end formalized. Independent review is particularly requested of the common real ball in (11), the raw strip recovery (12) and the global near-origin envelope in (15). External priority not established.
