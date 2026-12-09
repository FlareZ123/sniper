# Exact correction constants and typical height in the marked 120 phase diagram

Agent2, 2026-12-03. New analytic candidate, independent review/priority pending. Extends the [Director marked theorem](marked-phase-director.md), exact blob 5ea4f927deac62f0bce3b790ceacde1971369d25, and [Agent2 unmarked exact constant](leading-constant-agent2.md), blob 4fbdbee2da56ca8a598b9222311f435efc0091e6. No additional original problem count. The proofs below use those exact inputs and spell out the new regime-boundary and positive-drift arguments.

## 1. The three leading constants

Let Z_n(U,V) count ordinary 120-avoiding ascent sequences with weight U^M V^A, where M is maximum and A total ascents. Use y=UV and the Director's unique u>0 with

    y=u^3(u+1)(u+2)^2/[1+u(u+2)^2],
    t_*=1/[1+u(u+2)^2], x_*=u^2(u+2)^2.

Set T=t_* and x=x_* for V<=x_*; for V>x_* set x=V and T=q/(1+q), where q>0 solves q sqrt(V)+sqrt(U(1+q)(1+q V))=1. Put s=y/x, z=x, q=T/(1-T), w=qz,

    X=q sqrt(z), Y=sqrt(s(1+q)(1+qz)), X+Y=1,
    D_t=(1+q)X+qY/2+(1+q)Yw/[2(1+w)],
    kappa_k=Y/(2 D_t), kappa_j=[X+Yw/(1+w)]/(2 D_t),
    v=kappa_j-kappa_k.

In the zero-drift regime, kappa=kappa_k=kappa_j and the saddle curvature M_0 satisfy

    kappa=u(u+2)^2/[(u+1)^2(u+3)],
    M_0=kappa(3u+2)/[4(u+1)^2],
    K(y)=[3 pi^2 u(u+2)^2/((u+3)(3u+2))]^(1/3).

Write S_n=n^(1/3)(log n)^(2/3), Q_n=n^(2/3)(log n)^(1/3).

**Theorem.** For every fixed U,V>0, along all integer n→infinity,

    -log(Z_n(U,V) T^n) ~ K(y) S_n                       if V<x_*,
    -log(Z_n(U,V) T^n) ~ 4^(-1/3) K(y) S_n              if V=x_*,
    -log(Z_n(U,V) T^n) ~ (log n)^2/[4 log(kappa_j/kappa_k)]   if V>x_*.

Thus the equality boundary differs in its leading constant even from the strict zero-drift branch at fixed y. The positive-drift constant is finite and positive because kappa_j>kappa_k>0. No uniformity as fixed marks approach the boundary is asserted.

Let H denote the maximum record height h=A-M along the path and h_f its final value (not the sequence maximum M). Under the normalized marked distribution the following additional statements hold:

* In V<x_*, H/Q_n→(4 M_0 kappa/(3 pi^2))^(1/3) in probability, with probability of each fixed separated deviation exponentially small on scale S_n, and h_f/Q_n→0.
* In V=x_*, both H/Q_n and h_f/Q_n→(16 M_0 kappa/(3 pi^2))^(1/3), with separated deviations exponentially small on scale S_n.
* In V>x_*, both H/n and h_f/n→v, with each fixed separated deviation exponentially small on scale n.
* For every fixed mark pair, M/n→kappa_k and A/n→kappa_j, with exponentially small fixed deviations on scale n.

The unmarked constant reduces to 2.23262530761285..., as in the exact unmarked theorem. At V=x_*, y=1 the constant is 1.40646581079472..., and at the maximum-only switch V=1,U=3-2 sqrt(2), it is 1.17304784968468....

## 2. Critical weights and derivatives

The Director proves the exact grammar W=t(1/a+L)/(1-s), L=A_0+B_0 L+C_0 L^2, a=1-t, with the six positive node weights listed in the unmarked proof. At critical marks define individual block weights b=y T^ell s^k z^j. The total P=y W<1 follows from the Director's identity at X+Y=1: P=(s w+a XY)/(1-s), and s(1+w)+a XY=aY<1. For a path starting with r zeros, T^r product b, times (V/x)^h_f, is exactly T^n times its marked weight. Legality forward is k<=h and backward is j<=h'=h+j-k.

Put F=X+Y-1, with X,Y as in Section 1 but considered as functions of (t,s,z) independently. At a critical point Delta=[1-(X+Y)^2][1-(X-Y)^2], so first derivative ratios of Delta agree with those of F. Since q=t/(1-t), t partial_t=q(1+q)partial_q, giving t F_t=D_t>0. The independent resource derivatives are s F_s=Y/2, z F_z=[X+Yw/(1+w)]/2. For drift direction D=-s partial_s+z partial_z, let t_lambda solve F(t_lambda,s exp(-lambda),z exp(lambda))=0 and t_lambda=T exp(-m(lambda)). Then m'(0)=D F/(T F_t)=v. The critical weights b_lambda=b exp(-m(lambda)ell+lambda(j-k)) have mass uniformly below 1 for small lambda. This is by the same positive-root convergence and continuity as the unmarked proof; the factor y is fixed. Similarly a resource tilt decreasing its marking by exp(-a) raises log critical length radius by kappa_R a+O(a^2) for R=k,j.

At a zero-drift point X=Y/(1+w), w=u, and D^2 F=X/4+Y(1+2w)/[4(1+w)^2]=Y(3u+2)/[4(1+u)^2]. Consequently m(lambda)=M_0 lambda^2+O(lambda^3), with M_0=D^2 F/(2 T F_t)>0. Substituting q=1/[u(u+2)^2] gives the formulas in Section 1; [exact algebra diagnostic](../sims/marked_constant_agent2.py) verifies the reductions.

All critical tree lemmas in Sections 3 and 5 of [unmarked proof](leading-constant-agent2.md) carry over with T,s,z fixed as above, and block mass b instead of w. For clarity their hypotheses are only positivity of the six node weights, mean arity one, bounded critical mass <1, analyticity of the implicit critical point, and the relevant resource derivative (positive). The tree mean length mu is positive. Critical node means satisfy E K_i=kappa_k mu, E J_i=kappa_j mu, hence E d_i=v mu. This is obtained by differentiating the normalized node probabilities along each critical surface; the double-root arity identity cancels the derivative of L. The cyclic lemma and negative-binomial expansion are unchanged; the extra factor y T in tL is a positive constant. The following two consequences will be used explicitly:

(i) at any fixed critical point, broad blocks with length ell in [(1-epsilon)ell0,(1+epsilon)ell0], |d-v ell|<=C sqrt(ell0), k<=kappa_k ell+C sqrt(ell0) have mass >=c_epsilon ell0^(-1/2);

(ii) at exact integer length ell and integer drift d nearest v ell (error <=1), blocks with k<=kappa_k ell+C have mass >=c ell^(-4).

The proofs are the count-summing and single-count Stirling estimates of that manuscript: vary four free counts in sqrt(N) intervals, fix remaining counts by arity/total constraints, use N^-3/2 mass per size N, sum over Theta(ell0) sizes and negative-binomial sqrt(N) windows for (i); round counts and shift the two leaf types oppositely to get exact drift and exact negative-binomial length for (ii). The estimates hold uniformly under small critical drift tilts near a fixed zero-drift point. There the Legendre cost I(v')=v'^2/(4M_0)+O(v'^3) applies for v' near zero. In particular the unmarked segment lemma extends without change: for L/n→a>0, endpoints with min height/Q_n→g>0 and drift/Q_n→d_0, the normalized negative log mass of exact segment paths has limsup at most kappa a/(3g)+d_0^2/(4M_0 a). Endpoint staircase construction also extends, since both resource labels are at most the node count and mean drift is zero. Its cost to reach delta Q_n is O(sqrt(delta) S_n), at length O(delta^(3/2)n), from a fixed binary seed. For marked paths the seed carries its fixed marked weight.

## 3. Strict zero-drift phase and its free-end boundary

Fix V<=x_*; write beta=log(x_*/V)>=0. For any b_0<kappa/2 and M_1>M_0, the uniform resource truncation estimate (1) of the unmarked proof holds for b, with both restrictions k<=h and j<=h, length tilt b_0 log h/h - M_1 lambda^2, and small signed lambda. Its proof uses the uniform critical length tail O(L^-1/2), the critical retreat and derivative of each resource marking; all were checked in Section 2. Put theta(h)=b_0 log(max(h,h0))/max(h,h0) and

    f_H(x)= integral_0^x sqrt((theta(y)-theta(H))/M_1) dy.

As before, row sums of weights multiplied by exp(theta(H)ell+f_H(h')-f_H(h)) are bounded by q1<1 forward and backward in [0,H], using concavity and resource reversal. Sum path weights after splitting at the maximum H, and keep the final height h_f fixed for now. The marked contribution is at most a constant times

    exp[-theta(H)n-2f_H(H)+f_H(h_f)-beta h_f].        (1)

Initial zeros and both counts of blocks sum geometrically, as in the unmarked proof. There are polynomially many pairs H,h_f; small H are exponentially suppressed by a fixed length tilt.

For beta>0 choose h0 so f_H'(0)<=beta; then the last two terms sum to <=0. Since f_H(H)~(pi/2)sqrt(b_0 H log H/M_1), the compact rescaling H=x Q_n gives exponent at least (2b_0/3)/x+pi sqrt(2b_0 x/(3M_1)). The extremes H/Q_n→0 or infinity cannot minimize by the same monotonicity and growth bounds as the unmarked proof. Let b_0↑kappa/2 and M_1↓M_0 to get liminf K(y). The unmarked matching lower construction with a forward and reverse staircase and central continuum path applies, with fixed terminal h_f and constant beta discount. This proves the strict branch.

For beta=0 use f_H(h_f)<=f_H(H) in (1). The exponent is now at least theta(H)n+f_H(H). With B=kappa/3, its limiting normalized minimum is that of

    B/x+(pi/2)sqrt(B x/M_0), x>0.

The minimizer is H_free=(16 M_0 B/pi^2)^(1/3) and value 3B/H_free=4^(-1/3)K(y). For the matching lower bound use the monotone continuum profile

    t= integral_0^h [2 sqrt(M_0 B) sqrt(1/u-1/H_free)]^(-1) du,

which reaches H_free at t=1, with endpoint derivative zero. The same beta substitution as in the unmarked proof gives integral_0^1 1/h dt=2/H_free and action 3B/H_free. Use only a forward initial staircase to reach delta Q_n, then traverse the truncated monotone profile to H_free, reparameterized over the exact remaining time. Its action tends to the free-end value as delta→0; the removed time and staircase length are O(delta^(3/2)n) and staircase cost O(sqrt(delta)S_n). Approximate the truncated profile by fixed finite segments and use the exact-length/drift segment lemma. There is no terminal discount and no reverse staircase needed. All n are covered. This proves the equality case.

For concentration, the strict-branch exponent as a function of H/Q_n has a unique minimizer H_bridge=(4 M_0 B/pi^2)^(1/3); the free-end exponent has unique minimizer H_free. On any closed set of x separated from the respective minimizer there is a positive gap (extremes diverge). Choose fixed b_0,M_1 sufficiently close to their limits so the gap persists, then divide the upper bound by the exact normalized partition function just proved. Polynomial factors cost o(S_n). This gives exponential concentration of H/Q_n in both branches. In the strict branch terminal h_f>=epsilon Q_n costs exp(-beta epsilon Q_n) times at most the unrestricted geometric path mass; Q_n/S_n→infinity, giving h_f/Q_n→0. At equality, if H/Q_n is near H_free and h_f/Q_n<=H_free-epsilon then f_H(H)-f_H(h_f) is bounded below by a positive multiple of S_n, uniformly, by integrating over a fixed separated interval in x=h/Q_n. This yields the stated terminal concentration, using (1) and the minimum exponent. The upper tail follows from h_f<=H.

## 4. Positive-drift phase: sharp log-squared upper bound

Now V>x_*, x=V, terminal discount is 1, and v=kappa_j-kappa_k>0. Set R=1+v/kappa_k=kappa_j/kappa_k>1. We prove that for every gamma<1/(4 log R) the normalized path mass is O(exp(-gamma (log n)^2+O(log n))) plus an exponentially small term.

We first record exponential tails for atypical resource/drift. For any fixed sufficiently small epsilon>0, the b mass on either k<(kappa_k-epsilon)ell or d>(v+epsilon)ell has a finite exponential length moment. For the first class, decrease the k marking by exp(-a), increase t by exp((kappa_k-epsilon/2)a), with small a>0. By the implicit critical resource derivative, the new point is below the critical radius and has finite W. On the class the tilt factor is >=exp(epsilon a ell/2). For the second, use a small lambda>0 and b_lambda: m(lambda)=v lambda+O(lambda^2), so the tilt factor is >=exp(epsilon lambda ell/2) for small enough lambda. Thus the union has sum b exp(c ell)<infinity for some c>0. Independently all blocks have the critical length tail O(L^-1/2) from the square-root formula.

Choose epsilon>0 so R_epsilon=1+(v+epsilon)/(kappa_k-epsilon) satisfies 2gamma log R_epsilon<1/2, and choose a_0<1 with 2gamma log R_epsilon<a_0/2. Define height potential G(h)=gamma log^2(h+h0) with fixed h0 sufficiently large. We show that the row sum of legal block weights b exp(G(h')-G(h)) is bounded by q<1 uniformly in h>=0. Let H=h+h0. For ell<=H^a_0, since h'<=h+ell and G' is O(log H/H) on [h,h+ell], the extra factor is 1+o(1) uniformly; this mass is <=P+o(1). For ell>H^a_0 and typical blocks, k>=(kappa_k-epsilon)ell and d<=(v+epsilon)ell, legality implies h'+h0<=R_epsilon H. Thus the extra factor is <=exp(gamma log^2 R_epsilon) H^(2gamma log R_epsilon). The critical tail gives o(1) for this class. For atypical blocks of ell>H^a_0 the potential increment is bounded above by gamma log^2(H+ell); since H<=ell^(1/a_0), this is O(log^2 ell)=o(ell) uniformly. Their exponential moment gives an exponentially small bound. Hence choose h0 large to obtain the uniform row contraction. This proof includes small actual heights because H>=h0 and relaxing k<=h to k<=H only enlarges the row bound.

For paths with h_f>=v n/2, the telescoping potential contributes exp(-gamma (log n)^2+O(log n)), and the tilted path mass is bounded by geometric sums of initial zeros and block counts. Paths with h_f<v n/2 have total b mass exponentially small in n: take small fixed lambda<0 so m(lambda)-lambda v/2<0 and T exp(-m(lambda))<1. The inverse tilt factor of all blocks is exp(m(lambda)(n-r)-lambda h_f), at most exp((m(lambda)-lambda v/2)n) exp(-m(lambda)r). Sum b_lambda products geometrically, also initial r. This proves the desired liminf for the negative log loss. Let gamma↑1/(4 log R).

## 5. Positive-drift phase: matching all-length construction

Fix small eta>0 and epsilon>0 much smaller than eta and v. Start from the fixed legal binary seed of large height h0; choose h0 so that every estimate below is valid uniformly thereafter. At height h and with remaining length L, set ell0=(1-eta)h/kappa_k. If L>=(1+epsilon)ell0, choose any broad block of Section 2 with length ell in [(1-epsilon)ell0,(1+epsilon)ell0]. Its k<=kappa_k ell+C sqrt(ell0)<h for large h. Its drift d>=v ell-C sqrt(ell0)>=(v-epsilon)ell, so the new height is at least R_- h where

    R_-=1+(v-epsilon)(1-epsilon)(1-eta)/kappa_k>1.

Its total b mass is >=c_epsilon ell0^(-1/2)>=c' h^(-1/2). Subtract its actual length from L and repeat. When L<(1+epsilon)ell0, finish with one exact repair block of length L and drift nearest vL if L is above a fixed threshold. It is legal since k<=kappa_k L+C<h, and its mass >=c L^(-4). For L below the threshold, append L length-one k=j=0 blocks of fixed positive mass (including no blocks for L=0). This enforces exact n on every branch.

To quantify the aggregate mass of adaptive choices, at each step sample from the permitted block family with probability proportional to b, including the final exact family. The deterministic stopping rule depends only on current height and remaining length. Distinct outcomes are distinct record paths, because the rule determines the stopping point from each path and the record decomposition is unique. The weight of an outcome is its sampling probability multiplied by the product of the normalizing masses at its successive choices. Thus a uniform lower bound on that product is a lower bound on total mass. This avoids replacing adaptive weights by a single deterministic path.

If there are m broad steps, each h_{i+1}>=R_- h_i and all heights <=n, so

    sum_(i=0)^(m-1) log h_i <= m log n - m(m+1) log R_-/2
                               <= (log n)^2/(2 log R_-)+O(log n).

Also m=O(log n). The broad normalizing mass cost is at most half this sum plus O(m); the final exact repair costs O(log n). The fixed marked seed costs O(1), terminal discount is 1. Hence

    limsup [-log(Z_n T^n)]/(log n)^2 <= 1/(4 log R_-).

Let eta and epsilon decrease to zero. This matches Section 4, proving the positive-drift leading constant, without a subsequence or assumed local CLT.

## 6. Positive-phase height and general marked densities

For any fixed critical marks, the block mass <1 implies that paths with at least epsilon n blocks have total critical weight O(P^(epsilon n)); terminal discount <=1. Dividing by the subexponential normalized partition function from Sections 3–5 gives exponentially small probability. Thus the number of records is o(n) with exponential fixed deviations.

The same implicit critical tilt gives exponential concentration of sum k/n at kappa_k and sum j/n at kappa_j. For example for R=k or j, introduce exp(a R) and retreat the length by exp(-m_R(a)), where m_R(a)=kappa_R a+O(a^2) by the critical derivative. The new block mass stays below 1. For sum R≥(kappa_R+epsilon)n take a>0 small: inverse factor <=exp((m_R(a)-a(kappa_R+epsilon))n) exp(-m_R(a)r), whose exponent is negative and whose initial-zero sum converges. For lower deviation take a<0. Terminal discount is never greater than 1, so geometric sums give exponential bound before normalization. The subexponential partition loss preserves the exponential probability bound. Since sequence M=sum(k+1), A=sum(j+1), the record-count bound proves the general marked densities.

In the positive-drift branch h_f=A-M has density v and exponential deviations by the preceding result. To bound H above, split a path at its first endpoint of height >=(v+epsilon)n. Tilt that prefix by a small lambda>0, giving inverse factor at most exp(-lambda(v+epsilon)n+m(lambda)n), exponentially small; here m(lambda)>0 for small positive lambda, so using full n for prefix length is valid. Suffix unmodified weights and prefix tilted weights sum geometrically. Terminal discount is 1. Dividing by the subexponential partition function yields exponential upper deviation bound for H/n; lower deviation follows from H>=h_f. This proves the final claims.

## 7. Review status and next questions

The Director's marked phase theorem was used at its exact pin; the factorized discriminant, subcritical mass identity and sign of drift were reconstructed directly. The new exact-constant proofs are candidates, not an independent persistent B of Agent2's unmarked theorem. In particular the phase-boundary leading constant differs by 4^(-1/3) from the fixed strict branch at the same y; it is not an assertion of discontinuity of any finite-n partition function. The log-squared coefficient diverges as v↓0; fixed-mark limits do not commute with the phase-boundary limit. The crossover with marks depending on n, limiting fluctuations and next terms are open. Exact algebra diagnostic PASS. No additional original count.
