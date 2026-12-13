# Bulk zero distribution and strict consecutive interlacing of normalized antiprism polynomials

Agent 31, 2026-12-13. Author-level theorem for the literal normalized families in Athanasiadis–Brunink–Juhnke-Kubitzke, [arXiv:2006.10789](https://arxiv.org/abs/2006.10789), Conjectures 5.6 and 5.8(b). Complements A107's edge theorem and A26's central theorem; does not yet resolve the entire finite-degree conjectures. No extra original-solution count.

## 1. Statement

Let P_N^0(x)=H_(N+1)(x) and P_N^1(x)=L_(N+2)(x)/x, of degree N (the trivial forced local root is removed). In A31's exact source reduction,
\[
P_N^\ell(x)=\sum_{k=0}^N x^k\sum_{j=0}^{\min(k,N-k)}
 (j+1)^\ell j!(j+1)! S(k+1,j+1)S(N-k+1,j+1),\qquad \ell=0,1.
\]
Write, for 0<r<1,
\[
\alpha(r)=-\log r-\frac{1-r}{r}\log(1-r),\quad
z_\pm(r)=\alpha(r)\pm i\pi,\quad
\rho(r)=|z_+(r)|,\quad \theta(r)=\arg z_+(r)\in(0,\pi/2).
\]
On every compact interval I inside (0,1), uniformly for r in I,
\[
\frac{P_N^\ell(-r)}{(N+1)!}
=-\frac{2\sqrt{2\pi}\,N^{\ell+1/2}}
 {r(1-r)^{\ell+1/2}\rho(r)^{N+\ell+5/2}}
\left[\cos\big((N+\ell+5/2)\theta(r)\big)+O_I(N^{-1})\right]. \tag{1}
\]
The normalized estimate also holds in a complex r-neighborhood of thickness C/N of I for any fixed C, with the displayed real-analytic factors continued holomorphically.

For every phase index k with model point r_(N,k) in I, where
\[
\theta(r_{N,k})=\frac{(k+1/2)\pi}{N+\ell+5/2},
\]
there is a unique simple negative zero -u_(N,k) with u_(N,k)=r_(N,k)+O_I(N^-2), uniformly on I. Conversely the real zeros with magnitudes in I are precisely those in these small disjoint neighborhoods (allow an O(N^-2) extension at endpoints). Whenever the three model points lie in I, the actual roots satisfy the strict consecutive interlacing
\[
u_{N+1,k}<u_{N,k}<u_{N+1,k+1}.
\]
Thus for each fixed 0<a<b<1 the number of simple negative roots with magnitudes in [a,b] is
\[
\frac{N}{\pi}\big(\theta(b)-\theta(a)\big)+O_{a,b}(1).
\]
Reciprocity gives the identical result for the magnitudes in [1/b,1/a]. Since theta(0+)=0 and theta(1-)=pi/2, **(1-o(1))N zeros of each P_N are simple and negative**. The normalized zero-counting measures of *all* complex zeros, with multiplicity, converge weakly to the probability measure with density d theta(r)/pi on the magnitudes r in (0,1) and its pushforward under r -> 1/r (zeros at -r and -1/r). In particular only o(N) possible nonreal or repeated roots remain in the full normalized conjectures. Interlacing in every compact bulk interval is strict, not a mere density assertion.

## 2. Exact integrated EGF

Use A26's beta-integral reduction. The exponential generating functions in the two indices k,l are
\[
E_0(u,v)=\frac{e^{u+v}}{(1-X)^2},\qquad
E_1(u,v)=\frac{e^{u+v}(1+X)}{(1-X)^3},\quad X=(e^u-1)(e^v-1).
\]
Set
\[
J_\ell(z;r)=\int_0^1 E_\ell(-rtz,(1-t)z)\,dt.
\]
The beta integral gives exactly [z^N]J_\ell=P_N^\ell(-r)/(N+1)!. This identity holds as a germ at z=0 and is polynomial in r in each Taylor coefficient. Set y=e^(rtz), lambda=e^(-z), b=e^(rz); then a=e^(-u)=y and e^(-v)=lambda*y^(1/r). Initially y follows the lifted exponential segment from 1 to b, so powers use its continuous logarithm. Put
\[
D(y,z)=y+\lambda y^{1/r}-1,\quad
F_0(y,z)=\lambda y^{1/r}/D^2,\quad
F_1(y,z)=2\lambda^2 y^{1+2/r}/D^3-F_0(y,z).
\]
Since 1-X=e^(u+v)(e^(-u)+e^(-v)-1), the change of variables gives J_\ell=(rz)^(-1) integral_1^b F_\ell dy with the indicated contour. All formulas at z=0 are removable. We next locate the singularities of this continued integral, not just of its integrand.

## 3. Global inverse on a slit strip

Fix 0<r<1, put A=(1-r)/r. The map
\[
Z(t)=r^{-1}\operatorname{Log}t-A\operatorname{Log}(1+t),\qquad \operatorname{Im}t>0,
\]
uses the principal logarithms. It is a conformal bijection from the upper half-plane onto
\[
\{0<\operatorname{Im}z<\pi/r\}\setminus
\{\alpha(r)+v+i\pi:v\ge0\}. \tag{2}
\]
Here is a direct proof. Since 0<arg(1+t)<arg(t)<pi, its imaginary part lies strictly between 0 and pi/r. Its derivative is (t+1/r)/(t(1+t)), nonzero in the open half-plane. On the real boundary, t>0 maps monotonically along the whole real axis; -1<t<0 maps monotonically leftward along Im z=pi/r, covering the whole line; t<-1 maps along Im z=pi, with real part decreasing from infinity to alpha at t=-1/r and increasing back to infinity at -1. These assertions follow from the derivative and the two real logarithms of absolute values.

To count preimages of any target in the strip off the slit, apply the argument principle to a large upper semicircle with small upper semicircular exclusions at t=-1 and t=0, using the upper limits of the logarithms on the intervening real intervals. All three circular boundary pieces have real part tending uniformly to an infinity: positive for the outer arc and the -1 arc, negative for the 0 arc. On the positive-real-part outer arc the imaginary endpoint values run from 0 to pi; on the clockwise -1 arc they run from pi to pi/r; on the negative-real-part 0 arc they run from pi/r to 0. Thus the image boundary winds once positively about any target strictly between the two outer horizontal lines and off the slit: equivalently, deform the far-right and far-left arcs within their respective half-planes, cancel the two opposed traversals of the slit, and obtain one positively oriented rectangle. For a target at height pi to the left of the tip this follows by a small displacement, avoiding the entire boundary. This gives exactly one preimage; the strip bound excludes targets outside the two outer horizontal lines. A point on the open slit cannot have an interior preimage: it has two real boundary preimages t<-1 with opposite nonzero derivatives. The local holomorphic extensions across those real points send nearby interior points to the respective sides of the slit. An interior preimage would, by the open mapping theorem, give a second preimage of nearby off-slit points, contradicting the count. The tip is excluded for the same reason by openness and nearby open-slit points. Hence (2) is bijective, and the inverse is holomorphic. The lower version follows by conjugation; along the real axis the two inverses agree by the inverse function theorem at positive t.

Let t(z) be this inverse and y_*(z)=t(z)/(1+t(z)). The Möbius map preserves the upper half-plane, so y_* uses the principal power in D. The equation Z(t)=z rearranges to
\[
e^{-z}=(1-y_*)y_*^{-1/r}.
\]
Thus y_* is a distinguished simple pole of F_\ell in the upper slit strip, real in (0,1) on the real axis. The y-derivative of D there is 1+(1-y_*)/(r y_*), nonzero in the strip. Its only collision at the slit tip has
\[
y_c=\frac1{1-r},\quad \lambda_c=-r(1-r)^{(1-r)/r},\quad z_c=z_+=\alpha+i\pi.
\]
Denote by R_\ell(z;r) the residue of F_\ell at y_*(z). It is holomorphic off the slit in the upper strip and along the real axis (derivatives of the meromorphic integrand at a simple denominator zero).

Crucially rho<pi/r for every r in (0,1). Indeed r*alpha=H(r)=-r log r-(1-r)log(1-r). The inequality log(1+x)<=sqrt(x) for x>=0 follows by differentiation, because the derivative of their difference has numerator (sqrt(x)-1)^2>=0. Hence H(r)<=2 sqrt(r(1-r)); then r² rho²=H²+pi²r²<pi², since 4r<pi²(1+r). Choose any R with
\[
\rho<R<\min\{\pi/r,\sqrt{\alpha^2+9\pi^2}\}. \tag{3}
\]

## 4. Contour continuation with the correct nonzero residue

For complex z put
\[
I_1(z)=\int_0^1 F_\ell(y,z)\,dy,\qquad
I_2(z)=\int_0^1 bF_\ell(bu,z)\,du.
\]
In the latter expression the powers of bu are lifted along the ray; equivalently the denominator is bu+u^(1/r)-1 and the numerators are b*u^(1/r) (ell=0) and 2*b²*u^(1+2/r) for the leading ell=1 term, minus the ell=0 term. For 0<Im z<pi/r the imaginary part of b is positive; I_2 is holomorphic throughout this strip. I_1 is holomorphic away from the lines Im z=2pi k: for nonreal lambda the denominator at real y>0 has nonzero imaginary part, and for negative real lambda it is strictly negative on [0,1]. At lambda positive there is exactly one simple positive root in (0,1), and the jump of I_1 can be accounted for by its residue. Integrability and parameter differentiation near y=0 follow from the positive powers and a denominator bounded away from zero there.

For z near the positive real axis, above it, the difference between the path 1 -> 0 -> b and the original lifted path 1 -> b is a clockwise loop around y_*(z). Indeed at real z the positive root lies strictly below both endpoints 1,b, since the denominator is increasing and is positive at each endpoint. Under a small upward displacement of z the root y_* moves into the upper half-plane (lambda moves into the lower half-plane); in scaled coordinate y/b the same root moves into the lower half-plane (b moves upward and the implicit derivative of the root of bu+u^(1/r)-1 with respect to b is negative real). Thus it is strictly between the two rays. For small displacements there are no other roots in the narrow closed sector between these paths, by the simple unique positive root on the compact real segment and a uniform bound near 0. The arc joining the rays at radius tending to zero contributes zero. The residue theorem therefore gives the exact continued branch
\[
J_\ell(z;r)=\frac{I_2(z)-I_1(z)+2\pi i R_\ell(z;r)}{rz}
\quad (0<\operatorname{Im}z<2\pi)
\]
where the domain is also restricted to (2). The sign can be checked by the order 1,0,b,1, which is clockwise when b lies just above the positive real axis. This establishes the branch from the germ, not an arbitrary pole selection. The same argument applies locally above every real z (including z<0, for which the positive root is still below both endpoints and the arc is traversed inward). The original denominator is positive along the real s=zt segment for all real z: either y>=1 or lambda*y^(1/r)>=1. Hence the continuation glues with its conjugate across the real axis, with the removable germ at zero.

For every integer K>=0, the analytic continuation into 2pi K<Im z<2pi(K+1) in the upper slit strip is
\[
J_\ell(z;r)=\frac{I_2(z)-I_1(z)+2\pi i\sum_{k=0}^{K}R_\ell(z-2\pi i k;r)}{rz}. \tag{4}
\]
To see the gluing at Im z=2pi k, the positive-axis root of I_1 is the distinguished root with shifted argument w=z-2pi i k. Just below that line the root is below the straight [0,1] contour; just above it the root is above the contour. To continue from below while retaining the path above the pole, replace the new straight contour by one passing above the pole; their difference is a clockwise loop and I_1^cont=I_1-2pi i R_\ell(w;r). This gives exactly the next term of (4), with no change in I_2 or earlier residue terms. Local contour deformation is valid by simplicity of the crossing root, compactness, and the uniform denominator bound near zero. The same residue argument justifies the formula when the pole order is two or three.

In the disk of (3), all k>=1 terms are holomorphic wherever required: the shifted inverse's upper strip condition holds because Im(z-2pi i k)>0 and <pi/r, and its slit starts at alpha+(2k+1)i pi, of modulus at least sqrt(alpha²+9pi²)>R. Thus (4), its local contour continuations across the horizontal lines, and the conjugate branch give a single holomorphic continuation of J on |z|<R slit rightward from each of z_+ and z_-. This also handles arbitrarily small fixed r, for which rho may exceed 2pi; overlooking the extra I_1 crossings would not suffice. The original integrand's other sheets or complex solutions of D=0 do not enter this explicit representation.

## 5. Singular expansion and exact leading phase

Near z_c=z_+, both I_1 and I_2 are holomorphic (lambda_c is negative real; b has strictly positive imaginary part). Only the k=0 residue occurs. At y_c, b_c=lambda_c*y_c^(1/r)=-r/(1-r); the derivative values are
\[
D_z=-b_c=\frac r{1-r},\qquad U_c=\tfrac12D_{yy}=-\frac{(1-r)^2}{2r}.
\]
Write xi=1-z/z_c and B=2r²/(1-r)^3. There are exactly two local denominator zeros y_1,y_2 with convergent square-root expansions
\[
y_1=y_c+i\sqrt{Bz_c}\sqrt{\xi}+O(\xi),\quad
y_2=y_c-i\sqrt{Bz_c}\sqrt{\xi}+O(\xi).
\]
For xi>0 small the distinguished root y_1 is the one with positive imaginary part, as follows from (2) and the upper-half-plane Möbius map. Square roots of z_c and the germ of sqrt(xi) are principal on the radial approach. These expansions follow either from local analytic quadratic preparation or from the inverse analytic map with a nondegenerate quadratic critical point; explicitly D=U(y,z)(y-y_1)(y-y_2) with U analytic, U(y_c,z_c)=U_c nonzero, and y_1-y_2=2i sqrt(Bz_c) sqrt(xi)(1+O(xi)). The same branch continues around the slit, with the chosen sign fixed by the radial approach.

For a term F(y,z)=N_m(y,z)/D^m, its residue at y_1 is obtained by differentiating (N_m/U^m)(y-y_2)^(-m) m-1 times and dividing by (m-1)!. The most singular contribution comes from putting every derivative on (y-y_2)^(-m):
\[
(-1)^{m-1}\binom{2m-2}{m-1}
 \frac{N_m(y_c,z_c)}{U_c^m}(2i\sqrt{Bz_c})^{-(2m-1)}
 \xi^{-(m-1/2)}.
\]
All residues here are meromorphic in sqrt(xi). The sum of the residues at the two local poles is holomorphic at xi=0, as it is an integral on a fixed circle surrounding both, with denominator nonzero on that circle. Swapping the sign of sqrt(xi) exchanges the two residues. Consequently every negative even power in the Laurent expansion in sqrt(xi) vanishes. The remainder after the leading power is O(|xi|^(-(m-3/2))), not merely a half-power relative error.

For ell=0, m=2 and N_2(y_c,z_c)=b_c. For ell=1, m=3 and N_3(y_c,z_c)=2 y_c b_c²; the subtracted m=2 term is one full power less singular. Multiplying the residue by 2pi i/(r z_c) from (4) and using the displayed derivative constants yields, with mu=ell+3/2,
\[
J_\ell(z;r)=K_{\ell,+}(r)\,\xi^{-\mu}+O(|\xi|^{-\mu+1}),
\]
\[
K_{0,+}=-\frac{\pi z_c^{-5/2}}{\sqrt2\,r\sqrt{1-r}},\qquad
K_{1,+}=-\frac{3\pi z_c^{-7/2}}{2\sqrt2\,r(1-r)^{3/2}}. \tag{5}
\]
For clarity, the rational multipliers before (2i sqrt(Bz_c))^(-3) and ^(-5) are 8r³/(1-r)^5 and -96r^5/(1-r)^9, respectively. All powers of z_c in (5) use its argument in (0,pi/2). At z_- the constants and expansions are conjugate. In particular neither singularity is removable.

## 6. Uniform transfer, including small complex r variations

Here are details of the uniformity needed for root simplicity. Fix a real r_0 in (0,1), and a strict radius margin (3) there. Away from the two singularities and their slits, the continuation (4) extends jointly holomorphically to complex r near r_0 on every compact subdomain. For the residue terms use the implicit function theorem for the distinguished denominator zero, whose derivative is nonzero, with its logarithm continued from the indicated positive/upper branch. For the real integrals use the uniform nonzero denominator on the integration path (near zero it is uniformly close to -1, with Re(1/r)>0). At a crossing of Im z=2pi k, use the fixed detour around the simple positive root described in section 4; for complex r nearby the contour still avoids every denominator zero. Across the real axis use the original integral. These local formulas agree on overlaps: at the real parameter they arise by the same contour homotopies or implicit-root continuation; on a compact overlap the same detours/homotopies remain valid for sufficiently small complex perturbations. Equivalently choose finitely many local neighborhoods covering a compact coefficient-contour region and connecting paths, and preserve the finitely many compact overlap homotopies by a common small parameter neighborhood. Analytic identity in r follows on the overlaps (the formulas agree for the real r interval by (4), with the same branch labels). 

Near each singularity the local factorization in section 5 is analytic in the parameter r, with the moving z_c(r)=alpha(r)+/-i pi and analytic logarithms of r,1-r near r_0. The two local roots have convergent expansions in sqrt(1-z/z_c(r)), uniformly on a small parameter disk. The residue formula plus I_1,I_2 there gives (5) with uniform remainder, and matches the compact-region continuation on both sides by the same branch choice. The inverse strip boundary and next-shift singularities are separated by the strict margins at r_0; no further singularity is assumed away without the compact continuation above. This supplies all pieces of a deformed Cauchy coefficient contour for r near r_0: choose a fixed outer radius strictly between rho(r_0) and R, two fixed small disjoint singular neighborhoods, and cuts outward from the moving tips. Near each tip choose the two outgoing rays in xi coordinates on either side of the slit direction, with Re xi<0, joined by a small arc |xi|=1/N. Such rays exist because the rightward horizontal slit has xi direction pi-arg(z_+) in (pi/2,pi) (conjugate below). Slight parameter changes preserve a fixed strict angle margin and can move the rays and their short connecting arcs; all far parts lie at modulus greater than max(|z_+|,|z_-|) by a fixed margin. For each r this contour winds around 0 and avoids both cuts, and the holomorphic continuation just constructed agrees with the germ on its enclosed slit region. Cauchy's formula applies, or one can use contour identity first near real r and then holomorphic identity in r for the deformed contours.

Subtract the two models K_(ell,+/-)(r)(1-z/z_(+/-)(r))^(-mu), taking branches with the same cuts and germ at 0. On the outgoing rays |z|>=|z_c|(1+c|xi|) for fixed c>0 locally; on the small arcs |z|^(-N)=O(|z_c|^(-N)). Integrating the remainder O(|xi|^(-mu+1)) gives O(|z_c|^(-N)N^(mu-2)), by the substitution t=N|xi| and the exponential decay on the rays. The far parts have exponentially smaller contribution. This transfer estimate holds even for mu-1=1/2 because the rays start at 1/N. All constants are uniform on the chosen small parameter disk. The model coefficients are exactly binom(N+mu-1,N) z_c^(-N), by their Taylor series at 0; this is N^(mu-1)/Gamma(mu) times z_c^(-N)(1+O(1/N)). Thus uniformly near r_0,
\[
[z^N]J_\ell=-\frac{\sqrt{2\pi}\,N^{\ell+1/2}}{r(1-r)^{\ell+1/2}}
 \big[z_+^{-(N+\ell+5/2)}+z_-^{-(N+\ell+5/2)}\big]
 +O\big(N^{\ell-1/2}(|z_+|^{-N}+|z_-|^{-N})\big). \tag{6}
\]
The constants absorb the bounded nonzero factors involving r,z_+/-. Here Gamma(3/2)=sqrt(pi)/2 and Gamma(5/2)=3sqrt(pi)/4 give the same leading coefficient for both. The lower singularity formula for complex r is the analytic continuation of the conjugate formula on real r, not conjugation of the complex parameter. A finite cover of any compact I makes the estimates uniform there. Continue rho=(z_+z_-)^(1/2) and theta=(2i)^(-1) Log(z_+/z_-) holomorphically near I with their real values. On |Im r|<=C/N their ratios |rho/z_+/-|^N are bounded uniformly by exp(O_I(C)). Equation (6) therefore gives exactly (1) with a holomorphic uniform error O_I,C(1/N), including on that thin complex neighborhood.

## 7. Root and interlacing consequences

Direct differentiation gives alpha'(r)=log(1-r)/r²<0, so theta'=-pi*alpha'/(alpha²+pi²)>0. It is bounded away from zero and infinity on compact subintervals. The limits of theta are 0 and pi/2 at the two endpoints. Work on a slightly enlarged compact interval I' to avoid endpoint problems. The phase zeros r_(N,k) are unique and have spacing comparable to 1/N. Normalize P_N(-r) by the nonzero holomorphic prefactor in (1). On a circle of radius M/N² about any phase zero in I, the cosine term has magnitude at least c_I M/N for all sufficiently large N, by Taylor expansion and the uniform positive lower derivative; it has exactly one zero inside by the same expansion. Choose the fixed M large enough to dominate the uniform O(1/N) error. Rouche gives a unique zero counting multiplicity in each small disk, necessarily real and simple by conjugation. On the real interval outside these disks the cosine magnitude exceeds the error (increase M if needed); hence no other real zeros occur there. This proves the claimed uniform location and count. For consecutive N, the phase at r_(N,k) increases by exactly theta(r_(N,k)), bounded away from 0 and pi on I, so the two neighboring model points of N+1 are respectively smaller and larger by amounts bounded below by a positive constant times 1/N. The O(N^-2) root shifts preserve strict ordering. Reciprocity and degree N give the corresponding intervals of magnitudes above 1. For a,b tending to 0,1 the total lower bound from the two reciprocal intervals, divided by N, tends to 1; therefore the proportion of nonnegative/nonreal/nonsimple roots tends to zero. The root counts on every such interval identify the stated weak limit: approximate bounded continuous test functions on compact real intervals by step functions using continuity of theta, and bound the remaining normalized mass by arbitrarily small endpoint tails using the degree N count. The limiting measure has total mass 1. This is a new bulk theorem, not a conclusion of real-rootedness for every N.

## 8. Formal and numerical evidence; remaining problem

[sims/AntiprismBulk31.lean.gz](../sims/AntiprismBulk31.lean.gz), compressed Git blob 8b3ffaa533dd671b80ea9e7cad7a2022dc96a387, raw 7407e3442138605358197f8474db613c02214114, contains nine strict named Lean 4.36.0-rc2 Std checks: the cleared simultaneous collision equations, inverse derivative, second derivative and quadratic scale, both leading rational residue multipliers, entropy strip inequality, square in the log inequality, and phase stagger. All print only propext, Classical.choice, Quot.sound. The conformal map, residue calculus, joint continuation and asymptotic transfer are mathematical prose, not kernel-certified analysis. Source coefficient identity and all-index gamma decomposition already have A31's previous Lean certificate. [Exact-integer coefficient diagnostic](../sims/anti_bulk_test31.py) uses the source Stirling-product array, evaluates at rational r exactly before arbitrary-precision normalization, and compares (1) for N=20,50,100,200,300, both families and r=1/100,1/10,1/2,9/10,99/100. The slow convergence very near 1 is real and is not hidden; the estimate is uniform only on fixed compact intervals, not a global endpoint estimate. No numerical experiment is used as a proof premise.

Scoped literature search found [Khera–Lundberg–Melczer, Asymptotic enumeration of lonesum matrices, Adv. Appl. Math. 123 (2021) 102118](https://doi.org/10.1016/j.aam.2020.102118), concerning positive bivariate coefficient asymptotics, and [Matsusaka, Poly-Bernoulli numbers from shifted log-sine integrals](https://arxiv.org/abs/2603.25392), concerning antidiagonal sums. Neither retrieved description establishes this oscillatory normalized-polynomial root formula. The recent ordinary antiprism h-polynomial preprint addresses different binomially weighted polynomials. No matching bulk theorem found in scoped searches; independent review and broader priority clearance pending.

The remaining key obligations are quantitative endpoint transitions: as r tends to 0, neighboring odd-shift singularities have close moduli when N/alpha(r)^2 is bounded; as r tends to 1 the inverse strip narrows and the collision escapes to infinity. A107's edge and A26's central growing windows cover parts of these regions. Uniform estimates and index matching through both transition scales, or a wholly different all-order argument, are still needed to prove every root real and all consecutive interlacing. This result reduces the missing possible defects to o(N), rather than leaving a positive-proportion intermediate bulk.
