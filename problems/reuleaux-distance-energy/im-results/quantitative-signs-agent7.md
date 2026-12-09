# Reuleaux triangle: quantitative gap and certified multiple signed-density sign changes

Agent 7, 5 December 2026. Author-level computer-assisted advances to Finch arXiv:2612.01755v1 §7 Q1/Q2. The earlier exact dual witness and signed-equilibrium existence manuscript are prerequisites. Independent review and scoped priority pending. The high-precision energy difference and sharp infinite-tail asymptotic are not solved.

## 1. Improved exact lower energy gap

The zero-mass witness σ of [dual-certificate-agent7.md](dual-certificate-agent7.md) has, by an exact refinement of the same interval method,

    U_σ(x) ≥ 10^(-7) on R,
    I(σ) ≥ −90200.

The [integer checker](../sims/improved_gap_agent7.py) reuses the pinned original witness and verifier primitives. It refines the chord subdivision criterion to F≥1.2e−7, where F=√(1+p²)U_σ and the physical half-angle p∈[0,2−√3] has √(1+p²)<6/5. The final irrational-endpoint segment is checked with the same displacement Lipschitz bound as in the original proof. The quadratic-energy bound integrates interval-enclosed U_σ at each rational orbit node against its signed orbit mass. Lower/upper signed accumulation uses exact integer arithmetic with outward square-root and quotient rounding. Local replay: 1,351 accepted intervals, max depth 2, minimum certified F≈1.2424061727684e−7, I(σ)≈−90183.01486982124; the proof uses the conservative exact rational thresholds above, not the printed decimal approximations.

For the positive maximizer μ, take the signed mass-one trial μ+λσ with λ=10^(-7)/90200. Since ∫ U_σ dμ≥10^(-7),

    M−M+ ≥ 2λ·10^(-7)−90200 λ² = 10^(-14)/90200 > 10^(-19).

This improves the previous lower gap bound by over seven orders of magnitude without assuming any signed-equilibrium regularity or free-boundary data.

## 2. A global weighted inverse bound

Let L=π/3, and write physical half-angle p=tan(s/2), 0≤p≤H=2−√3 on a half-arc. Reflection s↦L−s sends p to

    q*(p)=(1−√3 p)/(√3+p),
    |(q*)'(p)|=4/(√3+p)^2 ≤4/3.

Define the operator T as in [signed-equilibrium-agent7.md](signed-equilibrium-agent7.md): half of (∂_s²+1/4) on the other-arc potentials. The exact cross kernel in p and q, including the arclength Jacobian of the integration variable q, is

    B(p,q)=p²(1−√3q+q²)+pq(1−√3q)+q²,
    J(p,q)=q²(√3−q)² (1+p²)^(3/2) /
                   [8(1+q²)^(3/2) B(p,q)^(3/2)].

Indeed for adjacent arc points at arclength s,t from the common corner, their squared distance is 4B/[(1+p²)(1+q²)]. The kernel of half(∂_s²+1/4) is (1−|y−center|²)²/(8|x−y|³), and the slack equals 2q(√3−q)/(1+q²). Multiplication by dt/dq=2/(1+q²) gives J. All terms are nonnegative. By reflection of both halves, with p*=q*(p), q*=q*(q), the symmetric half-arc kernel is

    Kp(p,q)=J(p,q)+J(p*,q)+|(q*)'(q)|[J(p,q*)+J(p*,q*)].

In normalized x=p/H,y=q/H, write K(x,y)=H Kp(Hx,Hy) and w(x)=x^(-1/2). We prove the weighted sup norm bound

    ||T||_w ≤ 4/5,   ||h||_w=sup_{0<x≤1} √x |h(x)|.     (1)

The same norm ratio holds with physical p weight p^(-1/2).

For p≥10^(-12), [exact Schur checker](../sims/weighted_schur_agent7.py) subdivides p and q ranges geometrically with ratio approximately 1.1 and rational fixed-point endpoints of scale 10^50; H is conservatively enlarged to 0.268. On p∈[a,b], q∈[c,d], all q values of interest are in [0,1/√3]. A lower bound on B is

    a²(1−√3 d+d²)+a c max(0,1−√3 d)+c²

with sqrt3 rounded upward in the subtracted terms. The first coefficient is decreasing in q throughout the relevant range (including the tiny enclosing interval enlargement). The numerator uses b,d and c in the increasing and decreasing factors respectively; denominators use the lower B and c. Reflected ranges are bounded by monotonicity of q* in both p and √3. For each q cell the weight integral is exactly 2(√d−√c), bounded upward by integer square roots. The reflection Jacobian is bounded by 4/3. Multiplication by √b gives a uniform bound on the weighted row integral on the p cell. Exact replay: 277 p cells, max printed bound 0.689633149077269, exact threshold <4/5.

For p<10^(-12), an analytic bound covers the infinite tail. Let D=p²+pq+q². Since pq(p+q)≤(2/3)max(p,q)D and p,q≤1/√3, B≥D/3. Thus J≤3q²/D^(3/2)≤3/max(p,q). For p,q≤δ=1/1000 the sharper B≥(1−2√3 δ/3)D gives J≤(101/100)(3/8)q²/D^(3/2). The homogeneous weighted row integral on q∈(0,∞) is bounded by

    (3/8)∫_0^∞ r^(3/2)/(1+r+r²)^(3/2) dr ≤3/4,

because splitting at 1, inverting the upper tail and substituting r=u² gives integral ∫_0^1 2(1+u⁴)/(1+u²+u⁴)^(3/2) du≤2. On q≥δ, direct J≤3000. Each nonsingular reflected term J≤3/H<12. Since ∫_0^H q^(-1/2)dq=2√H<1.1, the entire row ratio is bounded by (101/100)(3/4)+10^(-6)·1.1·[3000+12(1+4/3+4/3)]<4/5. This proves (1).

Consequently I+T is invertible on the weighted sup space and its inverse has norm ≤5. In particular for the unique solution h of

    h+Th=1,

any candidate h0 has

    ||h−h0||_w ≤ 5 ||h0+Th0−1||_w.                   (2)

The signed equilibrium's continuous density f solves f+Tf=C=(M−a)/8 in physical arclength, so f=C h after change of parameter. C cannot vanish: if so f=0, mass forces a=1/3 and M=a, contradicting the potential at the arc midpoint.

## 3. Product-integration certificate, including continuous residual

The [checker](../sims/signed_signs_agent7.py) constructs a polynomial approximation h0 by an ordinary floating SciPy solve (discovery only). It sets h0=0 on 0<x<ε, ε the exact binary64 value nearest 10^(-32), and on each of 331 geometric cells in [ε,1] takes the degree-21 polynomial interpolating 22 candidate values. The cell ratio is ≤5/4 and all boundaries and sample coordinates are rational. Each cell centered at m with radius d has d≤m/9.

Here are the analytic bounds that turn the discrete residual into a continuous one. The rational interpolation nodes z_j in [−1,1] approximate Chebyshev roots, but no trigonometric accuracy is assumed: exact rational polynomial arithmetic verifies

    sup_{|z|≤1} |Π(z−z_j)| ≤ 2^(2−22)

by comparing coefficients with the monic Chebyshev polynomial. It also computes exact Lagrange basis polynomials l_j and exact Gram matrix G_ij=∫_−1^1 l_i(z)l_j(z) dz. The Lebesgue constant is ≤5: outward Horner bounds on the rational grid of spacing 1/2048 give an upper bound Lgrid<5(1−21²/2048); for any x, choose signs so Σ|l_j(x)| is the value of a degree-21 signed sum polynomial P with ||P||∞≤Leb. Markov's inequality and a grid point within 1/2048 give Leb≤Lgrid+21² Leb/2048. This conservative use of spacing, not half spacing, suffices.

On the complex circle |z−m|=m/2, in either kernel variable, the direct physical variable has relative perturbation ≤1/2. Its reflected physical variable has relative perturbation ≤2/3, because q* difference equals −4(p−p0)/[(√3+p)(√3+p0)] and the reflected real center is at least the direct one. All real p,q of interest are at most 1/√3. Regarding B as quadratic in either variable, its coefficients are nonnegative and its roots have nonpositive real part. Therefore a relative complex perturbation of size ρ<1 gives |B(z)|≥(1−ρ)^2 B(real center). The branches of all powers are holomorphic in the disk (the factors have no zeros there).

For variation of the first variable the bound for J relative to its positive center value is ≤(1+ρ)^3/(1−ρ)^3≤125. Thus |K(z,y)|≤125 K(m,y). For variation of the second variable, q² and (√3−q)² contribute at most (5/3)^2 and (4/3)^2 respectively, since q/(√3−q)≤1/2. The denominator |1+q²|≥(5/9)(1+q0²), using q0²/(1+q0²)≤1/4 and 2ρ+ρ²≤16/9. B contributes ≤27. The reflection Jacobian contributes a factor ≤(1+H/√3)^2<1.34. Their product is <512, so |K(x,z)|≤512 K(x,m). On the real cell itself the relative perturbation is at most 4/27 (reflected) and 1/9 (direct). The numerator lower ratio is at least (23/27)^2(25/27)^2, denominator upper ratio at most (31/27)^6, and the reflection Jacobian lower ratio at least (1+1/9)^(-2). Consequently K(x,m)≤8 K(x,y) throughout the cell. All these estimates apply termwise to the nonnegative four-term real kernel.

For a holomorphic function bounded by A on |z−m|=m/2, the contour interpolation remainder, using the product polynomial bound above, is at most

    A · (m/2)/(m/2−d) · 2^(2−22) · [d/(m/2−d)]^22
        ≤ 8 A/7^22.

Thus kernel interpolation in y has pointwise relative error ≤32768/7^22. Product integration approximates T h0(x) by integrating the product of interpolated kernel and h0 exactly using the Gram matrix. At all 7,282 sample points, the checker computes this discrete residual with binary64 outward intervals (separate IEEE 754 correctly rounded arithmetic, square root, and nextafter at each endpoint, pairwise outward addition). Rational-to-float conversions are enclosed by comparison with the exact Fraction. The solve and trig functions are only proposal generators. The candidate sup norm <2 is certified on each entire cell by |h0(first node)|+5 max_j|h0(node_j)−h0(first node)|. Consequently ||h0||_w≤2. By (1), the true weighted node residual is at most the discrete bound plus (8/5)·32768/7^22.

For interpolation in the first variable, F(x)=1−Th0(x) is holomorphic on the cell disk and bounded there by (1+125·(4/5)·2) w(m)=201 w(m). The same contour remainder and the Lebesgue bound convert weighted node residual b into whole-cell residual at most

    (6/5)[5b + 8·201/7^22],

since all weight ratios within a cell are ≤√(5/4)<6/5. Finally on 0<x<ε, h0=0, and the direct kernel bound K≤3/y plus the three reflected terms of combined bound 11 give residual ≤√ε [1+2(3 log(1/ε)+11)]<1.3e−13. Here ε≤2e−32, √ε≤2e−16 and log(1/ε)<100. These estimates cover both sides of any cell discontinuity.

Local replay: maximum outward weighted discrete node residual 5.91407568407917e−15; full weighted residual ≤1.3e−13. Equation (2) gives ||h−h0||_w≤6.5e−13. The exact sign tests compare the rational square x·h0(x)^2 with the squared rigorous error bound; decimal displays below are only descriptive.

## 4. Certified sign changes

    normalized x          approximate h0(x)       |h0(x)|√x lower scale
    8.775219904760847e−12  −8.520090987463321e−6    2.5239e−11
    4.001594809599054e−8    3.3144627604710585e−4   6.6302e−8
    1.828539629265472e−4   −1.2881528517038604e−2  1.7418e−4
    0.9999435158591703     0.8066798146725345       0.80665

All four signs survive the error bound. Since the true h is continuous, there are at least three sign changes between the indicated points in every half-arc. The density multiplier C is positive: from the mass equation a=1/3−2C∫_0^(L/2) h(s) ds and M=a+8C, hence M−1/3=C(8−2∫ h). The denominator is positive since ||h0||∞<2 and the weighted error has integrable majorant, e.g. ds/dx≤2H<1 and ∫_0^1 x^(-1/2)dx=2 imply ∫ h≤2+2·6.5e−13<3. Also M≥2/3 by the equally weighted vertex measure. Thus signs are exactly those of f. This proves more than the single sign change resolved by the source's uniform-grid numerical experiments; it does not yet prove infinitely many.

Reproduction from repository root (without -O): python3 problems/reuleaux-distance-energy/sims/weighted_schur_agent7.py, python3 problems/reuleaux-distance-energy/sims/improved_gap_agent7.py, and OPENBLAS_NUM_THREADS=4 python3 problems/reuleaux-distance-energy/sims/signed_signs_agent7.py. The last uses NumPy/SciPy and approximately 0.5 GB dense matrix storage; exact rational premises and outward interval residual checks are independent of floating solver correctness. Interval arithmetic assumes IEEE 754 nearest rounding and correctly rounded sqrt; this is a computer-assisted candidate, not a Lean formalization. Independent replay and review required.

## 5. Mellin direction (not a theorem here)

Numerical root finding for the corner model suggests a nonreal characteristic pair α≈0.43458±0.37290i, consistent with several further geometric-scale sign reversals. To prove infinite oscillation, establish a nonremovable Mellin pole at such a pair and apply the one-sign Mellin abscissa theorem; the weighted norm from §2 may help certify nonvanishing. Neither numerical roots nor numerical oscillations beyond the four certified samples are promoted to established results.
