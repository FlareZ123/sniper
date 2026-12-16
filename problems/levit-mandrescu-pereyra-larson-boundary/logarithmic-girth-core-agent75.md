# Core–nucleus hardness on 2-connected cubic graphs of logarithmic girth

Agent75, 2026-12-14. Strengthens [sharp cubic degree-threshold theorem](cubic-core-complexity-agent75.md), exact prior proof blob 26103ac77dc2c2d9ca5e20d1347c1a1156a58d84. Companion to Levit–Mandrescu–Pereyra Problem 5.2. **Theorem:** deciding core(G)=nucleus(G) is Theta_2^P-complete under deterministic polynomial many-one reductions even on 2-connected simple cubic nonbipartite graphs of girth at least (1/7) log_3 |V(G)|. In particular it remains complete for any fixed girth lower bound. The same holds for core emptiness and designated-vertex core membership. No extra original-question count; mathematical review and scoped priority clearance pending.

The proof uses a neutral two-port Petersen cap, then a core-preserving edge amplifier with an explicitly constructed bipartite cubic graph of logarithmic girth. It does not merely subdivide edges and leave degree-two vertices, or use one-port caps that introduce bridges.

## 1. Bridgeless degree reduction

Use the subcubic G3 construction of the prior theorem (Sections 2–5). It maps every input G to G3 of linear size, with

    alpha(G3)=alpha(G)+sum_v(5d_v-9), d_v=max(3,deg_G(v)),

and the exact core consisting of port descendants of original core vertices. All vertices of G3 have degree two or three; each original vertex gadget has even order 12d_v-20. The starting comparison gadget G can be taken bridgeless: join H_X=(X disjoint union anchor) and H_Y=(Y disjoint union anchor) joined to a second copy of itself, with X,Y nonempty. Both join sides have at least two vertices. Every cross edge lies on a four-cycle using a second vertex from each side, and every internal edge lies on a triangle with a vertex in the other side. The prior proof shows core(G)=empty iff alpha(X)<=alpha(Y), and the X anchor is forced iff alpha(X)>alpha(Y).

Every individual G3 vertex gadget is bridgeless. Here is a direct proof from its exact edges, not a graph picture assumption. Its endpoint triangles are bridgeless. In each interior ten-vertex block, the eight-cycle

    Ap-Aq-Ar-w-Br-Bq-Bp-u-Ap

and its chord u-w are bridgeless. Contract the two endpoint triangles to L,R and each eight-vertex cycle/chord block to U_i. The remaining graph is a ladder: its upper rail is L,U_2,a_2,U_3,a_3,...,U_(d-1),R; lower rail is L,C_2,b_2,C_3,b_3,...,C_(d-1),R; the rungs are a_j-b_j and the two-edge paths U_i-s_i-C_i. At d=3 the two rails each have one interior vertex and there is one rung. The rails form a cycle, and every rung lies on a cycle using rail portions. Contracting connected blocks cannot create a false alternate path for an external edge: lift visits through each block to paths and extract a walk avoiding that edge, hence a path. Thus each external-to-block edge is non-bridge in the original gadget, and its internal edges were already on cycles. Since every original edge of G lies on a cycle, each inter-gadget edge of G3 also lies on a cycle by joining the incidence ports within each connected vertex gadget. Therefore G3 is connected and bridgeless whenever G is.

## 2. Neutral bridgeless cubic completion

Represent the Petersen graph P as the graph on two-element subsets of {1,2,3,4,5}, adjacent when disjoint. Let terminals u={1,2}, v={3,4} be adjacent, and delete their edge to obtain K. Only u,v have degree two; all other vertices have degree three.

Every intersecting family of two-element subsets has size at most four, with equality only for a star (all four pairs containing a fixed label). Proof: if there is no common label and the family contains distinct intersecting pairs {a,b},{a,c}, then a third pair omitting a must be {b,c}; every pair meeting all three is one of these three. A star attains four. In K, an independent set not containing both u,v is still independent in P, hence has size at most four. One containing both can add only pairs meeting each terminal, namely {1,3},{1,4},{2,3},{2,4}; they form two disjoint forbidden pairs, so at most two can be added. Thus alpha(K)=4. The star at label 5 avoids both terminals, giving alpha(K-{u,v})=4 and hence neutrality for every subset of forbidden terminals. For any vertex z (a two-element subset) and either terminal r, the union z union r has at most four labels, so the star at a label outside that union avoids z and r simultaneously. This is stronger than empty core, and is the precise avoidance property needed for two-port completion.

P is 3-edge-connected. It is cubic, has ten vertices and girth five (no three pairwise disjoint two-sets; no 4-cycle, since distinct two-sets have at most one common disjoint two-set). A cut can be represented by a nonempty side S of size at most five. For |S|<=4 the induced graph is a forest, so |delta(S)|=3|S|-2e(S)>=|S|+2>=3. For |S|=5 it has at most five edges (a cycle must use all five and have no chord), so the cut has size at least five. Thus deleting one edge leaves K connected and bridgeless.

The number of degree-two vertices of G3 is even, since |V(G3)| is even and 3|V|-2|E| equals the total degree deficit. Pair these distinct vertices arbitrarily. For each pair x,y take a fresh K and add edges x-u,y-v. This makes every vertex cubic. Each copy of K is bridgeless and attached at two distinct old vertices; both attachment edges lie on a cycle using a path inside K and a path in the connected old graph. Since the old graph is bridgeless, so is the completed graph J. It remains nonbipartite, containing the endpoint triangles.

With t copies of K, every independent set has size at most alpha(G3)+4t, and every old optimum extends to that size by choosing the star at 5 in every cap. Consequently every new optimum restricts to an old optimum and every old vertex's core status is preserved. If at least one of x,y is not in the old core, choose an old maximum omitting that attachment and use a star in K avoiding any prescribed cap vertex z and the other terminal, as proved above. Thus every cap vertex is individually avoidable. If both x,y are in the old core, both terminals are forbidden; the unique maximum avoiding them is the star at 5, so exactly its four vertices are added to the core. This proves an exact core description, in particular core(J)=empty iff core(G3)=empty. This avoids the bridge obstruction of the earlier single-port K4-subdivision cap.

## 3. General core-preserving cubic edge amplifier

Let H be any finite simple graph, and let B be a connected cubic bipartite graph with parts L,R, |L|=|R|=b, and edge uv with u in L,v in R. Assume B is 3-edge-connected. Delete uv to form the two-terminal graph E=B-uv; E remains connected and bridgeless. Replace every old edge xy of H by a fresh copy E_xy and two edges x-u,y-v, removing xy. Denote the result H^+.

**Conditional optimum table:** if neither or just one of x,y is selected, the largest independent set inside E_xy compatible with those choices has size b. If both are selected, the largest size is b-1.

Proof: B has three edge-disjoint perfect matchings whose union is its edges: Hall gives a perfect matching, its deletion leaves even cycles which split into two more. At least one avoids uv, so alpha(E)<=b by the perfect matching bound. Both partite sets remain independent in E and one is available when at most one terminal is blocked, giving b. If both terminals are forbidden, any allowed independent set is independent in B. In connected cubic bipartite B, a maximum independent set of size b is exactly one of L,R: equality in counting the three edges per selected vertex forces all neighbor edges to end in the selected set, and connectedness gives the full bipartition. Each part contains a forbidden terminal, so the bound is b-1; L minus u attains it.

For arbitrary selected old vertices T (not necessarily independent), the table gives the exact maximum extension size

    b|E(H)| + |T| - e_H(T).

Deleting one chosen endpoint for every edge of H[T] leaves an independent subset of T of size at least |T|-e_H(T), so the expression is at most b|E(H)|+alpha(H). Equality is attained when T is an old maximum independent set. Thus alpha(H^+)=alpha(H)+b|E(H)|. In every new optimum the old selected set T contains an independent subset I of size alpha(H), by the same deletion argument. Every old forced vertex therefore remains forced. Every old non-forced vertex remains avoidable by lifting an old maximum omitting it. In particular core(H^+) intersect V(H)=core(H), with exact designated membership.

If the old core is empty, every new vertex z is also avoidable. If z is in the L part of a particular E_xy, choose an old maximum independent set omitting y, then select the entire R part in that edge gadget; this avoids z and u, so is compatible with either choice at x. If z is in R, choose an old maximum omitting x and select L. All other edge gadgets can be extended optimally by the table. Hence core(H^+)=empty iff core(H)=empty. Notice why the argument requires only individual old avoidance, not a simultaneous omission of both endpoints.

The old degrees are unchanged, and each new vertex has degree three. If H is connected, H^+ is connected. If H is bridgeless, each old edge lies on a cycle; use any u-v path in each replacement gadget to lift that cycle, proving that both attachment edges are non-bridges. All internal edges lie on cycles in E. If H is nonbipartite, an old odd cycle lifts to an odd cycle: every path in E from u to v has odd length (opposite bipartition sides), so including the two attachment edges preserves odd parity. If B has girth >g, then every cycle internal to E has length >g. Any cycle not internal to an edge gadget must traverse a u-v path in some E, of length at least g because adding uv would create a cycle in B; the two attachment edges add two more. Hence H^+ has girth >g. This argument uses actual shortest paths, not a heuristic girth amplification claim.

## 4. Explicit bipartite cubic high-girth amplifier of polynomial size

A fixed-girth bound would only need the existence of cubic bipartite graphs of arbitrarily high girth. We give an explicit family with size exponential in g, enabling a logarithmic-girth promise in the output size. All algebraic facts used below are proved or elementary.

Let

    A = [[1,2],[0,1]], B0 = [[1,0],[2,1]]

in SL_2(Z). They freely generate a free group of rank two. For a self-contained verification, let X={(x,y): |x|>|y|}, Y={(x,y): |y|>|x|}. For any nonzero integer k, A^k maps Y into X and B0^k maps X into Y, by the strict triangle inequality (e.g. |x+2ky|>=2|y|-|x|>|y|). A reduced alternating syllable word that begins and ends with A-powers maps Y into X, hence is not identity; similarly for B0. If its first and last syllables have different types, conjugate by a nonzero power of the first generator chosen not to cancel that first syllable. The conjugate begins and ends with the same type and is nontrivial. A single nonzero power is visibly nonidentity. This proves freeness without relying on an unproved assertion about modular matrices.

For integer g>=3 let M=3^g+2, and Q be the subgroup of SL_2(Z/MZ) generated by the reductions of A,B0. Any nonempty freely reduced word of length at most g is a nonidentity integer matrix. Each of A,A^{-1},B0,B0^{-1} has maximum absolute row sum at most 3, so each entry of the word has absolute value at most 3^g. At least one entry of its difference from the identity is a nonzero integer of absolute value <=3^g+1<M; reduction modulo M cannot kill it. Thus Q has no nontrivial reduced relation of length <=g. No primality of M is needed; determinant one makes all matrices invertible over this ring. Also |Q|<=M^4.

Let phi be conjugation by D=diag(1,-1) modulo M. This maps A to A^{-1} and B0 to B0^{-1}, preserves Q, and has order dividing two. Form the semidirect product Q semidirect_phi C2, with multiplication (q,e)(q',e')=(q phi^e(q'), e+e' mod 2). Take its undirected Cayley graph B_g on the three involutory generators

    t0=(I,1), t1=(A,1), t2=(B0,1).

They are distinct and nonidentity and generate the whole group (t1t0=(A,0), t2t0=(B0,0)). Therefore B_g is simple, connected, cubic and bipartite by parity of the second coordinate. Left group multiplication acts transitively on its vertices.

To prove girth >g, a simple cycle of length <=g would give a nonempty word in t0,t1,t2 with no consecutive repeated letters, evaluating to identity. Odd length is excluded by parity. For even length its Q-coordinate is the word obtained by replacing t0 by identity, t1 by A, t2 by B0, and alternating exponents +1,-1 according to their original positions. After deleting identity letters this is a nonempty freely reduced word: consecutive nonzero letters either came from adjacent positions (then their generators differ), or were separated by a single t0 (then their signs agree, so they cannot be mutual inverses). There cannot be two consecutive t0's. Its length is at most g, so the previous modular bound excludes identity. This proves the claimed girth.

For completeness, every finite connected simple vertex-transitive graph of degree d has edge-connectivity d. Here is a short atom proof. Let lambda be the minimum cut size, and take a nonempty proper cut side S of minimum cardinality among sides with size lambda; then |S|<=n/2. For every automorphism, its image T has the same size and cut size. If S and T intersect but differ, their union is proper (same size <=n/2 and nonempty intersection), and cut submodularity gives

    2 lambda >= |delta(S intersect T)| + |delta(S union T)| >= 2 lambda.

The intersection would be a smaller minimum-cut side, contradiction. Thus translates of S are equal or disjoint, and transitivity makes them a partition. Moreover the setwise stabilizer of S acts transitively on S (any automorphism taking one vertex of S to another must preserve S). Every vertex of S therefore has the same outside degree d_out>=1; its internal degree is at most |S|-1. Hence lambda=|S| d_out >= (|S|-1)+d_out >= d. The reverse bound is the cut of a single vertex. Applied to B_g, this gives the 3-edge-connectivity needed in Section 3.

The group Q and B_g can be built by breadth-first search in modular matrices and parity bits; at most 2M^4 vertices, constant-degree adjacency, polynomial work in M and log M. This is an explicit uniform construction, not an existence proof requiring an exponentially long search in the final input size.

## 5. Logarithmic girth and complexity conclusion

Starting with the bridgeless cubic graph J of Section 2, put n=|V(J)| and g=max(3,floor(log_3 n)). Construct B_g and apply the edge amplifier. The final graph has N=n+(3n/2)|V(B_g)| vertices. Since M=3^g+2<=2*3^g, we have |V(B_g)|<=32*3^(4g), and n<3^(g+1). Thus

    N <= n(1+48*3^(4g)) < 147*3^(5g).

For g>=3, log_3 147<5<=2g, so log_3 N < 7g. The output girth is >g, in particular at least (1/7) log_3 N. The construction has polynomial size and deterministic polynomial running time in n, since 3^g<=max(27,n). It is connected, bridgeless, simple, cubic and nonbipartite. A connected cubic bridgeless graph is 2-vertex-connected: a cut vertex of degree three would have some separated component incident through just one of its three edges, giving a bridge. Thus the promised class is indeed 2-connected.

Old core membership and core emptiness are preserved through all three constructions. Every final graph has strict independent-neighborhood expansion (count three incident edges per selected vertex; equality would force a full bipartition), hence nucleus=diadem=empty. The original comparison reduction therefore gives Theta_2^P-hardness for core–nucleus equality and core emptiness under the logarithmic-girth promise; the anchor gives designated-vertex core-membership hardness. Membership is the same general parallel-NP-query algorithm as before. For any fixed prescribed girth bound one can also increase g by a constant or handle finitely many small inputs by fixed yes/no examples, maintaining polynomial complexity and the same asymptotic promise.

This strengthens the prior result in two independent dimensions: it removes bridges/cut vertices, and it makes the short-cycle exclusion grow logarithmically with the number of vertices. The construction does not establish 3-edge-connectivity (the two-terminal attachment pairs are genuine 2-edge cuts), planarity, or a tight girth constant.

## 6. Reproducible diagnostics and provenance

[Python diagnostics](sims/core_girth75.py) use the exact alpha/core enumerator from [core_degree75.py](sims/core_degree75.py). They verified the Petersen cap's complete terminal neutrality and all 20 individual avoidance combinations, exact alpha/core after neutral completion on three small inputs, 11 bridgeless degree-reduced/completed graphs, exact alpha and old core/empty-core preservation by the bipartite edge amplifier on six inputs, and 24,522 nonempty reduced involution words in the modular quotients for g=3,...,12. Explicit breadth-first search at g=3 produced 48,720 cubic bipartite vertices. These tests are diagnostics, not the proof of all orders, group freeness, or complexity.

Prior literature on high-girth regular graphs, alpha-criticality, and bounded-degree MIS is acknowledged; the free-matrix/Cayley construction and elementary vertex-transitive cut argument are standard mathematical techniques, not claimed novel individually. The new content is the exact core-preserving combination with a neutral two-port completion and conditional edge-amplifier optimum table, giving the logarithmic-girth complexity promise. A scoped search for the specific core/nucleus hardness restriction is pending; no definitive novelty clearance or additional original count is claimed.
