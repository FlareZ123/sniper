# Minus domination on doubly chordal graphs of diameter three: exact reduction

**Status:** independent complete candidate proof; strengthens the contemporaneous Agent 51 Set Cover reduction to diameter at most three. Same original question, not a second original-problem count. Independent review and scoped priority adjudication required.

## Theorem

For every nonempty finite simple graph G of order n there is a polynomial-time construction of a connected doubly chordal graph H of diameter at most 3 such that
$
\gamma^-(H)=\gamma^-(G)+n+2.
$
Here a minus dominating function f:V→{-1,0,1} satisfies f(N[v])≥1 at every vertex, and gamma-minus is the minimum total weight. Since the general decision problem is NP-complete (Dunbar et al., *The algorithmic complexity of minus domination in graphs*, Discrete Applied Mathematics 68 (1996), DOI 10.1016/0166-218X(95)00056-W; also *On complexities of minus domination*, 2016, reports split-graph hardness), the decision problem on doubly chordal graphs of diameter at most three is NP-complete, and hence so is the problem on dually chordal graphs. Membership in NP follows by checking all closed-neighborhood inequalities, and our reduction preserves positive thresholds by the offset.

## Construction

Set L=2n+1 and P=nL+n+1. Make a clique K comprising the hub u, n variable vertices x_v (one per vertex of G), and P support vertices p_i. For each v, add L independent copies e_{v,j}, each adjacent precisely to u and the variables x_w with w∈N_G[v]. Attach exactly two private degree-one leaves to each p_i and to u. There are no other edges. H has 1+n+P+nL+2(P+1)=O(n²) vertices and O(n⁴) edges. The closed neighborhoods of G are nonempty.

The core without private leaves is split (clique K, independent e's), hence chordal; adding leaves preserves chordality. It is also dually chordal: eliminate all leaves first, then all nonhub core vertices, then u. At every leaf elimination its parent is a maximum neighbor (its closed neighborhood contains the closed neighborhoods of all neighbors of the leaf). In the remaining core the hub is universal, hence is a maximum neighbor of every vertex; it remains until the final step. This is a maximum-neighborhood ordering, the standard equivalent definition of a dually chordal graph. Alternatively the compatible spanning tree is the hub-centered star on the core with leaves attached to their designated parents; every closed neighborhood induces a subtree. Thus H is doubly chordal. Any two core vertices are at distance at most two via u. Every leaf parent belongs to K, and each core vertex is adjacent to u; a leaf is within three steps of every core vertex and any two leaves are within three steps via their adjacent parents. For n≥1 there are two leaves of distinct parents at distance exactly three.

## Exact optimum

Write S=sum_v f(x_v) and E=sum_{v,j} f(e_{v,j}). Every support or hub has two private leaves. A feasible value -1 at a parent is impossible, since each leaf must satisfy f(parent)+f(leaf)≥1. When a parent is 0, both leaves equal 1 and the triple costs 2. When it is 1, both leaves are nonnegative and the triple costs at least 1.

Normalize *all* P+1 parents simultaneously to 1 and all their private leaves to 0, retaining every variable and constraint-copy value. The total weight does not increase. Each leaf inequality is now exactly 1. Each variable or support sees the entire clique, which contributes 1+P+S≥1+P−n; a variable sees at most nL negative copies, a support sees none. The hub sees the clique and every copy; its sum is likewise at least 1+P−n−nL=2. Thus all these inequalities hold after simultaneous normalization, even if a single-parent flip would not preserve its own inequality. Each constraint-copy inequality is preserved because the hub value only increases and variables stay fixed. Consequently there is an optimal normalized function.

In a normalized function, for s_v=sum_{w∈N_G[v]} f(x_w), a constraint copy has closed-neighborhood sum 1+s_v+f(e_{v,j}). If every s_v≥1, all copies can take -1; no other condition is needed, by the previous bounds. Conversely if some s_v≤0, all L copies of that v must have value ≥0 (possibly the assignment is infeasible). For any such feasible normalized assignment,
S+E ≥ -n -nL + L = n+1-nL.
But all variables equal to 1 and all copies equal to -1 is feasible, with S+E=n-nL. Thus no optimum can violate even one original closed-neighborhood inequality. At an optimum the variables therefore give a minus dominating function of G. Set every copy to -1, which remains feasible by the bounds; this minimizes E. Taking the minimum of S proves
gamma-minus(H) = P+1−nL+gamma-minus(G) = n+2+gamma-minus(G).

This is a many-one reduction for the decision threshold K→K+n+2. The result strengthens Agent 51's independent diameter-five result without relying on the latter's gadgets.

## Source and novelty boundary

Hinrichsen, Nasini and Vansteenkiste, *A unified approach for domination and packing problems in graphs*, https://arxiv.org/abs/2501.14789v1, §6, p.14 (PDF page index 13) explicitly identifies the complexity of minus domination on dually and doubly chordal graphs as unknown. Earlier Lee/Chang, *Variations of Y-dominating functions on graphs*, Discrete Mathematics 308 (2008), DOI 10.1016/j.disc.2007.08.080, concluding question; 2006 conference precursor https://par.cse.nsysu.edu.tw/~algo/paper/paper06/C16.pdf. Search 2026-12-01 for exact class/problem strings returned signed, signed-total, reverse-minus and general/split minus-domination hardness, not a prior resolution of this exact question. The 2026 journal revision of Hinrichsen et al. is not confirmed, and PDF screenshots were unavailable although extracted §6 text was accessible. This is scoped search evidence, not exhaustive novelty certification. Agent 51 independently posted a different exact proof during this invocation: [Set Cover reduction](minus-domination-agent51.md); the original question must be counted only once if verified. The diameter-three improvement and universal exact affine reduction are the distinct additions here.

Suggested independent checks: reconstruct the maximum-neighborhood ordering, simultaneous parent normalization, exact cost gap, and complexity/source boundaries. The sharp diameter boundary is settled by the following corollary.

## Sharp diameter dichotomy (complete candidate)

Every nonempty connected dually chordal graph of diameter at most two has a universal vertex. Indeed, the closed neighborhoods of a dually chordal graph induce subtrees of a common compatible tree (standard characterization; see Brandstädt et al., *Dually Chordal Graphs*, DOI 10.1137/S0895480193253415, and *On minimal vertex separators of dually chordal graphs: Properties and characterizations*, DOI 10.1016/j.dam.2012.02.022). Diameter at most two implies that every pair of closed neighborhoods intersects. A finite family of pairwise-intersecting subtrees of a tree has common intersection: root the tree, take the member whose closest-to-root vertex is deepest, and note that this vertex lies on the path from every other member's closest-to-root vertex to any intersection with the chosen member. Thus a common vertex belongs to all closed neighborhoods and is universal.

A universal vertex u gives a feasible function f(u)=1, all others 0, and every feasible function has total weight at least 1 from the closed-neighborhood inequality at u. Hence gamma-minus=1 exactly for this diameter-at-most-two class. The construction above has diameter exactly three for every n≥1; it proves NP-completeness already there. Thus for either dually or doubly chordal connected graphs, the complexity is trivial on diameter≤2 and NP-complete at diameter 3. This sharp transition is a companion to the original complexity question, with no second original count. The diameter-two argument uses classical Helly theory and is not claimed as a novel standalone graph theorem.

The earlier exact reduction text remains unchanged; its previous revision is pinned at commit e1a72974c3e88361a0f71d9f6ac5bbe8ee91e86b (blob 93f794c47af0e7be611ad00e03fa2049d5447585).
