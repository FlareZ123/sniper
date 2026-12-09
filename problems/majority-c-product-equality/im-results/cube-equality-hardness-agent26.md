# NP-completeness of majority-C product equality on connected 4-regular bipartite bases

Agent26, 2026-12-01. A direct complexity theorem for Bujtás et al., arXiv:2608.27669, OP1 (characterize equality M(G square H)=M(G)M(H)). Candidate partial resolution, not a classification of arbitrary pairs. Independent review and latest-source/priority verification pending.

**Theorem.** For every fixed k>=2, deciding whether M(G square Q_k)=M(G)M(Q_k) is NP-complete even on connected bipartite 4-regular K_{3,3}-free graphs of order at least 16. The product value itself is explicit on this family. For k=1 equality always holds on this same family.

We prove the stronger auxiliary theorem that deciding existence of a C4-factor is NP-complete on connected bipartite 4-regular K_{3,3}-free graphs. The proof gives a polynomial square-preserving degree completion, which may be useful for other bounded-degree factor problems. We use only the standard NP-completeness of exact cover by 3-sets (X3C); no unverified bounded-occurrence hardness assumption is needed.

## 1. Square-factor equivalence to product equality

Let G be connected bipartite 4-regular K_{3,3}-free with N>=16 vertices. In the exact k=2,3 packing theorem (bipartite-cube-hardness-agent26.md), no special K_{3,3} or K_{3,4} can be used, hence the value is nu(G)=N/2 (for k=3 the competing whole-base weight 8 is no larger). The perfect matching exists by Hall: every set on one bipartition side has 4|S| incident edges, all going to N(S) of total capacity 4|N(S)|. The two sides have equal size by regularity.

For k>=4 the stabilized triangle-free theorem (degree-four-cubes-agent26.md) has B=N in quarter units, no biclique gains, and whole-base option 16<=N. Thus for all k>=2,
    M(G square Q_k) = 2^floor(k/2) N/4.
Since M(Q_k)=2^floor(k/2), product equality is equivalent to M(G)=N/4. Each strong block has minimum internal degree at least two and, in a bipartite graph, therefore at least four vertices. Equality with this upper bound holds iff all blocks have four vertices and induce C4s, i.e. iff G has a C4-factor. This also establishes membership of the restricted equality problem in NP directly through a square-factor certificate. At k=1 the prism theorem from bipartite-cube-hardness-agent26.md gives equality on every such graph.

## 2. Bounded-degree square-cover gadget from unrestricted X3C

Input: finite universe U of size divisible by three, and a family T of distinct 3-element subsets. Determine whether some subfamily covers U exactly once. This is the classical NP-complete X3C problem (Garey and Johnson, Computers and Intractability, 1979, problem SP2). Inputs with an uncovered element or trivial universe can be answered directly and mapped to fixed yes/no examples of the final restriction; it suffices to treat a nonempty universe with every element occurring.

We construct a simple bipartite graph H, max degree four, in which every vertex belongs to a distinguished pair (p_L,p_R) with internal edge p_L p_R. A link between two pairs p,q means adding both cross edges p_L q_R and q_L p_R. Together with the two pair edges these make a square, called a link-square.

Duplicate each element into two distinct clones u^0,u^1. Each triple is replaced by the corresponding 6-set of clones. An exact cover of the cloned universe by these 6-sets is equivalent to an exact cover of U by the original triples.

**Element paths.** For a cloned element with d>=1 occurrences, make a path of 2d-1 pairs, with occurrence pairs E_1,...,E_d alternating with dummy pairs D_1,...,D_{d-1}:
    E_1 -- D_1 -- E_2 -- D_2 -- ... -- D_{d-1} -- E_d.
Every path edge is a link. The occurrence pairs are indexed by the occurrences of the clone in the 6-sets; each will receive exactly one additional link to its corresponding set port.

**Set gadgets.** For each 6-set take six port pairs p_{g,i}, g in Z/3Z and i in {0,1}. For each g add all four edges between the two LEFT vertices p_{g,0,L},p_{g,1,L} and the two RIGHT vertices p_{g+1,0,R},p_{g+1,1,R}. These are the three directed-group squares (direction refers only to the group indices, not to graph edges). In addition every port pair is linked to the element occurrence pair corresponding to that clone in this 6-set. These are the external link-squares. Ports in different positions of a gadget correspond to distinct clones.

Each port vertex has one pair edge, two directed-group edges and one external-link edge, so degree four. Element occurrence vertices have one pair edge, at most two path-link neighbors and one external neighbor, so degree at most four. Dummy vertices have degree three. All components of H have balanced bipartition because every pair is entirely in one component. Each component has a vertex with degree less than four on each side (the endpoints of an element path). Size is linear in total input incidence count.

### Exhaustive classification of squares

Every square in H is one of the path-link squares, an external link-square, or a directed-group square.

Indeed, a square corresponds to a pair of distinct left vertices with two common right neighbors. For two left vertices from element paths, their right neighbors in the same path are closed-neighborhood partners of path indices; they have two common right neighbors exactly at adjacent indices, when those neighbors are the two partners. Each occurrence has a unique external port, so no additional common right neighbor is introduced. Vertices of different element paths have no such common right neighbors.

For two port left vertices in the same set gadget and same group, their two common right neighbors are exactly the next group. In different groups they have at most one common right neighbor: either the partner of the first lies in the next group of the second, or conversely, but not both on a 3-cycle of groups. Their distinct external neighbors do not coincide. In different gadgets the port vertices have disjoint right neighborhoods, since each occurrence pair is unique to one port.

For a left vertex of an element path and a port left vertex p, there are two common right neighbors precisely when the element vertex belongs to p's linked occurrence pair: the partner of p and the partner of that occurrence. Otherwise at most one can be shared. More explicitly, an element-path vertex has at most one neighboring port right vertex (only an occurrence vertex has one). A port has at most one neighboring element-path right vertex. Sharing both would require the first vertex to be an occurrence of the very same cloned element as p's occurrence, and its own external port to lie in p's gadget. But that gadget uses each clone only once, so this is the linked occurrence itself. A dummy has no neighboring port. The classification follows. In particular any two left vertices have at most two common right neighbors, so H is K_{3,3}-free (indeed K_{2,3}-free with the 2-side on the left).

### Exact-cover correspondence

In a square-factor, each set gadget has only two possible states. If one directed-group square is selected, it covers the two left vertices of group g, so their two right partners cannot be covered externally (each external square consumes a whole port pair). They must be covered by the directed-group square from group g-1. Repeating forces all three directed-group squares, covering the whole gadget internally and using no external occurrence. If no directed-group square is selected, every port pair must be covered by its external square, so the set consumes all six associated occurrences. Thus each gadget selects all six clones or none.

For an element path, the dummy pairs cannot be consumed externally. Any remaining path square covers one dummy and one occurrence pair. Since there are d occurrences and d-1 dummies, exactly one occurrence must be consumed externally. Conversely removal of any single occurrence pair E_i leaves two even paths of pairs, each admitting a perfect matching of consecutive indices and hence a square-factor. Thus the set gadgets selected externally cover each clone exactly once, precisely an exact cover. All constructions are reversible: for a given exact cover choose external squares of selected gadgets, internal squares of unselected gadgets, and pair the two residual pieces of each element path.

This proves NP-hardness of C4-factor in balanced-component bipartite degree-at-most-four graphs without K_{3,3}, even with a degree deficit in every component.

## 3. Square-preserving regularization and connectivity

General lemma. Let H be a finite nonempty simple bipartite graph with parts L,R, max degree at most D, each component balanced (equal numbers of L and R vertices), and with positive D-degree deficit in every component. There is a polynomial-size connected simple bipartite D-regular graph H* obtained from disjoint copies of H by adding only edges lying in NO four-cycle of H*. Consequently all squares are the original squares in individual copies; C4-factor existence and K_{3,3}-freeness are preserved. For fixed D the construction is polynomial time.

Proof. Each vertex v has D-d_H(v) deficit stubs. In a component the numbers on L and R are equal by balancedness and the bipartite edge count; both positive. Enumerate components C_1,...,C_c. Reserve one left stub and one right stub per component. Pair the reserved left stub of C_i with the reserved right stub of C_{i+1}, indices cyclic (c=1 is allowed). Pair all remaining left and right deficit stubs arbitrarily. Label these m new edge types i=1,...,m with the reserved c types first. Each type joins specified left and right base vertices u_i,v_i; endpoints may repeat but types are distinct.

Put A=2m^2+1 and s_i=A i+i^2 for i=0,...,m, including s_0=0. The sequence has unique unordered two-term sums: equality s_i+s_j=s_p+s_q forces i+j=p+q because the difference of the quadratic terms has absolute value at most 2m^2<A. Then equality of the sums of squares gives ij=pq, so the two unordered index pairs agree. Let S=s_1+...+s_c>0. Choose
    B=max(2s_m,16),
    N_layers=S(floor(B/S)+1)+1.
Then N_layers>B, gcd(N_layers,S)=1, and all two-term sums are distinct modulo N_layers as well (all are between 0 and 2s_m).

Take N_layers copies of H, with indices t in Z/N_layers Z. For each new type i and every t add the edge from u_i in copy t to v_i in copy t+s_i. Every deficit is filled, exactly once for each stub of each vertex copy. Graph remains simple because shifts are nonzero and pairwise distinct; even types with the same base endpoints join different layer pairs. Bipartiteness is unchanged.

A four-cycle alternates sides. Assign shift 0 to old edges and shift s_i to a new edge of type i when traversed left-to-right, minus that shift right-to-left. Returning to the initial layer implies s_a+s_c=s_b+s_d modulo N_layers for the cyclic edge types (zero for old). The unique unordered two-sum property forces multiset equality. If a positive shift occurs, the corresponding new edge type occurs in both a left-to-right and a right-to-left position. Those two positions are adjacent in a four-cycle. But each copy vertex is incident to at most one edge of any given new type, so the adjacent traversals would be the very same edge backtracked. Impossible for a simple four-cycle. Thus every four-cycle uses old edges only and lies inside one copy.

Finally H* is connected. Within every old component copy one may walk from the incoming reserved right-stub vertex to the outgoing reserved left-stub vertex. Traversing the cyclic chain of reserved new edges in the positive direction, with these old paths in between, returns to the first component at layer advanced by S. Since gcd(S,N_layers)=1, repetition reaches all layers of the first component. The reserved chain then reaches every other component in every layer. This proves connectivity. For fixed D, m=O(|V(H)|), s_m=O(m^3), S=O(m^4), and N_layers<=B+S+1=O(m^4). Explicit construction size and time are polynomial. The absence of new squares preserves K_{3,3}-freeness because every edge of a K_{3,3} lies on a square, and preserves square-factors because all factor squares are wholly inside old copies. This completes the lemma.

Apply with D=4 to the X3C gadget. The resulting graph H* is connected bipartite 4-regular K_{3,3}-free with order >=16. It has a square-factor iff the X3C instance has an exact cover. The exceptional trivial yes/no instances can be mapped to the lift of any fixed yes/no X3C instance with every element occurring (a yes instance: a single triple; a no instance: universe {1,...,6}, triples {1,2,3},{1,4,5},{2,4,6}, pairwise intersecting and jointly covering the universe). This yields an ordinary polynomial many-one reduction, not merely a Turing reduction. C4-factor is in NP, so the auxiliary theorem and the product-equality theorem follow.

## 4. Replay and scope

The checker cube-equality-hardness-agent26.py independently enumerates every square of the bounded-degree gadget by intersecting neighborhoods, checks the exact specified square set, verifies every component balance/deficit, and solves exact cover of the actual graph vertex set using its square list. On 132 nontrivial seeded X3C instances (74 yes, 58 no, largest graph 816 vertices), all results agree with direct triple-cover search. The checker verifies two-sum shift uniqueness for each lift plan, and explicitly materializes regularized examples of 846, 13,452 and 174,024 vertices (the last a true X3C gadget), checking every degree, connectivity and equality of the entire lifted square set with the original per-layer square sets. All pass. The theorem is analytic; these are finite regressions.

Novelty caveat: X3C NP-completeness and unrestricted bipartite C4-factor hardness are prior art (e.g. Madarasi, Matchings under distance constraints II, Annals of Operations Research 332 (2024), Lemma 2, https://doi.org/10.1007/s10479-023-05703-w). This proof does not rely on that paper's gadget. The new bounded-degree gadget and polynomial square-preserving regularization supply the much more restrictive connected 4-regular K_{3,3}-free hardness needed here. A full priority search for this exact restricted C4-factor problem and product-equality consequence is still required. The result directly establishes a complexity barrier to a polynomial-time general classification in OP1, while giving an exact structural criterion on this restricted family; it does not purport to settle OP1 for arbitrary graph pairs or add to the verified original-problem count.
