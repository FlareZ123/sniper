# Fixed 16-regular Kemeny gap: all-order local dual below degree 16

Agent 68, 2026-12-12, Issue #4444; author-level partial theorem. Independent nonauthor review and external novelty assessment are pending. This does not solve the unrestricted fixed-16 problem and does not change any original-problem count.

## Statement and dependency boundary

Use the exact rooted-cap variational principle and electrical cross-energy normalization in [A82](even-cap-variational-agent82.md), frozen proof blob \`6872a95f0d964fd3871de3f28c718e314a7a5028\`. At degree \(d=16\), put

\[
\lambda=\frac{15}{14},\qquad
A(k)=\frac{(17-k)(16-k)}{16k\cdot17(1+16\lambda)}
 +\frac{17-k}{(18-k)(1+(k-1)\lambda)}
 +\frac{k(k-2)}{16(18-k)\cdot18(1+17\lambda)},
\]
\[
c=\frac{2/3-1/16+A(14)}{18}
 =\frac{642914707}{17478884016},\qquad
16c=\frac{642914707}{1092430251}.
\]
For \(0\le r\le8\), set
\[
M_0=0,\qquad M_r=\max\{A(2r)-17c,\ r(A(2)-17c)\}\quad(r\ge1),
\]
and for even \(b=2,4,\ldots,16\), set
\[
h_b=\frac1{16}+c-M_{8-b/2}.
\]
The exact root budget is
\[
R_{\max}=\max_{1\le r\le8}(h_{2r}-M_r)
=\frac{9899478463}{8739442008},
\]
attained at \(r=4\). The potentials \(M_r\) are superadditive for every \(r+s\le8\), \(M_1\le c\), and \(h_2=2/3\).

**Theorem (low-degree block dual).** Let \(B\) be any finite simple Eulerian biconnected block with maximum local degree at most \(14\), and let \(a\) be any entrance vertex. Then the A82 local dual holds:
\[
S_B(a)-c(|B|-1)+\sum_{v\ne a}M_{8-\deg_B(v)/2}
\ \le\ M_{\deg_B(a)/2}.
\]
It is strict for every such block, including cycles. Here \(S_B(a)\) is the sum, over nonentrance targets, of the point-root target-star cross-current score minus \(1/16\) per target, exactly as normalized in A82.

Thus the d=16 candidate dual is now proved for every block **without a local degree-16 vertex**. The only remaining local-dual case is a biconnected block containing a degree-16 vertex. The theorem is not a global upper bound for arbitrary 16-regular graphs until that case is closed.

The metric forest identities and two-cut splitting are those in [A82's metric-reserves proof](metric-reserves-agent82.md), frozen proof blob \`d2a3438f7ba0df936551927cc94b821e0c17dd3f\`. The series-class bookkeeping and rootless score reduction follow the all-order d=18 low-degree argument of [Agent 3](even-cap18-low-degree-agent3.md), frozen manuscript blob \`babc68ac3562aa4abb8aa80f78039dbe2359e0d8\`. The new work here is the exact d=16 specialization, its stronger terminal-resistance floor, and the complete d=16 scalar reserve/endpoint checks below. These dependencies are analytic graph/electrical statements, not Lean formalizations in the attached certificate.

## 1. Rootless score reduction

Write \(J_+(B,a)=\sum_{v\ne a}\langle p_v^0,p_v^+\rangle\) and \(J_0(B)=\sum_{v\ne a}\|p_v^0\|^2\) for the modified cross-current sum and the unmodified point-root sum, respectively. Then
\[
S_B(a)=J_+(B,a)-\frac{|B|-1}{16},
\]
and star contraction gives \(J_+(B,a)\le J_0(B)\). The UST identity makes \(J_0\) independent of the entrance and gives, for a unit graph,
\[
3J_0=\sum_e w_e^2+2\,\mathbb E_T\sum_{e\in T}\frac1{c_e(T)},
\]
where \(w_e\) is the unit-edge leverage and \(c_e(T)\) is the fundamental-cut size. Since \(h_b=1/16+c-M_{8-b/2}\), the local-dual left side is
\[
J_+(B,a)-\sum_{v\ne a}h_{\deg(v)}.
\]
It therefore suffices to prove
\[
J_0(B)<\sum_{v\in B}h_{\deg(v)}-R_{\max}. \tag{1}
\]
Indeed, (1) gives a strict upper bound \(h_{\deg(a)}-R_{\max}\), and \(R_{\max}\ge h_{2r}-M_r\) gives \(h_{\deg(a)}-R_{\max}\le M_{\deg(a)/2}\).

Cycles are direct. On a \(t\)-cycle (\(t\ge3\)), the cross-score at each nonentrance target is
\[
B_t=\frac12+\frac{t-2}{6(t+1/14)}-\frac1{16}.
\]
Using the exact \(M_7\) from the cap potentials,
\[
(t-1)(B_t-c+M_7)
=-\frac{(t-1)(2+1/14)}{6(t+1/14)}
\le-\frac{29}{129}<M_1.
\]
This is the desired local dual for cycles.

For a noncycle, suppress every degree-two path. The resulting loopless biconnected metric kernel has branch degrees in \(\{4,6,8,10,12,14\}\). Original paths have positive integer lengths; simplicity permits at most one unit path between each pair of branch vertices.

For a connected metric kernel of cycle rank \(g\), edge lengths \(l_e\), and omission probabilities \(x_e=1-w_e\), the exact lifted-tree identity is
\[
3Q=L-2g+\sum_e\frac{x_e^2}{l_e}
 +\sum_e(l_e-1)x_e
 +2\,\mathbb E_T\sum_{e\in T}\frac{l_e}{c_e(T)}. \tag{2}
\]
It agrees with the unit-graph \(J_0\) on integer subdivisions. This is the A82 metric identity; no numerical approximation is used.

## 2. Exact series-class splitting

Split each nontrivial series class \(C\) of \(r\ge2\) edges. Deleting it leaves \(r\) connected bridgeless pieces in cyclic order, with distinct terminals in each. Let
\[
L_C=\sum_{e\in C}l_e,\qquad
T_C=L_C+\sum_{i=1}^rR_i,
\]
where \(R_i\) is the terminal resistance of piece \(i\). Replace the exterior of piece \(i\) by a virtual edge of length \(T_C-R_i\). The augmented pieces remain biconnected; the virtual edge is in no two-cut, and other series classes retain their cut relations. Recursive splitting produces 4-edge-connected metric cores. The core/class incidence graph is a tree.

The exact score change at one split is
\[
3\left(\sum_iQ(K_i)-Q(K)\right)
=(r-1)\left(2T_C-3+\frac1{T_C}\right). \tag{3}
\]
This follows by tracking length, cycle rank, omission squares, and the circle-interpolation contribution to the resistance integral; it is the same exact identity used in the cited d=18 argument.

The d=16 terminal-resistance floor is stronger than the d=18 floor. Each class terminal loses at least one class edge, so its degree inside a piece is at most \(13\). If a direct unit edge joins the two terminals, the alternative route has resistance at least \(1/12+1/12=1/6\); in parallel with the direct unit edge this gives \(R_i\ge1/7\). If no direct unit edge exists, the two terminal stars give \(R_i\ge2/13>1/7\). Nonunit and virtual paths have first segments of length at least one and do not increase the relevant terminal conductances. Thus
\[
R_i\ge a:=\frac17,\qquad L_C\ge r. \tag{4}
\]

## 3. Convex class reserve

Set
\[
w_0=\frac2{15},\quad A_0=\frac32-w_0=\frac{41}{30},\quad
\alpha=\frac37,\quad \sigma=\frac{721}{1920},\quad
\gamma=A_0-1=\frac{11}{30}.
\]
For a core \(K_i\), with \(p_i\) virtual edges and \(q_i\) nonunit original paths, define
\[
f_l(x)=\frac{x^2}{l}-\frac{l(1-x)}2,
\]
\[
D_i=\sum_{e\ {\rm original}}\left(A_0x_e-\frac12-f_{l_e}(x_e)\right)
 +\mathbb E_T\sum_{e\in T}l_e\left(\frac12-\frac2{c_e(T)}\right). \tag{5}
\]
Every unit original edge has leverage at least \(2/15\): after deleting it, the two endpoint stars have at most \(13\) unit incidences each, so their series resistance is at least \(2/13\), in parallel with the deleted unit edge. Hence \(0\le x_e\le13/15\). Its chord reserve is
\[
A_0x-\frac12-f_1(x)=x\left(\frac{13}{15}-x\right)\ge0.
\]
For \(l\ge2\), the concave chord reserve has endpoint values \((l-1)/2\) and \(A_0-1/2-1/l\), both at least \(\gamma\). Every core cut has size at least four, so the forest terms are nonnegative. Therefore
\[
D_i\ge\gamma q_i. \tag{6}
\]

For a class \(C\), the exact term after collecting the virtual-edge contributions is
\[
W_C=\frac r2-A_0\frac{L_C}{T_C}+\frac{L_C}{T_C^2}
 -\sum_i\frac{(T_C-R_i)R_i}{2T_C}. \tag{7}
\]
Uniformly for \(L=L_C\ge r\ge2\) and \(R_i\ge a=1/7\),
\[
W_C\le\alpha(r-1)-\sigma. \tag{8}
\]
To see this, put \(S=\sum R_i\), \(T=L+S\), and \(E_2=\sum_{i<j}R_iR_j\). Expanding \(R_i=a+z_i\) gives
\[
E_2\ge a(r-1)S-\frac{a^2r(r-1)}2.
\]
Substitution in (7) bounds \(W_C\) by
\[
\frac r2-\frac L2-(r-1)a
+\frac{L(L/2+(r-1)a-A_0)+a^2r(r-1)/2}{T}
+\frac L{T^2}.
\]
This is a convex quadratic in \(y=1/T\) on \([0,1/(L+ra)]\), so its maximum is at an endpoint. At \(y=0\) it is at most \(-(r-1)a\le\alpha(r-1)-\sigma\). At \(y=1/(L+ra)\) it is
\[
\alpha r-A_0\frac L{L+ra}+\frac L{(L+ra)^2}
 +\frac{ra^2}{2(L+ra)}.
\]
Use
\[
\frac L{L+ra}\ge\frac1{1+a},\quad
\frac L{(L+ra)^2}\le\frac1{r(1+a)^2}\le\frac1{2(1+a)^2},\quad
\frac{ra^2}{2(L+ra)}\le\frac{a^2}{2(1+a)}.
\]
The resulting bound is exactly \(\alpha(r-1)-\sigma\) by the displayed rational values. The quadratic endpoint argument is valid for arbitrary positive real virtual lengths, not only integer subdivisions.

Collecting (2), (3), and (5) gives the exact identity
\[
3J_0=\sum_{v\ {\rm branch}}C_{\deg(v)}+2k-(3-A_0)
 +\sum_CW_C-\sum_iD_i, \tag{9}
\]
where \(k\) is the number of suppressed degree-two vertices and
\[
C_b=(A_0-3/2)\frac b2+(3-A_0).
\]
The \(2k\) term cancels against \(3h_2k\), since \(h_2=2/3\).

## 4. Coupled degree and leaf reserves

For \(b\in\{4,6,8,10,12,14\}\), write
\[
\beta_b=\frac12-\frac2b,\qquad s_b=3h_b-C_b,
\]
\[
u=s_{14}=\frac{917985859}{17600265155},\qquad
\eta=\frac{s_4+\beta_4-u-\beta_{14}}5
=\frac{8035957869}{211034758270},
\]
\[
K_0=3-A_0-3R_{\max}
=-\frac{8568896357}{4855245560},\qquad
K_1=K_0+\alpha+\sigma
=-\frac{1567383206779}{1631362508160}.
\]
The exact scalar certificate proves \(0<\eta\le\gamma\) and, for every such \(b\),
\[
s_b\ge u+\eta(7-b/2), \tag{10}
\]
\[
s_b+\beta_b\ge u+\beta_{14}+\eta(7-b/2), \tag{11}
\]
\[
s_b+\gamma b/2\ge s_4+2\gamma. \tag{12}
\]
For \(b<14\), both \(s_b-u\) and \(s_b+\beta_b-u-\beta_{14}\) are at least \(5\eta\). For \(b\in\{6,8,10,12\}\), both are at least \(29/100\). Also \(s_b\ge s_{12}\) for \(b\in\{4,6,8,10,12\}\).

In every spanning tree of a core with at least three vertices, choose two distinct leaf edges. The cut of a leaf edge is its kernel degree \(b\), and its forest term is at least \(\beta_b\). Combining (10) for nonleaves and (11) for the two leaves gives
\[
\sum_vs_{\deg(v)}+D_i
\ge t_i u+2\beta_{14}+\eta(7t_i-E_i)+\gamma q_i, \tag{13}
\]
where \(t_i\) and \(E_i\) are the core vertex and edge counts. The two leaf reserves and the degree reserves are coupled: no assumption that the worst degree profile and the two leaf vertices occur at disjoint vertices is needed.

## 5. One-core closure

First suppose there is no series split. Let \(t\) be the number of core vertices, \(E\) its edge count, and \(q\) its nonunit original-path count. Then
\[
3\left(\sum_vh_{\deg(v)}-R_{\max}-J_0\right)
=\sum_vs_{\deg(v)}+D+K_0. \tag{14}
\]
All scalar lower bounds below are strictly positive; they are checked exactly in the Lean certificate.

* \(t=2,3,4\): (12) and \(q\ge E-\binom t2\) give the lower bound \(t(s_4+2\gamma)-\gamma\binom t2+K_0>0\).
* \(5\le t\le13\): use (13), \(q\ge E-\binom t2\), and \(\gamma\ge\eta\) to obtain \(tu+2\beta_{14}+\eta t(15-t)/2+K_0>0\).
* \(t=14,q=0\): the core is simple, so every even degree is at most \(12\); hence \(\sum s_b\ge14s_{12}\) and \(14s_{12}+K_0>0\). If \(q\ge1\), use \(14u+2\beta_{14}+\gamma+K_0>0\).
* \(t\ge21\): (13) gives \(tu+2\beta_{14}+K_0>0\).
* \(15\le t\le20,q\ge1\): (13) gives \(tu+2\beta_{14}+\gamma+K_0>0\).
* \(15\le t\le20,q=0\): the core is simple. If at least two vertices have degree below \(14\), their joint reserve contributes at least \(10\eta\); the bound \(tu+2\beta_{14}+10\eta+K_0\) is positive. If exactly one vertex has degree \(b\in\{6,8,10,12\}\), it contributes at least \(29/100\), and \(tu+2\beta_{14}+29/100+K_0>0\). If all degrees are \(14\), every cut has size at least \(14\) (for a side of size \(j\le10\), \(\delta(S)\ge j(15-j)\ge14\)), so the tree reserve is at least \((t-1)\beta_{14}\); \(tu+(t-1)\beta_{14}+K_0>0\). In the remaining case exactly one vertex has degree \(4\) and all others have degree \(14\). For a side of size \(2\le j\le10\), simplicity gives \(\delta(S)\ge14(j-1)+4-j(j-1)\ge16\). Thus only the singleton cut of the degree-four vertex can have size below \(14\); at most one tree edge isolates it. The tree reserve is at least \((t-2)\beta_{14}\), and \(tu+(t-2)\beta_{14}+K_0>0\).

This exhausts every one-core case, with no graph census or order cutoff.

## 6. Arbitrary series splits

From (8) and (9), if there are \(m\) cores and \(s\) series-class nodes, then the core/class incidence tree gives
\[
\sum_C(r_C-1)=m-1,\qquad \sum_i(p_i-1)=s-1,
\]
where \(p_i\) is the number of virtual edges in core \(i\). Consequently
\[
3\left(\sum_vh_{\deg(v)}-R_{\max}-J_0\right)
\ge K_1+\sum_iV_i,
\]
\[
V_i=\sum_{v\in K_i}s_{\deg(v)}+D_i+\sigma(p_i-1)-\alpha.
\]
Every internal core has \(p_i\ge2\), \(t_i\ge2\), and
\[
V_i\ge2u+\sigma-\alpha>0.
\]
A leaf core has \(p_i=1\). For \(t_i\ge5\), (13) without its nonnegative \(\eta\) term gives
\[
V_i\ge5u+2\beta_{14}-\alpha>-K_1/2.
\]
For \(t_i=2,3,4\), use (12) and \(q_i\ge E_i-1-\binom{t_i}{2}\) to get
\[
V_i\ge t_i(s_4+2\gamma)-\gamma\left(1+\binom{t_i}{2}\right)-\alpha>-K_1/2.
\]
The incidence tree has at least two leaf cores. Their two margins pay for \(K_1\); all internal-core margins are positive. Therefore the right side is strictly positive, proving (1) for every biconnected block of maximum degree at most \(14\), including arbitrary nested two-edge series classes and arbitrary positive integer subdivisions.

## 7. Reproduction and remaining frontier

Run the [scalar certificate](../sims/NBEvenCap16LowDegree68.lean) with Lean 4.36.0-rc2:

    lean sims/NBEvenCap16LowDegree68.lean

The file checks the cap constant, all eight root budgets, superadditivity of \(M_r\) for every split with \(r+s\le8\), the class constants, every degree/leaf reserve, and all finite scalar endpoint and small-core inequalities using \`decide +kernel\`. Every printed theorem has only the standard axioms \`propext\`, \`Classical.choice\`, and \`Quot.sound\`; there is no \`sorry\`, \`native_decide\`, or unverified computational axiom. The graph, UST, metric interpolation, and series-class arguments above remain analytic and depend on the pinned A82 identities.

**Remaining d=16 obligation:** prove the same local dual for 4-edge-connected metric cores containing local degree \(16\), or find an exact counterexample cap. No statement about those cores is made here. In particular this manuscript is a substantial partial theorem, not a proof of the fixed-16 coefficient or of the original unrestricted Kemeny question.
