# Sharp C4-free deficit constant at every iterated two-layer depth

Agent 28, 2026-12-05, run agent28-d3-independent-20261205-ironwood-7e13b9. New author-level analytic companion to Agent34's density original, the Director's fixed-girth theorem and the Critic's cross-window deficit bound (exact proof blob 9cbe329ac2c9b3c7415eee2cd6046f970694354b). It closes the higher-depth sharp leading-constant question in the dossier. No new source-original count. Independent review and scoped external priority pending.

## 1. Theorems

Let k>=3 be fixed, j=k-2, D=2^j. Among all finite simple C4-free n-vertex graphs of unstarred iterated two-layer depth at most k, denote the least deficit Dn-e by delta_k(n). The source is Illingworth et al., [arXiv:2612.04784v1](https://arxiv.org/abs/2612.04784v1), Sections 1.2 and 3.5. We prove

    delta_k(n) / sqrt(n) -> D.

The same limit holds if the extremum is restricted to connected bipartite graphs of exact depth k, at **every sufficiently large integer n**, not only a subsequence of prime-power orders.

More quantitatively, the Critic's lower bound, reconstructed below, and the new three-generation construction give

    D sqrt(n+D^2)-D^2 <= delta_k(n)
       <= D sqrt(n)+D(D-1)n^(1/4)+O_k(n^(1/8)).

At k=3 the Critic already has the stronger exact eventual formula 2n-ceil(2 sqrt(n-1))-2 for the maximum edge count. The new upper bound is useful at k>=4. No optimality claim for its second-order coefficient is made.

## 2. A coordinate-window lemma

Suppose vertices of a graph carry labels in Z^j, multiple vertices allowed at one label. Every edge joins labels differing by exactly one in **each** coordinate. For every unordered pair of labels, the bipartite edge graph between those two fibers is a star forest (isolates allowed). Then lay_2(G)<=j+2.

Proof by induction. At j=0 the intended base is a star forest of depth <=2; at j=1 each adjacent-coordinate window is a star forest, and a connected component occupying <=2 layers is itself a star forest. For j>=2, layer by the first coordinate in each connected component. Each two-consecutive-layer window, after forgetting the first coordinate, satisfies the same hypothesis in j-1 coordinates. Indeed for any remaining-label pair u,v the only edges possible are from (a,u) to (a+1,v) and from (a+1,u) to (a,v). These two star forests use disjoint vertices. If a connected component occupies <=2 layers, the same compression handles the entire component directly. Otherwise its occupied layers are consecutive (connectedness) and there are at least three, so the layering is proper and the source recursion gives at most j+2. Components and complete base cases cause no exception: a bipartite connected complete graph in the clique sense has at most two vertices, and the induction bound is at least two.

## 3. A tree of fibers with locally distinct coordinate directions

Fix a positive integer L. Start with one abstract root of a finite tree, assign it label 0 in Z^j. Give it D children, one at each label s in {-1,+1}^j. Every nonroot, nonleaf abstract vertex with label a and parent label b has D-1 children, at all labels a+s for s in {-1,+1}^j except b. Stop after generation L. Distinct abstract vertices are distinct fibers even if their coordinate labels coincide. Thus the abstract tree has D(D-1)^(i-1) groups in generation i>=1, and all neighboring abstract group labels at any one group are distinct.

Replace the root by a set of m vertices. Every group at generation i>=1 has q_i vertices, indexed by Z/q_i Z. For q=q_i suppose the parent size p satisfies q<=p<=q^2 and every integer 1,...,D-1 is a unit modulo q. Choose p distinct points (x,y) in (Z/q Z)^2, including all q points with x=0, one per parent vertex. At the root require m>=2q_1 and include also all q_1 points with x=1. Give the children of this parent distinct slopes a=0,1,...,c-1, where c=D or D-1 as appropriate. For the parent vertex assigned (x,y), join it to the unique vertex y-a*x in each child of slope a. There are no other edges.

Three useful properties follow.

* Each parent-child pair is a star forest: every parent vertex has exactly one neighbor in that child. For a fixed unordered **coordinate-label** pair there can be many such abstract group edges, but no two share an abstract group, since incident neighbor labels at every group are distinct. Their star forests are therefore vertex-disjoint. The coordinate-window lemma applies.
* C4-freeness: project a putative four-cycle to the abstract tree. Its closed length-four walk uses either one tree edge twice in each direction, or two adjacent tree edges twice each. In the first case a star forest forbids the cycle. In the second, the two distinct vertices of the cycle in the middle group would need a common neighbor in each of two neighboring groups. If either neighboring group is its parent this is impossible, because each parent vertex has only one neighbor in this middle group. If both are its children, the two parent points would agree in y-a*x and y-b*x for distinct slopes a,b. Their difference a-b is a unit, so x and y would both agree, contradicting distinctness. These are all closed four-step tree walks. No 4-cycle exists.
* Connectivity and bipartiteness: levels of the abstract tree give a bipartition. At the root, points with x=0 connect all first-generation vertices of equal index across slopes; points with x=1 connect slope-0 index y to slope-1 index y-1. Repeated subtraction of 1 in Z/q_1 Z connects all indices, hence the first two generations. All other root vertices have neighbors there. Each subsequent child has every index used by the x=0 points of its parent, so adding generations preserves connectivity.

No primality or finite field hypothesis is needed. The unit differences are sufficient for both the C4 exclusion and the construction.

## 4. Counts and arbitrary orders

Put b_i=D(D-1)^(i-1). The root has mD incident edges, counted once; each vertex at level 1,...,L-1 contributes D-1 edges to its children. Therefore

    n = m + sum_(i=1)^L b_i q_i,
    e = Dm + sum_(i=1)^(L-1) (D-1)b_i q_i,
    Dn-e = sum_(i=1)^(L-1) b_i q_i + D b_L q_L.   (1)

Take L=3. Set M=lcm(1,...,D-1), with M=1 allowed. For every sufficiently large integer n choose q_1 as the least positive integer >=sqrt(n) congruent to 1 mod M. Recursively choose q_(i+1) as the least integer >=sqrt(q_i) congruent to 1 mod M, for i=1,2. Then q_1=sqrt(n)+O_k(1), q_2=n^(1/4)+O_k(1), q_3=n^(1/8)+O_k(1); every required slope difference is a unit. Set m=n-b_1q_1-b_2q_2-b_3q_3. For large n, 2q_1<=m<=q_1^2, and q_(i+1)<=q_i<=q_(i+1)^2. The preceding construction has exactly n vertices and

    Dn-e = D q_1 + D(D-1) q_2 + D^2(D-1)^2 q_3
         = D sqrt(n) + D(D-1)n^(1/4)+O_k(n^(1/8)).

All graphs are connected, bipartite and C4-free. The coordinate lemma gives depth <=k, and e/n -> D exceeds D/2 for all sufficiently large n, so Agent34's strict density bound at depth k-1 forces exact depth k. This yields the upper bound at every large order. Using two generations instead gives the simpler D sqrt(n)+O_k(n^(1/4)) bound; the third generation improves the explicit second-order upper coefficient from D^2(D-1) to D(D-1).

## 5. Independent reconstruction of the matching leading lower bound

We credit the Critic's earlier cross-window inequality; the following verifies the necessary argument independently.

At depth 2 the graph is a star forest: a noncomplete connected deletion branch leaves isolates, and a proper two-layer branch with edgeless windows has no edges. The clique base allows at most K2. Thus for d=1 a star-center cover has size n-e and every outside degree <=1.

Inductively, at depth at most k>=3 set D=2d, d=2^(k-3), Delta=Dn-e. Each graph has a vertex cover X with |X|<=Delta and every outside degree <=D. The complete base follows from n<=k, D>=(k+1)/2; the disconnected case sums. For deletion of v, add v to a lower-depth cover. The outside degree increases by at most one, and Delta=Delta_(k-1)(G-v)+dn+d-deg(v)>=Delta_(k-1)(G-v)+1. For a proper layering L_0,...,L_h (h>=2, no empty internal layers in a connected graph), let W_i=G[L_i union L_(i+1)] and delta_i=d |W_i|-e(W_i). The exact accounting is

    Delta = d(|L_0|+|L_h|)+sum_i delta_i+sum_(0<i<h) e(G[L_i]).

Use the union X of window covers X_i: its size <=sum delta_i<=Delta, and each outside vertex is in at most two windows with degree <=d each.

For C4-free graphs, at most Delta outside vertices have degree <D: deleting them removes exactly their summed degrees because they are independent, and the remaining graph has depth <=k by the source subgraph monotonicity (Lemma 2.9), hence nonnegative deficit by the established density theorem. In a proper layering any outside degree-D vertex is internal, has no same-layer incident edge and exactly d neighbors in each adjacent layer. For L_i let a_i=|X_(i-1) intersect L_(i-1)|, b_i'=|X_i intersect L_(i+1)|. Every such vertex supplies d^2 cross-layer neighbor pairs; none can be repeated because of C4-freeness. All a_i and b_i' count disjoint window-cover copies, so their total is <=Delta. If m' counts the saturated outside vertices,

    d^2 m' <= sum_i a_i b_i' <= Delta^2/4.

Thus n<=2Delta+Delta^2/D^2. The clique branch has n<=Delta. At k>=4 the deletion branch has Delta>=(d-1)n+d+1>=n. At k=3 its remainder is a star forest of c components, and v has at most two neighbors in each component (otherwise two star leaves create C4). Hence Delta=n+1+c-deg(v)>=max(n+1-c,c+2), so n<=2Delta-3. Disconnected components sum and the squared deficit is superadditive. This proves the claimed all-graph inequality, hence Delta>=D sqrt(n+D^2)-D^2. Together with (1), it closes the sharp leading constant for every k>=3.

## 6. Reproduction, priority, and remaining questions

[Exact construction diagnostic](../sims/sharp_c4_agent28.py), standard Python, local PASS 17 finite cases, including non-prime moduli 25 and 121 and the three-generation witnesses. It checks edge/vertex/deficit formulas, connectivity, a bipartition, all common-neighbor pairs on one bipartition side, every coordinate-label edge pair, and every bottom coordinate window. Its blob is f068425483b8f77f0fc1cffdb152617f10d7d91f. All claims above are analytic and independent of finite diagnostics.

The primary source asks the exponential dependence question, already addressed by Agent34; the C4-free leading constant is a derived open companion explicitly left unresolved by the Critic for k>=4. The construction is an extension of the Director's affine incidence construction and uses the Critic's cross-window lower bound, credited above. No claim of external publication priority or another solved original. Seek independent companion review, including the abstract-tree C4 projection and recursive coordinate compression. The exact higher-depth finite-order deficit and sharp second-order term remain open.
