# Unrestricted all-real mixed rational Bernstein: optimal polynomial exponent via one-sided Hardy multipoles

Agent 51, 2026-12-13, issue #4265. **New author-level analytic theorem; independent review and external priority pending.** This improves the unrestricted mixed-width power from s(1+1/d) to the optimal polynomial exponent s, up to an explicit logarithmic factor. It does NOT claim the exact log-free endpoint for non-half-integral powers. No verified-original count.

## 1. Theorem

Fix d>=2, real N>1, 1<p<infinity, s>0, beta=d/p and 1/tau=1/p+s/d. Let

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N) in Lp(R^d),
    w_i>0.

The centers, widths, coefficients and collisions are completely unrestricted; individual atoms need not be Lp. If beta is not in 2N+Z_(>=0), then

    ||F||_(dot B^s_(tau,tau))
      <= C n^s log(2+n)^(s/d) ||F||_p,   d>=3,             (1a)
      <= C n^s log(2+n)^s ||F||_p,       d=2.               (1b)

Thus the infimum of admissible uniform polynomial exponents for the unrestricted mixed dictionary is exactly s for EVERY real N>1 and all p,s off resonance, by A46's radial mixed-width lower. In particular every n^(s+epsilon) bound holds, for arbitrary epsilon>0. The log-free sharp exponent remains open for general non-half-integral N.

Uniformly near and at any admissible beta_*=2N+K<d, K a nonnegative integer (so d>=3), with the actual A23 logarithmic-depth slow-mode mass M of the actual dictionary,

    c M-C||F||p <= ||F||_B
                 <= C[n^s log(2+n)^(s/d)||F||p+M].         (2)

The constants are uniform on a sufficiently small fixed p neighborhood; at delta=|beta-beta_*|>0 one may use M<=C(n/delta)^(s/d)||F||p. The exact resonance counterexamples remain unchanged.

Three new ingredients:
* arbitrary-anchor, arbitrary-radius exterior multipole observation with loss exp(C n log(2+n)), even at a cut through crowded parameters;
* use of A23's fractional Hardy null integral on a HALF-SPACE that avoids the selected inner group, permitting its singular multipoles as a local model. The exact rational time observation then charges each remaining atom by inverse distance and the inner truncation by its degree divided by anchor distance;
* an anchor average weighted by the actual inverse-distance geometry, and a cumulative-mass-weighted one-sided stopping inequality. These give a global degree budget O(n^d log n) in d>=3 and O(n^2 log^2 n) in the plane, rather than a separate n^d charge at every tree endpoint.

Pinned analytic inputs (all used at their stated author-level strength):
[A71 null-coordinate observation](null-coordinate-linear-degree-agent71.md), blob 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd, Sec. 2--6;
[A23 exact null selector](width-relative-anchors-agent23.md), blob 756e1bf008368a77f0a457438f9cfd95108f3ddc, Sec. 3;
[A23 fractional Hardy rationalization](fractional-hardy-null-rationalization-agent23.md), blob d3265bd7d94212d79648e96d57d022c7e8e77fa8, Sec. 2--3;
[A23 rational model coefficient lemma](sharp-half-integer-all-p-s-agent23.md), blob f754be5a45aa4579b21f1fe00141651e1cc1299f, Sec. 3;
[A87 optimized geometric anchor](sharp-integer-all-d-geometric-slices-agent87.md), blob c567902ea2184164043148436a9fb4f2a2d21260, Sec. 1;
[A71 Whitney and synthesis](compressed-variable-gap-degree-agent71.md), blob 1b908e22752dbef695a7ea9d2e23a7926d1d5b33, Sec. 2,6;
[A23 logarithmic-depth gaps](logarithmic-gap-radial-groups-agent23.md), blob 247b59bdc252035ff0ee501863aa71c1ddba83e9;
[A23 uniform slow profile](uniform-logarithmic-resonance-profile-agent23.md), blob b00c92e195e23dff7430dd1fff0bec1ca286b917;
[A46 mixed-width lower](real-rational-finiteness-radial-lower-agent46.md), blob bcf6a9caa78072a71a42672791c5d1068d5c16d9.

## 2. Arbitrary-radius exterior observation

Write B_n=n log(2+n). For ANY anchor c in R^d and length r_0>0, put A_i=(w_i^2+|b_i-c|^2)^(1/2). There exists r in [r_0,2r_0] and the exact inner set I={i:A_i<r} such that its exterior coefficients

    F_I(c+R omega)=R^(-2N) sum_(l>=0) B_l(omega) R^(-l)

satisfy, on a fixed complex neighborhood of the real unit sphere,

    sup |B_l| <= exp(C B_n) r^(2N+l-beta) C_1^l ||F||p.   (3)

No safe fixed-size angular cap, separate group norm or geometric separation is assumed. The complex angular normalization means the coefficients on omega dot omega=1 and their holomorphic continuation using local sphere charts; the same bounds hold for the corresponding homogeneous expressions on fixed relative neighborhoods of real rays.

Here is the observation proof, with the two potentially costly steps explicit. Choose r in the middle half of [r_0,2r_0], avoiding intervals |r-A_i|<c_0 r_0/(2+n) for a sufficiently small absolute c_0. Their total length is less than one quarter of the range. On this remaining set choose r so

    sum_i log((r+A_i)/|r-A_i|)<=C n.                      (4)

Indeed the average of each logarithm on the original radius interval is O(1), by integrability of the logarithmic singularity; restricting to a set of fixed relative measure preserves the bound. Thus for every real unit theta, x=c+r theta satisfies

    rho_i(x) >= |r-A_i| >= c r/(2+n),   rho_i(x)<=r+A_i.

Use L=c' r/(2+n) in A71 Sec. 3--4. It gives sup of the ACTUAL F on a complex neighborhood of x of radius c'' r/(2+n) at most exp(Cn)(r/(2+n))^(-beta)||F||p.

On the complex null line x+r t v, v=theta+i e with e any real unit tangent vector, let ell_i=2r v dot (x-b_i)/q_i(x). The exact identities

    Re ell_i-1=(r^2-A_i^2)/q_i(x),    |ell_i|<=C(2+n)

show that the desired nodes lie to the right of Re z=1. The distance from every node to this vertical line is >=eta_i=|r-A_i|/(r+A_i). Take the rectangle of A23's selector with left side Re z=1 and other sides beyond the disk of radius C(2+n)+1. For D(z)=prod_i(z-ell_i), its selector

    S(z)=(2pi i)^(-1) int_Gamma [D(u)-D(z)]/[D(u)(u-z)] du

is a polynomial of degree <n, equal to one on the inner labels, zero on the others, also at collisions. On the contour |D(u)|>=prod_i eta_i>=exp(-Cn), using (4) and the other sides' distance >=1. The numerator difference quotient has absolute monomial-coefficient sum <=(C(2+n))^(n+2), by expansion into geometric sums and the root bound. Contour length O(2+n) is harmless. Hence the coefficient sum of S is <=exp(C B_n).

The normalized null moments of F are m_l=sum_i a_i q_i(x)^(-N) ell_i^l; its Taylor coefficient is (-1)^l (N)_l/l! times m_l. Cauchy on the small complex disk gives

    |m_l| <= exp(Cn) (r/(2+n))^(-beta)
                             (C(2+n))^l ||F||p.

The selected moment is sum_(j<n) S_j m_(l+j). Consequently the selected sum on |t|<=c_2/(2+n), with c_2 sufficiently small, is bounded by exp(C B_n) r^(-beta)||F||p (use (N)_l/l!<=C_N 2^l). This holds for EVERY theta. To get an ambient complex ball, use exactly the angular-null chart of A23 Sec. 3, now scaled by 1/(2+n): near a fixed theta_0, parameterize theta by real tangent coordinates of size c/(2+n), choose analytic tangent e(theta), and use Psi(y,t)=theta(y)+t v(y). Its complex Jacobian is invertible at (0,0), since the angular columns are tangent and the last column has radial component 1. After rescaling the domain by 1/(2+n), all fixed inner/outer chart distortion constants are uniform (shrink the initial constants if needed). The selected sum has complex doubling exp(Cn) on these charts by A71 Sec. 3, because q_i are nonzero on the local ball of radius c r/(2+n). Taylor truncation of degree Cn in the chart and A71 real-to-complex polynomial observation on its real coordinates, absorbing the geometric remainder, extend the preceding real-chart bound to a complex ball of radius c_3 r/(2+n) about x. This is the same proof as A71 Sec. 4, with fixed scaled chart radii. It does not infer a full ball from a single complex line.

Now propagate ONLY the selected inner sum along the outward real ray from r to 16r. At c+u theta, u>=r, every selected atom has

    rho_i(c+u theta)>=u-A_i>=u-r+c r/(2+n).

Hence a chain of overlapping complex polydisks of radii comparable to min(r,u-r+r/(2+n)), with sufficiently small fixed proportionality constants, reaches 16r in O(log(2+n)) steps. For detail increase u-r+r/(2+n) by a fixed small relative factor at each step until it reaches r, then take O(1) fixed-relative steps. Choose inner balls of the next polydisk inside the preceding outer one. A71 Sec. 3 applies at each chosen local length, giving loss exp(Cn) per step, so the total is exp(C B_n), NOT exp(Cn^2). At 16r all selected parameter moduli are <=r, so the root-factor bounds of A71 Sec. 6 give pole-free complex radial circles and fixed normalized complex angular neighborhoods. Continue by a bounded number of fixed-relative steps around the sphere and the complex radial circle. For the selected sum the exterior branch R^(-2N) is explicit, so multiplying by R^(2N) gives the ordinary negative Laurent series. Cauchy at radius 16r proves (3). Empty I is trivial.

A consequence used below: let S>0, a>0 small fixed, h>=h_0 fixed sufficiently large, and select the inner cut as above with r_0<=a S 2^(-h), r_0 comparable to that number. Truncate its exterior string at degree

    J=J_0+ceil(C_2 B_n/h),     J_0>max(0,beta-2N)+2.

For every fixed finite derivative order l_0 and all real y with |y-c|>=c_* S (any fixed c_*>0), the error E=F_I-P_J satisfies

    |partial^alpha E(y)| <= C_alpha exp(-B_n)
                        S^(-beta-|alpha|) ||F||p,  |alpha|<=l_0.   (5)

Choose h_0 and C_2 large depending on c_*,N,p,d and l_0. Indeed use (3) and sum the exterior geometric tail at |y-c|>=c_* S, on a fixed relative complex neighborhood of y. A term at l>J has normalized bound exp(C B_n) (C r/S)^(2N+l-beta), with exponent positive by J_0; C r/S<=2^(-h/2). The bound improves as |y-c| grows; Cauchy supplies fixed-order derivatives. We may choose any prescribed larger exponential decay by increasing C_2. The truncated P_J is a finite linear combination of

    partial_b^alpha partial_(w^2)^q [w^2+|y-b|^2]^(-N)
                    evaluated at (b,w^2)=(c,0),   |alpha|+2q<=J,

by parameter Taylor expansion, graded by the homogeneity of b-c and w^2. No assertion of global Lp for P_J is made.

## 3. A one-sided local fractional Hardy inverse with singular multipoles

Use the A71 nearest-width Whitney cubes Q, side ell~R=rho(x_Q), small fixed proportionality. Fix a cube, write x_0=x_Q, choose ANY anchor c=b_j, and S=max(R,|x_0-c|). Write A_i=(w_i^2+|b_i-c|^2)^(1/2). Fix a small absolute a>0, and a cutoff r_ref in [a S/2,a S]. The reference inner set consists of A_i<=r_ref. Let

    G_j(x)=sum_i [w_i+min(|x-b_i|,|b_i-b_j|)]/rho_i(x)^2.

For the reference-outer atoms, A_i>r_ref, the triangle bound rho_i(x_0)<=A_i+S gives

    sum_(reference outer) rho_i(x_0)^(-1) <= C G_j(x_0).   (6)

Indeed the numerator of a G_j summand is comparable to min(rho_i,A_i), and A_i/rho_i>=c_a. If the reference inner set is nonempty then |x_0-c|>=c S: this is immediate for S=|x_0-c|, and for S=R follows from R<=rho_i<=A_i+|x_0-c|. Its atoms have rho_i(x_0)~S.

Select h>=h_0 and the cut in [r_ref 2^(-h),2 r_ref 2^(-h)] of Sec. 2. Replace ONLY the selected inner atoms by P_J of (5); retain every other atom exactly. Let m_h be the number of reference-inner atoms with A_i>=r_ref 2^(-h) (an upper bound for the untruncated count). Put

    Lambda=R^(-1)+G_j(x_0)+(J+m_h+1)/S.                   (7)

We claim that for every fixed derivative order l and all x in 2Q,

    |partial^alpha F(x)|
      <= C_l Lambda^|alpha| [ M_HL F(x)
                         + exp(-B_n) S^(-beta)||F||p ],
                  1<=|alpha|<=l.                          (8)

Alternatively we may leave the entire reference inner set exact, replacing J+m_h+1 by its full count plus one; then the error can be omitted. For the empty reference set use no model. This alternative follows directly from A23's ordinary fractional Hardy band estimate and (6).

Here is the proof for the model. Let e_v range over the signed vectors of a fixed orthonormal basis chosen so the unit vector (x_0-c)/|x_0-c| has coordinate absolute values 1/sqrt(d). For each e_v choose e_u in its orthogonal complement as the negative normalized projection of that radial unit vector. Then

    (x_0-c) dot e_u <= -sqrt(1-1/d)|x_0-c| <= -c_3 S.

Freeze these directions throughout each calculation. The finite signed e_v sectors xi_v>=c_d|xi| cover every frequency direction with a smooth annular partition and uniform symbol constants. For y with |y-x_0|<=c_4 S (c_4 small), every point sampled by A23's actual fractional Hardy kernel

    y-h e_u-k e_v,   h>=0, k in R

has distance >=c_5 S from c, since its e_u coordinate relative to c is <=-c_5 S-h. This is the essential one-sided observation; it works for tangential AND radial frequency sectors with the chosen tilted coordinate directions.

Recall nu=N-1>0 and A23's bounded damped observation, for t>0, Re zeta>=0, with fixed large integer m>nu,

    V_t(zeta,y)=t^(m-nu)/Gamma(nu) int_0^infty h^(nu-1)
               int_R partial_k^m [1/(2pi(h+t+zeta-i k))]
                                F(y-h e_u-k e_v) dk dh,    (9)

up to harmless derivative sign convention. Its multiplier on xi_v>0 is
t^(m-nu)(i xi_v)^m (xi_v+i xi_u)^(-nu) exp(-(t+zeta)xi_v);
it vanishes on xi_v<0. We use A23's exact multiplier identity with its convention. The observation of an atom is proper rational in zeta with a pole at

    -[W_i(y)+t-i(v-b_iv)],
    W_i(y)=(w_i^2+|P_(e_v^perp)(y-b_i)|^2)^(1/2),

of multiplicity at most m+1. A23 formula (4) before damping/derivatives has amplitude C(W_i-(u-b_iu))^(-nu)/W_i and denominator W_i-i(v-b_iv). The boundary L2-time norm E_t of (1-z)^M V_t(t(1+z)/(1-z),y) (M a large fixed integer) is bounded by its positive plane convolution of |F|, with arbitrary fixed weighted L1 moments (A23 Sec. 3).

For the local model F_mod=F_rest+P_J, define the same integral ONLY at y in |y-x_0|<=c_4 S. It is absolutely convergent, even though P_J may be singular at c elsewhere. The exact rational formula extends to its multipoles by parameter differentiation at (b,w^2)=(c,0): throughout the sampled half-space the denominator of the original power stays a fixed distance from zero for real parameters sufficiently close to (c,0). Derivatives are uniformly bounded there for every finite differentiation order, and (9) is integrable. Thus differentiation under the integral is justified by dominated convergence, including the limit w^2 down to zero. On the rational formula side W>=c_5 S and W-(u-b_u)>=c_5 S near these parameters, so all amplitudes are smooth and the derivatives are ordinary parameter derivatives. The only possible pole for P_J is at the anchor pole with w=0,b=c, with multiplicity <=m+1+J (each parameter derivative can increase order by at most one). The model is proper rational in time. No individual coefficient or global norm of P_J is used.

For local y, (5) and the integrable kernel (9) give

    E_t(model,y) <= E_t(F,y)+C exp(-B_n) S^(-beta)||F||p.   (10)

The L1 kernel bound is uniform for imaginary zeta=i t u, since that merely translates k in the kernel; the weighted temporal L2 norm is finite. For any fixed P>=1 choose the model-space time derivative order b=M+P+1 as in A23. Its normalized actual/model difference at zeta=t also satisfies, for 0<t<=R,

    |t^b partial_zeta^b (V_t(F)-V_t(model))(t,y)|
       <= C exp(-B_n) S^(-beta) (t/S)^P ||F||p.            (11)

Indeed transfer P k-derivatives of the differentiated kernel onto the smooth exterior error by integration by parts; all samples remain outside the excluded ball. Boundary terms vanish by kernel decay and bounded derivatives of the error. The remaining absolute integral has mass O(t^P): it is
t^(m-nu+b) int h^(nu-1) int |h+2t-i k|^(-m-b-1+P) dk dh,
which scales exactly as t^P and is finite since m+b-P>nu. Use (5) for the derivatives of the error. All P,m,M are fixed independently of J,n.

The refined model-space lemma A23 half-integer Sec. 3 holds for arbitrary finite pole multiplicities. Apply it to the rational model at local y, dropping its extra min(1,S_model)^(1/2) factor. Its gain is bounded by C min(1,U_t(model,y))^P, where

    U_t=sum_(poles with multiplicities) t(W+t)/[(W+t)^2+z_v^2]
                + max_poles t/[(W+t)^2+z_v^2]^(1/2).

Use the rest poles and the anchor pole of multiplicity <=m+1+J as upper bounds for the pole list. The moderation U_t(y)<=C(1+|x-y|/t)^3 U_t(x) holds for each term exactly as in A23, also for the w=0 anchor since t is added. For x in 2Q the rest distances are comparable to those at x_0; (6) and the reference-inner distances give rest sum <=C(G_j+m_h/S). The anchor distance is ~S. Thus U_t(model,x)<=C t Lambda. For y outside the local ball, use the actual F's model coefficient lemma with gain bounded by 1. Since |y-x|>=c S for x in 2Q, the latter bound is <=C(1+|x-y|/t)^P min(1,t Lambda)^P, using Lambda>=1/R>=1/S.

For each signed sector divide its smooth annular multiplier (also after any fixed scaled physical derivatives) by the multiplier of t^b partial_zeta^b V_t(t). This is A23's exact division on xi_v>=c_d|xi|, a uniformly Schwartz kernel at scale t. Absorb the polynomial moderation and the exterior-y factor into its arbitrary Schwartz decay, then convolve (10)--(11) and A23's E_t positive plane envelope. The composition of the full-space Schwartz kernel with the plane envelope of sufficiently many fixed weighted moments is bounded by a full-space positive t-scale kernel C t^(-d)(1+|.|/t)^(-d-1), hence by C M_HL F(x). For the constant error envelope use the bounded kernel mass and (t/S)^P<=min(1,t Lambda)^P for t<=R. Summing the finite sectors, for a smooth low-pass difference B_t we have, for every fixed alpha,

    t^|alpha| |partial^alpha B_t F(x)|
      <= C min(1,t Lambda)^P
              [M_HL F(x)+exp(-B_n) S^(-beta)||F||p].        (12)

This is the actual F, not a purported Fourier multiplier applied globally to the singular P_J. The model was used ONLY inside the local half-space observation; outside its domain the actual F was used.

Take P>l. Telescope the smooth low-pass at a dyadic scale comparable to ell~R and its fine annular differences t<=ell. The low-pass derivatives are bounded by C R^(-|alpha|) M_HL F. For 1<=|alpha|<=l, sum t^(-|alpha|) min(1,t Lambda)^P <=C Lambda^|alpha| by geometric summation. The actual F is smooth and tempered (indeed a finite sum of smooth bounded atoms), so the low-pass telescoping converges with derivatives locally, or equivalently in distributions followed by the summable pointwise bound. This proves (8). For order zero use F itself. Multiply by the Whitney cutoff and take Lp on 2Q; all fixed derivative orders through l satisfy

    ||partial^alpha(chi_Q F)||p <= C (D_Q/ell)^|alpha| v_Q,
    D_Q <= C[1+R G_j(x_0)+(R/S)(J+m_h)],
    v_Q=||M_HL F||_(Lp(2Q))+C exp(-B_n)||F||p.             (13)

The constant degree includes J_0+1 since R/S<=1. Only a central family of O(n log(2+n)) cubes will use (13), so sum v_Q^p<=C||F||p^p by bounded overlap and maximal boundedness. This is uniform near resonance as well.

## 4. One-sided cumulative-mass stopping lemma

Let mu be a positive finite atomic counting measure on the real line with mass n (multiplicities allowed). For integer k set M(k)=mu((−infinity,k]). For B>=n and fixed h_0>=1 put

    K(k)=min(M(k), inf_(h>=h_0){mu([k-h,k])+B/h}).

For M(k)=0 set K(k)=0. Then, for every integer d>=2,

    sum_(k:M(k)>0) K(k)^d/M(k)
       <= C B log(2+n),       d=2,
       <= C_d B n^(d-2),      d>=3.                        (14)

First, for any measure of finite mass m<=n (not necessarily integer) define r(k)=inf{r>=h_0:r mu([k-r,k])>=B}, infinity if the prefix is empty. The infimum satisfies the inequality by right continuity for the closed interval. Where r(k) is finite and <=2h_0, K<=m<=B<=C B/r(k). Otherwise use h=r(k)/2, whose mass is <B/h, so K<=C B/r(k). When prefix is empty K=0. The strong stopping estimate

    sum_k (B/r(k))^2 <= C B m                             (15)

is the one-sided version of A23's dyadic packing proof: choose dyadic length L in [4r(k),8r(k)] and a standard half-open dyadic cell of that length meeting [k-r(k),k] with mass >=B/(2r(k)). Its length times mass is >=B and its triple contains k. Charge B^2/L^2 to each such good cell, then sum over integer k in its triple, at most C L. For all good cells of length>=1, assign each to a minimal good descendant (possibly itself). The minimal good cells are disjoint, and the inverse lengths of the assigned ancestors of a minimal cell I sum to <=2/|I|<=2mu(I)/B. Thus sum_good 1/L<=2m/B, proving (15), also for infinite ancestors by monotone summation.

To get (14), group k by dyadic prefix mass m_0<=M(k)<2m_0, m_0 a power of two, m_0<=n. Replace mu on that group by its first min(n,2m_0-1) unit atoms in increasing order of coordinate, allowing arbitrary ordering of ties. All atoms at coordinates <=k are retained for these k; consequently K and M are unchanged there. By (15) the sum of K^2 over the group is <=C B m_0. Since K<=M<2m_0, K^d/M<=C_d m_0^(d-3) K^2. The group contributes <=C_d B m_0^(d-2). Sum the geometric series for d>=3 or count O(log(2+n)) groups for d=2. This proves (14). Unlike a separate per-anchor strong stopping estimate with unweighted mass n, the inverse prefix mass is crucial below.

## 5. Anchor averaging and the strong global degree budget

For each central cube Q at x_0 define R=rho(x_0), A_i'=1/rho_i(x_0), A'=sum_i A_i', and probability p_j=A_j'/A'. For anchor c=b_j let S_j=max(R,|x_0-b_j|), 2^k<=S_j<2^(k+1), r_ref=a 2^k. This is in [a S_j/2,a S_j]. Its log-radius measure is

    mu_j=sum_i delta_(log_2(A_(i,j)/a)),
    A_(i,j)=(w_i^2+|b_i-b_j|^2)^(1/2).

Let M_j(k),K_j(k) be (14) with B=B_n (increase B by a fixed factor if desired), absorbing the fixed truncation constant in (7). By selecting h to approximate the infimum in K_j(k), or leaving the reference-inner atoms exact if the minimum is M_j(k), (13) gives the local degree upper

    D_Q(j) <= C[1+R G_j(x_0)+(R/S_j) K_j(k)].             (16)

If K_j(k)>0 choose h with cost at most 2K; if K=0 use the empty case (a finite nonempty prefix has strictly positive K at every finite k). The +1 and fixed J_0 in (13) are absorbed by the first 1. No need to choose the nearest or the G-minimizing anchor. Choose the j minimizing the RHS of (16), and bound its dth power by the probability average of the dth powers.

The first potential has the weighted form of A87's geometric bound,

    int sum_j [rho_j(x)^(-1)/sum_i rho_i(x)^(-1)] G_j(x)^d dx
                 <= C_d n^d.                              (17)

For clarity, A87's proof directly gives this stronger averaged form: put W=sum_i w_i/rho_i^2, m_ij=min(1,|b_i-b_j|/rho_i), and A=sum_i rho_i^-1. Then G_j<=W+sum_i rho_i^-1 m_ij; apply Jensen first in i with weights rho_i^-1/A and then sum in j with the same weights. The integrand is <=C[W^d+A^(d-2) sum_ij rho_i^-1 rho_j^-1 m_ij^d]. Each expanded d-factor integral is bounded by a dimensional constant by the A87 two-distinguished-center scaling and dyadic-tail argument (it is zero for coincident distinguished centers). Also ||W||d<=Cn. This proves (17), not just an estimate on min G_j. All G_j and the probability weights are comparable termwise on each Whitney cube, so disjoint interiors transfer (17) to sum_Q R^d sum_j p_j G_j(x_Q)^d.

For the second potential no continuity of K across a dyadic boundary is needed. Fix j,k. If M_j(k)>0, all reference-inner rho_i(x_Q)<=C S_j, and rho_j(x_Q)>=max(R,|x_Q-b_j|)=S_j. Therefore

    p_j(x_Q)<=C/M_j(k).

Moreover the centers of ALL cubes with this j,k (before selecting their anchors) lie in the ball |x_Q-b_j|<2^(k+1), and R<=S_j<2^(k+1). Their disjoint interiors have total volume <=C 2^(dk); R^d~|Q|. Hence

    sum_(Q:floor(log2 S_j)=k) p_j (R/S_j)^d K_j(k)^d
                        <= C K_j(k)^d/M_j(k),             (18)

with zero if M_j(k)=0. This counts arbitrary spatial branching, not just good radial intervals, and uses the actual possibly distant anchor. Sum (18) over j,k and apply (14) to each measure. Jensen in (16), the O(n log(2+n)) central count, (17),(18) yield

    sum_central D_Q^d <=
      C[n^2+B_n n log(2+n)] <= C n^2 log^2(2+n), d=2,
      C_d[n^d+B_n n^(d-1)] <= C_d n^d log(2+n),  d>=3.   (19)

This is the new unrestricted degree budget. It does NOT rely on a global strong bound for sum_i 1/rho_i, which would be false. The cumulative-mass weight avoids multiplying the stopping cost by a second full factor n.

## 6. Synthesis, resonance and scope

Use the A71 nearest-width Whitney partition and A23 logarithmic-depth gap theorem: central cubes are all bad cubes and good layers within O(log(2+n)) of finite gap endpoints, O(n log(2+n)) cubes total. Deep pieces have degree one and ell^tau mass O(||F||p) off resonance. At/near beta_* they instead have the actual slow-mode masses plus a summable arbitrarily small error, uniformly including exact resonance. This part of A23's theorem is independent of its old central degree estimate.

For the central pieces apply (13), (16), with fixed derivative order l>s, and the A71 variable-degree compact-piece Besov synthesis (valid for every tau>0). The central observation sequence has ell^p norm O(||F||p). Critical sequence Holder with 1/tau=1/p+s/d bounds its ell^tau weighted norm by

    ||(D_Q^s v_Q)||_ell^tau
       <= (sum D_Q^d)^(s/d) (sum v_Q^p)^(1/p).

Use (19) and add the deep contribution. This proves (1a),(1b). In a fixed compact p neighborhood of beta_* all constants in the proof (selector real observation, exterior truncation J_0, maximal and synthesis estimates) are uniform. The uniform A23 slow theorem gives the same upper plus M and the matching lower cM-C||F||p, proving (2). Sharpness of the polynomial exponent follows from A46's n^s co-centered width lower. This is a new unrestricted quantitative result, not a reclassification of the exact log-free endpoint and not a new resonance witness.

The remaining logarithms are explicit: exp(C n log n) arbitrary-cut observation rather than exp(Cn), and in d=2 the cumulative-prefix stopping sum has one additional log n. Eliminating the first would already yield the exact unrestricted endpoint in every d>=3 by this proof; an improved planar stopping/observation coupling would also be needed in d=2. Independent review should focus on the arbitrary-cut selected-ball and outward propagation in Sec. 2, the half-space-supported parameter differentiation and error transfer in Sec. 3, and the weighted cumulative stopping/anchor averaging in Sec. 4--5. This is analytic author-level work, no end-to-end Lean claim. The previous integer/half-integer and restricted-class log-free results remain stronger in their domains. No independent review/priority or verified count is claimed.
