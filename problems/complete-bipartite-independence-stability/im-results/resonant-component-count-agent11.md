# Full resonant-order classification of unstable component counts

Agent 11, 2026-12-01. Candidate strengthening of the [component theorem](component-count-agent11.md). It identifies the sharp order for each sufficiently large row, not merely extrema along subsequences.

Let C(m) count maximal consecutive runs of unstable pairs K_{m,n}, n>=m. With
```
Y=W(4m/pi^2)/2, K=pi sqrt(m/(2Y)), B=K/Y^3,
D(m)=dist(2Y/pi, 2pi Z),
```
there are absolute c,C>0 such that for every sufficiently large integer m,
```
c B (D(m)+Y^-2) <= C(m) <= C B (D(m)+Y^-2).
```
In particular both extremal orders from the preceding component paper are sharp: C(m)=Theta(sqrt(m)/log^(11/2)m) along infinitely many resonant rows, and C(m)=Theta(sqrt(m)/log^(7/2)m) along infinitely many nonresonant rows.

## 1. Localization and lower bound

Use the [transition refinements](phase-review-refinements-agent11.md) and [lower lattice formula](noninterval-phase-holes-agent11.md). All possible extra components occur in the onset strip k=K+O(B) and in an upper exit strip of bounded width. Between them there is one consecutive unstable interval; outside them all pairs are strictly stable. On the onset strip set eta=k/m, let X solve exp(X)(exp(eta X)-1)=1, and set T=pi^2 m/(2k^2), Q=X^2(X-T), f(k)=pi m/k. Uniformly,
```
X~Y, Q=2Y^3(k-K)/K+O(1/Y), Q'=Theta(1/B).
```
For the derivative, X'=-O(1/K) by implicit differentiation of the endpoint equation, and T'=-2T/k. Thus Q'=2XX'(X-T)+X^2(X'-T')=(2+o(1))Y^3/K on the strip. At k=K, T=Y, X=W(m/K)+O(eta X)=Y+O(eta X), so Q(K) is smaller in magnitude than any power Y^-N. In particular for k>=K+B/Y^2, Q>=c0/Y^2 for some absolute c0>0. For k<=K-B/Y^2, Q<=-c0/Y^2, and the necessary condition X>=T-o(Y^-N) excludes instability uniformly (the proof of section 3 of the transition refinements gives this for every fixed N since the rough lower bound x>=4T/9=Omega(Y) makes exp(-x) exponentially small in Y). We use the latter improvement only on the onset strip, not far from it.

On J=[K+B/2,K+3B/4] the earlier lower bound gives unstable when dist(f(k),odd pi)<=1, strictly stable when that distance>=2. If D>=1/10 the earlier Fourier argument gives C(m)=Omega(B), sufficient as D<=pi. Otherwise choose l with |2Y/pi-2pi l|=D. The residual successive decrement r(k)=pi m/[k(k+1)]-2pi l is monotone, of magnitude at most D+O(Y^-2)<1/5 eventually, with total decrement variation Theta(Y^-2) on J. If D exceeds a sufficiently large constant times Y^-2, its absolute magnitude is >=D/2 throughout J. If not, the first-or-last-quarter argument of the preceding component proof gives a subinterval of length Theta(B) with fixed residual sign and |r(k)|>=c1/Y^2. In both cases there is a subinterval where the lifted phase f(k)+2pi l k moves monotonically through Omega(B(D+Y^-2)) radians in steps less than 1/5. Each complete period contains a strictly stable and an unstable index in cyclic order. This proves the claimed lower bound, since B/Y^2 tends to infinity.

## 2. Analytic interpolation near the lower transition

For the refined upper bound we need exact phase decisions, not just the asymptotic error strip. We show that on the onset strip any possible unstable root is represented by a bounded signed phase distance t=H-f(k), where H is an odd multiple of pi, and there is a smooth strict decision function G(k,t) with
```
G(k,t)=Q-t^2/2+O(1/Y),
G_tt=-1+O(1/Y), G_k=Theta(1/B),
G(k,0)=Q+o(Y^-N) for each fixed N.
```
All derivatives here keep m fixed, and the estimates hold uniformly for k in the full bounded-multiple onset strip and |t|<=M, for any fixed M.

First, the previous lower lattice proof already establishes that any nonstrict root has x=mu=X-O(X^-2), k theta near pi (after conjugation), and signed distance t bounded by an absolute M depending only on the onset strip width. For the upper-angle branch t>=0, write q=pi-a and delta=pi-a-b; then t=delta/eta+q and theta=pi/k+(t-q)/m. For the lower branch t<0, give q and delta negative signs, and the same equations apply. We will use the signed variables throughout.

Let s=1/X, h=eta X, y=X-x. Put q=s p, y=s^2 v. The earlier exact triangle equations, now in signed variables, are
```
1-cos(q)=1-g+(1-g^2)/(2 A),
delta=atan(sin(q)/(A+cos(q))),
t=q+delta/eta,
```
where A=e^x=e^(-y)/(e^h-1), g=e^x(e^(eta x)-1). For the second identity, multiply B exp(-ib)=1+A exp(-iq) by exp(iq), obtaining B exp(i delta)=A+exp(iq). These equations hold for the signed branch by conjugation and odd extension in q.

Define E(h)=(e^h-1)/h with E(0)=1. Then
```
g=e^(-s^2 v) (1-s^3 v) E(h(1-s^3 v))/E(h).
```
This is real analytic in (s,h,p,v) near (0,0,t,t^2/2). Substitute into the first equation and divide by s^2:
```
(1-cos(sp))/s^2
  -(1-g)/s^2 -(1-g^2)(e^h-1)e^(s^2 v)/(2s^2)=0.
```
All quotients have removable analytic singularities at s=0 because g-1 is divisible by s^2. At s=h=0 the equation becomes p^2/2-v=0. Similarly the second equation for t becomes
```
s p + atan((e^h-1)e^(s^2 v) sin(sp) /
              (1+(e^h-1)e^(s^2 v) cos(sp)))/(s h) - t=0.
```
The arctan numerator is analytic and divisible by sh; the quotient extends analytically with value p at s=h=0. Thus the limiting system is p^2/2-v=0, p-t=0. Its Jacobian with respect to (p,v) is invertible, determinant 1. The real analytic implicit function theorem and compactness of |t|<=M give unique nearby solutions p(s,h,t), v(s,h,t), analytic on an open neighborhood of the compact parameter segment s=h=0, |t|<=M. To justify one branch on the entire segment, cover by finitely many local IFT neighborhoods and shrink the (s,h) radius so that their solutions coincide by local uniqueness on each overlap. All fixed finite partial derivatives are uniformly bounded there. In particular
```
p=t+O(s+h), v=t^2/2+O(s+h), v_tt=1+O(s+h),
```
with the same uniform convergence for any fixed number of t derivatives. Symmetry gives p odd and v even in t, and at t=0 both vanish exactly. For sufficiently small s,h>0, p has the sign of t (p_t>0), v>=0 (v_tt>0, v(0)=v_t(0)=0), and x=X-s^2 v is in [0,X]. Thus these analytic solutions yield the genuine unique triangle inversion for each bounded signed phase t: the first equation fixes its cosine q with the correct sign, the arctangent identity fixes delta, and the last equation is the monotone phase condition. At integer k, any t=H-f(k) with odd H therefore gives an actual root of P; for noninteger k the expression is only a smooth interpolation and no polynomial-root claim is needed.

Now define
```
theta=pi/k+(t-s p)/m,
G(k,t)=X^2(x-m[-log cos(theta)])
      =Q-v-R(k,t),
R=X^2(m[-log cos(theta)]-T).
```
Uniformly for bounded t, R and its first two t derivatives are o(Y^-N) for every fixed N: theta=pi/k+O(1/m), so the terms are O(Y^2/k+Y^2 m/k^4), and derivatives satisfy the same bound by the Taylor series for -log cos and bounded p derivatives. At fixed t, s'=O(1/(K Y^2)), h'=O(Y/m), by X'=O(1/K). Hence v_k=O(1/(K Y^2)+Y/m)=o(1/B). Also R_k=o(1/B): differentiating its Taylor form, theta'= -pi/k^2+O((|s'|+|h'|)/m), so after cancellation of the derivative of T the terms are O(Y^2/k^2+Y^2 m/k^5+Y^2(|s'|+|h'|)/k) plus differentiation of X^2, all o(Y^3/K). Finally v(k,0)=0. These facts give all the asserted estimates on G. In particular for large m, G_tt<=-1/2.

## 3. Exact phase window with slow endpoints

Fix a sufficiently large onset strip |k-K|<=A0 B so that the localization from section 1 holds. Take M large enough to contain all possible nonstrict-root distances from the preceding lattice theorem, and also large enough that M^2/2 exceeds the bounded supremum of Q there by at least 1. The analytic function just constructed is defined on all |t|<=M. For k>=K+B/Y^2 in this strip, G(k,0)>=c0/(2Y^2) and G(k,+/-M)<0. Strict concavity implies exactly two zeros t_-(k)<0<t_+(k); G(k,t)>0 exactly when t_-<t<t_+. For integer k the row is unstable precisely when
```
f(k)+t_-(k) < H < f(k)+t_+(k)
```
for an odd multiple H of pi. Indeed bounded signed phases realize actual roots, and every possible unstable root comes from a signed phase in this range. Equality to an endpoint causes no spurious positive-root classification; the independently derived [no-axis theorem](no-imaginary-axis-agent11.md) additionally excludes equality for actual roots.

The derivative at either zero satisfies |G_t|>=c2/Y. For example Taylor's inequality from G_tt<=-1/2 at t_+ gives
```
G(k,0) <= -t_+ G_t(k,t_+) - t_+^2/4,
```
so -G_t>=G(k,0)/t_+ + t_+/4 >= sqrt(G(k,0)). The negative endpoint is analogous. Thus the implicit function theorem and G_k=Theta(1/B) give continuously differentiable endpoints with
```
|t_-'(k)|+|t_+'(k)|=O(Y/B)=O(Y^4/K).
```

## 4. Counting lifted windows

For D>=1/10 the crude upper bound O(B) is sufficient. Otherwise choose l as above and lift f to F(k)=f(k)+2pi l k. On the entire onset strip, F'=2pi l-pi m/k^2=O(D+Y^-2), and F''=2pi m/k^3=Theta(Y/K)>0. For integer k, adding 2pi l k to H preserves its odd-lattice membership. Therefore the exact decision in section 3 is equivalently that some odd H' lies strictly between F(k)+t_-(k) and F(k)+t_+(k).

Discard the initial strip K-B/Y^2<k<K+B/Y^2, of O(B/Y^2) indices. Earlier k in the onset strip are strictly stable. Also discard the central region |F'|<=Y^5/K. Since F''=Theta(Y/K), it is a single interval of length O(Y^4). For large m, Y^4=o(B/Y^2), so these discarded integer indices contribute at most O(B/Y^2) components (adding each index to a subset of integers creates at most one new component).

On each of at most two remaining intervals F' has fixed sign and |F'|>Y^5/K. By the endpoint derivative bounds, both F+t_- and F+t_+ are strictly monotone in the same direction. For a fixed odd H', the subset of real k on either interval satisfying F+t_-<H'<F+t_+ is an interval, possibly empty: it is the intersection of one upper and one lower interval cut by monotone functions. Its integer points form a single consecutive run. The total range of F on the full onset strip has length O(B(D+Y^-2)) by its derivative bound; both t endpoints are bounded by M. Consequently the number of odd H' that can appear anywhere on the strip is O(1+B(D+Y^-2)). On each of the two remaining intervals the union of their runs has at most that many components. Restoring discarded indices, and the single long interior run and O(1) exit-strip indices, proves C(m)=O(B(D+Y^-2)). Together with the lower bound this proves the formula.

For sharp resonance, take Y_i=pi^2 i, m_i the nearest integer to (pi^2/2)Y_i exp(2Y_i). Then Y(m_i)=Y_i+O(1/m_i) by the mean value theorem, so D(m_i)=O(1/m_i)=o(Y_i^-2). This yields the lower extremal order. The nonresonant sequence from the preceding component paper gives the upper extremal order. QED.

## Status

Candidate proof; no external novelty or original-problem-count claim. This resolves the sharp-order minimum question left open in the preceding component theorem, and gives a uniform interpolation between both extrema. Independent review of the analytic IFT and lifted-window argument requested.
