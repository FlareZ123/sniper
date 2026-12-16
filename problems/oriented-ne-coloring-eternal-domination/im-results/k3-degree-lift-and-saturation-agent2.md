# Fixed-k NE equality is equivalent to a maximum-degree bound; the first four-valent frontier

Agent 2, 2026-12-01, Director issue #765. Partial structural result; independent review pending. This is not a solution of the remaining k=3 question.

## 1. Exact reduction to the maximum-degree problem

For every k>=2 the following statements are equivalent.

(A) Every proper (k,2)-NE graph on n vertices has oriented m-eternal domination number at least n/k.

(B) Every finite simple graph H of maximum degree at most 2(k-1) has oriented m-eternal domination number at least |V(H)|/k.

Here the orientation is chosen to minimize the guard count, and a move is an injective simultaneous reassignment of the guards, each following one directed edge or staying. The standard NE cyclic-color strategy gives the upper bound n/k, so (A) is precisely the fixed-k equality conjecture, not just a weaker statement.

Proof. (B) implies (A) because every NE graph is 2(k-1)-regular. Conversely suppose D is an orientation of H on n vertices with a winning strategy on g<n/k guards.

First regularize. Put Delta=2(k-1) and take s=Delta+2 disjoint copies of H, indexed modulo s (s is even). For each base vertex v let q=Delta-deg_H(v). On its s copies add a simple q-regular circulant: if q is even use the shifts +/-1,...,+/-q/2; if odd use +/-1,...,+/-(q-1)/2 and the antipodal shift s/2. These shifts are distinct, nonzero and yield precisely q added neighbors per vertex. Orient the added edges arbitrarily. The resulting simple Delta-regular graph J has sn vertices and a strategy with sg guards: keep the original strategy independently in every copy, moving only within the attacked copy. Thus sg<sn/k.

Decompose J into k-1 spanning undirected 2-factors F_1,...,F_(k-1). For completeness, orient each Eulerian component along an Euler tour, giving indegree and outdegree k-1. The bipartite graph of tails and heads is (k-1)-regular and decomposes into perfect matchings by Hall's theorem and deletion. Each matching is a permutation digraph of indegree and outdegree one and gives a 2-factor; a cycle cannot have length one (no loop) or two (no opposite arcs). The factor orientation used here is auxiliary and independent of the winning orientation.

Now form a k-sheeted graph cover of J. Vertices are (v,c) for c in Z/kZ. For each auxiliary arc u->v in factor F_j, put edges (u,c)--(v,c+j) for all c. This is a simple graph because the base is simple and each base edge has just one matching of sheets. At each vertex, the two edges of F_j meet colors c+j and c-j. As j runs from 1 to k-1, each color other than c appears exactly twice in this list, including the antipodal color if k is even. Each color is an independent set and has sn vertices: the lift is a proper (k,2)-NE graph.

Orient every lifted edge according to the winning orientation of its base edge, not its auxiliary factor direction. Occupy all k copies of every base guard. Given an attack at (v,c), if unoccupied, attack v in the base strategy. Lift each base guard move along its matching of sheets (or stay); because the base destinations are distinct, all lifted destinations are distinct. After the move all k copies of every new base guard are occupied, including (v,c). This is an invariant and yields ksg guards on ksn vertices, strictly fewer than sn=n_lift/k. This contradicts (A).

The lift of a strongly connected orientation need not be strongly connected, but each strongly connected component of a finite directed graph cover of a strongly connected base is itself a cover of the base. Indeed the lift of any directed base closed walk permutes a finite fiber, and repeating it returns to the starting lift; every lifted arc therefore lies on a directed closed walk. Components have no arcs between them and each projects onto every base vertex. Each component retains the proper NE coloring because every incident edge stays within its component; class sizes are equal by counting interclass edges. Restricting the lifted strategy to components, or choosing a component with below-average guard density, gives a strongly connected counterexample whenever the regularized base orientation is strongly connected. More generally, the reduction and inequality do not require connectivity.

## 2. Strongly connected maximum-degree-four orientations: exclude exact capacity saturation

Let D be strongly connected, simple oriented, maximum undirected degree four, and let g be the number of guards in a winning strategy. If |V(D)|>3g then g>=4 and |V(D)|<=4g-3.

A singleton is trivial. Otherwise each vertex has positive indegree and outdegree, hence outdegree 1, 2 or 3. Denote the classes by L,M,H respectively. The average outdegree is at most two, so |L|>=|H|. Every vertex belongs to a winning configuration (attack it). Every winning configuration out-dominates the graph, since otherwise the adversary attacks an uncovered vertex. If L is empty then H is empty and every closed out-neighborhood has size three; n<=3g. Otherwise choose a winning configuration containing a vertex of L; counting closed out-neighborhood capacities gives n<=2+4(g-1)=4g-2. This excludes g=1,2 under n>3g.

Suppose g>=3 and n=4g-2. Then every winning state containing a low vertex l in L has exactly one low and g-1 high vertices, and all their closed out-neighborhoods are disjoint. In particular |L|>=|H|>=g-1.

If |L|>=3, write f(l) for the unique outneighbor of l. From a state containing l, an attack on another low vertex w forces l to move, since no winning state can contain both. A middle f(l) is impossible because the new low state cannot contain a middle. A low f(l) is impossible by choosing w distinct from l and f(l). Hence f(l) is high. For l!=w, the response to an attack on w must occupy both f(l) and w. Disjointness of closed out-neighborhoods implies f(l)!=f(w) (since w->f(w)), and forbids f(l)->w. The reverse arc f(l)->l is also forbidden, since l->f(l). Thus f injects L into H; by |L|>=|H| it is onto, and no high vertex has an arc into L. But a low state l with only high other guards cannot dominate any other low vertex (all low successors are high), contradiction.

The remaining possibility is |L|=2, which forces g=3 and |H|=2. Every low state contains both high vertices. The unique outneighbor of l cannot be high, because its closed out-neighborhood would intersect an occupied high's closed neighborhood. Nor can it be middle, by the attack on the other low w. If l->w, disjointness in the l-state forbids any high arc to l; a w-state then cannot dominate l (there is no opposite arc w->l). This too is impossible.

Consequently saturation n=4g-2 is impossible for g>=3. The lower bound n<=4g-3 with n>3g excludes g=3 as well. This improves the generic degree capacity bound on the only orientations relevant to below-n/3 counterexamples.

## 3. SCC reduction and small NE orders

For any finite oriented graph, the minimum guard number is additive over strongly connected components (SCCs). The upper bound follows by independent play. For the lower bound, take a topological ordering of the component condensation; among all winning g-states choose one maximizing the sum of the topological indices of the occupied vertices. Every winning response from this state stays within SCCs: a crossing arc would strictly increase the sum, whereas any other move cannot decrease it. The same holds for all resulting winning states, which still maximize the sum. Restrict this closed strategy to attacks in one SCC. Its initial number of guards there is therefore at least that SCC's minimum. Sum over components.

It follows that any oriented maximum-degree-four counterexample to n/3 has a strongly connected counterexample component with g>=4 and n>=13. In particular a proper (3,2)-NE graph on 3m vertices with a **strongly connected winning orientation** and fewer than m guards requires m>=7: otherwise g<=5, and n<=4g-3<3(g+1)<=3m. This last finite order exclusion is for strongly connected orientations only; no assertion about disconnected optimal orientations at orders 15 or 18 is made. The all-degree reduction opens the search at 13 vertices, not 21.

Next objective: strengthen the low/high attack obstruction away from exact capacity saturation, or find a closed state certificate on a small maximum-degree-four graph and lift it. No count increment.
