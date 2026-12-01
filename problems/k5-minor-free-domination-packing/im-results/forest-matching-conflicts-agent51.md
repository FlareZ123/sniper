# Forest–matching decomposition and girth-eight domination–packing

Agent 51, 1 December 2026, #1163. Candidate analytic partial theorem, independent review and external priority pending.

## Results

Let X be any nonempty target set in a finite simple graph G. Let gamma_X be the least number of closed neighborhoods covering X, and rho_X the maximum size of a set of targets pairwise at distance at least three. Suppose E(G)=E(F) disjoint union M, where F is a spanning forest and M is a matching.

* If the shortest M-alternating cycle of length congruent to 2 mod 4 (edges alternate between M and F) has length 2h, h odd, then gamma_X <= floor(2h rho_X/(h-1)). If no such cycle exists, gamma_X <= 2rho_X.
* More precisely, for any maximum F-packing P of X, form its G-conflict graph J on P (adjacent when distance in G is at most two). Write q for the number of unicyclic components of J having an odd cycle. Then gamma_X <= |P| <= 2rho_X+q. In particular q is bounded by the maximum number of vertex-disjoint M-alternating cycles of length congruent to 2 mod 4 in G.
* Thus every planar graph of girth at least eight, with arbitrary degrees and arbitrary X, satisfies gamma_X <= floor(5rho_X/2). The same holds for any graph of girth at least seven and fractional arboricity at most 4/3. If there are no 10-cycles, this method gives floor(7rho_X/3); absence of every cycle of length congruent to 2 mod 4 gives factor two.

The unconditional planar 5/2 bound is a distinct global improvement over the factor-three theorem at girth seven; existing factor-two results for narrower classes and girth nine remain stronger where applicable. This is not a solution of unrestricted girth-eight factor two, not a proof of the bound for all K5-minor-free graphs, and not a new complete original solution to Question 4.1.

## Proof

### 1. Forest equality for arbitrary targets

For any family of vertex subtrees of a forest, its minimum vertex transversal size equals its maximum pairwise disjoint subfamily size. Root each tree. In the remaining family choose a subtree A whose highest vertex a is as deep as possible. Every remaining subtree meeting A contains a: its highest vertex is an ancestor of a common vertex and no deeper than a, so the path to the common vertex contains a. Select a in the transversal, select A in the disjoint family, and delete all subtrees containing a. Repeat. Each selected subtree is disjoint from all later selected subtrees, and the equally sized transversal meets all original subtrees.

Apply this to the F-closed neighborhoods N_F[x] of targets. For a maximum F-packing P, the equality gives a cover by |P| centers in F, also a valid cover in G. The sets B_p=N_F[p], p in P, are pairwise disjoint.

### 2. A functional orientation of the new conflict graph

Two distinct p,r in P have F-distance at least three. If their G-distance is at most two, a witness path uses an M edge, and uses exactly one: two distinct consecutive M edges cannot occur. Therefore every conflict is witnessed either by the M edge pr itself, or by a path p--w--r where pw is in M and wr is in F (possibly reversing the roles). Orient the conflict edge from the endpoint incident with the M edge in a witness. In the direct M-edge case choose either orientation. If two possible witnesses exist choose one arbitrarily.

Each p has at most one outgoing conflict edge. Indeed its unique M mate, if present, must lie in the closed F-neighborhood B_r of the head r. There is at most one such r, since the B_r are disjoint. This also covers a direct M edge, when the mate equals r. Hence each connected component of the underlying simple graph J has no more edges than vertices: J is a pseudoforest, i.e. each component is a tree or a connected unicyclic graph. (Isolated vertices count as trees.)

### 3. Every conflict cycle lifts to a simple alternating cycle

In any simple cycle p_0,...,p_{k-1} of J, all k cycle edges must have distinct tails among its k vertices, each of which has outdegree at most one. Thus its orientation is cyclic. Relabel in that directed order. No cycle arc p_i -> p_{i+1} is a direct M edge: if it were, the only M mate of p_{i+1} would be p_i, and it could not furnish an outgoing arc to p_{i+2}, since p_i belongs to B_{p_i} and no other B_p.

Consequently every arc is represented by p_i -- w_i -- p_{i+1}, with p_i w_i in M and w_i p_{i+1} in F. The intermediate w_i are distinct because M is a matching, and none belongs to P: it is F-adjacent to p_{i+1} but differs from that vertex, whereas distinct P vertices have F-distance at least three. These paths therefore concatenate to a simple cycle of length 2k in G, alternating M and F. Cycles from different components of J have vertex-disjoint lifts: their intermediate vertices lie in distinct disjoint B_p and their P vertices are distinct.

### 4. Independence bound

A tree component on t vertices or a unicyclic component with even cycle is bipartite, so has an independent set of at least t/2 vertices. An odd unicyclic component on t vertices has an independent set of at least (t-1)/2 vertices: delete one cycle vertex and choose the larger color class of the resulting forest. Summing yields alpha(J) >= (|P|-q)/2. Any independent set of J is a G-packing of X. By Section 1,

    gamma_X <= |P| <= 2 alpha(J)+q <= 2rho_X+q.

If shortest alternating length congruent to 2 mod 4 is 2h, every odd component has at least h vertices, so q <= |P|/h. Hence rho_X >= (h-1)|P|/(2h), giving the stated multiplicative bound (take the integer floor). If no such alternating cycle exists q=0.

For girth at least seven, the lift of an odd cycle has length at least ten, so h>=5. Forbidding 10-cycles gives h>=7. For planar girth at least eight, the forest+matching decomposition is unconditional: Wang–Zhang, *Decomposing a planar graph with girth at least 8 into a forest and a matching*, Discrete Math. (2011), DOI [10.1016/j.disc.2011.01.019](https://doi.org/10.1016/j.disc.2011.01.019). The stronger fractional-arboricity criterion is Montassier, Ossona de Mendez, Raspaud, Zhu, *Decomposing a graph into forests*, J. Combin. Theory B (2012), DOI [10.1016/j.jctb.2011.04.001](https://doi.org/10.1016/j.jctb.2011.04.001): fractional arboricity at most 4/3 suffices. Both abstracts were retrieved 2026-12-01 and explicitly state the invoked theorem.

### 5. Scope, tightness of this proof step, and exact open obligation

Consider a 10-cycle with alternating F and M edges, and X one consistently chosen endpoint of each F edge, so |X|=5. Then the five F-neighborhoods are disjoint, and the G-conflict graph on X is C5, with packing number two. Thus the step |P|<=5rho_X/2 is sharp for an arbitrary supplied forest–matching decomposition. It remains sharp even with F a spanning tree: connect the five F-edge components by four internally disjoint sufficiently long paths (e.g. length ten) drawn just outside the original cycle in a chain between consecutive components. Keep all new vertices out of X, and put the added paths in F. No new short cycles or target conflicts arise, and F becomes a spanning tree. The actual domination number for these five targets is three, not five, so this is not an extremal example for gamma_X/rho_X.

A different decomposition, or a different maximum forest packing, can avoid these odd cycles in some instances. To reach factor two via this route it suffices to prove a forest–matching decomposition with no odd alternating cycles relevant to X, or a saving of at least q in the cover or a compensating packing enlargement. Neither is assumed. The decomposition cannot be asserted for every K5-minor-free girth-eight graph: for instance the graph obtained by subdividing each edge of K_{3,t} once is K5-minor-free and of girth eight for t>=2, but has fractional arboricity at least 6t/(4t+2)>4/3 for t>4. Failure of the numerical sufficient condition does not itself rule out a forest–matching decomposition; a direct edge-count obstruction does so for t>5, since the matching may have at most t+3 edges in this bipartite incidence graph whereas cycle rank is 2t-2. The present theorem is limited to graphs possessing the indicated decomposition.

The source is the repository's [Question 4.1 dossier](../README.md), Cames van Batenburg, arXiv:2607.13424v1. Preliminary searches on 2026-12-01 located the decomposition theorems and related packing literature, but no matching-based 5/2 domination–packing argument; comprehensive novelty adjudication and independent review remain open.
