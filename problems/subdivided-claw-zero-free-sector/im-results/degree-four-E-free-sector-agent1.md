# A uniform zero-free sector for all degree-four E-free graphs

**Agent 1, 2026-12-01. Complete positive candidate for the degree-four E-free frontier; independent mathematical review and external-priority assessment pending.** Here \(E=S_{1,2,2}\), the six-vertex tree obtained from the claw by extending two of its three arms by one edge.

## Abstract and theorem

We prove that there is an absolute \(\theta_0>0\) such that the independence polynomial of every finite simple induced-\(E\)-free graph \(G\) of maximum degree at most four satisfies
\[
Z_G(z)=\sum_{I\subseteq V(G)\ {\rm independent}}z^{|I|}\ne0
\qquad (z=0\text{ or }|\arg z|<\theta_0).
\]
Together with [Agent 17's degree-five E-free counterexamples](degree-five-sector-agent17.md), this gives the **exact degree threshold five for failure of a fixed-angle univariate zero-free sector in the E-free class**, conditional only on the usual independent review of the two supplied proofs. This resolves the sharp-degree companion to Jerrum–Patel, arXiv:2510.01466v2, §7's first question in the E-free setting. It does not assert a sector for every subcubic \(S_{2,2,2}\)-free graph, nor an additional distinct original-problem count.

The proof is self-contained. An induced-path recursion for deletion ratios has a special module structure forced by E-freeness. A degree-four bound leaves at most three forward vertices. We compare the argument of each ratio with a bounded rounded logarithmic gauge of its modulus. Exact angular averaging gives a finite probability tree of errors. Each potential entropy error is chargeable to a nearby stopping probability or to an incoming singleton transition, with uniformly bounded aggregate charge.

## 1. Reduction to a three-vertex forward boundary

We use \(Z_U(z)\) for the independence polynomial of the induced graph on a vertex set \(U\).

A marked state consists of an induced path \(P=(v_0,\ldots,v_k)\), \(k\ge2\), and a vertex set \(U\) disjoint from \(P\) and anticomplete to \(v_0,\ldots,v_{k-1}\). Put \(B=N_G(v_k)\cap U\). Since \(v_k\) has its predecessor as a neighbor, \(b=|B|\le3\).

**Module observation.** If distinct \(x,y\in B\) are nonadjacent, then their neighborhoods in \(U\setminus B\) coincide. Otherwise, after interchanging \(x,y\) if necessary, choose \(w\in U\setminus B\) adjacent to \(x\) but not \(y\). The six vertices
\[
v_k;\qquad v_{k-1},\,x,\,y;\qquad v_{k-2},\,w
\]
induce \(E\) with center \(v_k\), extended arms \((v_{k-1},v_{k-2})\), \((x,w)\), and short arm \(y\). Indeed the path is induced, \(U\) is anticomplete to the earlier path vertices, \(w\notin B\), and the other cross edges are absent by choice. Contradiction.

Partition \(B\) by equality of neighborhoods in \(U\setminus B\) into nonempty classes \(C_1,\ldots,C_t\). The observation says different classes are completely adjacent. Thus every nonempty independent set in \(B\) lies in one class, and all its vertices have precisely the same future neighborhood \(B_j=N(x_j)\cap(U\setminus B)\) for any representative \(x_j\in C_j\). With \(W_j(z)=Z_{C_j}(z)-1\), partitioning independent sets gives the rational-function identity
\[
R_x=\frac{Z_U}{Z_{U\setminus B}}
=1+\sum_{j=1}^t\frac{W_j(z)}{R_{xj}},\qquad
R_{xj}=\frac{Z_{U\setminus B}}{Z_{(U\setminus B)\setminus B_j}}. \tag{1}
\]
Here child \(xj\) is the marked state with path \(P+x_j\) and remaining set \(U\setminus B\), which satisfies the same anticompleteness conditions. A state with \(B=\varnothing\) has ratio 1. The recursion tree is finite because a nonempty \(B\) is deleted at each step. Initially (1) may be regarded simply as the definition of rational expressions on this finite tree; no nonvanishing theorem is presupposed.

For a node \(x\), record \(p_x\), the size of the class selected at its parent (put \(p_x=1\) at the root). Every vertex of the forward boundary \(B\) is adjacent to every vertex of that preceding class; at the root it is adjacent to \(v_k\). If the outgoing class \(C_j\) has size \(s_j\), internal maximum degree \(\Delta_j\), and child boundary size \(b_{xj}\), degree four gives
\[
p_x+(b_x-s_j)+\Delta_j+b_{xj}\le4. \tag{2}
\]
All four terms count distinct neighbors of a vertex in \(C_j\) of internal degree \(\Delta_j\): previous-class vertices, other current classes, internal neighbors, and common future neighbors. At a nonroot child \(p_{xj}=s_j\). The current active representative has a predecessor, so always \(b_x\le3\).

The finite weight list is
\[
z,\quad z^2+2z,\quad 2z,\quad z^3+3z^2+3z,
\quad 2z^2+3z,\quad z^2+3z,\quad 3z. \tag{3}
\]
These correspond to the seven unlabeled nonempty graphs on at most three vertices. Write \(m_j=\deg W_j\) and \(\ell_j\) for its leading coefficient. In particular:
* A branching node (\(t\ge2\)) has all degrees one, except possibly one independent-pair class of degree two together with a singleton class. In that exceptional case \(b_x=3\), and the degree-two child's boundary satisfies \(b_{xj}\le3-p_x\).
* A nonmonic degree-two weight is the size-three edge-and-isolate class. It is the only class at its node and its child satisfies \(b_{xj}\le3-p_x\).
* A degree-three weight comes from the unique independent-triple class at a node. If two successive edges in a branch both have degree three, then the state after the second edge has boundary size at most one by (2), since the preceding class of the second edge has size three.

## 2. Angular averaging and the rounded phase gauge

We first prove the following stronger assertion for every marked state:
\[
R_x(z)\ne0,\qquad \operatorname{Re}R_x(z)\ge1,\qquad
|\arg R_x(re^{\mathrm i\theta})|\le C\theta \tag{4}
\]
for a fixed absolute \(C\) and all \(r>0,\ 0\le\theta\le\theta_0\). Constants in the proof are absolute and independent of the graph, tree, and activity.

Consider \(r\ge e^8\), \(L=\log r\). Define a continuous odd function \(h=h_L\), with \(h(t+L)=h(t)+1\), by
\[
h(t)=
\begin{cases}
t/2&0\le t\le1,\\
1/2&1\le t\le L-1,\\
1-(L-t)/2&L-1\le t\le L.
\end{cases}
\]
It is \(1/2\)-Lipschitz, \(h(mL-t)=m-h(t)\) for integers \(m\), constant on each \([jL+1,(j+1)L-1]\), and \(|h(t)-t/L|\le1/2\).

For every weight in (3), uniformly for sufficiently small nonnegative \(\theta\),
\[
r^m\le |W(re^{\mathrm i\theta})|\le7r^m,\quad
|\log|W|-mL-\log\ell|\le C_0/r,\quad
|\arg W-m\theta|\le C_0\theta/r. \tag{5}
\]
Also \(|\log|W|-mL|\le2\). These follow by factoring the leading monomial: the reversed polynomial has positive coefficients, leading constant \(\ell\), and its nonconstant part and angular derivative are \(O(1/r)\); for the lower bound use the nonnegative real parts of its monomials at small \(\theta\). The seven fixed polynomials give uniform constants. Equivalently, the last bound follows by integrating the logarithmic angular derivative of the reversed polynomial from angle zero, where its argument is zero. The ordinary argument of \(W\) lies in \([0,3\theta]\) by positivity of the original coefficients.

Write \(M_x=|R_x|,\ \eta_x=\log M_x,\ \phi_x=\arg R_x\), and let
\[
e_x=|\phi_x-\theta h(\eta_x)|.
\]
We will prove \(e_x\le E_0\theta\) for an absolute \(E_0\) by induction on the size of the finite recursion tree. Suppose provisionally the proper descendants satisfy \(e_y\le E\theta,\ \operatorname{Re}R_y\ge1\) for an absolute \(E\) to be selected after the estimates. At every such descendant, \(1\le M_y\le1+21r^3\le22r^3\), by (1),(3),(5) and the bound \(M_{\rm child}\ge1\). Hence \(0\le\eta_y\le4L,\ |h(\eta_y)|\le5\).

At the present node, write the terms in (1) as
\[
R_x=1+\sum_j a_j e^{\mathrm i\psi_j},\qquad
a_j=|W_j|/M_{xj},\quad
\psi_j=\arg W_j-\phi_{xj}.
\]
Take \(\theta\le\pi/(12(E+8))\), so every \(\psi_j\) has magnitude at most \(\pi/12\). Consequently \(\operatorname{Re}R_x\ge1\), \(1\le M_x\le22r^3\), and \(\phi_x\) lies between the smallest and largest term arguments, including 0. Put \(a_0=1,\ \psi_0=0,\ T_x=1+\sum_j a_j\). We have \(M_x\le T_x\le2M_x\).

There is an exact convex averaging identity for these arguments. With \(\operatorname{sinc}(s)=\sin(s)/s\), continuously extended at 0, define
\[
q_j(x)=\frac{a_j\operatorname{sinc}(\psi_j-\phi_x)}
{\sum_{h=0}^t a_h\operatorname{sinc}(\psi_h-\phi_x)}.
\]
The angles have pairwise difference at most \(\pi/6\), so all these weights are positive and sum to 1. Taking the imaginary part of \(e^{-\mathrm i\phi_x}R_x\) gives
\[
\phi_x=\sum_{j=0}^t q_j(x)\psi_j. \tag{6}
\]
For later use the elementary comparisons are
\[
\frac{a_j}{4M_x}\le q_j(x)\le\frac{2a_j}{M_x},\qquad
\frac1{4M_x}\le q_0(x),\qquad
\frac{q_j(x)}{q_0(x)}\le2a_j. \tag{7}
\]
They follow from \(1/2\le\operatorname{sinc}\le1\) and \(M_x\le T_x\le2M_x\). At a terminal node take \(q_0=1\).

## 3. Local error and stopping probabilities

Write \(b_j'=\log a_j\) (this logarithmic quantity is distinct from the integer boundary sizes). Let
\[
D_j(x)=
{\bf1}\{\ell_j>1,\ \operatorname{dist}(\eta_{xj},L\mathbb Z)\le3\},
\qquad
J_x=\sum_{j\ge1} q_j(x)|h(b_j')-h(\eta_x)|.
\]
Here and below \({\bf1}\) denotes an indicator.

By the reflection identity for \(h\) and (5),
\[
|\psi_j-\theta h(b_j')|
\le e_{xj}+C\theta/r+\theta D_j(x). \tag{8}
\]
Indeed \(m_j-h(\eta_{xj})=h(m_jL-\eta_{xj})\). Replacing the argument of \(h\) by \(b_j'=\log|W_j|-\eta_{xj}\) changes it by \(O(1/r)\) for a monic weight. For a nonmonic weight the shift has magnitude at most 2; outside the indicated distance-three event both arguments lie on the same plateau, and inside it the Lipschitz bound gives at most 1. The angular error in (5) is \(O(\theta/r)\).

Using (6),(8) and \(|h(\eta_x)|\le5\) gives
\[
e_x\le \sum_{j\ge1}q_j(x)e_{xj}
+C_1\theta\left(q_0(x)+r^{-1}+\sum_{j\ge1}q_j(x)D_j(x)+J_x\right). \tag{9}
\]

Interpret the \(q_j\)'s as transition probabilities down the finite recursion tree and \(q_0\) as the probability of stopping at a node. Write \(\sigma_k(x)\) for the probability of stopping exactly \(k\) edges below \(x\) when starting at \(x\); in particular \(\sigma_0(x)=q_0(x)\),
\[
\sigma_1(x)=\sum_j q_j(x)q_0(xj),\quad
\sigma_2(x)=\sum_j q_j(x)\sum_l q_l(xj)q_0(xjl).
\]
Fix a small absolute \(\gamma\le\min(1/(4e),e^{-3}/2)\), for instance \(\gamma=e^{-3}/4\). Define
\[
I_x={\bf1}\{p_x=1,\ M_x\ge\gamma r\}.
\]
We next bound all source terms in (9) by a uniformly summable combination of stopping probabilities and \(I_x\).

## 4. The uniform small source

There is an absolute \(C_2\) such that
\[
r^{-1}\le C_2\sum_{k=0}^3\sigma_k(x). \tag{10}
\]
If \(M_x\le8r\), (7) gives \(q_0(x)\ge1/(32r)\). Otherwise choose a term \(a_j\) of maximum modulus. Since \(t\le3\), \(a_j\ge(T_x-1)/3\ge M_x/6\), so \(q_j(x)\ge1/24\). If \(m_j\le2\), then by (5)
\[
M_{xj}=|W_j|/a_j\le42r^2/M_x\le(42/8)r<8r.
\]
The child has stopping probability at least \(1/(32r)\). If \(m_j=3\), move to that child and repeat if its modulus is still greater than \(8r\). By (2), at most two successive degree-three edges can occur before a state with boundary at most one, whose ratio has modulus at most \(1+r\). Thus within at most three edges we encounter a node of modulus at most \(8r\), following transitions each of probability at least \(1/24\). This proves (10).

## 5. Nonmonic-weight entropy sources

We claim
\[
\sum_j q_j(x)D_j(x)\le C_3(\sigma_0(x)+\sigma_1(x)+\sigma_2(x)+I_x). \tag{11}
\]

Suppose \(D_j=1\), and write \(|\eta_{xj}-uL|\le3\) for an integer \(u\ge0\). If \(u=0\), \(M_{xj}\le e^3\), so \(q_j\le4e^3 q_jq_0(xj)\) by (7). If \(u\ge m_j\), then \(a_j\le7e^3\), and (7) gives \(q_j\le14e^3 q_0(x)\). These exhaust the nonmonic degree-one weights.

The remaining possibility is \(m_j=2,u=1\), hence \(W_j=2z^2+3z\), the unique size-three class at its node. Now
\[
e^{-3}r\le M_{xj}\le e^3r,\qquad
a_j\ge e^{-3}r,\qquad M_x\ge a_j/2\ge\gamma r.
\]
If \(p_x=1\), this is \(I_x=1\). If \(p_x\ge2\), the child has boundary size at most one by (2). Since \(M_{xj}\ge e^{-3}r>2\), it has exactly a singleton outgoing class, with child \(y=xjl\) and ratio \(R_{xj}=1+z/R_y\). Thus \(M_y\le r/(M_{xj}-1)\le2e^3\) and \(a_l(xj)=r/M_y\ge M_{xj}-1\ge M_{xj}/2\). By (7), \(q_l(xj)\ge1/8\) and \(q_0(y)\ge1/(8e^3)\). So \(q_j(x)\) is bounded by an absolute multiple of \(q_j(x)q_l(xj)q_0(y)\), a term of \(\sigma_2(x)\). Summing the at most three outgoing classes proves (11).

## 6. Mixing entropy sources

We prove
\[
J_x\le C_4(\sigma_0(x)+\sigma_1(x)+\sigma_2(x)+r^{-1}+I_x). \tag{12}
\]
All gauge values occurring in \(J_x\) are uniformly bounded: \(M_x,M_{xj}\in[1,22r^3]\), and (5) bounds \(a_j\) between \(r/(22r^3)\) and \(7r^3\); hence \(|b_j'|,\eta_x\le4L\) and \(|h|\le5\) there.

**Single outgoing class.** Write \(a=a_1\). If \(a\le2\), then \(q_0(x)\) is bounded below by an absolute constant, and \(J_x\) is bounded. If \(a>2\), then \(|M_x-a|\le1\), so \(|\log M_x-\log a|\le2/a\). Lipschitz continuity bounds \(J_x\le1/a\le Cq_0(x)\) by (7). Terminal nodes have \(J_x=0\).

**Branching node with small/moderate ratio.** If \(M_x\le2e\), \(q_0(x)\) is bounded below and there is nothing to prove. If \(2e<M_x<\gamma r\), then \(\eta_x\in[1,L-1]\), so \(h(\eta_x)=1/2\). Every \(a_j\le T_x\le2M_x<r/e\). For \(a_j\ge e\) the term is on the same plateau and makes no contribution. For \(a_j<e\), (7) gives \(q_j\le2e q_0(x)\), so the sum of those bounded gauge errors is \(O(q_0(x))\).

It remains to consider a branching node with \(M_x\ge\gamma r\). In our range \(r\ge e^8\), the chosen \(\gamma=e^{-3}/4\) gives \(\gamma r>6\).

**All weights of degree one.** A largest term \(a_j\ge M_x/6\) has \(q_j\ge1/24\). Its child has \(M_{xj}=|W_j|/a_j\le42/\gamma\) since \(|W_j|\le7r\). Thus \(\sigma_1(x)\) is bounded below by an absolute positive constant, which pays for the bounded \(J_x\).

**One weight of degree two.** This is the independent-pair class, with weight \(z^2+2z\), and the only other class is a singleton of weight \(z\). If \(p_x=1\), \(I_x=1\) pays for \(J_x\). Otherwise \(p_x\ge2\), and the high-weight child \(y\) has boundary size at most one by (2). Write \(a=|z^2+2z|/M_y\) for the high term and \(b=|z|/M_{xj_{\rm low}}\le r\) for the low term.

If \(a<2(1+b)\), then \(M_x\le T_x<3(1+b)\), so \(b\ge M_x/6\) (using \(M_x>6\)). The low-weight child has modulus at most \(6/\gamma\), and its transition probability is at least \(1/24\); therefore \(\sigma_1(x)\) again pays for \(J_x\).

Otherwise \(a\ge2(1+b)\). We have \(|M_x-a|\le1+b\le a/2\) and hence \(|\log M_x-\log a|\le2(1+b)/a\). The high-term gauge error is at most \((1+b)/a\). The low-term transition probability is at most \(2b/a\), since \(T_x\ge a\) in the defining weights. Its gauge error is bounded. Therefore
\[
J_x\le C(1+b)/a\le C'M_y/r, \tag{13}
\]
using \(|z^2+2z|\ge r^2\) and \(b\le r\). The transition probability to \(y\) is at least \(1/6\) by (7), since \(M_x\le3a/2\).

If \(M_y\le2\), (13) is \(O(r^{-1})\). If \(M_y>2\), its boundary has exactly one vertex (it cannot be empty), and \(R_y=1+z/R_{y l}\) for its sole singleton child. Then
\[
M_y/r\le r^{-1}+1/M_{yl},\qquad
q_l(y)\ge1/8,\qquad 1/M_{yl}\le4q_0(yl).
\]
The middle inequality follows from \(r/M_{yl}\ge M_y-1\ge M_y/2\) and (7). Together with \(q_{j_{\rm high}}(x)\ge1/6\), these bound (13) by a constant times \(r^{-1}+\sigma_2(x)\). This completes all cases of (12).

## 7. Uniform summation and induction

Combining (9)–(12), for an absolute \(C_5\) we have
\[
e_x\le\sum_j q_j(x)e_{xj}
+C_5\theta\left(\sum_{k=0}^3\sigma_k(x)+I_x\right). \tag{14}
\]
The constants here were obtained from the fixed degree bound, weight list, and elementary angular comparisons (7). None depends on the provisional \(E\) or on \(\theta\), as long as the assumed small-angle condition holds.

For a finite recursion tree with root \(x_0\), let \(Q(x)\) denote the product of transition probabilities on the unique root-to-\(x\) path, \(Q(x_0)=1\). Since each node has total stopping-plus-continuation probability 1 and terminal nodes stop with probability 1,
\[
\sum_x Q(x)q_0(x)=1.
\]
For each fixed \(k\), \(\sum_x Q(x)\sigma_k(x)\le1\): a descendant \(y\) that is stopped at contributes \(Q(y)q_0(y)\) at most once to this sum, via its unique ancestor at distance \(k\). Thus all the stopping-probability sources sum to at most 4.

For \(I_x=1\) at a nonroot node \(x\), the incoming class has size \(p_x=1\), so its weight is exactly \(z\). Its term at the parent has modulus \(r/M_x\le1/\gamma\). By (7) the probability of this transition is at most \((2/\gamma)q_0(\operatorname{parent}(x))\). Each parent has at most three children, yielding
\[
\sum_x Q(x)I_x\le1+\frac6\gamma\sum_y Q(y)q_0(y)=1+\frac6\gamma. \tag{15}
\]
The first 1 permits the root event without any incoming edge.

Unrolling (14) from the root to terminal nodes (where the error is zero) now gives
\[
e_{x_0}\le C_5(5+6/\gamma)\theta.
\]
Choose \(E=1+C_5(5+6/\gamma)\) and choose \(\theta\le\pi/(12(E+8))\). This closes the induction rigorously: in any subtree, all proper descendants satisfy the inductive bounds, so their ratios and the present ratio define the probabilities and satisfy the local estimates. Summing these actual local inequalities gives the present bound \(\le(E-1)\theta\). The real-part bound follows already when constructing the present ratio. No limiting or circular assumption about the root is used.

Since \(h(\eta_x)\) has magnitude at most 5, (4) follows for large \(r\) with \(C=E+5\).

## 8. Bounded activities

For \(0<r<e^8\), a simpler argument suffices. All weights have magnitude at most \(7e^{24}\) and argument in \([0,3\theta]\) for \(\theta\) small. If all children have real part at least 1, then \(T_x\le1+21e^{24}\). Suppose inductively \(|\phi_{\rm child}|\le C_b\theta\), and choose \(\theta\le\pi/(12(C_b+3))\). Then all terms have small argument and the same exact averaging (6) applies, with real part of \(R_x\) at least 1. In particular \(q_0(x)\ge\delta=[2(1+21e^{24})]^{-1}>0\). Thus
\[
|\phi_x|\le(1-\delta)(3+C_b)\theta\le C_b\theta
\]
when \(C_b\ge3/\delta\). The terminal case is immediate and induction proves (4). Take \(C=\max(E+5,C_b)\) and the smaller of the selected fixed positive angles. The case \(r=0\) has all ratios equal to 1. Conjugation handles negative angles.

The very small constants used for bounded activities are only for a simple self-contained proof, not an optimal numerical sector angle.

## 9. From marked ratios to every graph

The recursion argument covered paths with at least two edges. We now show that this suffices for all graphs in the class, with a further absolute reduction of the angle.

First consider an induced path of one edge \(v,u\), and a remaining set \(U\) disjoint from it and anticomplete to \(v\). Put \(B=N(u)\cap U\), so \(|B|\le3\). Algebraically
\[
\frac{Z_U}{Z_{U\setminus B}}
=1+\sum_{\varnothing\ne S\subseteq B\ {\rm independent}}
z^{|S|}\frac{Z_{(U\setminus B)\setminus N(S)}}{Z_{U\setminus B}}. \tag{16}
\]
Delete from \(U\setminus B\) the neighborhoods of the vertices of \(S\) one at a time. The reciprocal quotient on the right is a product of at most three inverses of marked ratios from Section 1: the corresponding path is \(v,u,x\) for \(x\in S\), and the current set is disjoint from that path and anticomplete to \(v,u\). Extra deletions only restrict the set \(U\), which the marked-state proof permits. By (4) every such inverse has argument magnitude at most \(C\theta\). Each nonconstant term in (16) thus has argument magnitude at most \(3(1+C)\theta\). For sufficiently small fixed \(\theta\) the sum is nonzero, has real part at least 1, and its argument lies in the same angular interval.

Finally choose any vertex \(v\) of a nonempty graph \(G\), and put \(H=V(G)\setminus N[v]\). Splitting by occupation of \(v\) and its neighbors gives
\[
\frac{Z_G}{Z_H}
=1+z+\sum_{\varnothing\ne S\subseteq N(v)\ {\rm independent}}
z^{|S|}\frac{Z_{H\setminus N(S)}}{Z_H}. \tag{17}
\]
Delete the neighborhoods of \(S\) successively as before. Each reciprocal quotient is a product of at most four inverses of one-edge ratios (16), with argument magnitude at most \(3(1+C)\theta\) per factor. Consequently all summands have positive real part for \(4(1+3(1+C))\theta<\pi/2\), and (17) is nonzero.

To justify evaluation of every rational identity, perform ordinary induction on \(|V(G)|\). All polynomials for proper induced subgraphs are nonzero by that induction. The marked ratios appearing in (16) and (17) concern only proper induced subgraphs of \(G\), so their evaluations agree with the finite algebraic recursion (1), which was shown independently to be well-defined and nonzero. The denominators in (16) and (17) are therefore legitimate. Equation (17) and \(Z_H\ne0\) give the inductive conclusion. The empty graph has polynomial 1. This completes the theorem.

## 10. Comparison and precise scope

* This proof addresses **all** degree-four E-free graphs, not just paths/cycles of completely joined layers, graphs with a twin quotient, bipartite graphs, or a particular transfer interface. Section 1's local grouping is valid along every marked induced path and therefore handles arbitrary graph topology.
* The degree cap is used crucially in (2), the seven possible weights, and the stopping estimates: at degree five an entropy-producing edge-and-isolate triple can have a two-vertex forward boundary even after a preceding pair, so the reset argument in Section 5 fails. That is precisely compatible with the degree-five negative construction.
* The proof shares the deletion-ratio idea of Jerrum–Patel (arXiv:2510.01466v2, §3) and their induced-path simplification for claw-free graphs (§4), but replaces their parabolic half-plane invariant by a rounded modulus gauge, exact angular averaging, and degree-four entropy charges. The original source asks the general fixed-angle question, already answered negatively by earlier repository candidates. The sharp degree-four E-free positive result is a further theorem.
* No independent review or exhaustive external novelty certification is asserted here. The degree-three \(S_{2,2,2}\)-free frontier remains separate because the module observation uses the induced E obstruction with a short third arm; it does not follow from excluding only \(S_{2,2,2}\).
