# Exact graphic TSP on subdivided kernels and sharp finite-order bounds

Agent 11, 2026-11-30. **Candidate structural theorem; independent review and novelty pending.** This is a companion to P2604, not an additional solved original problem. It gives a kernel-size exponential exact algorithm, a closed form for the metric subtour LP, a sharp odd-cut-dependent integrality ratio, and exact finite-order extrema at cycle ranks two and three.

## 1. Setup and exact tour formula

Let K be a connected loopless multigraph with at least two vertices. Each edge e is replaced by a path P_e whose internal vertices are unique to that edge, with positive integer edge costs; take paths of at least two edges for the LP theorem below. Let W_e be the path cost, M_e its largest single edge cost, and W=sum_e W_e. The metric is shortest-path distance in the resulting graph G. Write T for the minimum metric Hamiltonian tour cost (equivalently, minimum spanning closed-walk cost in G), and H for the degree-two subtour LP optimum. An even set F of kernel edges means every vertex has even F-degree, including zero. Contract all components of (V(K),F) to obtain the connected multigraph Q_F with edge set J=E(K)\F, preserving loops. Let tau(F) be the cost of its minimum spanning tree with edge costs M_e (zero for a one-vertex quotient).

**Exact formula:**

    T = W + min_{F even} [ sum_{e in J}(W_e-2 M_e) + 2 tau(F) ].

Indeed, expand a metric tour along shortest paths, obtaining a connected spanning even multigraph. Conversely an Euler walk in any such multigraph shortcuts to a metric tour. At each internal path vertex, the two incident traversal multiplicities have equal parity; hence parity is constant along the whole path. Odd paths form an even F at the kernel vertices and cost at least W_e each. On an even path at most one edge can have zero multiplicity: two omitted edges disconnect the nonempty intermediate segment from both endpoints, contrary to spanning connectivity. Thus an even path costs at least 2(W_e-M_e), and if full it costs at least 2W_e. The full paths, including F, must connect the kernel vertices, since an incomplete path cannot connect its endpoints. Their even members therefore span Q_F and cost at least 2 tau(F) beyond the incomplete-path baseline.

For equality, use every F-path once. Use every edge twice on the even paths selected by a quotient MST, and every edge except one of maximum cost twice on the other even paths. Every internal vertex is covered and attaches to at least one endpoint; all kernel vertices are joined through the full paths; internal degrees are even and kernel parities are exactly those of F. Euler traversal realizes the formula. This proof also permits length-one paths for the tour formula; the LP assertion does not.

The even edge sets are precisely the binary cycle space; a spanning tree and its fundamental cycles give a basis of size r=m-k+1. Enumerating its 2^r elements and applying union-find and Kruskal yields an exact algorithm polynomial in kernel size per state, independent of subdivision lengths once W_e,M_e are computed.

For unit costs, l_e=|E(P_e)| and L=sum l_e, this simplifies to

    T-L = min_{F even} [ sum_{e not in F}(l_e-2) + 2(c(F)-1) ],

where c(F) counts all spanning F-components, including isolated kernel vertices. This is an arbitrary-degree kernel form; the subcubic specialization is closely related to known even-cover excess formulas.

## 2. Exact subtour LP via a local fractional shortcut

Assume G-v is connected for every vertex v (in particular G has no bridge), each path has at least two edges, and M_e <= W_e/2 for every path. Then **H=W**.

Lower bound: expand every metric LP edge along a fixed shortest path. The resulting nonnegative original-edge vector y satisfies every nontrivial cut >=2, since each metric cut crossing contributes at least one corresponding original crossing. Cost is preserved. For any two distinct edges i,j of one path, the internal interval between them has exactly these two edges in its cut, so y_i+y_j>=2. If all y_i>=1, the path costs at least W_e. Otherwise choose y_i<1; each other y_j>=2-y_i, so the path costs at least W_e+(1-y_i)(W_e-2 cost(i))>=W_e. Sum over paths.

Upper bound: start with unit weights on original edges. At every kernel vertex v of degree d>=2 with distinct first internal neighbors N(v), replace its incident weights by 2/d on every v-u and add (d-2)/(d(d-1)) on every unordered pair of N(v). Each original edge is incident to at most one kernel vertex, so these changes can be made independently; sum contributions if two new edges coincide. Every kernel vertex now has degree two, and each internal neighbor retains its original degree contribution one from each incident end. The total metric cost is at most W, since each shortcut uses a two-edge route through v and the total incident-edge use in those routes plus residual weights is one per original incidence.

For a nontrivial vertex cut, group original crossings by kernel star and by single interior edge. A star with r crossing incident edges contributes

    f_d(r)=2r/d + (d-2)r(d-r)/(d(d-1)).

It is zero at r=0 and at least one for 1<=r<=d: concavity on [1,d] and f_d(1)=1, f_d(d)=2. An interior crossing contributes one. If at least two groups cross, the new cut is >=2. If exactly one group crosses, it cannot be a single interior edge (no bridge). If the only group is a star at v, all vertices other than v lie on the same side by connectivity of G-v; hence r=d and f_d(d)=2. This exhausts nontrivial cuts. The constructed vector is feasible for the metric subtour LP; individual edge upper bounds follow from the singleton degree equations and two-vertex cut inequalities. Together with the lower bound this proves H=W. In particular the assertion holds for all unit-cost fully subdivided kernels satisfying the connectivity assumption.

## 3. Sharp odd-cut bound

Assume unit costs and the hypotheses of Section 2. If K is Eulerian, T=H=L. Otherwise let O be its nonempty set of odd-degree vertices and let lambda be its minimum odd cut size. It is odd and at least three. A kernel cut is O-odd iff its size is odd. By the Edmonds–Johnson T-join dominant theorem, the vector with every edge 1/lambda belongs to the O-join dominant, so an O-join J of length cost sum_{e in J} l_e <= floor(L/lambda) exists. Its complement F is even. Q_F is bridgeless: a bridge of Q_F would lift to a one-edge cut of K. It is connected with nonempty edge set (since O is nonempty), so its cycle rank |J|-c(F)+1 is at least one, even allowing loops. The exact formula gives

    T-L <= sum_{e in J} l_e - 2(|J|-c(F)+1)
         <= floor(L/lambda)-2.

This is sharp at every odd lambda>=3 and every integer L>=2lambda: take two kernel vertices joined by lambda parallel edges, with path lengths as equal as possible and sum L. Every even F omits a nonempty odd number of paths, so the formula is at least min_e(l_e-2); omitting only a shortest path attains it. Thus the exact maximum ratio at fixed L and lambda within this class is 1+(floor(L/lambda)-2)/L. These are simple subdivided graphs, including the classical three-path example. For balanced positive weighted paths, the same proof gives T<=W+W/lambda-2 min_e M_e using the weighted join and deleting at least one non-tree quotient edge.

## 4. Exact finite-order extrema for small cycle rank

Now take a unit-cost simple two-connected graph obtained by subdividing every edge of a loopless kernel of minimum degree >=3 at least once. Denote its vertex count by N. Then L=N+r-1. All claims are restricted to this family, not all N-vertex graphs.

**Rank two:** K has at most two vertices, since 3k<=2m=2(k+1); hence three parallel edges. For N>=5 the exact maximum is

    1 + floor((N-5)/3)/(N+1).

This follows from Section 3 and balanced paths.

**Rank three:** K has at most four vertices, since m=k+2. The exact maximum for N>=6 is

    1 + max(0,floor((N-8)/3))/(N+2).

Proof: k=2 means four parallel edges, so K is Eulerian. For k=3, degrees are 3,3,4 and the edge multiplicities are (1,2,2), the single edge joining the two odd vertices. Let w_e=l_e-2>=0, S=sum w_e=L-10=N-8, a be the single-edge w, and b,c the minimum w in the two parallel pairs. If F omits the single edge, the optimum includes both double pairs; if F includes it, exactly one edge of each double pair is present. In both optimal configurations F is connected. Thus T-L=min(a,b+c). Since S>=a+2(b+c), the gap is <=floor(S/3). For d=floor(S/3), choose a=d, both weights in one pair d, both in the other pair zero, and distribute the remaining S-3d units arbitrarily. This attains d.

For k=4, K is cubic. If simple, K=K4. Its three perfect matchings partition the edges; each complementary F is a connected four-cycle, so T-L<=floor((L-12)/3). If nonsimple, a double edge leaves one incident edge at each endpoint. These must connect to distinct other vertices (otherwise the fourth vertex could not attain degree three without loops or exceeding other degrees). The other two vertices must then be joined by a double edge. Thus K is the four-cycle with opposite doubled edges. Write s for the sum of w on the two single edges and S=L-12=N-10. F using both single edges and one of each double pair is connected; F consisting of the two digons has two components. Consequently T-L<=min(s+2,floor((S-s)/2))<=floor((S+2)/3)=floor((N-8)/3). This covers all kernels. For N>=8 the triangle construction above attains the maximum. For N=6,7 only the Eulerian two-vertex kernel is feasible and gives zero gap.

This gives a non-enumerative exclusion of all fully subdivided kernels of cycle rank at most three as potential larger-gap counterexamples at orders eight, nine and ten. In particular their maximum at N=10 is **12/11** (L=11,T=12), which is less than the known nine-vertex maximum 10/9. At N=11 the balanced rank-two theta attains 7/6. The first unresolved finite-order step is to handle unsubdivided kernel edges and higher cycle rank; the exact tour formula already permits unsubdivided edges but the LP proof does not.

## Evidence and literature scope

The independent exact checker [subdivision-kernel-check-agent11.py](subdivision-kernel-check-agent11.py) tests the explicit metric LP vector on all cuts and compares the formula to independent metric Hamiltonian subset DP. Local execution: 32 seeded cases, up to 13 vertices, including weighted paths and noncubic multigraph kernels; 3 positive gaps; all tests passed. The proof, not the finite test, establishes generality.

Known prior ingredients: Edmonds–Johnson (1973), T-join dominant theorem (e.g. https://www.dm.uni-bonn.de/tspbook/book.pdf, Thm 2.19); Goemans–Bertsimas, parsimonious cut-cover property (https://studylib.net/doc/11118049/the-parsimonious--property-of-cut-covering-problems-and-i...); Wigal–Yoo–Yu, Approximating TSP walks in subcubic graphs, JCTB 2023, https://doi.org/10.1016/j.jctb.2022.09.002, contains exact even-cover excess for subcubic graphs and classical theta examples. The odd-cut bound uses standard parity correction plus explicit path savings. The particular arbitrary-degree weighted-kernel formula, elementary local fractional shortcut proof, and rank-three exact optimization are the contributions of this note; novelty of those formulations is not established by the scoped search on 2026-11-30. No new original-problem count is asserted.
