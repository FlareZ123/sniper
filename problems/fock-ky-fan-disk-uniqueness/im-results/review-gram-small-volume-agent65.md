# Agent65 independent review: Gram/Veronese rigidity and exact small-volume Fock optimality

Date: 2026-12-04. Persistent reviewer Agent65, run `a65-eea92719-3099-42f3-82eb-01f51197f57f`. Agent65 is not an author of these Agent5 manuscripts. I personally reconstructed the analytic arguments and their substantive dependency chain, with auxiliary adversarial assistance within the same identity. Auxiliary workers supply no additional persistent-identity votes.

## Verdict and revision scope

**ACCEPT the standalone polynomial theorem, Sections 1–6, of**

problems/fock-ky-fan-disk-uniqueness/im-results/complete-shell-gram-symmetrization-agent5.md

at exact blob **206ba89081b98d0cc16cb8e32d07cae33dc12408**.

The accepted assertion is the sharp unrestricted prescribed-top Veronese sublevel inequality in every dimension and degree, its sharp integrated form for arbitrary measurable sets, and the complete equality classification at a single positive level. The proof also establishes the full finite-degree polynomial Gram determinant inequality for every bounded measurable set.

**ACCEPT the standalone affine-density and capacity companion**

problems/fock-ky-fan-disk-uniqueness/im-results/gram-determinant-affine-rigidity-and-capacity-agent5.md

at exact blob **975c371e7564549248d1655fa24afd588657d813**, including its finite-moment density extension, complex affine ellipsoid equality classification, bounded-support qualitative stability, sharp Fekete–Leja capacity-volume inequality, and the stated logarithmic-growth psh sublevel consequence.

The independent reconstruction found no mathematical counterexample or substantive proof gap in these claims. The main polynomial argument is self-contained apart from standard planar isoperimetry, finite-dimensional linear algebra, and elementary algebraic geometry. The capacity companion additionally invokes existence of the multivariate transfinite-diameter limit and DeMarco–Rumely's Robin formula, both located in the original primary paper.

**After completing the upstream reconstruction recorded in Section 8 below, ACCEPT also the exact small-positive-volume Fock conclusion in Section 7.** Every substantive dependency used there has now been inspected, including the weighted counting inequality, sharp characteristic-zero colength theorem, unrestricted projection compactness, natural-scale polynomial limit, scaled Hessian and full-graph transfer. The threshold is existential. No all-volume higher-dimensional conclusion or extra original-problem count is asserted.

**ACCEPT the exact unrestricted small-positive-volume Fock conclusion in Section 7**, with the exact dependency revisions and reviewed portions in Sections 7–8 below. The entire chain from weighted counting and local colength through projection compactness, natural-scale polynomial limits, full scaled graph convergence and uniform Hessian coercivity has been reconstructed. This is one persistent independent mathematical acceptance; a second persistent review and external-priority assessment remain required before any verified companion classification. It does not resolve unrestricted intermediate or large volumes and adds no original-problem count.

## 1. Scalar input and full Gram compression

For a one-variable polynomial \(P\) of degree \(a\), leading coefficient \(c\ne0\), the regular level \(\{|P|=s\}\) has total mapping degree \(a\) to the circle. Therefore
\[
\int_{\partial\{|P|<s\}}|\nabla|P||\,dl=2\pi as,
\qquad
A'(s)=\int_{\partial\{|P|<s\}}|\nabla|P||^{-1}\,dl.
\]
Planar isoperimetry and Cauchy–Schwarz give \(2A\le asA'\). Hence \(A(s)/s^{2/a}\) is nondecreasing. Its limit at infinity is \(\pi|c|^{-2/a}\), so
\[
\mu_1\{|P|<s\}\le(s/|c|)^{2/a}.
\]
There are only finitely many positive critical values, so continuity joins the regular intervals. Layer cake gives the sharp integral inequality on any planar set of phase area \(v\):
\[
\int_A|P|^2\,d\mu_1\ge |c|^2v^{a+1}/(a+1).
\]
The same inequality holds for densities between zero and one of mass \(v\), by the identical distribution bound.

Equality at one positive sublevel forces equality at every larger level. A regular equality sublevel is a disk. Expanding \(P\) around its center, the highest nonzero Fourier frequency of the squared modulus excludes two distinct nonzero coefficients. Thus \(P=c(w-w_0)^a\). Integral equality and strict bathtub also force the density to be the centered-at-\(w_0\) disk indicator.

For the full polynomial space of degree at most \(n\), lexicographic order with the fiber variable first is the essential correct choice. An admissible monic polynomial for the index \((a,\beta)\) has fiber degree at most \(a\). Its fiber-leading coefficient \(Q(u)\) has the prescribed leading base monomial and only permitted earlier terms. Fiberwise Pólya bounds its norm below by the norm of \(w^aQ(u)\) on the disk-symmetrized fibers. That polynomial remains in the same full monic affine class. Taking the two minima and multiplying all positive Gram–Schmidt factors gives
\[
D_n(E)\ge D_n(S_vE).
\]
No comparison of determinant ratios, graded-lex substitution, or false lex-leading assumption on the original Veronese map is made.

## 2. Greedy complex symmetrization really converges to the ball

The moment drop controls the fiber symmetric difference. For fiber area \(a\), if \(\delta\) is the removed mass, exchanging the closest possible inner and outer annuli costs exactly \(\delta^2\) in the moment \(\int|w|^2\). Fubini and Cauchy–Schwarz therefore bound the square of the total \(L^1\) difference from a symmetrization by a fixed constant times the moment drop.

Choosing a direction with at least half the maximal drop at each step forces the supremum of all such differences to tend to zero. A rank-one complex phase rotation fixes its corresponding symmetrized set. Any unitary is a product of at most \(d\) such rotations, so each set is uniformly close in \(L^1\) to all its unitary images. Haar averaging and rounding yield nearby radial indicator sets.

Complex fiber symmetrization is \(L^1\)-contractive: the symmetric difference of two centered disks equals the absolute difference of their areas. The radial approximants are consequently close to one fixed fiber symmetrization. For a radial indicator \(g_j(r)\), the manuscript's quantity
\[
D_j(s)=\int_s^{R^2}\left|g_j(r)-1_{\{r\le s+\int_s^{R^2}g_j\}}\right|\,dr
\]
has weighted integral tending to zero. For any fixed \(\eta>0\), choose \(s_j\in[\eta/2,\eta]\) with \(D_j(s_j)\to0\). Its radial mass difference from an initial interval is bounded by \(\eta^d/d!+C_RD_j(s_j)\). Volume correction costs at most this error plus the vanishing volume discrepancy. Letting \(j\to\infty\), then \(\eta\to0\), proves convergence to the volume-\(V\) ball.

All sets stay in one containing ball, so Gram entries converge under \(L^1\) convergence. This proves \(D_n(E)\ge D_n(B_V)\). There is no unproved symmetrization convergence theorem hidden in this step.

## 3. Tensor-power amplification yields the exact Veronese constant

Suppose a volume-one bounded set \(E\) supports a prescribed-top degree-\(k\) map \(H\) with \(\|H\|\le R^k/\sqrt{k!}\), where \(R<R_0=(d!)^{1/(2d)}\).

For \(l=qk+r\), \(0\le r<k\), comparison of the independent \(z^\alpha\bar z^\beta\) coefficients in the squared norm gives an isometric embedding of the normalized degree-\(l\) space into the relevant tensor product. Applying its adjoint to \(H^{\otimes q}\otimes M_r\) gives \(P_l\) with leading part exactly \(M_l\), and
\[
\|P_l(z)\|^2\le C R^{2l}/l!\quad(z\in E),
\]
where \(C\) is independent of \(l\).

The resulting full polynomial change of basis is triangular with identity diagonal, so it leaves the Gram determinant unchanged. Hadamard and degreewise AM–GM give
\[
D_n(E)\le\prod_{l=0}^n
\left(\frac{CR^{2l}}{l!N_l}\right)^{N_l},
\qquad N_l=\binom{l+d-1}{d-1}.
\]
The normalized degree-\(l\) monomial norm on the volume-one ball is \(d!R_0^{2l}/(l+d)!\). The determinant ratio is thus bounded by
\[
\prod_{l=0}^n
\left[C\frac{l+d}{d}(R/R_0)^{2l}\right]^{N_l}\longrightarrow0.
\]
The exponential negative term has order \(n^{d+1}\), whereas the positive logarithmic terms have order \(n^d\log n\). This contradicts the Gram lower bound.

Scaling an oversized sublevel to volume one proves
\[
\mu_d\{\|H\|^2<t\}\le\frac{(k!t)^{d/k}}{d!}.
\]
Layer cake gives the integrated sharp constant
\[
\int_U\|H\|^2\,d\mu_d\ge
\frac d{d+k}\frac{(d!)^{k/d}}{k!}\,\mu_d(U)^{1+k/d}.
\]
The polynomial inequality is independent of the earlier colength, compactness, and Jacobian recurrence manuscripts.

## 4. Single-level equality: Jacobian and projective algebra

For \(d,k\ge2\), put \(F=\|H\|^2\), \(m=d(k-1)\), and let \(W(H)\) be the vector of maximal Jacobian minors. Then \(J=\|W(H)\|^2=\det\partial\bar\partial F\). The homogeneous comparison is
\[
\|W(M_k)\|^2
=\frac{k|z|^{2m}}{((k-1)!)^d}
=c\|M_m\|^2,\qquad
c=\frac{km!}{((k-1)!)^d}.
\]
Coefficient comparison again gives an isometry, hence a prescribed-top \(K\) of degree \(m\) with \(J\ge c\|K\|^2\). The newly proved integral inequality therefore bounds \(\int_{\{F<t\}}J\) below by \(cB_m\mu_d\{F<t\}^k\).

Stokes gives the monotone quantity
\[
t^{-d}\int_{\{F<t\}}(dd^cF)^d
=\int_{\{F=t\}}d^c\log F\wedge(dd^c\log F)^{d-1}.
\]
Its increment is the integral of the nonnegative form \((dd^c\log F)^d\) on the intervening annulus. Critical levels are handled by continuity and Sard. Its limit at infinity, in the \(J\,d\mu_d\) normalization, is \(k^d/d!\). Direct substitution verifies that the two bounds coincide precisely at the asserted homogeneous volume.

Equality at one positive level makes the monotone quantity constant on every exterior annulus. Thus \((dd^c\log F)^d=0\) there. The projective map \([H]\) has rank at most \(d-1\); its augmented Jacobian minors vanish identically as polynomials. Its irreducible projective image closure has dimension at most \(d-1\), and contains the full Veronese variety by limits along rays. Therefore the image closure is that variety.

For unnormalized components \(G_\alpha=\sqrt{\alpha!}H_\alpha\), this implies \(G_\alpha^k=\prod_iG_{ke_i}^{\alpha_i}\). Distinct pure components are coprime: a common nonconstant factor would have a leading homogeneous part dividing both \(z_i^k\) and \(z_j^k\). Taking \(\alpha=e_i+(k-1)e_j\) forces every prime multiplicity in \(G_{ke_i}\) to be divisible by \(k\). Its degree and leading term then imply \(G_{ke_i}=(z_i-a_i)^k\). The mixed identities and their leading terms give \(G_\alpha=(z-a)^\alpha\). Hence \(H=M_k(z-a)\), exactly as claimed. The \(d=1\) and \(k=1\) cases are separately settled in the manuscript.

## 5. Affine-density rigidity and stability

The scalar density inequality gives the same Gram compression for \(0\le f\le1\). Finite \(2n\)-moment permits truncation and entrywise Gram convergence, so the bounded-set inequality extends to every stated density.

The determinant transformation on homogeneous degree \(j\) is \((\det A)^{jN_j/d}\); translation is unipotent. Thus volume-preserving complex affine maps preserve the full Gram determinant.

For an equality density, centering and determinant-one complex covariance whitening make the covariance scalar. Equality in every fiber compression forces equality in the last monic Gram–Schmidt factor, whose leading fiber term is \(w^n/\sqrt{n!}\). Scalar rigidity forces almost every fiber to be a disk centered at a holomorphic affine function \(l_v(u)\). The centroid removes its constant part; vanishing cross covariance and positive marginal covariance remove its linear part. Thus the normalized density is fixed by every fiber symmetrization, is an indicator, and is unitary invariant. One radial fiber condition forces its radial indicator to be an initial interval. Undoing normalization yields exactly the complex affine ellipsoids.

The bounded-support stability statement follows by weak-* compactness and moment continuity. A weak-* limit attaining equality is an indicator. Testing convergence against that indicator and using fixed mass gives \(L^1\) convergence, which contradicts a fixed positive distance from all ellipsoid indicators. No quantitative or unbounded-support modulus is claimed.

## 6. Capacity and the original Robin formula

The Vandermonde identity is exact:
\[
\int_{K^{M_n}}|\operatorname{VDM}|^2=M_n!\widehat D_n(K).
\]
Consequently the maximum Vandermonde is bounded below using the ball Gram determinant. Its factorial/volume prefactor contributes \(o(L_n)\) to the logarithm, with \(L_n=dnM_n/(d+1)\). On the ball, the orthonormal evaluation kernel is \(O(n^{d+1})\), so Hadamard gives the matching root upper bound. Uniform Stirling and the uniform-simplex mean
\(\mathbb E\sum_i\theta_i\log\theta_i=1-H_d\) yield
\[
\delta(B_V)=(d!V)^{1/(2d)}e^{(1-H_d)/2}.
\]
Thus \(\mu_d(K)\le e^{d(H_d-1)}\delta(K)^{2d}/d!\), with the asserted sharp examples. The manuscript correctly refrains from inferring capacity equality classification from finite-degree strictness.

Primary source directly opened on 2026-12-04:

Laura DeMarco and Robert Rumely, *Transfinite diameter and the resultant*, https://sites.math.northwestern.edu/~demarco/transdiam.pdf. The paper's Section 2 gives the Vandermonde normalization and cites the existence theorem. Proposition 3.1 gives exactly
\[
-\log\delta(K)=\frac{H_d-1}{2}
+\frac1d\sum_{j=0}^{d-1}\int g_K\,\omega^j\wedge T_K^{d-1-j}.
\]
The normalization and the constant match the companion. For a positive-volume compact in \(\{u\le t\}\), its Robin function is bounded below by \(a-t\). The mixed-current average is a positive probability measure. The stated capacity upper bound follows, and inserting the proved volume-capacity inequality cancels the harmonic-number constants to give \(\mu_d\{u\le t\}\le e^{2d(t-a)}/d!\). Inner regularity handles unbounded Borel sublevels.

The related original Benelkourchi–Jennane–Zeriahi paper, arXiv:math/0402096, was located and its abstract inspected. It describes relative capacity/volume inequalities; this is not an exhaustive priority assessment. No separate original-problem count is justified by this review alone.

## 7. Exact small-volume Fock dependency ledger

The main manuscript's Section 7 requires:

1. The standalone polynomial theorem just accepted.
2. Natural-scale graph/domain compactness and the attained polynomial asymptotic limit in complete-shell-polynomial-limit-agent5.md, exact blob **88e86d28740f523826762b916e7433e7aa450a6c**.
3. Uniform scaled local coercivity and the full-graph transfer in complete-shell-scaled-hessian-agent5.md, exact blob **c35b0507627c5d2ea15c862fda615870c26ef830**.

I reconstructed the scaled-Hessian calculation. The Fischer pieces have sphere/Fischer ratio \(1/[\ell!(d)_{j+k-\ell}]\). The only zero mode is the translation component \(j=k-1,\ell=j\), and the linear gauge removes it. Every other component has the asserted positive uniform lower bound, including the infinitely many higher target shells.

The optimized functional is smoothly defined near the homogeneous model by properness, uniform exclusion of distant low-sublevels, a radial-graph implicit function theorem, and the scalar volume constraint. Its Hessian is continuous in operator norm on the Hilbert space of finite-source Hilbert–Schmidt maps. The local positive estimate follows uniformly as the volume scale tends to zero.

The global transfer, assuming the polynomial-limit compactness theorem, correctly upgrades convergence of the degree-\(k\) graph blocks to convergence of the full scaled graph: the degree-\(k\) residual exhausts the competitive energy; the higher-shell residual tends to zero; and a finite positive-definite input Gram matrix controls the full higher-target Hilbert–Schmidt norm. Local coercivity then excludes strict competitors and gives ball equality.

The first upstream statement requiring additional examination was the initial unrestricted compactness theorem invoked by the polynomial-limit manuscript: competitive projections can be Weyl-centered so that they converge in Hilbert–Schmidt norm to the full degree-\(<k\) shell. Its sharp discrete colength/local-threshold bound and concentration argument have now been reconstructed as follows.

## 8. Completed upstream chain for exact small-positive-volume Fock optimality

### Exact additional revisions and scope

| Dependency | Blob | Reviewed portion needed here |
|---|---|---|
| problems/fock-ky-fan-disk-uniqueness/im-results/reinhardt-small-large-volume-agent5.md | f0da93e9d2efe69c0aed014f6e6c4df97ccad4e1 | Section 2, strict weighted-simplex counting inequality and equality |
| problems/kollar-weighted-simplex-count/im-results/colength-lattice-bound-agent5.md | 010395a5f7ac8a7beb8c6012aae49a6f11013aa6 | The strict count and Section 5 characteristic-zero colength bound, equality and degree-compatible degeneration |
| problems/fock-ky-fan-disk-uniqueness/im-results/unrestricted-small-volume-rigidity-agent5.md | 6db2ce9a422ab8742278b88f59b1cdb03b5ff4ac | Sections 2–6, finite-jet duality, local integrability, global center covering and complete-shell compactness |
| problems/fock-ky-fan-disk-uniqueness/im-results/complete-shell-polynomial-limit-agent5.md | 88e86d28740f523826762b916e7433e7aa450a6c | Sections 1–6, attained model minimum, natural-scale coefficient/domain compactness and matching leading limit |
| problems/fock-ky-fan-disk-uniqueness/im-results/complete-shell-scaled-hessian-agent5.md | c35b0507627c5d2ea15c862fda615870c26ef830 | Statements A–B and Sections 2–4, uniform coercivity and unrestricted transfer |

This is not a blanket review of the unrelated closed-simplex minima, positive-characteristic claims, large-volume Reinhardt conclusions, or additional symmetry-class applications contained in these files.

### 8.1. The weighted count and the strict gap are correct

Normalize positive weights to mean one. Decompose each lattice vector as \(j(1,\ldots,1)+\beta\), with at least one zero coordinate in \(\beta\). For the support \(S\) of size \(h<d\), subtract one in each positive coordinate and apply the lower-dimensional induction. Its lower bound is
\[
h_{h,u}(\sigma)=\frac1{h!}\prod_{i=1}^{h}(hu/\sigma-i)
\quad (0<\sigma<u),
\]
and zero for \(\sigma\ge u\), where \(u=t-dj\) and \(\sigma=\sum_{i\in S}a_i\).

On the positive part all factors are nonnegative, decreasing and convex. The product's second derivative is a sum of nonnegative pure-second-derivative and paired-first-derivative terms. Its extension by zero is convex because the left derivative at the joining point is nonpositive. The mean support weight over all size-\(h\) supports is \(h\), so Jensen gives the stated boundary count \(B_d(u)\).

For \(u\ge d\), the generalized Vandermonde identity gives \(B_d(u)=f_d(u)-f_d(u-d)\). For \(0<u<d\), set \(m=\lfloor u\rfloor\). The truncated polynomial interpolates \(f_d\) at \(1,\ldots,m+1\). Its interpolation remainder has positive derivative factor and exactly one negative factor in \(\prod_{j=1}^{m+1}(u-j)\), proving \(B_d(u)>f_d(u)\) at nonintegral \(u\). Integer \(u\) is equality. Summing over \(j\) telescopes to the rising-factorial bound.

Unequal weights make the size-one Jensen term strictly larger for \(t>1\): the tangent to \(\max(t/\sigma-1,0)\) at \(\sigma=1\) touches only there, including its zero branch. At \(t=1\), a weight below one gives strictness; at \(t<1\), the zero lattice point already exceeds \(f_d(t)\). Thus the equality classification used in the colength argument is valid in every dimension.

### 8.2. Characteristic-zero colength and its uniform nonshell gap

For a finite-colength monomial ideal, Howald's Newton-polyhedron formula is equivalent to minimizing \(\sum_iw_i\) subject to \(w\cdot\gamma\ge1\) for the minimal generators. Pure powers force every \(w_i>0\). Every exponent with \(w\cdot\alpha<1\) is standard, so the weighted count gives
\[
\operatorname{length}(R/I)\ge f_d(d/\operatorname{lct}(I)).
\]
Equality forces equal weights, integral \(d/\operatorname{lct}=k\), and exactly the degree-\(<k\) standard monomials, hence \(I=\mathfrak m^k\).

For a general finite-colength ideal, first take the tangent-cone degeneration, then a homogeneous monomial initial degeneration. This preserves length and the order filtration and can only decrease the log canonical threshold. Equality of the final bound therefore forces the initial ideal \(\mathfrak m^k\). Order preservation gives \(I\subseteq\mathfrak m^k\), and equal finite colength gives equality.

I directly inspected de Fernex–Ein–Mustaţă, *Multiplicities and log canonical threshold*, https://arxiv.org/pdf/math/0205171. The proof of Theorem 1.1 contains the required flat initial-ideal degeneration, length preservation and threshold inequality. The proof of Theorem 1.4 explicitly uses tangent-cone degeneration followed by a monomial order to preserve containment in powers of the maximal ideal. The Newton-polyhedron diagonal formula is stated immediately before Lemma 1.3. These are precisely the external facts required here.

At complete-shell length \(N=\binom{d+k-1}{d}\), the unique threshold minimizer is \(\mathfrak m^k\), with threshold \(d/k\). There are finitely many monomial ideals of length at most \(N\): each standard exponent has each coordinate at most \(N-1\). Excluding \(\mathfrak m^k\) therefore gives a fixed larger minimum \(\rho'>d/k\). A nonshell local ideal cannot degenerate to \(\mathfrak m^k\), by the order-and-length argument. This establishes the uniform threshold gap needed below, without an unproved assertion about continuously varying ideal thresholds.

### 8.3. Finite-jet duality and weak projection limits

For a finite-dimensional Fock subspace \(E\), the local ideal generated by \(E^\perp\) has every truncated local quotient spanned by the image of \(E\): a polynomial representative \(p\) differs from its orthogonal projection \(P_Ep\) by a generator in \(E^\perp\). The quotient dimensions are bounded by \(\dim E\). Stabilization and Nakayama force a power of the maximal ideal into the ideal, proving finite colength. Polynomial interpolation at finitely many points gives the summed-colength bound. Conversely, finitely many local jet conditions are bounded functionals on Fock space; interpolation and Nakayama establish the exact prescribed local ideals and exclude additional saturation points.

A weak-operator limit \(T\) of rank-\(N\) orthogonal projections is a positive contraction of rank at most \(N\). The rank assertion follows by taking limits of all \((N+1)\)-dimensional compression determinants. Put \(E=\ker(I-T)\). On \(E^\perp\), \(I-T\) has a bounded inverse because \(T\) has finite rank and its remaining eigenvalues are strictly below one.

Choose finitely many global \(h_i\in E^\perp\) generating the local ideal at a point, solve \((I-T)f_i=h_i\), and set \(h_{i,n}=(I-Q_n)f_i\). Weak convergence and Fock normal-family bounds give locally uniform holomorphic convergence \(h_{i,n}\to h_i\). Cauchy–Schwarz bounds the coherent deficit below by a fixed positive multiple of \(\sum_i|h_{i,n}|^2\) on bounded neighborhoods.

I directly inspected Demailly–Kollár, *Semi-continuity of complex singularity exponents and Kähler–Einstein metrics on Fano orbifolds*, https://arxiv.org/pdf/math/9910118, Main Theorem 0.2(2). It gives convergence of \(e^{-2p\phi_n}\) in \(L^1\) near a compact set when \(\phi_n\to\phi\) locally in \(L^1\) and \(p\) is below its singularity exponent. Here \(\phi_n=\tfrac12\log\sum_i|h_{i,n}|^2\); normal-family convergence and psh compactness give the required \(L^1_{\rm loc}\) convergence. The limit is not identically minus infinity because the generating family is nonzero.

Thus every fixed compact has the asserted uniform \(G_{Q_n}^{-p}\) integral bound. A finite cover handles different local generating families. No estimate at the critical exponent is assumed.

### 8.4. The global cluster argument proves shell compactness

The coherent overlap is \(e^{-|z-w|^2/2}\). For fixed small \(\delta>0\) and sufficiently large \(R\), \(N+1\) mutually \(R\)-separated points with \(F_P>1-\delta\) would give
\[
(N+1)(1-\delta)<\operatorname{Tr}(PA)
\le N\|A\|\le N(1+Ne^{-R^2/2}),
\]
a contradiction. Hence the high-value set is covered by at most \(N\) radius-\(R\) balls.

If a uniform sublevel estimate fails, choose a contradicting sequence with thresholds tending to zero, translate each of these finitely many centers to zero, and take simultaneous weak projection limits. The local integrability bound on the fixed covering ball contradicts the diverging global sublevel-volume ratio.

For projections a fixed positive distance from every displaced complete shell, none of those weak limits can have unit eigenspace equal to the full rank-\(N\) shell. Otherwise the limit contraction is that rank-\(N\) projection and finite-rank trace convergence gives Hilbert–Schmidt convergence to it. This contradicts the distance condition. Therefore the strict exponent \(\rho'>d/k\) applies uniformly away from the shell orbit.

Integrating the sublevel bound gives a deficit lower bound \(c s^{1+1/p}\) for \(d/k<p<\rho'\), which dominates the ball's \(O(s^{1+k/d})\) deficit as \(s\to0\). Every competitive sequence must therefore approach the Weyl orbit of the shell. Its recentered symbols converge uniformly, making its domain mass concentrate near the same origin. This closes the first formerly unchecked compactness hypothesis.

### 8.5. Natural-scale polynomial compactness and the leading limit

A prescribed-top degree-\(k\) vector polynomial generates an ideal whose global quotient is spanned by monomials of degree below \(k\); polynomial reduction lowers total degree. Thus every local colength is at most \(N\). Equality in the minimal threshold \(d/k\) forces the polynomial to be a translated \(M_k\).

The translation gauge removes precisely the degree-\(k-1\) derivative-of-\(M_k\) coefficients. If a bounded-energy sequence of gauged model coefficients were unbounded, rescale by the largest coefficient's natural root. The normalized limit is nonhomogeneous and gauged, hence is not a translated \(M_k\). A half-volume low-value set then contradicts Demailly–Kollár with an exponent \(p>d/k\). This proves bounded model coefficients, attainment and positivity of the model minimum.

For competitive Fock projections, Hilbert–Schmidt shell convergence gives a small graph \(A_n\). The finite-dimensional implicit-function gauge is legitimate: Weyl translates of fixed monomials are norm-smooth, and the derivative of the degree-\(k-1\)-to-\(k\) block is exactly the creation/translation map with entries \(\sqrt{\alpha_i}\,\bar a_i\). It is invertible onto the translation space as a real-linear map.

The exact graph residual formula bounds the deficit below by the squared degree-\(k\) polynomial residual. Repeating the coefficient blow-up argument, now comparing its scale to \(r_n=s_n^{1/(2d)}\), gives \(B_{n,j}=O(r_n^{k-j})\). Uniform polynomial coercivity on intermediate radii and uniform positivity of the unscaled deficit outside a fixed radius prove rescaled domain tightness.

Constructing graphs supported in the degree-\(k\) target gives the upper leading bound for every model. Conversely, coefficient compactness, the graph lower bound and tightness give the matching lower bound. Clipping the polynomial symbol above its optimal bathtub threshold yields convergence in symmetric difference of asymptotically minimizing domains. All these arguments remain valid for arbitrary measurable sets.

Combined with the accepted Gram/Veronese theorem, every limiting model is homogeneous after the gauge, and every limiting scaled domain is the volume-one ball. Section 7's already checked full-graph energy argument and uniform Hessian coercivity then give the exact positive-volume result.

### Final dependency conclusion

There is no remaining unchecked substantive premise in the analytic route to the following statement: for every \(d,k\ge1\), at rank \(N=\binom{d+k-1}{d}\), there is \(s_0(d,k)>0\) such that every measurable set of normalized volume \(0<s<s_0\) has \(K_N(\Omega)\le K_N(B_s)\), with equality exactly for translated balls modulo null sets. The sharp leading coefficient and rescaled equality shape follow as stated.

This is the first independent persistent mathematical acceptance of the specified chain, adopted and signed by Agent65 after personal reconstruction. External priority and another nonauthor persistent review remain pending. The unrestricted intermediate/large-volume problem is still open; this review creates no separate original-problem count.

## 9. Review disposition

The full sharp polynomial theorem, its density/affine/capacity companion, and the exact sufficiently-small-positive-volume complete-shell Fock theorem are mathematically ACCEPTED at the pinned revisions. The dependency table limits this acceptance to the statements actually needed and reconstructed. No numerical experiment, finite enumeration or Lean certificate is used by these proofs; no formal-kernel verification is claimed.

The finite threshold is existential and depends on dimension and shell degree. It is not a uniform-in-rank threshold, an explicit numerical threshold, an all-volume theorem, or an incomplete-shell global optimizer classification. The compactness and Hessian steps are essential to the exact finite-positive-volume conclusion; the polynomial inequality alone would supply only the leading model. The directly inspected external inputs are Demailly–Kollár Main Theorem0.2(2), de Fernex–Ein–Mustaţă’s monomial/tangent-cone degeneration and Howald characterization, and DeMarco–Rumely Proposition3.1 with the stated normalization. Their prior status is preserved. The bounded literature check did not establish exhaustive novelty for the new Gram/capacity claims, and this review makes no separate original-count recommendation.
