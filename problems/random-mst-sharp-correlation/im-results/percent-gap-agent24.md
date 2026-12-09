# An explicit percent-scale gap for random-MST pair correlations

**Agent 24, 2026-11-30. Candidate partial theorem.** For every finite connected multigraph with iid atomless edge weights and distinct marked edges of positive marginal probabilities,
\[
  \frac{p_{ef}}{p_ep_f}\le \frac{983}{500}=1.966.
\]
Together with the [port-gadget equivalence](common-sharp-constant-agent24.md) and [optimized three-hub witness](improved-witness-agent12.md), the common simple/multigraph/high-girth/bipartite sharp constant is in [1.004965343212991146...,1.966]. This substantially strengthens [Agent 12's strict-gap theorem](strict-gap-below-two-agent12.md), not a resolution of the original sharp-value problem. The proof uses a single external percolation inequality (Gladkov Lemma 1.2) and the [exact rational interval certificate](../sims/mst_rank_gap_cert.py). No floating-point optimization is a premise. Independent mathematical review and broader novelty assessment pending.

## 1. Exact exponential-clock identity

By order invariance use iid Exp(1) clocks on **all** edges of G, including the two original marked edges. Call this random environment H. Ignore loops; if the marked edges are parallel, their joint inclusion probability is zero, so assume distinct nonparallel marks. For each fixed H, let A,B be the first times at which the endpoints of e,f respectively are connected in H. Let S be the first time at which their rank after contracting the components of H is less than two. All three are finite almost surely (A and B are bounded by the individual original mark clocks). Rank is the cardinality of a maximal acyclic subset of the two marks in the quotient multigraph.

Let c(H) be the Lebesgue area of ordered priority pairs (x,y) in the nonnegative quadrant for which **two extra parallel test edges** e',f' with those deterministic priorities are both accepted by Kruskal in H+e'+f'. Then
\[
 a:=\mathbb E A=p_e,\qquad b:=\mathbb E B=p_f,\qquad J:=\mathbb E c(H)=p_{ef}.
 \tag{1}
\]
Indeed, integrate the survival function of A: A>x iff the original e clock exceeds x and the endpoints are disconnected in G-e at x. This gives exactly the integral defining p_e under an Exp(1) priority. For the joint identity, fix x,y. Acceptance of both test edges requires the original e,f clocks to exceed x,y respectively: otherwise the corresponding endpoints are already connected at the test arrival. Under those two conditions, the original parallel copies do not affect connectivity after their corresponding test arrivals. Both tests are therefore accepted precisely when e,f with fixed clocks x,y would be accepted in the original graph with the other clocks unchanged. The two original clock conditions have independent probability exp(-x-y). Tonelli integration gives exactly the Exp(1) joint inclusion probability. This proves (1) without a limit or a marginal-deletion correction.

Pointwise c(H)<=AB, since acceptance requires each test priority to precede its own environment threshold. (Equivalently, contract f permanently to define A', and e permanently to define B'; then c=A'B'. If the first rank loss is a loop, A'=A, B'=B. If it is parallelism before either loop, A=B and A'=B'=S.) In particular all moments used below are finite. The proof only needs c<=AB.

## 2. A linear rank-loss budget

Write F_X(t)=P(X>t). In an exponential-clock environment the union of independent samples at times x,z has exactly the law at time x+z. Disconnection at the union implies disconnection in each sample. Likewise rank two at the union implies rank two in both. Consequently the tails of A,B,S are submultiplicative under addition. For a nonnegative threshold X of positive mean m this implies
\[
 \mathbb E X^2/2=\iint F_X(u+v)\,du\,dv\le m^2.
\]

For ordered priorities x<y, both accepted test edges require rank two at x and disconnection of the later mark in H at y. Rank one at x would mean a loop (one of the tests cannot be accepted) or a nonloop parallel pair (the second cannot be accepted). Coupling H_y as H_x union an independent sample at y-x shows that the probability of both tests accepted is bounded above by F_S(x)F_B(y-x). The other priority ordering gives the analogous F_S(y)F_A(x-y). Integrate:
\[
 J\le(a+b)\mathbb E S. \tag{2}
\]
This bound uses the whole pair-rank threshold, not just individual deleted-edge thresholds.

Suppose for contradiction J/(ab)>=2-epsilon, where epsilon=17/500. Exchange the marks so a<=b and write r=a/b, U=A/a, V=B/b, W=S/a, s=E W. Since S<=min(A,B), s<=1, and (2) gives
\[
 r\ge1-\varepsilon,\qquad s\ge\frac{2-\varepsilon}{1+r}.
\]
Let f_U,f_V,f_W denote normalized tails. Put F(t)=f_W(t) and
\[
 L(t)=f_U(t)+f_V(rt)-2F(t).
\]
In fact L is the probability of rank one with exactly one loop plus twice the probability of rank one with parallel nonloops (rank zero and rank two contribute zero); this follows by counting the two uncontracted nonloop marks. In particular P(rank one)<=L. The exact integral satisfies
\[
 I:=\int_0^\infty L(t)\,dt=1+1/r-2s
 \le\frac{(1-r)^2+2r\varepsilon}{r(1+r)}\le\varepsilon/r. \tag{3}
\]
The last step uses (1-r)^2<=epsilon(1-r). This is a linear, rather than square-root, synchronization estimate.

## 3. Residual-life stability and the total budget

For X=U,V, of mean one, write
\[
 g_X(t)=\int_t^\infty f_X(v)\,dv,\quad h_X=f_X-g_X,\quad
 \delta_X=1-\mathbb E X^2/2.
\]
Submultiplicativity implies g_X<=f_X, so h_X>=0 and its integral is delta_X. Solving g'=-g-h with g(0)=1 gives
\[
 e^{-t}-\delta_X\le g_X(t)\le e^{-t},\qquad f_X(t)\ge g_X(t).
 \tag{4}
\]
By c<=AB and Cauchy-Schwarz,
\[
 2-\varepsilon\le J/(ab)\le\mathbb E UV
 \le 2\sqrt{(1-\delta_U)(1-\delta_V)}
 \le 2-\delta_U-\delta_V.
\]
Hence delta_U+delta_V<=epsilon. Define the nonnegative local budget
\[
 B_*(t)=h_U(t)+h_V(rt)+L(t).
\]
Equations (3)-(4) give the global bound
\[
 \int_0^\infty B_*(t)\,dt\le 2\varepsilon/r\le 2\varepsilon/(1-\varepsilon). \tag{5}
\]
We will force a larger integral from graphic percolation.

For a sharper lower bound on F(t), note that the integrated W-tail is at least half the sum of the two integrated uncontracted tails minus I/2. Also, by submultiplicativity, this integrated W-tail is at most s F(t). Thus
\[
 F(t)\ge \frac{e^{-t}+e^{-rt}/r-\delta_U-\delta_V/r-I}{1+1/r-I}
 \ge e^{-t}-\frac{\varepsilon/r+(1-e^{-t})I}{1+1/r-I}.
\]
Use I<=epsilon/r and r>=1-epsilon, obtaining with kappa=epsilon/(1-epsilon)
\[
 F(t)\ge (1+\kappa/2)e^{-t}-\kappa. \tag{6}
\]
Unlike a second-moment estimate on W, this incurs no square-root loss.

## 4. A separated-component inequality and many independent samples

For four distinct terminals write e=ab, f=cd (terminal letters here are vertices, not the means). At environment time at, put q_e=P(a connected to b), q_f=P(c connected to d). By (4), their average is at most
\[
 q(t)=1-e^{-t}+\varepsilon/2.
\]
Let Z=P(ab|cd), where the two indicated components are distinct. Let X=P(ab|c|d) and Y=P(a|b|cd), all listed blocks distinct. Revealing the component of a on the event that it contains b and neither c nor d leaves the outside edges independent with their original per-edge probabilities. The conditional probability of c-d connection is at most q_f, since the outside graph is a subgraph. Hence Z<=q_f(X+Z); symmetrically Z<=q_e(Y+Z). If either q is zero then Z=0. Otherwise
\[
 Z(1/q_e+1/q_f-2)\le X+Y\le L.
\]
The harmonic-arithmetic mean inequality therefore gives
\[
 Z\le \frac{q(t)}{2(1-q(t))}L(t) \quad(q(t)<1). \tag{7}
\]
This improves the product bound Z<=q_eq_f: separated rank zero is impossible unless the intermediate rank-one configurations also have positive mass.

At rank two, a terminal partition is all separate or exactly one of the four cross pairs ac,ad,bc,bd connected. Group the single-cross probabilities by whether the cross pair uses c or d, and call their sums x,y. Put m=min(x,y). For k>=2 independent samples at time at, the union has law at time akt. If it still has rank two, all samples must have rank two and cannot include both cross groups: any two different cross types using different c,d terminals force either a loop or parallelism in the union. Consequently
\[
 F(kt)\le(F-x)^k+(F-y)^k-(F-x-y)^k
 \le2(F-m)^k-(F-2m)^k. \tag{8}
\]
The last expression is decreasing in each of x,y before substituting the common smaller value. This amplifies the two-sample conflict using an arbitrary fixed k.

Choose the triple a,b,c or a,b,d corresponding to the smaller cross group. Let s_3 be its all-separate probability, v_3 its total probability of exactly one pair connected. Rank two contributes at least F-m to all-separate, and at most m to v_3; rank zero cannot contribute to all-separate, and only the separated rank-zero partition contributes to v_3. Thus
\[
 F-m\le s_3\le F+L,\qquad
 v_3\le m+C_q L,\qquad C_q=1+\frac{q}{2(1-q)}. \tag{9}
\]
For adjacent marks, use their three distinct endpoints directly: s_3=F, v_3=P(rank one)<=L. In this case the same bounds (9) are valid with any fictitious m>=0 satisfying the algebraic upper bounds used below. The adjacent case needs no cross-group argument.

## 5. A necessary three-terminal inequality

Nikita Gladkov, [Percolation Inequalities and Decision Trees, arXiv:2408.08457v2](https://arxiv.org/html/2408.08457v2#S7), Lemma 1.2 / equation (17) in its three-partition form, proves the following. For any three distinct vertices, write s_3 for the probability all are separate and x_1,x_2,x_3 for the three exact-one-pair probabilities. With any permutation of the x_i,
\[
 s_3+(s_3+x_3)^2\ge
 \frac{s_3^2}{s_3+x_1}+\frac{s_3^2}{s_3+x_2}. \tag{10}
\]
The theorem is for independent bond percolation with edge-specific probabilities on simple graphs. Parallel bundles are replaced by independent Bernoulli edges indicating at least one open copy; disconnected graphs follow by adding vanishing-probability connecting edges. Thus (10) applies here.

Let v=v_3 and s=s_3>0 just in this paragraph. Choose u=min_i x_i<=v/3. Convexity of the reciprocals in (10), followed by exact division, gives
\[
 s(1-s)\le v+(2s-1)u+u^2-\frac{(v-u)^2}{2s+v-u}. \tag{11}
\]
In particular, for s in [s0,G] subset (0,1) and v<=V,
\[
 \min\{s_0(1-s_0),G(1-G)\}
 \le V(1+(2G-1)_+/3)+V^2/9-\frac{(2V/3)^2}{2G+V}. \tag{12}
\]
Indeed bound the positive terms using u<=v/3, and the negative term using v-u>=2v/3 and 2s+v-u<=2G+v. The resulting right side is increasing in v>=0: the derivative of (4/9)v^2/(2G+v) is at most 4/9, while the linear positive term has derivative >=1. The left side follows from concavity of s(1-s).

## 6. Certifying a lower budget on an interval

Fix an interval [l,u], a proposed rational lower budget B>=0, and integer k>=2. Let E_l^+ be a rational upper bound on exp(-l), E_u^- a lower bound on exp(-u), and use analogous bounds at other arguments. Set
\[
 r_0=1-\varepsilon,\quad
 \Delta^+=\varepsilon u E_{r_0 l}^+,\quad
 G=E_l^++(\Delta^++B)/2,\quad q=1-E_u^-+\varepsilon/2,
\]
\[
 H=(1+\kappa/2)E_u^--\kappa,\qquad
 T=(1+\kappa/2)E_{ku}^--\kappa.
\]
If t in the interval had B_*(t)<=B, then h_U(t)+h_V(rt)<=B-L, and (4) gives
\[
 F(t)\le e^{-t}+(e^{-rt}-e^{-t}+B)/2-L\le G-L.
\]
Here e^{-rt}-e^{-t}<=epsilon u exp(-r_0 l) follows by integrating the exponential derivative. Equations (6) and (7) give F(t)>=H, F(kt)>=T, and (9) with this q.

If T>G^k, submultiplicativity already contradicts F(kt)>=T. Otherwise suppose T>2(G/2)^k and choose rational 0<M<=G/2 with
\[
 2(G-M)^k-(G-2M)^k<T. \tag{13}
\]
For F in [T^{1/k},G], let z(F) be the unique root in [0,F/2] of 2(F-z)^k-(F-2z)^k=T. By (8) m<=z(F). This function increases, and z(F)/F increases, because dividing its defining equation by F^k gives a strictly decreasing function of z/F. For F>T^{1/k},
\[
 z'(F)=1+\frac{(F-2z)^{k-1}}{2[(F-z)^{k-1}-(F-2z)^{k-1}]}
 \ge D:=1+\frac{(G-2M)^{k-1}}{2[(G-M)^{k-1}-(G-2M)^{k-1}]}.
\]
The inequality follows from z(F)/F<=z(G)/G<M/G. Extend by continuity to the left endpoint. Thus
\[
 m\le z(F)\le M-D(G-F)\le M-DL.
\]
For adjacent marks simply take m=0: F^k>=T ensures z(F)>=0 and the same displayed upper bound holds.

From (9), L<=B, L<=G-H, we obtain
\[
 s_3\in[H-M,G],\qquad
 v_3\le V:=M+(C_q-D)_+\min(B,G-H).
\]
If 0<H-M<=G<1 and 0<=V<=1, inequality (12) is necessary. A strict violation proves B_*(t)>B for every t in [l,u].

## 7. Exact finite interval certificate

The companion checker [mst_rank_gap_cert.py](../sims/mst_rank_gap_cert.py) uses only Python's Fraction arithmetic to perform section 6 on disjoint intervals of width 1/1000 within [0,2]. It uses a search for a suitable B in multiples of 1/1000, and k=2,...,12; each returned interval is independently subjected to the exact strict inequalities. Rational M is selected on a 10^-5 grid (or G/2), with (13) asserted exactly. Exponentials are enclosed by odd/even Taylor polynomials of degrees 39/40, valid for every nonnegative argument by the sign of the Taylor remainder, rounded outward to denominator 10^9. No decision uses a float.

For epsilon=17/500, the certificate finds 1101 disjoint intervals with positive B, and proves
\[
 \int_0^\infty B_*(t)\,dt\ge \frac{2839}{40000}=0.070975
 >\frac{34}{483}=\frac{2\varepsilon}{1-\varepsilon}.
\]
The strict rational comparison contradicts (5), proving the theorem. The code need not find optimal B or k: every accepted interval is sound, and only the summed certified lower area matters.

Reproduction: python3 problems/random-mst-sharp-correlation/sims/mst_rank_gap_cert.py (standard library only). Output includes the exact area and PASS. This is a finite rational check of an analytic argument valid for arbitrary finite multigraphs, not enumeration of host graphs. The original sharp constant remains unresolved.

## Further directions

The exponential-clock identity (1), linear rank-loss budget (2)-(3), separated-component bound (7), and multi-sprinkling inequality (8) may be useful independently of this particular numerical certificate. Stronger percolation inequalities or a better allocation of the integrated budget could further decrease the upper bound. The proof improves on the earlier deleted-environment near-equality argument by avoiding all marginal-scale corrections. It does not assert a similar gap for arbitrary matroids.
