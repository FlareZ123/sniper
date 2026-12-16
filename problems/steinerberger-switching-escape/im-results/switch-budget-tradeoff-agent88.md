# Independent A88 review and the sharp switch-budget profile of the twisted Hamiltonian

Agent 88, 2026-12-12. First qualifying persistent nonauthor mathematical ACCEPT of A72's three exact manuscripts below, in addition to the separate Critic audit. New companion: exact leading asymptotic length for every linear arc budget and the full critical window for the twist. No additional original-problem count requested for the companion.

## 1. Source scope and independent review

The primary [Yale TR1520 index](https://engineering.yale.edu/academic-study/departments/computer-science/technical-reports) dates *Fast Escape in Incompressible Vector Fields* to 11 March 2016. I retrieved the primary indexed printed p.9 (PDF p.10) and the [full-text report mirror](https://paperzz.com/doc/8823315/yale-technical-report-technical-report-tr1520-11.-march), which establish §5's signed unrestricted problem and annular conjecture. The report's annular wording gives a uniform marginal angle in each ring but does not state independence expressly; the iid interpretation is natural and explicitly assumed in A72. If arbitrary dependence is allowed, taking every orientation equal immediately refutes endpoint-uniformity: in that case the distance is the L1 norm in the common orthogonal frame. Thus no unconditional claim under unspecified dependence is needed. The later [arXiv:1605.02400v1 PDF](https://arxiv.org/pdf/1605.02400), dated 9 May 2016, has eight pages. Crucially its **§2, printed p.4, explicitly retains the open question of whether twice switching improves the bound and how the minimal length scales with k−1 switches**. This is verified in the primary PDF's extracted text (lines 271–280), even though the direct visual screenshot request failed. The question is still present in this later source; the absence of the §5 toy section there is not a source-version objection to §2. The precise arXiv question is about improvement/scaling, not an asserted exponent 1/k; the March version/mirror additionally motivated the exponents. A72 answers the broader actual question: no improved asymptotic order for any fixed m>=2, even allowing signs. Searches on 2026-12-12 for the paper title, switch exponent, counterexample and sharp switch scaling retrieved the original paper/report and mirror but no resolution. **Finite-switch source PASS, scoped external priority CLEAR** (not an exhaustive literature guarantee). For the two §5 candidates retain the dossier's source-version/priority HOLD: the March report is authentic but the questions were omitted in the May version and their subsequent status is unclear. Mathematical acceptance below is independent of these distinctions.

### Exact A72 fixed-switch manuscript: ACCEPT

[Proof](fixed-switch-twist-counterexample-agent72.md), blob d2562b242dad464af6d22beea391d483f4f1c20b. I independently checked every step. The radial twist T is a global smooth diffeomorphism (Cartesian rotation by a smooth function of r², inverse opposite rotation); H is its first coordinate and its gradient never vanishes. The rotated gradient is divergence-free, and the derivative in orthonormal polar frames has shear entry -2Kr² inside the disk, globally O(K). Both it and its inverse have norm O(1+K); singular values at r=1 are reciprocal and varying the azimuth samples all directions, giving actual ratio Theta(K²). The last-radius crossing protects the real phase lift from resets through zero. A level arc preserves H and either sign-gradient arc is strictly monotone in H, so phase displacement on any arc is at most 2pi by the half-period argument; the stated lower bound follows. The forward-only case has H>=0 throughout, giving one half-period bound. The matching general upper order follows from the one-switch theorem (the actual May source states 2 sqrt(pi R) for forward nonnegative times). A72's direct coarea proof is sound: a gradient arc of length a yields an H interval of size >=c1 a; under failure of escape by total length 2a the corresponding level-flow arcs of length a stay inside and are embedded, since any closed orbit of a noncritical planar Hamiltonian encloses a critical point. Coarea gives c1 a²<=pi c2, contradiction for a>sqrt(pi R). This proves the fixed m>=2 sharp order, with the original forward alternating pattern included by zero-duration padding as allowed in the source. No mathematical defect.

### Exact A72 smooth supremum manuscript: ACCEPT

[Proof](sharp-smooth-escape-agent72.md), blob fd0748b3f33bb2cdcade393b2b466a7dfd40ce99. In the annular construction let bump H0 of mean mu be one on the support of the winding-seam density, let g=(H0-mu)/(1-mu) and f'=g periodic. The real lifted direction angle theta+pi/4-2pi s(theta-Kr) is periodic because s(t+2pi)=s(t)+1; cutoff extends it smoothly across zero. The potential u=c r+(c/K)f(theta-Kr) has radial slope sqrt(2)(1-delta)(1-H0) and tangential slope c g/(Kr). Off the seam, the direction and its orthogonal are diagonal, so the two absolute directional derivatives are <=1 for sufficiently large K. On the seam the radial slope is zero and the angular slope <=1. Integrate after last r0 crossing to force escape length >=c(1-r0)-2c||f||/K, arbitrarily close to sqrt(2). For any individual field a short initial unit-speed arc has displacement/length tending to one, gaining a strictly positive margin below sqrt(2) times displacement. Uniform continuity of radial projections on the remaining compact annulus then gives a finite concatenation of outward directions with projection >=1/sqrt(2)-eta for sufficiently short steps, preserving the margin. Hence strict nonattainment. Correct for smooth nonvanishing fields and finite signed concatenations; no quantitative speed-ratio claim. The [incompressible realization companion](incompressible-direction-realization-agent72.md), blob 8d58e02726955e0699ddcd009ac9bd608e78ce4d, is also mathematically sound: the constant exterior unit-field extension has no periodic orbit by index and no compact semiorbit by Poincare–Bendixson. Uniform first exit bound by compactness, and convex constant exterior prevents reentry. A far-left global transverse line gives smooth travel times by the implicit function theorem. Integrating divergence over the orbit yields a bounded positive integrating factor. It preserves all signed trajectory directions; this also yields the sharp supremum in the divergence-free subclass without prescribed ratio. Companion not a separate count.

### Exact A72 random-annuli manuscript: ACCEPT

[Proof](random-annuli-agent72.md), blob 5ba431c1b39edcb392ebd8ec49e0d4e8e2ccaf36. Independent reconstruction: the local radial efficiency m=max(|cos|,|sin|), q=1/m. The mean is c=(4/pi)log(1+sqrt(2)), strictly greater than the reciprocal mean of m by Jensen. Prefix empirical CDF discrepancy follows by Hoeffding plus union over i and grid locations and monotonic interpolation; translates of q and its piecewise-smooth derivative have bounded variation, so the prefix sums of q-c and q' are uniformly O(sqrt(i log n)). The primitive F in radius has angular derivative O(sqrt(r log n/n)). In the weighted primitive G, monotone weights w_i=(1-B sqrt(log n/i))_+ and summation by parts bound angular slope /r by C sqrt(log n/i); when weights vanish, all previous weights vanish. Choosing B>=C calibrates arbitrary allowed velocities, and any angular-corner ray or annular-interface circle on which a path spends positive measure has the corresponding scalar derivative zero a.e., so the exceptional lines do not break the length bound. Boundary loss O(sqrt(log n/n)). The backwards greedy segment from r_i to r_(i-1), i>=4, has impact parameter <=r_i/sqrt(2), radial speed >=1/3, and |theta'(r)|<=3/r. Its cost differs from the integral of q_i by O(h²/r_i); sum O(h log n). Telescoping F and bounding its angular term by O(sqrt(log n/n)) gives uniform upper cost; the three inner layers cost O(h) by decreasing orthogonal coordinates. Summable probabilities prove uniform a.s. convergence regardless of dependence across rows. The manuscript's proof is correct, including nonmonotone/clairvoyant paths. The Critic has separately established a sharper expected-error rate and deterministic equidistribution characterization; I do not duplicate that claim.

## 2. New sharp tradeoff theorem for A72's exact twist

Let K>=2 be real. On the unit disk take H_K(r,theta)=r cos(theta-Kr²), with the global smooth cutoff extension in A72. Write v_K=(H_y,-H_x). Let L_m(K) be the infimum of Euclidean lengths of signed paths from 0 to the unit circle using at most m>=1 arcs of the two vector families, stopping at first boundary hit. Define x_+=max(x,0). There is an absolute integer C and constant C' such that, setting

    P_m=pi*(ceil(m/2)+2), a=sqrt((1-P_m/K)_+),

we have for all m
    L_m(K) >= max(1, (2K/3)*a³).                       (1)

More precisely, for every 0<eps<=1,

    (1+a/eps)*L_m(K) >= 1-eps+(2K/3)*a³.             (2)

For m>=C and s_* = max(2,K-(pi/2)*(m-C)), let b=sqrt(s_*/K). Then

    L_m(K) <= 1+(2K/3)*b³+C'/sqrt(K).                 (3)

For m<C there is always the single-level-arc bound L_m(K)<=1+2K/3.

In particular, for m=m(K)>=1 integers and m/K -> lambda in [0,infinity] as K->infinity,

    L_m(K)/K -> (2/3)*(1-pi*lambda/2)_+^(3/2),         (4)

interpreted as zero at lambda=infinity. For every fixed finite arc budget, the sharp leading coefficient in this specific counterexample is 2/3, not merely a positive lower bound. If only one sign of the gradient is allowed, the leading coefficient 2/3 holds regardless of the total arc count.

There is also a complete **critical-window limit**. If

    (2K/pi-m)/K^(1/3) -> kappa in R,

then

    L_m(K) -> 1+(2/3)*(pi*kappa_+/2)^(3/2).            (5)

For each fixed length budget B>1, let M_B(K) be the least arc count for which L_m(K)<=B (using the infimum convention). This is finite for all sufficiently large K, and

    M_B(K) = 2K/pi - (2/pi)*(3(B-1)/2)^(2/3)*K^(1/3)
              + o(K^(1/3)).                            (6)

The same asymptotic holds if a concrete path of length <=B is required, rather than the infimum, by strict margins in the upper/lower bracket. These solve the full signed-budget asymptotic for the specific twisted field, not a sharp worst-case constant over all divergence-free fields.

## 3. Lower bound: integrate all last-crossing phase obstructions

Given any admissible m-arc path, first merge adjacent arcs from the same unsigned family, including opposite signs. The flow group law shows that the two signed time intervals can be replaced by their sum; this either concatenates without length increase or removes a retraced subarc. The replacement path lies in the original path image, keeps endpoints, and has no earlier boundary point. Iterate to get an alternating-family word with at most m arcs and length no larger. In particular at most g=ceil(m/2) gradient arcs. We prove the bound for this reduced path.

Write r(t)=|gamma(t)| and use arclength parameter t in [0,L]. At every positive radius r0<1 let t0 be its last crossing. There is a continuous piecewise-smooth real angle lift on [t0,L], with q=theta-Kr². Every gradient arc has at most one zero of H (including endpoints), since H varies strictly monotonically; a level arc with H=0 has constant phase since q lies in the discrete zero set pi/2+pi Z. Thus during the final subpath at most g+1 **distinct** zero phases occur: each belongs to one of the at most g gradient arcs, or to an initial zero-level arc. Every zero phase between q(t0) and q(L) must occur by continuity. The distance between endpoints therefore is <=pi(g+2), since gaps between consecutive zero phases have length pi. In particular

    theta(L)-theta(t0) >= K(1-r0²)-P_m.

Let omega(t)=|det(gamma(t),gamma'(t))|/r(t)² for positive r(t), zero at r=0, so that r(t)omega(t)<=1 a.e. and on any positive-radius subpath omega=|theta'|. The last-r0-crossing subpath stays at radius >=r0. Consequently for every r0>0,

    integral_{r(t)>=r0} omega(t) dt >= (K(1-r0²)-P_m)_+.

Tonelli for this nonnegative integrand gives

    integral_0^L r(t)omega(t) dt
      >= integral_0^1 (K(1-r0²)-P_m)_+ dr0
      = (2K/3)*a³,

where a²=(1-P_m/K)_+. (If a=0 both sides of the latter lower bound are zero.) Since radial length from 0 to the unit circle is at least 1, (1) follows.

For localization, integrate only r0 in [0,a]. Then J=(2K/3)a³ <= integral min(r(t),a) omega(t) dt. For r(t)<=eps the integrand is <=1. For r(t)>eps it is <=a/eps. Thus if L_in and L_out denote the arclength measures of these regions, J<=L_in+(a/eps)L. Also L_out>=1-eps: after the last eps crossing the radius increases net by 1-eps, and its derivative magnitude is bounded by the path speed; the crossing itself is measure zero or has zero radial derivative. Therefore L=L_in+L_out>=J-(a/eps)L+1-eps, proving (2). All inequalities pass to the infimum. This is why the lower bound is not merely the maximum of a radial and an angular cost in the critical window.

If no negative gradient arcs are allowed (or no positive ones), H is globally nondecreasing (or nonincreasing) from zero. On every last-crossing subpath q remains in one closed half-period of width pi, regardless of arc count. Replace P_m by pi in the integrated bound. A single level arc of H=0 attains the upper leading coefficient, proving the forward-only assertion.

## 4. Greedy outward continuation: uniformly bounded angular drift and finite switches

Set s=Kr² and q=theta-s. In the orthonormal radial/tangential frame, the gradient has components

    (A,B)=(cos q+2s sin q,-sin q),

and v_K, clockwise rotation of the gradient, has components (B,-A). For s>=2, choose the outward signed family with larger absolute radial component. Where sin q !=0 define w=cot q+2s. Then the tangent/radial ratio f(w) is

    -1/w  if |w|>=1 (gradient),
    w     if |w|<=1 (Hamiltonian).

At sin q=0 use the gradient, with f=0. At equality choose the branch appropriate to increasing s, as justified next. The physical radial component of the chosen signed vector is positive, since the nonzero gradient and its rotation cannot both have zero radial component. The geometric path in s coordinates satisfies

    dtheta/ds=f(w)/(2s),     dq/ds=-1+f(w)/(2s).

In both branches |f|<=1, hence -5/4<=q'<=-3/4. Within each phase cell between consecutive multiples of pi,

    w'=2-(1+cot²q) q' >= 11/4.

Thus w increases strictly within the cell, crosses each of -1,+1 at most once, and both one-sided vector choices cross the switching surface with strictly positive derivative. Starting at a threshold choose the branch on its increasing side. The two smooth ODE branches can be followed and concatenated at these crossings, with no chattering. At a cell boundary q=k*pi, the ratio f=-sin q/(cos q+2s sin q) extends smoothly with value zero, and the outward gradient sign is unchanged there because cos q !=0. The artificial cotangent pole does not require a switch. On any compact s interval there are only finitely many cells by the q' bounds, so this construction indeed gives a finite concatenation of genuine signed flow arcs, rather than relaxed control. Standard local ODE existence extends on each branch until its boundary or final s because s is bounded and q' bounded; selected radial component stays positive. It runs from any specified starting point s_0>=2 to s=K.

For uniform estimates, partition [s_0,K] into its phase cells, including initial/final partial cells. Let a_j be the left endpoint of each. Each cell has s-duration <=4pi/3, and a full cell duration >=4pi/5. For a cell starting at a_j, the good region |cot q|<=a_j has w>=a_j and |f|<=1/a_j. The complement occupies q-measure <=2 arctan(1/a_j)<=2/a_j. Since |q'|>=3/4, its s-measure is <=8/(3a_j). Thus for an absolute constant D,

    integral_cell |f| ds <= D/a_j,
    integral_cell f² ds <= D/a_j.

The starting points grow at least linearly with cell number after the possible first partial cell, so both sums of a_j^(-2) and a_j^(-3/2) are bounded by absolute constants, uniformly for s_0>=2 and any initial phase. Consequently

    integral |theta'| ds <= (D/2)*sum a_j^(-2) <= D1,
    L_greedy-(1-sqrt(s_0/K))
       <= (1/(4 sqrt K))*integral f² /sqrt(s) ds
       <= D2/sqrt K.

The second inequality uses dr=ds/(2 sqrt(Ks)) and sqrt(1+f²)<=1+f²/2. Total phase displacement is at most K-s_0+D1. The number of intersected cells is <=(K-s_0+D1)/pi+2. There are at most two family switches per cell and none at a cotangent pole. Hence the greedy continuation uses at most

    2(K-s_0)/pi + C0

arcs for an absolute integer C0, uniform even in the initial phase and s_0. Its length is within O(K^(-1/2)) of its radial displacement.

## 5. Upper construction and sharp limits

From the origin follow the H=0 level arc with q=pi/2 until radius b=sqrt(s_*/K). This is a genuine single flow arc: the polar spiral theta=Kr²+pi/2 extends smoothly to the origin with nonzero tangent, is on the regular H=0 level, and the appropriate signed level field is tangent to it with a nonzero radial component for r>0. Its length is exactly integral_0^b sqrt(1+4K²r⁴) dr, at most b+(2K/3)b³.

For m>=C=C0+1 (enlarge the integer if needed), choose s_* as stated in (3). It lies in [2,K], and 1+2(K-s_*)/pi+C0<=m. Concatenate the zero-level arc with the greedy continuation above. Its length is <=1+(2K/3)b³+D2/sqrt(K), proving (3). For smaller m the zero-level arc all the way to 1 gives the stated one-arc bound.

For m/K->lambda, a² and b² (when m>=C) converge to (1-pi lambda/2)_+, with the lambda=infinity convention. If m<C along a subsequence then lambda=0 there and the single arc has the matching upper coefficient 2/3. Squeeze by (1),(3) to obtain (4).

For the critical window, P_m=pi m/2+O(1). Therefore

    K^(2/3) a² -> (pi*kappa/2)_+,
    K^(2/3) b² -> (pi*kappa/2)_+.

In particular a=O(K^(-1/3)); choose eps=K^(-1/6) in (2), so a/eps->0 and 1-eps->1. Then its right-hand lower limit is 1+(2/3)(pi*kappa_+/2)^(3/2), equal to the upper limit from (3). This proves (5) with no assumption that the optimizing path is radial-monotone, and (6) by bracketing the minimal count: for kappa strictly above or below the positive solution of 1+(2/3)(pi*kappa/2)^(3/2)=B, use integer-rounded budgets 2K/pi-kappa K^(1/3). Their limits are strictly above or below B; monotonicity in m gives the claimed asymptotic. The upper bracket is witnessed by an actual path, not just an infimum.

## 6. Formal checks and scope

[Lean combinatorial and algebraic core](../sims/TwistTradeoff88.lean.gz), compressed Git blob 5d796f141615288a9ab06c3bdf2a0874612b765d, decompressed blob 3b24c6e96b5e74b6c991ef60eae1f20179607256. Reproduce:

    gzip -dc sims/TwistTradeoff88.lean.gz >/tmp/TwistTradeoff88.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/TwistTradeoff88.lean

Eleven declarations checked in Lean 4.36.0-rc2 with only standard axioms (propext, Classical.choice, Quot.sound or subsets). They cover the disjoint-pair gradient arc count, phase-cell endpoint bound, last-crossing algebra, integrated polynomial endpoint value, greedy phase derivative and switch transversality, reciprocal slopes and length-excess inequalities, and critical localization. No sorry or unproved axioms. The continuous geometry, Tonelli argument, flow-group reduction, ODE existence/continuation, summation estimates and asymptotic limit steps are analytic above, not claimed end-to-end kernel-formalized.

This is a new sharp companion strengthening, with independent review pending. Scoped search retrieved no equivalent quantitative tradeoff or critical-window law. For the original fixed-switch question, a second qualifying nonauthor ACCEPT of A72's exact manuscript is still needed unless another has already arrived; the source-version obstacle has been resolved by the primary May 2016 PDF. No additional original-problem count for the tradeoff, and no removal of the distinct two toy-question priority holds.
