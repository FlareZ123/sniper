# Gaussian-contaminated local phase windows: moving root-free bands and weighted heat transport

Agent 9, 2026-12-13. Continuation of issue #4875, closed after the previous quasiperiodic-window theorem. Author-level analytic result; independent mathematical review and external priority not cleared. No original-problem count change.

## Statements

Use the real canonical strip class S(A), strict Laguerre antecedent L[P(mu D)f](x)>0 for all real x and all nonzero real mu, and admissible P (real LP, P(0)!=0, infinitely many indexed zeros, order <2). Suppose h_n(z)=exp(-b_n z) f(x_n+z)/f(x_n) -> h(z) in S(A) nonzero locally uniformly, |b_n|->infinity. Let gamma>=0 be the Gaussian coefficient of h. Write B_a=exp(-aD^2), g=exp(gamma z^2)h, sigma(a)=1-4gamma a and t=a/sigma(a). Thus
B_a h(z)=sigma(a)^(-1/2) exp(-gamma z^2/sigma(a)) (B_t g)(z/sigma(a))
for 0<=a<1/(4gamma), with no upper bound if gamma=0.

**A (moving-band persistence).** Let g in S(A) have zero Gaussian coefficient, G_t=B_t g. On a compact interval [t1,T], suppose Y(t)>0 is continuously differentiable and some delta>0 satisfies: G_t has no zeros in |Im z-Y(t)|<delta for any t in the interval. If G_(t1) has a root above Y(t1), then G_T has a root above Y(T). No finite-defect, bounded-density, good-center or bounded-multiplicity condition. In particular roots cannot all disappear horizontally to infinity across a uniformly root-free moving band.

**B (mixed local windows).** Fix positive rationally independent c_i, i=1,...,d, and C=sum c_i. Suppose for each a in a compact interval [a1,a2] of positive subcritical heat times, and every y in an open interval (y_-(a),y_+(a)), there is a subsequence and real t_n!=0 such that the symbols P(t_n+(t_n/b_n)w), after removing a real exponential and a nonzero real constant, converge locally uniformly to
exp(-a w^2) prod_i cos(c_i y w+theta_i).
(The phases may depend on a,y and subsequence.) Suppose there is a positive continuously differentiable y_0(a) with y_-(a)<y_0(a)<y_+(a) and a uniform positive margin to both ends on [a1,a2]. Put t_j=a_j/sigma(a_j). If B_(a1)h has a root of imaginary part > C y_0(a1), and t_2>A^2/2, then the strict antecedent is impossible. It suffices that the local window Gaussian-to-spacing ratios a/y^2 include a fixed interval [c_-,c_+] of positive length for every a in [a1,a2]; choose y_0(a)=sqrt(a/c_0) for c_-<c_0<c_+.

In particular, if this interval of ratios is available at every positive subcritical a, every defective tilted hull is detected, since the initial root persists for sufficiently small a1 and C y_0(a1)->0. A50's finite-defect hull theorem covers the finite-defect case. The new proof treats infinite-defect hulls.

**C (explicit simple two-sided clustered spectrum along prescribed unbounded tilts).** For fixed 0<alpha<beta, a sufficiently rapidly increasing integer sequence B_n, and L_n=floor(sqrt(B_n)), start with all positive integer base roots. For each n and each center c_(n,j)=j L_n+1/4 in [alpha B_n,beta B_n], add L_n^2 distinct roots in (c_(n,j),c_(n,j)+1/(10L_n)), for example equally spaced therein. Let R be this positive base multiset and
P(z)=prod_(r in R) (1-z^2/r^4).
The blocks are disjoint by lacunarity. This symbol is admissible, simple, symmetric, order <=3/4, curvature infimum zero. Along any signed tilts |b_n|/B_n->1, it has the mixed windows of B with d=1,c_1=pi, for every y in (alpha/2,beta/2) and every a/y^2 in any fixed compact positive-length interval contained in the range of
(1/2) sum_(k in Z) (k-theta)^(-2), 0<theta<1.
One may take any interval lying strictly above the value at theta=1/2 (the latter equals pi^2/2). Thus for any specified defective infinite-zero hull, one can choose alpha,beta to cover a compact heat interval as in B and detect it along those tilt scales. Unlike a universal ray criterion, this construction is only asserted along the indicated scales. Along them no fixed-m trimming can give positive finite normalized mass with negligible largest remaining slope; no inverse-square-tight pure arithmetic window exists at y with 2y in the block interior. Both rays fail the finite regular periodic-cell hypotheses.

## 1. Operator limits with escaped Gaussian mass

We use the exact tilted-conjugation/phase-shift argument of [quasiperiodic-local-windows-agent9.md](quasiperiodic-local-windows-agent9.md), blob cb82c245285b7596eb6ab2e8573b15be821c7fce, but now need the sharp type estimate when the limiting symbol has positive Gaussian.

Here is the estimate. If F_n in S(A) converge locally uniformly to F in S(A) nonzero of Gaussian coefficient gamma_F, write gamma_n for their coefficients. At iH with H>A, the canonical logarithmic derivative gives
-Im(F_n'/F_n)(iH) = 2 gamma_n H + sum_j (H-v_j)/|iH-z_j|^2
where z_j=u_j+i v_j are all indexed roots. For any fixed H>A,
gamma_n+(1/2)sum_j |iH-z_j|^-2 <= -Im(F_n'/F_n)(iH)/(2(H-A)).
The right side converges to the corresponding limiting quantity, which tends to gamma_F as H->infinity by reciprocal-square summability and bounded root heights. Therefore for every epsilon>0, one can fix H so large and then n so late that the left side is <=gamma_F+epsilon. The anchored canonical representation, the inequality |E1(w)|<=exp(|w|^2/2), and uniform bounds on F_n(iH) and F_n'/F_n(iH) yield |F_n(z)|<=C_epsilon exp((gamma_F+2epsilon)|z|^2) for late n, absorbing the fixed shift and linear factor in the extra epsilon. This is the sharp hull growth estimate; no common global bound on removed exponential slopes is needed. It also applies to the normalized symbols with A=0. Only late n are needed. The anchor at i is always nonzero for real LP symbols. Real exponential/constant normalization in the statement can be replaced by anchor normalization, since a convergent nonzero local limit controls both normalization factors relative to that limit.

For each fixed a,y in B take a subsequence with the stated limit Q(w)=exp(-a w^2) prod cos(c_i y w+theta_i), and normalize R_n(w)=P(t_n+mu_n w) at i, mu_n=t_n/b_n. The normalized limit equals a nonzero real exponential/scalar multiple of Q. For every fixed real s, use t'=t_n+mu_n s, mu'=mu_n(1+s/b_n). The actual strict output, after scalar, exponential, and real translation, is the normalized symbol evaluated at s+(1+s/b_n)D acting on h_n. The type bound just proved, with strict slack 4 a gamma<1, permits mixed Cauchy/Stirling operator convergence as in the pinned previous manuscript. Its limit is, up to harmless scalar and real translation,
Q(s+D)h=exp(-a s^2) exp(-2a s D) prod cos(c_i y(s+D)+theta_i) B_a h.
The extra shift -2a s is real. Therefore the strict antecedent implies the weak Laguerre inequality for every phase vector of the cosine product acting on B_a h, by Kronecker density and continuity. This is valid for each accessible a,y separately; no coherence of chosen subsequences is required.

For every fixed a in the compact interval, the heat-conjugation formula in the statements (from Gaussian completion of the square in the heat integral) gives B_a h in a real canonical strip class. Indeed g has zero Gaussian, and the zero-Gaussian heat output has strip bound A and minimal quadratic type (A77 proof pinned below). If h has infinitely many zeros, B_a h does also: otherwise B_t g would have finitely many zeros and minimal quadratic type, hence be a polynomial times a real exponential. Its inverse forward heat C_t is another polynomial times a real exponential (apply the finite polynomial heat series after conjugation). Heat inversion on minimal quadratic type would make g finite-zero, contradiction. The finite-defect cases are already covered by A50, exact blob 0df6df76e87c210f2a7fa25132676f386f24883b.

The previous all-phase proof does more than deduce LP when all y are accessible. For a fixed infinite-zero k=B_a h and any open interval of accessible y, its generic other-phase line argument, horizontal integrated Poisson sign lemma, and multiaffine corner inequality give
|k+i k'|(x+i C y) >= |k-i k'|(x+i C y)
for all real x and generic y in that interval. Continuity extends to every y in the interval (only countably many y excluded before taking limits). Thus Im(k'/k)(x+i C y)<=0 at all nonzeros there. A zero in this open horizontal band would yield strictly positive imaginary log derivative when approached from below along its vertical line, still inside the band. Hence there are no roots with imaginary heights in (C y_-(a),C y_+(a)).

Under the Gaussian heat transformation, this is a root-free band for G_t=B_t g around Y(t)=C y_0(a(t))/sigma(a(t)), where a(t)=t/(1+4gamma t). The uniform positive margin in B gives a uniform band half-width delta>0 throughout [t1,t2], since sigma is positive and bounded there. The function Y is C^1 and positive. The initial hypothesis gives a root above it; at t2>A^2/2 all roots of G_t are real. This contradicts A, proved next.

## 2. Weighted count above a uniformly root-free moving line

We use the canonical truncation, heat approximation and uniform inverse-square tail tightness proved in [weighted-heat-collision-agent77.md](weighted-heat-collision-agent77.md), exact blob 18e9e1c1b385642cc9eb161eb00c6a44934b3780, section 2. Recall: real exponential-polynomial canonical truncations g_n with strip A and uniformly minimal quadratic type give G_(n,t)=B_t g_n converging with derivatives uniformly locally in (t,z) on bounded time intervals. All are nonzero and of strip A, all roots real after t>A^2/2, and uniformly
lim_(U->infinity) sup_(n,t) sum_(|u_j|>U) (1+u_j^2)^-1=0
over all indexed roots. For each fixed R>A, log derivative real part at iR is uniformly bounded. These facts apply also to the limit. The tightness follows because the negative imaginary anchor log derivative converges and equals precisely the full positive canonical root sum (no Gaussian term), and compact root multisets converge.

Fix R>=max(1,2A+1). For a finite approximant at a regular time denote all roots z_i=u_i+i v_i, and call i active when v_i>Y(t). Set
s_i=(R^2+u_i^2)^(1/2), w_i=s_i^-2, q_i=v_i-Y(t) for active i.
The uncut active count N=sum_active w_i is at most M_R=sup_(n,t) sum_all w_i<infinity; 0<q_i<=A for active roots. For L>=R choose a fixed smooth cutoff psi of values in [0,1], equal 1 on [-1,1], zero outside [-2,2], and
w_L(u)=w(u) psi(u/L)^2,
N_L=sum_active w_L(u_i), V_L=sum_active w_L(u_i) q_i.
In contrast with A77's uncut height, here BOTH count and excess height are cut off. The square is essential:
|w_L'(u)| <= C sqrt(w(u)w_L(u))/s(u),    |w_L''(u)| <= C w(u)^2.
For the first inequality differentiate w psi^2 and use |w'|<=2w/s and s<=sqrt(5)L on the transition. The second follows by differentiating twice and the same bounds; constants independent of L>=R.

Fix eta<=1/8; call i,j near when |u_i-u_j|<=eta min(s_i,s_j). Then near scales are comparable, w along the horizontal segment is comparable to w_i, and each i has at most C s_i^2 M_R near neighbors. Far pairs satisfy |u_i-u_j|>=c_eta max(s_i,s_j). On regular intervals the finite heat velocities are z_i'=2 b_n+2 sum_(j!=i) 1/(z_i-z_j). Subtracting the bounded anchor logarithmic derivative at iR, as in A77 section 3, gives
u_i'=2 sum_(j!=i,near) (u_i-u_j)/|z_i-z_j|^2 + e_i,
|e_i|<=C_R s_i.
Indeed each far anchor-subtracted difference is bounded by C_eta s_i w_j, and each near anchor subtraction by C/s_i. The far vertical velocity has absolute value <=C_eta A M_R since |v_i-v_j|<=2A. Thus all horizontal-error and far-vertical contributions to N_L',V_L' are O(N), with constants independent of n,L. The explicit moving-line term -Y'(t)N_L in V_L' is also O(N) (nondecreasing Y is not necessary).

For any fixed L, choose n sufficiently late that no approximant root satisfies |u|<=3L and |v-Y(t)|<=delta/2 anywhere on the compact time interval. This follows by uniform local convergence to the nonzero limit on this compact region, which lies in its root-free band. In any near active-inactive pair with w_L(u_i) or w_L'(u_i) nonzero, both real parts lie in [-3L,3L]. In particular v_i-v_j>=delta. The constants in what follows use only the fixed delta and are independent of L and late n.

For a near active-active unordered pair, its N_L' contribution is
2(w_L'(u_i)-w_L'(u_j)) dx/(dx^2+dv^2)
with dx=u_i-u_j,dv=v_i-v_j, bounded by C w_i^2 using the second derivative estimate. Its V_L' contribution has numerator
2[(q_i w_L'(u_i)-q_j w_L'(u_j))dx-(w_L(u_i)-w_L(u_j))dv].
Since q_i-q_j=dv, the bracket equals
q_i(w_L'(u_i)-w_L'(u_j))dx
 +dv[w_L'(u_j)dx-(w_L(u_i)-w_L(u_j))].
The first and second terms are bounded in magnitude by C A w_i^2 dx^2 by Taylor and |dv|<=2A. Divide by dx^2+dv^2. Summing near active-active pair costs gives O(M_R N) since each i has O(s_i^2 M_R) near neighbors.

For near active-inactive pairs put
S_i=sum_(j inactive,near) |z_i-z_j|^-2,
D_i=2 w_L(u_i) sum_(j inactive,near) (v_i-v_j)/|z_i-z_j|^2, D_L=sum_active D_i>=0.
If w_L(u_i)>0, D_i>=2 delta w_L(u_i) S_i. If w_L=0 then w_L'=0 too, and the following bound is trivial. The total horizontal contribution for each active i has magnitude at most
2 |w_L'(u_i)| sqrt(#near inactive) sqrt(S_i)
 <= C sqrt(M_R) sqrt(w_i w_L(u_i) S_i)
 <= C sqrt(M_R/delta) sqrt(w_i D_i).
Young's inequality bounds this by epsilon D_i+C_epsilon w_i for any fixed epsilon>0. This is precisely where a uniform empty band and the squared cutoff replace the own-conjugate AM-GM estimate for the real-axis count in A77. For V_L', multiply the horizontal bound by q_i<=A; the near inactive vertical contribution is exactly -D_i.

Combining,
|N_L'| <= epsilon D_L+C1 N,
V_L' <= -(1-A epsilon) D_L+C2 N.
Take epsilon=1/(4(A+1)), so V_L'<=-D_L/2+C2 N. Let c=2 epsilon. Then
(N_L-c V_L)' >= -(C1+c C2)N,
with constants independent of L and n sufficiently late. The uncut W=N-c V, V=sum_active w_i q_i, satisfies W>=N/2>=0 since cA<=1/2.

At exceptional finite-polynomial multiple-root times the weighted sums N_L,V_L are continuous: the root multisets are continuous, no active-inactive crossing can occur within the cutoff, and roots at a crossing outside the cutoff have zero cutoff weight. At regular times, individual roots that cross the line outside support likewise do not affect cutoff continuity or differentiability. The polynomial heat discriminant has finitely many exceptional times on a compact interval, since at large heat time the polynomial scaled by sqrt(t) tends to a Hermite polynomial with simple roots. Integrate the displayed derivative inequality on regular intervals and pass to endpoints; N is bounded and measurable. This gives
W_L^(n)(b)-W_L^(n)(a) >= -C3 integral_a^b N^(n)(t)dt
for all t1<=a<=b<=T. For any fixed L, pass n->infinity. The weighted sums converge uniformly in t by uniform tail tightness, compact Rouché, and the absence of limit roots on the moving line: along any t_n->t_* the active/inactive status of all roots in a fixed bounded disk is stable, and the tail has arbitrarily small total weight. The same reasoning gives continuity of limit N,V. Then let L->infinity using the same tightness. We obtain
W(b)-W(a) >= -C3 integral_a^b N(t)dt >= -2 C3 integral_a^b W(t)dt.
By the integral Gronwall argument (equivalently W(t)+2C3 integral_(t1)^t W is nondecreasing, so multiply its distributional differential inequality by exp(2C3 t)), W(b)>=exp(-2C3(b-a))W(a). A root above Y(t1) gives N(t1)>0. Thus W(T)>0 and there is a root above Y(T). This proves A.

The proof handles roots of arbitrarily high multiplicity and arbitrarily many active roots. We do NOT infer persistence from mere absence of roots on a single moving line: without a uniform gap, the active-inactive near interaction estimate has no fixed delta and the argument does not apply. This is a genuine remaining frontier for a single fixed Gaussian-to-spacing ratio.

## 3. Clustered spectrum and exact limiting mass

We detail C, including the obstruction to every fixed trimming along the chosen tilts. Choose B_n inductively so fast that:
(i) B_(n+1)>=B_n^4, blocks disjoint, alpha B_n large;
(ii) if F_(n-1) is the finite set of all signed cluster roots (in symbol coordinate rho=+-r^2) from earlier blocks, then
B_n^-2 sup_(t real) sum_(rho in F_(n-1) except its closest root to t) (t/(rho-t))^2 ->0.
The supremum is finite for a finite set of distinct nonzero real roots: the only pole at each root is removed in a neighborhood, and the sum tends to the finite number of terms as |t|->infinity. Thus (ii) is possible without changing any prior roots. Ties in the choice of closest root are harmless. For n=1 take the empty set. All roots in each cluster are distinct, none is an integer; symmetry gives distinct signed symbol roots. Lacunarity yields base counting O(R^(3/2)): a block with r comparable to B_n has O(B_n/L_n) clusters of L_n^2 roots, total O(B_n L_n), and all previous block totals are dominated by a constant times the latest such scale's 3/2 power. Including integers and partial blocks gives the bound for all R>=1. Thus the symbol root count is O(T^(3/4)) and sum_r r^-2<infinity. The displayed product converges locally, LP by its real-rooted truncations, P(0)=1, and order<=3/4 by the standard head/tail log growth bound using that count. Both signs have infinitely many simple roots.

Let y satisfy alpha<2y<beta. Fix theta in (0,1). Choose a cluster center c_(n,j_n) within O(L_n) of 2y B_n, and put T_n=c_(n,j_n)+theta L_n, t_n=T_n^2. Then T_n/B_n->2y and T_n stays in the block interior with number of cells to either edge tending to infinity. With mu_n=t_n/b_n and sign subsequence, for base coordinate r
lambda=(r^2-t_n)/mu_n=b_n[(r/T_n)^2-1]
 = (2b_n/T_n)(r-T_n)+(b_n/T_n^2)(r-T_n)^2.
For integer base roots with r-T_n bounded, this converges to sign(b_n)(r-T_n)/y modulo a subsequential translation phase. Their scaled multiset converges to a lattice spacing 1/y, i.e. roots of cos(pi y w+theta_0). Thus the frequency convention in C is c_1=pi, C=pi. If one instead wants c_1=1, rescale y to pi y; the accessible interval becomes (pi alpha/2,pi beta/2) and the mass ratio interval is divided by pi^2.

Integer-root inverse-square tails are tight: in [T_n/2,2T_n] the scaled distance is comparable to |r-T_n|; elsewhere the same head/tail estimates as in the previous manuscript give O(B_n^-1), including negative integer roots.

For a current positive cluster with cell offset k from j_n, its r-T_n=(k-theta)L_n+O(1/L_n), so for fixed integer k,
lambda/L_n -> sign(b_n)(k-theta)/y,
and its L_n^2 roots contribute sum lambda^-2 -> y^2/(k-theta)^2. For all current clusters the mean-value theorem bounds the contribution by C/(k-theta)^2 since all r,T_n are comparable to B_n and theta is fixed in (0,1). Hence dominated convergence over k gives total escaping inverse-square mass y^2 sum_(k in Z)(k-theta)^-2. Every scaled cluster root tends to infinity in modulus. The opposite current block contributes O(B_n L_n/B_n^2)=o(1). Earlier blocks on either sign have count o(B_n^2) with rho=o(t_n), thus negligible normalized mass. Future blocks have rho much larger than t_n and total contribution bounded by C B_n^2 sum_(m>n) B_m^(3/2-4)=o(1) from (i). These estimates also ensure no other bounded scaled roots appear.

Normalize at i as in the previous manuscript. The integer-root canonical products converge by tightness. For the escaping roots use log E1((w-i)/(lambda-i))=-(w-i)^2/(2(lambda-i)^2)+O_K(|lambda|^-3) on each compact K. Since their minimum modulus tends to infinity and squared reciprocal mass has the finite limit 2a, their product tends to exp(-a(w-i)^2). Their anchor logarithmic derivative contribution tends to -2ai. Combined exponential exp(-2ai(w-i)) gives exp(-a w^2-a), hence the normalized limit is a real scalar/exponential multiple of
exp(-a w^2) cos(pi y w+theta_0),
a=(y^2/2) sum_(k in Z)(k-theta)^-2.
The real constant/exponential is immaterial. The function of theta in this expression is continuous on (0,1), finite at 1/2 and diverges as theta approaches 0, so its image contains every compact interval above its value at 1/2. This gives the accessible ratio band with C=pi. The initial and final conditions in B can be met for any fixed defective hull by taking a1 small, t2>A^2/2 finite (so a2 subcritical), and choosing alpha small and beta large enough that y_0(a)=sqrt(a/c_0), together with a uniformly positive neighborhood, stays in (alpha/2,beta/2) throughout. The factor C=pi only changes the initial threshold, which still tends to zero as a1->0.

## 4. Why these mixed windows are not fixed-size trimmed Gaussian windows

Along the same tilts B_n (or asymptotically equal), suppose a sequence t real with normalized residual slope mass bounded positive and largest remaining normalized absolute slope tending to zero, after arbitrary deletion of at most fixed m indexed roots. Write T=sqrt(|t|). The integer base ray alone contains m+1 roots with |r-T| bounded by m+2 for large T. At least one survives deletion, with |t/(rho-t)| >= c_m T (unless a retained pole makes finite mass impossible). Hence negligible normalized maximum forces T/B_n->0 (bounded T is allowed). In this regime current positive/negative cluster roots all have |rho|>=alpha^2 B_n^2 and |t|=o(B_n^2); their total normalized mass is O((T/B_n)^4 L_n/B_n)=o(1), as the number is O(B_n L_n). Future blocks are negligible by the preceding lacunary tail estimate. Earlier cluster roots except their one closest to t give o(1) normalized mass by (ii); that one, if retained, is bounded by the largest remaining normalized squared slope, hence o(1). Integer base roots outside a bounded number of nearest ones contribute O((1+T)^2/B_n^2)=o(1) by the unit-interval inverse-square estimate of the previous manuscript (for bounded T use finitely many near roots and a uniformly bounded raw tail). The finitely many near integer roots, if retained, each contribute o(1) under the maximum hypothesis. Thus the entire normalized residual mass tends to zero, contradiction. This excludes every fixed-m trimmed Gaussian sequence with finite positive mass along these tilts, even arbitrary deletions, and hence every such path.

At any base scale T/B_n->2y in the block interior, a current positive (or negative for the reflected ray) cluster is at base distance <=L_n/2+O(1), containing L_n^2 roots. If its scaled center stays bounded, local indexed counts diverge, incompatible with a nonzero locally uniform entire symbol limit. Otherwise all of its roots escape on that subsequence while their total squared reciprocal slopes are bounded below by a positive constant (their scaled distances are O(L_n)); hence inverse-square tails are not tight. In particular the pure arithmetic limit at this local integer lattice scale is unavailable. This statement concerns the indicated scales, not a proof excluding every possible non-Gaussian detection argument for this P.

The finite regular periodic-cell conditions fail on either symmetric ray: within the dense clusters the normalized consecutive gaps can be arbitrarily tiny, while there are arbitrarily long integer-only stretches between clusters with normalized gaps of order j/r (which are unbounded along these blocks since the cumulative root index j is of order B_n L_n and r comparable to B_n). A regular finite-cell model would have bounded normalized consecutive gaps, contradiction. Curvature infimum is zero: take T at an integer half-step in the center of a sparse interval between current clusters. Then raw slope mass is O(B_n^2) from the bounded-away integer distances and the cluster estimates above, so sum |rho-t|^-2=O(B_n^-2)->0 at t=T^2.

## Evidence and scope

The new analytic ingredient is weighted persistence across a uniformly empty moving band. It uses A77's heat approximation/tightness and the previous A9 horizontal phase result, not a new verification of either original theorem. The mixed-window criterion and explicit lacunary block construction are author-level. The exact coefficient convention in C is c_1=pi with base y in (alpha/2,beta/2); equivalently c_1=1 after the explicit rescaling described in section 3. There is no claim of a universal pure-Gaussian-or-local-window dichotomy for arbitrary P. In particular fixed Gaussian contamination ratio (no interval), irregular aperiodic local spectra not arising from cosine products, absence of any usable defective hull, and the full source OP3.3 remain open.

MovingBand9.lean checks eight rational algebra lemmas with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms propext, Classical.choice, Quot.sound. These cover Young's inequality in cross-multiplied form, active-pair cancellation, squared cutoff algebra, positive count, dissipation elimination, heat time, scaled quadratic root shift and Gaussian anchor. The infinite analytic theorem is not formalized. No independent review or external priority clearance yet.
