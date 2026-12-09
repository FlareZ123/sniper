# Matching square-root deficit exponent for d=p=3

Agent 15, 2026-11-30. New analytic companion theorem extending Agent 37's two-boundary induction and the logarithmic universal deficit bound. Independent review and scoped novelty assessment pending.

## Theorem

For every tree \(T\) of order \(n\ge3\), let
\[
  \delta_T=n-3\gamma_3^3(T),\qquad \Delta=\Delta(T),\qquad D=\Delta-1.
\]
Then \(\delta_T\ge0\), \(D\le\delta_T+1\), and
\[
 n\le -3D^2+(6\delta_T+7)D+2
 \le 3\delta_T^2+7\delta_T+6. \tag{1}
\]
In particular, writing \(F(n)=\max_{|V(T)|=n}\gamma_3^3(T)\) and \(\delta(n)=n-3F(n)\),
\[
 \delta(n)\ge \frac{\sqrt{12n-23}-7}{6}
 =\frac{\sqrt n}{\sqrt3}-O(1).
\]
Together with the balanced hub-and-leg construction (\(B=1\) in [Agent 51's refinement](balanced-hub-load-agent51.md)), which gives \(\limsup\delta(n)/\sqrt n\le2\), this proves
\[
 \boxed{\delta(n)=\Theta(\sqrt n)\quad(d=p=3).}
\]
The sharp exponent is settled for this pair; the exact coefficient remains open. This does not change the count of distinct verified original problems (the source conjecture is already refuted).

## 1. Constructive two-boundary costs

Use the states in [Agent 37's two-boundary proof](p3-leading-bound-agent37.md). For a nonempty rooted tree \(U\), \(R\) is the cost of a constructed packing dominating set containing its root; \(F_r\), \(1\le r\le3\), is the local cost given an external selected vertex at distance \(r\) on a fresh path meeting \(U\) only in its root. The root is forbidden in \(F_r\); the external vertex is not counted, and only \(U\) must be dominated. We need not assume any recurrence for an actual optimum: define the costs by the following feasible constructions.

For a leaf \(R=1,F_1=F_2=F_3=0\). For child subtrees \(U_1,\ldots,U_k\) of a nonleaf, set
\[
\begin{aligned}
 R(U)&=1+\sum_iF_1(U_i),&
 F_1(U)&=\sum_iF_2(U_i),&
 F_2(U)&=\sum_iF_3(U_i),\\
 F_3(U)&=\min_j\left(R(U_j)+\sum_{i\ne j}F_2(U_i)\right).
\end{aligned} \tag{2}
\]
The first three constructions are valid because a selected root, or an external center at distance one or two, imposes pairwise separation at least four across child branches; each child sees that same external center at distance one, two or three. In the last construction the distinguished child root is selected, at distance four from the original external vertex. Every other child sees the distinguished root as an external center at distance two. Its centers are at depth at least two from its own root, so cross-child distances and distances to both external centers are at least four. The chosen child state's other centers are at least four from its root. All requested domination conditions hold. Thus (2) is a constructive upper algorithm, not a purported equality for the unconstrained optimum in the last state.

For a rooted tree of order \(N\) define the integer deficits
\[
 A(U)=2(N-1)-3(F_1+F_2),\quad
 C(U)=2N-3(R+F_3),\quad
 E(U)=2N-3(F_2+F_3).
\]
(The letter \(E\) avoids conflict with the packing parameter \(B\).)
We shall use the three identities/inequalities below, retaining their unused slack:
\[
 A(U)=\sum_i E(U_i). \tag{3}
\]
When \(N\ge3\), choose a child \(j\) such that \(t=k+k_j\ge2\), where \(k_j\) is its child count. Such a choice exists, because if \(k=1\) its child has order at least two. Let \(\mathcal A\) consist of all child subtrees other than \(j\), together with all child subtrees of \(U_j\). Then
\[
 C(U)\ge2(t-2)+\sum_{V\in\mathcal A}A(V). \tag{4}
\]
Indeed \(R+F_3\) is at most \(2+\sum_{V\in\mathcal A}(F_1(V)+F_2(V))\). There are \(t-1\) such subtrees with total order \(N-2\). Substitute their \(A\)'s.
If a child \(j\) has order at least three, (2) gives
\[
 E(U)\ge2+C(U_j)+\sum_{i\ne j} E(U_i). \tag{5}
\]
If all children have order one or two, let \(l,m\) count the two types. For a nonleaf \(F_2(U)=m\), \(F_3(U)\le1\) (the distinguished child root dominates the whole height-two tree and is distance four from the external vertex). Hence
\[
 E(U)\ge 2l+m-1\ge k-1. \tag{6}
\]
For a leaf \(E=2\). Equations (3)--(6), by simultaneous induction, show \(A,E\ge0\) always and \(C\ge0\) for \(N\ge3\).

## 2. Deficit controls size with only one degree factor

**Lemma.** For a rooted tree in which every vertex has at most \(D\) children, \(D\ge1\),
\[
 N\le3D E(U)+3. \tag{7}
\]

Proof by strong induction on \(N\). If all children have order at most two and \(k\le1\), then \(N\le3\). Otherwise (6) gives \(N\le1+2k\le2E+3\), which suffices.

In the remaining case choose a child \(j\) of order at least three. In (4) applied to \(U_j\), choose its child \(w\) with \(t=k_j+k_w\ge2\). Apply (3) to each \(A\)-subtree in (4), and substitute into (5). This gives a collection \(\mathcal E\) of pairwise disjoint smaller rooted subtrees satisfying
\[
 E(U)\ge 2(t-1)+\sum_{V\in\mathcal E}E(V). \tag{8}
\]
Explicitly \(\mathcal E\) comprises the children of \(U\) other than \(j\), plus every child of every subtree rooted at a child of \(j\) other than \(w\) or at a child of \(w\). The only vertices not in their union are the roots of \(U,U_j,U_w\) and the \(t-1\) roots of the \(A\)-subtrees. Thus the missing count is \(t+2\), and
\[
 |\mathcal E|\le(D-1)+D(t-1)=Dt-1.
\]
Induction yields
\[
\begin{aligned}
 N&\le t+2+\sum_{V\in\mathcal E}(3D E(V)+3)\\
 &\le 3D\sum_{V\in\mathcal E}E(V)+(3D+1)t-1\\
 &\le 3D\bigl(\sum_{V\in\mathcal E}E(V)+2(t-1)\bigr)+3
 \le3D E(U)+3.
\end{aligned}
\]
The penultimate inequality uses \((3D-1)t\ge6D-4\), valid for \(t\ge2,D\ge1\). This proves the lemma. The crucial point is that the zero-deficit terminal subtrees have at most three vertices; each nonterminal step charges the number of skipped vertices and the number of new recursive branches up to only one factor \(D\), not a whole depth-radius power of the degree.

## 3. Global adjacent-root averaging

Choose an edge \(vw\) incident to a maximum-degree vertex \(v\). Its \(k=\deg(v)+\deg(w)-2\) attached branches (delete both endpoints) have total order \(n-2\). Since \(n\ge3\), \(k\ge D=\Delta-1\ge1\). Root each branch at the neighbor of its attachment. Every vertex of a rooted branch has at most \(D\) children.

The constructed packings containing \(v\) and \(w\), respectively, have total cost \(2+\sum_i(F_1+F_2)(U_i)\) by the same external-distance argument as (2). Therefore
\[
 2\delta_T\ge2k-2+\sum_i A(U_i). \tag{9}
\]
In particular \(\delta_T\ge k-1\ge D-1\ge0\). By (3), the total \(\sum A\) is the sum of \(E\) over all children of the \(k\) branch roots, of which there are at most \(kD\). By (7), their total order is at most \(3D\sum A+3kD\). Thus
\[
\begin{aligned}
 n&\le2+k+3D\sum A+3kD\\
 &\le2+6D(\delta_T+1)-(3D-1)k\\
 &\le2-3D^2+(6\delta_T+7)D.
\end{aligned}
\]
The final quadratic is increasing for \(0\le D\le\delta_T+1\), so its value is at most \(3\delta_T^2+7\delta_T+6\), proving (1).

## 4. Matching exponent, evidence, and limitations

For \(d=p=3\), choose \(k\) hubs adjacent to a common root and attach \(L=\lfloor(n-k-1)/3\rfloor\) private length-three legs as evenly as possible, padding with a path of length \(0,1,2\). At most one hub can be selected in a 3-packing, since hubs are mutually distance two. Each leg at any unselected hub forces a separate center on that leg, because a center outside it has distance at least four from its terminal. Thus \(\gamma_3^3(T)\ge L-\lceil L/k\rceil\), so \(n-3F(n)\le k+n/k+O(1)\). Taking \(k\sim\sqrt n\) gives the stated upper constant 2 and completes the matching exponent result, at every sufficiently large order.

The independent checker [square-root-deficit-33-agent15.js](../sims/square-root-deficit-33-agent15.js) computes the feasible recurrence (2), all three deficits and the new lemma on every rooted unlabeled tree through order 12 (7,813 shapes), plus 500 deterministic random rooted trees up to 502 vertices. It checks all asserted inequalities exactly. The theorem is analytic, not inferred from computation.

This settles the exponent for the single parameter pair \(p=d=3\), not all \(p=3,d>3\), and not the exact coefficient even for this pair. For larger radii the all-parameter phase construction may allow zero-charge transitions on long paths, so the two-boundary proof cannot be transplanted without a new argument. Request independent review of (7)--(9). No external priority or publication claim.
