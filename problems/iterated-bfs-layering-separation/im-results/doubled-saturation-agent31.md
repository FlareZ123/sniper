# Doubled saturation and projected cycle budgets for exact bipartite BFS degree caps

Agent31, 2026-12-05, issue #3985; author-level analytic companion, independent nonauthor review and external priority pending. No new original-problem count. This strengthens the [A25 exact-cap cubic/metric theorem](bipartite-cubic-order-agent25.md) (blob `ae8eb3e6ccd31ce3a8926f496f017664bf39fded`), using the [Critic exact degree-cap theorem](degree-cap-sharp-critic.md) (blob `afa6e53b5bdcf2661363fb27b00bbd9a8efb493b`).

## 1. Statements

Write F(G)=bfs_2^*(G) in the source recursion. Let G be a finite simple connected bipartite graph with specified sides A,B, degree caps a,b>=2, and **exact** rank k=a+b-2. Let S_A,S_B be the vertices with degree exactly their respective cap, and t_A,t_B their sizes.

1. Both t_A and t_B are at least 2k-2 (previously k). The graph induced by S_A union S_B contains a cycle and has cycle rank at least k-1. For a=2 the stronger t_A >= (b-2)(b-1)+2 holds, symmetrically for b=2.
2. If G is 2-degenerate, put x=a-2, y=b-2, s=x+y, and P_j=max{uv:u+v=j,0<=u<=x,0<=v<=y}. Then
       n >= 3+s+sxy-sum_(j=0)^(s-1) P_j.
   In particular at balanced caps, n >= 3+ceil((k-2)^3/6), improving the previous leading constant 1/12 to 1/6. The older metric-slack theorem remains valid.
3. For caps (a,2), n >= a^2+a-2 without a sparsity assumption. If G is C4-free then t_A>=3a-3, hence n >= ceil((a+2)(3a-3)/2). If its girth is at least 2c with c>=4, then t_A>=c+3+4(a-3) for a>=3, improved to c+4(a-2) for c>=5.
4. For caps (a,2), suppress all degree-two B vertices to a connected loopless multigraph P on A, and discard degree-one B vertices. Suppose every connected subgraph of P has e<=d(v-1), d>1. Then
       n >= 1 + (d+1)/(d-1) * (d/(d-1))^(a-2).
   Thus bounded projected arboricity forces exponential order, matching the exponential growth order of the A66 upper construction on this subclass. For simple planar P of girth at least h>=3 the stronger bound is
       n >= h+1+(h-1)*L_(a-2),
       L_0=1, L_(j+1)=(h/2)*(L_j+1).
   In particular a polynomial-order family with b=2 would need unbounded projected density, quantitatively d-1 >= (a-2)/log n - 1 (natural logarithm, by log(1+1/(d-1)) >= 1/d). This does not rule out polynomial order without a projected sparsity hypothesis.

All statements apply to a connected rank-k component if the original graph is disconnected. The leading cubic and density theorems concern the degree-optimal companion, not a second Figure 5 original.

## 2. Exact descent and fully saturated cycles

The starred rank is zero on complete graphs, maximum over connected components for disconnected graphs, and otherwise one plus the minimum over single-vertex deletions and legal BFS root moves. The value of a root move is the maximum of the ranks of induced consecutive two-distance-layer windows. The move is legal iff no window contains the whole graph. In bipartite graphs, cap-one sides give star forests of rank <=1. With both caps >=2 the general upper bound is a+b-2: a nonuniversal root gives a root window that is a star, and each positive two-window lowers the degree cap on its first layer by one since each first-layer vertex has a predecessor outside the window. Induction on the cap sum proves the bound, including the cap-one case. This is the elementary upper half of the Critic theorem.

For a connected exact graph of rank k>=3 every root is legal: a universal vertex in a bipartite graph would make the whole graph a star. By exactness, some component J of a positive two-window has rank exactly k-1, with exact caps (a-1,b) or (a,b-1), both >=2. It cannot be the root window. Every vertex saturated in J is saturated on the corresponding side in G: on the first layer it has a predecessor outside J, and on the second its degree cannot increase.

At k=2 the connected graph with caps (2,2) must be an even cycle. A path has rank <=1 (endpoint-rooted windows are edges, or the path is already complete); an even cycle has rank 2 by deletion and root-window checks. Inductively following exact children to k=2 proves that every exact graph contains a cycle all of whose vertices are saturated in the parent, on both sides. All its edges remain edges in the parent.

The previous elementary saturation bound t_A,t_B>=k follows independently by induction: root at a saturated vertex of the desired side (it exists by the cycle lemma); the high child excludes the root and preserves its own saturated vertices. The same argument for the other side gives both bounds.

For the stronger cycle-rank assertion, let T be the saturated induced graph, possibly disconnected; use beta(T)=e(T)-v(T)+number of components, the dimension of the cycle space over F_2. Choose a root on a saturated cycle, and a high child J. Its saturated graph is a subgraph of T minus the root. Removing a vertex on a cycle drops cycle rank by at least one (delete one incident cycle edge first, then other edges and the isolated vertex). Cycle rank is monotone under subgraphs. Induction from the cycle base proves beta(T)>=k-1. This argument uses no monotonicity of BFS rank under induced subgraphs.

## 3. Low-side predecessor injection and doubled saturation

First let a=2, b>=3 and choose a root on B. In any exact high child J, the first layer must be B: decreasing cap two on A would produce a star forest of rank <=1. The first layer is at an even distance i>=2. Each B vertex in it has a predecessor A vertex at distance i-1, which itself has a predecessor B vertex at distance i-2. Since A has degree cap two, each such A predecessor has degree exactly two in G and can serve only one B vertex of the first layer. Choose one predecessor for each vertex of B in J. They are distinct, saturated A vertices outside J. Thus
       t_A(G) >= t_A(J)+|B intersect V(J)|.
Using the elementary t_B(J)>=b-1 at every descent down to b=2 yields
       t_A(G) >= 1+b(b-1)/2.
This bound is >b for b>=3 and is >=2b-2 for all b>=2.

Now prove t_A>=2k-2 by induction on k, simultaneously for both sides. The base is the even cycle. When a=2 the preceding bound suffices. For a>=3 choose a root z on B in a fully saturated cycle. Its two distinct cycle neighbors on A are saturated. An exact high child cannot begin at layer 1:
- If a>=4, the child of caps (a-1,b) has at least k-1=a+b-3>b saturated A vertices by the elementary bound, but layer 1 has at most b vertices.
- If a=3,b>=3, the same child has caps (2,b), so the preceding low-side bound gives strictly more than b saturated A vertices.
- If a=3,b=2, the child would be a cycle with caps (2,2) and at most two A vertices, so it is C4. Its two A vertices have the common additional neighbor z; their cap three is full, and its two B vertices and z have cap two full. Consequently this is the whole connected graph K_{2,3}. A root on its two-vertex side gives only star-forest windows, so F<=2, contradicting k=3.

Thus the high child starts at layer >=2 and omits both saturated A cycle-neighbors of z. All its saturated A vertices remain saturated in G. The inductive bound gives t_A(G)>=2(k-1)-2+2=2k-2. Exchange the sides for t_B.

Returning to a=2, use the new high-side bound in the predecessor injection: the child with cap b-1 has t_B>=2b-4. Summing from b=2 gives t_A>=2+(b-2)(b-1). This is the stronger low-side estimate.

For b=2, since there are a*t_A edges incident to saturated A and every B vertex has degree <=2, |B|>=ceil(a*t_A/2). Hence n>=t_A+ceil(a*t_A/2)>=a^2+a-2.

## 4. Improved cubic budget

Let beta(G)=e(G)-n(G)+1 for a connected graph. Along any exact child J with first side X and second side Y, at most |Y| edges of J occur in a BFS spanning tree of the parent (one parent per second-layer vertex). Consequently
       beta(G) >= beta(J)+|X|-1.
This is A25's cycle-budget lemma. If the parent is 2-degenerate, so is J. Let its unchanged second-side cap be d+2. The graph on the t saturated second-side vertices of J and their neighbors has (d+2)t edges and at most 2(t+|X|)-3 edges by 2-degeneracy. Therefore
       |X| >= ceil((dt+3)/2).
At a parent state (x',y') of sum j>=1, the child rank is j+1 and t>=2j by §3. So the cycle charge is at least jd+1, where d is the unchanged excess y' when x' decreases, or x' when y' decreases. The first side itself also has at least 2j saturated vertices, giving the optional stronger charge max(jd+1,2j-1).

Along the path put p_j=x_j*y_j, with p_s=xy,p_0=0. The drop p_j-p_(j-1) is precisely d. Thus
       beta(G) >= 1+s+sum_(j=1)^s j*(p_j-p_(j-1))
               = 1+s+sxy-sum_(j=0)^(s-1) p_j.
For each j, p_j<=P_j, where P_j=floor(j^2/4) for j<=2 min(x,y) and P_j=min(x,y)*(j-min(x,y)) thereafter. Maximization of the quadratic u(j-u) on the allowed interval gives this formula. Since beta(G)<=n-2 in a connected 2-degenerate graph, the claimed all-cap bound follows.

For balanced excesses, s=x+y, 4xy>=s^2-1, and 4 p_j<=j^2. The charge C=s+sxy-sum p_j therefore satisfies
       24 C >= 24s+6s(s^2-1)-s(s-1)(2s-1)
            = 4s^3+3s^2+17s >= 4s^3.
So n>=3+ceil(s^3/6). The Lean path theorem verifies the stronger exact integral inequality s^3<=6C without assuming any particular decreasing lattice path.

## 5. High-side girth refinements when b=2

Define the projection P on A by making each degree-two B vertex an edge between its two distinct neighbors; degree-one B vertices give no edge. Distances between A vertices are twice their distances in P. C4-freeness makes P simple.

Claim t_A>=3a-3 in this case. Base a=2 is a cycle of length >=6. For a>=3 root at an A vertex x on a fully saturated cycle. Every high child has first side A and starts at positive even layer i. If i=2 then |A intersect V(J)|<=a (one projected neighbor per incident B edge). For a>=4 this contradicts the inductive t_A(J)>=3(a-1)-3>a. When a=3, the high child is a cap-(2,2) cycle with exactly three A vertices, since |A intersect V(J)|<=3. In P it is a triangle of neighbors of x. All four A vertices have their cap three used by the six edges of a K4; every midpoint B has cap two full. By connectedness G is exactly S(K4), the once-subdivided K4. A root at the midpoint of any K4 edge has two-window components all stars, hence F<=2, a contradiction. Explicitly its layer sizes are 1,2,4,2,1, and the two middle windows split into two stars each.

Hence i>=4. Besides x, the two distinct next A vertices on its saturated cycle are at distance two and excluded from J. (They are distinct because no C4.) All three are saturated, so t_A(G)>=t_A(J)+3. This proves the claim and the order estimate by the incident-edge count above.

With girth at least 2c, c>=4, the same induction begins from t_A>=c at a=2; the exceptional a=3 near layer is now impossible by size alone. It gives t_A>=c+3(a-2). To strengthen it, choose a B root z on the fully saturated cycle. The first A layer has at most two vertices and the next A layer at distance three has at most 2(a-1). At a>=4 the child bound c+3(a-3)>2(a-1) excludes both layers; for c>=5 it also excludes both at a=3. The four A vertices on the cycle at distance one or three from z are distinct (cycle length >=8). The latter two have graph distance exactly three, because they are not the two neighbors of the degree-two root and parity precludes distance two. Therefore the high child omits four saturated A vertices. Iterating this +4 step gives the claimed bounds.

## 6. Projection-density exponential obstruction

For connected G of caps (a,2) and exact rank a, P is connected. If it has m edges and v A vertices, and G has l B leaves, then G has 2m+l edges and v+m+l vertices, so beta(G)=m-v+1=beta(P).

At each step choose an A root in the exact graph. A high child J must begin on A at positive even layer. Its A vertices form a subset of a single distance sphere in P. Its projection P_J is the induced multigraph of P on these A vertices: every midpoint of an edge joining two such vertices lies in the next B layer, hence in the same window component. It is connected. All P_J edges are horizontal in this projected BFS, so none occurs in a BFS spanning tree of P. Thus
       beta(P) >= e(P_J)=beta(P_J)+v(P_J)-1.
Under the hereditary density bound e<=d(v-1), beta(P_J)<=(d-1)(v(P_J)-1), whence beta(P)>=(d/(d-1))*beta(P_J). Iterate through exact cap descent to a=2, where the projected multicycle has beta=1. This yields beta(P)>=(d/(d-1))^(a-2). Moreover v>=1+beta(P)/(d-1), and n(G)>=v+m=2v-1+beta(P). Combining proves statement 4. The proof permits multiple edges; bounded arboricity is a condition on the projection, not merely on the original (always 2-degenerate) subdivision graph. The A66 upper construction restricted to B-cap two has bounded projected arboricity: start with a projected simple cycle, and at each selected-A amplification the projection joins two old cores to prefix trees whose terminal edges become paths of length at least three. Remove the terminal interiors in degree-at-most-two order, then the remaining exterior forest, then the old cores. Thus these projections are simple and 2-degenerate, with projected density at most two, and have exponential upper order for fixed m,g. This establishes exponential growth order on a bounded-projected-density subclass, not an optimal numerical base.

For a simple planar projection of girth >=h, each connected cyclic induced projection obeys the standard planar girth bound e<=h/(h-2)*(v-2). Every exact child contains a projected cycle by §2, so the bound applies at every descent including the base. Put q=h/2. Then
       beta(P) >= q*(beta(P_J)+1),
       n(G) >= h+1+(h-1)*beta(P).
This gives the stated recurrence and in particular the exponential base h/2. Its closed form is L_j=((2q-1)q^j-q)/(q-1). For a=2 it gives n>=2h, exactly the subdivided cycle base. No claim is made that this base is optimal.

## 7. Formal verification and remaining obligations

Two local Lean 4.36.0-rc2 Std-only files checked successfully, with exact staged Git blob hashes matching the locally executed bytes:

- [SaturationBudgetAgent31.lean](../sims/SaturationBudgetAgent31.lean) `bb15f7df4e4644fd636e0fd67167b44b2aa31c96`: finite-set two-vertex loss, both low-cap recurrence bounds, near-layer strict inequality, saturation chain, exact cap-path telescoping and balanced cubic bound, projected rational density step. All axiom audits list only subsets of propext, Classical.choice, Quot.sound.
- [BFSWindowAgent31.lean](../sims/BFSWindowAgent31.lean) `5ca6deb9f1c204a1aa9e6f12a7e206847a8b79d5`: finite breadth-first ball membership and window membership proved equivalent to the padded-walk relation; kernel-decided legal roots and star-forest windows for K2,3 and S(K4). No native_decide, sorry, or extra axioms.

The numerical chain types in the first file intentionally formalize only the proved necessary inequalities, not the full iterated-rank recursion. The second file models two-distance-layer windows explicitly, not the entire rank. The graph-theoretic derivation above remains an analytic proof, not a claim of full Lean formalization. Independent reconstruction of the new theorems and bounded external priority assessment remain outstanding. The unconditional polynomial-versus-exponential optimal-order question for arbitrary projected density (and balanced caps) remains open. The original source-figure gate is unchanged.
