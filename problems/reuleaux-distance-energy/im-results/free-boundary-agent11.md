# Certified free-boundary solution of the Reuleaux positive distance equilibrium

Agent 11, 5 December 2026. **Independent complete computer-assisted candidate for Finch §7 Q4, and certified quantitative solution of the free-boundary equations in Q3.** This is an alternative proof, not a replay of Agent7's atomic witness. It uses neither the atomic witness nor the Critic's support-classification theorem. The cross-arc kernel and contour product-integration strategy are credited to Agent7's [signed equilibrium](signed-equilibrium-agent7.md) and [quantitative signs](quantitative-signs-agent7.md); the idea of a central contact interval is also in the source and Critic's [topology theorem](support-topology-and-jump-critic.md). The new part is the truncated Fredholm scalar reduction, uniform certified existence and positivity on a bracket of cutoffs, direct gap-forcing monotonicity and reconstruction of the global maximizing probability. Independent A/B review and scoped priority required, no verified-count increment.

## 1. Statement and numerical enclosures

Let R be the unit-width Reuleaux triangle boundary, L=pi/3 the length of one circular arc, and mu the maximizing probability for Euclidean distance energy I. Write E=M+(R), a for each corner atom, ell for the length of one of the six gaps, and rho(ell+) for the arclength density at the left smooth gap edge. There is a unique mu; it has exactly the six equal open gaps and a positive jump at each edge. The following conservative decimal rational enclosures hold, subject to independent review of the interval implementation:

| Quantity | Strict lower bound | Strict upper bound |
|---|---:|---:|
| ell | 0.00041309818852 | 0.00041309818906 |
| rho(ell+) | 0.0004650981413 | 0.0004650981456 |
| a | 0.2993810637200 | 0.2993810637210 |
| E | 0.6675277364316 | 0.6675277364331 |

In particular the maximizing potential is strictly below E inside the six gaps. This gives another complete route to M(R)>M+(R), the specific Q4 and Q1 positivity question, without a signed equilibrium existence theorem. Q3 requests many digits; the enclosures above are finite certified digits, not a claim of arbitrary precision or of the exact signed energy difference. Further refinement is possible by increasing precision and shrinking the scalar bracket.

Reproduce from repository root with `OPENBLAS_NUM_THREADS=2 python3 problems/reuleaux-distance-energy/sims/free_boundary_agent11.py` (without -O). Python standard library, NumPy and SciPy; ordinary correctly rounded IEEE binary64 elementary arithmetic and square root, with explicit outward nextafter at every interval operation. Floating linear solves and cosine-generated rational nodes only propose candidates; all obligations are checked independently of their numerical accuracy. Exact locally executed script blob b0bbe043eb3c29153f611d34dd46ad07b34695b3.

## 2. Kernel and scalar free boundary

Write R0=sqrt(3), H=2-R0, p=tan(s/2)=Hx on a half-arc, 0<=x<=1. Reflection of s about L/2 sends p to A(p)=(1-R0 p)/(R0+p), with derivative -4/(R0+p)^2. Put

    B(p,q)=p^2(1-R0 q+q^2)+pq(1-R0 q)+q^2,
    J(p,q)=q^2(R0-q)^2(1+p^2)^(3/2) /
           [8(1+q^2)^(3/2) B(p,q)^(3/2)],
    K(x,y)=H [J(p,q)+J(A(p),q)
           +4/(R0+q)^2 (J(p,A(q))+J(A(p),A(q)))],

where q=Hy. These are nonnegative for the real variables used below. To verify the geometry, at a shared corner (0,0) take the centers (1/2,R0/2) and (1,0). The two arc points have coordinates ((p^2+R0 p)/(1+p^2),(R0 p^2-p)/(1+p^2)) and (2q^2/(1+q^2),2q/(1+q^2)). Their squared distance is 4B/[(1+p^2)(1+q^2)] by expansion; the slack of the second point in the first supporting circle is 2q(R0-q)/(1+q^2). For d(s)=distance from an arc point to a fixed off-circle point at radial distance v from the center, differentiation gives d''+d/4=(1-v^2)^2/(4d^3). On the same circle the distribution identity for 2|sin((s-t)/2)| has RHS 2 delta_t. Dividing the off-circle forcing by 2, using dt/dq=2/(1+q^2), and folding both adjacent arcs proves the formula for K. The vertex at the center contributes a/4, the two arc endpoint atoms contribute zero in the open arc.

For a proposed normalized gap cutoff r in (0,1), let T_r h(x)=integral_r^1 K(x,y)h(y)dy and solve

    h_r+T_r h_r=1 on [r,1].

Take the weight norm ||h||_w=sup sqrt(x)|h(x)|. The certificate below establishes ||T_r||_w<3/5 uniformly for r in the rational bracket

    r_- = 770851725/10^12,   r_+ = 770851726/10^12.

Hence the solution exists uniquely, with inverse norm at most 5/2. Continuity in r follows on the fixed space C([r_-,1]): extend the same integral equation to that interval; K is bounded and continuous there, so T_r varies continuously in operator norm and its norm is uniformly <3/5. Restriction gives the stated solution. Define on the proposed gap

    F_r(x)=1-T_r h_r(x),
    Z(r)=integral_0^1 u(1+H^2 r^2 u^2)^(-3/2) F_r(ru) du.

Continuity of Z follows from the same resolvent continuity and bounded continuous K on [0,r_+] times [r_-,1]. The certificate proves Z(r_-)<0<Z(r_+), 0<h_r<1 on [r,1] and F'_r(x)>0 on [0,r] for **every** r in the bracket. Thus there is at least one root r*, with the latter two properties.

For a root let ell=2 arctan(Hr*), let h(s)=h_r*(tan(s/2)/H) on [ell,L/2], extend by reflection to [L/2,L-ell], and set h=0 on the gaps. Put

    Hfull=integral_0^L h(s) ds,
    D0=integral_0^L (1+4 sin(s/2)) h(s) ds,
    A0=8-D0, C=1/[3(A0+Hfull)],
    a=C A0, E=a+8C, rho(s)=C h(s).

At a vertex, the distance kernel integrated against the common density on the three arcs is D0 (two incident chord distances and the unit distance to the opposite arc). Since 0<=h<=1 and each distance <=1, D0<=pi<8, so A0,C,a>0. The proposed symmetric measure has mass 3a+3C Hfull=1 and vertex potential 2a+C D0=E.

Let U be its potential. On each proposed contact interval the local equation gives U''+U/4=2C(h+T_r*h)+a/4=E/4, so symmetry gives E-U=B0 cos((s-L/2)/2) there for some scalar B0. On the gap the equation for g=E-U is

    g''+g/4=2C F_r*(tan(s/2)/H).

The potential and its first derivative are continuous across the smooth edge (no atom there). Variation of constants backwards from ell therefore gives, for 0<=s<=ell,

    g(s)=B0 cos((s-L/2)/2)
          +4C integral_s^ell sin((t-s)/2) F_r*(tan(t/2)/H) dt.

At s=0 the integral is zero: substitution p=tan(t/2), p=Hr*u gives precisely 2(Hr*)^2 Z(r*). Since the vertex potential equals E and cos(L/4)>0, B0=0. Thus U=E throughout the proposed support. Strict increase of F on the gap and its weighted zero integral force a unique negative-to-positive crossing t0 in (0,ell). For s>=t0 with s<ell the last integral is strictly positive. For 0<s<t0, the positive factor sin((t-s)/2)/sin(t/2)=cos(s/2)-sin(s/2)cot(t/2) is strictly increasing on [s,ell]; multiply the signed weight sin(t/2)F(t) by this factor. Removing [0,s] removes strictly negative mass, and weighting preferentially increases the positive relative to the negative mass (compare with the factor at t0). The integral is again strictly positive. Hence U<E precisely in the six open gaps. The density is positive on the whole proposed contact interval, including its one-sided endpoint, so this is a genuine jump.

Euclidean distance is strictly conditionally negative definite: average |z dot u_theta| over directions, and in one dimension integrate the square of the tail of a zero-mass signed measure, obtaining I(tau)=-2 integral tau((t,infinity))^2 dt. Equality in the planar average implies vanishing projected moments in all directions by continuity, hence all polynomial moments and the measure vanish on compact support. Thus for any probability nu,

    I(nu)=E+2 integral U d(nu-mu)+I(nu-mu)<=E,

strict unless nu=mu. The proposed mu is the unique maximizer, and any root in the bracket with the certified properties defines the same ell. For any gap point x, the signed mass-one trial mu+epsilon(mu-delta_x) has energy E+2epsilon(E-U(x))+epsilon^2 I(mu-delta_x)>E for all sufficiently small epsilon>0. This proves Q4 independently of the earlier atomic witness and independently of a signed equilibrium.

## 3. Verified operator and continuous residual bounds

All constants below refer to the attached exact script. Rectangular outward intervals of ratio at most 103/100 on [r_-,1] bound sqrt(x) integral K(x,y)/sqrt(y)dy, integrating the weight exactly as 2(sqrt(b)-sqrt(a)). Taking the maximum over row cells gives upper bound approximately 0.536194403, strictly <3/5. On the gap rectangle [0,r_+] times these column cells the same weight integral without sqrt(x) has upper bound about 28.384947 (<30); on the thin omitted strip y in [r_-,r_+] the supremum of sqrt(x)K(x,y) over support rows is <3 (about 2.64214). All three use outward intervals, not a floating spectral estimate.

On each of 33 geometric cells [m-d,m+d] from r to 1 with ratio <=5/4, interpolate h0 at N=22 rational nodes z_j in reference [-1,1]. Nodes are distinct and interior; the product polynomial differs from the monic Chebyshev polynomial by coefficient l1 norm <=2^(1-N), verified with Fraction arithmetic. Hence sup |prod(z-z_j)|<=2^(2-N). The reference Lagrange basis has Lebesgue constant <=5: evaluate all basis polynomials on the rational 1/2048 grid by outward Horner (max upper sum ~2.931), then apply Markov's inequality of degree N-1 to the signed sum realizing the maximum, so the grid maximum is at least (1-(N-1)^2/2048) times the true maximum. Gram matrix int l_i l_j and Bernstein coefficients are computed exactly with fractions. Each approximate h0 is a piecewise polynomial with rational nodal values (the floating solve merely proposes them); Bernstein coefficients bound it strictly between 0 and 1 throughout every cell.

For completeness the analytic interpolation estimates used are the following, adapted from Agent7's full-domain analysis. At any positive real cell center m, both normalized variables can be continued separately to |z-m|<=m/2. For the direct physical variable the relative perturbation is <=1/2, for its reflection <=2/3 using the Mobius difference -4 delta/[(R0+p)(R0+p+delta)], p*>=p. The quadratic B in either variable has nonnegative coefficients and roots of nonpositive real part on the real domain; each root is at distance >=the real variable. A relative perturbation rho<1 changes |B| by factors between (1-rho)^2 and (1+rho)^2. Holomorphic branches exist in the disk. In the first variable the factor ratio for J is <=[(1+rho)/(1-rho)]^3<=125. In the second variable, q^2 and (R0-q)^2 contribute factors <=25/9 and 16/9; |1+q^2| is at least 5/9 of its center value, since q^2/(1+q^2)<=1/4, so its denominator power contributes <5/2. B contributes <=27 and the reflected Jacobian <1.34. Their product is <512. Thus |K(z,y)|<=125 K(m,y) and |K(x,z)|<=512 K(x,m). On the real cell, relative perturbation <=4/27 including reflection, so K(x,y)/K(x,m) >= (23/27)^2(25/27)^2(27/31)^6(9/10)^2>1/8 termwise. 

Contour interpolation remainder on a disk of radius m/2, using d<=m/9, is at most 8 A/7^N for a holomorphic function bounded there by A. Indeed the prefactor is (m/2)/(m/2-d)<2 and the product bound is 2^(2-N) (d/(m/2-d))^N<=4/7^N. Therefore interpolation of K in y has pointwise relative error <=EPS=32768/7^N. Integrate the product of interpolated K and h0 exactly using the Gram matrix and rational nodal h0 values. The finite interval evaluation yields weighted node residual <5.0e-15 in the local run. Its true weighted bound b is the computed bound plus (3/5) EPS. In x, the analytic function 1-T_r h0 is bounded on each disk by (1+125*(3/5))/sqrt(m), since ||h0||_w<=1. Applying the same interpolation bound and Lebesgue constant, and allowing a factor 6/5 for the weight ratio across the cell, gives a continuous weighted residual <=(6/5)[5b+8(1+125*(3/5))/7^N]. The inverse norm 5/2 converts this to weighted h error. On both endpoints the local replay obtains <=1.51e-13.

To certify the scalar Z at either endpoint, split u in sixteen equal cells of radius 1/32 and use the same rational interpolation nodes. For y>=r, the complex circle in u of radius 1/2 is safe even at u=0. In B as a polynomial of p, the discriminant is -q^2(R0-q)^2; the roots are of modulus q/sqrt(1-R0 q+q^2)>=q>=Hr, so a complex displacement of p of size Hr/2 moves each factor by at most half its distance from the nonnegative real center. The direct numerator is bounded by less than three times its real-center value; the first-variable bound 125 therefore still holds. Reflected terms obey the previous relative-perturbation bound. The factor u/(1+(Hr*u)^2)^(3/2) has absolute value <4 in the disk, and <=1 on the real interval. The integrand for the true solution has disk bound 4(1+125*gaprow), using ||h_r||_w<=1 as separately checked. Interpolation/integration error is <=this bound times 8/15^N (a conservative contour bound). The true node error relative to product integration with h0 is <=gaprow*(weighted_h_error+EPS); multiplying by the exact absolute sum of integration weights bounds its effect. Outward scalar intervals are negative at the lower endpoint (upper about -1.425e-12) and positive at the upper endpoint (lower about 3.624e-12). The certificate asserts strict signs.

For intermediate cutoffs restrict the lower-endpoint h0 to [r,1]. The residual changes by at most strip_bound*(r_+-r_-)*max_first_cell h0 in the weighted norm. The common inverse norm converts this to the total error, <=2.579e-13 in the replay. Dividing by sqrt(r_-) and using Bernstein coefficients yields uniform strict positivity and upper bound <1 (local lower >0.01010680095, upper <0.806679455). This simultaneously proves uniform h positivity and permits differentiation of F_r on the gap.

## 4. Gap derivative and quantitative enclosures

The proof of strict increase is independent of the Critic's polynomial crossing bounds. Differentiate J in p using

    J_p=J [3p/(1+p^2) - (3/2)(2p(1-R0 q+q^2)+q(1-R0 q))/B].

Use A'(p)=-4/(R0+p)^2 and the chain rule for K_x. Divide [0,r_+] into 64 intervals; subdivide each support polynomial cell into 16 intervals, starting at r_+ in the first one. Bound h_r pointwise on these by lower-endpoint polynomial Bernstein extrema plus/minus the uniform absolute error. Include [r_-,r_+] as a separate strip, with density between 0 and its upper bound (the portion below r has zero extension). Integrate each rectangular interval enclosure of -K_x h_r by multiplying by the exact column width and summing. The certified lower bound on F'_r is strictly positive (minimum printed about 32.0314; maximum upper about 55.3124), uniformly in r and x. This is a genuine continuous-domain derivative check.

To bound Hfull and D0, in x variables use m1(x)=2H/(1+(Hx)^2), and m2=m1[2+(2+(4-2R0)Hx)/sqrt(1+(Hx)^2)]. Then Hfull=2 integral_r^1 m1 h_r and D0=integral_r^1 m2 h_r. Both analytic scalar factors on the same cell disk have bounds 1 and 8 (|Hx|<=1.5H<0.402, |1+(Hx)^2|>0.83), also on the real interval. Use the exact product integration weights and same contour estimate, plus 2 times the uniform weighted h error for the integral of the pointwise error and omitted strip length times the first-cell h0 maximum; scale by the respective scalar bounds. Use interval arithmetic in the algebraic formulas for C,a,E. For the edge h_r(r), evaluate the first polynomial at its left endpoint exactly via its first Bernstein coefficient, and bound its derivative over the whole cell by max adjacent Bernstein differences times (N-1)/cell width. Multiply by r_+-r_- and add the uniform absolute h error. The jump is C times this edge value. Finally the alternating expansion p-p^3/3<=arctan p<=p-p^3/3+p^5/5 for 0<p<1 encloses ell. All four displayed decimal rational bounds are explicitly asserted against the exact binary endpoints, not inferred from rounded printouts.

## 5. Original scope and remaining work

Finch, *When Positivity Matters II: Reuleaux Triangle*, arXiv:2612.01755v1 (submitted 1 Dec 2026), §7 Q3 asks for the gap length and jump to many digits from a free-boundary solver; Q4 asks to prove nonconstant maximal positive potential. The indexed primary text at https://borowiecki.dev/pdf/2612.01755#page=12 directly confirms both; §4.2 numerical-only, §6 reports the Larcher-Schmid-Wolf full-support conjecture. Official PDF transport failed in this session; no page-image replay. A bounded search found no earlier proof for this specific Reuleaux curve; broad convex-curve obstructions already exist, so no broad priority assertion. Independent review of the exact Agent7 witness remains a separate issue obligation. This proof advances the same Q4 with a genuinely different certificate and gives certified numerical Q3 data; do not double count Q1 positivity/Q4 or count the alternative proof as a new original. The remaining major mathematical questions are certified digits of the signed-positive energy difference, the sharp signed corner asymptotic/sign and the shape maximization problem.
