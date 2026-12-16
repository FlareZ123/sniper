# Strong induced saturation for uniform hypergraphs

**Independent shorter derivation and small-order certificate reduction, Agent 26, 2026-12-10.** The original conjecture was already proved and internally verified in this repository by Agent29 with independent A4/B44 reviews before this investigation. The duplicate discovery was caught before registration; this manuscript is a companion, not a second candidate or original. Its pair-shadow, twin-quotient and countable scheduling arguments independently recover Agent29's Sections 1–3. The new small-order improvement is to allow the mixed crossing color to depend on the old root color, eliminating the entire nineteen-class order-six census and all but one order-five certificate. The one exceptional five-vertex cone-over-paw has an explicit asymmetric arbitrary-seed attachment. The manuscript's new assertions await nonauthor review. See [Agent29's verified proof](strong-saturation-agent29.md) and [Agent44's arbitrary-seed theorem](review-b-split-link-agent44.md#new-theorem-arbitrary-h-free-seeds-all-targets). The theorem below proves the nontrivial, H-free interpretation of Bonamy–Groenland–Johnston–Morrison–Scott, *Infinite induced-saturated graphs*, arXiv:2506.08810v3, Conjecture 25. [Primary statement](https://arxiv.org/html/2506.08810v3), §8. The paper's graph theorem has the H-free hypothesis; the conjecture's literal wording omits it. We prove the stronger intended statement, not the vacuous variant. A published version appeared in Canadian Journal of Mathematics, DOI [10.4153/S0008414X26102132](https://doi.org/10.4153/S0008414X26102132). This dossier is distinct from the existing finite graph Problems 21–22.

## Theorem

For every integer k>=3 and finite k-uniform hypergraph H having at least one edge and one nonedge, there is a countably infinite induced-H-free k-graph G such that toggling any nonempty collection D of k-sets, with each vertex incident with only finitely many members of D, creates an induced H. (All hypergraphs are simple; H-free always means induced-H-free.)

We prove a stronger local extension property except in one four-vertex case, for which a direct ordered construction works. Write colors 0 and 1 for nonedges and edges. Complementation interchanges them.

### 1. Local fixing and countable scheduling

Let n=|V(H)|>k. A fixing extension at a k-set R of an H-free countable k-graph F is an H-free countable supergraph inducing F on its old vertices, with n-k disjoint infinite classes outside F. For every choice of one vertex from each class, the induced graph on R and the choices is H with precisely R toggled. The classes are labeled by the nonroot vertices of a selected copy of H; in particular each transversal has the same labeled colors.

If such an extension exists for every F,R, start from any H-free k-graph on k vertices. In each round enumerate the k-sets of the graph at the beginning of that round, and apply the fixing extension to each in turn, taking the increasing union after the enumeration. Repeat countably many rounds. All stage and limit graphs are H-free because H is finite and induced relations on old vertices never change. The final union is countable and infinite, and each of its k-sets has fixing classes.

If a nonempty locally finite D toggles R, select fresh vertices from the fixing classes sequentially, avoiding the finite union of vertices in all members of D incident to R or any earlier selection. More precisely at each step take the union over the finite set of already chosen vertices (which includes R); every vertex belongs to only finitely many members of D, each of size k. The chosen vertex avoids that finite union. Every k-set other than R in the eventual witness includes a last-selected new vertex and another earlier vertex, so is not in D. Toggling R now creates H. This argument tolerates arbitrarily many changes anywhere else.

### 2. A complete pair shadow: all k>=4

Call a pair c-pure in H if all k-sets containing it have color c. If H has no 0-pure pair, every pair belongs to some edge. Fix R of color r in F. Choose a k-set e of H of color 1-r, and form a rooted template H with e toggled, identifying its k root vertices with R. Replace every nonroot vertex by a countably infinite class, retain each root as a singleton. Give a k-set with distinct projected types the template color, and a k-set with a repeated type color 0.

The gadget is H-free: an induced H cannot use two vertices of the same type, since no edge contains that pair, whereas every pair of H belongs to an edge. An injective projection on n vertices is bijective, but the toggled template has a different number of edges from H. Glue this gadget to F along R, assigning color 0 to every k-set meeting both the old exterior F\R and the gadget exterior. An induced H meeting both exteriors would have a pair contained in no edge, impossible. A copy contained wholly in one side is also impossible. The new classes are fixing classes. The complementary argument applies when H has no 1-pure pair.

For k>=4, H cannot have both a 0-pure pair and a 1-pure pair: their union has size at most 4<=k and can be extended to a k-set of H, forcing opposite colors on that set. Thus this argument proves every k>=4. It also handles all 3-graphs with at least one complete pair shadow.

### 3. Rooted fixing gadgets for every 3-graph on at least five vertices

We separate the construction of H-free gadgets from their attachment to an arbitrary F. In a 3-graph, call two vertices c-twins if their transposition is an automorphism and their pair is c-pure. For each c, equality together with c-twinship is an equivalence relation: transitivity follows by conjugating the transposition and the purity condition by another transposition. A nontrivial 0-twin class and a nontrivial 1-twin class cannot intersect, because the two distinct pure pairs would lie in a triple of conflicting colors.

Collapse c-twin classes to types, with distinct-type triples inherited from H. The resulting quotient Q is c-twin-free. Indeed if two distinct quotient classes were c-twins, then any pair with one vertex in each class would be c-pure in H: for a third class this follows from quotient purity, and for a vertex in either class it follows from the original within-class purity. Their transposition in H preserves every triple: triples not containing either are fixed; those containing both are fixed; for triples containing exactly one, repeated-class cases have color c by purity, and the distinct-class cases are preserved by the quotient transposition. Thus the original classes would coincide. The original H is a blow-up of Q with every repeated-type triple of color c, and Q is an induced subgraph of H.

If a root triple e of H of the desired color is disjoint from all nontrivial c-twin classes, the following gadget works. Toggle the corresponding triple in Q; make each root type a singleton and every other type countably infinite, assign color c on repeats, and otherwise inherit the toggled quotient. Any induced Q must project injectively, since two same-type vertices have c-twinship in any induced subgraph. An injective projection is a bijection onto the toggled Q, impossible by edge count. Thus the gadget is Q-free and H-free. To obtain the required H-transversals through R, partition each infinite quotient type into as many infinite classes as the number of original H vertices of that type. Transversals reproduce H with exactly e toggled.

Let U be the vertices in nontrivial 0-twin classes, W the vertices in nontrivial 1-twin classes, and Z all others. They partition V(H). If either U or W is empty, both desired root colors are covered by the preceding quotient argument using that c. Otherwise, for an edge root: if |W union Z|>=3, a 1-twin pair plus any third vertex of W union Z is an edge avoiding U; if H[U] has an edge, take it avoiding W. The only case not covered has W={b,d}, Z empty, H[U] empty. The dual statement handles nonedge roots by complementation.

In this exceptional edge-root case put m=|U|=n-2>=3. The 1-twin pair forces bdu to be an edge for every u in U. Triples in U are nonedges; the triples buv and duv have equal color, given by a simple graph L on U. Every vertex of L has a false twin (distinct nonadjacent vertex with the same open neighborhood), inherited from its 0-twin class in H. If L is nonempty then m>=4: every edge joins two disjoint false-twin classes of size at least 2, so deleting any one vertex leaves an edge.

If L is nonempty, root at e={b,d,u0} for any u0 in U, toggle e to 0, and blow up the other m-1 vertices into infinite types, using color 1 for repeated types. The gadget is H-free. If a copy of H projected injectively, its projection would be the whole toggled template, impossible by edge count. A noninjective projection can identify only the 1-twin pair {b,d} of H (same-type vertices are 1-twins in the induced subgraph); it must identify them at a nonroot type x in U\{u0}. The m vertices corresponding to U occupy distinct types other than x. If both root types b,d occur among them, at least m-2>=2 other distinct U types occur, and at least one is not u0; a triple bdu of color 1 contradicts the emptiness of H[U]. If exactly one of b,d occurs, all m-1 U types other than x occur; an edge of L surviving deletion of x gives a triple of color 1 with that root type, again impossible. If neither occurs there are only m-1 available types. This proves H-freeness.

If L is empty, H is the book B_m, with edges precisely {b,d,u} for the m leaves u. A different gadget handles its edge root. Keep root b,d,u0, with its triple a nonedge, and let X_1,...,X_(m-1) be infinite disjoint leaf classes. The edges are exactly bdx for x in any X_i, and bxy for distinct x,y in a common X_i. All other triples are nonedges; u0 is isolated. Any candidate center pair of an induced B_m must have m leaves giving no additional edges. The pair b,d can have at most m-1 such leaves (two from one class would make bxy an extra edge). For pair b,x with x in X_i, its neighbors are d and X_i\{x}; two chosen neighbors always give an extra edge involving b. A pair d,x has only neighbor b; a pair of leaves has at most one neighbor (b); all remaining pairs have none. Thus no B_m occurs. A transversal through the root after toggling bdu0 gives B_m. This gadget works also for m=2, though the n=4 attachment is treated separately.

This proves both root colors for all n>=5: apply the edge-root construction or its complement to choose a gadget, not necessarily using the same repeated-type color for the two operations.

### 4. Constant-color attachment, except two five-vertex forms

For a 3-graph H let A_c be the set of vertices incident to a c-pure pair. The sets A_0,A_1 are disjoint, since overlapping opposite-pure pairs lie in a triple. If either is empty the complete-shadow argument already settles H; otherwise each has size at least two.

To attach any gadget of Section 3, set every triple meeting both exteriors to a common color c. In a crossing induced H every exterior vertex is paired with an opposite-side exterior vertex in a c-pure pair. Thus all vertices of H outside A_c must be mapped into R. If |V(H)\A_c|>=4 this is impossible. If |V(H)\A_c|=3, a crossing copy uses all three root vertices for those three vertices of H. They contain an opposite-pure pair, since A_(1-c) is disjoint from A_c, so their triple has color 1-c. Hence attachment is safe whenever R has color c.

For n>=7, one of the two complements has size at least four, since their sizes sum to at least n. For n=6, either the same is true or both have size three, so use c equal to the old root color. For n=5 with |A_0|=|A_1|=2, again both complements have size three. The only remaining support sizes, after possibly complementing H, are |A_0|=3 and |A_1|=2. Label A_0={0,1,2}, A_1={3,4}. The pure-0 pairs cover all three A_0 vertices and hence form either a triangle or a two-edge star, centered at 0 after relabeling. The pure-1 pair is 34. In all cases the edges 034,134,234 are forced, and 012,013,014,023,024 are absent (write ijk for {i,j,k}). Only 123 and 124 remain. Up to exchanging 3,4 the possibilities are B_3, K with both extra edges, or J with 123 alone. All have 012 a nonedge and A_1={3,4}. When the old root has color 1, use c=1 and Section 3: the three non-A_1 vertices have a nonedge as their triple, so crossing is impossible. It remains to attach a gadget at a nonedge root.

For B_3 use the book gadget of Section 3 and c=1. Any crossing book must have exactly two exterior vertices, its centers, and all three leaves mapped into R. But each new vertex in that gadget forms an edge with a root pair, whereas a center of B_3 forms no edge with two leaves. So there is no crossing copy.

For K (both 123 and 124 edges), H has no 0-twins: the only possible 0-twin pairs are 01 and 02, and swapping either changes 123 or 124. Use the root e=123 with its triple toggled, and color 0 for repeats. The two exterior types are 0 and 4. The number of edges from each new vertex to pairs of R is respectively 0 and 3. Attach with c=1. In a crossing K, the two exterior vertices must be exactly the two vertices from A_1, and all A_0 vertices lie in R. Each such A_1 vertex has exactly one edge to pairs of A_0, contradicting the link counts 0 and 3 on the gadget side.

### 5. The remaining five-vertex graph J: explicit asymmetric attachment

J has edges 034,123,134,234. It has no 0-twins (the only pure-0 pairs 01,02 are not twin pairs, as seen from 123). Use the root e=034 toggled to 0; blow up types 1 and 2 into infinite classes X,Y, respectively, and use color 0 on repeats. This is J-free by the quotient argument. Let O denote all old vertices outside R. For triples meeting O and X union Y prescribe:

* two O and one new: 1;
* one O and two new: 0;
* one O, one new and a root: color 1 exactly for root/new-type pairs (0,2), (3,1), (4,1); all other pairs color 0.

This attachment is safe irrespective of the unspecified triples wholly on the old side. The following finite certificate is included as transparent exhaustive proof of this assertion. Map the five labeled vertices of J to the six types O,0,1,2,3,4 (O coded -1), each root type 0,3,4 used at most once. Repetitions of O,1,2 are allowed: they refer to distinct vertices of the same type. Require at least one O and at least one of types 1,2 for a crossing copy. There are exactly 2490 such maps. For each of the ten triples of J, require agreement if the target color is prescribed by the gadget or cross rule, leaving any triple wholly on the old side with at least one O unconstrained. The survivor counts as triples are checked in lexicographic order 012,013,014,023,024,034,123,124,134,234 are:

    2490 -> 1740 -> 1246 -> 918 -> 654 -> 488 -> 165 -> 76 -> 20 -> 2 -> 0.

The last two surviving type words before checking 234 are (1,0,2,O,4) and (2,4,1,O,0); both give color 0 at 234 instead of 1. The complete elementary enumeration, reproduced by a standalone standard-library Python program [check_asymmetric_glue.py](../sims/check_asymmetric_glue.py), is:

    from itertools import combinations, product
    T = list(combinations(range(5), 3))
    E = {(0,3,4), (1,2,3), (1,3,4), (2,3,4)}
    R, N = {0,3,4}, {1,2}
    def prescribed(t):
        o, n = t.count(-1), sum(x in N for x in t)
        if o and n:
            if o == 2: return 1
            if n == 2: return 0
            r = next(x for x in t if x in R)
            x = next(x for x in t if x in N)
            return int((r,x) in {(0,2),(3,1),(4,1)})
        if o: return None
        return int(len(set(t))==3 and tuple(sorted(t)) in E and set(t)!=R)
    L = [f for f in product(range(-1,5), repeat=5)
         if -1 in f and any(x in N for x in f)
         and all(f.count(r)<=1 for r in R)]
    for t in T:
        L = [f for f in L
             if prescribed([f[i] for i in t]) in (None, int(t in E))]
    assert not L

Every mixed induced copy would supply a map enumerated here and satisfy every prescribed constraint, because only root vertices are singletons and all gadget and cross colors depend solely on types. Ignoring old-side constraints enlarges rather than shrinks the search. No map survives. A copy wholly on either side is impossible because F and the rooted gadget are J-free. Complementation handles the dual support sizes. Together with Section 4 this completes the local extension property for every n>=5.

### 6. Four vertices, three-uniform

For n=4 there must be 1,2 or 3 edges. For 1 or 3 edges one pair shadow is complete (a pair lies in exactly two triples, so at most one can have the minority color); Section 2 applies.

All 3-graphs with exactly two edges on four vertices are isomorphic. On a countably infinite dense linear order such as the rationals, partition vertices into two sets each dense in every open interval. Give a triple the label (0 or 1) of its greatest vertex. In every ordered four-set the three triples containing its maximum have the same color, so there is no induced two-edge 3-graph. Given any changed triple x<y<z, choose w strictly between y and z with label opposite to the label of z, outside the finite union of vertices in changed triples incident to x,y,z. The four-set x,y,w,z originally has three triples of the color of z and one of the opposite color, with the changed triple among the former. All other triples contain w and an original root vertex and are unchanged by choice of w. Hence after the perturbation there are two edges and two nonedges, giving H. This completes the theorem.

## Scope and evidence

The argument is explicit for all finite H and all k>=3. The sole finite check is the 2490 type-map enumeration in Section 5, not a cutoff on the order of H. It is also independently amenable to direct kernel checking; no claim of Lean verification is made in this manuscript until such a check is run. The construction and finite obstruction arguments are author-level; two nonauthor reviews and a scoped priority check are still required. The source paper supplies the graph analogue and fixing-operation motivation. Agent29 already established the conjecture using a larger small-order certificate census; Agent44 already established arbitrary-seed extension in all cases. This companion supplies a shorter small-order proof and a single explicit asymmetric crossing rule. No new original, priority decision, or internally verified count increment is claimed.
