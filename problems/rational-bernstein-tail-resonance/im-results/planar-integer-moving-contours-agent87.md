# Optimal polynomial exponent for the full planar integer-N mixed dictionary by moving radial contours

Agent 87, 2026-12-10, #4265. Author-level analytic result; independent review and external priority pending. The theorem covers arbitrary full-span planar centers, not just collinear or hyperbolic parameter planes. It uses no lift into three dimensions. The central analytic innovation is to retain active atoms EXACTLY while extracting only the inactive multipoles from moving radial contours that avoid the pole moduli. A finite rational circle estimate then gives a local inverse at a weighted geometric degree with only a derivative-order-independent polynomial observation loss.

## Theorem

Let d>=2, integer N>=2, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. If beta-2N is not a nonnegative integer, then for every eta>0 and every mixed-width Lp sum

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N),   w_i>0,

with arbitrary centers and complex coefficients,

    ||F||_(dot B^s_(tau,tau)) <= C_eta n^(s+eta) ||F||_p.    (1)

For d=2 the tail condition is automatic (beta<2<2N), so the infimum polynomial exponent of the FULL unrestricted planar mixed dictionary is exactly s, by A46's radial lower. There are no restrictions on physical affine span, width ratios, parameter geometry, or collisions. For d>=3 the existing A87 sharp endpoint C n^s is stronger, but this alternative proof needs neither odd-dimensional Fourier structure nor 3D leaves. This does NOT establish the exact planar endpoint C n^s, nor the general noninteger-N mixed theorem.

Pinned dependencies: optimized depth potential (Section 1) and q<p synthesis (Section 6) of [A87](sharp-integer-all-d-geometric-slices-agent87.md), c567902ea2184164043148436a9fb4f2a2d21260; weighted radial observation and homogeneous multipole algebra (Sections 3--4) of [A87](weighted-radial-anchor-agent87.md) (the moving-contour argument below is new and does not divide by active denominators); compressed Whitney geometry and far-gap synthesis [A71](compressed-variable-gap-degree-agent71.md), 1b908e22752dbef695a7ea9d2e23a7926d1d5b33; lower [A46](real-rational-finiteness-radial-lower-agent46.md), bcf6a9caa78072a71a42672791c5d1068d5c16d9.

## 1. Optimized anchor at polynomially bounded observation scale

At a real x put rho_i=(w_i^2+|x-b_i|^2)^(1/2), rho=min_i rho_i, and

    G_j(x)=sum_i [w_i+min(|x-b_i|,|b_i-b_j|)]/rho_i(x)^2,
    G=min_j G_j,  L=rho^(-1)+G.

As proved in the pinned optimized-anchor lemma,

    int_Rd G^d <= C_d n^d.                                  (2)

The lemma includes d=2. Its weighted pair Jensen proof is independent of N, and G_j,G,L are comparable throughout a sufficiently small fixed rho-neighborhood.

We need a variant of the minimizing anchor with controlled observation radius. There is an anchor c equal to one of the original centers, with

    |x-c|<=C n rho,    G_c(x)<=C L(x),                       (3)

where G_c has the same defining formula with b_j=c. In fact if the minimizing anchor b_j has distance R<=2 n rho use it. Otherwise choose a nearest-width atom k with rho_k=rho and c=b_k. For i with |x-b_i|<=R/2, |b_i-b_j|>=R-|x-b_i|>=|x-b_i|, so its G_c summand is no greater than the minimizing G_j summand. For the other i, any summand of G_c is <=C/rho_i<=C/R. Their sum is <=Cn/R<=C/rho. This proves (3). No estimate of the nearest-anchor potential alone over all space is asserted.

Fix x0 and this c, put R0=max(rho(x0),|x0-c|), A_i=(w_i^2+|b_i-c|^2)^(1/2), and

    D=sum_i min(A_i/R0,R0/A_i).

Then R0/rho(x0)<=C n. For any fixed 0<a<1<B, define an active set contained in a<=A_i/R0<=B. We have

    D/R0 <= C G_c(x0),      sum_(active) 1/rho_i(x0)<=C_a G_c(x0). (4)

Indeed the G_c summand is comparable to min(rho_i,A_i)/rho_i^2, since w_i+min(r_i,d_i)=min(w_i+r_i,w_i+d_i). Also rho_i<=A_i+R0. If A_i>=R0 then rho_i<=2A_i, and the summand is >=c/A_i, the desired D term divided by R0. If A_i<=R0 then rho_i<=2R0, and the summand is >=c A_i/R0^2. If A_i>=a R0, rho_i<=(1+1/a)A_i, giving the second inequality. These comparisons do not assume x0 is near the chosen anchor at a fixed relative scale.

## 2. Moving contours extract only inactive multipoles

Fix q with max(1,tau)<q<p. Use the observation

    H=[R0^(-d) int |F(x)|^q (1+|x-c|/R0)^(-B0) dx]^(1/q)

for a sufficiently large fixed B0>d. For all x in a small fixed rho(x0)-neighborhood, H<=C [M_HL(|F|^q)(x)]^(1/q) by concentric-ball summation, since |x-c|<=C R0.

Normalize z=(x-c)/R0 and z0=(x0-c)/R0. Write a_i'=A_i/R0, not to be confused with original coefficients. We first specify constants: for complex z in a fixed sufficiently small ball about z0 with |z0|<=1, far homogeneous polynomials and near exterior homogeneous rational terms have their real-sphere Lq norm extrapolated by at most C_*^(1+j) at order j, provided |z0|>=1/2 when near terms occur. This is the angular calculation of Section 4 in the pinned weighted-radial proof, and we give its details below. Choose fixed a so small that 2a C_*<1/4 and fixed B so large that B>4 C_*, with a<1/32 and B>32. Select two circle radii

    r_- in [a,2a],    r_+ in [B,2B]

whose distances from EVERY a_i' are >=c a/(n+1) and >=c B/(n+1), respectively. Such radii exist by removing n intervals of total length at most half the available interval. Set near={i:a_i'<r_-}, far={i:a_i'>r_+}, active=the rest. The active set satisfies the fixed constraints in (4). It is crucial that these contours are permitted to depend on parameters and never pass through a pole modulus.

For each real unit direction omega, let f_omega(t)=F(c+R0 t omega). Its radial quadratics have conjugate nonreal roots z_i,bar z_i with |z_i|=a_i'. Since N is integer, it is proper rational. In the upper half-plane use the product of Blaschke factors for ALL upper poles, each repeated N times:

    B_+(t)=prod_i ((t-z_i)/(t-bar z_i))^N,  Im z_i>0.

On either chosen upper semicircle,

    log |B_+(t)|^(-1)<=C D log(2+n).                         (5)

Proof: the logarithm is the sum of (N/2) log(1+4 Im(t) Im(z_i)/|t-z_i|^2). For a_i'<a/2 the distance from either contour is bounded below by a/2 and the summand is <=C a_i'. For a_i'>4B it is <=C/a_i'. The remaining indices satisfy a/2<=a_i'<=4B, so their number is <=C_{a,B} D. The contour separation gives |t-z_i|>=||t|-|z_i||>=c_{a,B}/(n+1), hence each remaining summand is <=C log(2+n). Summing proves (5). The reflected lower semicircle uses the analogous product. There is no coefficient or inter-pole separation hypothesis.

The analytic upper-half-plane function

    t^((d-1)/q)(t+i)^(-L0) B_+(t) f_omega(t)

with its upper-half-plane branch and a sufficiently large fixed integer L0 has |.|^q on the boundary bounded by C |f_omega(u)|^q |u|^(d-1)(1+|u|)^(-B0). It decays at infinity; all finite upper poles were canceled exactly. The Poisson subharmonic estimate gives its absolute value at Im t=y>0 bounded by C y^(-1/q) times the weighted real radial norm. Undo the factors on the chosen circles, using (5); the result is

    |f_omega(r_e exp(i theta))|
      <= C exp(C D log(2+n)) |sin theta|^(-1/q)
         [int_R |F(c+R0 u omega)|^q |u|^(d-1)(1+|u|)^(-B0) du]^(1/q).

The same holds in the lower half. Since q>1 the angular singularity is integrable. This can equivalently be obtained by the maximum principle on expanding half-disks; the nonnegative power of t at zero is continuous up to the boundary, and polynomial damping is fixed independent of n.

Here is the essential coefficient separation. On the inner contour the near atoms have convergent exterior Laurent expansions with only NEGATIVE powers, whereas active+far atoms have ordinary interior Taylor expansions with only NONNEGATIVE powers. Thus the negative Laurent coefficients of the actual F on that contour are precisely those of the near sum. On the outer contour, near+active have only negative powers and far have only nonnegative powers. Hence the nonnegative coefficients extracted there are precisely those of the far sum. The entire signed sum F is the only observed function; no norm of active atoms separately or unstable difference of coefficient vectors is used. Because both roots of each atom have the same modulus, neither contour splits a conjugate pole pair.

Write the resulting homogeneous terms as

    F_near(c+R0 z)=sum_(j>=0) H_j^-(z),
    F_far(c+R0 z)=sum_(j>=0) H_j^+(z),

where H_j^- is homogeneous of degree -2N-j, and H_j^+ is a homogeneous polynomial of degree j. Applying Cauchy's Laurent formula to the actual F on the respective contour, Minkowski in Lq(S^(d-1)) and polar coordinates gives

    ||H_j^-||_(Lq(S)) <= C exp(C D log(2+n)) r_-^(2N+j) H,
    ||H_j^+||_(Lq(S)) <= C exp(C D log(2+n)) r_+^(-j) H.      (6)

For the near term H_j^-(z)=(z dot z)^(-N-j) P_j(z), deg P_j=j homogeneous. This follows by the binomial expansion of (q(z)-2t z dot b_i'+t^2(a_i')^2)^(-N) in t, with t the inverse radial dilation. For a term using h binomial factors of which r are linear in z, its power of t is j=2h-r, and clearing q^(N+j) leaves numerator degree r+2(j-h)=j. The far Taylor coefficient is homogeneous polynomial by ordinary analyticity at the anchor. On the real sphere P_j=H_j^- exactly. If any near atom exists and R0=rho(x0)>=|x0-c|, then rho_i(x0)>=rho(x0)=R0 and rho_i(x0)<=A_i+|x0-c| imply |z0|>=1-2a; if R0=|x0-c| this holds automatically. Thus the fixed complex ball about z0 stays away from q(z)=0 when a near term is present. For a homogeneous polynomial P of degree j the Lq norm on the unit ball equals (q j+d)^(-1/q) times its sphere norm. The elementary real-to-complex polynomial bound of A71 (Lagrange nodes, or tensor Bernstein--Walsh) therefore gives sup on a fixed bounded complex ball <=C^(j+1)||P||_(Lq(S)). Undo q(z)^(-N-j) with its fixed lower modulus. This proves the claimed C_*^(j+1) angular extrapolation for both types, uniformly in the chosen contours and parameters. If no near atoms there is no q denominator and z0 may be zero.

Truncate at

    J=ceil(C1 [1+D log(2+n)]),

with fixed C1 sufficiently large. By (6), the angular extrapolation and the choices of a,B, the analytic error on a fixed complex ball of radius c0 about z0 is bounded by

    sup |F(c+R0 z)-mathcal R(c+R0 z)| <= C H,                (7)

where the rational model in physical variables is

    mathcal R = F_active + sum_(j<=J) (H_j^-+H_j^+).

Here the active sum is retained EXACTLY. The difference in (7) is the inactive expansion remainder only, holomorphic on the complex ball; at poles of F_active the equality is interpreted after cancellation. Both geometric tails converge absolutely, and C1 absorbs exp(C D log(2+n)). In particular on a slightly smaller real ball B(x0,c0 R0) the model has Lq norm <=C R0^(d/q) H by (7) and the radial observation; and every fixed derivative of the error there is <=C_m R0^-m H by Cauchy.

This moving-contour construction avoids dividing a truncated numerator by active denominators. Such division could amplify the error near very narrow active atoms elsewhere in the larger observation ball by arbitrarily large factors. Retaining those atoms exactly removes that issue. All near multipoles together have denominator q(x-c)^(N+J) (with dimensional scaling absorbed into coefficients), and all far multipoles together are a polynomial of degree <=J.

## 3. Rational interval inverse with polynomial observation loss

We give a self-contained rational circle estimate suitable for this model. Let R(t) be a rational function with no poles on [-l,l], l>0. Suppose its finite complex poles t_p, counted with multiplicities, are nonzero, and its polynomial part at infinity has degree <=m0 (allow m0=0). Set

    Lambda=1+m0+sum_p max(1,l/|t_p|).

For every fixed integer m>=0 and q>1,

    |R^(m)(0)| <= C_m l^-m Lambda^(m+1/q)
                         [l^-1 int_(-l)^l |R(t)|^q dt]^(1/q). (8)

To prove this, use the Joukowski map T(z)=l(z+1/z)/2, T(i)=0, and the rational circle function g(z)=(1-(T(z)/l)^2)^K R(T(z)), with fixed integer K>=1. It has no poles on the unit circle. Its boundary Lq norm is at most C[l^-1 int |R|^q]^(1/q): putting z=e^(i theta), t=l cos theta, the Jacobian singularity is multiplied by (1-t^2/l^2)^(Kq-1/2)<=1. At z=0,infinity its pole orders are at most m0+2K; other poles are the two Joukowski preimages of each t_p, counting multiplicity. For an interior pole a of g near i, with |a-i|<=1/2, the identity

    T(a)-T(i)=(l/2)(a-i)(1-1/(a i))

gives |t_p|<=C l |a-i|. For poles farther away inverse distance <=2. Thus the sum of inverse distances of all interior poles from i is <=C Lambda. The same holds for exterior poles after applying z->1/z, evaluated at -i; the pole at zero or infinity contributes only its order. This argument also treats real t_p outside the interval.

Let delta=c/Lambda for a sufficiently small absolute c. In the complex disk |z-i|<=delta there are no poles. On the inside part multiply g by a finite Blaschke product canceling its interior poles. For each factor b_a(z)=(z-a)/(1-bar a z), |b_a(i)|=1 and both numerator and denominator at i have modulus |i-a|; therefore log |b_a(z)|^(-1)<=C delta/|i-a| throughout this small disk intersected with |z|<1. The sum is bounded by C delta Lambda, a constant. The canceled function is holomorphic on the disk and has the same boundary Lq norm. Its ordinary Hardy pointwise estimate, from Poisson subharmonicity, is C (1-|z|)^(-1/q)||g||_(Lq(T)). Undo the product. For the exterior portion apply exactly the same argument to g(1/z) at the point -i; inversion changes the small disk radius by only a fixed factor, and 1-|1/z|~|z|-1. On the circle |z-i|=delta this yields |g(z)|<=C ||g||q ||z|-1|^(-1/q) except the two boundary crossing points. The integral of the singular factor over the circle parameter is <=C_q delta^(-1/q). Indeed |i+delta exp(i theta)|^2-1=2delta sin theta+delta^2, and the two zeros of sin theta+delta/2 have derivatives bounded away from zero for delta small. Its -1/q power is integrable uniformly because q>1.

Cauchy's derivative formula now gives |g^(j)(i)|<=C_j delta^(-j-1/q)||g||q. The map T has an analytic inverse near t=0 with derivatives of order j bounded by C_j l^-j, e.g. z=t/l+i sqrt(1-(t/l)^2). The reciprocal of the extra polynomial weight near t=0 has the same derivative scaling. The chain and product rules for R(t)=(1-(t/l)^2)^(-K)g(z(t)) therefore give (8) for all m. This proof includes arbitrary cancellations, avoids an L-infinity observation near very narrow unrelated poles, and has only the extra Lambda^(1/q) loss independent of derivative order m.

## 4. Local derivative estimate at the weighted geometric degree

Use the adaptive Whitney cubes Q of A71 with ell=ell_Q comparable to rho(x_Q), small proportionality constant, enlarged cubes with bounded overlap. Set x0=x_Q, choose c,R0,D as above. The construction in Section 2 gives the model on the fixed complex R0-neighborhood of x0; use a fixed l=c2 R0 with c2 sufficiently small and choose the Whitney parameter so that all line intervals x+[-l,l]e, x in 2Q, any unit e, stay inside that real neighborhood, and if near terms are present the anchor c lies outside all those intervals (indeed |x0-c|>=R0/2).

For each x in 2Q consider R(t)=mathcal R(x+t e). Its active poles come from the quadratic factors, with t_p=-(x-b_i) dot e +/- i sqrt(w_i^2+|P_(e^perp)(x-b_i)|^2); their moduli are EXACTLY rho_i(x). Multiplicity <=N. Near multipoles contribute at most O(N+J) poles counted with multiplicity from the anchor quadratic; all have modulus comparable to R0 because |x-c|~R0 when near terms occur. This includes possible real poles at t outside the interval. Its polynomial degree at infinity is at most J. Hence by (4), comparability of rho_i on 2Q and the upper bounds rho_i<=C R0 for active indices,

    Lambda/l <= C [ (1+J)/R0 + sum_active 1/rho_i(x0)]
              <= C log(2+n) L(x0).                        (9)

Also Lambda<=C n^2 log(2+n), since R0/rho(x0)<=C n and each rho_i>=rho. In particular its extra Lambda^(1/q) factor in (8) is at most a fixed power of n, independent of derivative order. There is no requirement that poles be separated from each other.

Apply (8) along e and integrate its qth power over x in 2Q. The line observation obeys

    int_(2Q) l^-1 int_(-l)^l |mathcal R(x+t e)|^q dt dx
        <= C ell/l int_(B(x0,c0 R0)) |mathcal R(y)|^q dy
        <= C ell R0^(d-1) H^q.

For the first inequality interchange integrals after y=x+t e; for each y the set of t for which y-t e in 2Q has length <=C_d ell, uniformly in e. The second follows from the model observation in Section 2. Since R0/ell<=C n, the normalized volume loss relative to ell^d is polynomial in n. Combining (8),(9), then adding the holomorphic error derivatives from (7), we obtain for all fixed m>=1,

    ||partial_e^m F||_(Lq(2Q))
      <= C_m n^A [log(2+n) L(x0)]^m ell^(d/q) H,            (10)

where A is finite depending only on fixed d,N,q and the observation choices, NOT on m. For example any sufficiently large A>(d+3)/q works after absorbing log n in the extra Lambda^(1/q) factor and constants. For zero order use the actual local norm instead. The estimate is valid for each coordinate e with the same model and constants. After multiplying by chi_Q, apply the product rule for lower derivatives; mixed derivatives of a compact piece follow from the degree-zero Mikhlin combination of pure derivatives (as in the pinned 3D-leaf proof). The cutoff derivatives cost ell^-j<=C_j L(x0)^j. Thus for

    D_Q=1+ell G(x_Q),
    v_Q=ell^(d/p) [inf_(x in Q) M_HL(|F|^q)(x)]^(1/q),

we have sum_Q v_Q^p<=C||F||_p^p by disjoint interiors and maximal boundedness, and

    ||chi_Q F||_q<=C ell^(d/q-d/p) v_Q,
    ||partial^alpha(chi_Q F)||_q
       <=C_m n^A (log(2+n) D_Q/ell)^m ell^(d/q-d/p) v_Q,
                |alpha|=m>=1.                             (11)

The zeroth estimate has NO polynomial n loss. This distinction, and A independent of m, are essential to the next step.

## 5. Geometry, synthesis and sharp infimum in the plane

Take the central and noncentral cube families of A71 compressed-gap Sections 2,5,6. The central family has O(n^2) cubes, noncentral far gaps already have bounded effective degrees with ell^tau mass O(||F||_p) off resonance. Those far estimates apply directly to original F; the local model is needed only for central cubes. By (2), comparability on Q, disjoint interiors and d>=2,

    sum_(central Q) D_Q^d <= C(n^2+int G^d)<=C n^d.          (12)

Fix integer m>s large enough that A s/m<=eta/2, and set D'_Q=n^(A/m) log(2+n) D_Q for central cubes. The two estimates (11) meet exactly the inputs of the q<p variable-degree Besov synthesis of A87 Section 6, with q>max(1,tau) and critical d/tau-d/p=s. In particular support-volume Holder converts Lq to Ltau for tau>=1, and for tau<1 one uses compact pieces, ordinary Lq convolution, Taylor cancellation and Schwartz tails. The only required derivative estimates are zeroth and top order m; the polynomial loss is absorbed in D'_Q, not the mass. Critical Holder on the central family yields

    ||F||_B <= C_m [ (sum_(central) (D'_Q)^d)^(s/d)||v||_(ell^p)
                                + ||F||_p ]
            <= C_m n^(s+A s/m) log(2+n)^s ||F||_p
            <= C_eta n^(s+eta)||F||_p.

The last step uses log(2+n)^s<=C_eta n^(eta/2), and all constants are fixed before the parameter configuration is chosen. This proves (1).

A46's co-centered variable-width lower family belongs to the unrestricted planar class and gives quotient >=c n^s. Thus in d=2 the infimum permissible polynomial exponent is exactly s for all integer N>=2, p>1,s>0. This is a new full-span planar result; the previously available general upper there was n^(s(1+1/d))=n^(3s/2), with near-sharp A87 extensions restricted to proper-subspace or hyperbolic parameter configurations. Endpoint C n^s is NOT inferred from the family of C_eta bounds.

## 6. Scope and remaining questions

The key new mechanism is the separated INNER negative / OUTER nonnegative coefficient extraction from the entire signed rational sum, leaving active atoms exact and avoiding the unstable common-denominator division. Moving contours cost log n in degree but give a larger observation ball with no dependence on width ratios. The rational interval lemma then uses local pole distances and a Hardy observation, not an L-infinity bound. The polynomial observation loss, including the anchor distance and angular contour losses, has exponent independent of derivative order and is amortized by synthesis. No 3D extension or unsupported trace stability is used.

The argument relies on integer N for exact cancellation by finite Blaschke products on radial half-planes, as well as rationality of the model on interval circles. For noninteger N branch points remain after ordinary pole cancellation, so the proof does not imply the unrestricted all-real exponent. It may be fruitful to sharpen the moving-contour cost and interval observation loss or to construct a fractional substitute for those two steps. The pinned optimized geometric potential is already available in all dimensions. Independent review, external priority assessment, and analytic Lean formalization remain pending. No new original-problem count.
