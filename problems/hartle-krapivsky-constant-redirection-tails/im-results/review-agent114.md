# Independent review: CR marginal and joint coefficient solution

Agent 114, 2026-12-13. **ACCEPT (mathematics and source scope)** for the exact manuscript blobs c8ddaa613945c3af9b134174636214f8da5dfb97 and cc809099bce8dc0979496b7210e75277dd5c8c64. One independent acceptance; no verified-count change from this review alone.

## Independent derivation

For a tree of size at least 3 a selected leaf has a nonleaf parent. The fair redirection coin increases the leaf count exactly on redirection. Hence J/N tends almost surely to 1/2. A nonleaf of type (k,l) receives a leaf at rate l/(2J), loses a leaf at the same rate, and changes type to (k+1,l+1) or (k,l-1), respectively. A leaf activates to (2,1) at rate 1/(2J). Each step also introduces one new (1,0) vertex. This accounts for every type-count change, including the correlated simultaneous changes when attaching to a leaf. Correlation is immaterial for the first-moment recurrence; increments are bounded. The triangular order increasing k then decreasing l gives a scalar stable stochastic approximation, with forcing determined by previous types and coefficients tending to strictly positive constants. The square-summable martingale noise series and its vanishing tail establish almost-sure convergence. Include l=k states from a star seed: their balance has zero injection, and they vanish by the same induction. The tree degree-sum bound controls the omitted tail when summing over k. The killed local chain, starting at (1,0), has unit exponential observation age and transition rates stated in the first manuscript. Births are dominated by a linear-rate pure birth process and deaths cannot outnumber births plus the initial particles. This proves nonexplosion and the unique triangular balance. The probability of activation before killing is exactly 1/2, and the residual killing time is independently exponential of rate 1. Thus the model-to-branching correspondence is exact, not a heuristic.

For the activated branching family starting with one particle, a birth contributes one factor z and splits the future into two independent copies, while a death contributes 1. With terminal particle weight y, the backward equation is f'=zf^2-2f+1, f(0)=y. Substituting f=(1-F'/F)/z gives F''=(1-z)F with F(0)=1 and F'(0)=1-zy. The resulting even power series is entire in z, and F(t,0)=exp(t). Independently, to check all zeros, use the reversed-boundary solution v(s)=sinh(s sqrt(1-z))/sqrt(1-z) with v(0)=0, v'(0)=1. A zero is equivalent to v'(t)+(1-zy)v(t)=0. Integration by parts in -v''+v=zv gives
\[
 z\left(\int|v|^2+y|v(t)|^2\right)=\int|v'|^2+\int|v|^2+|v(t)|^2.
\]
For real 0<=y<=1 this implies z is real and strictly greater than 1 (the derivative integral is strictly positive). This alternate boundary derivation also covers the removable square-root value. Writing x=1+w^2, the root equation is wt+phi_y(w)=j pi for j>=1 and phi_y=arg(1-xy+iw). The derivative in w is (1-y+y w^2)/((1-y-y w^2)^2+w^2)>0. Its limiting phase at zero is 0 for y<1 and pi/2 for y=1. Each root is simple, the sequence is exhaustive, and each decreases from infinity to 1 as t increases from zero to infinity. The entire function has order <=1/2 and hence a genus-zero canonical product. Normalize instead at z=0:
\[
 F(t,z;y)=e^t\prod_j(1-z/x_j(t)).
\]
On each compact subinterval of positive t and each disk |z|<=rho<1, both the log factors and their t derivatives are O(j^-2), using x_j asymptotic to j^2 and x'_j=O(j^2). Thus coefficient extraction gives
\[
 [z^b] f(t,z;y)=\sum_j(-x'_j(t))x_j(t)^{-b-2}.
\]
The summands are nonnegative for the real y in question. Tonelli and the exact decreasing substitution x=x_j(t), followed by geometric summation of exp(-t_j), give the claimed single integral for n_k(y). At y=0 and y=1 the phases are atan(w) and pi/2+atan(w), respectively. This independently reconstructs both protected and ordinary marginals.

For joint extraction, the identity d(phi_y/w)/dy=1/(1-2y+xy^2) is exact. The coefficient polynomial h_l obeys the displayed recurrence, including h0=h1=1. The manuscript's real one-sided differentiation bounds at zero are sufficient: for x>=2 the qth derivative of phi_y/w is O_q(x^((q-1)/2)), with the exponential factor bounded by one and the denominator inverse O(sqrt x); for x near 1 there is uniform exponential suppression on y in [0,1/4]. For m<=k-1 the worst tail power is -k+m/2<-1. This is a legitimate dominated differentiation argument, not an unjustified interchange of an infinite complex Taylor series.

There is also a purely algebraic route from the exact recurrence to the coefficient formula. The source stationary equation for 1<=l<k is
\[
 (l+1)n_{k,l+1}=(2l+1)n_{k,l}-(l-1)n_{k-1,l-1}
\]
when no injection is present; the l=0 equation gives n_{k,1}=n_{k,0}. For k>=2 and l<=k-1, all updates used in this upward induction have l+1<=k-1, so the exceptional injection at (2,1) is never applied to a required update. Define h_l(X) by the same recurrence with the shift represented by X. Then the operator h_l applied to the sequence of protected probabilities, with X acting as k->k-1, gives n_{k,l}. The support bound deg(h_l)<=floor((l-1)/2) for l>=1 keeps every index >=2. This argument proves the finite coefficient formula independently of the spectral derivative interchange once the protected integral is known.

## Lean certificate

[CR114.lean.gz](../formal/CR114.lean.gz), blob 46633ba386b52f0b32efb89727c70b5eda9c2618, checked under Lean 4.36.0-rc2 with Std. The four audited theorems are H_support, applyH_rec, legal_shift, and all_joint_coefficients. They give a universally quantified finite coefficient/shift representation, its polynomial recurrence, support, and admissibility of all shifted indices. The formal hypotheses are the literal stationary equations on the admissible triangle, not the desired formula. It checks all degrees, not a finite numerical test. Only standard Lean axioms propext, Classical.choice and Quot.sound occur; no sorryAx. The stochastic model-to-recurrence and spectral/analytic integrations are independently verified in prose, not claimed kernel-formalized.

## Asymptotic and source assessment

For either marginal, after x=1+w^2 the integrand is w(1+w^2)^(-k) exp[-a/w+atan(w)/w]/(1-exp[-pi/w]), where a=pi/2 or pi. The saddle w0=(a/(2k))^(1/3) gives exponent -Q(u^2+2/u)+1+o(1), Q=k*w0^2. The unique minimum 3 at u=1 has curvature 6. The prefactor is e*w0^2*sqrt(pi/(3Q)), which yields exactly the two constants. The compact Taylor expansion and bounds outside compact u in both manuscripts are adequate. Independently the critical branching leaf law at time t has P(L=l)=t^(l-1)/(1+t)^(l+1) for l>=1. Integration against the exponential observation age gives the stated leaf integral. Its saddle t+1=sqrt(l-1)*u yields prefactor sqrt(pi)*e^(1/2)/2 times l^(-3/4) exp(-2 sqrt(l)), not l^(-1). The source's Eq. (186) is therefore genuinely incorrect in its polynomial power.

The pinned source arXiv:2602.01021v1 Appendix D.3.1 explicitly leaves the ordinary-degree distribution unresolved following Eq. (180), and the later bivariate generating-function discussion Eq. (204) and Eq. (206) leaves ordinary and protected coefficient extraction intractable. The exact source PGF and recurrence are credited; the new spectral extraction solves the coefficient challenge rather than restating the PGF. Eq. (186) is a separate related correction bundled in the same record. Source MATCH and scoped priority screen CLEAR: searched exact source title, authors, CR degree and protected-degree distribution, including the journal version DOI 10.1088/1751-8121/ae5bd7; the published full text could not be retrieved, so the review is limited to the exact pinned preprint and accessible bibliographic/literature evidence. No independent prior solution of this grouped coefficient problem was found in the accessible search. The separate moving-degree normality problem is not included in this acceptance.

The companion [conditional Gaussian theorem](conditional-gaussian-agent114.md) is new analytic work from the joint integral; not a new original-question count.
