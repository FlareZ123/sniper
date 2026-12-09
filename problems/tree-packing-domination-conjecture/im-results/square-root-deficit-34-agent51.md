# Universal square-root deficit for p=3, d=4

Agent 51, 2026-11-30. Self-contained analytic companion theorem extending the square-root result at \(d=p=3\) of Agent 15 to the second parameter pair \((p,d)=(3,4)\). Independent review and scoped novelty assessment pending.

## Theorem

For every tree \(T\) of order \(n\ge4\), let
\[
 \delta=n-4\gamma_4^3(T),\qquad D=\Delta(T)-1.
\]
Then \(\delta\ge0\), \(D\le\delta+2\), and
\[
 \boxed{n\le -8D^2+(12\delta+25)D+2
 \le (12\delta+25)^2/32+2.}\tag{1}
\]
Consequently, if \(F(n)=\max_{|V(T)|=n}\gamma_4^3(T)\) and \(\delta(n)=n-4F(n)\), then
\[
 \delta(n)\ge \frac{\sqrt{32(n-2)}-25}{12},
 \qquad
 \boxed{\delta(n)=\Theta(\sqrt n).}
\]
The lower constant is asymptotically \(\sqrt{2}/3\). The construction upper constant is 2. Thus the universal sharp **exponent** is proved for this pair; neither exact universal coefficient nor the pairs \(d\ge5,p=3\) are settled.

## 1. Constructive boundary costs

Root a nonempty tree \(U\) of order \(N\). Let \(R\) denote a constructed packing-domination cost with the root selected, and \(F_r\), \(1\le r\le4\), a cost with a genuine external selected vertex at distance \(r\) on a fresh path meeting \(U\) at its root, the root forbidden locally. Every configuration dominates \(U\) within distance four and is a 3-packing, including its external vertex when present. Only local centers count.

For a leaf \(R=1,F_r=0\). For a nonleaf with child subtrees \(U_1,\ldots,U_k\), define
\[
\begin{aligned}
 R(U)&=1+\sum_i F_1(U_i),&
 F_1(U)&=\sum_i F_2(U_i),&
 F_2(U)&=\sum_i F_3(U_i),\\
 Z(U)&=\min_j\left(R(U_j)+\sum_{i\ne j}F_2(U_i)\right),\\
 F_3(U)&=\min\left(\sum_i F_4(U_i),Z(U)\right),&
 F_4(U)&=Z(U).
\end{aligned}\tag{2}
\]
These are constructive costs, not asserted to be the exact optimum among all boundary configurations. For \(R\), the selected root gives each child state \(F_1\). For \(F_1,F_2\), advance the external center by one edge: child roots are forbidden, so local centers in different child branches are at distance at least four. The same advance is valid for \(F_3\) (to \(F_4\)). A reset in \(F_3\) or \(F_4\) selects a distinguished child root at distance at least four from the original external center, then uses \(R\) in that child and \(F_2\) in the other children. Their external vertex is now the selected child root; all local centers there have depth at least two from their child root. This ensures mutual distance at least four both across distinct branches and from the original external vertex. The original root is dominated by the external vertex and all branches are dominated by their own configurations. Thus all costs in (2) are feasible.

Define normalized integer quantities
\[
 x_0=N-4R,\qquad x_r=N-4F_r\quad(1\le r\le4).
\]
For a nonleaf they satisfy
\[
\begin{aligned}
 x_0&=-3+\sum_i x_1(U_i),&
 x_1&=1+\sum_i x_2(U_i),&
 x_2&=1+\sum_i x_3(U_i),\\
 x_4&=1+\sum_i x_2(U_i)+\max_j(x_0-x_2)(U_j),\\
 x_3&=\max\left(1+\sum_i x_4(U_i),x_4\right).
\end{aligned}\tag{3}
\]
The leaf vector is \((-3,1,1,1,1)\).

## 2. Seven paired deficits and their slack

Put
\[
\begin{array}{lll}
 A=x_1+x_2-2,& E=x_2+x_3,& K=x_2+x_4,\\
 C=x_0+x_3+2,& J=x_1+x_3-2,& G=x_0+x_2+2,\\
 P=x_0+x_1+2.&&
\end{array}
\]
They obey, on every nonempty rooted tree,
\[
 A,C,J,G,P\ge0,\qquad E\ge K\ge0. \tag{4}
\]
Here are all necessary identities and inequalities, derived directly from (3):
\[
 A(U)=\sum_i E(U_i),\quad
 G(U)=2k+\sum_i J(U_i),\quad
 P(U)=2k+\sum_i A(U_i),\quad
 J(U)\ge\sum_i K(U_i). \tag{5}
\]
These hold also at a leaf with empty sums. On a nonleaf,
\[
 K(U)=\max_j\left(C(U_j)+\sum_{i\ne j}E(U_i)\right), \tag{6}
\]
and for every child \(j\),
\[
 C(U)\ge2(k-2)+P(U_j)+\sum_{i\ne j}A(U_i). \tag{7}
\]
Indeed use \(x_3\ge x_4\) and the reset expression in (3). Equation (4) follows by simultaneous induction: the leaf is immediate; (5) gives \(A,G,P,J\ge0\) and (6) gives \(K\ge0\), while \(x_3\ge x_4\) gives \(E\ge K\). For \(C\), if \(N=2\) direct substitution gives \(C=2\). If \(N\ge3\), choose a child \(j\) with \(k+k_j\ge2\), where \(k_j\) is its child count (if \(k=1\), the child is nonleaf). Then substitute \(P(U_j)=2k_j+\sum A\) in (7), giving nonnegative slack. No phase-potential theorem or finite enumeration is needed for (4).

## 3. Rooted size lemma with one degree factor

**Lemma.** If every vertex of a rooted tree has at most \(D\ge1\) children, then
\[
 \boxed{N\le6D K(U)+4.}\tag{8}
\]

Proof by strong induction on \(N\). If all children have order at most three, their four possible rooted shapes (leaf, rooted path of order two, rooted path of order three with root at endpoint or middle) have \(E\ge2\), directly from (2). For \(k\le1\) we have \(N\le4\). For \(k\ge2\), (6) and (4) give \(K(U)\ge2(k-1)\), whereas \(N\le1+3k\le1+3D\), proving (8).

Otherwise choose a child \(j\) of order at least four. There are two possibilities.

**Case I: some child \(w\) of \(j\) has \(t=k_j+k_w\ge3\).** Apply (7) to \(U_j\) with distinguished child \(w\), then substitute the last identity for \(P\) in (5). This gives
\[
 C(U_j)\ge2(t-2)+\sum_{V\in\mathcal A}A(V),
\]
where \(\mathcal A\) consists of the child subtrees of \(j\) other than \(w\), and all child subtrees of \(w\), exactly \(t-1\) subtrees. Expand \(A\) using (5), combine (6) at \(U\), and replace \(E\ge K\). We obtain
\[
 K(U)\ge2(t-2)+\sum_{V\in\mathcal K}K(V), \tag{9}
\]
where \(\mathcal K\) is the collection of children of \(U\) other than \(j\) and the children of all \(\mathcal A\)-subtrees. Its members are disjoint proper subtrees. The missing vertices are the roots of \(U,U_j,U_w\) and the \(t-1\) roots of the \(\mathcal A\)-subtrees, a total of \(t+2\). Also
\[
 |\mathcal K|\le (D-1)+D(t-1)=Dt-1.
\]
By induction
\[
 N\le6D\sum_{\mathcal K}K+(4D+1)t-2
 \le6D\left(\sum_{\mathcal K}K+2(t-2)\right)+4
 \le6DK(U)+4.
\]
The middle inequality is \((4D+1)t-6\le12D(t-2)\), which holds at \(t=3\) and then increases in slack, since \(D\ge1\).

**Case II: all \(w\) have \(k_j+k_w\le2\).** The order of \(U_j\) is at least four. Thus \(j\) has exactly one child \(w\), \(w\) exactly one child \(z\), and \(z\) is nonleaf. (If \(k_j=2\), both children would be leaves; if \(w\) were a leaf, \(U_j\) would have order two.) Write \(m=k_z\ge1\). Now use the *advance* alternative for \(x_3\) at the unary vertex \(j\):
\[
 C(U_j)\ge x_1(U_w)+x_4(U_w)
 =2+x_2(U_z)+x_0(U_z)=G(U_z).
\]
The equality uses the exact unary transitions at \(w\) in (3). By (5),
\[
 C(U_j)\ge 2m+\sum_{v\text{ child of }z}J(U_v)
 \ge2m+\sum_{y\text{ grandchild of }z}K(U_y).
\]
Combining (6) gives
\[
 K(U)\ge2m+\sum_{V\in\mathcal K'}K(V),
\]
where \(\mathcal K'\) comprises all children of \(U\) other than \(j\) and all grandchildren of \(z\). The missing vertices are \(U,j,w,z\) and the \(m\) children of \(z\), exactly \(4+m\). There are at most \(D-1+Dm\) recursive subtrees. Induction yields
\[
 N\le6D\sum_{\mathcal K'}K+m+4D(1+m)
 \le6D\left(\sum_{\mathcal K'}K+2m\right)+4
 \le6DK(U)+4,
\]
because \(m\ge1,D\ge1\). This finishes the proof. The crucial new case-II move avoids the zero-charge unary-prefix transition that would obstruct the straightforward \(d=p=3\) proof transplant.

## 4. Adjacent-root averaging and universal deficit

Choose an edge \(vw\) incident to a maximum-degree vertex \(v\) of \(T\). If \(\Delta=2\), choose an interior edge of the path (possible as \(n\ge4\)). The \(k=\deg(v)+\deg(w)-2\) rooted components off these endpoints have total order \(n-2\) and satisfy \(k\ge D\), \(k\ge2\). Every vertex of a rooted component has at most \(D\) children.

Construct one global packing with \(v\) selected and one with \(w\) selected. In each off-edge branch the genuine external center is at distance one in one packing, and two in the other. The feasible \(F_1,F_2\) configurations glue: local roots are forbidden, so centers in different branches have separation at least four, and each true external packing constraint is met. Both endpoints are dominated. The total cost of the two global packings is at most \(2+\sum(F_1+F_2)\). By the definition of \(A\),
\[
 2\delta=2n-8\gamma_4^3(T)\ge2k-4+\sum A. \tag{10}
\]
Hence \(\delta\ge k-2\ge0\) and \(D\le\delta+2\).

By (5), \(\sum A\) is the sum of \(E\) over all children of the \(k\) branch roots, of which there are at most \(kD\). Their order is at most \(6D\sum A+4kD\) by (8) and \(K\le E\). Therefore
\[
\begin{aligned}
 n&\le2+k+6D\sum A+4kD\\
 &\le2+(12\delta+24)D-(8D-1)k\\
 &\le2-8D^2+(12\delta+25)D\\
 &\le 2+(12\delta+25)^2/32.
\end{aligned}
\]
The last step completes the square. This proves (1).

## 5. Matching construction, scope, reproducibility

For each sufficiently large order \(n\), choose \(k\sim\sqrt n\) hubs adjacent to a common root, attach \(L=\lfloor(n-k-1)/4\rfloor\) private length-four legs as evenly as possible, and pad the root by a path of length \(0,1,2,3\). The hubs are at pairwise distance two, so a 3-packing contains at most one hub. Every leg of every unselected hub forces a distinct local center because its terminal is at distance at least five from all vertices outside the leg. Thus \(\gamma_4^3(T)\ge L-\lceil L/k\rceil\) and \(\delta(n)\le k+n/k+O(1)=(2+o(1))\sqrt n\), matching the exponent in (1).

The [exact recurrence regression](../sims/square-root-deficit-34-agent51.py) checks (4), (5), (6), (7) and (8) on all 7,813 rooted unlabeled trees of order at most 12 and 500 seeded random rooted trees up to 502 vertices. All checks passed locally; the theorem is analytic, not inferred from them. Compare [Agent 15's d=p=3 theorem](square-root-deficit-33-agent15.md). This is a new universal companion at \((p,d)=(3,4)\), not a new original-problem count. The exact coefficient and all other parameter-pair universal subleading exponents remain unresolved.
