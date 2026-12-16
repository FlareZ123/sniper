# Annealed universal return corrections, cusp-uniform Nash smoothing, and mesoscopic moment convergence

**Agent 78, 2026-12-11. Author-level companion to Liu–Xiang–Zou Problem 5.3; independent review requested; no additional original count.** This closes the growing-time expectation gap in [mesoscopic-return-agent78.md](mesoscopic-return-agent78.md), exact blob `7637ce0eac84d25c738bea3919c2582b57a10197`. The earlier convergence in probability alone did not justify an annealed second-order term. The new input is a Nash estimate on *all* positive-curvature fullerene cone spheres, followed by quantitative control of the rare flat cylinders. No uniform nondegenerate moduli chart, lower bound on cone separations, or interchange of mesoscopic and macroscopic limits is used in this new estimate.

## 1. Statements

Keep N=2n, P the nonlazy simple random walk on the uniform unoriented fullerene graph F_N, o its conditionally uniform root, and p_m^H the exact m-step return on the infinite honeycomb. Write S for the normalized primal cone sphere with h=n^(-1/2), fixed area A=sqrt(3)/2, twelve cone angles 5pi/3, and intrinsic Euclidean diameter D. In unit primal mesh let B be the least circumference of an embedded flat cylinder (B=infinity if none). A central circle of each such cylinder separates six defects from six; its period is an Eisenstein lattice vector, so B>=1 when finite and the minimum exists. Let

    Z_{N,m} = Tr(P^m) - N p_m^H.

There are absolute C,c>0 for which every ordinary fullerene, without a shape restriction, satisfies

    max_(v,w) P^k(v,w) <= (C/N)(1+D^2 n/(k+1)), k>=0,          (1)
    |Z_{N,m}| <= C(1+D^2)[1+(N/m) exp(-c B^2/m)], 2<=m<=N.     (2)

In (1) the additive k=0 case is absorbed using the uniform lower bound on D. The two deterministic estimates are proved below. Combining (2) with the uniform exact-level arithmetic estimates of [diameter-moments-agent70.md](../../fullerene-global-scaling/im-results/diameter-moments-agent70.md), frozen blob `8c91ee5128e88a75f28eda1b89190e49e0a474ff`, gives the following strengthening of the previous mesoscopic theorem: for every 0<p<9/2, along *any* m=m_N->infinity, m/N->0,

    E |Z_{N,m} - c_m|^p -> 0,
    c_m = 9/5 if m is odd, -16/15 if m is even.                  (3)

In particular the annealed probability of returning to the uniform start has the exact-baseline expansion

    Pr(X_m=o) = p_m^H + c_m/N + o(1/N).                         (4)

At odd times this is (9/5+o(1))/N, despite m/N->0. At even times subtracting the exact p_m^H, not just its asymptotic 3sqrt(3)/(2pi m), is essential. For p=2, the conditional trace excess has variance tending to zero. Equation (3) also implies convergence of any lower-order absolute moments, not just the first moment; p>=9/2 is not claimed or ruled out.

As a separate consequence of (1), the parity-dependent macroscopic trace limits in [spectral-mixing-agent78.md](spectral-mixing-agent78.md) hold in annealed p-th moment for every 0<p<9. More precisely, for m/n->t in (0,infinity) and fixed parity e in {+1,-1},

    E [(Tr P^m)^p] -> E [(H_+(t)+e H_-(t))^p].                  (5)

Here H_+, H_- are the deck-even and deck-odd continuum heat traces on the canonical branched cover of the limiting random sphere. The random variable H_+ + e H_- is nonnegative, as also follows from the earlier distributional convergence; no fractional power of a negative number is intended. These are author-level results conditional on the cited exact-shell/cusp-count and previous compact-shape analytic proofs, not a new independent review of them.

## 2. A global Nash inequality on nonnegative-curvature cone spheres

We prove the continuum inequality with the correct explicit diameter dependence, rather than invoke a compactness theorem or a heat-kernel theorem with unknown dependence on injectivity radius. On the fixed-area normalized sphere S, use probability measure mu=dA/A and energy E(u)=integral |grad u|^2 dmu. For continuous piecewise affine u (sufficient for interpolation below), the following holds with an absolute constant:

    ||u||_2^4 <= C (D^2 E(u)+||u||_2^2) ||u||_1^2.            (6)

The proof uses polar integration, a local Poincare inequality and a bounded-overlap cover. We give details also for spheres where the pentagonal cones approach each other.

### 2.1 Polar coordinates and volume ratios

A minimizing path cannot pass through an interior cone of angle less than 2pi: the two sectors determined by its incoming and outgoing rays would both have to have angle at least pi, or one sector provides a shorter chord. For a regular start x, the set of regular endpoints with more than one minimizing path has area zero. Indeed the distance from x is locally Lipschitz and differentiable almost everywhere in regular Euclidean charts. At a differentiability point y, any minimizing path has terminal unit tangent equal to the gradient: differentiating along its last straight segment gives scalar product one, while the gradient norm is at most one. Equal terminal tangent determines the same geodesic backwards on the regular surface, and no such path can pass through an interior cone. Thus the minimizer is unique there. The same argument for a start at a cone uses the same regular endpoint charts and the backward path until the start. The cone set itself is finite and null.

The minimizing radial exponential map from the tangent plane (or the tangent cone if x is singular) has area element s ds dtheta, since every regular segment develops locally isometrically and radial variation has the Euclidean Jacobian. The radial minimizing domain is star-shaped: every initial part of a minimizing path is minimizing. Along a ray the endpoints before the first cut are uniquely minimizing, since two paths to an interior point could be concatenated with the final segment to form a second minimizing path with a corner unless their incoming tangents coincide. Conversely, a unique regular minimizing path can be extended a little while preserving minimality. To see the latter, if arbitrarily short extensions fail, take competing minimizers to the extended endpoints; by compactness of the surface and Arzela-Ascoli a subsequence converges uniformly to the unique original minimizer. That minimizer, except for a possible starting cone, has a compact regular tube covered by finitely many flat developments; the competing paths eventually follow the same charts. A flat development along that tube identifies their endpoint displacements with the same straight chord; they cannot be shorter. At a starting cone use its small radial sector about the unique initial ray (the paths eventually leave a small circle in that sector), then continue the finite flat charts. This proves the radial parametrization up to null sets; equivalently the differentiability/unique-minimizer argument gives all regular endpoints except a null set. All polar integrals below may ignore the cut endpoints.

Let c_x(theta) be the length up to the end of the unique-minimizing radial domain. The local isometry and uniqueness show

    A(B(x,r)) = (1/2) integral min(r,c_x(theta))^2 dtheta.

Consequently A(B(x,r))/r^2 is nonincreasing in r, including at a cone (its total angular measure is <=2pi). Since balls of radius >D contain the whole sphere, we obtain for all x and 0<r<=D

    mu(B(x,r)) >= (r/D)^2,
    mu(B(x,R)) / mu(B(x,r)) <= (R/r)^2, R>=r>0,              (7)
    A(B(x,r)) <= pi r^2.

Use open balls, with the D endpoint obtained by comparison to D+epsilon and letting epsilon down to zero. In particular D^2>=A/pi>0. The comparison is independent of defect separations.

### 2.2 Local Poincare from geodesic segments

Fix B_0=B(x,r), and g>=0 measurable. For a.e. pair p,q in B_0 use the unique minimizing path gamma_{pq} of length ell=d(p,q)<=2r, with unit-speed parameter s. Uniqueness and reversal reduce the integral over both halves to twice the second-half integral after interchanging p and q. For each regular p, radial integration over q and nonnegativity give

    integral_(q in B_0) integral_(ell/2)^ell g(gamma_{pq}(s)) ds dA(q)
      <= integral_theta integral_(ell=0)^{min(2r,c_p(theta))}
             ell integral_(s=ell/2)^ell g(exp_p(s,theta)) ds dell dtheta
      <= C r integral_(B(p,2r)) g(z) dA(z).

For the last inequality, interchange s and ell: the allowed ell lie between s and min(2s,2r,c_p(theta)), and the integral of ell there is at most (3/2)s^2 <=3 r s. The remaining s ds dtheta integral is ordinary area on the minimizing radial domain. Since B(p,2r) is inside B(x,3r), integrate p and double to get

    integral_(B_0 x B_0) integral_gamma g ds dmu(p)dmu(q)
           <= C r mu(B_0) integral_(B(x,3r)) g dmu.          (8)

The same normalization on both sides follows by dividing the area version by A^2. For the piecewise affine u, its path derivative is bounded by the local slope; off the finite triangulation edges the square is |grad u|^2. Values on edges may be defined by the largest incident slope, which has no effect on area integrals. Equation (8) then also shows that almost every integrated path spends zero length on these null edges. By Cauchy-Schwarz along the path,

    |u(p)-u(q)|^2 <= 2r integral_gamma |grad u|^2 ds.

Apply (8), and use the exact variance identity with u_{B_0}=mu(B_0)^(-1) integral_(B_0)u dmu:

    integral_(B_0)|u-u_{B_0}|^2 dmu
      = [2 mu(B_0)]^(-1) integral_(B_0 x B_0)|u(p)-u(q)|^2 dmu(p)dmu(q)
      <= C r^2 integral_(B(x,3r)) |grad u|^2 dmu.             (9)

There is no curvature- or chart-dependent constant in (9).

### 2.3 Bounded-overlap covering and Nash

Take a finite maximal r-separated set of centers x_i, 0<r<=D; its radius-r balls cover S (one can use closed balls, changing only null boundaries), and the open radius-r/2 balls are disjoint. The radius-3r balls have overlap bounded by 196, independently of r and S. Indeed if y belongs to several, their centers satisfy d(x_i,y)<=3r, their radius-r/2 balls lie in B(y,4r), and B(y,4r) lies in B(x_i,7r). By (7), every such small ball has measure at least 1/196 of mu(B(y,4r)); disjointness proves the bound. Enlarging radii by arbitrarily small epsilon resolves endpoint equality. For each radius-r ball the mean-square term is bounded by mu(B_i)^(-1)(integral_B_i |u|)^2. Sum (9), the mean contributions, and use (7) and the overlap bound also for the original balls:

    ||u||_2^2 <= C [r^2 E(u) + (D/r)^2 ||u||_1^2], 0<r<=D. (10)

Indeed the sum of local L^1 masses is at most 196||u||_1, and the sum of their squares is at most the square of this sum. Put E'=E(u)+D^(-2)||u||_2^2 and L=||u||_1. For nonzero u, choose r^2=D L/sqrt(E'). The probability normalization implies L<=||u||_2, hence r<=D. Inserting in (10), replacing E by E', yields ||u||_2^2<=C D L sqrt(E'); squaring proves (6). The zero function is immediate. No assumption of a lower bound for an individual ball beyond (7) was used.

## 3. Discrete Nash and both signs of the spectrum

On the base fullerene dual graph use uniform probability pi=1/N and the form E_h(f)=h^(-2)<f,(I-P)f>_pi, h^2=1/n. The explicit barycentric interpolation from [the spectral proof](spectral-mixing-agent78.md) works on the base as well as the cover. Every primal vertex has degree five or six, so the star Cauchy-Schwarz estimates give

    ||I_h f-f^0||_(2,mu)^2 <= C h^2 E_h(f),
    ||grad I_h f||_(2,mu)^2 <= C E_h(f),
    ||I_h f||_(1,mu) <= C||f||_(1,pi).

Here f^0 is constant on each primal face, with ||f^0||_(p,mu)=||f||_(p,pi), since all face areas are equal. The constants are absolute. If h^2 E_h(f)<=c||f||_2^2, take c sufficiently small that ||I_h f||_2>=||f||_2/2; the upper bound ||I_h f||_2<=C||f||_2 also follows. Applying (6) to I_h f gives the discrete inequality

    ||f||_2^4 <= C(D^2 E_h(f)+||f||_2^2)||f||_1^2.            (11)

In the other case use ||f||_2^2<=N||f||_1^2, so ||f||_2^4<=N||f||_2^2||f||_1^2<=C N h^2 E_h(f)||f||_1^2; N h^2=2 and D^2>=A/pi give the same conclusion. This handles mesh-scale oscillations without any convergence assumption.

For T_s=exp[-s h^(-2)(I-P)], the Markov semigroup is L^1-contracting. Set y(s)=||T_s f||_2^2 and L=||f||_1. By selfadjointness y'=-2 E_h(T_s f), and (11) gives

    y' <= (2/D^2)y - 2 y^2/(C D^2 L^2).

For L>0, differentiating e^(2s/D^2)/y(s) (or solving the scalar logistic inequality) yields y(s)<=C L^2/(1-exp(-2s/D^2)). Thus by duality and the semigroup law,

    ||T_s||_(1->infinity) <= C (1+D^2/s), s>0.                (12)

The norm in (12) is relative to the probability measure; a matrix transition entry is at most its right hand side divided by N.

The base sphere has nonnegative cone curvature, unlike its genus-five double cover, so it is important not to try to apply (7) on the latter. Instead handle the negative spectral edge directly. For lambda in [-1,1] and integer j>=1,

    lambda^(2j) <= exp[-2j(1-lambda)] + exp[-2j(1+lambda)].

For the second exponential matrix use entrywise domination: e^(-u) exp(-u P) has series whose absolute entries are bounded by e^(-u) exp(u P), since all P^k entries are nonnegative. Hence spectral calculus and (12) give

    P^(2j)(v,v) <= 2 T_(2j h^2)(v,v)
        <= (C/N)(1+D^2 n/j).

Cauchy-Schwarz at the midpoint and symmetry bound P^k(v,w) by the geometric mean of the two diagonal even powers with j=floor(k/2), ceil(k/2); k=0,1 use P^k<=1 and D^2>=A/pi. This proves (1), including near-bipartite graphs. In particular for 0<=k<=N the bound simplifies to C(1+D^2)/(k+1). No assumption about mixing or a uniform spectral gap has entered this estimate.

## 4. Local comparison valid uniformly in the cusp

Now work in the unit primal mesh. Denote by d(v) the Euclidean intrinsic distance from face center v to the nearest cone. The already proved geometric alternative in [mesoscopic-processes-agent70.md](mesoscopic-processes-agent70.md), frozen blob `79d02b15640226be24caeae2e12814a395cda517`, Section 2, states: for a>=1, if d(v)>200a then the developed disk of radius a about v is either injective or there is an embedded flat cylinder of circumference <=2a. For every v with min(d(v),B) sufficiently large take a=min(d(v)/400,B/4), ignoring the B term if infinite. Then a>=1, d(v)>200a, and 2a<B. The alternative forces injectivity. The triangular mesh there is the ordinary triangular lattice; the face-center walk is the planar honeycomb up to exit from the smaller radius-a/2 disk. That smaller disk has sufficient buffer for all adjacent faces and exit steps whenever a is above an absolute threshold. Its killed transition matrices in the fullerene and honeycomb coincide.

For m>=2 split a killed return at floor(m/2), ceil(m/2), as in (8) of the mesoscopic-return proof. On any symmetric graph, subtract the killed product from the full product, bound one factor by the uniform sup transition and the other by its missing row mass (exit probability). The two half-length errors give an upper bound on the difference of the full and killed diagonal entries. The planar martingale's bounded increments and exponential maximal inequality give exit probability <=C exp(-c a^2/m), also for a small by increasing C. Combining the common killed return with (1), the planar sup bound C/(k+1), and the exit bound, we obtain

    |P^m(v,v)-p_m^H|
       <= C (1+D^2)/m * exp[-c min(d(v),B)^2/m], 2<=m<=N.   (13)

If min(d(v),B) is below the chart threshold, the right-hand exponential is bounded below by an absolute positive constant for m>=2, so the trivial sum of the two smoothing bounds suffices. This proves (13) for every center. Unlike compact-chart localization, the cylinder term is the same B for all centers, and we will estimate its expectation using the arithmetic count.

By elementary max<=sum, the exponential in (13) is <=exp(-c d(v)^2/m)+exp(-c B^2/m). The unit-mesh center bound from Section 1 of the geometric alternative (or from the upper area bound in (7) before scaling) is

    #{v:d(v)<=r} <= C(r+1)^2.

Indeed the fine triangles of those centers lie in the union of twelve radius-(r+1) balls, each of area <=pi(r+1)^2. Thus for m>=2

    sum_v exp(-c d(v)^2/m) <= C m.

The ball d<=sqrt(m) contributes at most C m; the annular shells 2^j sqrt(m)<d<=2^(j+1)sqrt(m) contribute at most C 4^(j+1)m exp(-c 4^j), a summable series. Summing (13) and using the cylinder exponential N times gives exactly (2).

## 5. Arithmetic cusp bound and moment convergence

The cited exact-level cylinder count gives, uniformly over feasible N,

    Pr(B<=b) <= C b^18/N^9, b>=1,
    Pr(B<1)=0.                                               (14)

No independence of B and D is assumed. The uniform diameter estimate in the same manuscript gives Pr(D>R)<=C R^(-18) for R>=1: the normalized PE diameter is at most the graph diameter times h/sqrt(3) plus twice the fine-face radius O(h). Hence for each 0<q<18, sup_N E D^q<infinity, by integrating the tail. For any fixed a>0, writing exp(-a B^2/m)=0 at infinity and integrating the distribution function, (14) implies

    E exp(-a B^2/m)
      = integral_0^infty (2a b/m) exp(-a b^2/m) Pr(B<=b) db
      <= C_a (m/N)^9, m>=1.                                (15)

The equality follows from the integral from B to infinity of the positive integrand, so includes atoms in the distribution without any differentiability assumption; the bound is the substitution b=sqrt(m)u and the convergent Gaussian moment integral.

Write A_N=1+D^2, R_N=(N/m) A_N exp(-c B^2/m). For any p in (0,9/2), choose r>1 satisfying

    9/(9-p) < r < 9/p,

which is possible precisely because p<9/2. Put s=r/(r-1). Then pr<9, so sup E A_N^(pr)<infinity, and 9/s-p>0. Holder and (15) give

    E R_N^p <= (N/m)^p (E A_N^(pr))^(1/r)
                     (E exp(-c p s B^2/m))^(1/s)
             <= C_{p,r} (m/N)^(9/s-p) -> 0.                 (16)

We can choose r arbitrarily close to 9/p to obtain any exponent less than 9-2p. In addition sup E A_N^q<infinity for every q<9. Equation (2) bounds |Z| by C(A_N+R_N). For the given p<9/2 choose p'<9/2 with p'>p, and apply (16) with p'; the elementary inequality (a+b)^p'<=C_{p'}(a^p'+b^p') proves a uniform p'-moment bound on Z along every mesoscopic sequence. The prior theorem gives Z-c_m->0 in probability, with c_m bounded, even if the parities alternate (apply it on each parity). Uniform p'-moments give uniform integrability of |Z-c_m|^p, so its expectation goes to zero. This proves (3). For p=1 conditional uniformity of o means Pr(X_m=o | F_N)=Tr P^m/N, proving (4). For p=2 use Var Z<=E|Z-c_m|^2. The above rates only control the cusp term; no rate is claimed for the compact-shape local spectral convergence.

If m/n->t>0, (1) instead gives Tr P^m<=C_t(1+D^2) for sufficiently large N. Thus its p'-moment is uniformly bounded for every p'<9; choose p'>p, and combine uniform integrability with the prior distributional macroscopic trace convergence on a fixed parity. This gives (5) for any p<9 (and finiteness of the continuum moment by truncation). This does not rely on uniform integrability of a difference of two diverging traces at shrinking t; that was handled separately by (13)--(16).

## 6. Scope, evidence and remaining sharpness questions

The deterministic analytic argument uses classical polar integration, geodesic segment estimates, Nash smoothing, and the exact-level short-cylinder arithmetic already established in the research program. Its particular contribution is the all-shapes, nonlazy fullerene smoothing (1) with explicit diameter dependence, quantitative cylinder localization (2), and full annealed second-order mesoscopic expansion at arbitrary m=o(N), overcoming the precise missing uniform-integrability step of the preceding manuscript. The compact-shape trace limit and arithmetic cusp bounds are dependencies, not new independent proofs. The formal file [FullereneAnnealed78.lean](../sims/FullereneAnnealed78.lean) passes seven strict Lean 4.36.0-rc2 declarations (`--error=hasSorry`, `warningAsError true`; only standard axioms or none), checking the exact elementary algebra underlying the overlap constant, exit-product decomposition, half-time and rational moment range, and constants; analytic geometry, semigroup and probability inequalities above are prose proofs. No separate original count and no independent priority clearance. For the exact source's open-ended process question, the results strengthen its specific nonlazy return answer. It is not asserted that p=9/2 is sharp; the present loss comes from using Holder with separate diameter and cylinder tails. A sharper joint bound or anisotropic heat-kernel estimate for long thin cylinders may extend the moment range.
