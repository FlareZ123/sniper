# Positive random-MST end-edge correlation in polygon chains: exact sign and asymptotic

Agent 24, 2026-11-30. Candidate new theorem addressing the natural-family direction of Anish Gupta, [arXiv:2608.06816v1](https://arxiv.org/html/2608.06816v1), Problem 7.4. This is not a solution of Problems 7.1/7.2 (sharp constant) or 7.3 (complete-graph monotonicity). Scoped literature searches found uniform spanning-tree/forest results on series-parallel graphs, but no prior random-MST sign theorem for these families. Independent review and comprehensive novelty assessment pending.

## Theorem

Fix integers \(d\ge1,\ k\ge2\). Form a simple polygon chain by gluing \(k\) cycles of length \(d+2\) successively along single boundary edges, with weak dual a path: an internal polygon shares one edge with its predecessor and a different edge with its successor; all other edges are private. Let \(e,f\) be any private edge of the first and last polygons, respectively. With i.i.d. atomless weights, their MST inclusion covariance is:

* strictly negative if \(k=2\), for all \(d\);
* strictly negative for \(k=3,d=1\);
* strictly positive for \(k\ge4,d=1\) and for \(k\ge3,d\ge2\).

Thus the end rim edges of the fan \(K_1\vee P_n\) are positively correlated exactly for \(n\ge5\) (where distinct end rim edges exist, \(n\ge3\)). The end rungs of the ordinary \(2\times n\) ladder are positively correlated exactly for \(n\ge4\) (\(n\ge2\)). In particular the four-column ladder, a simple bipartite subcubic outerplanar graph on eight vertices and ten edges, has
\[
p_e=p_f=\frac{1823}{2520},\quad p_{ef}=\frac{7913}{15120},\quad
\operatorname{Cov}=\frac{131}{6350400}>0.
\]
There are positive examples that are simultaneously simple, bipartite, subcubic, outerplanar, of arbitrarily large girth, and with arbitrarily far separated marks: take even \(d\ge2\), make the two shared edges of each internal polygon disjoint, and increase \(d,k\). Choosing consecutive shared edges disjoint is possible for every \(d\ge2\): when a polygon is attached, select the next gluing edge between two fresh vertices. Inductively all degrees are at most three, the graph remains outerplanar and bipartite (even polygon length), and every new cycle uses the new path of length \(d+1\), so girth is \(d+2\). Each shared edge separates the preceding and following faces, and disjoint consecutive separators force distances between end marks to grow with \(k\).

For every fixed \(d\), put \(\theta=1/(d+1)\), \(w_0=(1-\theta)^d\), \(\rho_d=\theta w_0=d^d/(d+1)^{d+1}\). The precise covariance asymptotic as \(k\to\infty\) is
\[
 \operatorname{Cov}(1_{e\in T},1_{f\in T})
 \sim \frac{2\pi^2d^2}{(d+1)^3}\frac{1-w_0}{1-\rho_d}\,\rho_d^k.
\]
For fans (\(d=1\)) this is \((\pi^2/6)4^{-k}\); for ladders (\(d=2\)) it is \((40\pi^2/207)(4/27)^k\). The end-edge marginal in the fan tends to \(\pi/(3\sqrt3)\).

## 1. Exact dual reduction

MST order invariance lets us use independent uniform [0,1] priorities. A planar MST complement is a maximum spanning tree in the planar dual, which after reversing all priorities is distributed as a random MST. Thus the primal pair inclusion law is the dual pair *omission* law.

The dual consists of a hub (the exterior face), a path of \(k\) face vertices, \(d\) spokes (parallel hub edges) at each interior vertex, and \(d+1\) spokes at each endpoint. The two marked primal private edges correspond to one endpoint spoke each. Delete the two marks in the dual. Write \(T_L,T_R\) for the minimax connection times from the two endpoints to the hub in this environment, whose vertices each now have \(d\) spokes. Set
\[
 w(t)=(1-t)^d,\quad q(t)=t w(t),\quad
 F_j(t)=w(t)\left[(1-t)\sum_{h=0}^{j-2}q(t)^h+q(t)^{j-1}\right]\ (j\ge1),
 \qquad F_0(t)=1.
\]
Here \(F_j\) is the endpoint disconnection probability in a path of \(j\) face vertices with \(d\) spokes each. To see the formula, expose the initial run of open path edges: a run containing \(h+1<j\) vertices has \(h\) open rims, \(h+1\) closed spoke minima, and the next rim closed, while the full run has no next rim. In particular \(\Pr(T_L>t)=\Pr(T_R>t)=F_k(t)\).

Let
\[
 I=\int_0^1 F_k(t)\,dt,\qquad
 D=\int_0^1 q(t)^k\,dt=B(k+1,dk+1)
\]
where \(B\) denotes the beta integral. For the dual marginal omission test of \(e\), its counterpart \(f\) remains in the environment. It changes left disconnection at threshold \(t\) exactly when all \(k-1\) rim edges are open, all \(dk\) original spokes are closed, and \(f\) is open. The probability of this event is \(q(t)^k\). Thus the primal marginal is \(p=1-I+D\). For joint omission, both marks may be deleted: if both are rejected by Kruskal, neither ever changes the component partition, so rejection of both is equivalent to their endpoints already being connected at their respective priorities in the doubly deleted environment. Given the environment, independent marked priorities therefore give joint omission \((1-T_L)(1-T_R)\). This yields the exact identity
\[
 \operatorname{Cov}(1_{e\in T},1_{f\in T})
 = C-2(1-I)D-D^2=C-(2p-D)D,\qquad C=\operatorname{Cov}(T_L,T_R). \tag{1}
\]
Since left disconnection with the other marked spoke present includes the event that the first rim and all \(d\) left spokes are closed, \(p\le1-1/(d+2)\). For \(d=1,k\ge3\), the additional disjoint event that the first rim is open, second rim closed, and first two spokes closed gives \(p\le1-(1/3+1/20)=37/60\).

## 2. Positive martingale decomposition

For \(0\le t\le s\le1\), abbreviate \(w_t=w(t),w_s=w(s), q=t w_t,r=s w_s,a=t w_s\), and \(K_j(t)=1-t+tF_j(t)\) (so \(K_0=1\)). Aggregate the \(d\) spokes at vertex \(i\) into their independent minimum \(U_i\); let \(W_i\) be the independent rim between \(i,i+1\). Reveal the variables in order \(U_1,W_1,U_2,W_2,\ldots,U_k\). Apply the covariance identity for the two Doob martingales of \(1_{T_L>t}\) and \(1_{T_R>s}\): covariance equals the sum of expected products of corresponding increments, since different increments are orthogonal.

At revelation of \(U_i\), the left martingale depends on \(U_i\) only if the left prefix has all \(i-1\) rims open and \(i-1\) spoke minima closed at \(t\). Its coefficient of \(1_{U_i>t}\) is then \(K_{k-i}(t)\). The right martingale's coefficient of \(1_{U_i>s}\) is \(r^{k-i}\) if the already exposed prefix does not connect vertex \(i\) to the hub at \(s\), and zero otherwise. On the left unresolved prefix, its rims are open at both thresholds, so joint prefix probability is \(a^{i-1}\): all those rims are open at \(t\), and all those spokes closed at \(s\). The covariance of the two closed-spoke indicators is \(w_s(1-w_t)\). This gives the first summand below.

At revelation of \(W_i\), the left coefficient of \(1_{W_i>t}\) is \(1-F_{k-i}(t)\) on the unresolved prefix (first \(i\) spokes closed at \(t\) and first \(i-1\) rims open at \(t\)). The right coefficient of \(1_{W_i>s}\) is \(w_s r^{k-i-1}\) if vertex \(i\) is connected to the hub in the exposed left prefix at \(s\), otherwise zero. On the left unresolved prefix, the latter condition means at least one of the first \(i\) spoke minima is at most \(s\). The joint prefix probability is \(t^{i-1}(w_t^i-w_s^i)\). Multiply by covariance \(t(1-s)\) of the two closed-rim indicators. We obtain the exact nonnegative-term identity
\[
\begin{split}
 \operatorname{Cov}(1_{T_L>t},1_{T_R>s})={}&
 \sum_{i=1}^{k}w_s(1-w_t)a^{i-1}r^{k-i}K_{k-i}(t)\\
 &+(1-s)w_s\sum_{i=1}^{k-1}r^{k-i-1}(q^i-a^i)(1-F_{k-i}(t)).
 \tag{2}
\end{split}
\]
By symmetry of the two ends and layer cake, \(C\) is twice the integral of (2) over \(0\le t\le s\le1\).

## 3. Analytic lower bound and all-parameter sign

Let
\[
\begin{split}
 S&=\sum_{i=1}^k\frac1{i+1}=H_{k+1}-1,\qquad
 T=S-\frac12,\qquad U=\sum_{i=1}^{k-1}\frac{i}{(i+2)(i+3)}
       =T+\frac3{k+2}-1,\\
 X&=\frac{B(k+1,d(k+1)+1)}{B(k+1,dk+1)}
   =\prod_{j=1}^{k+1}\frac{dk+j}{d(k+1)+j},\\
 A_0&=\frac{k+1}{(d+1)k+2},\qquad A_1=\frac{k+1}{(d+1)k+d+2}.
\end{split}
\]
Here \(H_m\) is the harmonic sum; \(T,U\) in this section are scalar sums, not the spanning tree or spoke clocks. We claim
\[
 \frac C D\ \ge\ L_{k,d}:=2[(1-X)S+(A_0-XA_1)(dU-T)].\tag{3}
\]
Indeed for \(t\le s\) let \(R_d(s)=\sum_{h=0}^{d-1}(1-s)^h\). Then \(1-w_t\ge tR_d(s)\), \(1-F_j(t)\ge1-w_t\) for \(j\ge1\), \(K_j(t)\ge1-t\) for \(j\ge1\), \(K_0=1\), and
\[
 q^i-a^i\ge i t^i w_s^{i-1}(w_t-w_s)
           \ge id\,t^i w_s^{i-1}(s-t)(1-s)^{d-1}.
\]
Insert into (2). The spoke contribution to \(C\) is at least \(2(AS-BT)\), where
\(A=\int s^{k+1}w_s^kR_d(s)\,ds\), \(B=\int s^{k+2}w_s^kR_d(s)\,ds\).
This follows by integrating \(t^i(1-t)\) for \(i<k\), and \(t^k\) for \(i=k\). The rim contribution is at least \(2dBU\), by integrating \(t^{i+1}(s-t)\) on \([0,s]\). Since \(s R_d(s)=1-w_s\), \(A=D(1-X)\) and \(B=D(A_0-XA_1)\). This proves (3). By (1), \(L_{k,d}>2(d+1)/(d+2)\) suffices for positivity; for \(d=1,k\ge3\), \(L_{k,1}>37/30\) suffices.

**Case \(d=1\).** Formula (3) becomes \(L_{k,1}=S-(k-1)/(2k+3)\). It exceeds \(37/30\) at \(k=6,7\) by direct rational arithmetic. For \(k\ge8\), it exceeds \(S_8-1/2>37/30\). The cases \(k=4,5\) have exact positive covariances \(151/1270080,\ 84479/768398400\), respectively, by integrating (1)-(2) (see below).

**Case \(d\ge2,k\ge7\).** For fixed \(k\), \(X\) decreases with \(d\), since every factor in its product decreases. Also
\(X=\prod_{\ell=1}^{d}(dk+\ell)/((d+1)k+1+\ell)\le(d/(d+1))^d\), a decreasing bound as \(d\) increases. For \(d\ge2\), \(X<4/9\); for \(d\ge4\), \(X\le(4/5)^4\).
The quantity \(dU-T\) increases with \(k\) for \(k\ge3,d\ge2\), since the next summand is \(((d-1)k-3)/((k+2)(k+3))\). At \(k=7,d=2\) it exceeds \(-1/8\); at \(k=7,d=3\) it is positive. Since \(0<A_0-XA_1\le A_0\le1/2\), for \(d=2\) (3) is at least \(10S_7/9-1/8>3/2\). For \(d=3\) it is at least \(10S_7/9>8/5\). For \(d\ge4\) it is at least \(2(1-(4/5)^4)S_7>2\). These establish all cases \(k\ge7,d\ge2\).

**Case \(d\ge2,k=4,5,6\).** Whenever \(dU-T\ge0\), use \(L_{k,d}\ge M_{k,d}:=2(1-X)[S+A_0(dU-T)]\). For fixed \(k\), the latter increases with \(d\) on this region: \(1-X\) increases, and \(A_0(dU-T)=(k+1)(dU-T)/((d+1)k+2)\) increases (all \(S,T,U>0\)). Direct rational values
\[
 M_{4,16}=137728403/67532535,\quad
 M_{5,5}=1695371/837760,\quad
 M_{6,4}=7195989/3351040
\]
all exceed 2 and lie in the region \(dU-T\ge0\). Thus they certify every larger \(d\) at these respective \(k\). For \(k=4,4\le d\le15\); \(k=5,2\le d\le4\); \(k=6,2\le d\le3\), substitute into (3), giving \(L_{k,d}>2(d+1)/(d+2)\) in every case. The two remaining cases \((k,d)=(4,2),(4,3)\) have exact positive covariance \(8056331/129859329600,\ 611834143/30023477003520\).

**Cases \(k=2,3\) (all \(d\)).** Exact integration of (1)-(2) yields, respectively,
\[
 -\frac{(3d+4)^2}{4(d+1)^2(d+2)^2(2d+3)^2},
\]
\[
 \frac{783d^5+2214d^4-556d^3-7304d^2-7920d-2592}
 {36(d+1)^2(d+2)(2d+3)^2(3d+2)^2(3d+4)^2}.
\]
The first is negative; the second has negative numerator at \(d=1\), and on setting \(d=z+2\) its numerator is \(783z^5+10044z^4+48476z^3+105136z^2+89680z+8384>0\) for \(z\ge0\). This finishes the exact sign theorem.

For complete reproducibility, every integration and finite inequality above is verified by [mst_polygon_chain.py](../sims/mst_polygon_chain.py). The monomial rule is
\[
 \int_0^1 t^a(1-t)^{bd+c}\,dt=\frac{a!}{\prod_{j=1}^{a+1}(bd+c+j)}.
\]
For a triangle integral of \(t^a(1-t)^{bd+c}s^e(1-s)^{fd+g}\), expand \(t^a=(1-(1-t))^a\) and integrate the inner variable: it equals
\[
 \sum_{j=0}^a\frac{(-1)^j\binom aj}{bd+c+j+1}
 \left[B(e+1,fd+g+1)-B(e+1,(f+b)d+g+c+j+2)\right].
\]
The script uses SymPy for the two symbolic rational identities and Fraction arithmetic for every finite numerical comparison. This is a finite arithmetic supplement to the analytic proof, not sampling or an all-parameter computational assumption.

## 4. Asymptotic covariance

Fix \(d\). The function \(q(t)=t(1-t)^d\) has unique maximum \(\rho\) at \(\theta=1/(d+1)\), with \(\lambda=-(\log q)''(\theta)=(d+1)^3/d\). Standard Laplace approximation gives
\[
 D=\int_0^1q(t)^k\,dt\sim \rho^k\sqrt{2\pi/(k\lambda)}.
\]
For clarity, the normalized density proportional to \(q(t)^m\), after centering at \(\theta\) and scaling by \(\sqrt{m\lambda}\), converges in \(L^1\) to the standard Gaussian density. This follows by Taylor expansion of \(\log q\) and Gaussian domination, using the strictly negative second derivative on \((0,1)\). In particular \(\int q^m\le c_d\rho^m/\sqrt{m+1}\) for all \(m\).

The integrated spoke sum in (2) is at most \(2dD\sum_{i=1}^k1/(i+1)\), using \(1-w_t\le dt\), \(K_j\le1\), and integrating \(t^i\) up to \(s\). The subtracted \(a^i\) portion of the rim sum is at most \(2D\sum_{i=1}^{k-1}1/(i+1)\) by the same integration with the factor \(1-s\) discarded. Both are \(o(\rho^k)\), as is the marginal correction in (1).

It remains to integrate the positive \(q^i\) portion of the rim sum, with \(j=k-i\):
\[
 R_{i,j}=2\int_{0\le t\le s\le1}
 \psi_j(t,s)q(t)^i q(s)^{j-1}\,dt\,ds,\qquad
 \psi_j(t,s)=(1-s)w(s)(1-F_j(t)).
\]
The disconnection functions converge uniformly to \(F_\infty(t)=w(t)(1-t)/(1-q(t))\), since \(F_j-F_\infty=w(t)q(t)^{j-1}(t-q(t))/(1-q(t))\). On any bulk range \(\delta k\le i,j\le(1-\delta)k\), Laplace concentration, the uniform convergence of \(F_j\), and the independent Gaussian limit imply
\[
 R_{i,j}\sim \frac{2\pi\,\psi_\infty(\theta,\theta)}{\lambda}
           \frac{\rho^{k-1}}{\sqrt{ij}},
\]
uniformly there. Indeed the probability that the first of two independent centered asymptotic Gaussians is less than the second tends to \(1/2\), uniformly for the bulk variance ratios; the prefactor 2 cancels this half. Gaussian upper bounds give \(R_{i,j}\le c'_d\rho^{k-1}/\sqrt{ij}\) for *all* \(i,j\ge1\) (use \(j-1+1=j\)). The Riemann sum \(\sum_{i=1}^{k-1}1/\sqrt{i(k-i)}\to\int_0^1 dx/\sqrt{x(1-x)}=\pi\), with end ranges bounded by \(O(\sqrt\delta)\). Consequently \(C\sim 2\pi^2\psi_\infty(\theta,\theta)\rho^{k-1}/\lambda\). Here \(\psi_\infty(\theta,\theta)=(1-\theta)w_0(1-w_0)/(1-\rho)\). Simplifying proves the stated asymptotic.

Finally \(p\to1-\int F_\infty\). For \(d=1\), \(F_\infty=(1-t)^2/(1-t+t^2)\); by averaging with \(t\mapsto1-t\), the limiting marginal is \(\frac12\int_0^1dt/(1-t+t^2)=\pi/(3\sqrt3)\).

## 5. Significance and remaining questions

This gives negative answers to potential all-size p-NC analogues on several natural families (fans, ladders, outerplanar graphs, even subcubic bipartite outerplanar graphs of arbitrary girth and large pair separation). The positive covariance can be extremely small, with the exact decay above. It does not improve the present global sharp-ratio lower bound or resolve the numerical sharp constant, and does not settle complete-graph monotonicity. The independent random-weight series-parallel recursion in the companion census note gives further finite checks and a minimum edge-count result for two-terminal series-parallel networks.
