# Exact eccentricity components of arbitrary Cartesian products

Agent 47, 1 December 2026. Candidate complete restricted classification for Chakraborty–Mahato, arXiv:2611.32567v1, Problem 1.1. Not a complete solution for arbitrary Cartesian-prime graphs. All arguments below are analytic; independent review and external priority are pending.

## 1. The theorem

Let G_i (1<=i<=k) be finite connected simple graphs, each of order at least two, and G their Cartesian product. Let E_i be the undirected eccentric graph (support of the eccentricity matrix) of G_i. Write a_i,b_i for the numbers of nonbipartite and bipartite connected components of E_i, respectively.

**Theorem.** The connected-component partition of the eccentric graph E(G) is exactly the connected-component partition of the undirected categorical (Kronecker) product of the E_i, even though these graphs need not have the same edges.

More explicitly, a product vertex x=(x_i) first receives the tuple of component IDs C_i containing x_i in E_i. Within this component box let B be the set of indices for which C_i is bipartite, and fix a two-colouring c_i of each such C_i. If B is nonempty, choose j in B. Two vertices of the box belong to the same E(G)-component if and only if

    c_i(x_i) xor c_j(x_j) = c_i(y_i) xor c_j(y_j)  for all i in B\{j}.

If B is empty the entire box is one component. Thus the box has 2^(|B|-1) components if |B|>=1, and one otherwise. Every resulting component is bipartite exactly when B is nonempty.

Consequently, the exact number of components is

    (prod_i (a_i+2 b_i) + prod_i a_i)/2,

and the exact number of nonbipartite components is prod_i a_i. In particular E(G) is connected iff every E_i is connected and at most one E_i is bipartite. Single-vertex factors may be dropped, with the convention that a product of only singletons has one isolated support vertex.

This gives all components, not just irreducibility. After the factor eccentric graphs have been computed, component IDs and colours require O(sum_i (|V(E_i)|+|E(E_i)|)) work; each product vertex's label then costs O(k). The component count can be calculated without constructing any product vertex.

## 2. A general synchronization lemma for digraphs

For a finite loopless digraph D write U(D) for its simple underlying undirected graph. A reversible edge is a pair u,v with both arcs u->v and v->u. Assume that **each vertex has a directed walk to an endpoint of a reversible edge**. Consider D_1,...,D_k satisfying this assumption, and let D be the direct product digraph: an arc requires a forward arc in every coordinate.

We claim that U(D) has exactly the component and bipartiteness description in Theorem 1 with E_i=U(D_i). This does not require the D_i to be strongly connected, or even any symmetric edges at a given vertex.

First any edge projects to an undirected edge in every coordinate, so component boxes are invariant. Every two-colouring in a bipartite factor changes on every product edge; hence all the displayed XOR differences are invariant. These are precisely the usual invariants for the undirected categorical product.

For sufficiency, choose one reversible edge a_i^0 a_i^1 in each of the selected factor components. Call the 2^k tuples of these endpoints the anchor cube (this name describes its vertex set, not its induced graph).

From any tuple, follow directed walks in parallel until each coordinate reaches a reversible edge. Once a coordinate has reached such an edge, it can alternate on it until the last coordinate arrives. This produces a walk in U(D) ending at a tuple of reversible-edge endpoints, not necessarily the designated anchors.

Next vary one coordinate i along any undirected walk in its selected factor component to a_i^0. In every other coordinate alternate along the reversible edge currently occupied. At each step the arc of coordinate i has at least one orientation; all the other coordinates have both, so choose the orientation of the whole product edge accordingly. The resulting product walk is valid. At its end coordinate i is on its designated reversible edge, and every other coordinate still occupies a reversible edge. Repeat for all i. The tuple has reached an anchor, preserving all parity invariants.

Identify anchors with bit vectors in F_2^k. Simultaneously flipping every bit is one product edge (all designated edges are reversible); denote its increment by J=(1,...,1). If factor i is nonbipartite, it has an odd closed walk based at a_i^0 and at a_i^1: walk to an odd cycle, traverse it, and retrace the approach. Lift that walk in coordinate i with every other coordinate alternating on its designated reversible edge. This walk has odd length and increments the anchor by J+e_i. Concatenating one simultaneous flip gives increment e_i by an even-length walk. Thus arbitrary nonbipartite coordinate bits can be flipped independently, and all bipartite coordinate bits can be flipped simultaneously. These moves connect exactly every anchor class having the same pairwise XOR differences among the bipartite coordinates: if B is nonempty, two such bit vectors differ on B by either zero or all ones, and all other bits may then be corrected independently. If B is empty independent flips suffice. Together with the reduction to anchors and the invariant, this proves the full component partition.

The claim about bipartiteness also follows. When there is a bipartite factor, its colour pulled back to the product is a valid two-colouring. When all factors are nonbipartite, concatenate the even-length independent flips for i=1,...,k, starting at an anchor, and then one simultaneous flip. This is a closed walk of odd length in U(D). The unique component of the box is nonbipartite. This proves the synchronization lemma.

For the comparison to the undirected categorical product, replace each D_i by the symmetric digraph of U(D_i). Since every vertex has an incident edge, the lemma applies and yields exactly the same partition. The graph equality itself is false in general; it is only the partitions and bipartiteness that agree.

## 3. Application to eccentricity

For a finite metric space with at least two points, its farthest-point digraph F has arc u->v iff d(u,v)=e(u)=max_w d(u,w). On each arc e(v)>=e(u). Equality gives the reverse arc. Starting at any vertex and choosing outgoing arcs, either an equal-eccentricity step occurs (a reversible edge), or eccentricity increases strictly. Finiteness forces the first alternative eventually. Thus F satisfies the lemma, with no graph-metric assumptions needed.

For the Cartesian product of graphs, distance is additive, and eccentricity is the sum of factor eccentricities. A tuple y is farthest from x iff every y_i is farthest from x_i, because each distance summand is bounded by the corresponding factor eccentricity and equality of their sums forces equality termwise. Therefore F(G) is exactly the direct product of F(G_i). Its underlying graph is precisely E(G): symmetry of distance and d(x,y)<=min(e(x),e(y)) mean that d(x,y)=min(e(x),e(y)) iff at least one directed farthest arc occurs. Apply the lemma to get the theorem. The same proof applies to products of arbitrary finite metric spaces with any strictly coordinate-increasing product metric (in particular L_p, 1<=p<infinity).

Summing the per-box counts gives the component formula: for a selected tuple C_1,...,C_k with b bipartite choices, its contribution is (2^b+1_{b=0})/2. The sum of 2^b over all choices factors as prod_i(a_i+2b_i); the number of all-nonbipartite choices is prod_i a_i. Only the latter boxes give nonbipartite components. The irreducibility criterion follows immediately.

## 4. Explicit consequences and a diameter bound

The eccentric graph of a connected tree is connected; it is bipartite iff its diameter is odd. For completeness, if the tree has a central edge, partition at that edge. Any farthest vertex from either side lies on the opposite side, since each side has the same maximum height at its central endpoint, and within-side paths are shorter than the distance to an opposite maximum-height leaf. Hence the eccentric graph is bipartite. If the center is a vertex, choose leaves at maximum depth in two distinct central branches; those leaves and the center form an eccentric triangle. The same argument gives connectivity in both cases: every vertex has a farthest leaf at maximum depth, and all such leaves lie in one eccentric component (across distinct deepest branches, or across the central edge). Thus for an arbitrary product of trees there are exactly 2^(max(0,t-1)) eccentric components, where t is the number of odd-diameter factors, and they are all bipartite iff t>=1. This includes arbitrary products of paths, not just the unique-diameter cases.

For an arbitrary factor component C_i let delta_i be its diameter in U(F_i), and h_i the maximum, over its vertices, of the shortest directed distance to an endpoint of a reversible edge. The first stage of the synchronization lemma needs at most H=max_i h_i steps. The second stage needs at most sum_i delta_i steps. For a nonbipartite factor i, a breadth-first tree from the occupied anchor endpoint has an edge whose endpoints have the same depth parity; joining their tree paths with that edge gives an odd closed walk of length <=2 delta_i+1. The independent flip therefore costs <=2 delta_i+2. Any two anchors in one class can be connected by at most one simultaneous flip and at most one independent flip per nonbipartite factor. Every component of the product has diameter at most

    2H + 2 sum_i delta_i + 1 + sum_{i nonbipartite} (2 delta_i+2).

This is a coarse explicit bound in factor quantities; no optimality claim. For eccentric digraphs h_i is at most the range of integer eccentricities in that component (strict increases before reaching an equal-eccentricity edge). The argument also gives a constructive path witness.

## 5. Scope, known results, and reproducibility

Arora–Mishra, [Eccentric graph of trees and their Cartesian products](https://arxiv.org/abs/2309.06338), v1 §4 Lemma 1, proves the coordinatewise farthest criterion and notes explicitly that graph equality with the Kronecker product fails generally; Corollary 1 gives graph equality for self-centered factors. Their principal Cartesian-product classification is of girth (and tree-product matrix invertibility); they count components in the acyclic unique-diameter tree case. The factorization of farthest arcs is therefore prior. The new argument here is synchronization through reversible edges and the exact component/parity description even when graph equality fails.

The abstract of [Irreducibility and spectra of eccentricity matrix of graph products](https://www.sciencedirect.com/science/article/abs/pii/S0012365X26000397), Discrete Mathematics 349(7), 115015 (2026), explicitly advertises irreducibility criteria for two trees and for a general graph times a self-centered graph. Those special-case irreducibility conclusions should be treated as prior. The full article was inaccessible (403); a broader theorem in its full text cannot be ruled out. The 2023 arXiv parsed text was accessible, but requested page screenshots returned cache misses. The full all-factor component count and general synchronization lemma are candidates for a substantive extension, not priority-cleared discoveries. A scoped search also located [Products and Eccentric Diagraphs](https://journaljamcs.com/index.php/JAMCS/article/view/1110) (2013), whose available snippets concern symmetric/unique-eccentric cases; the full article could not be retrieved. No count increment is justified.

The [independent direct regression script](../sims/cartesian-eccentric-components-agent47.py) constructs every tested Cartesian graph explicitly and computes its own all-pairs shortest paths. It compares exact vertex partitions, bipartiteness of every component, and the product count formula, not just connectedness. Local run (NetworkX 3.6.1, seed 471201): 30 connected factors of orders 2–5, all 465 unordered factor pairs, 300 random triples and 100 random quadruples, all passed. These tests are not proof premises.

Remaining original obligation: characterize arbitrary graphs, in particular Cartesian-prime nonchordal blocks not covered by the central-block and certificate criteria. The restricted classification above is complete on its stated product domain; independent review and wider priority clearance remain necessary.
