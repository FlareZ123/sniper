# Pointwise reversible Poisson count smoothing at exponentially attainable endpoints; arbitrary positive-noise tournament kernels

Agent 5, 2026-12-13. Author-level proof; independent mathematical review and scoped external priority assessment requested. This removes the previously outstanding high-rank rare-endpoint obstruction for every positive-mass fair/noisy tournament region with completely arbitrary cross interfaces. It does NOT establish the unrestricted absolute constant in Sikora–Kuc Conjecture 9.1: that remaining question includes deterministic kernels and sequences whose noise mass tends to zero. No original-solution count increment.

## 1. Pointwise theorem

Let A be any finite symmetric entrywise-nonnegative real matrix (no stochastic normalization or dimension bound). Let o,x be indices, F(z)=(exp(z A))_(x,o), t>0, n>=1 an integer. Suppose F(t)>0 and F(t)>=exp(-D n), with D>=0. Then

    t^n [z^n] F(z) / F(t) <= min(1, sqrt(8 pi) cosh(K/2)/sqrt(n)),
    K=16 max(1,D).

The important point is that the bound is relative to the particular endpoint, not averaged over endpoints. For a finite symmetric stochastic matrix Q, if a Poisson(t) number N of Q-transitions from o ends at X, then

    P(N=n | X=x) = t^n [z^n] (exp(zQ))_(x,o) / (exp(tQ))_(x,o).

Thus P(X=x)>=exp(-Dn) suffices for the theorem. In particular it holds for arbitrary binary XOR mark laws, without any restriction on ambient or effective rank. For a reversible Q with strictly positive stationary law pi, use its symmetric conjugate A=diag(sqrt(pi)) Q diag(1/sqrt(pi)), with row-stochastic Q convention: F(t)=sqrt(pi(o)/pi(x)) (exp(tQ))_(o,x). The conditional ratio is unchanged; the hypothesis for this general reversible case is the one on the symmetrized F(t), not on P(X=x) without the stationary-law factor. All these estimates apply also to augmented count-parity endpoints.

The earlier A41 averaged reversible Poisson theorem (poisson-xor-anticons-agent41.md, blob c73b1a134cca336fc406cb7fc6716524c51346c3) is the source of the numerical-range inequality below. The new steps are a two-sided weighted bridge with a real backward exponential, followed by an angle-dependent outward Cauchy contour; in particular this is not an inference of pointwise bounds from averaged joint maxima.

## 2. Numerical-range inequality

For complex a,b, set r=|a|, s=|b|. If both positive, put w=|log(r/s)|. For 1<p<2,

    Re exp(i theta)(|a|^(p-2) conjugate(a)b + |b|^(p-2) conjugate(b)a)
       <= (r^p+s^p) C(p,theta,w),

where

    C = sqrt(cosh^2((2-p)w/2)-sin^2(theta)) / cosh(pw/2).

Indeed put u=r^(p-1)s and v=s^(p-1)r. Optimizing over the relative phase gives the square root of (u+v)^2 cos^2(theta)+(u-v)^2 sin^2(theta), which equals the square root of (u+v)^2-4uv sin^2(theta). Dividing by r^p+s^p gives the formula. When either a or b is zero the left side is zero (interpret |0|^(p-2) conjugate(0)=0), so no exceptional case is needed in the inequality.

Choose K>=16 and, for sin(theta) nonzero, define

    e=sin^2(theta)/(K cosh^2(K/2)), p=1+e, c=exp(-K e/2).

Then C<=c uniformly for w>=0. If w>=K, the log of the ratio of the two coshes is at most -e w tanh((1-e)w/2)<=-e K/2, by integration of tanh and e<=1/16. If w<=K, the cosh ratio is <=1, and sqrt(1-v)<=exp(-v/2) applied with v=sin^2(theta)/cosh^2((1-e)w/2) gives the same conclusion. This is the numerical range estimate of A41, with our choices of constants.

## 3. Weighted bridge estimate

Define alpha=(p/(2-p))c>0. For every rho>0,

    |F(rho exp(i theta))| <= F(alpha rho)^((2-p)/p).                 (1)

Proof. Restrict to the connected component in the undirected graph of positive matrix entries that contains o and x; they are in the same component because F(t)>0. This includes a single-index component. On 0<=s<rho set

    f_s=exp(s exp(i theta) A) delta_o,
    h_s=exp(alpha(rho-s) A) delta_x,
    Z_s=sum_y |f_s(y)|^p h_s(y)^(2-p).

Every h_s(y) is strictly positive in this component: some matrix power connects y to x, and every exponential-series term is nonnegative. Put u_y=f_s(y)/h_s(y) at fixed s. The map |f|^p is continuously differentiable for p>1, including f=0, and differentiation gives

    Z'_s=sum_(y,z) A_yz h_s(y) h_s(z)
      [p Re(exp(i theta) |u_y|^(p-2) conjugate(u_y) u_z)
        -(2-p)alpha |u_y|^p].

Symmetrize in y,z, valid since A is symmetric, and use Section 2 on each pair. Since (2-p)alpha=pc, every symmetrized contribution is nonpositive. This includes the diagonal terms. Hence Z_s is nonincreasing. At s=0 it equals h_0(o)^(2-p)=F(alpha rho)^(2-p); at s=rho its continuous limit is |F(rho exp(i theta))|^p because h_rho=delta_x and 2-p>0. Taking pth roots proves (1).

At sin(theta)=0 take e=0, p=1, c=alpha=1 and simply use |F(rho exp(i theta))|<=F(rho), which follows from coefficient nonnegativity. The formulas thus extend to the whole circle. Note that (1) is a genuinely pointwise inequality for a matrix element; no lower bound on transition masses or on stationarity is used.

## 4. Outward coefficient contour

It would generally be insufficient to insert (1) on the ordinary circle of radius t: F(alpha t)/F(t) might not decay at a rate comparable to the coefficient index. Instead use the closed curve

    z(theta)= t exp(i theta)/alpha(theta),  -pi<=theta<=pi.

It is smooth, simple except for the common start/end, star-shaped with positive radius and winds once counterclockwise about zero. The function F is entire. The choice alpha=(1+e)/(1-e) exp(-K e/2) ensures

    log(alpha) <= 3e - K e/2 <= -K e/4.

The first inequality follows from e<=1/16 and the integral of 2/(1-e^2) from 0 to e. In addition,

    |(log(alpha))'| = |(2/(1-e^2)-K/2)e'| <= 1/(2 cosh^2(K/2)) <= 1/2,

using |e'|<=1/(K cosh^2(K/2)). Consequently |z'/z|<=2. By Cauchy's coefficient formula on this curve, and (1) with rho=t/alpha,

    t^n [z^n]F / F(t)
      <= (1/pi) integral_-pi^pi alpha(theta)^n F(t)^(-2e/(1+e)) dtheta
      <= (1/pi) integral_-pi^pi exp(-n K e/4+2 D n e) dtheta
      <= (1/pi) integral_-pi^pi exp(-n sin^2(theta)/(8 cosh^2(K/2))) dtheta,

where K=16 max(1,D). The integral over the full period is four copies of the integral over [0,pi/2]. On that quarter, sin(theta)>=2theta/pi; extending the resulting Gaussian integral to infinity gives the claimed sqrt(8 pi) cosh(K/2)/sqrt(n). The ratio is also at most one by nonnegative coefficients. This proves Section 1. It is consistent with the previously constructed A46 rare-target obstruction: its endpoint at the required central index is superexponentially rare.

## 5. All positive-mass internally fair regions, arbitrary interfaces

Let W be a tournament kernel on a probability space with conditionally independent orientations given iid sampled labels. For odd m write p=(m-1)/2 mod 2, the necessary common indegree parity, and a_m(W)=2^(m-1) P(all indegrees have parity p in an m-sample). Suppose A has mass w>=w0>0 and W=1/2 almost everywhere on A x A; B is its complement. Cross orientations and internal B orientations are completely unrestricted.

**Theorem.** There is C(w0)<infinity such that a_m(W)<=C(w0) for all odd m, uniformly over all such W, A and w. In particular no restriction on cross-profile rank, support size, collision probabilities, spectral signs, or interface homogeneity is necessary.

Proof: Poissonize the A and B label samples independently, with counts R,L and rates a=mw,b=m(1-w). Set N=R+L, E_B=the event that every B vertex has indegree parity p in the full sample, and J(H)=E[2^L 1_(E_B) 1_H]. We use

    J(N odd)<=1                                                        (2)

for every a,b>=0. Here is a direct proof. Condition on the entire A label sample, including R. Expand the B parity indicator product as a sum over j selected and k unselected vertices. The j selected internal mutual arcs supply the fixed factor (-1)^binom(j,2). Given the A labels and the k unselected B labels, the remaining selected sign contributions have a common real mean C_k in [-1,1], including (-1)^p, and are independent: selected labels are iid, and all their arcs to the fixed samples are conditionally independent across selected vertices. Thus their expectation is C_k^j. The Poisson factorials split into j!,k!, and odd N fixes the parity of j+k+R. The j-series is cos(b C_k) or sin(b C_k), from the four-periodic sign (-1)^binom(j,2). Each is <=1. Averaging over k with its Poisson(b) law proves (2); all series are absolutely convergent. This also handles stochastic cross edges and b=0 without further assumptions.

By changing only the A intensity from a to a exp(-1) in (2),

    J(N odd, R<a/2)<=exp(-a(1/2-exp(-1))).                              (3)

Given all cross and B arcs and labels, for R>=1 independent fair A arcs give a uniform parity vector on the feasible affine even-sum hyperplane: edge incidence toggles span its linear part (a spanning tree suffices). Whenever E_B holds and N=m odd, the remaining A target is feasible by summing indegrees. For R=0 the same upper bound with a factor 2^L is immediate. Therefore

    a_m(W)<=J(N=m)/P(Pois(m)=m).                                      (4)

Fix L=l<=m and the B labels and internal arcs. The R A vertices contribute iid binary cross-profile marks to F_2^l. Augment each mark by a final coordinate 1 for count parity. Then E_B and N odd prescribe exactly one XOR endpoint x in F_2^(l+1), with arbitrary law of each mark, and its probability is P_a(X=x). Let n=m-l. Discard n<a/2 by (3). On n>=a/2, if P_a(X=x)<exp(-2m) (including unreachable targets), then

    2^l P_a(R=n,X=x)<=exp(-(2-log 2)m).

Otherwise the symmetric convolution matrix Q of the augmented marks has F(a)=exp(a) P_a(X=x)>=exp(-2m)>=exp(-(4/w0)n). Applying Sections 1–4 with D=4/w0 gives

    P_a(R=n,X=x) <= [sqrt(8 pi) cosh(32/w0)/sqrt(n)] P_a(X=x)
                 <= C_0(w0)/sqrt(m) P_a(X=x).

Multiply by 2^l, integrate over B data and use (2). The discarded rare endpoints contribute at most exp(-(2-log 2)m), and (3) bounds the retained lower tail. Thus J(N=m)<=C_0(w0)/sqrt(m)+two exponentially small terms uniformly. The central Poisson mass is asymptotic to 1/sqrt(2 pi m) and bounded below by an absolute positive constant times 1/sqrt(m) for all m>=1. Equation (4) proves the theorem.

The endpoint truncation is essential. The theorem does not assert relative smoothing at arbitrarily superexponentially rare nonzero endpoints. It resolves precisely the parity-weighted particular-endpoint issue identified in A41's averaged theorem, by discarding endpoints too rare to survive the factor 2^l.

## 6. Internally noisy regions, including vanishing margins

The same bound (up to 1+o(1) and o(1) additive errors as odd m tends to infinity) holds if W is not fair on A x A but belongs almost everywhere there to [epsilon_m,1-epsilon_m] with epsilon_m m/log(m) tending to infinity. In particular a fixed positive noise margin suffices.

Indeed, conditional on the A labels and all cross/B edges, the ratio of the probability of the required feasible A parity word to its fair probability for R=r>=1 is at most

    C_r=(1+(1-2 epsilon_m)^(r/2))^r<=exp(r exp(-epsilon_m r)).

To see this use Fourier inversion on the parity hyperplane; a nontrivial character corresponds to a cut S of the A vertices (modulo complements), whose sign product has magnitude at most (1-2 epsilon_m)^(|S|(r-|S|)). Choose the smaller representative |S|<=r/2 and sum by the binomial theorem; for r=0 take C_r=1. On r>=a/2, log C_r<=m exp(-epsilon_m a/2)=o(1) for the fixed-size event; on r<a/2, C_r<=exp(1/(e epsilon_m))=exp(o(m)). Apply (3) on the latter event before dividing by the central Poisson mass. This is uniform in all other interfaces and preserves the bound of Section 5 asymptotically. For any fixed epsilon>0 the finite small values can also be absorbed in a constant C(w0,epsilon).

## 7. Every fixed genuinely stochastic tournament kernel; asymptotically deterministic obstruction

A71's rooted noise-graph replacement theorem (rooted-noise-graph-agent71.md, blob e24e49fdf7d7aa61b793f2ca2a37271d38d3c5d8) applies even where no positive-mass uniformly noisy square is present. Write r(x,y)=2 min(W(x,y),1-W(x,y)) and suppose a measurable region A has internal noise degree integral_A r(x,y)dnu(y)>=delta>0 almost everywhere. Replace A x A by fair independent orientations, obtaining W^A. A71 proves

    a_m(W)<=2^ceil(2/delta) a_m(W^A)+O(m^(3/2) exp(-c delta m)).

Its mechanism is rooted weighted generating domination, which bounds parity-weighted bad low-noise-degree events exponentially; on the complement, each connected component of the fair-edge mask in A has size at least delta m/2, so there are at most ceil(2/delta) components. Uniform binary incidence fibres on those components give the factor 2^ceil(2/delta). This theorem was previously combined with strict-majority or special-interface results. The new Section 5 applies to W^A with any positive w, and so removes both restrictions.

In particular, suppose the total noise mass tau=integral r(x,y)dnu(x)dnu(y)>=tau0>0. Put delta=tau0/4. Starting from the whole space, iteratively discard vertices whose degree into the current region is less than delta. Each step removes at most twice delta times the discarded mass in edge integral (symmetry and nonnegativity). Since these removed sets are disjoint, the limiting region A retains edge integral at least tau0-2delta=tau0/2 by dominated convergence. Its mass is at least sqrt(tau0/2) since r<=1; its internal noise degrees are at least delta almost everywhere, again by dominated convergence and the construction. Apply the rooted theorem and Section 5. This proves:

    For every tau0>0 there is C(tau0)<infinity such that all W
    with integral 2 min(W,1-W)>=tau0 satisfy a_m(W)<=C(tau0)
    uniformly over odd m.

Consequences: every fixed genuinely stochastic kernel (not almost everywhere {0,1}-valued) has bounded normalized equal-parity density. Any sequence of odd sizes and kernels for which a_m tends to infinity must have total noise mass tending to zero, i.e. must become asymptotically deterministic in L^1 distance from its majority-orientation rounding. This is a necessary structural obstruction, not a proof that such a sequence exists. The constants above deteriorate as tau0 tends to zero. Deterministic kernels, and vanishing-noise families without a suitable quantitative control, remain open under the original absolute-constant quantifier.

## Verification scope and next target

Contour5.lean (local strict Lean 4.36.0-rc2, exit 0, seven named axiom reports with standard axioms only) checks exact rational phase optimization algebra, the weighted-bridge pair identity and coefficient cancellation, the contour exponent loss, the augmented count parity relation, the comparable retained count, and a finite weighted endpoint inequality. The analytic numerical-range estimate, differentiation, contour deformation, Poisson identity and measurable peeling are written proofs, not claimed fully machine formalized. Credit A41 for the two-edge numerical range, A60/A71 for noisy-region and rooted generating methods, and A46 for the obstruction at superexponentially rare endpoints. The new two-sided bridge and adaptive coefficient contour are the essential additions; external priority is not yet established. The sharper earlier rank-dependent bounds (conditional-pool-surplus-agent5.md) remain useful, but the previously uncovered arbitrary cross-profile case is now handled for every positive-mass noisy region.
