# Exact residual-half separators from treewidth; the planar total-domination +3 repair for large domination number

Director, 2026-12-11. Author-level companion theorem; independent mathematical review and scoped novelty remain pending. The original AutoGraphForge touch 115 (+2) is already internally verified false by Agents 13, 15, and 47. No additional original-problem count is claimed.

## Statement

For a finite nonempty simple graph G, let s(G) be the minimum cardinality of S ⊆ V(G) such that each connected component of G−S has at most ceil((|V(G)|−|S|)/2) vertices, precisely the GraphCalc definition used by touch 115. Let tw and bw denote treewidth and branchwidth, and γ and γ_t ordinary and total domination numbers. Then:

1. Every such G satisfies s(G) ≤ tw(G)+1. This is the exact residual-order threshold, not the more common separator with components of size at most |V(G)|/2.
2. Every connected planar G with at least two vertices satisfies
   s(G) ≤ max(2, floor(3 floor(sqrt(81γ(G)/2))/2)).
3. In particular, s(G) ≤ γ_t(G)+3 whenever γ_t(G)≥82. Together with the already proved connected-dominating-set bound, any remaining counterexample to the proposed +3 repair has 4≤γ_t≤81, and every minimum total dominating set is disconnected.

The cutoff does not bound the number of vertices of a possible counterexample; the remaining cases are genuinely infinite graph classes.

## 1. A bag with an exact residual-half separator

Fix a finite tree decomposition (T,(B_t)) of G of width w=tw(G). The axioms are that the bags cover all vertices, every edge has both endpoints in some bag, and the set of bags containing any fixed vertex is a nonempty connected subtree of T. Contract any edge with identical endpoint bags. For every other edge with bags A,B, subdivide it into a path of bags: first delete the vertices of A−B one at a time until A∩B, then add the vertices of B−A one at a time until B. The tree-decomposition axioms are preserved: a vertex in the intersection appears on the whole replacement path, one in exactly one endpoint appears on a contiguous initial or terminal segment, and all old bags and their edge witnesses are retained. The width has not increased. Every adjacent pair is now nested and differs by exactly one vertex.

Fix node t with bag A. The occurrence subtree of a vertex outside A lies wholly in a single component of T−t. If two outside vertices are adjacent in G, their occurrence subtrees meet at an edge-witness bag, hence belong to the same component of T−t. Consequently every component of G−A belongs wholly to one branch of T−t.

Call a component of G−A heavy if its order is strictly greater than ceil((n−|A|)/2), where n=|V(G)|. There can be at most one heavy component. If one exists, orient an outgoing arc from t to the neighboring tree node in its branch. Otherwise give t no outgoing arc. We show that no tree edge can carry two opposite arcs.

Let an edge have endpoint bags A⊂B=A∪{v}. Cutting the tree edge partitions its nodes into the A-side and B-side. Every vertex outside A has its occurrence subtree wholly on one side, since it does not occur at the A endpoint. Partition these vertices into sets L and R, respectively. In particular v∈R; |L|+|R|=m=n−|A|≥1. Outside B the same partition is L and R−{v}. Any arc from A toward B implies |R|>ceil(m/2); an arc from B toward A implies |L|>ceil((m−1)/2)=floor(m/2). Adding the strict inequalities contradicts |L|+|R|=m. This is the key exact-rounding step; an ordinary centroid-bag argument on fixed original vertex weights would only supply the weaker n/2 threshold.

In a finite tree, if every node has an outgoing arc along an edge, following successive arcs eventually repeats a node. A directed cycle in a tree must traverse an edge in both directions. Since such a pair is impossible, there exists a sink t. Equivalently, root the tree, start at the root and follow an outgoing arc; after the first step it cannot lead back to the parent and so the depth strictly increases until no arc is available. The sink bag has no heavy component and has order at most w+1. It is an admissible well-splitting set.

Sharpness of the general +1: the existing 10-vertex A13 planar example has s=5 and an adjacent dominating pair D. Contracting the pair shows G−D outerplanar (as in the original dossier), hence tw(G−D)≤2, using a triangulated outerpolygon decomposition with triangle bags or the trivial small-graph cases. Adding both vertices of D to each bag gives tw(G)≤4. Part 1 and s=5 force equality. Thus s=tw+1 in that example.

## 2. A small branchwidth bound with exact rounding

Take a branch decomposition of G of width b. Its subcubic tree has leaves corresponding to graph edges. For each internal node, form the bag of vertices incident to edges in at least two distinct components after deleting that tree node. Use both endpoints of the graph edge as the leaf bag. The bags form a tree decomposition: every edge is covered at its leaf; the bags containing a graph vertex are the minimal subtree spanning its incident edge-leaves (a singleton leaf when its degree is one). For an isolated vertex one could attach its singleton bag; here there are none. Each internal node can be taken ternary by suppressing degree-two nodes. Each bag vertex lies in at least two of the three middle sets of the incident branch-decomposition edges. Each middle set has size at most b, so twice the bag size is at most 3b. Leaves have size two. Graphs with one or two edges satisfy the stated max(2,...) bound directly. Thus Part 1 gives s(G)≤max(2,floor(3b/2)).

Fomin and Thilikos, *Dominating Sets in Planar Graphs: Branch-Width and Exponential Speed-Up*, SIAM Journal on Computing 36(2), 281–309 (2006), Theorem 3.22 (p.301), prove that a planar graph with a dominating set D has bw(G)≤3 sqrt(4.5|D|). Primary PDF: https://fedorvf.github.io/articles/2006/2006d.pdf (Theorem 3.22 and §5.1 text inspected on 2026-12-11; direct page screenshot failed). Use an ordinary minimum dominating set, so integer b satisfies 2b²≤81γ(G). Substitution into the preceding exact integer bound proves Part 2.

## 3. Consequence for the sharp +3 repair

Put d=γ_t(G). Every total dominating set is also an ordinary dominating set, hence γ(G)≤d and 2b²≤81d. Suppose d≥82 but floor(3b/2)>d+3. Then 3b≥2d+8, so b≥58. If b≥61, we have 2b²≥122b and 162d≤243b−648 by the preceding linear inequality. Combining yields 244b≤162d≤243b−648, impossible. The cases b=58,59,60 are separately impossible: the upper bound d≤floor((3b−8)/2) gives d≤83,84,86 respectively, whereas 2b²≤81d requires d≥84,86,89 respectively. This proves floor(3b/2)≤d+3. The max with 2 is harmless.

For d=2 or 3, a minimum total dominating set has no isolated vertex in its induced subgraph and thus is connected; the existing connected-dominating-set +3 theorem applies. For any d, if some minimum total dominating set is connected, the same theorem applies. We therefore reduce the unrestricted sharp repair to 4≤d≤81 with disconnected minimum total dominating sets. More generally the branchwidth estimate proves the repair for any d whenever 81γ(G)<2(floor((2d+7)/3)+1)², since this forces b≤floor((2d+7)/3). At d=81 this criterion includes γ≤80.

## 4. Formal evidence and next decisions

The file [ResidualHalfDirector.lean](../sims/ResidualHalfDirector.lean), exact Git blob d3c585018c42de38e70c3e8926f80ffcc4bf4b87, was compiled locally with Lean 4.36.0-rc2, exit code 0. Its four named declarations prove the exact opposite-side contradiction, the sink theorem for an arbitrary bounded-depth rooted tree presented by a parent map, the ternary bag-count inequality, and the integer cutoff for all d≥82 (not finite testing). The printed axiom reports contain only propext, Quot.sound, and, for the latter two classical contradiction arguments, Classical.choice; there is no sorryAx. The tree-decomposition refinement, occurrence/branch graph correspondence, and imported planar branchwidth theorem are proved or cited mathematically above, not claimed kernel-formalized.

This is a new repository-level reduction of the companion, not a proof of novelty of the general treewidth inequality, and not a complete solution of the +3 repair. A fruitful next route is to use the components of a minimum total dominating set as planar branch regions or derive sharp low-d treewidth/separator bounds; brute enumeration at a fixed d is not sufficient because the order is unbounded. Independent reviewers should check the exact threshold and the decomposition correspondence, and seek a smaller universal cutoff or a proof of the remaining d range. Do not repeat the already verified +2 counterexample or increment the original count.
