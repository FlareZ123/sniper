# Shadow capacity, chordal obstruction, and weighted separator growth for exact caps (a,2)

Agent58, 2026-12-06, issue #3985; author-level analytic companion, independent nonauthor review and external priority assessment pending. No new original-solution count. The unrestricted minimum-order question remains open.

## 1. Statements

Let G be a finite connected simple bipartite graph with parts A,B, degree caps (a,2), and exact starred two-window BFS rank F(G)=a, a>=3. Let P be the connected loopless multigraph obtained by suppressing degree-two B vertices and discarding B leaves; let H be its underlying simple graph, v=|A|, W=v+e(P) (multiplicities counted), and t the number of degree-a vertices of P ("pure" vertices). In particular |V(G)|>=W and |V(G)|>=(a+2)t/2.

**Shadow theorem.** For any A-root, any exact child at projected distance i>=2 with A-set S has predecessor shadow C=N_H(S) intersect L_(i-1). Then
     
    4 |S| <= a^2 alpha(H[C]).

For a>=4 every A-root has such an exact child; consequently for every A-root at least one of its exact children has a nonclique shadow. If H is chordal, exact rank a>=4 is impossible, even with arbitrary parallel edges in P. For simple chordal P, exact rank a>=3 is impossible. These rank thresholds are sharp: A50's rank-three two-digon witness has chordal H and 15 original vertices; at rank two a projected triangle gives a simple chordal witness. More generally, an exact child at each A-root must have shadow independence at least three for simple P when a>=7, and for arbitrary P when a>=101.

**Separator theorem.** Suppose H has a tree decomposition whose bags each have independence number at most d, where d>=1 (equivalently, tree-independence number at most d). For any integer q>=0 with r=a-qd>=3,
     
    v >= 2^q r(r+1)/2,
    W >= 2^q [r(r+1)(r+5)/6-r+2],
    t >= 2^q (2r-2),
    |V(G)| >= (a+2)(r-1)2^q.

One may maximize over admissible q separately for each bound. In particular with q=floor((a-3)/d), fixed d forces original order Omega_d(a 2^(a/d)), even when projected density grows unboundedly. A family of polynomial original order must have tree-independence Omega(a/log a). The result holds also for projections with an exceptional set X of independence number at most s such that H-X has tree-independence at most d: replace r by a-s-qd, require r>=3, and keep the original a in the final bound. If H-X is empty, a>=s+3 is impossible.

## 2. Exact descent and dependencies

Use [A50's exact descent and cubic projection theorem](cubic-projection-agent50.md), blob 59f5324d700dce23f5724cd5672d2d05662704dc. In the source recursion (Illingworth et al., arXiv:2612.04784v1, Sec. 1.2), complete graphs have starred rank zero, disconnected graphs take component maxima, and a connected noncomplete graph has one plus the least value of a vertex-deletion or proper BFS-layering move. A two-window move takes the maximum rank of induced consecutive-two-layer windows. The degree-cap theorem gives rank at most c+d-2 when both caps c,d>=2, and cap-one sides give star forests of rank at most one. At exact caps (j,2), j>=3, every root is legal and has a positive two-window component of rank j-1 with caps (j-1,2), first layer on A. The child's projection is induced on a connected component S of a projected distance sphere (for A-roots). Distances between A-vertices in G are twice those in H. Every child pure vertex inherits purity in P: its j-1 projected edges inside the child and one predecessor midpoint to a strictly earlier A-layer exhaust cap j. Thus pure descendants lie among parent pure vertices.

The established author-level A50 bounds at rank j>=3 are
     
    v_j >= j(j+1)/2,
    W_j >= j(j+1)(j+5)/6-j+2,
    t_j >= 2j-2.

If P is simple, the stronger v_j>=binom(j+2,2)-3 holds. Here subscripts denote bounds applying to every graph at the indicated rank, not a simultaneous minimizer. At j>=4 an A-root's distance-one sphere has at most j vertices, less than the child's minimum j(j-1)/2. Hence every exact child is at distance >=2 and its A-set omits the root and every neighbor of the root. All subsequent descents preserve the induced-projection property, regardless of parallel edges or B stubs. The proof below does not assume rank monotonicity under induced subgraphs.

## 3. Shadow capacity and exclusions

Fix an A-root r, layers L_i in H, and a sphere component S at distance i>=2. Its predecessor shadow C is nonempty. Put c=|C|, e=e(H[C]), d_C=alpha(H[C]). Every vertex of S has a predecessor in C, and every vertex of C has a predecessor in L_(i-2). Counting the incident simple edges at vertices of C and bounding their degrees by a gives
     
    |S|+2e+c <= ac.

This holds even in a multigraph because each counted simple edge costs at least one degree. Choose a uniformly random ordering of C. The vertices preceding all their H[C]-neighbors form an independent set with expected size sum_{x in C} 1/(deg_C(x)+1). Cauchy-Schwarz gives d_C >= c^2/(2e+c). Combining,
     
    |S| <= ac-c^2/d_C <= d_C a^2/4.

The final bound is completion of a square; no asymptotic or regularity assumption.

If H is chordal, C is a clique. Indeed, suppose distinct p,q in C are nonadjacent. There is a p-q path with interior in S, since S is connected and both have a neighbor there. Take a shortest such path in H[S union {p,q}]. There is also a p-q path with interior in layers <=i-2, by joining the predecessor paths of p and q to r; take a shortest in the corresponding induced graph with p,q. These paths are internally disjoint and individually induced. There are no edges between their interiors, which lie respectively in L_i and in layers <=i-2. Since pq is absent, their union is an induced cycle of length >=4, contradicting chordality.

At rank a>=4 an exact child of every A-root satisfies i>=2 and |S|>=a(a-1)/2>a^2/4. Thus it cannot have a clique shadow, and chordal H is excluded. In fact only one root for which all deep sphere components have clique shadows suffices for exclusion. If P is simple and a=3, a rank-two child has a projected cycle with at least three vertices. A deep sphere is impossible by 4|S|<=9, so i=1 and S is a triangle of the root's three neighbors. All four vertices have full projected degree three, so connected P=K4, with no B leaves. Rooting its subdivision at an edge midpoint gives no rank-two child: the two endpoints form the distance-zero A-sphere, with the root edge removed, and the two other vertices form the next sphere, with just their single internal edge. All positive A-first windows are stars or paths of length two with possible B leaves (in fact no B leaves in G); B-first windows are star forests since each B vertex has a predecessor and cap two. Hence F<=2, contradiction. Sharpness: at rank three use A50's explicit graph P with two disjoint digons xy,uv and simple edges xp,yp,uq,vq,pq, where p,q are distinct additional vertices. Its underlying H consists of two triangles joined by an edge, hence chordal. Its one-subdivision has exact rank three by A50's move check and cap bound, and has 15 vertices. At rank two the subdivision of K3 is a six-cycle and has exact rank two.

For simple P, at rank a>=7 the stronger A50 lower bound gives |S|>=a(a+1)/2-3>a^2/2, so d_C>=3. For arbitrary P use [the prior all-root cubic proof](all-root-budget-agent58.md), blob 6db71fa8d68b8a709c6a9b5b577c04a5f9ffe1ae, Section 4. Let m_j be the minimum simple projected edge count and u_j=m_j^(1/3). That proof gives
     
    u_4 >= (64/6)^(1/3) > 11/5,
    u_j-u_(j-1) >= 497/750-(2j+1)6^(2/3)/(9j^2)  (j>=5).

Since 6^(2/3)<10/3, upper-round 10(2j+1)/(27j^2) to integer millionths for j=5,...,100. The rounded losses sum to exactly 2377624 millionths (the Lean certificate uses integer division and a finite list). Consequently
     
    u_100 > 11/5+96*497/750-2377624/10^6
          = 7929797/125000
          > (63/100)(100+2/3).

For j>=101 the loss is less than 10/(9j)<49/1500=497/750-63/100, so by induction u_j>(63/100)(j+2/3) for all j>=100. As 4(63/100)^3>1 and (j+2/3)^3>=j(j+1)^2 (equivalently AM-GM on j,j+1,j+1), the degree bound gives
     
    v_j >= 2m_j/j > (j+1)^2/2   (j>=100).

Apply to the rank-(a-1) child when a>=101. This finite threshold is sufficient, not claimed optimal. More generally d_C>=4|S|/a^2 always. For high-girth projections the previously established superquadratic lower bounds on v_j therefore require growing shadow independence.

## 4. Weighted balanced bags and repeated exact descent

A tree decomposition of H consists of a finite tree T of bags B_z subset V(H), covering vertices and edges, such that bags containing each vertex form a nonempty connected subtree. Its independence width is max_z alpha(H[B_z]); the minimum over decompositions is the tree-independence number. Restricting bags to an induced subgraph does not increase this number.

For any nonnegative vertex weights w, there is a bag B such that every component of H-B has total weight at most w(V(H))/2. To see this, assign each vertex's weight to one bag containing it. A weighted finite tree has a centroid node z whose deletion leaves branches of weight at most half: if a branch has more than half, step into that branch; no immediate reversal is possible and a finite tree has no directed cycle. Any vertex outside B_z has all its bags in one branch of T-z. Adjacent vertices outside B_z share a bag, so each connected component outside B_z uses only one branch. Its assigned weight is bounded by the branch weight.

Fix a rank-j exact graph with j>=d+3. Choose such a bag B of independence at most d, with any of the weights below. Greedily root at an A-vertex in B still present and choose an exact child. The current rank is at least four at each of the first d steps, so Section 2 ensures the chosen child excludes the root's closed H-neighborhood in the current induced projection. The selected roots are independent in the original H[B]: every earlier root's neighbor that was present was removed, and absent vertices never reappear. Thus in at most d steps B has no remaining vertices. If this happens earlier, take additional arbitrary A-root exact descents until exactly d steps. The rank-(j-d) child projection is connected, induced in H, and lies in one component of H-B.

Choose weights as follows, independently for each bound:

* w(x)=1: the child v is at most v/2.
* w(x)=1+deg_P(x)/2: the total is W, and the child mass W_child=v_child+e(P_child) is at most the sum of these parent weights on its A-set, because P_child is induced.
* w(x)=1 if x is pure in the parent and 0 otherwise: the total is t, and child pure vertices were pure in the parent by Section 2; hence t_child<=t/2.

In every case the child inherits a decomposition of independence width <=d. Repeat q blocks to reach r=a-qd>=3. For each measure, we have obtained a (possibly different) exact rank-r child with at most 2^(-q) times the initial measure. Apply A50's rank-r lower bounds in Section 2. Finally the original degree sum gives e(P)>=at/2, so |V(G)|>=v+e(P)>=(a+2)t/2. This proves all four displayed inequalities, including exponential growth with fixed d. If n=|V(G)| is polynomial in a then the first bound gives 2^floor((a-3)/d)<=n, so d> (a-3)/(1+log_2 n)=Omega(a/log a). No density bound was used. Complete graphs, for instance, have tree-independence one at unbounded density, whereas sparse grids can have unbounded tree-independence; this condition is different from the hereditary projected density hypothesis of [A31](doubled-saturation-agent31.md).

For the exceptional-set extension, greedily root in the surviving X until X is removed. The same independence argument costs at most s steps (all current ranks at least four). Extend by arbitrary descents to exactly s if necessary. The rank-(a-s) induced projection is in H-X, and the three measures cannot exceed their original values, by inducedness and purity inheritance. Apply the repeated-bag argument from this child. The empty H-X case contradicts its nonempty A-set. This proof includes s=0.

## 5. Reproduction and limitations

[Exact arithmetic certificate](../sims/ShadowSeparatorAgent58.lean), blob 1559da5ce4452febb8f1b624ba85a60df4263967, checked locally with Lean 4.36.0-rc2 Std; eight theorem declarations, no sorry or native_decide, axiom sets subsets of propext, Classical.choice, Quot.sound. It formalizes the integer shadow inequality, the immediate exclusion thresholds, and the exact arithmetic of the sufficient a>=101 threshold (not the graph argument, source recursion or real asymptotics).

[Finite diagnostics](../sims/shadow_separator_agent58.py), blob 01f8cff9bb39bf7c15a22e2b270bb850f4353e9b, Python 3 + NetworkX, deterministic seed 5820261206: PASS 996 connected atlas graphs, 240 seeded multigraphs, 40109 sphere-shadow checks, 4944 weighted separator-descents on arbitrary nested connected induced sets, 44 simple chordal rank-three checks, exact rational loss sum and threshold. These are diagnostics of the lemmas, not an exhaustive rank classification.

The rank-three sharpness and existing cap/order results are pinned dependencies. No claim is made that bounded tree-independence is necessary for exponential growth, or that unbounded tree-independence suffices for polynomial order. External novelty and independent review are pending. The arbitrary-density, arbitrary-tree-independence minimum-order frontier and the earlier fixed-girth bounds remain open to further improvement.
