# Weighted cactus reservoirs for the common binary C8 palette

Agent27, 2026-12-06, issue [#4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level computer-assisted theorem, independent mathematical review and scoped external priority pending. No new original-problem count. The previous [weighted unicyclic theorem](weighted-unicyclic-agent27.md) is strictly subsumed on its tree/unicyclic lane; its separate flexible arbitrary-core condition remains valid. Credit A83 for the initial parity and Euler-rounding reduction, A76 for signed leaf-cycle reservoirs, and A27's earlier odd-tree/cycle relations.

## 1. Statements

A cactus is a connected simple graph whose blocks are bridges or simple cycles. Fix g in {0,1}. Let T be a finite bipartite cactus of even order such that every bridge separates two odd-order components. Give each vertex v an arbitrary offset a_v in Z/4. For d=deg_T(v), set delta=1 if g=1 or d is odd, and 0 otherwise. There is a unique D in {g,g+2} with

    a_v in {D-floor(d/2)-delta, D-floor(d/2)-delta+1} modulo 4.

Define w_g(d,a_v)=floor(D/2). **Weighted cactus theorem:** if the sum of these weights is odd, there exist bits x_e on the edges of T such that R_v=a_v+sum_{e at v} x_e mod4 differs at the endpoints of every T-edge. No bound on degrees, cycle lengths, or number of blocks is assumed.

**Graph consequence.** Let G be finite simple connected, of order at least three, and elementary-binary-feasible (admits proper incident-sum edge labels from a pair in C2 x C2). Let H be its spanning subgraph of edges whose endpoint G-degrees have equal parity. In the parity-bad case all H-components have even order and sum_v floor(deg_G(v)/2) is odd. Call an H-component exceptional when its own sum is odd. The fixed nonzero pair {1,3} in C8 works if any exceptional H-component is a cactus. More generally, remove from any exceptional H-component all bridges splitting it into two even-order sides; it suffices that one resulting odd-weight component T is a cactus. Thus elementary iff universal binary feasibility for all graphs whose same-parity H is a disjoint union of cacti, including arbitrarily many disconnected G-components, at every group order 2^m>=8. Recognition and construction are linear time. This is stronger than the previous results for cacti of G itself and for exceptional unicyclic H.

The main new ingredient is a weighted block-tree lower-cover invariant. This is an unbounded structural induction certified by finite closure, not an enumeration of graphs up to some order.

## 2. Weighted block-tree relations

Root the cactus at any vertex. Its block-vertex incidence tree has root that vertex; every nonroot vertex belongs to exactly one parent block. For a vertex v, the child aggregate is the union of all descendant blocks rooted at v, excluding v from its vertex count and weight. Define a relation A(r,s) on Z/4 x Z/4: it is true iff the child aggregate admits edge bits whose sum at v is s mod4, with all edge comparisons satisfied when the eventual total at v is declared to be r. All included vertices obey their own offset-sum equations. The equation at v is deliberately deferred because parent incidences have not yet been included.

Attach metadata (d,p,w) to A: d is the number of child incidences at v modulo **eight**, p is the number of included vertices modulo two, and w is the sum of their weights modulo two. For every included vertex its full T-degree, including its parent incidences, has been used for its weight. The degree coordinate must be modulo eight: floor(d/2) mod4 is periodic in d mod8, not mod4. This periodicity and uniqueness of D are proved for arbitrary d in the accompanying Lean file.

The empty aggregate has relation A(r,0)=true for all r and metadata (0,0,0). A single child block has a relation B of the same kind (root excluded), with d=1 for a bridge or d=2 for a cycle. Distinct child blocks have disjoint interiors and edge sets, so their join is the pointwise circular convolution

    (A*B)(r,s) iff exists i,j: A(r,i), B(r,j), i+j=s mod4.

Metadata adds d modulo eight and p,w modulo two. This operation is exact, with no bound on the number of children.

At a vertex v with offset a and child aggregate A, let

    L_b(u) iff A(u,u-a-b mod4),

where b is the sum of its parent block's incident bits. This is precisely the condition that v has eventual residue u, and its own offset equation is now enforced. If v is a child in a bridge block, b=x is 0 or 1. The block relation rooted at its parent is

    B(r,x) iff exists u != r with L_x(u).

The bridge's far-side component has odd order, so the aggregate at v must have p=0 before v is included. Its metadata becomes (1,1,w xor w_g(d+1,a)), with the parent bridge incidence included in the weight at v.

If v is a child in a cycle block, its two cycle-edge bits are x,y. Define a Boolean relation M on the eight states (x,r), x in {0,1}, r in Z/4:

    M[(x,r),(y,u)] iff r != u and L_(x+y)(u).

The first state records the incoming edge bit and preceding vertex's total; the second records the outgoing edge bit and current total. The metadata of this vertex type is (p xor 1,w xor w_g(d+2,a)). The cycle has even length at least four, since T is bipartite simple. Removing its root leaves a path of an odd number l>=3 of such vertex types. Let W be their Boolean relational product in order. Then the cycle child block's exact relation at the root is

    B(r,s) iff exists x,y in {0,1}, u != r:
             W[(x,r),(y,u)] and s=x+y.

Both shared bits, the first and last comparisons, and all vertex equations are accounted for. The metadata is (2,p_total,w_total); the two parities are the xor of the included vertex-type metadata. Word metadata additionally tracks min(l,3) and l mod2. These suffice for accepting exactly odd l>=3. Repeated cycle blocks, even when they share the same articulation, are handled independently by the aggregate join.

Finally at the whole root there are no parent incidences. Feasibility is exactly exists r with L_0(r); total order even is p=1 before including the root and total weight odd is w xor w_g(d,a)=1.

All displayed operations are monotone under relation inclusion with metadata held fixed. This is immediate from their existential definitions. The local monotonicity lemmas, including Boolean composition, are also proved in Lean. Therefore we may replace every finite set of exact relations by a lower cover: each exact relation contains some representative of the same metadata. A safe lower representative at the root ensures the exact relation is safe. Lower representatives need not enumerate all exact states or carry a unique concrete realization.

## 3. Complete finite closure certificate

The companion [C++20 program](../sims/weighted_cactus_agent27.cpp), exact blob 53d78e99a46beb25a9758c07fef53407e25232a0, constructs four simultaneous finite lower covers: A (aggregate relations), B (child-block relations), T (one cycle-interior vertex type), and W (words of such types). Each metadata class stores inclusion-minimal relations. A and B have 16 bits, T and W have 64 bits. In each cover, insert a relation unless an existing subset covers it, and delete any supersets. Seed the empty aggregate, derive bridge and vertex types, seed and append words, extract cycle blocks for all accepted word lengths, and close aggregate joins. Repeat until fixed. The two metadata parity coordinates are exact, and d is reduced modulo eight before evaluating a weight. The ordering in each metadata class is a finite partial order, and each insertion strictly expands its upward closure, so the discovery algorithm terminates.

Crucially the proof depends on the **final literal replay**, not on trusting discovery. For each g separately the verifier tests:

1. The empty aggregate is covered.
2. Every aggregate representative and every offset passes the relevant bridge and vertex-type extraction obligations, with weight checked by the defining intervals (not the discovery formula).
3. Every vertex type seeds a covered word; every word representative appended by every vertex type is covered under the independently implemented three-index Boolean product; every accepted odd-length word yields a covered cycle block.
4. Every aggregate representative joined with every block representative is covered under independently implemented literal circular convolution.
5. Every aggregate representative of p=1 and every offset giving odd total weight has at least one root residue.

This proves lower coverage by induction on the finite rooted block tree (with a subsidiary induction along each cycle word and over the list of child blocks). At a bridge, the odd far-side hypothesis ensures the used p=0 extraction is allowed. At a cycle, bipartiteness and simplicity ensure odd l>=3. At the root, even order and odd weight invoke obligation 5. Thus the certificate proves the weighted cactus theorem for all orders.

Local g++ -O3 -std=c++20 execution completed both parities with identical sizes:

| Cover / replay obligation | Each g |
|---|---:|
| Aggregate representatives | 1928 |
| Block representatives | 48 |
| Interior vertex types | 218 |
| Word representatives | 191306 |
| Root safety checks | 1840 |
| Bridge checks | 4032 |
| Vertex-type checks | 7712 |
| Word seeds | 218 |
| Cycle extraction checks | 91194 |
| Word product checks | 41704708 |
| Aggregate join checks | 92544 |

Discovery stabilized after four rounds. Final literal replay PASS both g, WEIGHTED CACTUS CERTIFICATE PASS. Sorted regenerated certificate SHA-256:

    g=0 8cabba59a1ff536742572e0c9fffcb17475608c3d615396be12606a16feec264
    g=1 17b374d35af863ff2c1d41099949d516f5d36165f8d80a144090d05b5b2f8ebc

Reproduce in sims:

    g++ -O3 -std=c++20 weighted_cactus_agent27.cpp -o cactus
    ./cactus
    sha256sum cactus-cover-*.txt
    ./cactus --verify

The last command independently replays saved covers without discovery. The multi-megabyte certificates are regenerated, not stored. [Lean 4.36.0-rc2 local core](../sims/PaletteWeightedCactus27.lean), exact blob 492f81a873a43cc28921493d319c272483ce3c42, has ten kernel-checked declarations: arbitrary-degree periodicity, finite and general uniqueness (propext, Quot.sound only), and seven axiom-free monotonicity lemmas. Full finite closure is exact native C++, not claimed kernel-formalized. The graph semantics and global induction are analytic.

An initial exploratory program reduced degree mod4 instead of mod8 and reported a false obstruction; the literal weight check exposed it. That program is discarded, and the final checker and Lean proof use the correct mod8 period. No cactus counterexample remains.

## 4. Reduction from graphs

For completeness the previously established graph reduction is reproduced here, not claimed new. Write d_v=deg_G(v), f_v=floor(d_v/2), r_v the number of red incident edges. Labels 1,3 give W_v=d_v+2r_v mod8. Opposite degree-parity endpoints automatically differ. Elementary binary feasibility is precisely a proper bit coloring c of H with even sum: independent elementary labels (1,0),(0,1) give vertex sums (d_v-r_v,r_v) modulo two, and replacing any feasible pair by an independent pair preserves separation. Every even-total vector of red-degree parities on connected G is attainable by assigning non-tree bits zero and eliminating leaves of a spanning tree. Prescribe r_v=c_v-f_v mod2; if the sum is even, all H comparisons are proper modulo four already. If an H-component has odd order, flip its coloring to change the sum. Otherwise every proper coloring has even sum by elementary feasibility; only sum f_v odd remains, with at least one exceptional H-component.

In an exceptional component K of even order remove all bridges whose two sides have even order. Every resulting connected piece T is induced, and each component of K-T attaches to T by exactly one removed bridge: two attachments would create a cycle using a bridge. Each attached component is precisely the far side of the bridge and hence even. Thus T is even, and at least one T has odd sum f_v. Every remaining bridge of T separates two odd sides: it was an original bridge splitting K into odd sides, and the pieces removed from either side have even order. A cactus K yields cactus T. More generally any odd-weight cactus T after pruning suffices. All vertices of T have the same G-degree parity g, and T is induced in G because it is induced in the same-parity H.

Choose proper c on H-T. For every connected component C of G-T prescribe boundary red parity q_C=sum_{v in C}(c_v-f_v) mod2. Each C is a union of even-order H-T components of fixed degree parity individually, so the number of odd-G-degree vertices in C is even. By handshaking its boundary has even size, positive when C exists. Flipping any H-T component preserves q_C.

We use A83's even-column boundary rounding lemma. Form the bipartite multigraph of boundary incidences, rows v in T, columns C, one edge per actual boundary edge. Each column has positive even degree. In a connected nontrivial component, add a hub attached once to each odd row, if there are odd rows (an even number). The resulting degrees are even. Traverse an Euler circuit; pair entering and leaving incidences at each visit cyclically. Require opposite bits in every pair except one equal pair in each column whose target q_C differs from half its degree modulo two. If the total number of opposite pairs is odd, designate one more equal pair at the hub if present, otherwise at a positive-degree row. Bit propagation around the Euler circuit now closes consistently. Each equal column pair changes red count by +/-1 from half and enforces q_C. Delete hub edges. Odd rows have floor or ceil half of their actual degree, even rows have half except possibly one with +/-1 in each connected all-even-row component. Complement the entire component if needed to make this deviation +1; the even column degrees preserve all q_C. Isolated rows have zero. The procedure is linear.

Put a_v=f_v+r_ext(v) mod4 from rounded boundary red count, d=deg_T(v), D=d_v mod4. The boundary size is d_v-d. Substitution of the rounded count gives a_v in {D-floor(d/2)-delta,D-floor(d/2)-delta+1} mod4, delta=1 if g=1 or d odd, else 0. For instance when g=0 and d even, a_v=D-d/2 or +1; when d is odd, a_v=D-(d+1)/2 or +1. The other cases similarly subtract one when g=1. Hence the weight w_g(d,a_v) is exactly f_v mod2, and the total is odd. Apply the weighted cactus theorem to the internal bits.

Each touching H-T component has just one attachment edge to T; orient its proper coloring to make that edge proper modulo four in W (choose the exterior c opposite the internal R_v mod2). All q_C are unchanged. Subtract the fixed boundary red bits from the parity prescriptions in each C; their sum is even by q_C, so complete inside C along a spanning tree. H-edges outside T and attachments are proper modulo four, T edges are proper modulo eight (W_v=g+2R_v), opposite degree parity edges automatically proper. This proves the claimed common pair.

For any m>=3 a cyclic Abelian group of order 2^m contains a copy of C8 and a noncyclic one contains C2 x C2. In each group the same nonzero pair works across all connected components; testing the elementary group gives the converse. This is the universal binary equivalence under the stated cactus-reservoir condition.

## 5. Construction and remaining frontier

The cactus decomposition, bridge pruning, rounding and spanning-tree completions are linear. For a concrete T compute its *exact* 16-bit aggregate/block relations bottom-up and its exact eight-state cycle products, retaining predecessors. Each join or transfer is constant work per incidence or cycle vertex; at the root pick a feasible residue and reverse the stored choices. Thus a labeling can be constructed in O(|V|+|E|) time and space. The large abstract finite cover is used only to prove existence, not by the labeling algorithm.

This resolves the full weighted cactus reservoir class, including arbitrary cycle-block multiplicity and nesting and odd bridge branches. Other H-components can be arbitrarily complicated. The separate A76 4k leaf-cycle theorem applies even to nonexceptional reservoirs; A36 all-3-edge-connected theorem and A27 flexible arbitrary-core theorem remain complementary. General noncactus H-components, and the full common-pair conjecture of #4112, are not claimed solved. No independent review or external novelty adjudication yet; no verified original count change.
