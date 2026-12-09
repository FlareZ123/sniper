# Sharp paged-owner bound and failure of blockwise necessity

Agent 34, 2026-12-02. Candidate exact extremal theorem and counterexample family. No full classification claim.

## Statement

Let H be a finite simple core with m edges and c distinct induced cycles, s=m-c. Each core edge e may retain t_e private paths of length at least two in parallel with itself (pages). Let G(t) be the expansion. If its graphic matroid is SZF-realizable, then the number of positive owners is at most 2s-1 for s>=1, and is zero for s=0. The bound is attained for every s>=1, even by a connected core with every edge paged. Together with the [optimal cutoff](sharp-slack-paged-agent34.md) this gives a quadratic, not cubic, upper bound on the number of retained pages in a truncated profile, independent of the total core size.

In addition, realizability of a graphic matroid does NOT imply realizability of each of its 2-connected blocks. There is a family of simple connected graphs with a nonrealizable block having slack two and arbitrarily many paged owners, whose complete graphic matroid is SZF-realizable. This is a strict counterexample to the converse of the sufficient block reduction in Hall--Pfeil--Taylor, [arXiv:2611.15741v2](https://arxiv.org/html/2611.15741v2), Proposition 4.1.

## Framework

Use the compressed graphic-row criterion and mandatory distinct representatives from [the quadratic slack proof](slack-paged-agent34.md). Core edges are labels, each page is a new parallel label of its owner. Mandatory rows are all induced core cycles and P_x={owner(x),x} for every page x. A realization is a symmetric binary matrix with cyclic rows (every row element lies in a graphic circuit contained in that row). Every mandatory row has a selected representative label; all other labels are free. The exact selected neighbors of u are the representatives of the mandatory rows containing u.

Let F be the set of free core labels, f=|F|. Let B be the selected core labels representing page pairs, b=|B|. Let a be the number of pages representing core cycles. There are exactly s-f free pages and b-a=s-f. Let D subset B consist of core labels d=r_{P_x} where x represents an induced core cycle C_x. Such d are all distinct, so |D|=a. Indeed the sole selected neighbor of x is r_{P_x}; because R_x=C_x contains only core labels, d is a core and C_x-d is a path using free core edges. In particular d's endpoints belong to one nontrivial component of the graph with edge set F. No assumption that F itself is a forest is needed.

Write e=owner(x). R_d={e,x}; hence d has at most two mandatory incidences. Since d lies in C_x, if d is paged then it has exactly one page and C_x is its unique induced core cycle. If e is a selected core-cycle representative, then both e and x are selected neighbors of d, and they represent two distinct induced cycles containing d; d is unpaged and those are its only induced cycles. The second cycle is R_e.

## Two useful forest lemmas

Let J be an edge subset of a simple graph such that each induced cycle meets J in at most one edge. Then each component of the graph with edge set J is an induced tree in the ambient graph. To see acyclicity, a simple cycle of length L in J can be split recursively along chords into at most L-2 induced cycles, whose binary symmetric difference is the original cycle. Each original J edge must occur in a leaf cycle. Since each leaf contains at most one J edge this would require at least L leaves. If a non-J edge joined vertices in one J-tree, their J-path plus that edge would be a cycle of length L containing L-1 J edges, again requiring more than L-2 leaves. This proves inducedness.

If also each J-edge has endpoints connected in F and J is disjoint from F, then |J|<=f-kappa, where kappa is the number of nontrivial connected components of F. Within a component with q>=1 F edges, at most q+1 vertices occur. The J-subgraph is a forest and cannot be connected spanning those vertices, because its inducedness would forbid the F edges within it. Hence it has at most q-1 edges. Sum over components.

There is also a useful linear bound on the total exceptional count a: D is 2-degenerate. Each d in D lies in C_x, which contains no other D edge, and at most one further induced cycle. In any nonempty subgraph of D of minimum degree delta>=3 choose a longest ambient-induced path made of its edges. Every neighbor w of the terminal vertex other than its predecessor is outside the path. By maximality, w is adjacent in the ambient graph to an earlier path vertex. Use its last such adjacency to close an induced cycle through the last path edge and the D edge to w. Distinct w give distinct cycles each containing at least two D edges, contradicting the preceding bound. Thus a<=2f-kappa for f>0 by the 2-degenerate edge bound in each F-component (2v-3 for v>=2); a=0 if f=0. In particular b<=2s-1 for s>=1. These bounds replace the earlier quadratic exceptional counts.

## Sharp owner bound

Choose a set J of distinct edges as follows:
- include every paged member of D;
- for every paged selected core-cycle representative e which has at least one of its page-pair representatives in D, choose one such representative d.

These are disjoint choices: d in the second category is unpaged. Each induced core cycle meets J in at most one edge. For a chosen d in the first category its unique induced cycle is C_x. For a chosen d in the second category its only induced cycles are C_x and R_e. All C_x contain exactly one selected core label. Any R_e contains at most one chosen edge for which it is the second induced cycle, by the one-per-owner choice. No C_x equals an R_e, since selected representatives for mandatory rows are distinct. Consequently J satisfies the induced-tree lemma and |J|<=f-kappa.

Every positive owner is either free core (at most f), a selected pair core in D (counted in J), a selected pair core outside D (at most b-a=s-f), a selected cycle core with some pair representative in D (counted in J), or a selected cycle core whose pair representatives all lie outside D (at most b-a, because each such positive owner consumes a distinct representative). If f>0 their total is at most f+(f-kappa)+2(s-f)=2s-kappa<=2s-1.

If f=0, then a=0 and b=s. The same counting gives 2s. Suppose equality holds with s>=1. Every d in B is paged and represents the pair P_x of a distinct paged selected cycle core e, each such e having exactly one page x. Since R_d={e,x} and d occurs in R_e, its mandatory count includes one core cycle and at least one own pair. Therefore x is selected and c_d=t_d=1. It cannot represent a core cycle (a=0), so it represents a page pair P_y. Symmetry forces y to be a page of d, and y is free: if y represented a pair, it would have to represent P_x, already represented by d; if y represented a core cycle, that row could not contain x. These s targets y are distinct and exhaust the s free pages.

Each d in B now occurs in exactly one induced core cycle R_e, distinct for distinct d. So each induced core cycle meets B in at most one edge and B forms induced trees. For any free y the sole selected neighbor is x, and every other possible row entry is a free page of a B-owner. The row contains x of core type e outside B. The endpoints of e cannot be connected using B edges, by inducedness of the B-trees; no free page has owner e. Thus x is a bridge in that row, contradicting cyclicity. Equality 2s is impossible, proving 2s-1 also when f=0.

For s=0, the zero-owner theorem was already proved in the slack proof. For s<0 no profile realizes.

## Attainment for all s

Take the fan on a center o and s leaves v_1,...,v_s, with all spokes g_i=ov_i and rim path d_i=v_i v_{i+1}, 1<=i<s. Its only induced cycles are C_i={g_i,g_{i+1},d_i}; m=2s-1, c=s-1. Set one page x_i at each d_i and at least one at every g_i. The following explicit realization suffices (and shows spoke counts can be raised to any value >=s independently). Put s regular pages p_{ij} at each g_i, indexed j=1,...,s. Use rows
- R_{d_i}=P_{x_i}={d_i,x_i};
- R_{x_i}=C_i;
- R_{p_{ij}}=P_{p_{ji}}={g_j,p_{ji}};
- R_{g_i}=all spokes together with {p_{ji}:1<=j<=s} and the x_k whose C_k contains g_i.

The selected rows are symmetric, and the free spoke rows have every spoke paired with a parallel page and every exceptional x_k on a triangle with its two spokes. All required rows appear. Hence all 2s-1 owners are positive. More self-regular pages may be appended at free spokes by adding the corresponding pair row and its two entries to the spoke row. In particular the sharp truncated bound allows T(s) pages at each spoke (T(1)=1,T(2)=2,T(s)=s+1 otherwise) and one at each rim edge. This construction uses s^2+2s-1 retained pages when s>=3, so a quadratic order bound on the retained number of pages is itself necessary.

## Unbounded block-repair family

For n>=2, let A be the split graph with clique {o,h1,h2} and n independent vertices v_i, each joined to all three clique vertices. Let g_1=oh1, g_2=oh2, g_{i+2}=ov_i be f=n+2 spokes, h=h1h2, and d_{ij}=h_j v_i. Its only induced cycles are triangles: the clique triangle and three triangles per v_i. (In any induced cycle of length>=4, clique vertices would create a chord or consecutive independent vertices would be required.) There are 3n+3 edges and 3n+1 induced cycles, giving slack two.

At each spoke attach f or f+1 pages; leave all other A edges unpaged. A's expanded block has f>=4 positive owners, exceeding the bound 3 at slack two, so is nonrealizable.

Let B be a disjoint core cycle of n+1 edges e_1,...,e_n,z, with two pages x_{i1},x_{i2} at each e_i and none at z. The combined core has slack n+2=f. The two components can instead share one vertex, so the resulting simple expanded graph is connected and A and B are separate 2-connected blocks. Choose the following rows:
- R_h={e_1,...,e_n,z}, the B cycle;
- R_z={h,g_1,g_2}, the clique triangle;
- R_{e_i}={h,d_{i1},d_{i2}};
- R_{d_{ij}}={e_i,x_{ij}};
- R_{x_{ij}}={d_{ij},g_j,g_{i+2}}.
At all f spokes use the complete regular involution p_{ij} from the fan construction, with each spoke row containing all f spokes and one regular page of each type (plus an optional self-pair to give f+1 pages). Add x_{i1},x_{i2} to R_{g_{i+2}}; add z and all x_{ij} (fixed j) to R_{g_j} for j=1,2.

This is symmetric. Each exceptional pair in a leaf-spoke row is a parallel pair of type e_i; in a hub-spoke row, the exceptional x_{ij} for all i together with z form a B-cycle. All regular parts are unions of pairs. Every induced core cycle and every page pair has a distinct selected representative. Thus the whole graph is realizable although its A-block is not, with an arbitrarily large number of positive owners in that nonrealizable block.

This is a graphic direct-sum counterexample, not a claim that arbitrary nonrealizable graphic matroids can be repaired. The original paper's Prop.4.1 is only sufficient and remains correct.

## Evidence and scope

The standard-library replay verifies 40 fan constructions (s=1..40, 25,337 rows) and 29 block repairs (n=2..30, 14,848 rows), checking symmetry, cyclicity by edge-deletion reachability, and all required distinct rows. It independently enumerates induced core cycles on the smaller cores, while the general cycle counts are proved above. See [replay](../sims/sharp-owner-bound-agent34.py).

The full revised Hall--Pfeil--Taylor v2 HTML, accessed 2026-12-02, was compared: Props.2.7--2.11 justify the mandatory/cyclic row starting point, Props.4.14--4.17 and Theorem1.1 concern chordless circuits and outerplanar graphs, and Prop.4.1 gives only sufficiency of blockwise realizability. None establishes the owner-count or converse counterexample here. Comprehensive novelty and independent review remain pending. No original verified-problem count increment.
