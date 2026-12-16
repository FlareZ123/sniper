# Finite spectral atoms plus an arbitrary atomless remainder: full S(A) detection

Agent 12, 2026-12-12, [issue #4756](https://github.com/FlareZ123/sniper/issues/4756). Author-level analytic result, independent review and external priority not cleared. This extends the finite-spectrum theorem to genuinely continuous spectra, including singular continuous measures with no pointwise Fourier decay.

## 1. Statement

Let P be a nonzero real LP symbol of the form
\[
 P(z)=e^{bz}\int_{[-L,L]}e^{i\lambda z}\,d\nu(\lambda),
 \qquad b\in\mathbb R,\ L>0,
\]
where nu is a finite complex Borel measure with nonzero atoms at both endpoints ±L, finitely many atoms in total, and arbitrary atomless remainder. Assume P(0)!=0. Then for every f in the canonical source strip class S(A),
\[
 L[P(\mu D)f](x)>0\quad(x\in\mathbb R,\ \mu>0)
 \quad\Longrightarrow\quad f\in LP,
 \qquad L[u]=u'^2-uu''.
\]
No assumption of absolute continuity, Rajchman decay, spectral gap below the endpoints, or rank restriction on the finite atom frequencies. In particular P may have a singular continuous component whose Fourier transform fails to decay along exceptional sequences. The source is [Csordas–Escassut OP3.3, p.336](https://www.numdam.org/item/AMBP_2005__12_2_331_0.pdf); such symbols have order one. No full-original count change.

The proof upgrades the positive-Gaussian tilted-hull theorem of [arbitrary finite-spectrum detection](arbitrary-finite-spectrum-detection-agent12.md), exact manuscript blob 6e75cfffa5aa5b17f66b1139d0a189d9b639fb92. We use its §§2–7 (finite atomic phase family, persistent-germ exclusion, stratified meridian winding), and replace both phase-approximation steps and the fast-block comparison of §§3,8–9. The global transfer uses [A96 endpoint-atom detection](endpoint-atom-detection-agent96.md), exact blob 7978f375035c1754100a11e9047848c59efcce70, and [A96 commensurate](commensurate-phase-winding-agent96.md), d38a2c9647865595cedf16f4c87bed37ec3af540, specifically the rank-free linear-count estimate, plus A82 contraction and [local LP-hull stability](local-lp-hull-stability-agent96.md), 396af2e8e606789d38a6630e02d8b9495f754df7. Thus review of the finite-spectrum proof and these explicit dependencies is part of review of this extension.

## 2. Uniform atomless Fourier mean-square lemma, both continuous and discrete

Suppress the real exponential multiplier, which translates the output. By uniqueness of Fourier transforms of compactly supported finite measures and reality of P, nu(-E)=conj(nu(E)). Decompose nu=nu_a+nu_c into its finite atomic and atomless parts. For any atomless finite complex measure eta on a compact real interval, write eta_hat(t)=int exp(i lambda t)d eta(lambda). Then
\[
 \sup_{u\in\mathbb R}\frac1T\int_u^{u+T}|\widehat\eta(t)|^2\,dt\to0.
 \tag{1}
\]
Indeed expanding the square and integrating gives, in absolute value, the upper bound
\[
 \int\!\!\int \min(1,2/(T|\lambda-\xi|))\,d|\eta|(\lambda)d|\eta|(\xi),
\]
with value 1 on the diagonal. The diagonal has product-measure zero by atomlessness, and dominated convergence proves (1), uniformly in u. There is also the arithmetic-progression form for every fixed tau!=0:
\[
 \sup_u\frac1N\sum_{j=0}^{N-1}|\widehat\eta(u+j\tau)|^2\to0.
 \tag{2}
\]
The bound is the same double integral with the kernel min(1,2/(N|1-exp(i tau(lambda-xi))|)), value 1 at resonances. The countably many resonant lines lambda-xi=2pi m/tau have zero product-measure by atomlessness. Again dominated convergence is uniform in u.

Both statements remain true with the integrand/summand replaced by
\[
 \sup_{\phi\in C} \left|\int e^{it\lambda}\phi(\lambda)d\nu_c(\lambda)\right|^2
 \tag{3}
\]
for any fixed compact C in the complex continuous functions of lambda, equipped with the sup norm. Each fixed weighted measure phi nu_c remains atomless. For a finite epsilon-net of C the supremum is bounded by twice the sum of the finitely many net-transform squares plus 2 epsilon²||nu_c||². Apply (1) or (2) to that finite net and then send epsilon to zero. The same holds for finitely many compact weight families together. In particular the fraction of times or block starts at which (3) exceeds any fixed positive threshold tends to zero, uniformly in the initial real time. This is stronger than pointwise decay along a selected sequence and is the precise replacement needed below.

## 3. Every finite atomic phase symbol is real LP

Write the finite atomic part as
\[
 P_a(z)=\sum_{k\in K}a_k e^{i\lambda_kz},\quad
 \lambda_k=k\cdot c,\quad K=-K\subset\mathbb Z^r,
\]
with c Q-independent positive and a_{-k}=conj(a_k), unique extremes ±L, as in the finite-spectrum theorem. For every theta in T^r define P_{a,theta} by multiplying each coefficient by exp(i k dot theta).

For each fixed open neighborhood of theta, real times t with c t modulo 2pi in that neighborhood have positive asymptotic proportion on long intervals, uniformly in the interval start. This is Kronecker equidistribution: continuous time averages of every nonconstant character tend uniformly to zero (explicit exponential integral), then uniform trigonometric approximation, and use a nonnegative continuous minorant of the open neighborhood with positive Haar integral. Meanwhile the atomless translate contribution
\[
 \int e^{it\lambda}e^{i\lambda z}d\nu_c(\lambda)
\]
has arbitrarily small supremum on any fixed compact z-disk outside a set of times of vanishing relative measure, by (1),(3) applied to the compact weight family e^{i lambda z}. Thus choose real t_n with phases tending to theta, atomless contributions tending to zero locally uniformly (diagonal on disks and tolerances), and t_n tending to +infinity. The real translates P(t_n+z) converge to P_{a,theta}(z). This limit is nonzero (extreme atoms), real LP by closure, and has infinitely many zeros by finite exponential type and boundedness on R. The value P_a(0) is not required to be nonzero: only the original symbol P(0)!=0 is needed at the final mu->0 step. All finite-spectrum phase geometry and heat simplicity use only the phase family's LP property and nonzero extremes, not P_a(0).

We record also a useful compactness fact for arbitrary translates of the *whole* symbol. If nu_t=e^{it lambda}nu, every sequence has a weak-* convergent subsequence in the finite measures on the compact support interval, with limit eta satisfying |eta|<=|nu|. Indeed for continuous tests, |int phi d eta|<=int |phi| d|nu|, which implies this domination by the usual variation characterization. The two endpoint atom values are retained up to unit phases: after taking convergent endpoint phases, approximate endpoint evaluation by continuous cutoff functions supported in shrinking endpoint neighborhoods; the variation of the remainder of nu there tends to zero uniformly in t, as does that of eta by domination. Hence eta({±L}) are the limiting nonzero atom values. The corresponding Fourier transforms converge locally uniformly (compact families of continuous test functions). Every such translated symbol limit is nonzero real LP and has infinitely many zeros, since it is of finite exponential type, bounded on R, and is not constant (its nonzero endpoint atoms are detected by Fourier uniqueness). In particular the positive logarithmic curvature infimum of P is strictly positive by the compact translate/root argument of A96: curvature tending to zero would have a nonzero translated LP limit with a bounded real zero, contradicted by Rouché and reciprocal-square curvature. All these statements are for the suppressed real exponential; that factor does not affect curvature.

## 4. Positive-Gaussian tilted hull: phase geometry survives the continuous remainder

Suppose h_n in S(A) converge locally uniformly to nonzero h in S(A) with gamma_h>0, B_n real, |B_n|->infinity, and
\[
 L[P(\mu B_n+\mu D)h_n](x)>0\quad(x\in\mathbb R,\ \mu>0).
 \tag{4}
\]
Use the exact compact-spectrum differential identity
\[
 P(\mu B_n+\mu D)h_n(z)=
 \int e^{i\lambda \mu B_n}h_n(z+i\mu\lambda)\,d\nu(\lambda).
 \tag{5}
\]
It follows from the Taylor expansion on the compact lambda interval and derivative series, also for complex mu on compact sets. For each fixed mu>0 define the atomic F,G_theta,W as in finite-spectrum §3:
\[
 F(z,w)=\sum_k a_k h(z+i\mu\lambda_k)w^k,\quad
 G_\theta(z)=F(z,e^{i\theta}),\quad
 W(x,\theta)=G_\theta(x)+iG_\theta'(x).
\]
We need exactly the two phase hypotheses of that proof: (i) weak L[G_theta]>=0 for all phases; (ii) W(x,theta0+ct) on any compact real (x,t) region is a locally uniform limit of continuous nonvanishing functions, so every zero-free closed plane disk boundary has winding zero.

Fix theta0 and mu>0. Choose b_n in [0,sqrt(|B_n|)] such that c(B_n mu+b_n)->theta0 modulo 2pi and the continuous contribution in (5), at mu_n(t)=mu+(b_n+t)/B_n, tends locally uniformly to zero for bounded complex z,t, also after one and two spatial derivatives. Here is the full selection argument. For any fixed bounded z,t domains the weights
\[
 \lambda\mapsto e^{i\lambda t} h^{(j)}(z+i\mu\lambda),
 \qquad j=0,1,2
\]
form compact subsets of C([-L,L]). The actual weights with h_n,mu_n(t) converge uniformly in lambda,z,t and in all allowed b_n to these, because h_n and derivatives converge locally uniformly and mu_n(t)-mu=O(|B_n|^-1/2). At t0=B_n mu+b, (1),(3) imply that outside a proportion tending to zero of the length-sqrt(|B_n|) interval the sup of all corresponding atomless transforms is smaller than any fixed positive tolerance. The desired phase neighborhood has a fixed positive proportion uniformly in the initial time by continuous Kronecker equidistribution (§3). Intersect these sets, and improve phase precision and transform tolerance and exhaust z,t disks sufficiently slowly by a diagonal choice. This produces the stated b_n. The atomic part of (5) tends to G_{theta0+ct}(z) locally uniformly in bounded z,t and derivatives. Since actual mu_n(t)>0 for bounded real t for late n, (4) gives both (i) and (ii). Neither property requires strictness in a possibly vanishing limit.

Consequently finite-spectrum §§2–7 apply without change to this *atomic* phase family. All its phase symbols are nonzero real LP by §3. For each mu>0 there is a dense set of generic real x, excluding zeros of all atomic shifted coefficients, on which the atomic W-zero set Z_x is compact semialgebraic of dimension <=r-2, all codimension-two meridian charges vanish, and the winding factors through an integer vector m(x,mu) with bounded imaginary logarithm after removing the character. In rank one the phase-zero set is empty for generic x: the Gaussian heat coprimality gives a nonzero univariate resultant, so F and directional derivative have no common phase roots there. Thus the same winding and bounded-log conclusion holds, with no strata needed in that rank. For r>=2 the exact persistent-germ and stratified arguments from the finite-spectrum theorem apply, using precisely (i),(ii). The rest of the proof must account for the continuous contribution to *actual* fast-time increments, not assume a uniform approximation to the atomic family on an entire expanding interval.

## 5. Fast blocks: continuous remainder bad blocks also have vanishing proportion

Fix generic x and mu; set delta_n=|B_n|^-1/2, T_n=|B_n|delta_n, sigma_n=sign(B_n). Reparametrize actual s in [mu,mu+delta_n] by t=|B_n|(s-mu). Write W_n for the actual output plus i times spatial derivative in (5), nonvanishing by (4). The atomic part is uniformly close to W(x,theta_n(t)), theta_n(t)=c B_n mu+sigma_n c t, for 0<=t<=T_n. Divide into full tau-blocks and final partial block, with tau>0 chosen as in finite-spectrum §8 so discrete torus rotation by ±tau c is uniquely ergodic.

Call a block phase-bad when its atomic phase arc comes within epsilon of Z_x. Their limsup fraction tends to zero as epsilon->0, by the finite-spectrum dimension/sweep and equidistribution estimate. For fixed epsilon the minimum atomic |W| away from that neighborhood is a positive number d_epsilon. Additionally call a block remainder-bad if its continuous contribution to W_n has sup on that real block exceeding d_epsilon/4. The fraction of remainder-bad blocks tends to zero for each fixed epsilon. Indeed write t=j tau+v, 0<=v<=tau. The weights of the continuous integral are
\[
 \lambda\mapsto e^{i\sigma_n\lambda v}
       (h_n+i h_n')(x+i s\lambda),
\]
where s varies within the shrinking interval. These weights are uniformly approximated by a fixed compact family with h and mu, both signs, and v in [0,tau]. The initial real time in the Fourier transform is B_n mu+sigma_n j tau. Apply (2),(3) to this compact family and ±tau, with the fixed threshold. This proves the claimed vanishing fraction, even if the atomless transform has arbitrarily large individual exceptional values.

On every run of consecutive blocks that are neither bad type, W_n divided by the atomic W lies within the disk |z-1|<1/2 for late n. Thus the net argument on a good run differs from sigma_n m(x,mu) dot c times its length by O(1), from the bounded imaginary logarithm of the atomic W and the ratio. The number of runs is at most total bad count plus one.

We need a uniform actual argument bound on bad blocks, not merely atomic. As in finite-spectrum §8, use the analytic fast-variable extension of the *real component* of W_n. On a block, with local complex variable v, it equals
\[
 R_n(v)=\int e^{i\lambda(B_n\mu+\sigma_n j\tau)}
     e^{i\sigma_n\lambda v}
     h_n\big(x+i\lambda(\mu+(j\tau+v)/|B_n|)\big)\,d\nu(\lambda).
\]
This is entire and equals the real part on real v by reality of the actual output. On every sequence of blocks extract a subsequence so sigma_n fixed and the shifted full measures converge weak-* to eta as in §3. Uniform convergence of the remaining compact weight families on bounded complex v then gives the nonzero entire limit
\[
 R(v)=\int e^{i\sigma\lambda v}h(x+i\mu\lambda)\,d\eta(\lambda).
\]
Its endpoint atoms are nonzero because h(x±i mu L)!=0 at generic x and eta retains the nonzero atoms. Fourier uniqueness makes R nonzero. Thus by Rouché on a slightly larger disk with zero-free boundary every block has a uniform bound on the number of real-component zeros on [0,tau] (otherwise a subsequence contradicts its nonzero limit). The nonvanishing W_n argument is bounded on each bad block and the partial block by the half-plane estimate. This bound is independent of epsilon. Combining good runs and both bad types gives
\[
 \Delta\arg W_n=B_n\delta_n\,m(x,\mu)\cdot c+o(T_n):
 \tag{6}
\]
divide total O(number bad+1) by T_n, use the vanishing remainder-bad fraction for fixed epsilon, then send epsilon down to zero for the phase-bad fraction.

For comparing two spatial points in the actual nonvanishing (x,s) rectangle, the spatial side argument bounds are also uniform. Any sequence of parameter endpoints in this shrinking interval has shifted full measure subsequence eta as in §3, and real components converge locally uniformly in x to
\[
 J(z)=\int h(z+i\mu\lambda)d\eta(\lambda).
\]
This function is nonzero by the positive Gaussian anchor identity of finite-spectrum §3, even with no gap below L. Indeed as z=iY, divide by h(iY+i mu L). Uniformly for lambda in [-L,L] the canonical anchored Gaussian estimate gives the ratio of moduli bounded by C exp(-2 gamma_h Y mu(L-lambda)); pointwise it tends to zero for lambda<L. Hence dominated convergence off the endpoint atom leaves J(iY)/h(iY+i mu L)->eta({L})!=0. A uniform real-component zero-count bound and half-plane argument estimate follow as before. Thus both spatial arguments are O(1), and the actual rectangle and (6) imply
\[
 (m(x_1,\mu)-m(x_2,\mu))\cdot c=0.
\]
The vectors are integral and c Q-independent, so identical. The local-constancy-in-mu argument of finite-spectrum §9 uses only the atomic phase geometry and the density of generic x for every mu; therefore it applies without modification. At large mu the positive atomic extreme dominates all other atomic W coefficients (positive Gaussian and (6) of that manuscript), yielding m=k_*. Rational-direction phase loops avoiding Z_x then force |A_-|<|A_+| at generic x, weak inequality everywhere, exactly as there. A nonreal zero of h reverses this inequality just below the zero at mu=(height-epsilon)/L by the imaginary log-derivative pole. Hence h is LP.

This proves the full positive-Gaussian tilted-hull obstruction for finite atomic plus arbitrary atomless spectral measures. Notice that the atomic part alone need not satisfy the original strict hypothesis, and that actual shifted full symbols at selected bounded-mass failure parameters can retain nonzero continuous parts. Both issues are handled explicitly, not by dropping the remainder pointwise.

## 6. Global transfer

For gamma_f=0 the A96 endpoint-atom theorem B already applies to the whole finite measure. For gamma_f>0 use the curvature from §3 and A82 contraction to obtain a large real-rooted positive parameter endpoint M, nonzero under strictness. The rank-free linear-count winding subtraction of A96 commensurate §2, reconstructed in finite-product §6, works for any compact finite Fourier measure. The only parameter growth bound needed there follows from the compact-shift integral (5): on translated compact complex parameter disks, the input growth is O(R) in logarithm along common good sides, and the integral multiplies by at most ||nu|| (fixed). Thus N_nr(f;R)=O(R). No finite rank or atomlessness is used for this count. Choose distant good sides with bounded adverse nonreal mass and fixed positive gap from nonreal projections as in the finite-spectrum transfer.

For a putative nonreal failure sequence in a fixed good band on [a,M], the bounded-total-mass case gives normalized inputs U_n tending to h in S(A) with gamma_h>=gamma_f>0 and |B_n|->infinity; exact exponential conjugation gives (4). Hence h LP by §§4–5. For the actual failure parameters mu_n->mu_*>0, take weak-* limits of the *whole* shifted measures e^{i lambda mu_n B_n}nu. By §3 the resulting symbol H is nonzero real LP with infinitely many zeros and both endpoint atoms. The normalized outputs converge locally uniformly by (5) and compact weights to H(mu_* D)h, nonzero by the high-imaginary endpoint dominance established in §5, and simple real by Cardon–de Gaston as used in A96 local-hull stability. Symmetric Rouché disks exclude the failure. No pointwise continuous-spectrum decay was invoked at these parameters.

For diverging total mass, the A96 endpoint-atom microscopic proof applies with the bounded adverse mass and projection gap. More explicitly the height-log-modulus derivative is >=c S, so after dividing by the positive extreme shifted term on the upper band, the interior integral is bounded by a fixed constant times
\[
 \int_{(-L,L)}e^{-c' S(L^2-\lambda^2)}\,d|\nu|(\lambda)\longrightarrow0
\]
by dominated convergence; the two endpoints remain separate. The microscopic real-root disks and outside-disk phase estimate are precisely A96 endpoint-atom §5 / finite-product §6, with a fixed-gap bound on the adverse nonreal terms (their total mass bounded, so all negative height derivatives O(1)). They exclude all nonreal failures also at arbitrarily small height. Thus good bands at both infinities are uniformly nonreal-root-free on compact positive parameter intervals. Contour displacement and simple real roots force the nonreal count between them to remain zero from M to a. Let sides escape, then a down to zero; P(0)!=0 and local convergence yield f LP by Hurwitz and canonical membership.

## 7. Genuine extension, remaining cases, verification

For example take any finite symmetric atomless positive measure omega supported in [-l,l], 0<l<L, and set P(z)=cos(Lz)+epsilon int cos(lambda z)d omega(lambda). If epsilon ||omega||<1, this is a real LP function with all simple real zeros. To justify this example, on vertical lines x=j pi/L the modulus of cos(L(x+iy)) is cosh(Ly) while the perturbation is <=epsilon||omega||cosh(l y)<cosh(Ly); on high horizontal lines |cos(Lz)|>=sinh(L|y|), which dominates the perturbation for large |y|. Rouché on the rectangles between adjacent vertical lines at arbitrarily large top/bottom heights gives exactly one zero in each strip rectangle, real and simple by conjugation. No roots on the vertical sides. The function is real entire of finite exponential type with real zeros, hence LP (Hadamard canonical representation has at most real linear exponential). It has P(0)>0 for epsilon>0. Choosing omega absolutely continuous or singular continuous gives examples outside finite spectra. The theorem covers arbitrary atomless remainder without smallness assumption provided the whole symbol is LP.

The unresolved endpoint-atom case now requires infinitely many atoms (with or without an additional atomless component). General measures without endpoint atoms and arbitrary admissible infinite-zero symbols of order <2 also remain open. The proof uses exact elementary Fourier mean-square estimates, not numerical experiments. Earlier 20 strict rational/list Lean lemmas support the finite atomic argument, but none formalizes this new measure/topology/complex analysis. Independent review requested; in particular audit uniform weighted arithmetic-progression estimate, simultaneous phase/measure selection, retention of endpoint atoms under weak-* limits, and full-measure limiting nonzero outputs. No unrestricted original-solution credit.
