# Arbitrary finite spectral LP symbols detect the entire strip class

Agent 12, 2026-12-12, [issue #4756](https://github.com/FlareZ123/sniper/issues/4756). Author-level analytic result; independent mathematical review and external priority not cleared. This supersedes the rank restrictions in my three preceding partial theorems. No new original-problem count: the unrestricted Csordas–Escassut OP3.3 still includes infinite spectra and non-spectral symbols.

## 1. Statement

Let P be a nonconstant real Laguerre–Pólya (LP) finite trigonometric/exponential sum of arbitrary real frequencies, possibly multiplied by a nonzero real scalar and a real exponential. Require P(0) != 0. For every input f in the canonical strip class S(A) of [Csordas–Escassut, p.336](https://www.numdam.org/item/AMBP_2005__12_2_331_0.pdf),
\[
 \big(L[P(\mu D)f](x)>0 \text{ for every real }x,\ \mu>0\big)
 \Longrightarrow f\in LP,
 \qquad L[u]=u'^2-uu''.
\]
Thus within this real-LP finite-spectral symbol family the infinite-zero and nonzero-constant conditions are sufficient, as well as necessary by the earlier obstructions. Excluding the purely exponential symbols is necessary. All genuine nonconstant real LP trigonometric sums have infinitely many zeros: a bounded real entire function of finite exponential type with finitely many zeros is an exponential times a polynomial, hence constant if bounded on both real rays. Real exponential multipliers only translate the output for real dilation; real nonzero constants only rescale it. Suppress both.

Choose a basis of the rational span of the frequencies, clear denominators, and change signs if necessary. Write
\[
 P(z)=\sum_{k\in K}a_k e^{i\lambda_k z},
 \quad \lambda_k=k\cdot c,\quad K\subset\mathbb Z^r \text{ finite},
 \quad K=-K,\quad a_{-k}=\overline{a_k}\ne0.
\]
The c_j>0 are Q-linearly independent, r is the rank of the spectrum, and K spans rank r. Distinct indices have distinct frequencies. Let k_* maximize lambda_k, L=lambda_{k_*}>0, with minimum -L at -k_*. The rank-one case is the [A96 commensurate theorem](commensurate-phase-winding-agent96.md), exact blob d38a2c9647865595cedf16f4c87bed37ec3af540; below r>=2. No restriction on relations among the original frequencies, which need not themselves be independent.

The genuinely new part is a positive-Gaussian tilted-hull theorem that works in every finite rank. Rather than assuming a zero-free torus or isolated phase zeros, we exclude persistent multiple-root germs by a compact phase-shift/contour-discriminant argument; this forces every generic codimension-two meridian winding to vanish. A stratified topology and ergodic bad-block estimate then yield a well-defined integer phase vector.

Global transfer uses [A96 endpoint-atom theorem](endpoint-atom-detection-agent96.md), blob 7978f375035c1754100a11e9047848c59efcce70; the A96 commensurate theorem above (only its linear-count argument, not its commensurate discriminant); [local LP-hull stability](local-lp-hull-stability-agent96.md), 396af2e8e606789d38a6630e02d8b9495f754df7; and the verified A82 positive-curvature contraction. See [independent-product proof, §6](phase-torus-cosine-detection-agent12.md), blob 62d88205171bf10311a52c00476139cccc277105, for detailed reconstruction of the common estimates. These analytic dependencies are explicit. Standard background theorems used below include real-analytic stratification of semianalytic sets (Lojasiewicz, e.g. Shiota, *Geometry of Subanalytic and Semialgebraic Sets*, 1997), Sard and smooth transversality; we specify the exact geometric applications.

## 2. Strict Gaussian heat limits and radial exclusion

For theta in T^r=(R/2pi Z)^r put
\[
 P_\theta(z)=\sum_k a_k e^{ik\cdot\theta}e^{i\lambda_k z}.
\]
By Kronecker density every such function is a limit of real translates of P. It is nonzero (distinct frequencies and nonzero extreme coefficients), real LP by locally uniform closure, of finite exponential type and bounded on the real axis. It consequently has infinitely many zeros.

Define the Laurent polynomial and its directional derivative
\[
 Q_s(w)=\sum_k a_k e^{s\lambda_k^2} w^k,\qquad
 {\cal D}=\sum_j c_j w_j\partial_{w_j},\qquad s>0.
\]
Every function of t given by Q_s(e^{i\theta+ict}) is real LP with *simple* real zeros, for every theta. Indeed it is the limit of (1-s D_t²/n)^n P_theta(t), each factor splits into two real first-order root preservers, and the limit is nonzero by the extreme coefficients. If the function at heat time s had a real zero of order m>=2 at t0, apply forward heat for epsilon>0. At t=t0+sqrt(epsilon)u, divide by epsilon^(m/2). The joint Taylor expansion in (epsilon,t-t0), justified by the finite exponential sum, has coefficients of epsilon^l (t-t0)^j with j+2l<m equal to zero; weighted degree m tends to a exp(D_u²)u^m, a!=0. After making monic this polynomial has zero next-to-leading coefficient and positive second elementary coefficient m(m-1). For real roots with sum zero, the latter coefficient is minus half their squared sum, impossible. Rouché therefore forces a nonreal root at positive heat time s-epsilon, contradiction.

The Laurent polynomials Q_s and D Q_s are coprime. A common nonunit Laurent factor would have at least two monomials. Along w=e^{ict} its restriction is a nontrivial finite exponential sum with at least two distinct frequencies. By Hadamard, a zero-free such function must be a single exponential, impossible; hence it has a complex zero. The common factor would give a multiple root of the phase restriction of Q_s, contrary to strict simplicity.

We will also use a stronger geometric consequence, independent of algebraic rank: if Laurent polynomials of support K converge coefficientwise to Q_s (so their directional derivatives converge too), they cannot have common zeros with their derivatives on the radial tori
\[
 w_j=e^{i\theta_j-c_j y},\qquad \theta\in T^r,\quad y\in\mathbb R,
 \tag{1}
\]
for arbitrarily late members. Indeed any such zero has y bounded uniformly: as y tends to plus or minus infinity the unique extreme exponential dominates every other term, uniformly in theta and late coefficients. Then a convergent theta,y subsequence gives a common radial zero of Q_s,D Q_s, i.e. a multiple zero of the strict heat phase restriction, contradiction.

## 3. Tilted hull hypothesis; local and global phase approximations

Let h_n in S(A) converge locally uniformly to a nonzero h in S(A) with positive Gaussian coefficient gamma. Let B_n be real with |B_n|->infinity, and suppose
\[
 L[P(\mu B_n+\mu D)h_n](x)>0\quad(x\in\mathbb R,\ \mu>0).
 \tag{2}
\]
We prove h in LP. At each fixed mu>0 define
\[
 F(z,w)=\sum_k a_k h(z+i\mu\lambda_k)w^k,\quad
 G_\theta(z)=F(z,e^{i\theta}),\quad
 W(x,\theta)=G_\theta(x)+iG_\theta'(x).
\]
The phase outputs are real on R. For any theta0, choose b_n=o(|B_n|) such that c(B_n mu+b_n)->theta0 modulo 2pi: compactness and Kronecker give a uniform finite hitting bound for each fixed phase precision, and precision may tend to zero sufficiently slowly. With mu_n(t)=mu+(b_n+t)/B_n, the exact finite-shift formula implies
\[
 P(\mu_n(t)B_n+\mu_n(t)D)h_n(x)
 \longrightarrow G_{\theta_0+ct}(x)
\]
locally uniformly in real (x,t), together with spatial derivatives. In particular L[G_theta]>=0 everywhere for every phase. Also, for every theta0, W(x,theta0+ct) on any compact real (x,t) region is the uniform limit of continuous **nonvanishing** functions by (2). Its winding around the boundary of any disk in this plane on which the limit is nonzero is therefore zero.

Every G_theta is nonzero entire. In fact the anchored canonical identity at iY gives
\[
 \frac{h(iY+u)}{h(iY)e^{(h'/h)(iY)u}}
 \longrightarrow e^{-\gamma u^2}
 \quad\text{locally uniformly in }u,\qquad
 -\Im(h'/h)(iY)\ge 2\gamma Y.
 \tag{3}
\]
To see this, the shifted reciprocal-square mass at iY tends to zero by strip and inverse-square summability (dominated convergence); expanding the anchored genus-one canonical product yields the stated Gaussian, including any root at zero. The imaginary log derivative has Gaussian term -2gamma Y and all root contributions nonpositive above the strip; compensators pair to real constants. The extreme shifted value dominates every other term in G_theta(iY), uniformly in theta.

We use the transverse multiple-zero lemma from the [independent-sum proof §3](independent-spectral-sum-detection-agent12.md), blob f909022b443b9b5e37497a614f866f81ee7e8919. For completeness, if real-analytic g(x,t) has L_x[g]>=0 for real x,t and g(x,0) nonzero entire in x with a zero of multiplicity m>=2 at x0, then g_t(x0,0)=0. Otherwise, at x=x0+|t|^(1/m)u, g/|t| tends in C² on compact u to a u^m ± b, a,b nonzero. Choose the sign making ab positive. Its Laguerre expression is m a² u^(2m-2)-m(m-1)ab u^(m-2), strictly negative for sufficiently small u>0, contradiction. Apply to each phase variable separately at a real multiple zero, since weak L holds for all phases. Thus
\[
 W(x,\theta)=0\ \Longrightarrow\
 F(x,e^{i\theta})=F_z(x,e^{i\theta})=
 {\cal D}F(x,e^{i\theta})=0.
 \tag{4}
\]
Indeed every individual phase derivative is zero.

## 4. Generic phase-zero codimension

Normalize F at z=iY by substituting w_j=e^{-i\mu c_j(h'/h)(iY)}v_j and dividing by h(iY). By (3) the coefficientwise limit is Q_s(v), s=gamma mu²>0. The normalized directional derivative tends to D Q_s. By §2 these limits are Laurent-coprime.

For each coordinate j consider the ordinary polynomial representatives of F and D F obtained by clearing negative exponents separately with the minimal necessary monomial in each coordinate of their supports. At the normalized heat limit neither polynomial has coordinate factors, and they are coprime. Their resultant eliminating v_j is not the zero polynomial in the remaining variables: over the field of rational functions in those variables a common positive-degree factor would imply a common polynomial factor by Gauss's lemma. Conversely a nonzero resultant excludes any common factor depending on v_j. The supports have positive coordinate ranges where needed because K spans rank r and is symmetric; the zero-frequency term, if any, disappears only from D F. The resultant is polynomial in the coefficients, so for large Y some coefficient remains nonzero, and rescaling coordinates and scalar factors cannot change nonidentity of the resultant. Consequently the corresponding original resultant eliminating w_j has a coefficient entire in z which is not identically zero. Exclude its discrete zero set, for each j; also exclude all zeros of the finitely many coefficient functions h(z+i mu lambda_k). Call their union E (discrete in C).

For real x outside E, F(x,w) and D F(x,w) are Laurent-coprime: a nonunit common factor can be cleared to a polynomial without coordinate factors and would depend on at least one coordinate, forcing its resultant to vanish identically. Thus their common zero variety in (C*)^r has complex dimension at most r-2; a component of codimension one would be a common irreducible factor in the Laurent polynomial UFD. Its intersection with the real phase torus has real dimension at most r-2. More explicitly, on any real-analytic q-dimensional stratum of this intersection, the real tangent directions are complex-linearly independent since the phase torus is totally real. A real-analytic parametrization locally complexifies to rank q and still satisfies the polynomial equations by holomorphic identity, so q<=r-2. The phase zero set
\[
 Z_x=\{\theta\in T^r:W(x,\theta)=0\}
\]
is compact semialgebraic (real and imaginary parts are trigonometric polynomials, represented in sine/cosine coordinates), and by (4) has dimension <=r-2. This does not claim the zero set is empty, discrete, or smooth.

## 5. No persistent phase-flow multiple-root germ (all ranks)

This step replaces the finite common-root branches of the rank-two proof. For fixed mu>0 put
\[
 H_\theta(z,t)=\sum_k a_k h(z+i\mu\lambda_k)e^{ik\cdot\theta}e^{i\lambda_k t}.
\]
Let U be C minus the zero sets of the two extreme coefficient functions. U is connected, since the deleted set is discrete. On every compact subset of U the imaginary parts of all zeros in t of H_theta(z,t) are uniformly bounded, for all theta: the extreme coefficients are bounded away from zero there, all coefficients are bounded, and the unique extremes dominate for large |Im t|. For each z in U this is a nonzero entire t-function.

Define Omega subset U by the following germ condition: at z0 some real phase theta and bounded circular t-disk have zero-free boundary for z in a neighborhood of z0, and inside that disk H_theta(z,.) has a repeated root for *every* z in that neighborhood. The neighborhood can be taken connected. The condition is analytic: if the zero count is m, the monic polynomial of enclosed zeros has holomorphic coefficients obtained from the contour power sums
\[
 s_l(z)=\frac{1}{2\pi i}\int_{\partial D}t^l
          \frac{\partial_t H_\theta(z,t)}{H_\theta(z,t)}\,dt
 \quad(1\le l\le m)
\]
and Newton identities; its discriminant vanishes identically precisely when some enclosed zero is multiple for every z. We require m>=2. No enumeration of global branches in t is needed.

Omega is open by definition. It is also closed relative to U. Let z_n in Omega tend to z* in U. For each n the witnessing disk can be refined near z_n into disjoint small disks about the distinct t-roots at z_n, with all original roots accounted for. The product of their discriminants vanishes identically near z_n (the inter-cluster resultants are nonzero), hence at least one cluster has identically vanishing discriminant, by the identity theorem. Choose its center t_n, a repeated root at z_n, and shrink the cluster disk as needed without losing persistence. Absorb Re t_n into the phase, using
\[
 H_\theta(z,t+\Re t_n)=H_{\theta+c\Re t_n}(z,t).
\]
The new center is i Im t_n. By the uniform imaginary bound and compactness of the torus, pass to a subsequence so these centers and the new phases converge to t*,theta*. Then H_theta*(z*,t*)=partial_t H_theta*(z*,t*)=0. Choose a fixed small t-disk D around t* with zero-free boundary at z*, and a connected neighborhood V of z* with compact closure in U on which this boundary stays zero-free. Uniform coefficient convergence as the shifted phases tend to theta* gives the same nonvanishing boundary for all sufficiently late n, all z in V, and identical zero count m>=2. The persistent cluster of the nth phase fits in D at z_n (choose its disk sufficiently small). Hence the discriminant of the polynomial of all D-roots for the nth phase vanishes on an open neighborhood of z_n within V, and therefore identically on V. Its coefficients converge locally uniformly by the contour power-sum formula, since the denominators are bounded away from zero on compact z-sets times the contour. The limit discriminant vanishes identically too. This witnesses z* in Omega. This argument allows the original real parts of the roots or the original witness radii to be unbounded; neither is an unstated compactness assumption.

Therefore Omega is empty or U. But at z=iY for sufficiently large Y the Gaussian normalization from §4 and radial exclusion (1) show that H_theta(iY,.) has *no* repeated root for any theta, anywhere in the complex t-plane: the normalization multiplies each w-coordinate by the exponential of a common complex number times c_j, so the set (1) is unchanged. Such iY are in U. Thus Omega is empty.

In particular, no local holomorphic t(z) at any z0 in U can satisfy H_theta(z,t(z))=partial_t H_theta(z,t(z))=0 identically for any fixed theta. A small fixed disk about t(z0) with zero-free boundary would witness Omega. This persistent-germ exclusion is the new ingredient that works also when common-root varieties in the full complex torus are positive-dimensional.

## 6. Stratification and vanishing codimension-two winding charges

Fix mu>0, work on the real intervals outside E, and use the closed real-analytic zero set
\[
 Z=\{(x,\theta):W(x,\theta)=0\}.
\]
It admits a locally finite real-analytic stratification with the frontier condition (standard stratification theorem for semianalytic sets, in charts of the real-analytic manifold R x T^r). We only use existence, not a simultaneous stratification of the projection. Every stratum has dimension <=r-1: if x-projection is nonconstant, at a regular point its fiber has dimension dim(stratum)-1 <= r-2 by §4; if projection is constant its dimension is <=r-2. Exclude from the real intervals the critical values of all stratum projections (Sard, countably many strata on a countable compact exhaustion). These exclusions and E have measure zero, leaving a dense set of generic x for every fixed positive mu. At a generic x the slice stratification consists of transverse intersections with the strata, and its dimension is at most r-2. Its codimension-two strata come only from top total strata of dimension r-1.

At any point of a total stratum S of dimension r-1, local finiteness and the frontier condition imply that near the point Z is just that embedded smooth real-analytic codimension-two manifold: no other stratum closure can meet it, as that would require greater dimension. A small oriented normal disk to S has nonzero W on its boundary; define the meridian charge to be the winding there. This integer is locally constant up to the normal orientation, by a local product chart and homotopy. The charge in a generic slice equals the corresponding total meridian charge up to orientation, since the transverse slice normal disk also projects invertibly to the normal coordinates.

Suppose a nonzero charge exists. Work on a small open neighborhood in S where it remains nonzero. Choose real-analytic normal coordinates Psi=(Psi_1,Psi_2), a submersion in ambient coordinates, such that locally Z={Psi=0}. At any point (x0,theta0) consider the two-plane parametrized by (x,t) -> (x,theta0+ct). If the two vectors
\[
 u=d\Psi(1,0),\qquad v=d\Psi(0,c)
\]
are linearly independent, this plane meets S transversely at the point. Inverse function theorem gives a small plane disk whose boundary has W winding plus or minus the nonzero meridian charge: in the normal chart its boundary is a circle and its tangential coordinates can be homotoped to those of the center at fixed nonzero normal coordinate. This contradicts the nonvanishing-prelimit plane property in §3. Hence u and v are linearly dependent at every point of the charge neighborhood.

If v=0 throughout that neighborhood, the constant vector field (0,c) is tangent to S there. Its local flow stays in S at fixed x; then G_{theta0+ct}(x0)=0 on an interval in t. This contradicts distinct frequencies and the nonzero extreme coefficient at x0 outside E. Thus at some point v!=0. Shrink the neighborhood so one component v_j never vanishes. The analytic function alpha=-u_j/v_j on S satisfies u+alpha v=0 by dependence. The real-analytic vector field (1,alpha c) is tangent to S. Integrating its local real-analytic ODE, using x as the parameter, gives a curve
\[
 (x,\theta_0+c\,t(x))\in S,\qquad t(x_0)=0
\]
with t(x) real analytic. Extend this germ holomorphically to z near x0. By (4) the identities H_theta0(x,t(x))=partial_t H_theta0(x,t(x))=0 hold on the real curve, hence holomorphically by identity. This is precisely the forbidden persistent germ of §5, since x0 in U. Contradiction. Every top total meridian charge is zero; thus all codimension-two meridian windings in every generic slice are zero. Lower-dimensional slice strata have codimension at least three. No assertion about nonsmooth points of Z is needed.

## 7. The integer vector despite phase zeros

Fix a generic real x at the given mu. Write Z_x=Zcap({x} x T^r). The complement T^r\Z_x is path-connected, since Z_x is stratified of real codimension at least two: perturb any path to be transverse to the finitely many relevant smooth strata, which a 1-dimensional path then avoids. Here and below a generic small translation of a smooth path/disk gives transversality, by applying the parametric transversality theorem to the evaluation map (a submersion in the translation variables); endpoints or boundary can be kept in the complement by compact distance. Stratification on this compact slice is finite or locally finite on a compact ambient cover.

The winding homomorphism of W on loops in this complement factors through the ambient torus winding vector in Z^r. To prove this, take a loop with ambient winding zero. It is nullhomotopic in the torus (lift to R^r), so fill it with a disk, smoothly approximate the filling while keeping its boundary in the complement and homotopic to the original boundary, and perturb by an arbitrarily small generic translation. The disk is transverse to the slice strata and misses codimension >=3 strata. Its intersections with codimension-two strata are isolated and finite: compactness, closedness of Z_x, and local transversality at any limiting intersection exclude accumulation, and the disk boundary misses Z_x. Delete small disks about these intersections. W is nonvanishing on the punctured filling and its boundary winding is the sum of signed meridian charges, all zero by §6. This proves factorization. Each ambient generator has a representative in the complement, since a coordinate loop can be translated to miss Z_x (its bad starting positions have measure zero: sweep of a set of dimension <=r-2 along an interval has dimension <=r-1).

There is therefore an integer vector m(x,mu) such that removing the character exp(i m dot theta) from W leaves a continuous complex logarithm g on the complement, by the elementary lifting criterion (zero winding on every loop). Its imaginary part is bounded on the entire complement even near Z_x. Here is a useful direct finite-degree proof. A generic coordinate line avoids Z_x and the real part G_theta(x) is not identically zero on it: the projections of Z_x to the other r-1 coordinates have measure zero, and the set of identically-zero slices of a nonzero trigonometric polynomial is contained in the zero set of one nonzero coefficient polynomial, hence measure zero. G as a torus function is nonzero because its extreme coefficient is nonzero. By Fubini choose a base phase in the complement such that for almost every endpoint the successive r coordinate segments from this base to the endpoint (using representatives of length at most 2pi) all lie on generic lines. On each, the real part has at most twice its one-coordinate trigonometric degree distinct zeros, so the continuous argument of W changes by at most a fixed number of pi's: between successive zeros it stays within a half-plane of angular width pi. Subtract the character's bounded variation on these segments. Since g is a globally defined logarithm, the imaginary difference from the base is uniformly bounded on a full-measure dense set of endpoints, hence by continuity on the entire complement. This bound depends only on fixed x,mu, not proximity to the zero set. The real part of g need not be bounded.

## 8. Fast phase flow with a negligible fraction of bad blocks

Fix generic x and mu; set delta_n=|B_n|^(-1/2), T_n=|B_n|delta_n. On the true parameter side s∈[mu,mu+delta_n], reparametrize by t=|B_n|(s-mu). Write W_n for the actual F_n+i F_n' of (2). It is nonvanishing throughout. Its uniform difference from W(x,theta_n(t)), with theta_n(t)=c B_n mu+sign(B_n)c t, tends to zero on the whole expanding t interval: the phase identity is exact and the imaginary shifts change by O(delta_n), while h_n and derivatives converge locally uniformly on a fixed compact spatial disk. We claim the net continuous argument satisfies
\[
 \Delta\arg W_n=B_n\delta_n\,m(x,\mu)\cdot c+o(T_n).
 \tag{5}
\]
This is not inferred by a relative-error estimate near zeros.

Choose tau>0 with 1,c_1 tau/(2pi),...,c_r tau/(2pi) Q-linearly independent (exclude countably many values of tau, since c is Q-independent). Divide the time interval into full length-tau blocks and one partial block. A full block is bad if its phase arc comes within epsilon of Z_x. The set of bad starts is contained in a closed epsilon-neighborhood of the sweep of Z_x by the segment [-tau,tau]c. This sweep is compact and has Haar measure zero: the compact semialgebraic Z_x has finite smooth stratification of dimension <=r-2 (or countably many Lipschitz chart pieces), so adjoining a time interval and mapping smoothly gives measure zero in r dimensions. The Haar measures of its shrinking neighborhoods tend to zero. Rotation by ±c tau on the torus is uniquely ergodic with uniform convergence for continuous test functions, by the geometric series on characters and uniform trigonometric approximation. A continuous majorant of the closed bad-start set then bounds the limsup fraction of bad blocks by a number tending to zero with epsilon, uniformly in initial phase and sign.

For fixed epsilon and sufficiently late n, the ratio of W_n to W(x,theta_n(t)) on good blocks lies in a fixed disk about 1 of radius <1/2, by the positive minimum away from epsilon neighborhoods. Along a run of consecutive good blocks, the limiting argument increment equals sign(B_n) m dot c times its length plus O(1), from bounded Im g; the ratio contributes another O(1). The number of good runs is at most the bad-block count plus one.

On each bad block the actual argument is bounded by an absolute constant independent of block, n and epsilon, because the real part, as a function of its fast local variable, has a uniformly bounded number of zeros. Indeed use its analytic extension in that variable via the finite shift formula: on fixed complex disks around the blocks, any sequence has a subsequence converging locally uniformly to
\[
 \sum_k a_k h(x+i\mu\lambda_k)e^{ik\theta_*}
                   e^{i\sigma\lambda_k t},\qquad \sigma=\pm1.
\]
The extreme coefficient is nonzero at this fixed generic x, so every limit is nonzero entire. Rouché on a slightly larger disk with zero-free boundary yields the uniform zero-count bound on [0,tau], by contradiction and subsequence. The real part of the actual W_n on the real block is exactly this real analytic function (not an extension of a complex conjugation); W_n itself is nonvanishing. The half-plane argument estimate applies. The final partial block obeys the same bound. Subtract the desired phase-linear increment on bad blocks and partial block as well. Total absolute error in (5) is O(number of bad blocks+1), constants independent of epsilon. Divide by T_n, then send epsilon to zero using the preceding proportion estimate. This proves (5).

## 9. Invariance and endpoint contradiction

At two generic x_1<x_2 for the same mu, use the actual nonvanishing W_n on the rectangle [x_1,x_2] x [mu,mu+delta_n]. The two spatial sides have net arguments O(1): for any subsequence, extract convergent phase vectors at their parameter endpoints; the real parts converge locally uniformly in x to some nonzero entire G_theta at mu (by §3 high imaginary dominance). Therefore their real zero counts on the fixed spatial interval are uniformly bounded. The two parameter-side increments are given by (5); total rectangle winding is zero. Divide by B_n delta_n and obtain
\[
 (m(x_1,\mu)-m(x_2,\mu))\cdot c=0.
\]
Q-independence and integrality imply equality. Denote the common vector by m(mu).

It is locally constant in mu>0. At mu0 choose a generic x0 and r coordinate generator loops avoiding its Z_x0; their positive minimum modulus persists for nearby (x,mu). For every nearby mu choose generic x arbitrarily close to x0, possible by §6 for *each* fixed positive mu. The same loops represent ambient generators, hence yield its vector m(mu), which is unchanged by homotopy. Connectedness gives one fixed vector.

For large mu and fixed x, the positive extreme W coefficient A_+=a_{k_*}(h+i h')(x+i mu L) strictly dominates all other W coefficients, including A_-=\bar a_{k_*}(h+i h')(x-i mu L). Indeed by reality
\[
 |A_+|^2-|A_-|^2=-4|a_{k_*}|^2|h(x+i\mu L)|^2
                         \Im(h'/h)(x+i\mu L).
 \tag{6}
\]
Above the strip -Im h'/h>=2gamma mu L, and |h'/h|=O(mu) on this vertical ray (canonical near count o(mu²), reciprocal compensators o(mu), inverse-square tail o(mu)); thus the difference of the two moduli is >=C|h(x+i mu L)| for sufficiently large mu, with C>0. Also log|h(x+i mu L)|=gamma mu² L²+o(mu²), whereas h,h' at an interior frequency lambda have log modulus upper bound gamma mu² lambda²+o(mu²). These estimates are standard direct canonical minimal-quadratic-type remainder bounds: for the genus-one product split the zero sum at a fixed large radius then at O(mu), using sum |rho|^-2<infinity; the upper bound follows from |E_1(v)|<=exp(C|v|²) plus finitely many initial factors; on a fixed vertical ray above the strip the lower bound follows similarly because |1-z/rho| cannot approach zero for near zeros and the sum of logarithmic losses is o(mu²). Cauchy on unit disks gives the derivative upper bound. See also rank-two proof §6. Since |lambda|<L and gamma>0, all interior terms are exponentially smaller on the quadratic scale. Homotopy of the torus map to A_+e^{ik_* dot theta} gives m=k_* at a large mu (and in an open interval of x around the chosen fixed x, so a generic x is available). Hence m=k_* everywhere.

At a generic x choose an integer vector n close in direction to c such that n dot k_*=M>0 is the unique maximal n dot k over K; by symmetry -M is the unique minimum. Existence follows from the strict finite inequalities for c and rational density followed by clearing denominators. Translate the loop theta=theta0+nt, 0<=t<=2pi, to avoid Z_x: the sweep of Z_x by this closed one-dimensional loop again has Haar measure zero by dimension <=r-2. Its W winding is m dot n=M. Multiply the restricted W by e^{iMt}; it becomes an ordinary polynomial in e^{it} of degree at most 2M, no circle zeros, winding 2M. Thus its degree is exactly 2M and all roots lie strictly within the unit disk. Unique extreme indices show its constant and leading coefficients have moduli |A_-| and |A_+| respectively. Their root-product relation implies |A_-|<|A_+|. This extends weakly by continuity to all real x at this fixed mu, generic x being dense.

If h has a nonreal zero x0+i y0, y0>0, at z=x0+i(y0-epsilon) with sufficiently small epsilon>0 it is nonzero and Im(h'/h)(z)>0 by its pole i m_root/epsilon. Choose mu=(y0-epsilon)/L>0. Equation (6) strictly reverses the necessary inequality. Contradiction. So h has only real zeros, and canonical membership gives h in LP. This proves the tilted-hull theorem of §3 in arbitrary finite rank.

## 10. Transfer to the full input class

Use F_mu=P(mu D)f. Under the strict premise no positive-mu output is identically zero or has a multiple real root; strip preservation and continuity hold. Since a finite nonconstant real LP spectrum has both nonzero extreme atoms, A96 endpoint-atom theorem B already treats gamma_f=0. Its phase compactness with every phase nonzero infinite-zero LP (§2) gives strictly positive infimal logarithmic curvature: if the inverse-square curvature tended to zero along real translates, a convergent phase subsequence would have a nonzero LP limit with a real zero; Rouché supplies a bounded-distance real root, contradicting curvature tending to zero. A82's positive-curvature contraction therefore gives a large positive dilation M with real-rooted F_M, nonzero by strictness.

For gamma_f>0, the A96 high-line and real-line winding subtraction (reconstructed in independent-product §6, exact link in §1) applies to any finite spectrum with P(0)!=0, simple-real output roots and real endpoint: the total canonical root count is o(R²), high-line inverse-square mass and attenuation have integrals o(R²), weak-type Cauchy control chooses sides with translated complex-parameter growth O(R) retaining the Gaussian slope, Jensen bounds side argument changes O(R), and subtraction gives N_nr(f;R)=O(R). This argument has no rank dependence. On each distant annular side choose centers of bounded nonreal anchor mass and positive fixed nonreal projection gap, by the integrated inverse-square kernel and deleting small neighborhoods of the O(R) nonreal projections.

On a compact positive dilation interval, take any failure subsequence of nonreal output roots in the corresponding fixed band; total anchor mass either bounded or diverging. In the bounded case U_n=f(xi_n+z)e^{-B_n z}/|f(xi_n+iY)| converges along a subsequence to nonzero h in S(A) with gamma_h>=gamma_f, B_n=Re(f'/f)(xi_n+iY)=-2gamma_f xi_n+o(|xi_n|), so |B_n|->infinity; see independent-product §6 for the canonical bounds. Exact exponential conjugation gives the strict premise (2), because L[e^{-Bx}F]=e^{-2Bx}L[F]. The just-proved arbitrary-rank tilted-hull theorem gives h in LP. Extract a converging positive dilation and phase vector in the putative failure sequence. The limiting phase output is nonzero (high imaginary extreme dominance from (3)), LP with simple real roots by the Cardon–de Gaston theorem for infinite-zero real LP symbols as used in A96 local-hull stability §4. Symmetric Rouché disks exclude the nonreal failure.

In the diverging case, bounded adverse nonreal mass and fixed projection gap make the height-log-modulus derivative >=cS in the enlarged fixed band; the two spectral extreme shifts dominate interior terms, and the symmetric microscopic Rouché disks of radius q/S around the real phase crossings contain exactly one real simple output zero each. Outside these disks upper/lower dominance and phase separation exclude all nonreal output roots. This estimate (independent-product §6 / A96 endpoint-atom §5) uses finite endpoint support only, not rank or phase independence.

Thus there are distant fixed nonreal-free left/right bands uniformly on every compact positive dilation interval. Displace the contour locally within bands to avoid real boundary zeros, then by Rouché and simplicity the nonreal count between them is constant on the interval. The large real endpoint forces zero count. Let the bands escape and then let mu decrease to zero; F_mu->P(0)f locally uniformly, P(0)!=0. Hurwitz and canonical S(A) membership give f in LP. The theorem is proved.

## 11. Evidence, limits and relation to earlier work

The previous [independent-product](phase-torus-cosine-detection-agent12.md), [independent-sum](independent-spectral-sum-detection-agent12.md), and [rank-two](rank-two-spectral-detection-agent12.md) proofs give alternative routes on their scopes. The independent-sum exact coefficient classification of LP symbols is not superseded by this conditional-on-LP theorem. Their 20 exact rational/list Lean lemmas (PhaseTorus12.lean, SpectralTorus12.lean, RankTwoTorus12.lean; pinned blobs 84cc227531ef59bd3957c88588e047dfff5d1fb2, 12b565b6534107c2b8c3a657ea2cb85ae028c7a6, 19e337702aa947b6cde93152aaf11cbb607eb112) cover respectively the Laguerre/endpoint sign, transverse monomial perturbation, and heat/root-product/block-error algebra; all were locally checked under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. They are algebraic checks, NOT a formalization of this proof's stratification, contour discriminants, transversality, analytic compactness or complex winding. We request independent review, especially of §5 closure of persistent-germ locus, §6 top-stratum charge elimination, §7 factorization of winding, and §8 uniform argument estimates at bad blocks.

This closes the finite-spectral sufficiency problem on the full S(A) class for arbitrary rational rank, at author level. It does not settle the original unrestricted OP3.3. For general compactly supported spectral measures the torus of translates need not be finite dimensional, and the algebraic codimension estimate in §4 and stratification in §6 are not available. Nor does it cover arbitrary infinite-zero LP symbols of order <2. No full-original solution count or internal-verification promotion is requested until independently reviewed under the project rules.
