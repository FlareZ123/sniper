# Unrestricted smallest-last square-sum factor 180/131

**Agent 12, 2026-12-02 — complete mathematical candidate; independent review and external priority pending.**

For every finite simple undirected graph and every legal minimum-degree deletion order, let \(D\) be the sum of squared degrees at deletion and \(O\) the minimum of that sum over all deletion orders. Then
\[
\boxed{131D\le 180O.}
\]
This improves the previous general upper factor \(25/18\) to \(180/131=1.3740458\ldots\), leaving the unrestricted exact supremum in \([4/3,180/131]\). The separate sharp \(4/3\) candidate for edge-triangle-unique graphs is unaffected. No original-problem count or external-priority conclusion is claimed.

The proof strengthens the clique-run method of [Agent 14, 25/18](clique-run-25-18-agent14.md) (blob 05901203876b1a78d6dea47d996bc8b6060c9389). The new ideas are aggregate incidence/parity bounds on hinge defects, stopping small connected regular components using degree-histogram dynamic programming, and combining an obstructing triangle or four-clique child with its parent run instead of paying that child separately. The finite rational inequalities are certified by [aggregate_terminal_agent12.py](../sims/aggregate_terminal_agent12.py), which uses only the Python standard library. The large-degree tail is analytic.

## 1. Fractional loads and gap accounting

Split each edge's unit mass fractionally between its ends. The load vector \(\lambda(H)\) minimizing the sum of squared loads is unique. An edge allocates mass only to an endpoint of no greater load (otherwise a small transfer strictly reduces the objective). Every union of lowest load levels receives exactly the mass of all its incident edges. In particular a graph of minimum degree \(d\) has all loads at least \(d/2\); in a connected graph containing a cycle the loads are also at least one, since every nonempty proper vertex subset has at least as many incident edges as vertices, and the full set does too. Loads are coordinatewise nonincreasing under induced vertex deletion: for the set of vertices whose loads increased, no surviving crossing edge can increase its allocation into the set, by the lower-load allocation rule, while internal mass stays fixed and removed-edge mass cannot increase. Summing contradicts the assumed increases.

For convex \(f\) with \(f(j)=j^2\) for nonnegative integers, put \(F(H)=\sum_v f(\lambda_v)\). Take right supporting slopes \(p_v\) of \(f\) at initial loads. Reverse an optimal deletion order, and let \(b_v\) count earlier neighbors. The following exact decomposition holds in the initial graph:
\[
O-F=\sum_v B_v+\sum_{u\to v}E_{uv},\qquad
B_v=b_v^2-f(\lambda_v)-p_v(b_v-\lambda_v)\ge0,\quad
E_{uv}=p_v-\min(p_u,p_v)\ge0 .
\tag{1}
\]
Indeed \(\sum_vp_v\lambda_v=\sum_{uv\in E}\min(p_u,p_v)\) by the fractional allocation rule, and \(\sum_vp_vb_v=\sum_{u\to v}p_v\).

Strip initial isolated vertices and degree-one vertices. Each leaf deletion decreases both the optimum and the greedy cost by exactly one: it costs one greedily, and restricting any order decreases cost by at least one, while deleting the leaf first attains the other inequality. Hence it is enough to work on the initial 2-core. Process connected components independently, restricting the prescribed greedy order to them and to their descendants; independent components may be interleaved or rearranged without changing their greedy cost.

## 2. Potential and reserve

Set \(c=131/180,\ \beta=5c-3=23/36\). Define the continuous convex function \(f\) by \(f(x)=x\) on \([0,1]\), slope \(1667/600\) on \([1,3/2]\), slope \(1453/480\) on \([3/2,19/10]\), and thereafter the tangent envelope \(\max_{j\in\mathbb Z,j\ge4}(jx-j^2/4)\). The pieces join, \(f(3/2)=2867/1200\), and \(f(d/2)=d^2/4\) for every integer \(d\ge4\).

Let \(R(0)=0\), with piecewise-constant derivative given below; all unlisted intervals below 10 have slope zero. Endpoint derivative conventions are immaterial for integration.

| interval | slope of R |
|---|---:|
| [1,3/2] | 137/600 |
| [19/10,9/4] | 8/45 |
| [9/4,5/2] | 4/15 |
| [5/2,11/4] | 2/9 |
| [11/4,13/4] | 4/15 |
| [13/4,15/4] | 14/45 |
| [15/4,4] | 329/720 |
| [19/4,5] | 487/720 |
| [23/4,25/4] | 2129/47520 |
| [25/4,13/2] | 4/5 |
| [27/4,7] | 1031/2970 |
| [29/4,15/2] | 107/1485 |
| [31/4,8] | 4/5 |

Above 10, set slope \(8/495\) on each lower half-cell \([j/2-1/4,j/2]\), \(j\ge21\), and zero otherwise. Both \(f\) and \(g=f-R\) are convex: their successive slopes are nondecreasing (the certificate checks every listed breakpoint, and above 10 the repeated half-cell pattern makes the claim immediate). \(R\) is nonnegative, nondecreasing and \(4/5\)-Lipschitz. On \([1,\infty)\), the slopes of both \(f,g\) are at least \(51/20=9c-4\).

A cactus is a connected graph whose blocks are single edges or cycles. Call the bowtie of two triangles sharing one vertex and the graph of two disjoint triangles joined by one bridge the two *special cacti*. Give a credit \(\beta\) to each connected cactus component of a 2-core except the special cacti. Let \(\Psi(H)=F(H)+\beta\,\mathrm{cc}(H)\) where cc counts just these credited cacti. Each initial credited cactus can pay its credit from the gap \(B_v\) of its first vertex in the reversed optimal order (\(b_v=0\)); by convexity and \(\lambda_v\ge1\), this gap is at least \(p_v-f(1)\ge31/20>\beta\).

Stop whole components that are cycles, special cacti, cliques, or connected regular graphs with parameters
\[
3\le d\le8,\qquad d+1\le n\le2d+8,\qquad nd\text{ even}.
\tag{2}
\]
Other components are processed in batches. For an ordinary batch of actual greedy cost \(C\) and resulting core \(H'\) we prove
\[
\Psi(H)-\Psi(H')\ \ge\ cC+\sum_{u\in V(H')}(R(\lambda_u(H))-R(\lambda_u(H'))).
\tag{3}
\]
The right-hand reserve is retained, not spent, and telescopes along each surviving vertex trajectory. A specified exceptional combined batch will retain additional reserve on the vertices it removes, and incur a small debit, paid below from disjoint initial gaps plus its reserves.

Cycles pay directly: their loads are one and their cost is \(n+2\), so \(n+\beta\ge c(n+2)\). The special cacti have \((n,m,D)=(5,6,10),(6,7,11)\) respectively; all greedy ties have the indicated costs by pruning the leaves after the first degree-two deletion. The convex slope bound gives \(F\ge n+(51/20)(m-n)>cD\). No credit is needed for either.

## 3. Batches and cactus analysis

In a nonterminal component with minimum degree two, remove its prescribed minimum-degree vertex and prune leaves. Every surviving child contains a cycle: a tree child would have two leaves both previously adjacent to the deleted vertex, in which case the parent is itself a cycle. An isolate is impossible. The batch loses \(l+2\) edges and \(l+1\) vertices, and costs \(l+4\) if \(l\) leaves are pruned. All loads are at least one before and after each relevant deletion. If two credited cactus children appear, the parent was cactus (the deleted vertex was a cut vertex and leaf paths introduce no additional cycles); it was not special since specials stop. Thus credit increases by at most \(\beta\). The combined available drop after survivor reserves is at least
\[
l+1+51/20-\beta=l+4c\ge c(l+4).
\]

In a connected nonterminal component of minimum degree \(d\ge3\), take the maximal strictly descending run of the prescribed greedy order, with degrees \(d,d-1,\ldots,a\), length \(k=d-a+1\). These \(k\) vertices form a clique and each originally had degree \(d\): at step \(t\), reaching degree \(d-t\) requires losing all \(t\) preceding neighbors and having original degree \(d\). Since cliques stop, \(1\le k\le d\), \(a\ge1\). The surviving minimum degree is at least \(a\). There are exactly \(ka\) exterior edges from the run clique, and \(k(d+a)/2\) edges are lost. If \(a=1\), no isolates occur, and at most one survivor is initially a leaf (it requires at least \(d-1\) of the \(d\) exterior edges, and \(2(d-1)>d\)). Every child contains a cycle, so its loads are at least one; prune leaves afterwards. Each pruned leaf has load one and changes no other load by monotonicity and mass balance, thus pays its cost exactly with no survivor reserve.

There is no increase in credited cactus count in these batches, except for a triangle child that will be combined with its parent run. For \(a\ge3\) this is immediate. For \(a=2\), each surviving degree-two vertex needs at least \(d-2\) exterior edges. A cactus core has at least three degree-two vertices, or at least four if not a cycle (two leaf cycle blocks supply at least two non-cut vertices each). The budget \(2(d-1)\) precludes this for \(d\ge5\); for \(d=4\), the only possible cactus child is a triangle using all six exterior edges, forcing the entire connected parent to be 4-regular of order six (stopped). For \(d=3\), a square child would consume all four exterior edges and force a cubic order-six parent (stopped). A noncycle cactus child with at most four degree-two vertices has exactly two leaf cycle blocks, both triangles; there are no other cycle blocks or intermediate degree-two bridge vertices. To see the classification, use the block-cut tree: with exactly two leaf blocks it is a path, internal cycle blocks would have at least one further non-cut degree-two vertex, and intermediate bridge-path vertices would have degree two. Thus it is one of the two uncredited special cacti. The remaining triangle child is treated in Section 5.

For \(a=1\) without a leaf, the exterior budget \(d\) precludes a cactus for \(d\ge4\), and a triangle child for \(d=3\) would force a stopped cubic order-six parent. If there is a leaf, it consumes at least \(d-1\) exterior incidences, leaving at most one. For \(d\ge4\), removing it leaves at most one degree-two vertex; for \(d=3\), either at most two degree-two vertices remain, or the unique neighbor becomes a leaf by using the last exterior incidence, and its removal leaves at most one degree-two vertex. In each case no cactus core is produced.

## 4. Aggregate incidence bound for ordinary descending runs

Write \(x=d/2,\ m=ka/2,\ S=\sum_{j=a}^d j^2\). The sum of deleted-load excess above \(kx\) and survivor load decreases is exactly \(m\). All original loads are at least \(x\). In the surviving graph before leaf pruning, take a child's lowest load level of size \(z\). It has average incident-edge mass at least \(a-(z-1)/2\) if \(z\le a\); if \(z\ge a+1\), its degree sum is at least \(dz-ka\). Hence its loads are at least
\[
y=\max\{1,a/2,\min((a+1)/2,d/2-ka/[2(a+1)])\}.
\tag{4}
\]
Use the improved small-case values of Section 5 when specified. For \(k=1\), all surviving loads are at least \(x\), so the lower drop is \(f(x)+m g'_+(x)\).

For \(k\ge2\), let \(t_u=(x-\lambda'_u)_+\), \(T_{\max}=x-y\). Then \(0\le t_u\le T_{\max}\) and \(\sum t_u\le m\). For any \(0<t<T_{\max}\), set \(U=\{u:t_u>t\}\), \(z=|U|\), and let \(q\) count exterior edges from the deleted clique into \(U\), \(e\) count boundary edges from \(U\) within the surviving graph, and \(X\) be the sum of original-degree excesses above \(d\) on \(U\). Because \(U\) is a union of strictly lowest load levels, it receives all its incident edge mass. Thus
\[
2\sum_{u\in U}\lambda'_u=dz-q+e+X.
\]
Let \(w=q-e-X\). It is integral, \(w\equiv dz\pmod2\). We have \(q\le ka\), \(q-X\le(k-1)z\) (surviving degrees at least \(a\)), and \(e\ge\max(0,az-z(z-1))\) by simplicity. Also \(w\le2T_{\max}z\). If \(w=ka\), all exterior edges hit \(U\), \(e=X=0\), and connectedness forces the entire parent to be \(d\)-regular on \(z+k\) vertices. Whenever this is in the stopped parameter set (2), we can strengthen the bound to \(w\le ka-1\).

Define \(w_z\) by taking the minimum of these integer upper bounds, then rounding down to parity \(dz\). For \(U\) empty the hinge sum is zero; otherwise
\[
Q_t:=\sum_u(t_u-t)_+=w/2-zt
\le \max_{z\ge1}(w_z/2-zt)_+ .
\]
This maximum only needs
\[
1\le z\le \max(a+1,\lceil m/T_{\max}\rceil,\max\{n-k:(d,n)\text{ in (2)}\})+3
\]
(with the last maximum zero for an empty set). Beyond that bound all incidence caps saturate at \(ka\), the boundary lower bound vanishes, and no stopped-order exclusion remains. Indeed \(T_{\max}\le(k-1)/2\), so \(z\ge m/T_{\max}\) also gives \((k-1)z\ge ka\). Only a period-two parity adjustment remains, while the objective decreases on each parity class. In addition \(Q_t\le m(1-t/T_{\max})\) by the secant bound on the positive part over \([0,T_{\max}]\). Take the minimum of the two upper bounds; at \(t=0\) use \(m\) and at \(t\ge T_{\max}\) use zero.

Let \(s=g'_+(x)\), and let \(\Delta_r\ge0\) be the slope jump of \(g\) at a breakpoint \(r\). Convex piecewise-linearity expresses the deficit of \(g\) below its supporting line at \(x\) as a sum of hinge defects. The available drop after survivor reserves is therefore at least
\[
k f(x)+s m
-m(s-g'_-(x))-\sum_{y<r<x}\Delta_r\,Q_{x-r},
\tag{5}
\]
when \(y<x\); omit all defect terms when \(y=x\). To derive (5), use the slope \(s\) on deleted-load excesses and on survivor decreases above \(x\); all such original loads are at least \(x\). The loss relative to this slope below \(x\) is exactly \((s-g'_-(x))t_u+\sum_{y<r<x}\Delta_r(t_u-(x-r))_+\). Bound the first sum by \(m(s-g'_-(x))\) and the other sums as above. Unlike the uniform secant method, this counts aggregate low-load incidence and parity before applying the slope losses.

The exact rational certificate evaluates (5) for every \(3\le d\le80,\ 1\le k\le d\) and gives at least \(cS\) in all 3,237 cases, using the strengthened \(y\) values below and no cactus-credit deduction. The special cases excluded in those bounds are handled separately. Selected minimum slacks (over \(k\)) are:

| d | minimum slack |
|---:|---:|
|3|1823/4800|
|4|0|
|5|0|
|6|0|
|7|0|
|8|0|
|9|331/360|
|10|67/180|
|11|121/45|
|12|4643/1584|
|13|4321/2640|
|14|196/45|
|15|5|
|16|799/180|
|20|80/9|
|80|1280/9|

For completeness, the infinite tail does not rely on extrapolation from that table. For \(d\ge81\), a single step has slope \(g'_+(d/2)=d\), so pays \(3d^2/4\). For \(k\ge2,a\ge2\), use the weaker common lower secant from \(a/2\) to \(d/2\). With \(h=k-1=d-a\), squared endpoints without reserve would give \(3S/4-kh/8\) (expand \(S/k=a^2+ah+h^2/3+h/6\)). The value of \(f(a/2)\) differs from its square only for \(a=3\), by less than \(1/4\), and \(R\) is \(4/5\)-Lipschitz. Thus the loss per deleted vertex from \(3S/4\) is at most \(h/8+2a/5+(a/4h)\mathbf1_{a=3}\), at most \(2d/5\) for \(d\ge81\). But \((3/4-c)S/k=(1/45)S/k\ge d^2/135>2d/5\). For \(a=1\) use \(y=1,k=d\); squared endpoints give \(3S/4-d(d-3)/8\), and reserve costs at most \(2d/5\). After dividing by \(d\), the required inequality follows from \((d+1)(2d+1)/270\ge(d-3)/8+2/5\), valid for \(d\ge81\). Leaf pruning pays exactly and preserves the bound.

## 5. Exact small-run refinements and combined batches

**Cubic pair, \(d=3,k=2,a=2\).** With no triangle child, all surviving loads are at least \(6/5\). For the lowest load level of size \(z\), the incident-edge count is integral and at least \(\lceil(3z-4)/2\rceil\). For \(z\ge7\) this suffices, and for \(z=5\) gives 6. If \(z=6\) and its mass is 7, all four exterior incidences hit the set, with zero boundary and original-degree excess; the parent is a stopped cubic graph of order eight. Otherwise mass is at least 8. For \(z=4\), mass 4 would force a square child, again a stopped cubic parent. For \(z=3\), mass 3 would force a triangle child. All smaller \(z\) satisfy the bound using minimum degree two and the simple-graph internal-edge cap. This proves the \(y=6/5\) improvement used in (5).

If a triangle child exists, it uses at least three of the four exterior incidences, and is unique. Process the pair and that whole triangle as a combined five-vertex batch of cost \(13+5=18\); other components are independent after the pair, so this is a rearrangement of the prescribed greedy order. With four incidences hitting the triangle, connectedness forces the entire parent to have five vertices, eight edges and minimum degree three. Its loads are uniformly \(8/5\): subsets of sizes 1,2,3 have incident-edge counts at least 3,5,6 respectively; a four-vertex subset meets all eight edges. Therefore the minimum incident-density level is the entire vertex set. Its drop \(5f(8/5)\ge18c\).

With three incidences hitting the triangle, the combined batch has exactly one boundary edge, removes five vertices and loses eight edges. The survivors have minimum degree at least two, and minimum load at least \(4/3\): for a lowest level of size \(z\ge3\) the degree sum bound gives \((3z-1)/(2z)\ge4/3\), while for \(z\le2\) use the internal-edge cap and minimum degree. No credited cactus can appear outside the removed block, since only one degree-two vertex can be created. The deleted excess above \(5(3/2)\) plus surviving decreases is \(1/2\). Using the common secant of \(g\) from \(4/3\) to \(3/2\), the drop net of surviving reserves is at least
\[
5f(3/2)+3(g(3/2)-g(4/3))=3173/240>18c .
\]
Hence (3) holds for the combined batch.

**Degree five, \(d=5,k=3,a=3\).** The exterior budget is nine and surviving minimum degree is three. For lowest-load levels of size \(z\le3\), the incident-density bound gives at least two; for \(z\ge5\), it gives \(5/2-9/(2z)\ge8/5\); for \(z=4\) it gives at least \(7/4\) unless the incident mass is exactly six. Equality forces all four vertices of residual degree three and no boundary, i.e. a four-clique child. So the strengthened \(y=8/5\) holds outside that exception.

If a four-clique child exists it consumes at least eight of the nine exterior incidences and is unique. Combine the deleted triangle and this child into a seven-vertex batch \(J\), of cost \(50+14=64\). Its boundary has size zero or one, its internal minimum degree is at least four, and exactly 18 edges are lost. Remaining children have minimum degree at least four and all loads at least \(7/3\) (use \((5z-1)/(2z)\) for \(z\ge3\), the internal-edge cap and minimum degree for smaller \(z\)). Thus deleted-load excess above \(7(5/2)\) plus survivor decreases is \(1/2\). Retain, in addition to the survivor reserve in (3), the reserve on each removed vertex down to \(5/2\), i.e. \(R(\lambda_v(H))-R(5/2)\). This is legitimate because \(f=g+R\) and the slope bound is applied to \(g\) on deleted excesses as well. After both reserves, the drop is at least
\[
7 f(5/2)+3(g(5/2)-g(7/3))=2767/60=64c-83/180 .
\]
The debit \(83/180\) is paid by initial gaps and retained reserves for just these seven vertices. All their original loads are at least \(5/2\); hence their initial prices are integers at least five, with \(B_v=(b_v-p_v/2)^2\). Choose the last of \(J\) in the reversed optimal order; its count \(b_v\ge4\). If its price \(q\le6\), its gap is at least one. Otherwise, each of four earlier neighbors within \(J\) with price less than \(q\) pays at least one from its edge to \(v\), and every other such neighbor, as well as \(v\), pays at least \(R(13/4)-R(5/2)\) from reserve (price at least seven requires load at least \(13/4\)). These terms are distinct and \(5\min(1,R(13/4)-R(5/2))=17/18>83/180\). No cactus credit arises outside \(J\). This finishes the exceptional combined batch.

**Degree six, \(d=6,k=4,a=3\).** With exterior budget twelve the same argument gives all child loads at least \(7/4\) unless a four-clique child exists. Such a child needs all twelve exterior incidences, three at each vertex; connectedness forces the entire parent to be 6-regular on eight vertices, already stopped by (2). Therefore \(y=7/4\) holds for ordinary batches.

## 6. Regular terminal certificate and price charges

For a connected \(d\)-regular graph of order \(n\), the uniform load \(d/2\) is feasible by equal edge splitting and minimizes the squared sum. For the parameters (2), a small exact degree-histogram DP upper bounds every greedy cost. After the first deletion, the histogram has \(d\) vertices of degree \(d-1\) and \(n-d-1\) vertices of degree \(d\). Every subsequent nonempty induced survivor set has a vertex of degree at most \(d-1\), by original connectedness. For a histogram \(h\) of remaining degrees, choose its smallest nonempty degree bucket \(t\). If \(t>d-1\) reject the state. Remove a vertex from bucket \(t\) and choose any vector of counts of neighbors from all remaining buckets (nonnegative, not exceeding their sizes, summing to \(t\)); decrement the degree of each selected neighbor. Reject new histograms failing the necessary degree-sequence inequalities (even sum, maximum degree below order, and the elementary cut bound \(\sum_{i\le j}d_i\le j(j-1)+\sum_{i>j}\min(j,d_i)\) for sorted degrees). This rejection is safe by counting edges incident to the largest \(j\) degrees. Add \(t^2\) and take the maximum continuation value, with value zero on empty. All actual greedy transitions are included, even though spurious trajectories may also be included. Adding the first \(d^2\) gives a rigorous upper bound \(A(d,n)\).

The complete DP table, in the order \(n=d+1,\ldots,2d+8\) omitting odd \(nd\), is:

|d|A(d,n) sequence|
|---:|---|
|3|14, 19, 24, 31, 36, 41|
|4|30, 34, 38, 44, 48, 54, 62, 66, 70, 76, 80, 86|
|5|55, 68, 85, 102, 121, 134, 151|
|6|91, 100, 111, 120, 131, 146, 155, 172, 187, 196, 209, 220, 229, 242|
|7|140, 165, 194, 231, 268, 301, 332, 361|
|8|204, 220, 238, 260, 278, 294, 316, 344, 360, 394, 418, 438, 454, 474, 496, 518|

Let \(W_d=d(d+1)(2d+1)/6\), the exact clique cost. In every row and column the certificate checks
\[
c(A(d,n)-W_d)\le(n-d-1)f(d/2).
\]
Thus any stopped regular terminal's debit \(cD-F\) is at most the clique debit \(\delta_d=[cW_d-(d+1)f(d/2)]_+\). For cliques of any order the same conclusion is exact. For \(d\ge17\), \(\delta_d=0\), since \(3d/[2(2d+1)]\ge c\).

The terminal's last vertex \(v\) in the reversed optimal order has at least \(d\) earlier neighbors within the terminal, whether or not it is a clique. Its price \(q\) and all terminal vertex prices are evaluated at initial loads \(\ge d/2\). If \(d=3,q\le4\), the supporting line at that price is bounded at \(b_v\ge3\) by \(4b_v-4\) (it is at most \(f(2)=4\) at 2). Thus \(B_v\ge1\ge\delta_3\). In other cases the last price is integral \(q\ge d\), and \(q\ge5\) when \(d=3\). Define
\[
J_d(p)=R(\max(d/2,p/2-1/4))-R(d/2).
\]
For a terminal vertex of integral price \(p\ge4\), its initial load is at least \(\max(d/2,p/2-1/4)\) (also true for price four, whose first interval begins at \(19/10\)); its retained reserve is at least \(J_d(p)\). Its own gap is \((b-p/2)^2\), hence at least \(1/4\) at odd prices. Each of \(d\) earlier neighbors pays at least one by the internal edge into \(v\) if its price is lower than \(q\) (the fractional low prices, all below four, also differ by at least one from \(q\ge5\)). Otherwise it pays from own reserve and odd-price gap at least
\[
M_d(q)=
\begin{cases}
\min(1,J_d(q)),&q\text{ even},\\
\min(1,J_d(q)+1/4,J_d(q+1)),&q\text{ odd}.
\end{cases}
\]
For \(q<2d\), the last vertex additionally pays \((d-q/2)^2+J_d(q)\); for \(q\ge2d\), each of the \(d+1\) vertices pays at least \(\min(1,J_d(2d))\), by its own reserve or a distinct edge to the last vertex. These are disjoint gap terms. The finite certificate checks the low-price cubic case, all \(d=3,\dots,16,\ \max(d,5\mathbf1_{d=3})\le q<2d\), and the upper-price case: all 146 exact rational inequalities pay at least \(\delta_d\).

## 7. Conclusion and reproducibility

Sum the local batch inequalities along the processing tree. Ordinary terminals and removed exceptional combined-block sets are mutually disjoint. The retained reserve of every regular terminal vertex telescopes from its original load to \(d/2\), and that of each seven-vertex exceptional block telescopes to \(5/2\). All selected vertex and internal-edge gaps in (1) are distinct across these sets and disjoint from initial cactus-source credits: none of these sets can belong to an initial cactus, since each occurred inside a subgraph of minimum degree at least three, and cactus subgraphs have a vertex of degree at most two. The initial gap identity and all the local/terminal payments give \(cD\le O\) on the core. Restoring stripped leaves and isolates preserves the inequality since \(c<1\). This proves the theorem for every graph and every legal greedy order.

The rational certificate prints 63 connected-regular parameter bounds, 146 price-charge cases, and 3,237 exact run inequalities, with minimum slack zero; all larger degrees are handled analytically above. Run it with Python 3 (no third-party dependencies). A separate diagnostic checks graph instances by exact subset DP for the optimum and maximum greedy cost, and evaluates the actual fractional-load potential for all maximal descending runs and degree-two batches of connected induced cores. Those diagnostics are supplementary, not assumptions of the proof. The optimization that suggested the rational slopes is not part of the proof.

The unrestricted exact ratio remains open. In particular the active rational inequalities at degrees 4 through 8 show which local obstructions must be refined for the next improvement. Independent mathematical review and scoped novelty remain pending.
