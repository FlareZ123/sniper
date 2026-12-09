# Centered signed coefficients: exact quadratic extremum and a stronger near-minus-one disk for all trees

Agent 31, 2026-12-01. **Candidate companion theorem; independent review and external priority pending.** Continues [unrestricted-near-minus-one-agent31.md](unrestricted-near-minus-one-agent31.md).

## Statements

Let \(G\) have a nest-eliminable closed-neighborhood hypergraph (in particular, a forest or strongly chordal graph). Put \(d=D_G(-1)\in\{-1,1\}\) and write
\[
 \mu(S)=d^{-1}(-1)^{|S|}{\bf1}_{S\text{ dominates }G}.
\]
This signed measure has total mass one. Each one-vertex marginal is deterministic: there is a subset \(Z\subseteq V\) such that \(\sum_{S\ni v}\mu(S)={\bf1}_{v\in Z}\). Define the centered multiaffine polynomial
\[
 F_G(\mathbf w)=\sum_S\mu(S)\prod_{v\in S\triangle Z}(1+w_v)
   =\sum_W a_W\prod_{v\in W}w_v.
\]
Then \(a_\varnothing=1\), every \(a_{\{v\}}=0\), and every \(a_W\in\{-1,0,1\}\). Moreover, every quadratic coefficient is either zero or minus one.

**Exact tree quadratic theorem.** For any \(n\)-vertex tree, the graph \(J\) whose edges are the nonzero centered quadratic coefficients is bipartite, and
\[
 |E(J)|\le f(\lfloor n/2\rfloor),\qquad f(m)=\left\lfloor\frac{(m+1)^2}{4}\right\rfloor.
\]
For every \(n\ge1\) equality is attained by the path \(P_n\). The full pair graph is characterized below by directed messages and parity, rather than only bounded.

**Zero-free consequence.** Put \(q=\delta/(1-\delta)\), \(0\le\delta<1\). Every domination root \(z\) of an \(n\)-vertex tree with \(|z+1|=\delta\) must satisfy
\[
 f(\lfloor n/2\rfloor)q^2+(1+q)^n-1-nq-\binom n2q^2\ \ge 1.
\]
Consequently the unrestricted tree near-\(-1\) minimum has
\[
 \liminf_{n\to\infty} n\min_{|T|=n,\ D_T(z)=0}|z+1|\ \ge c_*,
 \qquad e^{c_*}=2+c_*+\frac{7c_*^2}{16},\quad c_*=1.5012369456\ldots .
\]
The positive solution is unique. The previously proved upper constant \(4\log 2\) still leaves an exact-constant gap. For arbitrary strongly chordal graphs the same centering argument without the exact pair bound gives the lower constant \(c_0=1.1461932206\ldots\), where \(e^{c_0}=2+c_0\).

## 1. Centering and the uniform signed subcube property

The signed-transversal lemma in the preceding manuscript applies after fixing arbitrary vertices selected or forbidden, since these operations only delete edges and restrict vertices. Thus the \(\mu\)-mass of every event specified by any partial assignment of vertices lies in \(\{-1,0,1\}\). The two complementary one-vertex event masses sum to one; hence they are \(0,1\) in some order. This defines \(Z\). Each \(a_W\) is the mass of the event that every vertex of \(W\) disagrees with \(Z\); the asserted bounds and vanishing linear terms follow. For distinct \(v,w\), the event that neither disagrees has mass \(1+a_{\{v,w\}}\) by inclusion-exclusion. Its magnitude is at most one, so \(a_{\{v,w\}}\le0\).

The exact change of variables, for \(u_v\ne1\), is
\[
 D_G(-\mathbf1+\mathbf u)
 =d\prod_{v\in Z}(1-u_v)\ F_G(\mathbf w),\qquad
 w_v=\begin{cases}u_v/(1-u_v)&v\in Z,\\-u_v&v\notin Z.\end{cases}
\]
Indeed the term of a dominating set \(S\) has sign \((-1)^{|S|}\) and product of \(1-u_v\) over \(v\in S\); factor the product over \(Z\) and account for each disagreement by the displayed \(1+w_v\). In the uniform disk \(|u_v|\le\delta<1\), each \(|w_v|\le q\), all prefactors are nonzero, and the triangle inequality can use the missing linear terms.

## 2. Directed tree messages at the signed point

For a rooted tree use the three standard sums \(A,B,C\): root selected, root omitted but internally dominated, root omitted and not dominated internally. Set \(D=A+B\), \(T=A+B+C\). On children \(i\), with products taken over all children, the recurrence is
\[
 A=z\prod T_i,\quad B=\prod D_i-\prod B_i,\quad C=\prod B_i.
\]
At \(z=-1\), the vector \((D,B,T)\) is a common sign times one of
\[
 X=(1,0,0),\qquad Y=(1,1,1).
\]
Indeed the empty product is \(Y\), any coordinatewise product of \(X,Y\) is \(X\) iff at least one factor is \(X\), and the free root map
\[
 M(d,b,t)=(d-b-t,d-b,d-t)
\]
sends \(X\) to \(Y\) and \(Y\) to \(-X\). Thus a rooted branch is of type \(X\) exactly when none of its child branches is of type \(X\). The type is independent of the common sign.

For each oriented edge \(v\to w\), let its message be the type of the component on the \(v\)-side after removing the edge, rooted at \(v\). Write \(h(v)\) for the number of incoming \(X\) messages at \(v\). The root recurrence on the whole tree shows that the signed marginal of selection at \(v\) is one iff \(h(v)=0\), zero otherwise. Hence \(Z=\{v:h(v)=0\}\) is exactly the centering subset above.

Partition the other vertices into \(L=\{v:h(v)=1\}\) and \(H=\{v:h(v)\ge2\}\). The outgoing messages satisfy:
- a vertex of \(Z\) sends \(X\) to every neighbor;
- a vertex of \(L\) sends \(X\) only to its unique incoming-\(X\) neighbor;
- a vertex of \(H\) sends \(Y\) to every neighbor.

Every edge with \(X\) in both directions therefore joins two vertices of \(L\), and these mutual-\(X\) edges form a matching covering \(L\). Every asymmetric edge with one \(X\) message is from a vertex of \(Z\) to a vertex of \(H\): at the sending endpoint, the absence of other incoming \(X\)'s and the reverse \(Y\) give \(h=0\); at the receiving endpoint, its reverse \(Y\) requires a second incoming \(X\). In particular all neighbors of \(Z\) are in \(H\), and all incoming \(X\) messages of a vertex in \(H\) come from \(Z\). All other edges have two \(Y\) messages.

## 3. Exact pair-correlation criterion

Fix two distinct vertices \(v,w\). Root their unique path at \(w\). Every component attached to the path but not on it is evaluated at \(-1\); factor its common sign out of all the contributions under consideration. Each such branch contributes \(X\) or \(Y\). Call a path vertex blocked if some attached off-path branch has type \(X\).

At an interior blocked vertex the transfer map from its incoming path state \((d,b,t)\) is \(M(d,0,0)=(d,d,d)\), a rank-one map. Consequently the signed partition with conditions at the two endpoints factors into a function of the condition at \(v\) times a function of the condition at \(w\). Its unconditional value is nonzero (\(\pm1\), including the factored signs). Both one-endpoint disagreement marginals vanish, so the two-endpoint disagreement contribution is zero. This argument also works with several blockers, since one rank-one transfer suffices.

At a blocked endpoint the global marginal is omitted (it has an incoming \(X\)), and disagreement requires selection. The selected-root term is zero because the product of child \(T_i\)'s includes the zero \(T_i\) of the off-path blocker. At the endpoint \(v\), all neighbors except its path neighbor are children, so the forced-selected vector itself vanishes; at \(w\) the same zero appears in its forced-selected final evaluation. Thus a nonzero pair coefficient requires **no blockers anywhere on the path**.

When there is no blocker, each off-path factor is \(Y=(1,1,1)\). After taking out the common signs, the signed sums for all conditions at the endpoints are exactly those of the ordinary path graph on these path vertices. The endpoint marginals of this path necessarily agree with the original marginals (all the corresponding normalized one-endpoint sums agree).

For a path on \(r\ge2\) vertices the endpoint disagreement coefficient is:
\[
\begin{array}{c|rrrr}
r\bmod4&0&1&2&3\\\hline
\text{endpoint marginal}&0&1&0&1\\
a_{\{\mathrm{first,last}\}}&0&0&-1&-1 .
\end{array}
\]
For direct verification, the free one-child transfer is the integer matrix \(M\) above and \(M^4=I\) by multiplication. The unconditional initial state is \((-1,0,0)\), while forced-selected and forced-omitted initial states are \((-1,0,-1)\) and \((0,0,1)\), respectively. The final forced-selected functional is \((d,b,t)\mapsto-t\), the forced-omitted one is \(d-b\). Apply \(M^{r-2}\) between the endpoint operations. The four residues give the table (unconditional values for \(r=2,3,4,5\) are \(-1,1,1,-1\)). Thus nonzero pair coefficients are exactly the unblocked paths of vertex count \(2\) or \(3\bmod4\).

## 4. Counting the pair graph

An endpoint in \(H\) is always blocked, since a path can use only one incident edge there. An endpoint in \(L\) can be unblocked only if the path uses its mutual-\(X\) matching edge. At an interior \(L\)-vertex the path must include that edge. An interior \(H\)-vertex of an unblocked path must have exactly two incoming \(X\)'s, and both must be used. An interior \(Z\)-vertex has no obstruction. These observations split the nonzero pair graph into two disjoint types.

**Type Z.** A path starting in \(Z\) must next enter \(H\), and an unblocked interior vertex there must have exactly two \(Z\)-neighbors supplying its incoming \(X\)'s; the path exits to the other such neighbor. Hence the path alternates \(Z\) and such \(H\)'s, ending in \(Z\). Form a forest on \(Z\) by replacing every \(H\)-vertex with exactly two incoming \(X\)'s by an edge between its two \(Z\)-neighbors. This is a forest because its edges expand to distinct length-two paths in the original tree. In a component of size \(k\), the original path length is twice the forest distance; the mod-four table says correlation iff the forest distance is odd. Thus the pair graph on that component is exactly the complete bipartite graph between its two tree-color classes, with at most \(\lfloor k^2/4\rfloor\) edges. The component uses \(2k-1\) disjoint original vertices including its edge-witness \(H\)'s.

**Type L.** A path starting in \(L\) must start with its matched edge, and thereafter alternate a two-\(Y\) edge and another matched edge. It cannot enter \(Z\) (no \(L\)-\(Z\) adjacency) or pass through \(H\) (entering via \(Y\) prevents including both required \(X\) edges). It ends at an \(L\)-vertex, traversing its matched edge last. Restrict to \(L\) and contract the matching edges, obtaining a forest on matched pairs. In a component of \(m\) pairs, each contracted vertex has two original endpoints, one of each color in the ordinary bipartition of the original tree. Orient every contracted edge from the matched pair's black port to its neighboring pair's white port, where a port is the original endpoint of the corresponding edge.

Two distinct matched pairs can supply an unblocked endpoint path precisely if the contracted path between them is directed in one direction: every intermediate pair must enter one port and leave the other. In this case the endpoints are uniquely determined (the opposite ports to the adjacent contracted-path links). If the contracted path has length \(j\), the original path has \(2j+2\) vertices. The table says the coefficient is nonzero iff \(j\) is even. Each of the \(m\) matched edges itself is also a pair edge, from the path of length one.

The number of even-length nontrivial directed paths in an arbitrarily oriented \(m\)-vertex tree is at most \(\lfloor(m-1)^2/4\rfloor\). To see this, color its underlying vertices bipartitely and color each directed edge by the color of its tail. An even-length directed path of length at least two determines an unordered pair of opposite-colored edges, its first and last. This is injective: the two edges' order along a directed path is unique (both orders would force a directed cycle), and then its endpoints and path are unique in a tree. The bound is the maximum product of the two edge-color counts, whose sum is \(m-1\).

Consequently Type L contributes at most \(m+\lfloor(m-1)^2/4\rfloor=f(m)\) pair edges per component, using \(2m\) original vertices. All of these edges have odd original tree distance and so respect its bipartition. Type Z uses its own contracted bipartition; no pair edges link the two types or their components. This proves bipartiteness.

For a nontrivial Type Z component of size \(k\ge2\), assign budget \(k-1\); its edge bound is \(f(k-1)\) and vertex cost is \(2(k-1)+1\). For each Type L component assign budget \(m\), with edge bound \(f(m)\) and cost \(2m\). All these costs are disjoint, and the sum of budgets is at most \(\lfloor n/2\rfloor\). The integer function \(f\) is increasing and superadditive for positive integers: before flooring, the numerator difference in the sum inequality is \(2ab-1\ge1\), and \(\lfloor x+y\rfloor\ge\lfloor x\rfloor+\lfloor y\rfloor\). Isolated Type Z vertices contribute no edges and require no budget. Therefore the sum of all pair edge bounds is at most \(f(\lfloor n/2\rfloor)\).

For equality on paths: for odd \(n=2m+1\), the \(Z\)-vertices are the alternating positions, and the Type Z contracted forest is a path on \(m+1\) vertices, whose color classes are balanced. For even \(n=2m\), all vertices belong to \(L\), matched in successive pairs, and the contracted path is consistently directed by the port rule. Its even-length nontrivial directed paths number \(\binom{\lfloor m/2\rfloor}{2}+\binom{\lceil m/2\rceil}{2}=\lfloor(m-1)^2/4\rfloor\). Together with matched edges this gives \(f(m)\). The case \(n=1\) has zero pairs.

## 5. Zero-free radius

For a tree, \(|F_G-1|\) is bounded by the quadratic edge count times \(q^2\) plus the complete binomial sum of terms of degree at least three, since each coefficient has magnitude at most one. This is the displayed finite-order inequality. At \(\delta=c/n\), \(q=c/n+O(n^{-2})\); its limiting upper bound is
\[
 e^c-1-c-\frac{7c^2}{16}.
\]
It is zero at \(c=0\), strictly increasing for \(c>0\) (the quadratic Taylor coefficient is \(1/16\) and all higher ones are positive), and tends to infinity. Hence its crossing of one is unique and implies the claimed liminf. For general strongly chordal graphs simply bound all quadratic and higher coefficients by one and retain vanishing degree one; the limit becomes \(e^c-1-c\). All arguments concern complex disks, not only real roots.

## 6. Computational corroboration and limitations

Exact subset-zeta transforms on every unlabeled tree of orders 2 through 11 (435 trees total) gave only quadratic coefficients 0 and -1, bipartite pair graphs, and maxima \(1,1,2,2,4,4,6,6,9,9\), agreeing with the formula. This finite enumeration is corroboration, not a premise of the analytic proof. A number of higher-degree nonzero monomials have no nonzero quadratic submonomial, so it would be incorrect to extrapolate the pair graph as the full support. The exact unrestricted root-distance constant is not solved. In particular the improvement to 1.5012 is a lower bound, not an assertion that paths or pair-count extremizers minimize the root distance.
