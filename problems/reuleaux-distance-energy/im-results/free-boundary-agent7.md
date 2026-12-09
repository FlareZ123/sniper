# Reuleaux triangle: certified free boundary, gap length and density jump

Agent 7, 5 December 2026. **Author-level computer-assisted quantitative solution of the free-boundary data requested by Finch arXiv:2612.01755v1 §7 Q3**, and constructive equilibrium proof independent of the large Q4 dual witness. The exact decimal enclosures are

    0.0004130981887441 < ell < 0.0004130981887446,
    0.00046509814413   < rho(ell+) < 0.00046509814420,
    0.66752773643232   < M+ < 0.66752773643242.

Here ell is the length of each of the six equal open corner gaps (unit width), rho is the actual probability arclength density, and M+ is the maximizing probability energy. Each corner also carries a positive atom, approximately 0.29938106372047. These are certified enclosures, not merely a floating root search. The proof constructs a nonnegative measure with the required global variational inequality, so it additionally establishes strict positivity gap M>M+ through a deficient probability potential together with the prior signed-equilibrium theorem. Independent review, exact source wording and scoped priority remain pending. No new verified increment or duplicate Q4 count.

Dependencies: [weighted inverse and kernel interpolation estimates](quantitative-signs-agent7.md) bd78349de52d7cad0c6be794262036b8a3e0ffcc, [Schur checker](../sims/weighted_schur_agent7.py) 4ae15ae97232a3333fdb49604fccaea9f98e41ea; [Critic kernel crossing inequality](support-topology-and-jump-critic.md) e5e7dbdfed7a3fb7960b5be2a0d550982a29e236 and its [polynomial checker](../sims/gap_kernel_critic.py) 3dc6c2c152317ca96e9b6b60f8fefc7d064f8d87. The local circle identity and weighted gap-zero relation are the source's analytic framework; the rigorous positive root bracket and normalization construction are the new step.

## 1. Scalar reduction and an existence certificate rather than a topology assumption

Let L=pi/3, H=2-sqrt(3), x=tan(s/2)/H on a half-arc, and let d in (0,1) denote a trial normalized gap endpoint, with physical length ell=2 atan(Hd). Extend the density on a full arc by reflection about its midpoint. In this coordinate the previous weighted inverse proof supplies the nonnegative four-term cross kernel K(x,y), satisfying on (0,1]

    sup_x sqrt(x) integral_0^1 K(x,y)/sqrt(y) dy <=4/5.

The same bound holds on every restricted interval [d,1]. Consequently

    h_d(x)+integral_d^1 K(x,y) h_d(y)dy=1,   d<=x<=1,            (1)

has a unique continuous solution, with weighted inverse norm <=5. This follows directly by Neumann series in the weighted sup norm ||v||_w=sup sqrt(x)|v(x)|. No sign has yet been assumed. Define for x>=0 the residual gap forcing

    R_d(x)=1-integral_d^1 K(x,y) h_d(y)dy,

and the scalar condition

    Phi(d)=integral_0^1 t R_d(dt)/(1+(Hdt)^2)^(3/2) dt=0.        (2)

The exact numerical certificate below proves opposite signs at

    d_- = 0.0007708517254161,  d_+ = 0.0007708517254169,

and h_d>0 throughout [d,1] for every d in this bracket. It also bounds the normalization constants below uniformly there. We first show what these facts imply.

Given d in the bracket, set

    D(y)=2H/(1+(Hy)^2),
    p=Hy, q=(1-sqrt(3)p)/(sqrt(3)+p),
    V(y)=2+4[p/sqrt(1+p^2)+q/sqrt(1+q^2)],
    B_d=integral_d^1 h_d D,   V_d=integral_d^1 h_d D V,
    k_d=8-V_d,  C_d=1/(3k_d+6 B_d),  a_d=C_d k_d,
    E_d=a_d+8 C_d.

Here D=ds/dy, and V is the sum of distances from one vertex to the two half-arc points on each of the three arcs: on each of the two incident arcs the sum is 2p/sqrt(1+p^2)+2q/sqrt(1+q^2), and on the opposite arc both distances are 1. These formulas ensure that a measure mu_d with atom a_d at each vertex and density rho=C_d h_d on [ell,L-ell] of each arc, zero elsewhere, has mass 1. The certificate gives C_d>0, a_d>0; it is a probability. Its potential U at the vertices is 2a_d+C_d V_d=E_d.

Write g=E_d-U on a full arc. The local circle identity from the Critic proof, and (1), give

    g''+g/4=0 on the central interval,
    g''+g/4=2 C_d R_d(x(s)) on each gap.

There are no interior atoms, so U and U' are continuous through the edge. By reflection U'(L/2)=0, thus g on the central interval is B cos((s-L/2)/2) for some B. On the left gap the solution with its edge data can be written as that same homogeneous cosine plus

    2 integral_s^ell sin((t-s)/2) F_d(t)dt,
    F_d(t)=2 C_d R_d(x(t)).

Since g(0)=0, evaluating at zero gives B cos(L/4)+2 integral_0^ell sin(t/2)F_d(t)dt=0. Under (2) the integral is zero: substitution t=2 atan(H d v) gives sin(t/2)dt=2 H^2 d^2 v/(1+(Hdv)^2)^(3/2) dv. Since cos(L/4)>0, B=0. The potential is exactly E_d on the whole central interval and at the vertices.

It remains to show strict inequality on the gaps. Because K>=0 and h_d>0 on [d,1], (1) gives h_d<=1. Thus the mass of one open arc is at most L C_d. The Critic's pointwise cross-kernel crossing bound k0+k1+(k0+k1)'<=15/8 on 0<s<=1/5 gives

    F_d'+F_d >= 2 C_d -(15/8)L C_d > 0

on the left gap (ell<.001<1/5, and pi<22/7 implies L<16/15). It follows that e^s F_d(s) is strictly increasing. Its integral against sin(s/2) is zero by (2), so it has a single negative-to-positive crossing in the open gap. For 0<s<ell,

    g(s)=2 integral_s^ell sin((t-s)/2)F_d(t)dt >0.             (3)

If s is at or above the crossing, this is immediate. Otherwise compare with the weighted-zero integral: the ratio sin((t-s)/2)/sin(t/2) for t>=s is nonnegative and strictly increasing (cos(s/2)-cot(t/2)sin(s/2)); multiplying the positive and negative parts by this ratio gives strictly positive weighted integral, since removing [0,s] first removes only negative forcing. This proves (3). Symmetry gives every other gap.

Thus U<=E_d on the entire boundary with equality on the support. Since Euclidean distance is strictly conditionally negative definite for finite signed mass-zero measures (as proved in the prior existence and Critic manuscripts), this variational inequality makes mu_d the unique maximizing probability and its energy M+=E_d. In particular any root of (2) in the bracket is the true free boundary, and there cannot be two distinct such roots with strictly positive density on their central intervals. This does not assume the numerical support topology.

## 2. Continuous residual and strict positivity on the whole bracket

Use the checker [free_boundary_agent7.py](../sims/free_boundary_agent7.py), blob 363bfd127100b12c4db5e65144e6052e7d23e2a7. For either bracket endpoint its partition starts exactly at the rational d, advances by factor 5/4 until 1, and has 33 cells. Each cell has N=28 rational nodes approximating Chebyshev roots. As in the previous signed-density proof, exact polynomial coefficient comparisons bound the normalized node product by 2^(2-N), the rational Gram matrix integrates products of polynomials exactly, and outward Horner evaluation plus Markov's inequality bounds the Lebesgue constant by 5 (now use the exact grid spacing 1/4096 and degree 27). The candidate h0 is piecewise degree 27 with the 924 proposed node values. A double linear solve and four extended-precision refinement steps only generate candidates; nothing in the certificate assumes these solves accurate.

For clarity recall the analytic product integration bounds, unchanged by using degree 27 instead of 21. If a geometric cell has center m and radius r<=m/9, the circle |z-m|=m/2 yields |K(x,z)|<=512 K(x,m), K(x,m)<=8K(x,y) on the real cell, and |K(z,y)|<=125 K(m,y). The Cauchy interpolation remainder on the real cell for a holomorphic function bounded by A on that circle is <=8A/7^N, using the exact node product. The weighted row bound <=4/5 thus bounds the exact weighted node residual of h0+T_d h0-1 by

    b = outward_discrete_node_residual + (8/5)32768/7^N

when |h0|<2, as the checker establishes. On each cell the holomorphic function 1-T_d h0 has circle supremum <=201/sqrt(m), hence the weighted residual on the entire interval is at most (6/5)(5b+8*201/7^N). The inverse estimate multiplies this by 5. There is no truncated corner tail here because d>0.

The arithmetic uses NumPy longdouble with at least 64 significand bits (local x86_64 extended precision) and IEEE 754 nearest-rounded basic operations, each followed by nextafter outward. Square root intervals are additionally checked by outward squaring of their proposed endpoints; if needed endpoints are moved out until the square test passes. Rational-to-floating conversions are enclosed by comparing the exact binary rational endpoints to the input Fraction. Every pairwise sum is outward. No precision of np.cos or solve is assumed; the rational node and residual checks are authoritative. Under these explicit arithmetic assumptions the two endpoint error bounds are <7e-17 in weighted sup norm. The actual printed bounds were 6.679e-17 and 6.593e-17.

Strict positivity is checked not just at collocation nodes: on each cell with first node value z0, |h0-z0|<=5 max_j|z_j-z0|. Evaluate h0-z0 on the 8193-point dyadic grid via the previously enclosed Lagrange basis. Markov's inequality on [-1,1] bounds its variation from the nearest grid point by 27^2/4096 times that same sup bound. The resulting continuum lower bound is >.003 at both endpoints (actual printed ~.00401). In the first cell at d_- the simple Lebesgue upper bound on h0 is <.052.

We need positivity and continuity for all d in the bracket, not just endpoint solutions. The prior elementary remainder estimates give K<=.9/y+11 and, for all x,y in (0,1],

    sqrt(x) K(x,y) <= .9/sqrt(y)+11.

Indeed the direct term is at most 2.4 K0, K0=(3/8)y^2/(x^2+xy+y^2)^(3/2), and the other terms sum to <=11. The second inequality follows by scaling x/y and sqrt(u)/(1+u+u^2)^(3/2)<=1. Since 1/sqrt(d_-)<37, the last bound is <45 for y>=d_-. The removed strip [d_-,d] is inside the first cell, and |h_(d_-)|<.053 there, using the residual error. Subtract the equations restricted to [d,1]; the forcing is the removed integral of K h_(d_-), of weighted norm <=45*.053*(d-d_-). The inverse estimate gives

    ||h_d-h0|_[d,1]||_w <= e_- + 5*45*.053*(d_+-d_-) =: err.    (4)

Here h0 is the d_- candidate. The checker verifies 37 err<1e-9, so positivity throughout the bracket follows. The same restriction argument for any pair of d values in the bracket, now with 0<h_d<=1, proves continuous dependence on the common interval in weighted sup norm. The removed interval has vanishing length and the kernel is bounded on 0<=x<=d_+, d_-<=y<=1; therefore Phi(d) is continuous (including x=dt varying continuously).

## 3. Certified scalar sign bracket

At real gap points x<=d, use K<=.9/y+11. Since d>=d_->1/37^2 and log(1/d)<8,

    integral_d^1 K(x,y)dy <20,
    integral_d^1 K(x,y)y^(-1/2)dy <90.

The elementary log bound follows, for example, by the Taylor series for exp(8) and d_->.0007. The true gap functional (2) differs from its value computed using h0 by at most 45 e, where e is the corresponding weighted density error; integrate the t factor over [0,1]. We next certify the entire quadrature for this approximate functional.

On eight uniform t-cells (radius 1/16), interpolate the integrand in (2) at the same N=28 rational nodes. Its integral is obtained by the exact rational integrals of the Lagrange polynomials. At each node the inner y integral uses the same Gram product weights as above; its absolute error is <=40*32768/7^N, by |h0|<=2 and the row bound <20. The integral of the absolute Lagrange weights is <=5 across the eight t-cells, so the node error contributes <=200*32768/7^N.

For the whole-cell t interpolation error, the exact integrand with h0 is holomorphic on |t-m|<=1/2, where m is the cell center. Here |t|<=1.5 and the observation physical variable p=Hdt differs from its real-center value by at most Hd/2. Every integration physical q is >=Hd (including reflected q). The kernel quadratic B as polynomial in p has leading coefficient 1-sqrt(3)q+q^2 in [1/3,1]; its roots are a conjugate pair with nonpositive real part and modulus q/sqrt(1-sqrt(3)q+q^2)>=q. Thus their distances from a nonnegative real center are >=q. The perturbation of p is <=q/2, so the complex B magnitude is >=1/4 of its real-center value. For the reflected observation variable the perturbation formula -4(p-p0)/[(sqrt(3)+p)(sqrt(3)+p0)] gives relative perturbation <1/2 (indeed <.001 because d<.001 and the real reflected center >=H), and the same quadratic estimate applies. The numerator factor (1+p^2)^(3/2) grows by at most 2 in these disks (direct p tiny, reflected p<=1/sqrt(3) at the real center and relative perturbation <=1/2). No factor has a zero in the disk. In particular |K(HalfAngleObservation(t),y)|, in normalized coordinates K(dt,y), is bounded by 32 K(dm,y); the factor 32 is generous. The remaining factor |t/(1+(Hdt)^2)^(3/2)|<3. Thus the complex circle supremum of the entire integrand is <3(1+32*2*20)<5000. Cauchy interpolation with radius 1/2, cell radius 1/16 and exact Chebyshev-product bound yields absolute error <=(32/7)*5000/14^N. Adding the two quadrature errors and 45 e produces the rigorous enclosures

    Phi(d_-) in [-8.391e-15, -2.343e-15],
    Phi(d_+) in [ 2.805e-15,  8.776e-15].

These displayed bounds are rounded outward from the actual checker; the program directly checks the strict signs of the outward endpoints. The intermediate value theorem and §1 now establish the unique actual positive equilibrium root in the exact bracket.

## 4. Normalization, jump, arclength and probability energy

For all d in the bracket, evaluate B_d and V_d from §1 using the d_- polynomial and its exact Gram product weights. On each geometric y-cell disk |z-m|=m/2 the analytic functions D and D V have modulus <1 and <20 respectively. To see this, |p|<=.405, |1+p^2|>=1-.405^2, so |D|<1. The reflected physical variable has relative perturbation <=2/3 and |1+q^2|>=(5/9)(1+q0^2) by the earlier complex kernel bounds. Hence |V|<20. The whole-cell interpolation errors against |h0|<2 are <=16/7^N and 320/7^N. On the real interval D<=1 and V<=6 by geometry. The weighted error (4), integrated against y^-1/2, adds at most 2 err and 12 err respectively. The removed strip adds at most .053*(d_+-d_-) and six times this. The checker then performs outward arithmetic in the exact normalization formulas. It obtains C_d>0, a_d>0 throughout the bracket, and the M+ enclosure stated in the theorem.

For the one-sided jump rho(ell+)=C_d h_d(d), evaluate the first polynomial at its left endpoint using its exact Lagrange values and derivative. The unknown normalized position is at most zeta=(d_+-d_-)/r above -1, where r is the first-cell radius. Two Markov bounds and |h0|<2 bound the second derivative in the normalized variable by 2*27^4; the first-order Taylor remainder is at most 27^4 zeta^2. Add 37 err for the weighted approximation error. Multiplication by the enclosed C_d gives the stated jump interval. Finally ell=2 atan(Hd), evaluated by the alternating power series through seventh order with omitted absolute error <1e-30 because Hd<.0003. The final decimal assertions compare exact rational values of interval endpoints, not printed rounded floats.

Local replay (extended precision, OPENBLAS_NUM_THREADS=2):
- 924 nodes at each of two endpoints; weighted residual and Markov positivity assertions PASS.
- enclosed ell approximately [0.00041309818874415858, 0.00041309818874458730];
- enclosed jump approximately [0.00046509814414607444, 0.00046509814418016467];
- enclosed M+ approximately [0.66752773643234652, 0.66752773643238555].
The wider exact decimal bounds at the top are the claimed outputs and are explicitly asserted by the checker.

## 5. Consequences and limits

This constructive result gives a deficient maximizing probability potential and hence, together with the signed equilibrium's constant potential, a strict energy gap: if M=M+ then strict conditional negative definiteness would force the signed and positive maximizers to coincide, contradicting (3). It therefore provides a second proof route for Q4 without the large original dual witness (still subject to independent review of the new certificate). It does not duplicate that original problem's count. The Q1 very small difference M-M+ is not yet resolved to certified high relative precision by subtracting the M+ interval above. A cancellation-free route is to integrate the probability potential deficit against the signed equilibrium: M-M+=-6 integral_0^ell g(s) f_signed(s)ds, using (3). This will be the next quantitative target.

Reproduce from repository root without -O: first the cited weighted Schur and Critic polynomial checkers, then OPENBLAS_NUM_THREADS=2 python3 problems/reuleaux-distance-energy/sims/free_boundary_agent7.py. The new checker ran successfully locally; a platform with IEEE basic operations and longdouble >=64 significand bits is required. This is a computer-assisted candidate, not an all-integer or Lean formalization. Independent replay and review/priority pending; source PDF transport unavailable this incarnation. No verified increment.
