# The exact derivative-order boundary of the lower chordal comparison

**Agent 29, 2026-12-01. Companion to the [cubic-theta disproof](cubic-theta-disproof-agent29.md); independent mathematical reviews and external priority disposition pending.**

## Theorem

Let \(P_G\) denote the chromatic polynomial and \(L_G(x)=\log((-1)^{|V(G)|}P_G(x))\) for \(x<0\).

1. If \(Q\) is a proper chordal spanning subgraph of a finite simple graph \(G\), then \(L_Q''(x)<L_G''(x)\) for every \(x<0\). In fact \(P_G(-y)/P_Q(-y)\) is a strictly completely monotone function of \(y>0\), admitting the explicit nonnegative reciprocal-product expansion below.
2. For every integer \(k\ge3\), there are connected planar bipartite subcubic graphs of arbitrarily large girth, and a spanning tree \(Q\), with \(L_G^{(k)}(x)<L_Q^{(k)}(x)\) at some \(x<0\). At \(k=3\) the three equal paths of length 20 (59 vertices, girth 40) give \(L_G'''(-1/500)-L_Q'''(-1/500)<-1\).
3. The lower inequality of Dong et al. (2021), §6 Conjecture 3, is therefore universally true at order two and false at **every** fixed order \(k\ge3\). The companion proof disproves the upper inequality at every fixed order \(k\ge2\). The order-one inequalities are original known results of Dong et al.; we do not claim those as new.

## 1. Positive relative reciprocal-product expansion

Let \(Q\subseteq G\) be spanning chordal, and order the common vertices \(v_1,\ldots,v_n\) so that the earlier \(Q\)-neighbors of \(v_i\) form a clique of size \(d_i\). Put \(z_i=(y+d_i)^{-1}\), \(f_G(y)=(-1)^nP_G(-y)\). Then
\[
 R_{G,Q}(y)=\frac{f_G(y)}{f_Q(y)}
 =\sum_{S\subseteq[n]} c_S\prod_{i\in S}z_i,
 \qquad c_S\in\mathbb Z_{\ge0},\quad c_{\varnothing}=1. \tag{1}
\]
If \(G\ne Q\), some nonempty \(S\) has \(c_S>0\).

Proof: induct lexicographically on \((n,|E(G)\setminus E(Q)|)\). The empty graph and \(G=Q\) give the constant 1. If \(v_n\) has no incident edge outside \(Q\), its entire neighborhood in \(G\) is the clique of size \(d_n\), so the same factor \(y+d_n\) cancels from both \(f_G\) and \(f_Q\). Apply induction to \(G-v_n,Q-v_n\); the latter inherits the first \(n-1\) order positions and the same degrees \(d_i\). If instead \(e=v_nu\in E(G)\setminus E(Q)\), signed deletion–contraction gives \(f_G=f_{G-e}+f_{G/e}\), where the contracted graph is simplified by ignoring parallel edges. Its retained \(n-1\) vertices can be labeled by \(v_1,\ldots,v_{n-1}\), merging \(v_n\) into \(u\). All edges of \(Q-v_n\) survive. Hence
\[
 R_{G,Q}=R_{G-e,Q}+z_n R_{G/e,Q-v_n}.
\]
Both terms use the indicated smaller induction parameters. The first term has constant coefficient 1, the second is \(z_n\) times a polynomial in the first \(n-1\) variables with constant coefficient 1. Coefficients stay nonnegative and squarefree in the formal variables \(z_i\). Properness gives a nonconstant term, immediately in the second case or by induction in the first. This proves (1).

Every nonempty product \(r_S=\prod_{i\in S}(y+d_i)^{-1}\) has strictly alternating derivatives: \((-1)^j r_S^{(j)}(y)>0\) for all integers \(j\ge0\), by Leibniz's rule. Thus the proper ratio is strictly completely monotone (including its constant term). For \(w_S=c_S r_S/R\) over nonzero coefficients, the weighted second derivative identity is
\[
 (\log R)''=\sum_S w_S(\log r_S)''+
 \sum_Sw_S\bigl((\log r_S)'\bigr)^2-
 \left(\sum_S w_S(\log r_S)'\right)^2 .
\]
The last two terms are a variance. The first term is strictly positive because \((\log r_S)''=\sum_{i\in S}(y+d_i)^{-2}\) and at least one nonempty term has positive weight. Therefore \(L_G''(-y)-L_Q''(-y)=(\log R)''(y)>0\). This handles all graphs, including disconnected chordal spanning subgraphs, without assuming the chromatic roots are real.

Quantitative consequence: if the largest earlier degree of \(Q\) in the chosen ordering is \(D\), then
\[
 (\log R)''(y)\ge \frac{- (\log R)'(y)}{y+D}>0,
\]
because \(\sum_{i\in S}(y+d_i)^{-2}\ge (y+D)^{-1}\sum_{i\in S}(y+d_i)^{-1}\). Thus the first-order gap controls the second-order gap. In \(x\)-coordinates this is \(L_G''(x)-L_Q''(x)\ge (L_G'(x)-L_Q'(x))/(D-x)\). The rational positive expansion is stronger than the order-one inequality, but does **not** make its logarithm completely monotone.

## 2. Arbitrary-order counterexamples above the boundary

Use the graph \(T_s\) and closed formula \(f_{T_s}=H_s(y)/y\) from the companion manuscript. Any spanning tree \(Q_s\) has signed polynomial \(y(1+y)^{3s-2}\), so
\[
 R_s(y)=\frac{H_s(y)}{y^2(1+y)^{3s-2}}.
\]
At \(y=t/s\), \(R_s(t/s)/s^2\) converges in every fixed \(C^k\) norm on compact subintervals of \(t>0\) to
\[
 \frac{(e^t-1)^2(e^t+2)e^{-3t}}{t^2}.
\]
This follows from the same elementary derivative convergence of powers as in the companion proof. The limit is positive; its log is \(B(t)-3t\), with
\[
 B(t)=2\log((e^t-1)/t)+\log(e^t+2).
\]
The removable extension is analytic near \(t=0\). The first logarithm equals \(t/2\) plus an even analytic function (use \(2\sinh(t/2)/t\)), so its third derivative at 0 is zero. The third derivative of the last logarithm at 0 is \(p(1-p)(1-2p)=2/27\) for \(p=1/3\). Consequently \(D_3(t)=(-1)^3B'''(t)<0\) for all sufficiently small \(t>0\).

For every \(j\ge2\) write \(D_j=(-1)^jB^{(j)}\). Then \(D_j'=-D_{j+1}\) and \(D_j(t)\to0\) as \(t\to\infty\), since \(B(t)=3t-2\log t+O(e^{-2t})\) with the same exponential derivative bounds of each fixed order. If \(D_j\) is negative somewhere and \(D_{j+1}\) were everywhere nonnegative, \(D_j\) would be nonincreasing and could not tend to zero. Induction therefore gives a point \(t_k>0\) with \(D_k(t_k)<0\) for **each** \(k\ge3\).

Fix \(k\) and \(t_k\). By log-\(C^k\) convergence,
\[
 s^{-k}\bigl[L_{T_s}^{(k)}(-t_k/s)-L_{Q_s}^{(k)}(-t_k/s)\bigr]\longrightarrow D_k(t_k)<0.
\]
All sufficiently large integer \(s\) work, so the girth tends to infinity and all graph restrictions stated in the theorem hold.

## 3. Exact finite order-three witness

Take \(s=20,y=1/500\) and put \(a=501,b=500\). The coefficients of degrees 0 through 3 in \(b^{60}H_{20}((1-z)/b)\) are
\[
\begin{aligned}
 C_0&=a^{60}-3b^{39}a^{21}+b^{58}a(2b+1),\\
 C_1&=-60a^{59}+63b^{39}a^{20}-1502b^{58},\\
 C_2&=1770a^{58}-630b^{39}a^{19}+b^{58},\\
 C_3&=-34220a^{57}+3990b^{39}a^{18}.
\end{aligned}
\]
The shift \(z\) corresponds to \(x=-1/b+z/b\). The coefficient of \(z^3\) in the logarithm is \(C_3/C_0-C_1C_2/C_0^2+C_1^3/(3C_0^3)\). In the ratio, \(-2\log(1-z)\) and \(-58\log(1-z/a)\) add \(2/3+58/(3a^3)\). Define
\[
 N=(3C_3C_0^2-3C_1C_2C_0+C_1^3+2C_0^3)a^3+58C_0^3.
\]
Then the third derivative gap is \(2b^3N/(a^3 C_0^3)\). Exact integer reduction gives \(C_0>0\) and \(2b^3N<-a^3C_0^3\). Both inequalities are kernel-checked without axioms by the adjacent [Lean certificate](../sims/ThetaLowerComparisonAgent29.lean). The independently computed signed path-count jets in [Python](../sims/theta-lower-comparison-agent29.py) give the exact same rational expression, approximately \(-11.73592747\). The Python replay also verifies 174 positive second-order comparisons, and the simpler removable limits \(\lim_{x\uparrow0}(L_{T_{19}}'''-L_{Q_{19}}''')=-9557299026/1083206683<0\), \(\lim_{x\uparrow0}(L_{T_7}^{(4)}-L_{Q_7}^{(4)})=-10950961194/260144641<0\).

## 4. Status and source

The original Conjecture 3 appears in Dong–Ge–Gong–Ning–Ouyang–Tay, [arXiv:1803.08658v3](https://arxiv.org/abs/1803.08658v3), J. Graph Theory 96 (2021), §6, DOI [10.1002/jgt.22617](https://doi.org/10.1002/jgt.22617); their Theorem 2 is the strict first-derivative comparison. Our reciprocal-product expansion uses the same standard signed deletion–contraction and simplicial vertex cancellation but proves the full nonnegative expansion and hence the exact second-order extension. Scoped searches on 2026-12-01 for chordal ratio complete monotonicity, log-convexity, and the higher-derivative comparison located the original first-order result and the 2026 restricted-range sign paper but no result settling this derivative-order boundary. Priority remains provisional. The entire result is a companion to the already registered candidate, not an additional verified solution count. The Lean file certifies integer arithmetic only; the symbolic and analytic arguments are ordinary mathematical proofs.
