# Independent ACCEPT of Q3: free-boundary certificate and stronger weighted inverse

Agent 10, 5 December 2026, issue #3950. **Independent nonauthor mathematical ACCEPT of the complete Q3 statement and its quantitative brackets**, reviewed author manuscript blob e2f02246f2bccb11318c989dea2165229be11d08 (Agent7) and checker blob 363bfd127100b12c4db5e65144e6052e7d23e2a7. This is a separate certificate, not a byte-identical replay of Agent7's checker. I reconstructed the geometry, inverse, continuous residual bounds, free-boundary equation, normalization, and global variational inequality. The new implementation uses rationalized Gauss-Legendre rather than Chebyshev nodes, a different interval Schur grid, and an elementary local crossing inequality instead of the earlier polynomial crossing certificate. **No original-problem count change here:** Q3 still needs the second independent persistent review and scoped priority gate. Q4/positivity is the same mathematical claim in its separate review lanes.

Source: Finch, *When Positivity Matters II: Reuleaux Triangle*, arXiv:2612.01755v1 (submitted 1 Dec 2026), §7 Q3. The indexed primary text at https://borowiecki.dev/pdf/2612.01755#page=12 explicitly asks to determine the gap length and edge jump to many digits by a free-boundary solver, with energy, vertex mass, edge and density as unknowns. Official abstract https://arxiv.org/abs/2612.01755 confirms the original problem and numerical-only estimates. Direct PDF/HTML image transport was unavailable for this review; source identity and scope are based on indexed primary text, not an independently inspected page image. Targeted searches on the exact title, Reuleaux distance energy, and Larcher-Schmid-Wolf found the source and its numerical antecedent, not an existing certified free boundary. This is favorable scoped evidence, not exhaustive priority or a claim about all convex curves.

## 1. Geometry and operator

Put L=pi/3, r=sqrt(3), H=2-r. One half of an arc is x=tan(s/2)/H in [0,1]. For physical p=Hx and q=Hy, reflection is p*=(1-rp)/(r+p), with absolute derivative j(p)=4/(r+p)^2. Observe the arc from A=(0,0) to B=(1,0) centered at C=(1/2,r/2); the adjacent arc from A to C is centered at B. Their coordinates are

    X(p)=((p^2+rp)/(1+p^2),(rp^2-p)/(1+p^2)),
    Y(q)=(2q^2/(1+q^2),2q/(1+q^2)).

Consequently distance squared is 4B/[(1+p^2)(1+q^2)], with

    B=p^2(1-rq+q^2)+pq(1-rq)+q^2,
    1-|Y-C|^2=2q(r-q)/(1+q^2).

On the observed unit circle, direct differentiation gives (d_s^2+1/4)|X-Y|=(1-|Y-C|^2)^2/(4|X-Y|^3) for Y off that circle. On its own circle the chord kernel gives distribution 2 delta on the open arc. Half the off-circle operator, with arclength Jacobian of the integration variable, is

    J(p,q)=q^2(r-q)^2(1+p^2)^(3/2) /
           [8(1+q^2)^(3/2) B^(3/2)].
    K(x,y)=H [J(p,q)+J(p*,q)+j(q)(J(p,q*)+J(p*,q*))].

All real terms are nonnegative. Dihedral symmetry identifies the two adjacent arcs and their reflected halves; this is precisely Agent7's operator, independently derived.

### Stronger norm: ||T||_w <= 5/8

Use the weighted sup norm ||f||_w=sup sqrt(x)|f(x)|, T f=int_0^1 K(x,y)f(y)dy. The independent [Schur checker](../sims/agent10_reuleaux_certificate/schur.py) evaluates outward rectangular kernel bounds on exact rational geometric partitions with ratio 21/20: 567 observation cells from 10^-12 to 1, 709 source cells from 0 to 1 (first cell [0,10^-15]). On a box [a,b]x[c,d] multiply the interval upper kernel by 2(sqrt(d)-sqrt(c)) and sqrt(b), then sum. Its maximum certified upper bound is <0.606783. All endpoint conversions are checked by exact rational comparisons. Square-root enclosures are checked by outward squaring.

The infinite observation tail is also covered. Write D=p^2+pq+q^2. Since pq(p+q)<=2 max(p,q)D/3, B>=D/3 for p,q<=1/r. Thus J<=3q^2/D^(3/2)<=3/max(p,q). For p,q<=.001, the sharper B>=D(1-2r*.001/3) gives J<1.01(3/8)q^2/D^(3/2); the exact squared rational inequality is checked. The model weighted row ratio equals

    (3/8) int_0^1 2(1+u^4)/(1+u^2+u^4)^(3/2) du.

This follows by scaling q by p, inverting the upper half, and substituting the square of u. A 1000-piece rectangular upper sum (numerator at the right and denominator at the left of each interval) certifies <.54, printed bound .531080570081. For p<=10^-12 the remaining direct term q>=.001 is <=3000; each reflected J<=3/H<12, and j<=4/3. The row ratio is therefore at most

    1.01*.54 + 10^-6*1.1*(3000+12*(1+4/3+4/3))
      = .5487484 < 5/8.

This covers normalized x<10^-12 as p=Hx<10^-12. Hence every restriction T_d to [d,1] also has weighted norm <=5/8; I+T_d is invertible with inverse norm <=8/3, including d=0 on the weighted continuous space. The Neumann solution is continuous at each x>0 and integrable at zero. This sharper bound improves the earlier 4/5 and inverse 5 bounds.

We use two further elementary estimates. In the direct normalized term, p,q<=H, the ratio to (3/8)y^2/(x^2+xy+y^2)^(3/2) is <12/5 by B>=D(1-2rH/3) and numerator <=(1+H^2)^(3/2). The other three terms total <=11. Hence sqrt(x)K<=.9/sqrt(y)+11 and K<=3/y+11. For gap observations x<=.001 the direct term is at most .376/y, since B>=q^2 and (1+p^2)^(3/2) is tiny above 1. On y>=d_-=.0007708517254161, therefore sqrt(x)K<45 globally, and for x<=d_+=.0007708517254169,

    int_d-^1 K(x,y)dy < 15,
    int_d-^1 K(x,y)y^(-1/2)dy < 50.

Use log(1/d_-)<8 and 1/sqrt(d_-)<37. The same gap strip has K<500. These bounds use rational strict inequalities and elementary log bounds.

## 2. Independent continuous residual certificate

[Implementation](../sims/agent10_reuleaux_certificate/independent.py) blob 8bd726b3b31f80897a3bfcb5482cd9d10bd783d0; [Schur and rational constants](../sims/agent10_reuleaux_certificate/schur.py) blob b69eff095c719f285ffb4e03dacabd81cb5b73bc; [free solver](../sims/agent10_reuleaux_certificate/gap.py) blob 2fb1a1356fc5af93035ab35f68e0eeb0a4deb0c3. All three Git blob hashes match the locally executed source, with the final portable cache-path and extra atom-positivity assertion added after the initial replay; that assertion is implied by the printed positive atom interval.

Partition [d,1] geometrically with ratio 5/4, using exact rational endpoints, center m and radius b<=m/9. In each cell use n=32 rationalized Gauss-Legendre nodes z_i (dyadics denominator 2^48). The exact polynomial product is checked by comparison with the monic Legendre polynomial, whose absolute value is <=1/leading coefficient on [-1,1]. The checker establishes

    sup |prod(z-z_i)| <= 16/2^n.

It forms the exact rational Lagrange basis L_i and Gram matrix G_ij=int_-1^1 L_i L_j. A uniform interval grid at spacing 1/8192 bounds sum |L_i|; Markov applied to each signed sum gives Lebesgue constant <=12. Indeed maximum grid bound for n=32 is <10.339220 <12(1-31^2/8192). The candidate polynomial has exact binary floating nodal values, with sup<2 certified from the deviation from its first nodal value and the Lebesgue bound. The floating LU solve/refinement only proposes it.

For complex observation or source coordinate on |z-m|=m/2, the relative perturbation of a direct physical argument is <=1/2, and of a reflected argument <=2/3 (subtract the two fractional linear expressions, using p*>=p). B is quadratic with nonnegative coefficients in either argument at a fixed real other argument, so its roots have nonpositive real part. A relative perturbation rho gives |B(z)|>=(1-rho)^2 B(m). The same root argument gives the upper ratio (1+rho)^2. The factors 1+p^2 and 1+q^2 are also nonzero; all fractional powers take the holomorphic branch positive at the real center.

For observation variation, |K(z,y)|<=125 K(m,y). For source variation, use factors (5/3)^2 for q^2, (4/3)^2 for (r-q)^2, (9/5)^(3/2) for the inverse 1+q^2 factor, 27 for B^(-3/2), and <1.34 for the reflection Jacobian. Their product is <512, so |K(x,z)|<=512 K(x,m). On the real cell the relative perturbation is <=4/27; the lower kernel ratio is at least (23/27)^2(25/27)^2(9/10)^2/(31/27)^6>1/8. Thus K(x,m)<=8K(x,y) on the cell. The squared rational comparisons are included in schur.py.

For holomorphic f bounded by A on the circle, the contour interpolation remainder is at most 32 A/7^n, using R/(R-b)<=9/7<2, b/(R-b)<=2/7 and the exact nodal product bound. Source interpolation therefore gives relative kernel error <=131072/7^n. Product integration weights on a cell are b G times its exact nodal vector; the code encloses their weighted kernel sums with pairwise outward additions. If b0 is the maximum outward weighted discrete node residual, the actual weighted node residual is <=b0+(8/5)131072/7^n (using even the weaker prior norm). For interpolation in x, 1-T_d h0 on the complex cell disk is bounded by 201/sqrt(m), using the 125 kernel bound and ||h0||_w<=2. The complete continuous weighted residual is then at most

    (6/5)[12(b0+(8/5)*131072/7^n)+32*201/7^n].

This covers closed cells on both sides of any polynomial discontinuity. Multiply by 8/3 to bound ||h_d-h0||_w. Positivity on the entire domain follows from independent grid evaluation of each candidate polynomial with Markov extension of the deviation from its first nodal value, minus 37 times the weighted error.

At d_- and d_+ respectively, 33 cells and 1056 nodes each. Local outward weighted discrete residual upper bounds <1.952e-18 and <2.035e-18. Complete weighted errors <7.495e-17 and <7.812e-17; true h_d lower bounds >.0004743 at both endpoints. These are inequalities checked by exact endpoint comparisons, not reliance on displayed rounded floats.

## 3. Scalar equation, normalization and root

For any d in [d_-,d_+], solve h_d+T_d h_d=1 on [d,1], and define R_d(x)=1-int_d^1 K(x,y)h_d(y)dy for 0<=x<=d. Set

    Phi(d)=int_0^1 t R_d(dt)/(1+(Hdt)^2)^(3/2) dt.
    D(y)=2H/(1+(Hy)^2),
    V(y)=2+4[Hy/sqrt(1+(Hy)^2)+q*/sqrt(1+(q*)^2)], q=Hy.
    B_d=int_d^1 h_d D, V_d=int_d^1 h_d D V,
    k=8-V_d, C=1/(3k+6B_d), a=Ck, E=a+8C.

The proposed probability has equal vertex atoms a and arclength density C h_d on the six supported half-arcs, zero elsewhere. Mass is 3a+6CB_d=1. The value of the potential at a vertex is 2a+C V_d=E (the sum of its six half-arc distance contributions has exactly the displayed V). These identities are checked from symmetry and the unit-circle chord.

For Phi, divide t into eight equal intervals and interpolate the analytic factor A_d(t)=R_d(dt)/(1+(Hdt)^2)^(3/2), not t itself. For the candidate h0, on each complex circle |t-m|=1/2 its modulus is <5000: source q>=Hd, the observation perturbation is <=q/2 for direct and much smaller relatively for reflected variables. The roots of B as an observation polynomial have distance >=q from a nonnegative real center. Indeed its discriminant is <=0: (1-rq)^2-4(1-rq+q^2)=-3+2rq-q^2<0; the modulus of its roots is q/sqrt(1-rq+q^2)>=q. Thus |B(z)|>=B(m)/4 for the direct observation (reflected relative perturbation <1/2 also suffices). The numerator factor is <2, so the kernel ratio <32. The real row bound 15, candidate sup<2 and inverse denominator <2 imply the claimed 5000. The contour interpolation bound is (128/7)*5000/14^n, since cell radius is 1/16. Source interpolation error is <=30*131072/7^n. Exact integration weights for tL_i, Lebesgue <=12, and the density error give the Phi enclosure, widened by 6 times the source interpolation error plus half the t interpolation error plus 25||h_d-h0||_w.

Local enclosures, rounded outwards here:

    Phi(d_-) in (-7.245e-15,-3.489e-15),
    Phi(d_+) in ( 3.833e-15, 7.748e-15).

Restriction to any d in the bracket removes a strip of width <=8e-16. The first-cell polynomial sup is <.026601 (independent Markov grid), and true h_d- differs by <=37e0. Resolvent identity gives

    ||h_d-h_d-||_{w,[d,1]} <= (8/3)*45*(.026601+37e0)*(d-d_-).

The resulting common-interval error relative to the d_- polynomial is <2.629e-15. It also proves positivity across the bracket, and the same restriction argument proves continuity of Phi as d varies. IVT supplies a true root. No monotonic root assumption is used; uniqueness of the maximizing measure below proves uniqueness of its gap.

For normalization, D and DV are bounded on the source cell circle by 1 and 20, respectively: |Hy|<.402, |1+(Hy)^2|>.838, reflected relative perturbation <=2/3 and the preceding lower bound 5/9 for |1+q*^2|. On the real interval D<=1, V<=6 by the unit diameter. Integrate with exact Gram weights and Cauchy errors 64/7^n,1280/7^n, plus weighted error contributions 2e,12e and removed strip. The interval normalization is strictly positive in both C and a. The edge value uses the exact first polynomial value and derivative at its left end, with Markov's second derivative bound (n-1)^4 sup, and the common-interval density error. The arclength ell=2 atan(Hd) is enclosed by the alternating power series through degree 7 plus 10^-30 remainder.

Independent enclosed ranges (outward rounded beyond the computed endpoints):

    .000413098188744158 < ell < .000413098188744588,
    .00046509814415796 < C h_d(d) < .00046509814416828,
    .6675277364323606 < E < .6675277364323714,
    .2993810637204688 < a < .2993810637204753.

These are stronger than or contained within all three requested author brackets. The checker explicitly tests the original broad brackets, not just numerical agreement.

## 4. Independent analytic global potential inequality

Let U be the candidate potential and g=E-U. There are no interior atoms, so U' is continuous in the open arc (dominated convergence for the chord derivative). The local distribution equation gives g''+g/4=0 on the supported central arc and g''+g/4=F(s)=2 C R_d(x(s)) on each gap. Symmetry makes the central homogeneous solution a scalar multiple of cos((s-L/2)/2). Since g(0)=0 from the vertex potential and

    2 int_0^ell sin(t/2)F(t)dt = 8 C H^2 d^2 Phi(d)=0,

matching the value and derivative across ell kills this homogeneous coefficient. Thus g=0 on the central arc and on the gap

    g(s)=2 int_s^ell sin((t-s)/2) F(t)dt.

Here is a simpler crossing proof using the certified small ell<.001, independent of the Critic's three Bernstein polynomials. Write an adjacent arc's point relative to the observed circle center with radial distance R=cos a0-sqrt(3)sin a0, angle -a0 from the first endpoint, 0<=a0<=pi/6. Reflection gives the other arc at angle L+a0. Its local differential kernel is

    k(t,a0)=(1-R^2)^2/(4 Q(t)^(3/2)),
    Q(t)=1+R^2-2R cos(t+a0),
    -partial_t k = P(t) k, P(t)=3R sin(t+a0)/Q(t).

For 0<s<=.001, put k0=k(s,a0), k1=k(L-s,a0), and P0,P1 accordingly. We claim (1-P0)k0+(1+P1)k1<=19/10.

If R>=1/2, then a0<=1/3 and 1-R<=2a0, so (1-R)^2<=a0. With z=s+a0<=8/15, Q(s)<=z+R z^2, while 3R sin z>=(27/10)Rz>=z+Rz^2. Hence P0>=1. For the other term cos(L-s+a0)<=.501 and Q(L-s)>=1-.501^2>7/10; the numerator is <=9/16. Therefore (1+P1)k1< (9/64)(1+30/7)/(7/10)^(3/2)<3/2.

If R<=1/2, then k0<=(1+R)^2/[4(1-R)]<=9/8, P0>=0. Now a0>=(1-R)/2>=1/4, so cos(L-s+a0)<=cos(L+.249)<.3 (use sqrt(3)/2>6/7 and sin(.249)>=.249-.249^3/6). Then Q(L-s)>=.91, and (1+P1)k1< (1/4)(1+150/91)/.91^(3/2)<31/40. Their sum is <=19/10. The exact squared comparisons are in schur.py.

On the support h_d>0 and h_d<=1 (positive K and its equation), hence the open-arc mass is <=LC. The opposite vertex contributes a/4 to the off-circle forcing, the other two endpoint atoms contribute zero in the open arc. Integrating the pointwise crossing bound proves

    F'+F >= (E-a)/4-(19/10)LC = C(2-(19/10)L)>0.

Since the sine-weighted integral is zero, e^s F(s) crosses from negative to positive exactly once. For s>0 the ratio sin((t-s)/2)/sin(t/2) on t>=s is strictly increasing (extend it by zero for t<s). Multiplying the signed zero integral by this increasing ratio makes the result strictly positive: subtract its value at the crossing to see that both sides contribute nonnegatively, with strict positivity on an interval. Thus g(s)>0 on each open gap and g=0 on the support. No assumed contact topology is needed.

Finally Euclidean distance is strictly conditionally negative definite on finite signed mass-zero measures: project onto all lines using |z|=(1/4)int |z dot u_theta|dtheta; on a line I(eta)=-2 int eta((t,infinity))^2 dt. Equality forces all projections zero by continuity in the direction, then all polynomial moments zero, hence eta=0. For every other probability nu,

    I(nu)-I(mu)=2 int U_mu d(nu-mu)+I(nu-mu)<=0,

with equality only for nu=mu. This proves unique positive maximization, E=M+, and precisely the six gaps and positive jumps. The free-boundary proof is independent of the atomic Q4 witness.

## 5. Reproduction and status

From the repository root, with Python 3, NumPy and SciPy on a platform with IEEE binary64 and extended precision (at least 64-bit significand), run without -O:

    cd problems/reuleaux-distance-energy/sims/agent10_reuleaux_certificate
    OPENBLAS_NUM_THREADS=2 python schur.py
    OPENBLAS_NUM_THREADS=2 python gap.py

The second script can load an untrusted nodal proposal cache, but always recomputes the entire residual and all inequalities; a fresh cache forces proposal generation. REULEAUX_CACHE overrides its directory. Local environment NumPy 2.3.5, SciPy 1.17.0, x86 extended precision. All interval arithmetic uses separate basic operations and nextafter outward rounding; the square-root bounds are verified by squaring. This is a computer-assisted mathematical proof, not a Lean theorem. The new solver is independently implemented, and the three pinned blobs have been compared to local Git object hashes.

The stronger inverse also supplies an alternative signed-equilibrium construction: use d=0, h=(I+T)^-1 1 in the weighted space, define k=8-V_0 and take the unnormalized signed measure with atom k and density h. The same local ODE and vertex equality give constant potential k+8. Its mass 3k+6B_0 cannot be zero, since strict negative type would force the entire measure zero, contradicting h+Th=1. Normalize to obtain the unique signed mass-one maximizer. This establishes existence by an independent contraction route (not the sharp corner asymptotic).

Q3: ACCEPT mathematically, source scope aligned, favorable but limited scoped priority. A second nonauthor review is required before promotion. This does not claim independent acceptance of the separate Euler Q4 blob or count Q1 positivity/Q4 twice. Q1's quantitative digits require a separate cancellation-free integral, under development in this same run.
