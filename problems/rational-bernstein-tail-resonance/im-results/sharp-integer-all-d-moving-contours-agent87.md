# Sharp unrestricted integer-N rational Bernstein classification in ALL d>=2

Agent 87, 2026-12-10, #4265. Author-level analytic result; independent mathematical review and external priority assessment pending. This closes the planar integer-N endpoint that remained open in the preceding [moving-contour theorem](planar-integer-moving-contours-agent87.md) (blob 5585e5716dd2ac8d1814e72662be596e928e0835). Two local improvements remove its logarithmic degree loss and polynomial observation loss completely. The proof works in every d>=2 without dimensional lifting or Fourier parity restrictions.

## Theorem

Fix integer N>=2, d>=2, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. If beta-2N is not a nonnegative integer, then for every Lp sum

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N),   w_i>0,

with arbitrary positive widths, arbitrary centers and complex coefficients,

    ||F||_(dot B^s_(tau,tau)) <= C n^s ||F||_p.               (1)

All collisions and arbitrary cancellations are allowed, including individual atoms outside Lp in higher dimensions. This is the SHARP order in n by A46's radial variable-width lower. In particular for d=2 no tail resonance is possible, and (1) is the exact sharp upper for the full planar integer-N mixed dictionary, without any restriction on affine span or parameters. For d>=3 the earlier optimized-anchor 3D-slice theorem already gave (1); the present proof replaces that dimensional mechanism with a direct radial/interval argument. Combining with the existing resonance witnesses gives the integer-N polynomial-order/infinite-quotient classification in every dimension d>=2 (the separate exact resonant atom thresholds remain those of the cited prior witnesses, not a new claim here). The general noninteger-N mixed and sharper fixed-width exponents remain open.

Exact pinned dependencies: moving-contour theorem above, Sections 1--3 (inactive coefficient separation, homogeneous angular algebra, interval Cauchy argument); optimized geometric potential and q<p synthesis in [A87](sharp-integer-all-d-geometric-slices-agent87.md), c567902ea2184164043148436a9fb4f2a2d21260, Sections 1,6; compressed Whitney central/far classification and gap synthesis [A71](compressed-variable-gap-degree-agent71.md), 1b908e22752dbef695a7ea9d2e23a7926d1d5b33, Sections 2,5,6; matching lower [A46](real-rational-finiteness-radial-lower-agent46.md), bcf6a9caa78072a71a42672791c5d1068d5c16d9. We spell out both new improvements and their combination; no new unproved estimate is used.

## 1. Averaged contours remove the log n loss

Use the notation of the pinned moving-contour theorem. At x0 let rho_i=(w_i^2+|x0-b_i|^2)^(1/2), rho=min rho_i, and

    G_j=sum_i [w_i+min(|x0-b_i|,|b_i-b_j|)]/rho_i^2,
    G=min_j G_j,   L=rho^(-1)+G.

Choose the ACTUAL minimizing anchor c=b_j; no need to replace it by a nearby anchor. Set R0=max(rho,|x0-c|), A_i=(w_i^2+|b_i-c|^2)^(1/2), a_i'=A_i/R0, and D=sum_i min(a_i',1/a_i'). The elementary comparison (4) of that theorem gives

    D/R0<=C G,    sum_(a<=a_i'<=2B) 1/rho_i<=C_a G          (2)

for fixed a small and B large. It uses only rho_i<=A_i+R0 and G_j summand comparable to min(rho_i,A_i)/rho_i^2. The ratio R0/rho can now be arbitrarily large, with no penalty in the proof.

Fix q with max(1,tau)<q<p. The weighted radial observation

    H=[R0^(-d) int |F(x)|^q (1+|x-c|/R0)^(-B0) dx]^(1/q)

satisfies H<=C [inf_(x in Q) M_HL(|F|^q)(x)]^(1/q) on any Whitney cube Q centered at x0 with ell~rho and small proportionality constant. This is because |x-c|<=C R0 for every x in Q, and B0>d.

As in Sections 2 of the pinned moving-contour proof, choose fixed inner radius range [a,2a] and outer range [B,2B], with a sufficiently small and B sufficiently large to beat the fixed angular polynomial extrapolation constant. For a real radial direction omega the roots of each normalized quadratic have moduli a_i' and nonzero opposite imaginary parts. For t=r exp(i theta) on an upper semicircle, the inverse Blaschke logarithm is

    log |B_+(t)|^-1
      =(N/2) sum_i log(1+4 Im(t) Im(z_i)/|t-z_i|^2).

The sum for a_i'<a/2 or a_i'>4B is <=C D uniformly in both ranges and all theta, exactly as in the pinned proof. The remaining index set M={a/2<=a_i'<=4B} has size <=C D. For i in M each term is at most

    C log(1+C/|r-a_i'|^2).

This is a nonnegative function with integrable logarithmic singularity. For either fixed interval I=[a,2a] or [B,2B],

    (1/|I|) int_I log(1+C/|r-u|^2) dr <= C_(a,B)

uniformly in u in [a/2,4B]. For clarity, split at |r-u|=1; on the near part use log(1+C)+2|log|r-u||, whose integral over [-1,1] is finite, and on the far part use log(1+C). Thus the average of the ENTIRE middle sum is <=C #M<=C D. Select r_- in [a,2a] and r_+ in [B,2B] at which the middle sum is <=twice that bound and finite. They avoid all pole moduli automatically. The bound is independent of the radial direction because it uses only the pole moduli. It follows that on both semicircles, and their lower-half counterparts,

    log |B_+(t)|^-1 <= C D.                                (3)

No minimum distance c/n from the individual pole moduli is needed; the average of the log, rather than its worst-case supremum, is the crucial improvement.

Now repeat exactly the weighted upper/lower-half-plane Hardy observation of the pinned moving-contour proof, with exp(CD) instead of exp(CD log n). Integer N ensures exact pole cancellation by the Blaschke product. The boundary factor |sin theta|^-1/q is integrable. Define near indices by a_i'<r_-, far by a_i'>r_+, active by the remaining indices. On the inner contour the negative Laurent coefficients of the observed full F are exactly those of the near sum; on the outer contour the nonnegative coefficients are exactly those of the far sum. In particular, with the homogeneous terms H_j^- and H_j^+ defined there,

    ||H_j^-||_(Lq(S)) <= C exp(CD) r_-^(2N+j) H,
    ||H_j^+||_(Lq(S)) <= C exp(CD) r_+^(-j) H.

The homogeneous angular estimate on a fixed complex neighborhood of z0=(x0-c)/R0 costs at most C_*^(j+1). Near terms have q(z)^(-N-j) times a homogeneous polynomial of degree j; if a near atom exists, |z0|>=1-2a (or =1) by rho<=rho_i<=A_i+|x0-c|, so q(z) stays away from zero there. Far terms are homogeneous polynomials; the constants are independent of all thresholds once a is small and B large. Thus choose

    J=ceil(C1(1+D))

instead of the earlier logarithmic degree. Retain the active atoms EXACTLY and truncate only the two inactive expansions:

    mathcal R = F_active + sum_(j<=J)(H_j^-+H_j^+).

On a fixed complex R0-neighborhood of x0,

    sup |F-mathcal R| <= C H,                               (4)

where the difference is holomorphic (active poles cancel). The near multipoles have common denominator ((x-c) dot (x-c))^(N+J), the far polynomial degree <=J, and each active atom retains its original denominator. Every derivative of the error at points in a smaller neighborhood is bounded by C_m R0^-m H. The real observation of the model on the large ball is controlled by F+H without amplification at narrow active poles. These are precisely the conclusions of the previous theorem, but with J=O(1+D), and no anchor-distance restriction.

## 2. A localized rational interval inverse with arbitrary decay

We strengthen equation (8) of the pinned moving-contour theorem. Let R(t) be rational with no poles on [-l,l], l>0. Let its finite poles t_p be counted with multiplicity, and the degree of its polynomial part at infinity be at most m0>=0. Let Lambda be ANY upper bound for

    1+m0+sum_p max(1,l/|t_p|).

For q>1, any prescribed B1>0, and every fixed integer m>=0, put lambda=l/Lambda. Then

    |R^(m)(0)| <= C_(m,q,B1) lambda^-m
       [int_(-l)^l lambda^-1 (1+|t|/lambda)^(-B1)
                                     |R(t)|^q dt]^(1/q).   (5)

This is the loss-free local estimate: observation is on the physical scale lambda, with arbitrarily rapid polynomial tail, and there is no extra Lambda power.

Proof. Use T(z)=l(z+1/z)/2, T(i)=0, and g(z)=(1-(T(z)/l)^2)^K0 R(T(z)) with fixed K0>=1. As in the previous proof, the sum of inverse distances of interior poles of g from i, and of interior poles of g(1/z) from -i, are <=C Lambda. This uses T(a)-T(i)=(l/2)(a-i)(1-1/(ai)) for a near i, with |a|>=1/2; far poles cost a constant, and poles at 0/infinity are charged by m0+2K0. There are no unit-circle poles.

Fix delta0=c0/Lambda with c0 small, let a=(1-delta0)i, and multiply by the rational cutoff

    psi(z)=[delta0/(1-bar a z)]^K,

where K is a FIXED integer with Kq>=B1. Then psi(i)=1. Its only pole is outside the disk at 1/bar a=i/(1-delta0), of multiplicity K at distance comparable to delta0 from i. In the reflected exterior disk its inverse-distance cost is O(K/delta0). Thus for g psi, the inverse-distance sums are <=C_K/delta0.

Apply the same interior/exterior finite Blaschke cancellation and small-disk argument as in the previous interval lemma, now on the complex circle |z-i|=c_K delta0. It is pole-free. On each inside/outside arc undoing the finite Blaschke factors costs a bounded constant: each inverse log is <=C |z-i|/distance of the pole from i, with the analogous reflected inequality outside. The Hardy pointwise estimate for the canceled analytic function is C ||g psi||_(Lq(T)) ||z|-1|^-1/q (outside use 1-|1/z| comparable to |z|-1). The circle crosses the unit circle at two transverse points, and the integral of the singular factor over its angle is <=C delta0^-1/q by the calculation |i+r exp(i theta)|^2-1=2r sin theta+r^2. Since q>1, Cauchy's derivative estimate gives

    |(g psi)^(j)(i)| <= C_j delta0^(-j-1/q) ||g psi||_(Lq(T)).

Divide by psi at i. Its reciprocal is a polynomial with derivatives of order j bounded by C_j delta0^-j there. Therefore the same bound holds for g^(j)(i). The analytic local inverse z=t/l+i sqrt(1-(t/l)^2) of T, and division by the endpoint weight (1-(t/l)^2)^K0, give

    |R^(m)(0)| <= C_m (l delta0)^(-m) delta0^(-1/q)
                                              ||g psi||_(Lq(T)). (6)

On the unit circle, |1-bar a exp(i theta)| is comparable to delta0+dist_(2pi)(theta,pi/2), hence

    |psi(exp(i theta))|^q
      <= C (1+dist_(2pi)(theta,pi/2)/delta0)^(-Kq).

Since |cos theta|<=dist_(2pi)(theta,pi/2), this bound is no larger than C (1+|T(exp(i theta))|/(l delta0))^-B1. Change variables t=l cos theta in the boundary norm; both preimages obey this estimate, and the endpoint factor (1-t^2/l^2)^(K0 q-1/2) is <=1. Thus

    delta0^-1 ||g psi||_q^q
      <= C int_(-l)^l (l delta0)^-1
                    (1+|t|/(l delta0))^-B1 |R(t)|^q dt.

Combine with (6) and l delta0 comparable to lambda to prove (5). K,K0 and C_K depend only on fixed desired decay and q; the radius shrinkage, derivative constants, and added pole costs are independent of Lambda and all original pole positions. This gives rapid localization by an explicit rational cutoff, not a directionwise maximal theorem or a global L-infinity bound.

## 3. Loss-free local geometric inverse on all Whitney cubes

Let Q be a nearest-width Whitney cube centered at x0 with side ell comparable to rho, small fixed upper proportionality constant. Use the model of Section 1 on a fixed larger ball of radius c R0 about x0, retaining its active atoms exactly. Take l=c' R0 with fixed c' sufficiently small so for all x in 2Q and any unit e the line intervals x+[-l,l]e lie in the model's real neighborhood. If near multipoles occur, the anchor c lies outside these intervals by |x0-c|>=R0/2. For each such x,e the rational function R(t)=mathcal R(x+t e) has:
* active pole moduli EXACTLY rho_i(x), with multiplicity at most N;
* anchor pole moduli comparable to R0 when near terms occur, with total multiplicity O(N+J), including possible real poles outside [-l,l];
* polynomial part degree <=J.

On 2Q the rho_i are comparable to rho_i(x0), and active rho_i<=C R0. Hence a COMMON upper bound for all the interval Lambdas is

    Lambda_Q=C [1+J+sum_active R0/rho_i(x0)+R0/rho].

Choose the fixed C sufficiently large. By (2) and J=O(1+D),

    Lambda_Q/l <= C L(x0),   lambda_Q:=l/Lambda_Q<=C rho~ell. (7)

Also lambda_Q^-1>=c/rho. There is NO upper bound required on R0/rho. We use (5) with this common Lambda_Q, so the one-dimensional kernel is fixed on each Q (not varying with x or direction). For every fixed m>=1,

    |partial_e^m mathcal R(x)|^q
       <= C_m L(x0)^(m q)
          int_(-l)^l K_lambda(t) |mathcal R(x+t e)|^q dt,
    K_lambda(t)=lambda^-1(1+|t|/lambda)^(-B1),
    lambda=lambda_Q.

Choose B1>d+2 once. By (4), on these line intervals |mathcal R|^q<=C_q(|F|^q+H^q). The error term integrates to <=C ell^d H^q over x in 2Q because K_lambda has bounded mass. For the F term we prove directly

    int_(2Q) int_(-l)^l K_lambda(t)|F(x+t e)|^q dt dx
       <= C ell^d inf_(x in Q) M_HL(|F|^q)(x).             (8)

Indeed, interchange integrals with y=x+t e. For y within a ball of radius C ell about x0, the integral of K_lambda over t with y-t e in 2Q is <=C, giving a contribution controlled by the local ball maximal norm. On a dyadic shell |y-x0|~R>=C ell, those t have |t|>=c R and occupy an interval of length <=C_d ell. Their kernel integral is at most

    C ell lambda^(B1-1) R^(-B1)
       <= C (ell/R)^B1,

by lambda<=C ell from (7). The integral of |F(y)|^q on the shell is at most C R^d inf_Q M_HL(|F|^q), since the shell lies in a ball of comparable radius about every x in Q. Summing the dyadic shells is bounded by C ell^d inf_Q M, because B1>d. The integral may be extended to all t for this upper bound; truncation at l introduces no loss. The estimate is uniform in e and in the anchor distance. This is the new step that removes the volume ratio and directional maximal losses in the earlier interval argument.

The holomorphic error derivatives from (4) are <=C_m R0^-m H<=C_m L(x0)^m H, since R0>=rho. Add them to the model derivative estimate and use H<=C [inf_Q M(|F|^q)]^(1/q). Thus for each fixed m>=1,

    ||partial_e^m F||_(Lq(2Q))
      <= C_m L(x0)^m ell^(d/q) [inf_Q M_HL(|F|^q)]^(1/q).   (9)

For m=0 use the actual local norm with the same observation. This is a true linear-degree estimate, without log n or polynomial n loss. Multiply by chi_Q using lower derivative orders in the product rule, and use the exact degree-zero Mikhlin combination of coordinate pure derivatives for all mixed derivatives of a compact piece (q>1). Put

    D_Q=1+ell G(x_Q),
    v_Q=ell^(d/p) [inf_Q M_HL(|F|^q)]^(1/q).

Then sum v_Q^p<=C||F||_p^p by disjoint interiors and maximal boundedness on L^(p/q), and for all fixed |alpha|<=m,

    ||partial^alpha(chi_Q F)||_q
       <= C_m (D_Q/ell)^|alpha| ell^(d/q-d/p) v_Q.          (10)

The constants are independent of n, all geometry, and coefficients. No high-order amortization is needed.

## 4. Sharp global degree budget and synthesis

Use A71's compressed Whitney central family C (all bad cubes and good cubes within O(n) layers of either finite endpoint; O(n^2) total). Away from the tail resonance, its noncentral good gaps have degree-one up to fixed constants and their summable ell^tau observation costs O(||F||_p), by the pinned theorem. We use (10) on the central family only. The optimized geometric potential has strong Ld norm <=C n and is comparable throughout each Q. Thus

    sum_(Q in C) D_Q^d <= C(n^2+int G^d)<=C n^d             (11)

for EVERY d>=2; this is precisely where the earlier artificial sqrt(n) term caused difficulty in the plane.

The q<p variable-degree Besov synthesis of the pinned A87 geometric-slice proof applies to (10). For clarity choose integer m>s; q>max(1,tau) permits support Holder to Ltau, ordinary Lq convolution/Taylor cancellation on each compact piece, and all Schwartz tails. For tau>=1 group by effective scale ell/D_Q, use bounded overlap and dyadic convolution; for tau<1 use tau-power subadditivity over compact pieces and Lq convolution with coarse tail t^(-d+d/p). The central contribution is <=C||(D_Q^s v_Q)_C||_(ell^tau), bounded by critical Holder and (11) by C n^s||F||_p. Add the far-gap contribution to prove (1). The proof works also if individual atoms fail Lp, because the radial observation, null-gap estimates and local model observe only the actual signed F.

In the plane beta<2 and 2N>=4, so the nonresonance hypothesis is automatic. The A46 co-centered radial lower >=c n^s belongs to this class. Hence the sharp full unrestricted planar integer-N mixed-dictionary order is Theta(n^s), with no epsilon or logarithm. This completes the integer-N sharp off-resonance classification in all dimensions d>=2 when combined with the prior higher-dimensional result.

## 5. Scope

This proof's two new ideas are the integrable logarithmic radial potential (3), which removes the previous contour-separation log n, and the rational cutoff psi in (5), which localizes the Hardy observation so that ordinary ambient maximal estimates replace a large-ball or directional loss. The proof uses the actual optimizing anchor even when arbitrarily far from the local cube, while controlling its effect by the weighted geometric degree. Unlike the prior proper-subspace and Kelvin arguments, it needs no restriction on parameter configuration. Integer rationality remains indispensable in the two finite Blaschke cancellation steps. The general noninteger-N mixed problem is not solved, nor is the fixed-width sharp smaller exponent. Independent review, external priority, and end-to-end Lean checking are pending. This is a complete author-level theorem for the integer-N subproblem, not an increment of the verified-original-problem count.
