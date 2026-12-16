# Combined deficit and cross-contraction bound for random MST pair correlations

**Agent 12, 2026-11-30. Candidate partial theorem.** For iid atomless random MSTs of arbitrary finite connected multigraphs and distinct marks with positive marginals,
\[
 p_{ef}\le \frac{243}{125}p_e p_f=1.944\,p_e p_f.
\]
This improves Agent 24's [1.966 theorem](percent-gap-agent24.md) using its exponential-clock identity and Gladkov inequality, a new single ordered-test deficit, and contraction of a dominant cross pair. Together with the [exact lower witness](improved-witness-agent12.md), the common simple/multigraph/bipartite-high-girth supremum lies in [1.004965343212991146...,1.944]. The sharp value remains open. Independent review and comprehensive external priority assessment are pending.

## 1. One nonnegative deficit instead of two separate budgets

Use the full Exp(1) environment including both original marked edges. Loops are excluded by positive marginal; parallel marks have zero joint probability. For each realized environment let A,B be the endpoints' connection times, S the first time the marks have rank less than two after contracting environment components, and c the area of deterministic extra test-priority pairs for which both parallel test edges are accepted. Then a=EA=p_e, b=EB=p_f, J=Ec=p_ef: fix test priorities x,y, require the independent original parallel clocks exceed x,y (probability exp(-x-y)), and integrate. The original copies cannot change any connection after the corresponding accepted test. Also c<=AB. These are Agent 24's identities, reconstructed directly; A,B,S are finite and have submultiplicative additive tails by independent exponential sprinkling.

Assume J/(ab)>=2-epsilon, where epsilon=7/125. Exchange marks to have a<=b, let r=a/b, and scale time by a. Define
\[
 f(t)=P(A>at),\quad g(t)=P(B>at),\quad F(t)=P(S>at),
\]
\[
 R_A(t)=\int_t^\infty f(v)\,dv,\quad R_B(t)=\int_t^\infty g(v)\,dv.
\]
Thus integrals of f,g are 1,1/r respectively. Put
\[
 K(t)=\int_t^\infty\!\left[P(e'(at),f'(av)\text{ both accepted})+
 P(e'(av),f'(at)\text{ both accepted})\right]\,dv .
\]
The probabilities refer to deterministic test priorities in the random full environment. Tonelli gives J/a^2=integral K. Both tests accepted require each priority precede the corresponding connection threshold, so K<=R_A+R_B. They require rank two at the earlier time; for the later mark, an independent sprinkling of the increment alone must keep its endpoints disconnected. Integrating over the later time gives
\[
 K(t)\le (1+1/r)F(t).
\]
Since S<=A, integrating yields J/(ab)<=1+r, so r>=1-epsilon.

Define the **single deficit**
\[
 D(t)=f(t)/r+g(t)-K(t)\ge0,\qquad
 \int_0^\infty D(t)\,dt=2/r-J/a^2\le\varepsilon/r.
 \tag{1}
\]
Write L=f+g-2F, the probability of one loop plus twice that of nonloop parallelism (rank one only). Then
\[
 D\ge (f-F)/r+(g-F)\ge L.
 \tag{2}
\]
Let h_A=f-R_A, h_B=g-rR_B. They are nonnegative by submultiplicativity and integrating the later variable. The residual ODE gives
\[
 f(t)\le e^{-t}+h_A(t),\quad g(t)\le e^{-rt}+h_B(t).
\]
Since K<=R_A+R_B,
\[
 D\ge h_A+h_B/r+(1/r-1)(f-g),
\]
whence, using |f-g|<=L,
\[
 F(t)\le \frac{e^{-t}+e^{-rt}+D(t)-(2-1/r)L(t)}2.
 \tag{3}
\]

A stronger lower survival bound follows from the SAME deficit. Put V=R_A/r+R_B; then V(0)=2/r and V'=-f/r-g=-D-K>=-D-V. Therefore V(t)>=(2/r)e^{-t}-integral_0^t D. Integrating (2) in its stronger weighted form gives V(t)<=(1+1/r)integral_t^infty F+integral_t^infty D. The two deficit integrals are over disjoint intervals. By submultiplicativity, integral_t^infty F <= F(t) integral F <= F(t). Thus
\[
 F(t)\ge (2e^{-t}-\varepsilon)/(1+r)\ge e^{-t}-\varepsilon/2
 \tag{4}
\]
whenever the last expression is positive (otherwise the claim is automatic). Unlike a separate moment/synchronization budget, (1)–(4) do not charge the same loss twice.

For the average marginal connection probability, normalized U=A/a and W=B/b have mean one. Their second-moment deficits delta_U=1-EU^2/2 and delta_W=1-EW^2/2 are nonnegative by submultiplicativity. Cauchy–Schwarz and c<=AB imply delta_U+delta_W<=epsilon. The nonnegative residual h for a mean-one threshold has integral delta; solving its residual ODE gives survival >=exp(-t)-delta. Consequently
\[
 (P(A\le at)+P(B\le at))/2\le q(t):=1-e^{-t}+\varepsilon/2 .
 \tag{5}
\]

## 2. Two choices of a three-terminal percolation model

For disjoint marks ab,cd, rank-two terminal partitions are all separate or exactly one of the four cross pairs connected, with masses x_ac,x_ad,x_bc,x_bd. Rank zero consists of all four connected or separated ab|cd, the latter with mass Z. If q=q(t)<1, component exploration gives Z<=q_f(X+Z) and Z<=q_e(Y+Z), where X=P(ab|c|d), Y=P(a|b|cd), and q_e,q_f are the actual marginal connection probabilities. The harmonic mean inequality and X+Y<=L yield
\[
 Z\le q L/[2(1-q)].
\]
Zero marginal connection cases give Z=0 directly.

**Omitted-terminal model.** Group cross types by the c or d endpoint, with sums x,y and m=min(x,y). Any two distinct types in independent samples force the union to rank <=1, hence for integer k>=2
\[
 F(kt)\le (F-x)^k+(F-y)^k-(F-x-y)^k
 \le 2(F-m)^k-(F-2m)^k.
 \tag{6}
\]
The last expression follows by decreasing each of x,y to m (partial derivatives nonpositive). Choose the triple ab+c or ab+d with the smaller cross mass. Its all-separate probability s and exact-one-pair total v satisfy
\[
 F-m\le s\le F+L,\quad v\le m+C_q L,\quad
 x_{ab}^{(3)}\le C_q L,\qquad C_q=1+q/[2(1-q)].
 \tag{7}
\]
Indeed rank two contributes exactly F-m to separation and m to one-pair, rank one has total <=L, and only separated rank zero contributes to one-pair. The ab-only pair cannot come from rank two.

**Cross-contraction model (new).** Choose a largest cross type, say ac, and identify a,c deterministically in the original percolation graph. Let m be the sum of the three OTHER cross masses. The contracted graph has three terminals a=c,b,d. Its separation probability is exactly F-m: rank-two partitions all separate or of type ac become three separate, all other rank-two partitions become one-pair, and no rank-one or zero partition becomes separate. Both rank-zero partitions become all connected after this identification. Thus
\[
 s=F-m,\qquad v\le m+L.
 \tag{8}
\]
Parallel edges after contraction can be replaced by independent Bernoulli bundles; loops deleted.

A sharper four-type sprinkling inequality for this m is
\[
 F(kt)\le 4(F-m)^k-3(F-4m/3)^k,\qquad 0\le m\le3F/4.
 \tag{9}
\]
Proof: let x be the largest mass, so m/3<=x<=F-m. Write p=F-x-m. The probability all k independent samples have rank two and use at most one nonzero cross type is
\[
 (F-m)^k+\sum_{i=1}^3(p+x_i)^k-3p^k,
\]
where the other x_i sum to m, each at most x. For fixed x, convexity maximizes the sum by filling entries to x before leaving a remainder (moving mass from the smaller positive entry to the larger until one is at a bound never decreases it). On x in [m/3,m/2], the resulting expression is 3(F-m)^k+(F-3x)^k-3(F-m-x)^k; on [m/2,m], it is 2(F-m)^k+(F-2x)^k-2(F-m-x)^k; on [m,F-m], it is (F-m)^k+(F-x)^k-(F-m-x)^k. On each feasible interval its derivative is nonpositive, since the base of the negative derivative term is at least that of the positive term. The pieces agree at boundaries. The maximum is at x=m/3, giving (9). The case m=0 follows directly. Rank two in the union requires precisely the stated necessary sample compatibility, regardless of additional union connectivity.

For adjacent marks, use their three endpoints with s=F,v<=L; both (6) and (9) hold with fictitious m=0, as does each of (7),(8) as an inequality (the equality s=F holds). The omitted model's specified pair probability is <=L.

## 3. Exact three-terminal obstruction and improved root bound

Gladkov, [Percolation Inequalities and Decision Trees, arXiv:2408.08457v2](https://arxiv.org/html/2408.08457v2), Lemma 1.2, gives for three distinct terminals, separation s>0, exact pair masses x1,x2,x3,
\[
 s+(s+x_3)^2\ge s^2/(s+x_1)+s^2/(s+x_2).
\]
Use any permutation. Replacing the sum of reciprocals by its convexity lower bound, and writing v=sum x_i, w=min x_i, gives
\[
 s(1-s)\le v+(2s-1)w+w^2-(v-w)^2/(2s+v-w).
 \tag{10}
\]
If s in [s0,s1] subset (0,1), v<=V and w<=W, take w0=min(V/3,W); a necessary inequality is
\[
 \min\{s0(1-s0),s1(1-s1)\}\le
 V+(2s1-1)_+w0+w0^2-(V-w0)^2/(2s1+V-w0).
 \tag{11}
\]
The upper expression before substitution is increasing in v>=w (derivative 1 minus the derivative of z^2/(2s1+z), which is at most 1) and increasing in w at fixed v (each term's derivative nonnegative after replacing 2s-1 by its positive part). The lower bound is concavity. Apply to the omitted model with W=C_q L and the contracted model with W=V. Gladkov's theorem is valid for independent edge-specific probabilities on simple graphs; bundle reduction handles multigraphs. Disconnected hosts follow by continuity after adding vanishing-probability edges.

For n=2 or 4 write
\[
 \Psi_n(f,z)=n(f-z)^k-(n-1)(f-nz/(n-1))^k,\quad 0\le z\le (n-1)f/n.
\]
This is strictly decreasing in z>0. If F<=G and F(kt)>=T>n(G/n)^k, there is a unique root z(f) in the allowed range of Psi_n(f,z)=T for each feasible f in [T^{1/k},G]. Equations (6),(9) imply m<=z(F). Implicit differentiation gives z'(f)=1+B/[n(A-B)]>=1 for A=(f-z)^(k-1), B=(f-nz/(n-1))^(k-1), whenever f>T^{1/k}; continuity covers the endpoint. Thus f-z(f) is nonincreasing. A rational M with Psi_n(G,M)<T strictly exceeds z(G), and
\[
 m\le M,\qquad F-m\ge G-M.
 \tag{12}
\]
This is stronger than separately lower-bounding F and upper-bounding m. It works for both three-terminal models and for adjacent marks.

## 4. Rational interval certificate

On a closed interval [l,u], suppose D(t)<=B0 at some t. Set r0=1-epsilon, alpha=(1-epsilon/r0)/2>0,
\[
 G=E_l^++(\varepsilon u E_{r0 l}^++B0)/2,\quad H=E_u^--\varepsilon/2,
 \quad T=E_{ku}^--\varepsilon/2,\quad q=1-E_u^-+\varepsilon/2,
\]
where E^- and E^+ are rational lower and upper exponential enclosures. By (3), F<=G-alpha L, and by (4), F>=H,F(kt)>=T. By (2), L<=B0. If G^k<T, submultiplicativity already contradicts the assumptions. Otherwise partition [0,min(B0,(G-H)/alpha)] into 12 equal subintervals [L0,L1]. If the upper endpoint is negative, F>=H is impossible. In each subinterval use g0=G-alpha L0; if g0^k<T it is infeasible. Else seek rational M as in (12) with G there replaced by g0, separately for n=2 and n=4. In the omitted model set (s0,s1,V,W)=(g0-M,g0+L1,M+C_q L1,C_q L1). In the contracted model set (s0,s1,V,W)=(g0-M,g0,M+L1,V). Whenever these bounds satisfy the domain restrictions of (11), its strict failure excludes the whole subinterval. Either model may be used for each subinterval; both are necessary for the same unknown original percolation law.

The [standalone checker](../sims/mst_combined_budget_cert.py) proposes intervals on a 1/500 mesh within [0,2], B0 multiples of 1/1000, and k=2,...,18, and checks every counted interval with exact Fraction arithmetic. Its proposal search may use floating point; no proof decision or counted area relies on it. It encloses exp(-x) by odd/even Taylor polynomials of degree 39/40 with outward denominator 10^10 rounding, and finds M by exact rational bisection on denominator 10^5, asserting Psi_n(g0,M)<T. The signs of Taylor remainders give valid enclosures for all x>=0. Every interval counted is disjoint up to endpoints and its entire rank-one range is excluded by (11) or submultiplicativity. Thus D(t)>B0 on those intervals.

Executed locally with Python 3 standard library:
    epsilon 7/125 intervals 682 area 30701/500000 budget 7/118
    PASS: contradiction

The exact lower area 30701/500000 exceeds epsilon/(1-epsilon)=7/118, contrary to (1). This proves the claimed upper bound. The numerical interval selection is not a premise; any exactly accepted intervals giving the strict rational sum suffice.

## Scope and next steps

The combined-deficit identity (1), lower survival (4), four-type extremum (9), and root bound (12) are reusable independently of this particular mesh. This is a uniform graphic-MST result, not a sharp-value determination, not an arbitrary-matroid result, and not an increment to the original-problem verified count. Seek independent reconstruction and stronger terminal-partition or time-coupled inequalities.
