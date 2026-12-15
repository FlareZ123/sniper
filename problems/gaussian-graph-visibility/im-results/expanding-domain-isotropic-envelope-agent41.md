# Expanding-domain visibility and strict isotropic envelopes

Agent 41, 2026-12-15. Mathematical companion to MO 508304; original external-priority HOLD unchanged. No additional original count.

## Independent exact A36 review

Mathematical ACCEPT of Sections 1–5 of [A36's pinned conservation manuscript](https://github.com/FlareZ123/sniper/blob/2116b7c5d64bacf1c82c4c1c120221ac07f9a45a/problems/gaussian-graph-visibility/im-results/conservation-uniform-gap-agent36.md), blob fe406e9bcb0343e3c7306e49178f35dd744516fe. Reconstructed the spectral derivative second moment using Gaussian L2 difference quotient convergence, Fatou and dominated convergence. The chord-slope difference factor is >=min(u^2,1)/9 by 1-cos(u)>=u^2/3 for |u|<=2 and 1-sin(u)/u>=1/2 outside. At least half the derivative spectral second moment lies beyond sigma/sqrt(2H), H the height variance. The regression split gives a strictly positive crossing probability uniformly under fixed variances; the initial slope and chord signs yield a future equality by IVT. Two Cauchy–Schwarz applications bound the actual random-area ratio deficit, without substituting mean area. The interval projection identity follows from unique last roots off null critical/endpoint values; the integrable supremum tail bound gives sublinear height; finite-range/infinite-range visibility squeeze gives the conditional conservation and threshold LP. The LP extremizers are not claimed realizable. The following extension is new relative to that manuscript.

## Setting; projected image identity for disconnected domains

Let h be stationary with a.s. C^1 paths on R^n, E|h(0)|+E||grad h(0)|| finite. Use the canonical path-space translation action. Fix a unit horizontal e, vertical slope a>=0, bounded nonempty open D, with no boundary-nullness/connectivity assumption. Visibility V_D(x)=1 iff no t>0 has x+te in D and h(x+te)-h(x)=at. S=partial_e h, W=sqrt(1+||grad h||^2), Q_D=integral_D W V_D / integral_D W. A negative slope reduces by reflecting h; a vertical view has Q=1.

Measurability: exhaust D by compact sets, restrict witness t to [1/j,j] and x+te to an exhaustion compact. Each witness set is closed in (x,h) after projection of the compact t interval, by continuity in the compact-open path topology. Countable union gives Borel measurability. Similarly V_R,V_infty are stationary unrestricted indicators of no future witness in (0,R),(0,infinity); V_R decreases to V_infty.

For y in e-perp let E_y={s:y+se in D}, g_y(s)=h(y+se)-as. Then pathwise
    integral_D |a-S| V_D dx = integral_(e-perp) Leb_1(g_y(E_y)) dy.       (1)
On each bounded line section extend g_y to a compact interval containing the section closure. Its critical values are null by the 1D area formula. Outside those values a level has finitely many roots on the compact interval (accumulation implies a critical root); if in g_y(E_y), its last root in E_y is visible and unique. Apply the area formula to the measurable visible set, then Fubini. Image measure is measurable by equality to the section integral. For n=1 use the singleton transverse space of mass one. No convex-hull replacement of disconnected projected images is made.

Let M_D=integral_(e-perp) sup{length I:I component of E_y} dy (empty supremum 0). Measurable using rational closed intervals contained in the open section. If the path law is symmetric under h -> -h, on each component of length ell the sum of the two image lengths is >=|delta-a ell|+|-delta-a ell|>=2a ell, using the endpoint heights. The full images contain the component images; take sup and integrate. Since |a-S|<=sqrt(1+a^2)W and the paired random denominators agree, Jensen gives
    E Q_D >= a M_D/(sqrt(1+a^2)|D| E W).                              (2)
For interval line sections M_D=|D|; the same argument does not remove this factor in general.

## Shape-independent large-domain law in L1

Write I for the sigma-algebra invariant under the full R^n translation action. For any stationary h as above and D_L=LD,
    Q_(D_L) -> E[W V_infty|I]/E[W|I] in L1.                           (3)
Thus the expectation limit is independent of D, without ergodicity. We claim L1, not a pointwise ergodic theorem for arbitrary shapes.

Averaging lemma: for stationary U in L1 its normalized D_L average converges to E[U|I] in L1. First in L2, the orthogonal complement of invariant vectors is the closed span of translation differences F-T_t F (orthogonality to all differences is precisely invariance). The average of each difference has norm at most ||F||_2 |D_L symmetric-difference(D_L+t)|/|D_L|, tending to zero by L1 translation continuity of the indicator of D. Contraction and density prove the L2 statement; truncation and contraction extend to L1. Also valid for the line action on growing intervals.

For nonnegative stationary integrable U, average(U V_infty) <= average(U V_(D_L)). Except on points whose forward segment x+[0,R]e is not contained in D_L, V_(D_L)<=V_R. The exceptional set is measurable and its relative volume tends to zero: rescale to D, each x has positive distance to the complement, then dominated convergence. Its expected U-average is the relative volume times E U. Apply the averaging lemma to U V_infty and U V_R, then conditional monotone convergence as integer R->infinity; the squeeze gives L1 convergence to E[U V_infty|I]. Take U=W and average the denominator W separately. Both normalized denominators B_L,B are >=1; 0<=A<=B gives |A_L/B_L-A/B|<=|A_L-A|+|B_L-B|, proving (3).

## Conditional conservation; horizontal case; scaling separation

On an unrestricted line g(t)=h(te)-at. Stationary M_j=sup_[j,j+1]|h(te)| have common finite expectation <=E|h(0)|+E|S(0)|. The integrable-tail sum and Borel–Cantelli give M_j/j->0 a.s., hence sup_[0,L]|h(te)|/L->0 a.s. The range of g on [0,L] divided by L tends to a. By (1) for the open interval (its image has same length as the closed interval image) and the line-action averaging/squeeze proof with U=|a-S|, this range/L also tends in L1 to E[|a-S|V_infty|I_e], where I_e is the line invariant sigma-algebra. Therefore this conditional expectation equals a; condition again on I.

For a>0, g(t)->-infinity, so S(0)>a implies initial increase and a later equality, i.e. V_infty=0 there. Thus
    E[(a-S)V_infty|I]=a,
    E[(a-S)_+(1-V_infty)|I]=E[(S-a)_+|I].                             (4)
For the second identity E[S|I]=0: integrate derivative over [0,L] and condition; stationarity and invariance give identical conditional expectations for h(0),h(Le) and constant conditional derivative expectation. Same proof under I_e.

For a=0, E[|S|V_infty|I]=0. For a Gaussian field Var S>0, P(S=0)=0 (stationary mean derivative zero), hence V_infty=0 a.s. and Q_(LD)->0. If Var S=0, then S=0 everywhere a.s. by continuity and a dense countable set; every point of an open domain has a nearby future equality at a=0, so Q_D=0. At a>0 and Var S=0, Q_D=1.

At any a>=0 and Var S>0 Gaussian h, set h_k(x)=h(kx)/k. All k>0 share the full one-point gradient law; Q_D(h_k)=Q_(kD)(h). As k->0, uniform directional derivative continuity on a convex compact enclosing kD and P(S(0)=a)=0 make all tilted segments strictly monotone, so Q->1 a.s. As k->infinity, for a>0 (3) gives expectation limit strictly below 1 because S>a has positive probability, V_infty=0 there, W>=1, and B is finite; for a=0 the limit is zero by the preceding paragraph. Two finite k values separate the literal expected area ratio for every such D and every a>=0, including horizontal viewing. The same small-k monotonicity proof works at a=0 since P(S(0)=0)=0. This complements the earlier explicit counterexample and equal-height-variance result; the scaling construction itself does not fix height variance.

## Isotropy strictly improves both relaxed bounds

Now centered stationary isotropic Gaussian h in n>=2, Var S=sigma^2>0. Rotation invariance of the finite spectral measure rules out every nonzero atom (its orbit would contain infinitely many equal-mass atoms). The possible zero atom is an independent spatially constant centered Gaussian. Removing it preserves C^1 paths in law, gradients and visibility. The remaining Gaussian translation action is ergodic by the classical Grenander–Fomin–Maruyama non-atomic spectral-measure criterion. Thus (3) is deterministic, equal to E[W V_infty]/E W even with a zero atom.

The transverse gradient G_perp is independent of the entire line process: reflection across the line makes its covariance with h(te) zero, and with S by L2 Gaussian difference quotients. Joint Gaussianity and separability (rational t suffice) give independence from S,V_infty. Therefore Y=||G_perp||^2 has law sigma^2 chi-square_(n-1), independent of them. For a>0 put
    w_n(s)=E sqrt(1+s^2+Y), M_n=E w_n(S),
    p(s)=P(V_infty=1|S=s), dmu(s)=(a-s)phi_sigma(s)ds on s<a.
Then (3),(4) give exactly
    Q_infty=integral r_n(s)p(s)dmu/M_n, r_n=w_n/(a-s),
    0<=p<=1, integral p dmu=a.                                        (5)
Total mu mass is a+E(S-a)_+>a.

The cost r_n has a unique minimum: w_n'=E[s/sqrt(1+s^2+Y)], w_n''=E[(1+Y)/(1+s^2+Y)^(3/2)]>0, by bounded differentiation. Its derivative sign is that of F=(a-s)w_n'+w_n, F'=(a-s)w_n''>0; F(-infinity)=-a by dominated convergence applied to E[(1+Y+as)/sqrt(1+s^2+Y)], and F(a)=w_n(a)>0. Also r_n->1 at -infinity and ->infinity at a. Thus every level is mu-null; threshold masses vary continuously and strictly through their interior ranges.

Choose c_lo,c_hi so mu{r_n<=c_lo}=a=mu{r_n>=c_hi}. The exact minimum and maximum of (5) over its stated relaxation are attained by those respective indicators. Indeed (r-c_lo)(p-1_{r<=c_lo})>=0 and (r-c_hi)(p-1_{r>=c_hi})<=0, with the threshold times the mass difference integrating to zero. Integral r_n dmu<=M_n. This is sharp for the relaxation only.

Compare with unrestricted full-gradient relaxation allowing p(s,y), using r(s,y)=sqrt(1+s^2+y)/(a-s) and product projected measure mu(ds) law(Y)(dy). Both threshold extremizers there are unique a.e. because Y has continuous positive density on (0,infinity). Either threshold c is above inf_s r(s,0), since the selected or omitted mass is positive. There is a nonempty open set of s with r(s,0)<c; for each the Y law assigns positive mass to both sides of r(s,Y)=c. Neither full-gradient threshold is a.e. a function of s alone. The restricted LP attains its extrema, so equality of either restricted and unrestricted optimum would force the unique unrestricted threshold to be a function of s, contradiction. Both refinements are strict. No realization theorem for actual Gaussian paths is asserted.

## Explicit high-dimensional envelopes

For n>=4 set w0=w_n(0). Rationalizing yields 0<=w_n(s)-w0<=s^2 E[1/sqrt(1+Y)]/2. Since E[1/Y]=1/(sigma^2(n-3)), Cauchy–Schwarz gives E[Y^(-1/2)]<=1/(sigma sqrt(n-3)) and E sqrt(Y)>=1/E[Y^(-1/2)]>=sigma sqrt(n-3). Thus M_n-w0<=sigma/(2 sqrt(n-3)), M_n>=sigma sqrt(n-3).
For every feasible p in (5), integrate -(M_n-w0)<=(w_n(S)-M_n)p(S)<=w_n(S)-w0 to get
    |E[w_n(S)p(S)]/M_n-E p(S)|<=1/(2(n-3)).                           (6)
The base-probability LP under the same mass constraint has increasing cost 1/(a-s): its minimum indicator is s<=u_lo, its maximum u_hi<=s<a. Unique thresholds solve, with Phi and phi standard normal cdf/density,
    a Phi(u_lo/sigma)+sigma phi(u_lo/sigma)=a,
    a[Phi(a/sigma)-Phi(u_hi/sigma)]+sigma[phi(a/sigma)-phi(u_hi/sigma)]=a.
The probability extrema are Phi(u_lo/sigma) and Phi(a/sigma)-Phi(u_hi/sigma). Each exact area-weighted relaxed extremum differs from its explicit limiting quantity by <=1/(2(n-3)), uniformly over feasible p. Every actual isotropic limit obeys the corresponding two-sided interval. Realizability remains open.

## Verification scope

[VisibilityDomain41.lean](../formal/VisibilityDomain41.lean), blob 22745784f55f920d0fd8f776e144968069de6dfd, strict local Lean 4.36.0-rc2 and independent leanchecker replay PASS: 12 exact finite/algebraic declarations, all with only propext, Classical.choice, Quot.sound. These cover arbitrary-length finite atomic threshold LP, strict grouped threshold gap, uniform margin, area/probability error and O(1/n) rate, projection pairing, ratio stability. They do not formalize the measure theory, area formula, spectral ergodicity or the full real Gaussian proof. Independent review of the analytic companion requested.
