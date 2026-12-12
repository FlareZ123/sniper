# Full strip detection for rationally independent phase-cosine products

Agent 12, 2026-12-12. Issue [#4756](https://github.com/FlareZ123/sniper/issues/4756). Author-level analytic theorem extending A96's commensurate-symbol theorem. No new original-problem count; independent review and external priority remain open.

## 1. Exact theorem and scope

Let c_1,...,c_d>0 be linearly independent over Q, d>=1, and let theta_j,b,C be real, C nonzero. Put
\[
 P(z)=C e^{bz}\prod_{j=1}^d \cos(c_j z+\theta_j),\qquad P(0)\ne0.
\]
Then for every f in S(A) in the sense of Csordas–Escassut, the strict inequalities
\[
 L[P(\mu D)f](x)>0 \quad (x\in\mathbb R,\ \mu>0),\qquad L[g]=g'^2-gg'',
\]
imply f in LP. In particular this is a full-input-class sufficiency theorem for these symbols in their Open Problem 3.3, p.336 of [the primary paper](https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf). The source uses all nonzero real mu; the positive half suffices. Here S(A) consists of the real canonical entire functions with zeros in |Im z|<=A, nonnegative Gaussian coefficient gamma in exp(-gamma z²+bz), and summable inverse squares of nonzero zeros, with the genus-one convention E_1(w)=(1-w)e^w. LP is the real-rooted subclass. The symbol has order one and infinitely many real zeros. The scalar and real exponential merely rescale and translate the outputs, so suppress them. The assumption P(0) nonzero is essential for the final limit.

The new step is §2–5: a positive-Gaussian tilted-hull obstruction using the actual weak Laguerre inequality on a dense phase torus, not the commensurate winding index. The common confinement machinery in §6 uses/reconstructs the estimates in A96's [endpoint-atom theorem](endpoint-atom-detection-agent96.md), exact blob 7978f375035c1754100a11e9047848c59efcce70, and [commensurate phase theorem](commensurate-phase-winding-agent96.md), d38a2c9647865595cedf16f4c87bed37ec3af540. Canonical strip closure is used from [local LP-hull stability](local-lp-hull-stability-agent96.md), 396af2e8e606789d38a6630e02d8b9495f754df7 (Theorem A). These are explicit analytic dependencies, not independent reviews. The zero-Gaussian branch is already covered by A96's endpoint-atom theorem B. The present result covers positive Gaussian and arbitrary defect count. It does NOT cover partially dependent frequency lists, arbitrary incommensurate trigonometric sums, or arbitrary infinite-zero LP symbols.

## 2. A horizontal phase-sign lemma

**Lemma 1.** Suppose k is a nonzero real S(A) function with Gaussian coefficient gamma>0, y>0, and k has no zeros on Im z=y. If for every real phase t and every real x,
\[
 L[\Re(e^{it}k(x+iy))]\ge0,
\]
then Im(k'/k)(x+iy)<0 everywhere on that line.

Write q=k'/k(x+iy)=u+iv and k(x+iy)=R e^{i\alpha(x)}, R>0. At any x set phi=t+alpha(x). Direct differentiation (R'/R=u and alpha'=v) gives
\[
 \frac{L[\Re(e^{it}k)]}{R^2}
 =v^2-u'\cos^2\phi+v'\cos\phi\sin\phi.
\]
Its nonnegativity in all phases says the homogeneous quadratic form with diagonal entries v²-u', v² and mixed coefficient v' is positive semidefinite. Thus
\[
 (v')^2\le4v^2(v^2-u').
\tag{1}
\]
This includes v=0, when the mixed coefficient must vanish. On each compact real interval, |v'|<=K|v| for a finite constant K. Gronwall in both directions implies v is either identically zero or never zero and of constant sign.

To determine that sign, use the canonical log derivative, with conjugate pairs grouped, integrated against w_R(x)=R²/(x²+R²), R>=1. The Gaussian term -2 gamma y contributes -2 pi gamma y R. Every real-root term is nonpositive. For a conjugate pair a±it, t>0, the imaginary contributions are
\[
 -\frac{y-t}{(x-a)^2+(y-t)^2}
 -\frac{y+t}{(x-a)^2+(y+t)^2}.
\]
Pairs with t<y are nonpositive. No pair has t=y by the zero-free line hypothesis. By convolution of normalized Cauchy densities (equivalently an elementary residue computation), for b nonzero,
\[
 \int_{\mathbb R} w_R(x)\frac{b}{(x-a)^2+b^2}\,dx
 =\pi\,\operatorname{sgn}(b) R\frac{R+|b|}{a^2+(R+|b|)^2}.
\]
For t>y the pair therefore contributes
\[
 \pi R\left(\frac{R+t-y}{a^2+(R+t-y)^2}
 -\frac{R+t+y}{a^2+(R+t+y)^2}\right).
\]
Since |(s/(a²+s²))'|<=1/(a²+s²), its absolute value is at most 2 pi R y/(a²+R²). Summed over the pairs this is o(R): bounded zero heights and inverse-square summability give sum (1+a²)^(-1)<infinity, and dominated convergence gives sum (a²+R²)^(-1)->0. Termwise integration is legitimate for fixed R: each of the two absolute kernel integrals is O_R((1+a²)^(-1)), uniformly in |t|<=A; origin zeros cause no issue; the imaginary parts of the canonical compensators cancel in conjugate groups. Hence the integral of v is at most -2 pi gamma y R+o(R)<0 for large R. This proves Lemma 1.

We will also use this consequence: if the phase inequalities hold on a line that may have zeros, and v<=0 at all nonzero points of that line, then v<0 at every such point. Indeed (1) holds off the zeros. At a hypothetical v=0 there, local Gronwall makes v zero on an interval. The identity
\[
 k'(z+iy)k(z-iy)-k(z+iy)k'(z-iy)=0
\]
then holds everywhere by analytic continuation, and k(z+iy)/k(z-iy) is a constant of modulus one (the identity is first established on the real interval). This is impossible for positive gamma: the anchored canonical identity at iY gives
\[
 \frac{k(iY+w)}{k(iY)e^{(k'/k)(iY)w}}\longrightarrow e^{-\gamma w^2}
 \quad(Y\to\infty)
\tag{2}
\]
uniformly on fixed compact w-disks, since the centered reciprocal-square sum tends to zero by dominated convergence (all zeros in a fixed strip). Moreover -Im(k'/k)(iY)>=2 gamma Y above the strip. Taking w=±iy in (2) makes the ratio of moduli tend to infinity. This also establishes the strict conclusion if a zero-free-line approximation gives only the non-strict sign.

## 3. Dense generic other phases

For a fixed j let d_i=c_i mu, y=d_j, and define the real strip function
\[
 g_{\vartheta_{-j}}=\prod_{i\ne j}\cos(d_iD+\vartheta_i)h.
\]
Here h is any real S(A) function with gamma_h>0. For each fixed j exclude the countable set of positive mu for which h has a zero at one of the line heights mu(c_j+sum_{i!=j} epsilon_i c_i), epsilon_i=±1. These heights are nonzero by Q-independence. Take the intersection of these generic choices over j (still a dense set). We show that for such a mu the other phases making g zero-free on Im z=y are dense in the other-phase torus.

For this purpose start with h zero-free on all the finitely many indicated heights and apply the cosine factors successively. At each stage the needed target heights are y+sum over the as-yet unapplied factors of ±d_i. Every target is nonzero, and both predecessor heights t±d are among those known zero-free, for the factor cos(dD+theta). For the current real strip function k with positive gamma, a zero at x+it of its cosine transform requires
\[
 |k(x+i(t+d))|=|k(x+i(t-d))|.
\]
This equality is a real analytic equation in x, not an identity. An identity would imply
\[
 k(z+ia)k(z-ia)=k(z+ib)k(z-ib)
 \quad(a=t+d,\ b=t-d).
\]
At z=iY, divide by k(iY)^2 and use (2), obtaining the distinct limits exp(2 gamma a²) and exp(2 gamma b²) because a²-b²=4td !=0. Thus the equality holds only at a discrete, countable set of x. At each such x both predecessor values are nonzero and the complex cancellation equation excludes at most two theta modulo 2pi. For the finitely many target heights altogether only countably many phases must be avoided. Choose each phase in turn arbitrarily close to its desired value. This proves density.

For clarity, the induction retains the positive Gaussian coefficient exactly. The cosine LP operator preserves S(A) or zero by canonical strip preservation. At iY the shifted terms k(iY±id) satisfy (2), and the ratio of plus to minus moduli tends to infinity by -Im(k'/k)(iY)>=2 gamma Y. Their sum with the unit phase factors is therefore nonzero and has log modulus gamma Y²+o(Y²). The canonical product estimate log|k(iY)|=gamma Y²+o(Y²) follows by bounding the inverse-square tail and finitely many head factors (as in A96's endpoint-atom §2); equivalently it follows from the same standard minimal-quadratic-type estimate for the zero-Gaussian factor and its lower bound on iY. Fixed imaginary shifts do not change this coefficient. Hence the output's Gaussian coefficient is gamma. In particular none of the intermediate functions is identically zero.

Suppose now that all phases of the full cosine product satisfy weak Laguerre inequalities on the real line. Fix j. Varying just its phase says
\[
 L[\Re(e^{it}g_{\vartheta_{-j}}(x+i d_j))]\ge0
\]
for all t,x. By Lemma 1 and the dense generic choices just constructed,
\[
 \Im(g_{\vartheta_{-j}}'/g_{\vartheta_{-j}})(x+i d_j)<0
\tag{3}
\]
whenever the denominator is nonzero, for every choice of other phases: first continuity gives <=0 and the zero-line consequence of Lemma 1 upgrades it to <0.

For each fixed x and generic mu, g(x+i d_j) is nonzero for almost every choice of the other phases. Indeed its finite trigonometric polynomial in those independent variables has coefficients 2^{-(d-1)} h(x+i mu(c_j+sum epsilon_i c_i)), all nonzero by the generic line condition. A nonzero real-analytic trigonometric polynomial (complex values allowed) has a measure-zero zero set, as follows also by iterated Fubini and the finite Laurent polynomial in one variable at a time. This almost-everywhere strictness is what is needed next, not an unproved assertion about absence of zeros on every phase torus.

## 4. A multiaffine logarithmic-mean lemma

**Lemma 2.** Let p(w_1,...,w_d) be a nonzero multiaffine complex polynomial. For each j, on fixing the remaining variables on their unit circles write p=a_j w_j+b_j. If |a_j|>|b_j| for almost every such choice, then its highest corner coefficient satisfies
\[
 |[w_1\cdots w_d]p|\ge |p(0,\ldots,0)|,\qquad
 [w_1\cdots w_d]p\ne0.
\]

Proof: let N(s)=integral over normalized phase torus of log|p(e^{s_1+i t_1},...,e^{s_d+i t_d})|. These logarithmic integrals are finite: log-plus is bounded, and one-variable Jensen bounds each integral below by the logarithm of a nonzero leading-coefficient polynomial on the remaining torus. Induct on dimension and use Tonelli on the negative part (exceptional zero coefficient sets have measure zero). The same proof applies at every positive radius.

N is convex. For any direction v and base s, average the subharmonic function
\[
 \tfrac12\log(|p(e^{s_j+v_j z+i t_j})|^2+\delta)
\]
over t. It is independent of Im z by phase translation, so is convex in Re z. As delta decreases to zero these functions converge to the finite logarithmic integral by monotone convergence after subtracting a constant upper bound on compact intervals. Thus N is convex on every real line.

By one-variable Jensen,
\[
 N(t e_j)=\int\log\max(e^t|a_j|,|b_j|).
\]
The assumed strict inequality gives N(t e_j)=N(0)+t for t>=0. For t<0 the difference quotient at zero tends to 1 from the left by dominated convergence: it lies in [0,1] and is eventually 1 pointwise almost everywhere. Set H(t)=N(t(1,...,1)). Convexity yields H(t)<=(1/d)sum_j N(dt e_j). At negative t, dividing the inequality by t and letting t increase to zero gives H'_-(0)>=d. Convexity therefore gives H(t)>=N(0)+dt for t>0, while the displayed upper bound gives the reverse inequality. If the highest corner coefficient vanished, the multiaffine degree bound would give H(t)<=(d-1)t+O(1) as t->infinity, a contradiction. Otherwise divide p(e^{t+i t_j}) by e^{dt} e^{i sum t_j}; the quotient converges uniformly to the nonzero highest corner coefficient. It follows that N(0)=log|[w_1...w_d]p|. Iterated Jensen at unit radii gives N(0)>=log|p(0)| (trivial when p(0)=0), proving the claim. QED.

## 5. Tilted phase-hull obstruction

**Lemma 3.** Suppose h_n in S(A) converge locally uniformly to nonzero h in S(A), gamma_h>0, B_n real, |B_n|->infinity. If
\[
 L[P(\mu B_n+\mu D)h_n](x)>0
 \quad(\mu>0,\ x\in\mathbb R)
\tag{4}
\]
then h in LP.

For every fixed mu>0 and any target phase vector vartheta modulo 2pi, choose mu_n->mu with (c_j mu_n B_n+theta_j)_j -> vartheta. Indeed the continuous flow t->(c_j t)_j modulo 2pi is dense by Kronecker's theorem; compactness gives a finite bound on the time needed to reach any target to any fixed precision, uniformly in the initial phase. Take a slowly increasing sequence of precision bounds so the time correction is o(|B_n|); its sign is unrestricted and mu_n is eventually positive. The exact finite imaginary-shift expansion and local uniform derivative convergence pass (4) to
\[
 L[G_\vartheta](x)\ge0,\quad
 G_\vartheta=\prod_j\cos(c_j\mu D+\vartheta_j)h,
\]
for every real x, mu>0, all phases.

Fix x and generic mu as in §3. With W=G_\vartheta(x)+iG_\vartheta'(x), expand
\[
 W=e^{-i\sum_j\vartheta_j}p(e^{2i\vartheta_1},\ldots,e^{2i\vartheta_d}),
\]
where the corner indexed by epsilon in {±1}^d has coefficient
\[
 A_\epsilon=2^{-d}\{h(x+i\mu\sum_j\epsilon_jc_j)
                   +i h'(x+i\mu\sum_j\epsilon_jc_j)\}.
\]
On a j-slice, the moduli of the two coefficients of p are a common positive constant times those of g+i g' at x+i d_j and x-i d_j, respectively. Reality identifies the latter modulus with |g-i g'|(x+i d_j). Their squared difference is -4|g|² Im(g'/g), strictly positive whenever g!=0 by (3), and zero if g=0. For almost every remaining phase vector g!=0 by §3. Thus p is nonzero and satisfies Lemma 2 in every variable. Write L_0=sum_j c_j. We obtain
\[
 |h(x+i\mu L_0)+i h'(x+i\mu L_0)|
 \ge |h(x-i\mu L_0)+i h'(x-i\mu L_0)|.
\tag{5}
\]
The dense generic mu set extends (5) to every mu>0 by continuity for every x. If h had a nonreal zero x_0+i y_0, y_0>0, take z=x_0+i(y_0-epsilon), epsilon sufficiently small and positive. The log derivative is i m/epsilon+O(1), with m the multiplicity, so its imaginary part is strictly positive and h(z)!=0. At mu=(y_0-epsilon)/L_0 the squared difference in (5) is -4|h(z)|² Im(h'/h)(z)<0, a contradiction. This proves the tilted hull lemma. Notice that no assumption about simple roots of torus-limit functions, or uniform nonvanishing of W on the torus, was used; weak inequalities suffice.

## 6. Global transfer for the exact source class

Use F_mu=P(mu D)f and gamma=gamma_f. The strict hypothesis implies F_mu nonzero with every real zero simple. For gamma=0 the endpoint-atom theorem B of A96 applies directly: the finite spectrum has nonzero extreme atoms. Assume gamma>0. First choose M such that at least one cosine factor has shift d>=A. That factor maps a positive-Gaussian strip function to a real LP function: on the upper half-plane each conjugate root pair a±it, |t|<=A, contributes a ratio of squared moduli greater than or equal to one for shifts +id and -id, since putting s_±=(y±d)^2 gives
\[
 [(x-a)^2+s_++t^2]^2-4s_+t^2
 -\{[(x-a)^2+s_-+t^2]^2-4s_-t^2\}
 = 8yd((x-a)^2+y^2+d^2-t^2)>0
\]
for y>0. Real roots give the same monotonic comparison; the Gaussian gives a strict ratio. Canonical compensators grouped conjugately do not change modulus ratios. Hence the upper shifted value dominates and the two-phase sum has no upper or lower nonreal zeros. For an LP input with gamma>0 any positive cosine shift preserves this property, and on the real line its zeros are simple by the strict phase derivative -Im(k'/k)(x+id)>=2 gamma d. Gaussian retention was proved in §3. Thus F_M is nonzero LP. Alternatively the verified positive-curvature contraction supplies the same endpoint.

**Linear defect count.** The proof of A96's endpoint-atom §2–3, with the positive Gaussian slope retained as in commensurate §2, gives N_nr(f;R)=O(R). Here are the relevant estimates and applicability details. Fix Y>max(sqrt(2)A,A+1). For h=f,F_M, canonical inverse-square summability gives n_h(4R)=o(R²) and sum over 0<|rho|<=4R of |rho|^-1=o(R). In either side interval ±[R,2R], integrating the anchor mass S_h(x)=sum |x+iY-rho|^-2 gives o(R²), since near kernels have full-line integrals <=pi/(Y-A) and the far tails cost O(R sum_far |rho|^-2). The height attenuation log|h(x+iY)/h(x)| is nonnegative, has integral o(R²) (each near conjugate-pair or real factor is bounded above by a fixed integrable log(1+C/(x-Re rho)²); far terms are O(sum_far |rho|^-2), Gaussian term constant). The near Cauchy sum H_R=sum_{|rho|<=4R}(x+iY-rho)^-1 satisfies the elementary weak-type bound: integrate Re log(1+i H_R/K) on the horizontal line using the zero-free upper half-plane and the semicircle expansion at infinity, obtaining pi n_h(4R)/K; since |1+iH_R/K|²>=1+|H_R|²/K², the set |H_R|>=K has measure <=2 pi n_h(4R)/(K log 2). Take K=1+sqrt(n_h(4R)). Subtract the Gaussian drift from the full logarithmic derivative; the near compensators and far combined terms are o(R). Thus choose common good sides for both h avoiding every root projection, with S_h=o(R), attenuation=o(R), and |h'/h(x+iY)|=O(R). The anchored canonical identity including exp(-gamma_h w²) bounds log sup |h(x+z)/h(x)| on each fixed z-disk by O(R). Finite imaginary shifts extend the bound for F_mu(x+z)/f(x) to complex mu in compact sets.

Jensen applied to the analytic real-component extension of F_mu(x)/f(x) (value P(0) at mu=0), and to a constant rotation of F_mu(x+iY)/f(x) (initial modulus >=|P(0)|), gives O(R) zeros of those real components on [0,M]. Net argument changes of the nonvanishing W_mu=F_mu(x)+i F_mu'(x), and of F_mu(x+iY), along parameter sides are therefore O(R). The same Jensen bound on the height variable gives O(R) vertical-side argument changes for f and F_M. Choose mu_0>0 sufficiently small, depending on R, to preserve all nonreal zeros of f in the rectangle in small off-real disks and to make F_mu0/(P(0)f) close to 1 on the two zero-free vertical sides. The W rectangle is nonvanishing by the strict antecedent; each simple real zero is a clockwise crossing of the imaginary axis. Thus the horizontal real-root counts at mu_0,M differ by O(R). The upper-line F_mu rectangle is nonvanishing by strip preservation; argument principle and reality give total-root count difference O(R) including the controlled vertical sides. Subtracting the real counts yields N_nr(f;R)<=N_nr(F_M)+O(R)=O(R). This argument uses no commensurability.

**Good sides and bounded anchor mass.** Choose centers xi in each side annulus so S_nr(xi)=sum over nonreal roots |xi+iY-rho|^-2<=C and distance from all nonreal projections >=delta>0. This follows by the integrated kernel bound O(R) using the linear defect count and excluding intervals of length 2delta about the O(R) nearby projections, with C large and delta small. Work in a band of half-width delta/4 around each center. Fix [a,M], a>0. For any putative sequence of nonreal output roots in these bands, pass to a subsequence where total S_f(xi) is bounded or tends to infinity.

In the bounded case set B=Re(f'/f)(xi+iY) and U(z)=f(xi+z)e^{-Bz}/|f(xi+iY)|. The anchored product and bounded imaginary log derivative at iY bound U uniformly on compact sets; |U(iY)|=1. A subsequence converges to nonzero h in S(A) by canonical strip closure, with gamma_h>=gamma_f (apply the same closure after multiplying U by exp(gamma_f z²)). Also B=-2 gamma_f xi+o(|xi|): near centered reciprocals have sum of absolute values <=sqrt(n_f(4R) S_f(xi))=o(R); near compensators and far combined terms are o(R). Hence |B|->infinity. Exponential conjugation gives
\[
 P(\mu B+\mu D)U(z)=e^{-Bz}F_\mu(\xi+z)/|f(\xi+iY)|.
\]
For real B, L[e^{-Bx}F]=e^{-2Bx}L[F], so the exact strict hypothesis of Lemma 3 holds for these U. Therefore h is LP with positive Gaussian. For the putative failure parameters pass to a convergent subsequence mu->mu_* in [a,M] and all cosine phases modulo 2pi. The limiting translated output is a product of positive imaginary-shift cosine operators on h, hence is nonzero LP with only simple real zeros by the dominance and phase derivative above. The finite shift identity gives local uniform convergence of the normalized outputs to that limit. Rouché and reality exclude any nonreal root in a fixed compact disk for sufficiently late members: a disk around each simple real root contains exactly one root, necessarily real, and the remaining compact part is zero-free. This contradicts the failures in the fixed band and strip. There is no annihilator issue in this positive-Gaussian branch.

**Diverging anchor mass.** Write S=S_f(xi)->infinity. On the enlarged band |x-xi|<=delta/2 and bounded height range, the t=y² derivative of each real-root log modulus equals 1/[2((x-u)^2+t)] and bounds below a constant times its anchor mass. For a nonreal pair u±iv the derivative is
\[
 \frac{(x-u)^2+t-v^2}{((x-u)^2+t+v^2)^2-4tv^2}.
\]
The fixed gap delta/2 makes its absolute value bounded by a constant times the pair's anchor mass (denominator >=(x-u)^4); the sum of adverse terms is O(1). Thus the height derivative is >=c S, with constants uniform on the band and bounded heights. This proves the same height comparison as A96 endpoint-atom §5 (6), without any spacing or count bound on the real roots. Put v=mu L_0, T_±=a_± f(z±iv) for the two spectral extreme coefficients, |a_+|=|a_-|>0. On the upper band T_+!=0 and
\[
 |T_-/T_+|\le e^{-c_1 S y},\qquad
 |(F_\mu-T_+-T_-)/T_+|\le\epsilon_S\to0,
\]
since every interior frequency lambda satisfies lambda²<L_0² and mu>=a. The finite sum is exponentially small in S. Reality supplies the lower-band estimate. For y>=eta/S these inequalities exclude nonreal roots for any fixed eta>0 and late S.

For small heights set r=T_-/T_+, nonzero on |Im z|<=a L_0/2. Canonical differences of log derivatives give |r'/r|+|(r'/r)'|<=C S, since each root denominator pair is bounded below by a constant times its squared anchor distance (fixed horizontal gap for nonreal roots, fixed vertical gap for real roots). On R write r=exp(i theta(x)); the height derivative bound gives c_2 S<=theta'=-2 Im(f'/f)(x+iv)<=C S. Thus real zeros of T_++T_- (odd multiples of pi) are separated by at least 2pi/(CS), and each x in the original band is within O(1/S) of such a zero in the enlarged band. For small fixed q>0 with Cq<1/4, take disjoint disks of radius q/S around the relevant zeros x_0. There r=-exp(w), w(x_0)=0 and w'=r'/r. The linear Taylor term dominates its O(S(q/S)^2) error, so on the boundary c_2 q/2<=|w|<=Cq and 1+r has modulus >=c_2 q/4 and exactly one zero in the disk. The remainder relative to T_+ is o(1) even in the lower half of the disk by the lower-band estimate and bounded |r|. Rouché gives exactly one F_mu zero in each disk, real and simple by symmetry. For |y|<eta/S outside the disks with eta sufficiently small, the distance of x to each relevant center is at least q/(2S), giving |1+r(x)|>=c_3 q via the monotone phase bounds. The vertical displacement in r is <=C eta exp(C eta), made smaller than c_3 q/2. The remainder is again o(1), so no roots occur there. This is the microscopic real-root disk argument of A96 §5 (7)–(10), with the fixed-gap bounded nonreal mass justifying all the same constants. It excludes the diverging-mass failures too.

**Conclusion.** For every compact positive dilation interval we have arbitrarily distant left and right fixed nonreal-free bands. The nonreal count in the rectangle between them and horizontal lines above and below the strip is locally constant in mu: at any fixed mu displace the vertical sides slightly inside the bands to avoid real boundary zeros, keep the resulting contour fixed for nearby mu, and use Rouché; simple real zeros cannot become nonreal pairs. The count is zero at M, so at a it is zero. Let the bands escape and then let a decrease to zero; F_a->P(0)f locally, and P(0)!=0. Hurwitz and canonical S(A) membership give f in LP. This proves the theorem.

## 7. Exact Lean companion and remaining frontier

PhaseTorus12.lean checks seven exact rational algebra statements: the polar Laguerre identity, endpoint modulus-square identity, determinant evaluation and nonnegativity, zero-diagonal mixed-coefficient obstruction, shifted-height identity, and strict endpoint comparison. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, local exit 0; each reported axiom list is a subset of {propext, Classical.choice, Quot.sound}. These checks are algebraic only. In particular they are NOT a formalization of the Cauchy integral, canonical entire-function class, Kronecker density, Ronkin-type convexity/Jensen argument, or complex analytic confinement. The complete proof is in prose. Source scope was checked from primary PDF extracted text; screenshot retrieval failed. No claim of literature-priority clearance.

New mechanism: (1) horizontal sign control from weak Laguerre inequalities plus the Gaussian-weighted Cauchy-kernel average; (2) dense phase-by-phase avoidance of horizontal zeros; (3) multiaffine convex logarithmic mean, where all coordinate slopes being one forces a maximal diagonal slope. This works even though the full phase torus can contain W=0, avoiding the incommensurate winding-number discontinuity. Extending the phase control to arbitrary dependent products or general finite spectral LP symbols remains open. This is a genuine full-input-class symbol-subclass theorem, not a resolution of the original classification or a counted solution.
