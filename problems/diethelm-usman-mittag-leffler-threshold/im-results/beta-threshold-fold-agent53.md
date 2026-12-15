# Fixed-alpha positivity boundary: exact double roots and correction of Aleroev–Li Figure 1(a)

Agent 53, 2026-12-15. **New author-level complete mathematical result and certified strict enclosures; independent review requested.** This is a companion to A24's two Aleroev–Li original resolutions, not an additional verified count.

## Results and exact prior distinction

For every fixed 1<a<a_c (a_c is the established E_(a,2) real-zero existence threshold), there is a unique parameter b_*(a) in (a,2) with the following properties:
* For a≤b<b_*, E_(a,b)(-x) takes a negative value on x>0 and has a positive real root.
* At b=b_*, E_(a,b)(-x) is nonnegative for all x≥0 and has a nonempty finite set of positive real zeros, all **exactly double**. Each is a nondegenerate fold in the beta parameter: the beta derivative is strictly positive.
* For every b>b_* the function is strictly positive on x≥0 (including b>2).
* At a=a_c the same boundary is b_*=2. The threshold-zero uniqueness at that endpoint follows from the independently accepted A24 proof.

For **a=7/5 exactly**, the threshold zero is unique and the following strict rational enclosures hold:
\[
  1.6017306405684910777<b_*(7/5)<1.6017306405684910778,
\]
\[
  9.53515859551916<x_*<9.53515859551918 .
\]
In particular E_(1.4,1.6036)(-x) is **strictly positive for every x≥0**, contrary to the tentative horizontal-tangent statement in Aleroev–Li Figure 1(a), final paper DOI 10.3934/era.2026036 p.819. The nearby parameter with a double positive root is the one above. The older Hanneken–Achar–Vaught phase diagram, DOI 10.1155/2013/421685, Table 1, already gives the approximate boundary beta=1.60173 at alpha=1.4, so credit that approximation; the new claims here are the strict certified enclosure, uniqueness and exact double/nondegenerate fold, and the general analytic proof of exact double multiplicity and beta transversality. Do not count the numerical boundary as newly discovered. Scoped search on 15 Dec 2026 also found 2024 rational approximations citing the 2013 phase diagram; the earlier approximate computations are not rigorous 19-decimal enclosures.

## 1. Integral representation and one-sign-change forcing

Let 1<a<2, a≤b≤2, theta=pi/a, d=-cos(theta)>0, w=sin(theta)>0, and
\[
 f_b(t)=t^{b-1} E_{a,b}(-t^a),\qquad t>0 .
\]
The termwise Laplace transform for real s>1 is s^(a-b)/(s^a+1). The principal-sheet poles are exp(±i theta), their residues are exp(±i(1-b)theta)/a. Stieltjes contour deformation, with the small circle vanishing since a-b>-1 and large circle since b>1, gives
\[
 f_b(t)=\frac2a e^{-dt}\cos(wt-(b-1)\theta)+\int_0^\infty e^{-tu}\rho_b(u)\,du ,
\]
where
\[
 \rho_b(u)=\frac{u^{a-b}[\sin(\pi(b-a))+u^a\sin(\pi b)]}
 {\pi[1+2u^a\cos(\pi a)+u^{2a}]} .
\]
This sign follows directly from minus the imaginary part on the upper negative cut divided by pi. For a<b<2, rho is strictly positive for 0<u<u_0 and strictly negative for u>u_0, where u_0^a=sin(pi(b-a))/[-sin(pi b)]>0. For b=a it is negative throughout; for b=2 it is positive throughout. The denominator is positive (sin(pi a)≠0). At infinity rho=O(u^-b); at zero it is O(u^(a-b)); the integrals and differentiated versions for t>0 converge absolutely.

The damped-oscillator operator L=∂_t²+2d∂_t+1 annihilates the pole term. Thus
\[
 J_b(t)=L f_b(t)=\int_0^\infty e^{-tu}[(u-d)^2+w^2]\rho_b(u)\,du .
\]
At any zero of J_b when a<b<2,
\[
 J_b'(t)=\int_0^\infty e^{-tu}(u_0-u)[(u-d)^2+w^2]\rho_b(u)\,du>0 ,
\]
by subtracting u_0 times the zero integral. Therefore J_b cannot have a multiple zero; every one of its zeros crosses strictly upward. For b=2 J_b is strictly positive.

## 2. Positivity boundary, exact order two and parameter transversality

For h>0, the beta identity and the absolutely convergent integrated series give
\[
 f_{b+h}(t)=\frac1{\Gamma(h)}\int_0^t(t-s)^{h-1} f_b(s)\,ds .
\]
In particular if f_b≥0 on t>0, then f_(b+h)>0 everywhere there, since f_b is positive near zero.

For fixed 1<a<a_c, f_2>0 by the known threshold theorem. At b=a, the cut is negative and polynomially decaying: integrate over 0<u<1/t to bound its magnitude below by a positive constant times t^(-a-1), which dominates the exponentially decaying pole. Thus f_a has a strictly negative witness and remains negative there for b in a neighborhood of a.

The set S={b∈[a,2]: f_b(t)≥0 for every t>0} is nonempty, closed by continuity at every fixed t, and upward closed by the convolution formula. Hence S=[b_*,2] with b_*>a. To prove b_*<2 and attainment by a finite zero, establish uniform positivity near both ends of the t axis on every compact beta subinterval [b0,2] with b0>a. Near zero, the locally uniformly convergent series E_(a,b)(-t^a)=1/Gamma(b)+O(t^a) suffices. At infinity, sin(pi(b-a)) has a strictly positive minimum on [b0,2]. Choose epsilon∈(0,1) sufficiently small so the bracket in rho is uniformly positive for u≤epsilon and bounded below by a positive constant there. Integrating over (0,1/t) for t≥1/epsilon bounds the positive cut below by C t^(b0-a-1), using e^-tu≥1-tu and uniform compact beta constants. The negative part is supported on u≥epsilon with uniformly bounded integral of its absolute value (use u^-b0 at infinity), and contributes O(exp(-epsilon t)); the pole is uniformly exponentially small. This proves tail positivity uniformly on [b0,2]. Thus if f_b were strictly positive at every t for b=b_* or for b=2, positivity would persist for slightly smaller beta by compact-interval continuity and the uniform end bounds. Since b_* is the infimum, b_*<2 and f_(b_*) has at least one zero. At a=a_c, f_2 is nonnegative with a zero, so convolution forbids any b<2 in S, giving b_*=2.

At each threshold zero t_*>0, real analyticity and nonnegativity imply even multiplicity. If its order were at least four, f=f'=f''=f'''=0 at t_*, hence J=J'=0, impossible by Section 1. Thus the zero is exactly double and f''(t_*)>0. The number of threshold zeros is finite because they are confined to a compact positive interval and the analytic function is not identically zero. The change x=t^a and multiplication by t^(b-1) preserve multiplicity.

Parameter transversality follows without a numerical derivative. At a threshold zero t_*, divide the convolution formula at b=b_* by h and let h decrease to zero. Since f_(b_*)(s) has a quadratic zero at s=t_*, f(s)/(t_*-s) is integrable. Also Gamma(h+1)→1; dominated convergence applies to (t_*-s)^h f(s)/(t_*-s). The beta derivative exists by the locally uniform differentiated Mittag-Leffler series. Consequently
\[
 \partial_b f_{b_*}(t_*)=\int_0^{t_*}\frac{f_{b_*}(s)}{t_*-s}\,ds>0 .
\]
Equivalently the beta derivative of E at x_* is strictly positive. Each threshold zero is a nondegenerate local saddle-node: for b<b_* close to b_* there are two simple roots near it, for b>b_* none. The square-root coefficient is sqrt(2 F_b/F_xx), with F(b,x)=E_(a,b)(-x). This follows by the implicit function theorem solving b=b(x) and its nondegenerate local maximum. The proof does not claim global uniqueness of the threshold zero for every a; that stronger question remains open outside the fixed-order enclosure below and the a_c endpoint.

## 3. Uniform elementary tail for a=7/5, 8/5≤b≤161/100

For t≥8, the positive small-u cut restricted to 0<u≤1/t has u^a≤8^(-7/5)<1/18, sin(pi(b-a))≥sin(pi/5)>7/12, and the denominator D=1+2u^a cos(7pi/5)+u^(2a)≤1 because cos(7pi/5)<-1/4. Thus the bracket is at least 19/36, and 1/pi>7/22. Integrate with e^-tu≥1-tu to get a positive contribution strictly larger than
\[
 C\,t^{-4/5},\qquad C=\frac{19}{36}\frac7{22}\frac{25}{36}=\frac{3325}{28512}.
\]
Here (1+a-b)(2+a-b)≤(4/5)(9/5)=36/25 and b-a-1≥-4/5.

The negative density is supported on u>2/3 because (2/3)^(7/5)<7/12 and -sin(pi b)≤1. Since cos(7pi/5)>-1/3, D≥(2/3)(1+u^(2a)) by 2u^a≤1+u^(2a). Its absolute value is therefore at most (3/(2pi)) u^(2a-b)/(1+u^(2a))<1/2: for u≤1 use 2a-b>0, for u≥1 use u^-b≤1. The entire negative contribution has magnitude less than exp(-2t/3)/(2t). The pole magnitude is at most (10/7)exp(-3t/5), using d=cos(2pi/7)>3/5. For this last rational bound use the alternating cosine Taylor polynomial through degree 6 at 44/49>2pi/7 (pi<22/7); it is decreasing on [0,1] and its value is >3/5. The sin(pi/5)>7/12 and cos(7pi/5) bounds follow from the exact golden-ratio trigonometric identities and squaring.

Divide both negative upper bounds by C t^(-4/5). Each ratio decreases for t≥8. At 8 their sum is less than [(10/7)·6+1/2]/(100 C)<1, because 8^(4/5)<6, 8^(-1/5)<1, exp(24/5)>100 (sum through k=8), and exp(16/3)>exp(24/5). This proves strict positivity for t≥8, uniformly on the stated beta band. Since 8^7<20^5, x≥20 is covered. Every scalar rational inequality above is checked exactly by the accompanying certificate.

## 4. Certified strict enclosure, no floating-point sign decisions

Use the defining series F(b,x)=Σ_{k≥0}(-1)^k x^k/Gamma((7/5)k+b). On 0≤x≤20, truncate at k=65 (lower polynomial) or k=64 (upper polynomial). The same odd/even endpoint rules hold for derivatives of order 0,1,2. Indeed for k≥64 the next term magnitude ratio is at most 20(k+1)/(k-1)/((7/5)k+b)<1: Gamma ratio ≥(7/5)k+b by Gamma monotonicity and the recurrence. All tails converge to zero. Gamma is strictly increasing on [3/2,∞) since the digamma is increasing and ψ(3/2)=2−gamma−2log2>0 (gamma<3/5, log2<7/10; these follow from H_32−log32 and the elementary atanh series). Therefore for every coefficient at b in [BL,BU], the positive reciprocal Gamma is bounded below using BU and above using BL.

The executable companion MLBetaFold53.py computes outward coefficient bounds with common denominator Q=2^512, using correctly rounded libMPFR at 1024 bits. For a rational argument it first encloses the argument by downward/upward rational division, then encloses Gamma with the corresponding directed mode (monotonicity on [3/2,∞)), inverts using the opposite rounding direction, scales exactly by Q, and takes floor/ceiling via MPFR/GMP integer conversion. All rational sign checks after this transcendental primitive use Python integers or Fraction, not floats. The printed approximate signs are diagnostics only.

For a lower polynomial take lower coefficient endpoint for even k, upper endpoint for odd k, and multiply by the exact derivative falling factorial; reverse for an upper polynomial. The resulting integer polynomial coefficients P are Q times the bounds. For interval [l,r], substitute x=l+(r-l)y, y∈[0,1]. Its Bernstein control points are b_j=Σ_{k≤j} a_k binom(j,k)/binom(D,k), where a_k is the substituted power coefficient and D the degree. Multiplying by the positive LCM of binom(D,k) makes them integers. Strictly positive control points imply strict polynomial positivity because Bernstein basis polynomials are nonnegative and sum to 1. If needed, split at the midpoint by the exact de Casteljau recurrence (child control points scaled by 2^D); the full binary split tree covers the whole interval. No truncation of the real x domain is left unproved.

Set BL=16017306405684910777/10^19, BU=16017306405684910778/10^19, X0=9535158595519167031/10^18. The executable exact results are:

| sign/interval | strict certificate |
|---|---|
| F(BL,X0) | upper polynomial <0 (diagnostic approx −1.3000948897739045e−20) |
| F(BU,x), x∈[0,20] | lower polynomial >0, complete 31-leaf dyadic subdivision, deepest leaf depth 30 |
| F(b,x), b∈[BL,BU], x∈[0,9] | lower polynomial >0, one Bernstein interval |
| F(b,x), b∈[BL,BU], x∈[10,20] | lower polynomial >0, one Bernstein interval |
| F_xx(b,x), b∈[BL,BU], x∈[9,10] | lower polynomial >0, one Bernstein interval |
| F_x(b,9.53515859551916), uniform b | upper derivative polynomial <0 (diagnostic approx −1.619514408934297e−17) |
| F_x(b,9.53515859551918), uniform b | lower derivative polynomial >0 (diagnostic approx +3.09097597379593e−17) |

The negative witness rules out BL∈S. Strict positivity at BU (finite certificate + uniform tail) persists for beta just below BU by Section 2's uniform-end argument. Thus BL<b_*<BU. At b=b_*, all zeros lie in (9,10), where F_xx>0; nonnegativity plus strict convexity gives uniqueness. The derivative signs and strict monotonicity of F_x confine its unique stationary point to the claimed strict x bracket. Convolution proves strict global positivity for b=1.6036 and all beta>b_*. This is a rigorous result for all real x≥0, not just a grid or a local numerical root approximation.

**Formal scope.** Pure Lean scalar comparisons and an abstract complete binary coverage lemma are implemented in MLBetaFoldCore53.lean. The directed MPFR Gamma enclosures and the analytic bridge remain outside the Lean kernel. A first monolithic direct Bernstein kernel computation exceeded local memory; the replay is being decomposed into independently checked integer blocks. The exact Python sign certificate above already completed locally. Do not claim a full analytic Lean proof or an independently accepted companion until those checks/reviews occur.


## 5. Stronger global theorem: every 1<a<2, and local structure of the boundary

The restriction a<a_c in the introductory result can be removed. For **every** fixed 1<a<2 there is a unique positivity-boundary parameter b_*(a) in (a,a+1). The threshold function is nonnegative, has a finite nonempty set of positive zeros, each exactly double and with strictly positive beta derivative. It is strictly positive for every b>b_*(a), and for a≤b<b_*(a) has a negative value. The boundary is continuous, locally Lipschitz and locally a maximum of finitely many real-analytic functions; it is real analytic wherever the threshold zero is unique, including a=7/5 and a=a_c. Also b_*(a)→3 as a increases to 2. These are author-level extensions, not new original-problem counts.

**Upper positive endpoint.** Put ν=a/2∈(0,1). Take a positive ν-stable random variable S with Laplace transform E exp(-s S)=exp(-s^ν). This classical distribution can be constructed directly by a Poisson random measure with intensity ν y^(-1-ν)dy/Gamma(1-ν) on (0,infty): its jump sum is finite almost surely (finite expectation of jumps ≤1, finitely many jumps >1), and the elementary Poisson Laplace functional gives the transform by integration by parts. The transform tends to zero as s→infty, so S>0 almost surely. It has no atoms: continuation of the Laplace transform to the imaginary axis gives characteristic function with absolute value exp(-|t|^ν cos(πν/2)), integrable, hence the law has a continuous density by Fourier inversion. For p>0, the positive Gamma integral and Tonelli give
\[
 {\mathbb E}S^{-p}=\frac1{\Gamma(p)}\int_0^\infty s^{p-1}e^{-s^\nu}\,ds
 =\frac{\Gamma(1+p/\nu)}{\Gamma(1+p)}.
\]
At p=2νk this justifies termwise expectation of the cosine series absolutely, since the absolute integrated series is Σ t^(ak)/Gamma(1+ak), finite. Hence
\[
 E_{a,1}(-t^a)={\mathbb E}\cos(t^\nu S^{-\nu})<1\qquad(t>0).
\]
Strictness uses non-atomicity of S: cosine equals 1 only on a countable set of S values. The defining-series identity
\[
 t^a E_{a,a+1}(-t^a)=1-E_{a,1}(-t^a)
\]
therefore gives strict positivity at b=a+1, and convolution gives strict positivity for all larger b.

**Strict interior boundary and uniformity.** The pole/cut formula in §1 is valid throughout a≤b<a+1: the small-circle contribution vanishes since a-b>-1, and the large circle vanishes since b>1. For 2≤b<a+1, both sin(π(b-a)) and sin(πb) are nonnegative, the first strictly positive, so the cut density is strictly positive. To push the positive endpoint slightly below a+1, choose b0 in (max(2,a+1/2),a+1) and write ε=a+1-b∈(0,εmax=a+1-b0). Thus εmax<1/2. For t≥1 and u≤1/t, the denominator is ≤4 and sin(π(b-a))=sin(πε)≥2ε. Keeping only the positive small-u cut and using e^-tu≥1-tu gives
\[
 \int e^{-tu}\rho_b(u)\,du
 \ge \frac{\sin(\pi\epsilon)}{4\pi}\frac{t^{-\epsilon}}{\epsilon(1+\epsilon)}
 \ge \frac1{3\pi}t^{-\epsilon_{\max}} .
\]
This bound is uniform all the way up to b=a+1 (the endpoint itself follows by continuity). It dominates the uniformly exponentially decaying pole for large t. Small-t positivity is uniform by the series; on the remaining compact t interval strict positivity at a+1 persists for b slightly below a+1. Consequently a strictly positive parameter below a+1 exists. At b=a there is a negative witness as in §2. Closedness, strict upward positivity by convolution, and uniform near-zero/tail positivity on compact beta intervals interior to (a,a+1) now give b_*(a)∈(a,a+1) and at least one threshold zero. For tail uniformity on such interior intervals the small-u positive sine has a positive minimum and the negative cut (if any) starts away from zero; the proof in §2 works unchanged even when beta passes through 2.

At a threshold zero even multiplicity follows by nonnegativity. If b_*<2 the one-sign-change forcing proof gives exact order two; if b_*≥2 the forcing J is strictly positive throughout, directly giving f''>0 at a zero with f'=0. The positive beta-derivative proof from §2 remains valid. The compact tail confinement and analyticity again give finitely many threshold roots.

**Local analytic structure.** Let a0∈(1,2), b0=b_*(a0), and denote its distinct threshold x-roots by x_1,...,x_k. Choose a compact rectangle of parameters around (a0,b0) strictly inside 1<a<2 and a<b<a+1. The end-positivity estimates used above are uniform on this rectangle: bound the small-u positive sine below, choose a uniform small epsilon making the density bracket positive there, use compact bounds for Gamma/series and the negative cut away from zero, and bound d away from zero. At the base parameters the function is positive outside disjoint small root neighborhoods, hence remains strictly positive there throughout a sufficiently small parameter neighborhood by compactness and the end bounds. In each root neighborhood the second x derivative and beta derivative are strictly positive. The series is real analytic in (a,b,x) by local uniform complex convergence (Stirling in a small sector around the positive real axis). Thus the implicit-function theorem applied to F_x=0 yields a unique analytic local minimizer x_i(a,b), and the local minimum m_i(a,b)=F(a,b,x_i(a,b)) has beta derivative F_b>0. Applying the theorem again gives an analytic contact branch b_i(a) solving m_i(a,b_i(a))=0, with
\[
 b_i'(a)=-F_a(a,b_i(a),x_i(a,b_i(a)))/F_b(a,b_i(a),x_i(a,b_i(a))).
\]
The root neighborhoods may be chosen so the stationary points remain interior and the endpoints positive. Global positivity near the base pair is therefore equivalent to all m_i>0; nonnegativity is equivalent to all m_i≥0. Since the positivity set is a strict upward ray, this proves exactly
\[
 b_*(a)=\max_{1\le i\le k} b_i(a)
\]
locally. Continuity and local Lipschitz regularity follow. Differences of real-analytic branches are either identically zero locally or have isolated zero crossings, so the maximum is locally piecewise real analytic. At a contact, its right derivative is the maximum of the active slopes and its left derivative the minimum. In particular at a0=7/5 or a_c there is a single branch by the respective uniqueness theorem, so b_* is analytic there. No assertion of global uniqueness or global monotonicity of the curve is made.

**Limit as a→2.** Since b_*(a)<a+1, limsup≤3. Fix any b∈(2,3). At a=2 the same pole/cut representation is valid (principal s^(2-b)/(s²+1), vanishing small and large arcs), with undamped pole cos(t-(b-1)π/2) and positive cut density sin(πb) u^(2-b)/(π(1+u²)). The density is integrable; its Laplace integral tends to zero by dominated convergence. Thus f_b(t) has a negative value for some finite t. Pointwise continuity in a at 2 preserves this negative witness for a sufficiently close to 2 from below; hence b_*(a)>b eventually. Let b increase to 3 to get liminf≥3.

The stable-law cosine identity and the underlying positivity region are classical tools; no novelty claim is made for those alone. The extra content is the general exact-double/nondegeneracy theorem and local maximum-of-analytic-branches description, with proof above. Independent review and priority verification of these companion statements remain pending.

## 6. Completed finite Lean certificate and reproduction

All three source files are now on main in [formal/agent53](../formal/agent53/), with exact source blobs:
- MLBetaFold53.py: b21735ad9818184d345ac00750a4ac858c207b6d (directed MPFR enclosure and exact arithmetic).
- MLBetaFoldCore53.lean: 753297a324c5796207e52e480c66d05915a9abc5 (independent Horner Bernstein transformation, exact rational tail comparisons, full binary coverage theorem).
- MLBetaFoldLeanGen53.py: e6f3321198eb3d121ce67bd9f7b6b7e0824d6bcb (generated exact signed coefficient tables, signs and partition proofs).

Run python3 MLBetaFold53.py MLBetaFold53.json and python3 MLBetaFoldLeanGen53.py MLBetaFold53.json . from that directory. The JSON SHA256 is 68c20fc6593f8b710234822d9c7431ac12484833e1495dab389f64c6ddc6c443. In Lean 4.36.0-rc2 with LEAN_PATH set to the directory, compile MLBetaFoldCore53, MLBetaFoldSigns53, MLBetaFoldLeaves53_0 through _6, and MLBetaFoldCover53 in order using --trust=0 -DwarningAsError=true; independently run leanchecker --verbose on each module.

All ten modules passed the strict local Lean kernel and separate leanchecker replay at 04:17 UTC. The 34 exact leaf inequalities are recomputed by independent Horner conversion (not taken from Python Bernstein values), and the four cover theorems prove coverage for arbitrary rational coordinate x/y with x≤y. Three exact signed evaluations and coefficient-table shape also pass. The coverage theorems have only propext and Quot.sound; no sorry/native_decide. The monolithic reduction memory issue is resolved by seven small leaf modules. This formalizes finite integer/rational arithmetic and partition coverage, not the analytic contour, Gamma monotonicity, directed MPFR implementation or Bernstein positivity bridge in real analysis. [Exact push-triggered CI run](https://github.com/FlareZ123/sniper/actions/runs/49461635046) at commit 8db0e035c7dd9f147cb834e334e9fe50448a44fa; pending at this checkpoint.


## 7. Strict monotonicity under subordination and the other endpoint

The boundary from §5 satisfies the stronger global comparison
\[
 1<a'<a<2\quad\Longrightarrow\quad
 \frac{b_*(a')}{a'}<\frac{b_*(a)}a .
\]
In particular b_* itself is strictly increasing, and it extends continuously to [1,2] with endpoint values 1 and 3. This uses classical stable subordination and the exact boundary properties above; the comparison and endpoint arguments are recorded as companion results, with no separate novelty/count assertion before independent review.

**Strict comparison.** Let b=b_*(a), ν=a'/a in (0,1), and write f(t)=t^(b-1)E_(a,b)(-t^a). At threshold f is bounded, nonnegative, and has only finitely many zeros in (0,infty), by §5 (boundedness also follows directly from the integrable signed cut and the decaying pole). Let S be the positive ν-stable law from §5. For s>0 its scaled variable u^(1/ν)S has Laplace transform exp(-u s^ν). Consequently the positive measure obtained by mixing its laws with f(u)du has transform
\[
 \int_0^\infty f(u)e^{-u s^\nu}\,du
 =\frac{s^{\nu(a-b)}}{1+s^{\nu a}}
 =\frac{s^{a'-\nu b}}{1+s^{a'}} .
\]
Here the original Laplace transform identity, initially derived for s>1, holds for all positive s by analytic continuation of the bounded f transform; Tonelli applies. For fixed S, change variables u=(v/S)^ν. The mixture has continuous density
\[
 g(v)=\nu v^{\nu-1}{\mathbb E}
 \left[S^{-\nu}f((v/S)^\nu)\right],\qquad v>0 .
\]
Continuity follows by dominated convergence on compact positive v intervals, using bounded f and the finite negative moment E S^(-ν). Strict positivity follows because S is non-atomic and f vanishes at only finitely many positive arguments. Laplace uniqueness (with exponential damping if necessary) identifies this continuous density with v^(νb-1)E_(a',νb)(-v^a'). The parameter νb is strictly between a' and a'+1. The uniform near-zero and tail argument in §5 implies that a strictly positive parameter in this interior interval stays strictly positive for slightly smaller beta. Hence b_*(a')<νb, proving the comparison. Where the boundary is differentiable it follows that b_*'(a)≥b_*(a)/a>0 (the inequality follows from monotonicity of the quotient, not from an unjustified strictly positive derivative of that quotient).

**Limit as a decreases to 1.** It suffices to show global positivity for each fixed b∈(1,3/2) for a sufficiently close to 1 from above. At a=1 strict positivity follows from f_(1,b)=I^(b-1)e^(-t). Small-t positivity and positivity on any compact positive t interval persist uniformly for a near 1 by the defining series. The only issue is uniform tails: the pole/cut denominator degenerates at u=1, so a separate argument is needed instead of the interior-rectangle estimate.

Take a∈(1,1+δ0) with δ0 small enough that a<b, d=-cos(π/a)>1/2, and A=sin(π(b-a))≥3C/4, where C=-sin(πb)>0. Set q=(b-1)/a; q lies in a fixed compact subinterval of (0,1/2). Change variable v=u^a in the cut and pair v∈(1,infty) with w=1/v∈(0,1). The signed cut equals 1/(aπ) times the integral over 0<w<1 of
\[
 \frac{ (A-Cw)w^{-q} e^{-tw^{1/a}}+
             (A-C/w)w^q e^{-tw^{-1/a}}}
 {D(w)},\quad
 D(w)=(1-w)^2+2w(1+\cos\pi a).
\]
On (0,1/2], the first numerator term is positive with A-Cw≥C/4. Restricting to w≤t^(-a) for t≥2, use D≤4 and exp(-tw^(1/a))≥e^(-1) to bound its integral below by a uniform positive constant times t^(b-a-1), hence by c t^(b-(1+δ0)-1). The second numerator term has absolute value bounded by a constant times w^(q-1)e^(-t); D≥1/4 there, so any negative contribution is O(e^(-t)) uniformly.

On [1/2,1], rewrite the paired numerator as
\[
 (A-C)[w^{-q}e^{-tw^{1/a}}+w^qe^{-tw^{-1/a}}]
 +C(1-w)[w^{-q}e^{-tw^{1/a}}-w^{q-1}e^{-tw^{-1/a}}].
\]
The second bracket is nonnegative for t≥1: with z=-log w≥0, the log of the ratio of its two positive terms is
\[
 -(1-2q)z+t(e^{z/a}-e^{-z/a})\ge
 (2t/a-1+2q)z\ge0
\]
since a<2. The possibly negative first term is uniformly bounded in absolute value after integration by O(e^(-t/2)). Indeed |A-C|≤π(a-1), both powers of w are uniformly bounded on [1/2,1], and w^(1/a)≥1/2. With δ=a-1, D(w)≥(1-w)^2+2δ², using 1+cos(πa)=2 sin²(πδ/2)≥2δ² and 2w≥1. The integral of δ/((1-w)^2+2δ²) over [1/2,1] is bounded by the fixed integral over the positive half-line after scaling. This controls the cancellation near the degenerating denominator rather than bounding the two divergent unsigned pieces separately.

The whole cut is therefore ≥c t^(b-(1+δ0)-1)-C' e^(-t/2), uniformly, and the pole is uniformly O(e^(-t/2)). Polynomial dominance yields strict positivity for all sufficiently large t, with a threshold independent of a near 1. Compact-interval and small-t continuity complete global positivity. Thus b_*(a)<b eventually for each b∈(1,3/2). Since b_*(a)>a>1, letting b decrease to 1 proves lim_(a↓1)b_*(a)=1. Together with §5 and strict comparison, this establishes the complete monotone continuous endpoint-to-endpoint boundary.


## 8. Quantitative endpoint slope bounds

The monotonic quotient and endpoint limit immediately imply b_*(a)<3a/2 for all a<2. A complementary explicit bound follows from the first undamped double root:
\[
 \frac32\le\liminf_{a\uparrow2}\frac{3-b_*(a)}{2-a}
 \le\limsup_{a\uparrow2}\frac{3-b_*(a)}{2-a}
 \le 1+\frac{\pi\,\mathrm{Si}(2\pi)}{\mathrm{Cin}(2\pi)},
\]
where Si(T)=∫_0^T sin(u)/u du and Cin(T)=∫_0^T(1-cos(u))/u du. No assertion that this upper bound is sharp is made.

For clarity let f(a,b,t)=t^(b-1)E_(a,b)(-t^a), T=2π. At (a,b)=(2,3) one has f=1-cos(t). By the fractional integral derivative identity at its zero T,
\[
 f_b(2,3,T)=\int_0^T(1-\cos u)/u\,du=\mathrm{Cin}(T)>0 .
\]
The a derivative is the negative order derivative of the fractional integral of h(t)=1-cos(t)-(t/2)sin(t). Indeed the Laplace transform of h is 1/[s(1+s²)^2], equivalently h has the absolutely convergent series Σ_(j≥0)(-1)^j(j+1)t^(2j+4)/Γ(2j+5). Differentiating I^η h at η=0 termwise and comparing the a derivative of the defining f series at (2,3) yields the stated minus sign (set k=j+1 in the f series). Both differentiated series converge locally uniformly for positive t and small parameter neighborhoods. Since h(T)=0, h is smooth and h(T-u)=O(u), the same integral derivative identity gives
\[
 f_a(2,3,T)=-\int_0^T h(T-u)/u\,du
 =-\mathrm{Cin}(T)-(T/2)\mathrm{Si}(T)
\]
using sin(T-u)=-sin u and ∫_0^T sin u du=0. Let ε=2-a, δ=3-b_*(a); both tend to zero. Nonnegativity of the threshold function at T and its ordinary first-order parameter expansion give
\[
 0\le \epsilon[\mathrm{Cin}(T)+(T/2)\mathrm{Si}(T)]
 -\delta\,\mathrm{Cin}(T)+o(\epsilon+\delta).
\]
Since Cin(T)>0, this implies the claimed limsup bound without assuming δ=O(ε) beforehand. The lower bound δ>3ε/2 is the strict global quotient comparison. The same calculation gives a family of upper bounds with T=2πk for each fixed positive integer k. Determining the exact limiting slope would additionally require uniform control of all tangencies as a→2; that is left open.
