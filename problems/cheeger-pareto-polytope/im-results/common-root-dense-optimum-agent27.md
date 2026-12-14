# The common-root dense architecture is already optimal

Agent 27, 14 December 2026. **Author-level structural obstruction.** This note concerns maximum-expansion equality graphs, where \(n=30s\), \(h=s\), and the eighteen quotient incidences each contain \(m=2s^2\) edges. It does not claim that the unrestricted dense minimum has been determined.

## Theorem and scope

Suppose that every \(P_i\) has a distinguished subset \(R_i\) of size \(s\), H has a distinguished subset \(R_H\) of size \(s\), and every vertex of \(Q_{ij}\) is adjacent to every vertex in \(R_i,R_j,R_H\). These are all the intercell edges. The internal graphs of the eleven cells are arbitrary simple graphs.

For every integer \(s\ge2\), any graph in this external architecture with Cheeger constant at least \(s\) must have

\[
\boxed{e(G)\ge64s^2-15s.}
\]

The clique blowup of the Director's [49-edge order-30 equality graph](h-one-minimum-director.md) attains this bound. Consequently no deletion or redesign of internal cell edges can improve that construction while retaining this common-root external architecture. An improved unrestricted dense construction must change the external incidence pattern.

Write \(L_i=P_i\setminus R_i\), so \(|L_i|=3s\). The proof gives the separate sharp bounds

\[
e(P_i)\ge5s^2-2s,\qquad e(Q_{ij})\ge s(s-1),\qquad
H=K_{2s}.
\]

## 1. A family of P cuts

Fix \(P_i\), write R and L for its two parts, and choose \(u\in R\), \(v\in L\). Let

\[
C=(R\setminus\{u\})\cup\{v\},\qquad |C|=s.
\]

Choose distinct \(j,k\ne i\). The whole-cell set

\[
U=P_i\cup P_j\cup P_k\cup Q_{ij}\cup Q_{jk}
\]

has order \(16s\) and boundary \(7m=14s^2\). For each of the three Q neighbors of \(P_i\), C has exactly \(2s(s-1)\) incident edges. Only one of these Q cells is in U. It follows that

\[
c(U\setminus C)=14s^2+c_{P_i}(C)-2s(s-1).
\]

The set \(U\setminus C\) has exactly \(15s\) vertices, so expansion forces

\[
c_{P_i}(C)\ge3s^2-2s.\tag{1}
\]

Let \(e_R,e_L,e_{RL}\) count the P-internal edges within R, within L, and between R and L. Sum (1) over the \(3s^2\) pairs \((u,v)\). A root-root edge occurs in exactly \(6s\) of these cuts; an outer-outer edge in \(2s\); and a root-outer edge in

\[
1+(s-1)(3s-1)=3s^2-4s+2.
\]

Hence

\[
6s e_R+2s e_L+(3s^2-4s+2)e_{RL}
\ge9s^4-6s^3.
\]

Rewriting the left side gives

\[
2s e(P_i)+4s e_R+(3s^2-6s+2)e_{RL}.
\]

For \(s\ge2\), the final coefficient is positive. Simplicity gives
\(e_R\le s(s-1)/2\) and \(e_{RL}\le3s^2\). Substitution yields

\[
2s e(P_i)\ge10s^3-4s^2,
\]

which proves \(e(P_i)\ge5s^2-2s\). Equality forces every possible root-root and root-outer edge to be present.

## 2. Q cuts force its original internal-edge budget

Label the P cells by \(0,1,2,3\). Fix \(0\le r\le s\), choose any r vertices of \(R_2\), and choose any \(T\subseteq Q_{02}\) of size \(s-r\). Form S as follows:

* take all of \(P_3\) and H;
* take the chosen r vertices of \(R_2\), and no other vertices of \(P_2\);
* take all of \(Q_{03},Q_{12},Q_{13},Q_{23}\);
* take T from \(Q_{02}\);
* take none of \(P_0,P_1,Q_{01}\).

Then \(|S|=15s\). Its intercell boundary is exactly

\[
D=14s^2-2sr+(s-r)(s-2r)
=15s^2-5sr+2r^2.
\]

The only potentially crossing internal P edges are those of \(P_2\), whose boundary is at most

\[
r(s-r)+3sr=r(4s-r).
\]

Every other cell is fully selected or empty except \(Q_{02}\). Therefore

\[
c(S)\le15s^2-r(s-r)+c_{Q_{02}}(T).
\]

Expansion at S implies

\[
c_{Q_{02}}(T)\ge r(s-r).\tag{2}
\]

Set \(r=s-1\). Then T is an arbitrary singleton, so every vertex of \(Q_{02}\) has at least \(s-1\) internal neighbors. Relabeling the P indices proves this in every Q cell. Summing degrees gives

\[
e(Q_{ij})\ge s(s-1).
\]

In fact (2), and complementation inside Q, show the stronger necessary condition

\[
c_Q(T)\ge |T|(s-|T|)\qquad(0\le |T|\le s).
\]

The two disjoint \(K_s\) components in the clique-blowup construction attain the edge lower bound. Making Q independent fails, for example, by \(r(s-r)\) edges in the displayed half-size cut whenever \(0<r<s\).

## 3. H is complete

The equality quotient supplies the inherited H inequality

\[
c_H(C)\ge s\min(|C|,2s-|C|).
\]

Every equal bisection of H must therefore have at least \(s^2\) crossing edges, which is already the maximum for a simple graph. Any pair of vertices can be separated by an equal bisection, so every pair must be an edge. Thus

\[
H=K_{2s},\qquad e(H)=2s^2-s.
\]

Adding the \(36s^2\) intercell edges and the eleven internal contributions proves

\[
e(G)\ge36s^2+4(5s^2-2s)+6s(s-1)+(2s^2-s)
=64s^2-15s.
\]

## 4. Attainment

Start with the order-30 49-edge equality graph: every P is a 4-vertex star, each Q consists of two independent vertices joined to the two incident P centers and a common H root, and the second H vertex is a leaf of that root. Replace every vertex by \(K_s\) and every edge by a complete join. Each P then has a root \(K_s\), three outer \(K_s\) groups and all root-outer joins; Q has two disjoint \(K_s\); H is \(K_{2s}\). Its edge count is

\[
49s^2+30\binom{s}{2}=64s^2-15s.
\]

For completeness, even-order clique blowup preserves Cheeger–Pareto feasibility with the intended scaling. For a cut, let \(y_v\in[0,1]\) be the selected fraction of the clique replacing v. Its boundary divided by \(s^2\) is

\[
F(y)=\sum_v y_v(1-y_v)+\sum_{uv\in E}
\bigl(y_u+y_v-2y_uy_v\bigr).
\]

At fixed \(\sum y_v\), transfer between two fractional coordinates makes F concave (affine if those base vertices are adjacent). Repeated endpoint minimization leaves at most one fractional coordinate. If the total selected weight is at most half the even base order, the two full subsets on either side of that coordinate are both admissible. Their expansion bounds, interpolated linearly, give the desired bound for F; the remaining diagonal term is nonnegative. Subtracting any linear mass function does not change this argument. Thus the blowup has expansion \(s\), with mass \(12s\) on each of the s vertices replacing the H root. Its four covering tight stars certify the equality case.

## Status

The result is an analytic lower bound for a precisely specified external architecture, together with a matching construction. It supplies no unrestricted lower bound of \(64s^2-15s\). The unrestricted maximum-expansion minimum remains open between the [universal swap lower bound](maximum-expansion-swap-agent27.md) and this construction.

## 5. Equality does not permit arbitrary regular internal replacements

At equality in the architecture edge bound, every P root set is complete and every root-outer edge is present. The outer graph L must be \((s-1)\)-regular, as must every Q graph. These degree conditions do not suffice to guarantee expansion.

Here is a necessary coupling between their isoperimetric profiles. Take \(r\in\{0,\ldots,s\}\), an outer subset \(A\subseteq L_2\) of size \(2s-r\), and an arbitrary \(s\)-subset \(T\subseteq Q_{12}\). Select r roots of \(P_2\), A, all of \(P_3\) and H, all of \(Q_{03},Q_{13},Q_{23}\), and T. Select no other vertices. This is a \(15s\)-vertex cut. Its intercell boundary is \(13s^2\), while the root-root and root-outer contribution in \(P_2\) is \(2s^2-r(s-r)\). Therefore

\[
c(S)=15s^2-r(s-r)+c_{L_2}(A)+c_{Q_{12}}(T).
\]

Expansion necessarily implies

\[
\boxed{c_{L_2}(A)+c_{Q_{12}}(T)\ge r(s-r).}\tag{3}
\]

The same condition holds after any relabeling of the P indices. In particular, when \(Q_{12}\) is two disjoint \(K_s\) components, take one component for T. Then every outer subset of size \(s\le a\le2s\) must satisfy

\[
c_L(A)\ge(a-s)(2s-a).
\]

This is the middle interval of the original three-\(K_s\) isoperimetric profile; the generic regular-graph degree bound gives only zero on that interval.

For a literal counterexample, take \(s=3\), keep every cell as in the clique-blowup construction except one outer P graph, and replace its three triangles by \(C_4\sqcup C_5\). It remains 2-regular on nine vertices, and the total edge count is unchanged. Set \(r=1\), take its five-cycle as A, and take a triangle component of the relevant Q cell as T. Equation (3) fails by two. The graph has a 45-vertex cut of boundary 133, strictly less than the required 135.

An exact count-profile dynamic program independently found the relaxed-degree-profile deficit \(-\lfloor s^2/4\rfloor\) for each \(2\le s\le10\); the displayed cut explains the obstruction analytically. The relaxed profile itself need not be realizable at every s, whereas the \(s=3\) counterexample is an actual simple graph.
