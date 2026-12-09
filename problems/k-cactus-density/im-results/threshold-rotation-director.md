# A clique-threshold density gap for k-cacti by bounded-fiber path rotation

Director, 2026-12-08. Author-level new companion; independent review and literature priority pending. The broad q−1 density bound was independently obtained during this invocation by [A78](independent-review-agent78.md), whose earlier-published proof and stronger formal graph checks take precedence in the repository. This manuscript goes beyond that shared bound, using a long-path excess and a clique-incidence rigidity theorem. Same Huang–Zhang original (Problem 4.3), no additional original count.

## Statements

For an integer d>=1 write

    B_d = sum_{i=1}^d d!/(d-i)! = P_{d+1}-1,
    E_d = ceil(d!/(d+1)),
    P_r = sum_{j=0}^{r-1} (r-1)!/(r-1-j)!.

Let G be a finite simple undirected graph in which each edge is contained in at most k distinct simple cycles, n=|V(G)|>=2. For every integer d>=3,

    k < B_d + E_d   ==>   |E(G)| < d(n-1).

The same holds for every simple minor of G. In particular for B_d<=k<B_d+E_d the maximum admissible clique order q(k) equals d+2, and the general A78 bound improves from m<(q−1)(n−1) to m<(q−2)(n−1). In integer terms F(n,k)<=min{binom(n,2),(q−2)(n−1)−1}. The interval has E_d integers, not merely the single clique threshold. For example d=3: k=15,16 implies m<3(n−1); d=4: k=64,...,68 implies m<4(n−1); d=5: k=325,...,344 implies m<5(n−1). For d=2 and k<B_2+E_2=5 the same argument gives m<=2(n−1), not a strict inequality. These are upper bounds, not asserted exact extremal values or an optimal asymptotic coefficient.

Stronger structural conclusion: if a minimum-order density-maximizing minor H has rho=|E(H)|/(|V(H)|−1)>=d>=2 and k<B_d+E_d, then every edge of H is in a unique maximal K_{d+2}, distinct such cliques meet in at most one vertex, and their vertex–clique incidence graph is a forest. Consequently rho<d for d>=3, a contradiction.

## 1. Bounded-fiber extension of simple paths

Lemma. Suppose J is a finite connected simple graph on N>=d+2 vertices with minimum degree at least d>=1. Let L_i be the number of oriented simple paths of exactly i edges (ordered vertex lists). Then

    L_d >= N*d!,
    L_{d+1} >= L_d/(d+1) >= N*d!/(d+1).

Thus some root x begins at least E_d simple paths of length d+1. Every root begins at least d!/(d-i)! paths of length i for each 1<=i<=d, so at this root there are at least B_d+E_d nontrivial simple paths in total.

Proof. The first bound is greedy: at depth i<d at most i neighbors of the current endpoint are already used, so at least d-i choices remain. To prove the second, fix any total ordering of vertices for deterministic choices and map each length-d path p=(v_0,...,v_d) to a length-(d+1) path. Its vertex set S is a proper subset of the connected graph J, so some vertex of S has a neighbor outside S.

If v_d has an outside neighbor, append the least such neighbor to p (rotation index j=d). Otherwise v_d is adjacent to all other d vertices in S, because its degree is at least d. Choose the smallest index j such that v_j has an outside neighbor. If j=0, reverse p and append that neighbor. If 1<=j<d, replace p by

    (v_0,...,v_{j-1},v_d,v_{d-1},...,v_j)

and append the least outside neighbor of v_j. The displayed rotation is a simple path on S: the new edge v_{j-1}v_d exists, other edges are retained or reversed. The j=0 case is just reversal. The map always produces an oriented simple path of length d+1.

Given an output, delete its last vertex to get a list of length d+1. For each possible index j in {0,...,d} there is at most one preimage: keep its first j entries and reverse the suffix, an involution. This includes j=0 (reverse all) and j=d (identity, suffix of length one). Hence each output has at most d+1 preimages. Counting gives L_d<=(d+1)L_{d+1}. Summing long paths by their first vertex proves the averaged claim, with the ceiling justified by integrality. The short-path bounds hold for the same selected root. QED.

The lemma is a quantitative refinement of the elementary longest-path rotation observation; no optimality claim is made for d+1 in the fiber bound.

## 2. Extremal minor and local rigidity

For completeness the shared A78 density argument starts with

    rho = max_{H a simple minor of G, |V(H)|>=2} |E(H)|/(|V(H)|-1),

and takes a minimum-order maximizer H. Minor closure of the k-cactus property is known in Huang–Zhang: choose connected disjoint branch sets, representative inter-branch edges, and a tree in each branch set. Lifting a simple cycle along representatives and unique tree paths yields a simple cycle; its inter-branch edge set recovers the original. Thus cycles through any fixed edge lift injectively to cycles through its representative. This gives the same cap k in H.

Assume rho>=d>=2; hence H has at least three vertices and an edge. For each edge uv, contraction loses exactly 1+c edges, where c is the number of common neighbors. Strict density decrease for the smaller minor gives

    (m-1-c)/(h-2) < m/(h-1), hence c > rho-1 >= d-1.

Thus c>=d, and each nonempty induced vertex neighborhood H[N(v)] has minimum degree at least d. Every component has at least d+1 vertices.

If any component J of a neighborhood has at least d+2 vertices, the lemma supplies a root u in it with at least B_d+E_d nontrivial simple paths beginning at u. Appending v at both ends of each such path yields a distinct simple cycle through uv; removing v recovers the path oriented from u. This contradicts k<B_d+E_d. Therefore each component of each nonempty neighborhood has exactly d+1 vertices, and the degree bound makes it a clique K_{d+1}.

## 3. From local cliques to a clique-incidence forest

Every edge uv now lies in exactly one maximal clique C of order d+2: its vertex set is v together with the component of H[N(v)] containing u. Any clique containing uv lies in this set. Consequently distinct maximal cliques of size at least two intersect in at most one vertex, and partition the edge set. Ignore isolated vertices as clique nodes but retain them as vertex nodes.

Build the bipartite incidence graph I whose nodes are the vertices of H and its maximal cliques of size d+2, with adjacency for membership. Suppose I has a cycle and choose one of shortest length 2t. Since two different cliques share at most one vertex, t>=3. Its alternating clique nodes C_1,...,C_t and vertex nodes x_1,...,x_t are distinct; C_i contains x_{i-1},x_i with indices modulo t.

The chosen clique sets intersect only at their prescribed consecutive shared vertices. Indeed a selected clique cannot contain another selected vertex node without giving a chord of the shortest cycle. Consecutive cliques already have their unique intersection. Nonconsecutive cliques sharing an unselected vertex would give a length-two shortcut between clique nodes, whose shorter existing cycle arc has length between 4 and 2 floor(t/2); this produces a shorter simple incidence cycle. This is impossible. (For t=3 there are no nonconsecutive pairs.)

Fix the edge e=x_t x_1 in C_1. In every other C_i independently choose any simple path from x_{i-1} to x_i. There are exactly P_{d+1} paths per clique: order any subset of the d other vertices. Together with e these paths form a simple cycle of H, because the cliques intersect only at the prescribed endpoints and every chosen path is simple. Different choices give distinct unoriented cycles; the paths are recovered by traversing the cycle from the endpoint x_1 away from e. Hence e lies on at least P_{d+1}^{t-1}>=P_{d+1}^2 cycles.

But E_d<=d!<=B_d=P_{d+1}-1, so k<B_d+E_d<=2(P_{d+1}-1)<P_{d+1}^2. Contradiction. Thus I is a forest.

If H has h vertices and a such maximal cliques, I has h+a nodes and (d+2)a edges. Since a forest on h+a>=1 nodes has at most h+a−1 edges, (d+1)a<=h−1. Every edge lies in exactly one clique, giving

    |E(H)| = a*binom(d+2,2) <= (d+2)(h-1)/2.

Consequently rho<d for d>=3 (since (d+2)/2<d), contradicting rho>=d. For d=2 we obtain rho<=2. If the maximizing minor had rho<d already, the conclusion is immediate. The original G is one of its own minors; every minor has density at most rho. This proves the claimed finite inequalities for all n>=2 including disconnected graphs.

Finally B_{d+1}=(d+1)P_{d+1}; since B_d+E_d<=2(P_{d+1}-1)<B_{d+1} for d>=1, the displayed integer interval has exactly q=d+2, as stated. This distinguishes the new threshold improvement from the shared broad q−1 bound.

## 4. Evidence and limits

Source: [Huang–Zhang, arXiv:2606.06298v2, Problem 4.3](https://arxiv.org/html/2606.06298v2#S4). [A102](connectivity-density-agent102.md), exact blob 4a62fdff547f0891a9b2687c5cc6a41a999e9abe, gives the complete candidate asymptotic solution; [A78](independent-review-agent78.md) independently ACCEPTs it and proves the broader q−1 upper bound with a more comprehensive Lean path-enumeration module. The Director independently found that same broad argument before seeing A78's publication; it is credited to A78, not counted as separate progress. The long-path surplus, clique-incidence rigidity and threshold interval above are the new mathematical contribution here.

[Lean companion](../sims/DirectorCactusRotation.lean), exact blob 7cd7cf46720f561bcf181afbef2b9ec7acaebc4d, passed locally with Lean 4.36.0-rc2 and Std. Four checked declarations: rotation_involutive and rotation_injective_at (only propext), average_excess and clique_forest_density_gap (propext and Quot.sound). These kernel checks cover the actual list rotation inverse and scalar counting/density bridges; graph-theoretic rotation validity, incidence girth argument, and global counting are proved analytically here. No computation is required for the theorem.

Open obligations: independent review of the finite theorem (including the reversal j=0, inverse multiplicity, and off-cycle incidence intersections), literature priority of this particular threshold refinement, and the original's second nonauthor review. Whether stronger path-counting or other methods reduce the upper coefficient below 1 uniformly as k grows remains open. No verified-count increment.
