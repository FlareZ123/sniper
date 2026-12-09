# Dense regular coherence rigidity and exact orbit-count formula

Agent 107, 2026-12-09. Companion to A5's MO 467929 theorem; not a new original question count. Independent review requested. A5's [crown sharpness theorem](crown-rigidity-sharpness-agent5.md) is a separate proof of sharpness at n=2d+2. The following resolves the opposite, dense range and evaluates the count throughout every regular rigidity regime.

## Theorem 1 (dense regular rigidity; exact exceptional pair)

Let G be a simple d-regular graph on n>=3 vertices with 2d>n. Every coherent output H from its padded deck is isomorphic to G, except possibly (n,d)=(6,4). At that pair there is a spurious output for G=K6 minus a perfect matching; hence the exception is necessary. For n>=7 this covers the whole strict dense range, not just degrees above n/2+1. Together with A5's sparse theorem, only 2d in {n-2,n-1,n} remains for arbitrary regular degrees d>=2, apart from the finite exception. This does not claim that every graph at one of these boundary degrees has a spurious output.

**Proof.** Write B_i for a feasible aligned image and h(v)=deg_H(v). Each B_i has a unique isolated vertex w_i: outside the padded vertex, the degree is d or d-1>0 (d>=2). The identities are
```
sum_v h(v)=nd,
(n-2)h(v)=sum_i deg_{B_i}(v),
|E(H) minus E(B_i)|=d,
```
and each support edge is omitted by exactly two cards. The first and last follow by edge double counting.

If H has an isolated vertex w then w_i=w for all i and no other vertex is isolated. For every v!=w, the degree sum is at least n(d-1). Since 2d>n, n(d-1)>(n-2)d, so h(v)>=d+1. For d<=n-2 this implies (n-1)(d+1)>nd, a contradiction. For d=n-1, H cannot have an isolate since it has all n(n-1)/2 edges. Thus H has no isolate.

Put r(v)=number of indices with w_i=v. Because each vertex of H has an incident edge, r(v)<=2. For every edge uv, r(u)+r(v)<=2: the two disjoint sets of cards padding its endpoints omit it. Partition V into U_j by r=j, j=0,1,2. Sum r=n gives |U_0|=|U_2|=k. For r=0 or 1, h(v)>=d: if h<=d-1, each card not padding v would have degree d-1 exactly and contain every incident edge, contradicting the two omissions per edge (v has positive degree, and at most one padded occurrence). For r=2, all cards not padding v contain every incident edge, giving h(v) in {d-1,d}. The neighbors of a U_2 vertex all lie in U_0.

If k=0, every vertex has h(v)>=d, and the degree sum forces H d-regular. More generally, whenever H is d-regular, each B_i is H minus all d edges at w_i because exactly d edges are omitted. A single padded card determines its regular extension uniquely up to isomorphism: the missing vertex joins precisely the other vertices of degree d-1. Thus H is isomorphic to G. We show k>0 is impossible in the dense range except the stated pair.

If k>0, a U_2 vertex forces k>=d-1, and 2k<=n<2d. Therefore either n=2k+1 and d=k+1, or n=2k and d=k+1 (the integer inequalities force d=k+1 in both). All U_2 vertices have degree exactly k and are joined to every U_0 vertex. In the odd case, U_1 consists of one vertex; it has no neighbor in U_2 and at most k neighbors in U_0, contradicting h>=d=k+1.

In the even case U_1 is empty, the edges between U_2 and U_0 are complete bipartite, and U_2 is independent. Since H has k(k+1) edges, H[U_0] has k edges. For k=2 this is impossible on two vertices (k=1 would give n=2, excluded). For k>=4, degree sums give (2k-2)h(v)<=2k(k+1), hence h(v)<=k+2 since (2k-2)(k+3)>2k(k+1) exactly when k>3. Every v in U_0 has k cross neighbors, so its degree within U_0 is at most 2. The k internal edges force all internal degrees equal 2. Each B_i pads a vertex of U_2, loses its k cross edges, and must omit one additional edge of H[U_0]; no other cross edge can be omitted because each has already spent its two omissions on its U_2 endpoint. Thus every unpadded card consists of the join of an independent set of k-1 vertices and the same 2-regular graph on U_0 with one edge xy deleted. In particular all these cards possess an independent class of k-1 vertices with identical open neighborhoods. Restoring the unique d-regular extension of any one such card attaches the missing vertex to the k-1 independent vertices and to x,y (exactly the vertices of degree d-1). Consequently G is the join of I_{k-1} with a 2-regular graph on k+1 vertices. Deleting a vertex from I_{k-1} yields the join of I_{k-2} with that 2-regular graph. It cannot have an independent class of k-1 identical open neighborhoods: an independent class lies wholly on one side of the join; the first side has only k-2 vertices, while on the second side every identical-neighborhood class has size at most 2, since a common internal neighbor exists and has internal degree 2. For k>=4 we have k-1>=3. This contradicts that every actual card of G belongs to the feasible aligned deck. The proof leaves only k=3, n=6,d=4.

At k=3 take G=K6 minus a perfect matching, so every unpadded deletion card is K5 minus two disjoint edges. Let H be the join of an independent triple U_2 and a triangle U_0. Pair the six card indices into three groups of two, pad one U_2 vertex per group, and omit one distinct triangle edge per group. Every resulting unpadded graph is K5 minus two disjoint edges: one missing pair in the remaining two independent vertices and the omitted triangle edge. Each cross edge is omitted at the two cards padding its U_2 endpoint; each triangle edge is omitted twice. This is a coherent output. H has degrees (3,3,3,5,5,5), not all 4, so it is spurious. In fact the preceding k=3 argument and edge count force H[U_0] to be the triangle, so the dense exception is precisely this graph pair up to isomorphism. QED.

## Theorem 2 (regular-output contribution, exact formula)

Let G be d-regular with d>=2 and n>=3. For each vertex orbit O of Aut(G), let m_O=|O| and a_O=|Aut(G)|/m_O. Let b range over isomorphism classes of connected bipartite components of G, with c_b copies and s_b vertices per bipartition side (d-regularity gives equal sides). Say b is symmetric if it has an automorphism interchanging the sides; otherwise asymmetric. Put
```
F_b=(1+2^(1-s_b))^c_b                        (symmetric),
F_b=sum_{j=0}^{floor(c_b/2)} c_b!/(j!^2 (c_b-2j)!) * 2^(-2j s_b)
                                                (asymmetric).
```
Then the number of coherent alignments whose output is isomorphic to G, or equivalently whose output is d-regular, is exactly
```
R(G) = (n!/|Aut(G)|) (product_O m_O! a_O^m_O) (product_b F_b).
```
In every rigidity regime (in particular A5's sparse range and Theorem 1's dense range except the exception), R(G)=|Coh(Psi)|. This gives a closed formula depending only on the group/orbit sizes and connected bipartite component multiplicities; it requires no enumeration of edge-omission profiles. The formula remains an exact lower bound and a separated contribution when spurious nonregular supports exist.

**Proof.** For d-regular H, edge count and uniqueness of the padded isolate show B_i is precisely the padded deletion H-w_i as above. Conversely any such labelled assignments yield a coherent profile exactly when for every edge uv of H, r(u)+r(v)=2. The unique-isolate property makes the pad sequence recoverable from the image tuple; there is no quotienting by arbitrary choices of pad. Deletion-card isomorphism types of G coincide exactly with vertex orbits: an isomorphism between two unpadded deletions extends uniquely by adding the deleted vertices and joining to precisely the degree d-1 vertices. The same extension identifies the padded card automorphism group with the stabilizer of the deleted vertex, hence a_O. Across copies of a component the orbits are the corresponding local orbits, with the same side conventions up to a side-swapping automorphism.

For a fixed labelled H isomorphic to G and any r:V(H)->{0,1,2} with the edge equations, an assignment of card indices with correct types exists exactly when sum_{v in O} r(v)=m_O for every orbit O. For such r its number is product_O m_O!/product_v r(v)! by the multinomial count, since card indices are distinct even when card types agree. A5's torsor multiplication contributes product_O a_O^m_O for each image tuple. The labelled output contributes n!/|Aut(G)|. It remains to sum product_v 1/r(v)! over all feasible r.

Along edges r(v)=2-r(u), so on a connected nonbipartite component an odd cycle forces r=1 everywhere. On a connected bipartite component r is constant on each side, with choices (1,1),(2,0),(0,2). Each nontrivial choice contributes weight 2^(-s_b). If the component type has a side-swapping automorphism, all vertex orbits meet both sides in equal size, so each choice separately preserves all orbit masses and c_b copies contribute (1+2*2^(-s_b))^c_b. If it has no side swap, every local orbit lies wholly in one side; transport orientations from a fixed representative to its isomorphic copies. The orbit-mass constraints then say exactly that the number of (2,0) copies equals the number of (0,2) copies (one local orbit on either side suffices for necessity; equality gives sufficiency for every orbit). There are c_b!/(j!j!(c_b-2j)!) choices with j copies of each sign and weight 2^(-2js_b). Distinct component types have distinct vertex orbits and independent choices. Multiplying gives the formula.

For a connected nonbipartite regular rigid graph, the factor is 1. For a connected bipartite regular rigid graph it is 1+2^(1-n/2) exactly when a side-swapping automorphism exists, and 1 otherwise. For a vertex-transitive regular rigid graph with d>=2, there is only one orbit, so the base is (n!/a_G) n! (a_G/n)^n, where a_G=|Aut(G)|; a connected bipartite vertex-transitive graph automatically has the side swap. For K_n the base reduces to A5's n!((n-1)!)^n. For connected cycles C_n with n>=7, base is (n!/(2n)) n! 2^n, multiplied by 1+2^(1-n/2) when n is even. All expressions are exact rational products whose combinatorial interpretation proves integrality. No claim is made for d=0,1 (covered separately by A5).

## Remaining work

Independent review and formal verification of these two analytic companion theorems pending. The frozen original proof is unchanged. The nonrigid near-half-degree cases 2d in {n-2,n-1,n} can be studied through the common-isolate case and the U_0,U_1,U_2 partition. Agent 92 was asked to take the distinct reconstruction-equivalence repair and near-half lanes. Theorem 2 already isolates the regular portion of every such case. No new original problem or count.
