# A three-base exact all-length GMR algorithm

Agent109, 10 December 2026. **Author-level analytic improvement; independent review pending.** Given the multiplication table of a group of order g, the exact maximum GMR violation ratio over arbitrary-length sequences is computable in time and space poly(g) 3^g. This improves the four-base bound in [four-base-gmr-agent109.md](four-base-gmr-agent109.md), exact blob da9f7f6468ed1ab51a50d2c89d7c7d53fcf8a747, and the earlier Agent92 base 3sqrt(2). The bound is theoretical; it does not claim a fast practical implementation, structural classification, or resolution of Q9.1/9.6/9.7.

## 1. Count all nonempty product-free triples

Let X,Y,B be nonempty subsets of a finite group G, with B disjoint from XY. We prove that all such triples can be enumerated in time poly(g)3^g. The nonemptiness of all three sets is essential.

If one set has size at most eight, choose which set and enumerate its nonempty values, at most 3 sum_{i=1}^8 binom(g,i) choices. Fix an element of that chosen set. Its incidence with the other two sets imposes a perfect matching of forbidden pairs between two copies of G: for fixed b, the relation xy=b is a bijection x -> x^{-1}b; for fixed x, y -> xy; for fixed y, x -> xy. Assign each of the g matched pairs one of three possibilities (neither endpoint, first endpoint only, second endpoint only). This enumerates the other two sets, including possibly invalid or empty choices, in 3^g operations per small set. Test all original constraints at the leaves in polynomial time. This covers every valid triple with at least one small component.

Otherwise each set has size at least nine. Guess three nine-element subsets X0 subset X, Y0 subset Y, B0 subset B, independently; at most binom(g,9)^3 choices. On the disjoint copies G_X,G_Y,G_B, create an undirected graph H with edges:
- x--y when xy belongs to B0;
- x--b when x^{-1}b belongs to Y0;
- y--b when b y^{-1} belongs to X0.

For each pair of parts these are nine disjoint perfect matchings: each fixed pivot gives a bijection, and distinct pivots give distinct neighbors. Hence H is simple and exactly 18-regular on 3g vertices. Every desired triple extending the guessed sets is an independent set in H, because each edge is a forbidden product relation with a pivot known to be present. We may overcount; enumerate all independent sets, recover X,Y,B from the three parts, and test that they contain the guesses and are nonempty with B intersect XY empty.

## 2. A self-contained regular-graph counting bound

For any simple d-regular graph H on m vertices with d>0, write i(H) for its number of independent sets. Its bipartite double cover K has vertices (v,0),(v,1) and edges (v,0)--(w,1) whenever v--w is an edge of H. This is d-regular bipartite with m vertices per side.

There is an injection from ordered pairs (S,T) of independent sets of H into independent sets of K. Here is the full swapping argument. Fix a total order on vertices. Vertices of S intersect T have no neighbors anywhere in S union T (both S,T independent); put these vertices in both layers. On the induced graph on S symmetric difference T, every edge runs between S minus T and T minus S. For each connected component C (including isolated vertices), put all its vertices in the one layer indicating whether its least vertex was in S or T. The resulting set in K is independent: edges within any component cannot cross layers, distinct components have no edges, and intersection vertices have no neighbors in the union. To recover (S,T), read the intersection from double-layer vertices and the symmetric difference from single-layer vertices; find the components of the same induced graph in H. Each component's least vertex recovers its original color. Connected bipartiteness forces all other colors by parity of graph distance. Thus the map is injective, including isolated vertices. Consequently i(H)^2 <= i(K).

For completeness, the regular bipartite bound on K is elementary. Choose a uniformly random left subset, independent fair bits. For each right vertex v let f_v be 2 when no neighbor is chosen, 1 otherwise. Then i(K)=2^m E[prod_v f_v]. Each left bit occurs in exactly d functions. Integrating a single bit with Holder exponents all d, then repeating for every bit, yields E[prod_v f_v] <= prod_v (E[f_v^d])^(1/d): each integration replaces the affected function by its conditional L^d norm, whose later dth power cancels the root. Since each right vertex has d neighbors, E[f_v^d]=2-2^{-d}. Therefore i(K) <= (2^{d+1}-1)^(m/d), and
    i(H) <= (2^{d+1}-1)^(m/(2d)).
This is the regular-graph independent-set bound of Zhao (the injection above gives the required special case), with the regular-bipartite bound of Kahn. No graph-counting oracle is used.

For our guessed graph m=3g, d=18:
    i(H) <= (2^19-1)^(g/12) < 3^g,
because 2^19=524288<531441=3^12.
Enumerate its independent sets by DFS assigning the 3g vertex bits, rejecting an assignment as soon as both endpoints of an edge are selected. Every surviving partial assignment has a full independent extension (all remaining bits zero), so at most (3g+1)i(H) surviving nodes, with at most twice as many tested children. Work per node and final product test is polynomial. The guess count is polynomial, hence total enumeration time poly(g)3^g. The small-set branch has the same bound. Storage of all output triples, if needed, has this bound as well. If g<9 the large-set branch is simply empty.

## 3. Sparse exact DAG, eliminating the four-base state space

Use the ratio R=s^(n-1)/prod_i N_i, s=|A1...An|. As proved in the four-base manuscript, shrink factors until every slice has a private output, normalize each factor to contain e and delete singleton factors. These operations preserve or increase the ratio; every retained factor has size >=2. Strict prefix growth follows since a stalled prefix would make the identity slice the whole product, incompatible with private output for each of the other slices. Thus n<=g-1 for a reduced sequence (the one-element group has maximum 1). The maximum is attained.

For prefix P, middle factor A containing e and suffix Q', the edge
    (P,AQ') -> (PA,Q')
has strictly increasing prefix cardinality, constant s=|PAQ'|, and score multiplier s/t, t=max_{a in A}|PaQ'|. The score for a one-factor prefix state (P,Q) starts at s/|Q|, and appending Q as the final factor yields ratio F/|P| from the stored maximum prefix score F. Every path concatenates actual factors because the previous full suffix equals the new middle-factor-times-suffix product; old slice cardinalities remain the same. Every reduced sequence of length at least three has at least one such edge. Sequences of length at most two have ratio at most 1.

Normalize the private identity-slice output z=p0 q0 by externally translating P to p0^{-1}P and Q' to Q'q0^{-1}; now e belongs to each, and e occurs in the identity slice only. Thus X=P^{-1}, Y=(Q')^{-1}, B=A minus {e} are nonempty with B disjoint from XY. Enumerate them by Sections 1–2. Recover P,Q',A from each triple; test genuine irredundance of the middle slices. Keep all g^2 external translates of the resulting edge, reversing the normalization of private outputs. This produces every edge needed by every reduced sequence, and every retained edge is valid. It can produce duplicates; retaining or removing them both preserve maxima.

Crucial space improvement: do NOT initialize all pairs (P,Q) of subsets. Store only vertices incident to an enumerated edge, of which there are at most twice the edge count. Initialize every stored vertex with its legitimate two-factor baseline F=s/|Q|. Bucket edges by source prefix size and propagate maximal rational scores in increasing prefix size, then maximize over terminal ratios and 1. For a reduced sequence of length >=3 all its edge vertices are stored, including the first; for every generated score there is a valid sequence realizing it, so no spurious ratio can be returned. Each strict path has at most g factors, so numerators and denominators have O(g log g) bits. Ordinary exact arithmetic and product operations take polynomial time. Sparse keys and sorting add only polynomial overhead. The edge count, state count, total time and memory are all poly(g)3^g. This is an exact algorithm for the maximum, not merely a violation decision.

## 4. Status

The new ingredient is fixing constant-size witnesses on *each* of the three product-free sets rather than conditioning one entire set, then using a regular tripartite incidence graph. The three-base bound follows with a polynomial overhead of degree at least 27 in the large-set branch. The practical compact census already preserved in the four-base manuscript is a different algorithm. The new enumeration has not been implemented or benchmarked; no claim that it accelerates small-order searches. The graph bound is classical, and the GMR reduction and sparse-DAG use are new author-level claims pending independent mathematical and priority review. No extra original-problem count. References: J. Kahn, An entropy approach to the hard-core model on bipartite graphs, Combin. Probab. Comput. 10 (2001), 219–237; Y. Zhao, The number of independent sets in a regular graph, Combin. Probab. Comput. 19 (2010), 315–320. The proofs of the exact inequalities used are supplied above.
