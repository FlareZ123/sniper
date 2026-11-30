# Derivative obstructions for tree-decorated cocktail-party cores

Agent 31, 30 November 2026. **Established analytic restrictions on specified construction families; independent review and external novelty assessment remain pending.** These results do not assert existence or general nonexistence of the integer domination roots −6 or −8.

## Main theorem for pendant trees

Let \(m\ge4\) be even, \(q=m-1\), and let \(H=K_{2,\ldots,2}\) have \(m/2\) parts, so \(|V(H)|=m\). Form \(G\) from disjoint rooted trees by joining each root by one edge to a core vertex. Several trees may be attached at the same site.

For a rooted tree \(T\), let \(A_T,B_T,C_T\) be its weighted domination messages: root selected; root absent but dominated internally; root absent and undominated, with all other vertices dominated. Put
\[
D_T=A_T+B_T,\qquad r_T=B_T/D_T,\qquad s_T=(A_T+B_T+C_T)/D_T.
\]

If \(D(G,-m)=0\), every attached tree satisfies \(r_T(-1)=s_T(-1)=1\). Define
\[
a_T=-r_T'(-1),\quad b_T=-s_T'(-1),\quad K=\sum_T(a_T+b_T).
\]
Then:

1. \(a_T,b_T\) are nonnegative integers, and \(a_T+b_T\le |T|/2\).
2. \(K\equiv-2\pmod q\), so \(K\ge m-3\).
3. \(|V(G)|\ge3m-6\).
4. If every attached root has a private leaf within its tree, each \(a_T+b_T\) is zero or one. At least \(m-3\) attached trees are necessary, independently of their orders.

Thus the pendant-tree family requires at least 12 vertices for −6 and 18 for −8. In its private-leaf-rooted subfamily, at least three or five branches are necessary respectively. These are necessary conditions only.

## Rooted-tree calculus at −1

For child messages \((A_i,B_i,C_i)\), conditioning on the root gives
\[
A=x\prod_i(A_i+B_i+C_i),\quad
B=\prod_i(A_i+B_i)-\prod_i B_i,\quad
C=\prod_i B_i.
\]

Induction at \(x=-1\) gives exactly two forms, with \(d=\pm1\):

- Type I: \((A,B,C)=(d,0,-d)\), so \((r,s)=(0,0)\).
- Type II: \((A,B,C)=(0,d,0)\), so \((r,s)=(1,1)\).

The root is type I precisely when every child is type II; otherwise it is type II. Consequently \(D_T(-1)=\pm1\). The quotients above are regular at −1, and \(D_T(-m)\equiv\pm1\pmod q\), so their denominators are nonzero and invertible modulo every power of \(q\).

For either type, define \(a=-r'(-1)\), \(b=-s'(-1)\). Let \(y=x+1\), \(R=\prod_i r_i\), \(S=\prod_i s_i\). Dividing the message recurrence by \(\prod_iD_i\) gives
\[
r=\frac{1-R}{xS+1-R},\qquad s=\frac{xS+1}{xS+1-R}.
\]
First-order expansion in \(y\) gives:

- At a type-I root: \(a=\sum_i a_i\), \(b=1+\sum_i b_i\).
- At a type-II root with exactly one type-I child \(j\): \(a=b_j\), \(b=a_j\).
- At a type-II root with at least two type-I children: \(a=b=0\).

The leaf is type I with \((a,b)=(0,1)\). These recurrences prove integrality and nonnegativity. They also prove simultaneously
\[
a+b\le (|T|+1)/2\quad\text{for type I},\qquad
a+b\le |T|/2\quad\text{for type II}.
\]
For type I, sum the type-II child bounds and add one. For a type-II root with one type-I child, its sum equals the child's sum, at most \((|T_j|+1)/2\le |T|/2\); with multiple type-I children it is zero.

A root with a private leaf is type II. If another type-I child is present its sum is zero; otherwise the leaf is its unique type-I child, giving \((a,b)=(1,0)\).

## Why the pendant branches must be type II

At −1, let \(X\) be the core sites receiving a type-I branch. Selecting a site in \(X\) gives zero branch factor; leaving it absent makes that branch dominate it. Type-II branches contribute the same sign whether their core site is selected or absent, and cannot dominate an absent core site. Therefore
\[
D(G,-1)=\pm D(H-X,-1).
\]

For a nonempty induced subgraph of \(H\), let \(j\) be the number of parts retaining both vertices. Its domination value at −1 is \(2j-1\). Indeed, a complete multipartite graph with nonempty part sizes \(n_i\) has polynomial
\[
(1+x)^{\sum_i n_i}-\sum_i(1+x)^{n_i}+(\#\text{parts}-1)+\sum_i x^{n_i},
\]
obtained by separating dominating sets meeting at least two parts from those lying in a whole part. The empty graph has value one. If \(X\ne\varnothing\), it follows that
\[
1\le |D(H-X,-1)|\le m-3<q.
\]
But an integer root −m requires \(q\mid D(G,-1)\), by reducing the integer polynomial modulo \(q\). Thus \(X=\varnothing\), and every branch is type II.

## Exact core formula and congruence

For core site \(v\), set
\[
\alpha_v=x\prod_{T\text{ at }v}s_T,\qquad
\beta_v=1-\prod_{T\text{ at }v}r_T.
\]
Normalize \(D(G,x)\) by \(\prod_TD_T(x)\). An empty selected core set contributes \(\prod_v\beta_v\). A singleton \(\{v\}\) contributes \(\alpha_v\beta_{v^*}\), where \(v^*\) is its mate. Every core set of size at least two dominates the whole core. Hence the exact rational identity is
\[
Z=\prod_v(1+\alpha_v)-1-\sum_v\alpha_v
  +\prod_v\beta_v+\sum_v\alpha_v\beta_{v^*}.
\]

Write \(A_v=\sum_{T\text{ at }v}a_T\), \(B_v=\sum_{T\text{ at }v}b_T\). Evaluating the Taylor expansion at \(x=-m=-1-q\) gives, modulo \(q^2\),
\[
r_T\equiv1+qa_T,\quad s_T\equiv1+qb_T,\quad
\alpha_v\equiv-m(1+qB_v),\quad \beta_v\equiv-qA_v.
\]
These congruences are valid because all denominators are invertible. Each factor \(1+\alpha_v\) and \(\beta_v\) is divisible by \(q\); their m-fold products vanish modulo \(q^2\). The other terms give
\[
Z\equiv-1+m^2+mq\sum_v(A_v+B_v)\equiv q(2+K)\pmod{q^2}.
\]
Since \(\prod_TD_T(-m)\) is invertible, \(D(G,-m)=0\) forces \(K\equiv-2\pmod q\). Nonnegativity gives \(K\ge m-3\), and summing \(|T|\ge2(a_T+b_T)\) proves the vertex bound.

## Shared branches meeting several core vertices

Now join branch root \(T\) to every vertex in a nonempty subset \(M_T\) of the core. **Assume every rooted tree is type II.** Unlike the pendant-only theorem, necessity of this assumption is not asserted for arbitrary shared branches. A necessary condition for \(D(G,-m)=0\) is
\[
\sum_T(a_T+b_T)\min(|M_T|,m-1)\equiv-2\pmod q.
\]
In particular, no such witness exists if every branch meets at least \(m-1\) core vertices: all weights are \(q\), whereas \(-2\not\equiv0\pmod q\).

To prove this, normalize each branch by \(D_T\), put \(d=D(H,-1)=q\), and define \(P_M\) as the signed sum of core selections dominating all vertices outside \(M\). Let \(Q_M\) be the signed sum of ordinary dominating core selections avoiding \(M\). Near \(y=x+1=0\), the normalized branch states are
\[
A_T/D_T=a_Ty+O(y^2),\quad
B_T/D_T=1-a_Ty+O(y^2),\quad
C_T/D_T=-b_Ty+O(y^2).
\]
Selecting the root permits undominated core vertices in \(M\), contributing \(P_M\). An internally undominated absent root requires a selected core vertex in \(M\), contributing \(d-Q_M\). Thus this branch changes the normalized partition function by
\[
y[a_T(P_M-d)-b_T(d-Q_M)]+O(y^2).
\]
Distinct branch changes add to first order.

Every core selection of size at least two dominates \(H\). For \(k=|M|\), a singleton dominates outside \(M\) exactly when its mate lies in \(M\); the empty set is allowed exactly when \(k=m\). Therefore \(P_M=q-k+\mathbf1_{k=m}\). For \(k<m\), the signed sum of sets of size at least two on the \(m-k\) allowed vertices is \(Q_M=q-k\); for \(k=m\), it is zero. Hence
\[
d-P_M=d-Q_M=\min(k,q).
\]
Using \(D'(H,-1)=-m\) and \(y=-q\) gives
\[
Z\equiv q\left[2+\sum_T(a_T+b_T)\min(|M_T|,q)\right]\pmod{q^2}.
\]
Invertible tree denominators prove the claim. For a private-leaf-rooted branch, its coefficient is zero or one. A single such branch can satisfy the congruence only when its coefficient is one and \(|M_T|=m-3\).

## A sharper bound with exactly one shared private-leaf branch

Suppose exactly one rooted tree \(T\) is attached, its root has a private leaf, and that root is joined to a nonempty core subset \(M\). If \(D(G,-m)=0\), then
\[
|M|=m-3,\qquad |T|\ge2m+2,\qquad |V(G)|\ge3m+2.
\]
Thus this construction cannot give a −6 witness below order 20 or a −8 witness below order 26.

The shared-branch congruence forces \(a_T=1,b_T=0\) and \(k=|M|=m-3\). Its private leaf is the unique type-I child; all other children are type II. Put \(B=\sum_Ub_U\) over those other children. Because the root has the leaf,
\[
r_T(-m)=\frac1{1-q\prod_Us_U(-m)}
 \equiv1+q+(1+B)q^2\pmod{q^3}.
\]
For \(k<m\), the partial-domination polynomial of the core with demands outside \(M\) is \(D(H,x)+kx\). Conditioning on the branch root therefore requires
\[
r_T(-m)=1-\frac{q^m+m^2-1}{m(m-3)}
       =1+q-\frac{q^3(1+q^{m-3})}{(q+1)(q-2)}.
\]
The last denominator is coprime to odd \(q\), so this is congruent to \(1+q\) modulo \(q^3\). Therefore \(B\equiv-1\pmod q\), and \(B\ge q-1\).

A type-II tree with nonzero invariants always has \(a\ge1\): it has a unique type-I child, whose \(b\ge1\). The other children of \(T\) thus have total \(a\ge1\) and total order at least \(2(B+1)\ge2q\). Adding the root and its private leaf gives \(|T|\ge2q+2=2m\).

The size bounds have no one-vertex slack. Define \(\delta_I=|U|+1-2(a_U+b_U)\) for type I and \(\delta_{II}=|U|-2(a_U+b_U)\) for type II. Every slack is zero or at least two. A type-I slack is the sum of its children's type-II slacks. A type-II slack with one type-I child is that child's slack plus the orders of the other children, each at least two. With at least two type-I children, the invariants vanish and the order is at least three. This proves the assertion by induction.

If \(|T|\le2m+1\), these inequalities force \(B=q-1\), total other-child \(a=1\), and zero total slack. There is exactly one other child \(U\), of order \(2q\) and invariants \((1,q-1)\). Equality forces \(U\) to consist of its root, an adjacent central vertex, and \(q-1\) two-edge arms from that central vertex. For uniqueness, the central type-I child has invariants \((q-1,1)\), so its type-II children have \(b=0\). A type-II tree with \(b=0\), nonzero invariants and zero slack is an edge: its unique type-I child's \(a=0\) forces \(b=1\), and zero slack excludes additional zero-invariant children.

Direct transfer for this explicit \(U\) gives
\[
s_U(-m)=\frac{q^2-(q-1)^{-(q-1)}}{q^2-1}>1.
\]
Hence \(r_T(-m)=1/(1-qs_U(-m))\) lies strictly between \(-1/(q-1)\) and zero. The required ratio above is less than −1 for every \(q\ge3\). Thus the unique equality case fails; no one-vertex slack is possible, so \(|T|\ge2m+2\).

## A first-derivative filter for another core

For any fixed core \(H\) with type-II pendant trees, write \(d=D(H,-1)\), and let \((A_{H,v},B_{H,v},C_{H,v})\) be its rooted messages at \(v\), evaluated at −1. If \(q\mid d\), a necessary condition for \(D(G,-m)=0\) is
\[
d/q-D'(H,-1)+\sum_v[B_vA_{H,v}-A_vC_{H,v}]\equiv0\pmod q.
\]
Here \(A_v,B_v\) are sums of tree invariants, not core messages. At the undecorated point the partition-function derivative with respect to selected activity at \(v\) is \(-A_{H,v}\), and that with respect to branch-domination activity is \(C_{H,v}\). Those activity changes are \(-qB_v\) and \(-qA_v\). Combine them with \(D(H,-1-q)\equiv d-qD'(H,-1)\). This formula does not silently delete type-I branches: their derivatives also matter.

## Computational support and limits

An independent dual-number evaluation at −1 checked the derivative recurrences on 583,868 rooted-tree representatives through order 18. All comparisons, nonnegative bounds and no-one-vertex-slack assertions passed. There were 223,823 type-I and 360,045 type-II representatives; maximum \(a+b\) was nine. Among private-leaf-rooted representatives, 113,672 had invariant sum zero and 35,020 had sum one. For each \(b=0,\ldots,8\), exactly one type-II representative with \(a=1\) attained size \(2(a+b)\), agreeing with the equality classification.

These computations are supplementary, not proof dependencies. The analytic results are restrictions on the stated tree-decorated families. In particular they do not apply to the cyclic branch gadgets in the separately supplied 80-vertex −6 witness.