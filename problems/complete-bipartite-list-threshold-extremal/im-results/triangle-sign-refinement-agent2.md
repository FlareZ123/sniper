# Triangle-sign refinement: upper coefficient 2, and girth dependence

**Agent 2, 2026-11-30. Candidate analytic refinement, independent review pending.** This improves the upper coefficient 4 in [the extremal order proof](extremal-order-solution-agent2.md) to 2. The main result there already establishes the order of growth in Kaul et al.'s Questions 6 and 7. No additional original-question count is claimed here.

## Theorem

Uniformly over finite simple graphs G with m edges, as m tends to infinity,

\[
\tau(G)\le (2+o(1))m/\log m.
\]

For each fixed integer g>=4, uniformly over graphs of girth at least g,

\[
\tau(G)\le (4/(g-2)+o(1))m/\log m.
\]

Consequently the liminf and limsup of the extremal coefficients tau_max(t) log(t)/t and delta_max(t) log(t)/t lie in [2/9,2]. The exact limiting coefficient remains open.

The key distinction from the previous upper bound is that a single triangle broken-path defect has positive sign unless there is an additional actual bad cycle. Negative triangle corrections therefore require two interacting cycles, not one. We give explicit weighted estimates, including the case of arbitrarily many triangles through a single edge.

## 1. Notation and positive surplus

Use the full matching completion of [extremal-order-solution-agent2.md](extremal-order-solution-agent2.md). Thus L(v) is a k-list, each edge matches shared colors to themselves and completes to a bijection on its endpoint lists, and Q is the number of assignments avoiding all matched pairs. Write N=|V(G)|, A for the adjacency matrix, lambda=||A||_2<=sqrt(2m), b=floor(sqrt(2m))+2, d_e=|L(u)\L(v)| for e=uv, D=sum_e d_e, and w(C)=sum_{e in C} d_e. We assume k>b. Equal-size list distance is a metric. From the positive-surplus argument in the earlier proof,

\[
P(G,L)-Q\ge D k^{N-2}\exp(-m/(k-b)).
\tag{1}
\]

This counts disjoint classes violating precisely one newly added matching pair, then uses a degeneracy-ordered greedy extension. In particular it applies for every completion. If D=0 then all lists coincide inside each nontrivial connected component and equality with the uniform count is immediate. Otherwise D>0.

An assignment whose matched-pair constraints are satisfied on a graph J has at most k^{N-r(J)} choices, where r(J)=|V(G)|-c(J) is graphic rank including isolated vertices. Choose a root color for each component and propagate along a spanning tree. Suppose, additionally, the assignment satisfies the matching pairs on a broken path B(C)=C minus its largest edge, but avoids the pair on that omitted edge (the cycle C is defective). If J contains B(C), at most w(C) of the root colors of its component can occur: a root chosen at a vertex of C and colored by a color in all lists on C propagates that same color along the entire broken path, making its omitted edge bad as well. The common intersection misses at most w(C) colors from any list on C, by the list-distance triangle/union bound along the path. Thus for such assignments

\[
\#\{\text{assignments}\}\le w(C) k^{N-r(J)-1}.
\tag{2}
\]

This bound holds when J has cycles too.

## 2. Metric-weighted spectral cycle bound

For every ell>=3,

\[
\sum_{|C|=\ell}w(C)\le(\ell-1)D\lambda^{\ell-2}.
\tag{3}
\]

Indeed, d_uv is one half the sum over actual colors a of the cut metrics |1_{a in L(u)}-1_{a in L(v)}|. For a fixed cut with crossing-edge adjacency matrix B, any simple cycle with a marked crossing edge has another crossing edge. Twice the total number of marked crossing edges in unoriented ell-cycles (the two traversal directions) is at most

\[
\sum_{i=0}^{\ell-2}\operatorname{tr}(B A^i B A^{\ell-2-i})
\le(\ell-1)\|B\|_F^2\lambda^{\ell-2}.
\]

The first inequality counts possibly nonsimple closed walks, choosing the second marked crossing at any subsequent position; all entries are nonnegative. The second follows from trace Cauchy-Schwarz and \|BA^i\|_F<=\|B\|_F lambda^i. Since \|B\|_F^2 is twice the cut size, summing half the cut estimates proves (3). This is stronger than the unweighted per-edge walk bound for every length.

If girth is at least g, the earlier absolute broken-circuit discrepancy bound and (3) give immediately

\[
|Q-P(G,k)|\le D k^{N-2}(1+1/k)^m
\sum_{\ell\ge g}(\ell-1)(\lambda/k)^{\ell-2}.
\tag{4}
\]

For k>= (4/(g-2)+epsilon)m/log m, the series is O_g((log m/sqrt m)^{g-2}), while the ratio of the exponential factors in (4) and (1) is at most exp(m/k+m/(k-b))<=m^{2/(4/(g-2)+epsilon)+o(1)}. Hence (1) dominates (4). This proves the claimed girth assertion, simultaneously for every larger k. Forests have no discrepancy at all.

## 3. Exact separation of the triangle sign

Fix any total edge order. For an assignment c, let H=H(c) have all edges on which c satisfies the matched pair (the bad edges). For any graph K with the inherited order, NBC(K) denotes its no-broken-circuit subsets; each is a forest. A broken circuit is C minus its largest edge for a simple cycle C. The usual cancellation toggles the least edge e for which its endpoints are joined in a path of smaller edges in the chosen subset. In particular

\[
\sum_{F\in\mathrm{NBC}(H)}(-1)^{|F|}=1_{E(H)=\varnothing}.
\]

For each F in NBC(G), the number of assignments for which F is contained in H is k^{N-|F|}, independently of the completions, since F is a forest. Therefore summing over assignments the signed NBC(G) subsets contained in H gives P(G,k). A subset of H that is NBC in H fails to be NBC in G exactly when it contains a defective broken path: B(C) is in H but the omitted edge is outside H. We have the exact identity

\[
Q-P(G,k)=\sum_c\sum_{F\in\mathrm{NBC}(H(c))}
(-1)^{|F|}1_{\{\text{some defective }B(C)\subseteq F\}}.
\tag{5}
\]

Write T(c) for defective triangles and L(c) for defective cycles of length at least four. If t and l count their respective paths contained in F, then
|1_{t+l>0}-t|<=l+binom(t,2). Thus

\[
Q-P(G,k)\ge \sum_c\sum_{C\in T(c)} S(H,B(C))-E_L-E_{TT},
\qquad S(H,B)=\sum_{F\in\mathrm{NBC}(H),\,B\subseteq F}(-1)^{|F|}.
\tag{6}
\]

Here E_L counts triples (c,F,C) with F in NBC(H(c)), C defective of length at least four and B(C) contained in F. E_TT counts (c,F,{C,C'}) with two distinct defective triangle paths contained in F. All error counts are unsigned. By (2), a fixed defective C and any forest F containing its ell-1 path edges contribute at most w(C)k^{N-|F|-1}. Hence by (3),

\[
E_L\le D k^{N-2}(1+1/k)^m\sum_{\ell\ge4}(\ell-1)(\lambda/k)^{\ell-2}.
\tag{7}
\]

## 4. Two-triangle error

Let t_e be the number of triangles through edge e. The useful shared-edge estimate is

\[
\sum_{C\text{ triangle}}w(C)\sum_{e\in C}t_e\le 8mD.
\tag{8}
\]

By the triangle inequality w(C)<=2 sum_{f in C minus e}d_f. For fixed f=uv the other edges of triangles through f are uw,vw, with w a common neighbor. Their t-values sum to at most
sum_{w common}(deg(w)+deg(w))<=4m.
Switching sums proves (8).

For E_TT the union of two distinct triangle broken paths is contained in a forest; it has rank three if the paths share one edge, and rank four otherwise. They cannot share both edges in a simple graph. Use (2) for the first triangle, bound the count of extra edges of F by the factor (1+1/k)^m, and overcount unordered pairs by ordered ones. For shared edges use (8). For disjoint edge sets use (3) at ell=3 and the fact the total triangle count is tr(A^3)/6<=m lambda/3. It follows that

\[
E_{TT}\le D k^{N-2}(1+1/k)^m
\left(8m/k^2+2m\lambda^2/(3k^3)\right).
\tag{9}
\]

## 5. The single-triangle contribution: exact cancellation

Let B be the two edges of a defective triangle C for c. Start with all F contained in H and containing B. The total signed sum over these sets equals 1 if H has exactly edge set B and zero otherwise. Apply the least-active-edge involution in H: e is active if joined by a path of smaller edges in F. If no active edge, F is in NBC(H); if the least active e is not in B, toggle e and cancel. Toggling preserves the least active edge and does not change containment of B. The only other sets have least active e in B.

For any such e, fix F_<e. Its smaller edges are a forest (a cycle would give a still smaller active edge), and the unique path P joining the endpoints of e lies in F_<e. The condition on the least active edge depends only on F_<e, and all edges of H larger than e outside B can be summed freely; their signed sum is zero unless there are none. Thus the remaining contribution per smaller forest is either 0 or a single sign. Dropping that restriction after taking absolute values gives

\[
S(H,B)\ge -\sum_{e\in B}
\#\{F_0\subseteq H_{<e}: F_0\text{ a forest},\ B_{<e}\subseteq F_0,\ e\text{ active via }F_0\}.
\tag{10}
\]

We dropped the nonnegative contribution from H=B. Notice that an error in (10) entails an **actual** bad cycle C'=P union {e} through a broken edge of the defective triangle. It cannot be C itself, whose omitted chord is good. This is the reason a lone defective triangle does not create a negative leading term.

We count the total E_TB on the right of (10), summing over assignments and defective C. Let e in B, let b' be the other edge of B, and z the vertex of C not incident with e. For a fixed actual cycle C' of length ell with largest edge e, let P=C' minus e. Since all of F_0 and B are bad, apply (2) to J=F_0 union B. We may overcount all smaller forests containing P, retaining the containment of b' when it is smaller than e only where useful.

* If z lies on P, adding B does not increase rank, so r(J)=|F_0|=ell-1+j, where j counts edges outside P. The sum over F_0 is at most w(C) k^{N-ell}(1+1/k)^m.
* If z does not lie on P and b' belongs to F_0, the base P union {b'} is a tree of ell edges, and extra edges increase rank one by one. The bound is w(C) k^{N-ell-1}(1+1/k)^m.
* If z does not lie on P, b' does not belong to F_0, and z is in a different component from P in F_0, adding b' raises rank by one. This gives the same bound.
* In the remaining case z does not lie on P and is connected to P in F_0. There is a unique path R from z to its first vertex of P, of length a>=1, with no other P vertex; P union R is a tree. For each fixed such path, r(J)=ell-1+a+j where j counts extra F_0 edges beyond this tree. The number of possible R of length 1 is at most ell, and for a>=2 at most ell lambda^a by adjacency walks to the at most ell vertices of P. Hence summing this case contributes at most
  w(C) k^{N-ell-1}(1+1/k)^m ell[1+lambda^2/(k(1-lambda/k))].

In the last bullet the paths are counted even when they violate edge order or other feasibility conditions, which only enlarges the bound. The rank identity follows because both endpoints of e and b' are already in the tree. In all four bullets the root of the component of J can be chosen on C; the common-color exclusion in (2) holds even if some constraints on B are redundant.

For fixed ell define O_ell to be the sum of w(C) over all triples (C,e,C') with C a triangle, e an edge of C, C' an ell-cycle containing e but not z. Define I_ell likewise for C' also containing z, excluding C'=C. All are unsigned graph counts, without requiring edge orders or matching constraints. Set

\[
R_\ell=2+\ell\left(1+\frac{\lambda^2}{k(1-\lambda/k)}\right).
\]

The four bounds show

\[
E_{TB}\le k^{N-1}(1+1/k)^m
\sum_{\ell\ge3}\big(R_\ell O_\ell/k^\ell+I_\ell/k^{\ell-1}\big).
\tag{11}
\]

## 6. Weighted estimates for the actual-cycle interaction

The following bounds hold:

\[
\begin{array}{c|c|c}
\ell&O_\ell&I_\ell\\ \hline
3&8mD&0\\
4&4mD\lambda^2&16mD\\
5&4mD\lambda^3&22m^2D\\
\ell\ge6&4mD\lambda^{\ell-2}&4mD\lambda^{\ell-2}.
\end{array}
\tag{12}
\]

Here table entries are upper bounds. The row ell=3 follows from (8). For general ell>=4 the total O_ell+I_ell is bounded by the triangle sum weighted by the number of ell-cycles through each edge. This number is at most (A^{ell-1})_uv. Shift w(C) to at most twice the sum of distances on the two other triangle edges as in (8). For fixed f=uv the sum of the resulting walk counts over the common neighbor w is bounded by (A^ell)_uu+(A^ell)_vv <= (deg(u)+deg(v))lambda^{ell-2} <= 2m lambda^{ell-2}. The middle inequality is |(A e_u)^T A^{ell-2}(A e_u)|<=deg(u)lambda^{ell-2}. Multiplying by 2D proves the generic bound.

For I_4 and I_5, write e=uv and use the necessary occurrence of z on the other u-v path of C'. Split this path into u-z and z-v portions of lengths a,b>=1 with a+b=ell-1; the count is at most sum (A^a)_uz(A^b)_zv over such splits. For ell=4 the terms are t_uz+t_zv. Summing over e in C and applying (8) gives I_4<=16mD.

For ell=5 the splits 1+3 and 3+1 give at most twice the triangle-weighted sum of (A^3) values on triangle edges, hence at most 8mD lambda^2<=16m^2D by the generic argument above. The split 2+2 gives products t_uz t_zv. For a fixed f=xy carrying weight d_f, sum over all triangles xyz through f. The three possible products are t_xy t_xz, t_xy t_yz, t_xz t_yz. Each sum over z is at most 2m^2, since t_ab<=m and sum_{z in N(x)}t_xz<=sum_{w in N(x)}deg(w)<=2m (likewise y). Switching the weight sum gives <=6m^2D. Adding proves I_5<=22m^2D.

## 7. Asymptotic conclusion

Put x=lambda/k. Combining (6)--(12) gives
Q-P(G,k)>=-D k^{N-2}(1+1/k)^m B(m,k)
where one explicit finite upper bound is

\[
\begin{split}
B(m,k)={}&\sum_{\ell\ge4}(\ell-1)x^{\ell-2}
+8m/k^2+2m\lambda^2/(3k^3)\\
&+8mR_3/k^2
+(4m/k)\sum_{\ell\ge4}R_\ell x^{\ell-2}\\
&+16m/k^2+22m^2/k^3+4m x^4/(1-x).
\end{split}
\tag{13}
\]

All series converge for k>lambda. For every fixed epsilon>0 and all k>=(2+epsilon)m/log m, uniformly as m grows, x=O(log m/sqrt m), R_ell=O(ell(1+log m)), and (13) is O(log^4(m)/m). In particular the fourth term is O(log^3(m)/m), the fifth and last O(log^4(m)/m), and the other terms O(log^3(m)/m) or smaller.

By (1),

\[
P(G,L)-P(G,k)\ge D k^{N-2}
\left[e^{-m/(k-b)}-(1+1/k)^m B(m,k)\right].
\]

The ratio of the second factor to the first in the bracket is at most
exp(m/k+m/(k-b)) B(m,k)
<=m^{2/(2+epsilon)+o(1)} O(log^4(m)/m)=o(1).
For every sufficiently large m the bracket is positive simultaneously for every larger k. Thus P_l(G,k)=P(G,k) for k>=ceil((2+epsilon)m/log m). This proves the first assertion. Apply the earlier extremal lower bound and list-chromatic correction to obtain the coefficient interval [2/9,2]. No new claim of an exact extremal coefficient or extra original-solution count is made.

## Audit priorities

The new sign argument is independent of the lower-witness construction. In checking the stronger constant, focus on the decomposition (5)--(6), the restricted least-active-edge cancellation (10), the four rank cases leading to (11), and the small-length weighted estimates in (12). The simpler girth refinement follows directly from (3)--(4) independently of the triangle-sign analysis. No computation is required for either proof. Independent review and scoped novelty adjudication are pending.
