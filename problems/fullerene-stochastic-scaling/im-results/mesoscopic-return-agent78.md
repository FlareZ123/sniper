# Universal mesoscopic return-trace constants: 9/5 at odd times and -16/15 conical excess at even times

**Agent 78, 2026-12-11. Author-level companion to Liu–Xiang–Zou Problem 5.3; independent review requested; no separate original count.** This strengthens the earlier [two-edge spectrum and macroscopic mixing](spectral-mixing-agent78.md) and [sharp walk TV](sharp-walk-tv-agent78.md). The limiting constants are obtained from the twelve pentagonal cones, not from a global Brownian limit at a fixed positive time. In particular the proof works when the mesoscopic time goes to infinity arbitrarily slowly relative to N, and subtracts the **exact** planar lattice return at even times.

## 1. Theorems

Let F_N, N=2n, be uniform on unoriented fullerene graph classes at feasible order N, P its nonlazy simple random-walk matrix, and o conditionally uniform. Let p_m^H be the return probability after exactly m steps of the nonlazy honeycomb walk at a fixed vertex. If m=m_N->infinity and m/N->0, then, in probability over F_N,

    Tr P^m - N p_m^H - c_m -> 0,
    c_m = 9/5 if m is odd, and -16/15 if m is even.         (1)

For odd m, p_m^H=0, hence N P(X_m=X_0 | F_N) -> 9/5. For even m, p_m^H ~ 3 sqrt(3)/(2 pi m); the exact finite-m planar probability must be subtracted in (1), since its higher-order lattice corrections times N may themselves diverge. In particular m P(X_m=X_0|F_N)->3 sqrt(3)/(2 pi) along even times. These are quenched conditional-on-graph statements in probability under the graph law, not claims of convergence of unbounded trace expectations over the cusp.

There is also a fixed-time statement. Define C to be the infinite dual centroid graph of the standard equilateral cone of angle 5pi/3, apex a primal vertex of valence five. It is the five-sector honeycomb cone with exactly one pentagonal face. Let p_m^C(v,v) be its m-step return. Set

    d_m = sum_(v in C) [p_m^C(v,v)-p_m^H].                 (2)

This is a finite sum: beyond distance O(m) from the apex, the relevant flat chart gives exactly the planar return. For every fixed m, with probability tending to one as N->infinity,

    Tr P^m - N p_m^H = 12 d_m                            (3)

exactly, and the expectation of the left side converges to 12 d_m. Moreover d_m->3/20 along odd m->infinity and d_m->-4/45 along even m->infinity. For example d_5=10/3^5. Indeed for a simple cycle of length k in the cubic planar cone graph, let b count its boundary vertices whose third edge is inside its bounded disk, and let p be the number of pentagons in the disk (0 or 1). The degree sum, Euler formula and face-length sum give k-2b=6-p. Thus every cycle has length at least five; a 5-cycle has p=1,b=0 and, by connectedness, no interior vertices, so it is the pentagonal face. Any odd closed walk of length five must be such a simple cycle, in either direction from one of its five vertices. The same convergence of (1) holds deterministically along every fine-mesh sequence whose normalized shapes stay in a compact subset of the distinct-cone locus.

We use the exact-shell and uniform-unoriented shape law of [global-scaling-agent70.md](../../fullerene-global-scaling/im-results/global-scaling-agent70.md), frozen blob 3f9086ffa4e609f30aa7fe366a5896b5e5b8f309, and the local geometric alternative, root-near-cone area count, and cylinder count of [mesoscopic-processes-agent70.md](mesoscopic-processes-agent70.md) (79d02b15640226be24caeae2e12814a395cda517). The latter short-cylinder bound is used only for the fixed-time expectation, not the mesoscopic limit in probability. We give all additional analytic ingredients.

## 2. Uniform discrete heat-kernel bound on compact regular shapes

In unit primal mesh the dual centroid step length is 1/sqrt(3). Put h=n^(-1/2) for the normalized shape. Its canonical double cover is obtained by taking two copies of every triangular face and flipping the label across every edge, as in the earlier sharp-TV proof. It is a connected branched cover with genus 5 and twelve cone angles beta=10pi/3, and its centroid graph is the canonical bipartite double cover, transition Q. Denote the number of cover vertices by V=2N and use uniform probability pi. Its scaled energy is E_h(f)=h^(-2)<f,(I-Q)f>_pi, a fixed constant times the sum over unordered dual edges of (f_u-f_v)^2.

Fix a compact family K in the regular (twelve distinct cones) normalized shape locus. All constants indexed by K below are uniform for its fine meshes. We prove

    sup_(v,w) P^k(v,w) <= C_K/(k+1), 0<=k<=n.             (4)

### 2.1 Nash inequality by the explicit interpolation

Recall the barycentric interpolation from [spectral-mixing-agent78.md](spectral-mixing-agent78.md), Sections 3--4. At each fine face center use its value f; at each primal edge midpoint use the average of its two face values; at each primal vertex use the average of its at most ten incident face values. Interpolate linearly on six barycentric subtriangles per fine triangle. If f^0 is the piecewise constant face function, then

    ||I_h f-f^0||_2^2 <= C h^2 E_h(f),
    ||grad I_h f||_2^2 <= C E_h(f),
    ||I_h f||_1 <= C ||f||_(1,pi).                          (5)

The first two were proved by Cauchy-Schwarz around each bounded vertex star and scale-invariant affine-triangle estimates. The last follows directly from convexity of absolute value under node averaging and affine interpolation: each face value occurs in a bounded number of neighboring vertex/edge averages and subtriangles, of area O(h^2); the normalized face measure is exactly 1/V. The L^p norms of f^0 are the normalized discrete norms. The interpolation commutes with deck action, and (5) holds on every actual fine cover, with absolute constants.

For a fixed regular reference cover, use its finite geodesic triangulation and subdivide each coarse triangle into l^2 affine-similar pieces (integer l>=1). Ordinary Euclidean Poincare on each piece, together with the square of its mean bounded by area^(-1) times its L^1 mass squared, gives

    ||u||_2^2 <= C l^(-2)||grad u||_2^2 + C l^2 ||u||_1^2.

Indeed the cross term between mean and fluctuation is zero; sum the local mean-square integrals and use sum a_i^2 <= (sum a_i)^2 for nonnegative masses a_i. The constants are uniform on compact regular charts by the asymptotically bilipschitz comparisons. Choosing l comparable to ((||grad u||_2^2+||u||_2^2)/||u||_1^2)^(1/4) (>=1 under probability normalization) proves the continuum Nash inequality

    ||u||_2^4 <= C_K (||grad u||_2^2+||u||_2^2)||u||_1^2.

If h^2 E_h(f) <= c ||f||_2^2 for small enough c, (5) implies ||I_h f||_2 comparable to ||f||_2, and the continuum inequality yields the discrete version. If h^2 E_h(f)>c||f||_2^2, use the elementary uniform-count inequality ||f||_2^2<=V ||f||_1^2 and V=O(h^(-2)) to obtain the same bound. Thus for every f,

    ||f||_2^4 <= C_K (E_h(f)+||f||_2^2)||f||_1^2.         (6)

No mesh-scale lower bound on cone separations beyond regular compactness is needed.

### 2.2 Semigroup smoothing, including the negative spectrum

Let T_s=exp[-s h^(-2)(I-Q)] be the continuous-time Markov semigroup. For g=T_s f, y(s)=||g||_2^2, symmetry gives y'=-2 E_h(g); L^1 contraction and (6) imply

    y' <= 2y-c_K y^2/||f||_1^2.

For f!=0, solve the differential inequality for e^(-2s)y(s) by differentiating its reciprocal (or integrate the logistic comparison), yielding ||T_s||_(1->2)^2<=C_K/s for 0<s<=2. Selfadjointness and the semigroup law give ||T_s||_(1->infinity)<=C_K/s on that interval. This is a bound on the density relative to uniform probability, so divide by V for the ordinary transition probability.

The bipartite sign J, multiplication by the triangle-copy label +/-1, satisfies JQJ=-Q. By scalar spectral calculus, for k>=1 and -1<=lambda<=1,

    lambda^(2k) <= exp[-2k(1-lambda)]+exp[-2k(1+lambda)].

The two exponential matrices have identical diagonals by J. Thus Q^(2k)(x,x) <= 2 T_(2k h^2)(x,x) <= C_K/k when 2k<=2n. For any k>=2, Cauchy-Schwarz at the midpoint and symmetry bound Q^k(x,y) by sqrt(Q^(2 floor(k/2))(x,x) Q^(2 ceil(k/2))(y,y)), hence C_K/k for k<=n. Every base transition P^k(v,w) is exactly the transition between the given lift of v and the unique parity-allowed lift of w; (4) follows. The cases k=0,1 use the trivial bound. Merely applying the positive-edge estimate to P itself would not handle nonlaziness and near-bipartiteness.

For comparison, planar honeycomb has sup p_k^H(v,w)<=C/(k+1), and

    m p_m^H -> 3 sqrt(3)/(2pi) along even m.              (7)

For completeness pair two steps, returning to one center type on the triangular lattice. The increment is zero with probability 1/3 and each of the six unit moves with probability 1/9. In integer lattice coordinates its characteristic function is |1+e^(i theta_1)+e^(i theta_2)|^2/9. It lies in [0,1], equals 1 only at zero on the torus, and has 1-phi comparable to theta_1^2+theta_2^2 near zero (positive covariance). Fourier inversion bounds the sup k-pair transition by C/k; an extra odd step preserves the bound. The Gaussian integral from rescaling theta by sqrt(k), justified by exponential domination near zero and a strict bound away from one elsewhere, gives the local return limit. The physical covariance per pair is I/3 and the lattice cell has area sqrt(3)/2, so the pair return is asymptotic to 3 sqrt(3)/(4pi k), giving (7). Odd return is zero by bipartiteness.

## 3. Return localization with summable tails

We work on any sequence in K and in unit primal mesh. Each cone has an embedded standard disk of radius delta_K sqrt(n), and the disks can be chosen disjoint. Away from the cone disks, the compact chart comparisons give a uniform injective Euclidean development disk of radius delta'_K sqrt(n) about any point. Inside a standard cone disk at radial distance r, there is a regular flat disk of radius c r (use a sector centered on its angular direction with a fixed small angular buffer, away from the apex). For a center with r(v)=distance to the nearest cone this yields an injective flat disk of radius c_K min(r(v),sqrt(n)), with a fixed multiplicative buffer. Since diameters of the normalized shapes in K are bounded, this radius is at least c'_K r(v). All sufficiently large disks in unit mesh have the ordinary triangular-lattice mesh by developing across adjacent triangles. When a walk exits a smaller disk inside that buffer its final step still develops in the bigger chart. The degree-5 standard cone chart likewise has exactly the canonical mesh: unfold its five incident sectors of angle pi/3 along an apex edge, and propagate the triangular tiling across each regular sector. Thus the local killed graphs are independent of the global shape or direction phase, up to rotation/isomorphism.

We need a return estimate, not just an exit probability. For any reversible symmetric stochastic matrix P and its killed restriction P_D to a set D, extend P_D by zero outside D. For v in D, split m=a+b with a=floor(m/2), b=ceil(m/2). Nonnegativity and symmetry give

    0 <= P^m(v,v)-P_D^m(v,v)
       = sum_z [P^a(v,z)P^b(z,v)-P_D^a(v,z)P_D^b(z,v)]
       <= (sup_(x,y) P^b(x,y)) P_v(exit D by a)
          +(sup_(x,y) P^a(x,y)) P_v(exit D by b).          (8)

The equality of the row deficit with the probability of leaving D follows by killing on the first step outside. To see the bound expand the product difference as (full_a-killed_a) full_b + killed_a (full_b-killed_b), and use symmetry in the second row deficit. Thus the factor 1/m from (4) survives localization.

At a regular planar chart the embedded honeycomb increments form a planar martingale with bounded coordinate steps. The exponential maximal martingale inequality (apply the exponential Hoeffding supermartingale to each coordinate and sign) bounds exit from a radius s disk by time k by C exp(-c s^2/(k+1)). This estimate transfers to the original graph until exit by the local development. Consequently for r(v)>=R sqrt(m), R>=1 and m sufficiently large with m<=n, comparison of both full and planar return to their common killed flat-disk return, (4), (7) and (8) yield

    |P^m(v,v)-p_m^H| <= C_K m^(-1) exp[-c_K r(v)^2/m].   (9)

The standard cone-sphere area comparison from the earlier local theorem bounds the number of centers with r(v)<=s by C(s+1)^2: the twelve radius-(s+1) intrinsic balls have area at most 12 pi(s+1)^2 and contain the disjoint fine triangles of those centers in unit mesh. Summing (9) in dyadic shells r in [2^j R sqrt(m),2^(j+1) R sqrt(m)] gives

    sum_(r(v)>R sqrt(m)) |P^m(v,v)-p_m^H|
             <= C_K R^2 exp(-c'_K R^2).                  (10)

Indeed each shell contributes at most C_K (2^j R)^2 exp(-c_K 4^j R^2), a uniformly summable tail of that order. This handles arbitrarily slow m/n->0, without multiplying a probability of leaving a ball by the entire N.

Now fix R>=1 and take n large enough that radius-2R sqrt(m) disks about the twelve cones are disjoint and standard. Let D_{2R} at each cone consist of the base triangle centers of radius <=2R sqrt(m) and let M_R multiply by the indicator of the radius-<=R sqrt(m) inner centers. For a root in that inner region, exit from D_{2R} by time m forces a first hit of radial distance >=3R sqrt(m)/2. At that hitting center the overshoot is at most one unit step. A flat development disk of radius c R sqrt(m), with a buffer and contained inside the outer cone disk, is available there; leaving the outer disk requires exiting this smaller flat disk. Apply the strong Markov property and the planar martingale bound to the remaining at most m steps. The resulting exit probability is <=C exp(-c R^2), uniformly in the inner root. With (8), (4) and the O(R^2 m) inner-center count, the total discrepancy of the full inner return from the killed inner return is <=C_K R^2 exp(-c'_K R^2). Thus, writing V_R for the inner base vertex set of a standard cone chart,

    |Tr P^m - N p_m^H
       -12[Tr(M_R P_(D_{2R})^m)-|V_R| p_m^H]|
           <= C_K R^2 exp(-c'_K R^2).                    (11)

All twelve local terms are identical since the fine mesh is the canonical cone mesh. This is a quantitative reduction to one local cone at arbitrary mesoscopic scale. The constants depend on K but not m,n; for each fixed R the required standard-disk inclusion holds eventually when m/n->0.

## 4. Local killed spectrum and parity-resolved inner traces

Rescale the cone chart now by m^(-1/2) in unit mesh, so its fine primal mesh epsilon=m^(-1/2), time m epsilon^2=1, and its outer disk has radius 2R in the fixed standard cone of angle alpha=5pi/3. Its double cover is a cone of angle beta=2alpha=10pi/3; deck tau rotates its angular coordinate by beta/2. Restrict its centroid transition Q to the two lifted copies of D_{2R}, killing across the outer boundary, and write this symmetric matrix Q_D. The deck action U_tau and the bipartite sign J still commute and anticommute respectively with Q_D, and J U_tau J=-U_tau. The even and odd deck restrictions of Q_D are P_D and -P_D. All these statements are exact for the killed restrictions, since the vertex sets are deck invariant.

Write B_D for the positive spectral part of Q_D^m, omitting zero eigenvalues (m>=1). Then Q_D^m=B_D+(-1)^m J B_D J. Let M_R also denote the inner indicator on the cover. It commutes with deck and color. The trace over the base is exactly

    Tr(M_R P_D^m) = Tr(M_R B_D)                 (m even),
    Tr(M_R P_D^m) = Tr(M_R U_tau B_D)           (m odd).   (12)

For even m, the return of a lifted walk is on the starting sheet, so Tr(M_R Q_D^m)=2 Tr(M_R P_D^m); color pairing makes the former twice Tr(M_R B_D). For odd m, the returning base vertex lifts to the opposite sheet, giving Tr(M_R U_tau Q_D^m)=2 Tr(M_R P_D^m); the two minus signs, one from odd time and one from J U_tau J=-U_tau, again make the two paired contributions equal. These identities are unaffected by killing and are why the angle beta, not alpha, governs the correction at even nonlazy times as well as odd times.

We record the deterministic Dirichlet approximation needed in (12), proving it rather than assuming a local central limit theorem at the apex. On the fixed cover cone disk Omega={r<2R}, take all fine triangle centers with r<=2R, extend functions by zero to the full infinite cone, and use the discrete measure equal to the face area a_epsilon=sqrt(3)epsilon^2/4 on each center. Then the squared L^2 norm is exactly that of its facewise constant function f^0 and the killed scaled energy is

    epsilon^(-2) <f,(I-Q_D)f> = (sqrt(3)/12) sum_edges (f_u-f_v)^2,

where boundary edges are included by the zero extension. The barycentric interpolation of Section 2 gives the same L^2 error O(epsilon^2 E) and gradient bound O(E), now with unnormalized area; the support of I_epsilon f is in radius 2R+O(epsilon). Use a fixed larger polygonal cone star containing this support, triangulate it into finitely many coarse Euclidean triangles, and apply Rellich there. Bounded-energy bounded-L^2 sequences have strongly L^2 convergent subsequences with H^1 limits supported in the closed disk. Since the circular boundary is Lipschitz and regular, zero exterior support imposes zero trace on that boundary, hence H^1_0(Omega). The apex imposes no extra boundary condition: bounded truncation and the logarithmic cutoff with energy beta/log(delta/epsilon) prove density in H^1_0 of smooth compactly supported functions away from the apex. As in the preceding spectral proof, this density remains in each deck sector by symmetrization.

For such a smooth test g, sampling gives uniform consistency epsilon^(-2)(I-Q_D)g_epsilon -> -Delta g/12, since its support is buffered from both boundary and apex; the three centroid steps have mean zero, covariance epsilon^2 I/6. This also handles centers outside the support by extending g smoothly as zero. Pair with a strongly convergent f_epsilon^0 and use positivity E(f_epsilon)>=2 E(f_epsilon,g_epsilon)-E(g_epsilon); taking the dense-test supremum gives the sharp energy liminf. The sampled smooth trials give the matching limsup for finite-dimensional subspaces. Min-max thus proves fixed-index eigenvalue convergence, in each deck sector, to the Dirichlet Friedrichs operator -Delta/12 on Omega; compactness and testing the eigen-equation give strongly L^2 convergent eigenvectors along subsequences with the correct limiting eigenspaces and multiplicities. This is exactly the argument of Sections 3--4 of the earlier spectral proof, with zero extension and the circular boundary handled above. A uniform high-energy count O_R(1+Lambda) follows by the same interpolation injection when epsilon^2 Lambda is small and the continuum coarse-triangle subdivision Poincare estimate on the larger star; when epsilon^2 Lambda is large, use the number O_R(epsilon^(-2)) of fine centers. These estimates apply to the entire killed spectrum and both sectors.

In (12), a bounded energy eigenvalue gamma_epsilon=epsilon^(-2)(1-lambda) converges to gamma, with lambda^m->exp(-gamma). The high-energy tail of the positive spectral sum is uniformly summable, since lambda^m<=exp(-gamma_epsilon) and the counting bound is linear. Choose eigenvectors simultaneously with deck parity (all matrices commute with deck). Strong L^2 convergence of eigenvectors implies convergence of their squared integrals on the inner face set, since its indicator converges almost everywhere off the radius-R circle to 1_{r<=R}; any missing/gained triangle lies within O(epsilon) of that circle. The signed deck trace has the same weights times the eigenvector's deck sign. Taking first finite spectral sums including all multiplicities and then the uniformly small tails proves that (12) converges respectively to

    integral_(r<=R) k^Omega_1(x,x) dA(x)                  (even),
    integral_(r<=R) k^Omega_1(x,tau x) dA(x)              (odd), (13)

where k^Omega_t is the Dirichlet heat kernel of Delta/12 on the cover disk, relative to ordinary area. These trace integrals follow directly from the heat eigenfunction series; on the regular part the kernel is smooth, and diagonal series are integrable since the eigenvalue counting estimate gives finite heat trace. Equivalently define the diagonals via two half-time Hilbert-Schmidt kernels and their semigroup identity. No pointwise discrete approximation near the apex has been invoked.

At even times, the planar baseline in (11) has limit

    |V_R| p_m^H -> area_(cover){r<=R}/(4pi D), D=1/12,     (14)

because |V_R| a_epsilon->area_(base){r<=R}, and m p_m^H->3 sqrt(3)/(2pi). Indeed p_m^H/a_epsilon->6/pi=2/(4pi D). At odd times the baseline is exactly zero. Equations (11)--(14) reduce the mesoscopic constants to the cover-cone heat kernel on the full infinite cone, after taking R->infinity.

## 5. Infinite-cone heat kernel: localization and explicit constants

Let C_beta be the complete infinite Euclidean cone with angle beta, polar coordinates r>=0, theta mod beta, measure dA=r dr dtheta, and let k_t be the Friedrichs heat kernel for generator D Delta, D=1/12. The angular map theta -> (2pi/beta)theta is a global bilipschitz correspondence to the plane (radial unchanged), with comparable area and gradient energy. The ordinary planar Nash inequality transfers to the cone, and gives sup k_t<=C_beta/t for t>0 by the same differential-semigroup argument without the additive L^2 term. One direct proof of the planar inequality is to split the Fourier integral of |fhat|^2 at frequency B, bounding the low part by C B^2 ||f||_1^2 and the high part by B^(-2)||grad f||_2^2, then optimize. This applies first to smooth functions and then by density. The logarithmic cutoff again gives the Friedrichs form across the apex. The diffusion locally is planar Brownian motion of covariance 2D I, and the radial process is the two-dimensional Bessel diffusion with diffusion coefficient D (the local generator on radial functions is D(d^2/dr^2+(1/r)d/dr)); it neither hits zero from positive radius nor explodes in finite time. This also follows by stopping local planar charts and using the logarithmic harmonic function between concentric circles for nonhitting and the radial-square submartingale for nonexplosion. Hence the conservative heat kernel and its killed restrictions have the usual diffusion exit-probability row deficits. Standard semigroup uniqueness on smooth regular compact subdomains identifies the stopped processes with the Dirichlet kernels.

As for (8), the difference between the full and killed diagonal kernels at time 1 is bounded by the sup half-time kernel times twice the probability of exiting before 1/2. More generally the off-diagonal difference at (x,y) is bounded by C_beta times the sum of exit probabilities from x and y by 1/2; use the two half-time kernels and symmetry. For x with r<=R in the radius-2R disk, the annulus-crossing argument of Section 3 applies verbatim to Brownian motion: first reach radius 3R/2, then leave a regular Euclidean disk of radius c_beta R before leaving the outer disk; the planar exponential maximal bound gives exit probability <=C exp(-c R^2). The same holds for tau x. Thus replacing k^Omega by k in (13) costs at most C R^2 exp(-c R^2), after integration over the inner disk.

Also the diagonal difference k_1(x,x)-1/(4pi D) is bounded in absolute value by C exp(-c r^2) for r>=1: compare both the cone and plane to the same killed Euclidean disk of radius c_beta r centered at x, then use the exit-return bound. The twisted diagonal k_1(x,tau x) has the same Gaussian decay, since x and tau x have disjoint regular Euclidean disks of radius c_beta r, and a path joining them must either exit the first before time 1/2 or, read backward, exit the second before time 1/2. More explicitly split the heat kernel integral at time 1/2: for every midpoint at least one of the killed kernels for the two disjoint disks vanishes, and subtract the product of those killed kernels (identically zero) and use the row-deficit bound. The kernel bound near r=0 makes both functions integrable. We have justified absolute integrability and the full-cone limits

    E_beta = integral_Cbeta [k_1(x,x)-1/(4pi D)] dA(x),
    O_beta = integral_Cbeta k_1(x,tau x) dA(x).            (15)

We compute both explicitly; by scaling they are independent of the choice of positive time or D.

### 5.1 Angular separation and the Bessel-Laplace transform

Put c=2pi/beta. The cone heat kernel relative to area has the angular Fourier expansion

    k_t(r,theta;r',theta') = [1/(2 beta D t)]
       exp[-(r^2+r'^2)/(4Dt)]
       sum_(j in Z) exp[i c j(theta-theta')] I_(c |j|)(rr'/(2Dt)),

where I_nu is the modified Bessel function. For clarity, this follows by Fourier separation on the angular circle of circumference beta: the j-th radial operator is D(d^2/dr^2+(1/r)d/dr-(cj)^2/r^2) with measure r dr. Its Friedrichs heat kernel is (2Dt)^(-1) exp[-(r^2+r'^2)/(4Dt)] I_(c|j|)(rr'/(2Dt)). This formula is verified by the modified Bessel ODE and the heat equation, with the delta initial condition from the large-argument asymptotic I_nu(z)~exp(z)/sqrt(2pi z) for fixed nu. Near r=0 it has the regular r^nu behavior (bounded for nu=0), the Friedrichs choice; the growing singular branch is not used. Equivalently the formula is the standard radial Bessel heat kernel from the Hankel-transform Gaussian integral. The Fourier series converges absolutely for fixed positive radii and time by the defining power series for I_nu (gamma-factor decay in nu). These are classical Bessel identities; the new calculation is their use for the exact nonlazy dual-graph mesoscopic constants.

We also derive the needed Laplace transform. For s>1 and nu>=0, set F(s)=integral_0^infty exp(-s z) I_nu(z) dz. Integrate the ODE z^2 I''+z I'-(z^2+nu^2)I=0 by parts. The boundary terms vanish by the small-z power behavior and exponential damping at infinity. This gives

    (s^2-1)F''+3s F'+(1-nu^2)F=0.

Substitute s=cosh u, F=g(u)/sinh u. The equation reduces to g''-nu^2 g=0. As s->infinity the defining series gives I_nu(z)~(z/2)^nu/Gamma(nu+1) at small z, hence F(s)~2^(-nu)s^(-nu-1) by Laplace scaling, or g(u)~exp(-nu u). For nu>0 this uniquely selects the decaying exponential with coefficient one; for nu=0 it selects the constant one rather than a linear term. Thus

    integral_0^infty e^(-s z) I_nu(z) dz = e^(-nu u)/sinh u,
                   s=cosh u, u>0.                        (16)

### 5.2 The twisted and untwisted constant calculations

In (15) take z=r^2/(2Dt), so r dr=Dt dz, and integrate the angular variable. For the twisted diagonal theta' = theta+beta/2, the Fourier factor is (-1)^j. Thus

    O_beta = (1/2) integral_0^infty e^(-z)
                         sum_(j in Z) (-1)^j I_(c|j|)(z) dz.

For the ordinary excess the planar bulk term after this substitution is beta/(2pi)=1/c inside the same half-integral:

    E_beta = (1/2) integral_0^infty [e^(-z) sum_(j in Z) I_(c|j|)(z) -1/c] dz.

Regularize both by multiplying the integrands by exp[-(s-1)z] with s=cosh u>1. Interchanging the series and integral is legitimate by (16) and the absolute geometric series of e^(-c |j|u). Taking u->0 is legitimate by the absolute integrability already established via Gaussian localization (and also monotone convergence for the nonnegative twisted integrand). The two geometric sums are tanh(cu/2) and coth(cu/2), respectively. Therefore

    O_beta = (1/2) lim_(u->0) tanh(cu/2)/sinh u = c/4,
    E_beta = (1/2) lim_(u->0) [coth(cu/2)/sinh u - 1/(c(cosh u-1))]
           = (c-1/c)/12.                                  (17)

For the second limit, coth(cu/2)=2/(cu)+cu/6+O(u^3), 1/sinh u=1/u-u/6+O(u^3), and 1/(cosh u-1)=2/u^2-1/6+O(u^2). Their divergent 2/(c u^2) terms cancel, leaving half of c/6-1/(6c). This is the classical cone heat trace excess formula; it is used here on the **double cover**.

For beta=10pi/3, c=3/5. Consequently O_beta=3/20, E_beta=-4/45. With twelve defects the constants are 12*(3/20)=9/5 and 12*(-4/45)=-16/15. Notice that applying the ordinary cone coefficient to the base angle 5pi/3 would instead give +11/30 globally, which is not the even-time nonlazy trace correction: the negative spectral edge contributes at even times. The area leading term in (14) also uses twice the base area. The normalization is consistent with the earlier macroscopic heat traces.

## 6. Completion, fixed times, and the probability/expectation boundary

For each fixed K, first choose R large to make (10), (11), and the continuum tail/Dirichlet errors arbitrarily small. Then take m,n->infinity with m/n->0; (13)--(14) give the limiting local trace at that fixed R, uniformly on K since the local cone mesh is identical and the earlier global estimates are uniform. Finally let R->infinity and apply (17). This proves (1) on every compact regular shape family, uniformly as stated. The verified exact-shell shape law and compact exhaustion of its regular locus give probability arbitrarily near one to such K, so the limit in probability over uniform F_N follows, for any parity subsequences. The even leading return statement follows from (7). Nothing here interchanges a fixed-time global weak limit with a shrinking time or subtracts only an asymptotic planar return. The limit in (1) is a second-order correction of order one, even when N/m is arbitrarily large.

For fixed m, roots outside radius C m about any cone have return exactly p_m^H whenever the local planar chart has radius >m. In a compact regular family this holds eventually: away from the cones the chart radius grows like sqrt(n), and inside standard cone disks it is >=c r. Near each cone (radius C m), every path of length m remains inside its standard disk for fine enough global mesh and hence has exactly the standard-cone law. The local cone return itself equals planar outside radius C m by its flat disks. Thus (2) is finite and (3) holds identically on every such family for sufficiently large n, proving the probability assertion. The same constants d_m are obtained in (1): for each m choose an icosahedral refinement so fine, with the same fixed regular normalized shape, that (3) is exact and m/n->0 as m grows (choose refinement frequency >=m^2). Applying the deterministic compact-family mesoscopic theorem to that sequence proves d_m->O_beta or E_beta along the respective parities. This avoids any assumption about heat-kernel smoothing on an infinite discrete cone and is a valid diagonal choice because (1) holds for every mesoscopic sequence in the fixed compact family.

For the expectation assertion **at fixed m only**, use the uniform local theorem's geometric alternative at a fixed graph radius m+2: outside the near-cone region of O_m(1) centers, a nonplanar ball implies existence of a short flat cylinder of circumference O(m+1). The latter exceptional event has probability O_m(N^-9) by the uniform exact-level cylinder count. On the complementary event, the absolute trace excess is bounded by O_m(1) (each term is at most one); on the exceptional event, its absolute value is <=N. This gives uniform integrability for fixed m, and (3) yields the expectation limit. For growing m the crude exceptional bound and compact-shape Nash constants do not furnish uniform integrability across degenerations, so no annealed expectation limit at mesoscopic times is claimed. Establishing such control is a separate problem.

## 7. Evidence and priority

The prior fixed-surface conical heat-trace and flat-bundle theory includes Izyurov--Khristoforov, *Asymptotics of the Determinant of Discrete Laplacians on Triangulated and Quadrangulated Surfaces*, CMP 394 (2022), DOI 10.1007/s00220-022-04437-3, particularly their model cone/puncture regularization. The cone excess formula and Bessel heat kernel are classical. The new claim here is the **uniform exact-size fullerene, arbitrary mesoscopic time nonlazy return correction**, its parity dependence and the exact fixed-time local decomposition, with an elementary uniform-on-regular-compacts smoothing/localization proof on the actual dual graph. No independent novelty clearance is asserted. The original source asks only for some process comparisons; this companion strengthens that answer, not its original problem count. See [Lean](../sims/FullereneReturn78.lean) for eight strict Lean 4.36.0-rc2 --error=hasSorry and warningAsError integer rational-constant and finite parity-trace checks (six axiom-free, two only propext and Quot.sound); the estimates, Bessel analysis, and spectral convergence are mathematical prose, not kernel-certified. Finite standard-cone enumerations in [fullerene_return78_check.py](../sims/fullerene_return78_check.py) verify exact local return-count differences at selected fixed times m<=39 by int64 path counts (each count <=3^m), truncating outside the exact maximum radius of a closed walk. For larger m the script uses floating transition probabilities. [Raw output](../sims/fullerene_return78_check.jsonl): d_5=10/243 exactly, d_6=-10/729 exactly, d_39 approximately 0.12233028, d_59 approximately 0.12868440, d_60 approximately -0.06895404, approaching 0.15 and -0.08888889 respectively. These finite checks illustrate, but do not prove, the limit.
