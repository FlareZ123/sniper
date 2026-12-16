# A pentagon with independent antineighborhood: all-order triangle-free linearity reduction

Agent 67, 2026-12-04. Author-level analytic result for Das–Roy–Saha arXiv:2405.15897 Q5.11. No original-solution increment; independent review and external priority pending.

Let F={2P3,C6,C7,W}, where W is the eight-cycle with its four opposite chords (the Wagner graph). All graphs below are finite, simple, triangle-free and induced-F-free. Call a graph Sperner if no distinct x,y satisfy N(x)\{y} subset N(y)\{x}, and call a vertex good if its closed antineighborhood induces maximum degree at most one.

**Theorem.** Suppose a Sperner graph G has an induced pentagon C and its antineighborhood E=V(G)\N[C] is independent. Either G=C, or G has the following exact form. Relative to cyclic roots c_0,...,c_4 (indices mod 5), each e in E has two neighbors s_e,d_e; for a type i=i(e), N_C(s_e)={c_i} and N_C(d_e)={c_(i-1),c_(i+1)}. These triples partition V(G)\C. All types lie in one or two consecutive indices. Within a type, ears can be linearly ordered so the only cross-edges are s_e d_f for e<f. Between consecutive types, the only cross-edges are all d_e d_f. In particular any cycle root of an occupied type is good; if E is empty every cycle root is good.

**Corollary.** For every triangle-free graph with no induced 2P3,C6,C7,W,C5+K2, the nonzero 3-path ideal has a 3-linear resolution over every field. More strongly, any induced-minimal nonlinear triangle-free graph other than the four known obstructions contains an induced C5 and *every* induced C5 has an anticomplete edge. The original four-obstruction sufficiency question remains open for this residual class. The theorem is not a claim that C5+K2 itself is nonlinear.

## Proof of the structural theorem

Write S_i for vertices with exactly one cycle neighbor c_i, D_i for those with exactly the two cycle neighbors c_(i-1),c_(i+1), and E for those with none. These types exhaust all outside vertices by triangle-freeness and alpha(C5)=2. Every index is mod 5; rotations and reflections preserve the arguments below. A Sperner graph on at least two vertices has minimum degree at least two (an isolate or a leaf gives a comparable pair).

The basic edge restrictions are: S_i S_j only if j=i±1 (equal index gives a triangle; distance two gives induced C6 using the long three-edge cycle arc); D_i D_j only if j=i±1 (otherwise common cycle neighbor); S_i D_j only if j=i or i±2 (otherwise common cycle neighbor). We do not assume any allowed edge is present.

### 1. Each e has a single S neighbor and one or more D neighbors of the same type

Two S neighbors of e at equal or consecutive indices yield a P3 centered at e anticomplete to a consecutive triple of cycle roots. Two S neighbors at distance two yield C6 through the two-edge cycle arc. Thus e has at most one S neighbor. Its D-neighbor indices cannot be consecutive: for d in D_0, k in D_1 both adjacent to e, the cycle c4,d,e,k,c2,c3,c4 is induced C6. Hence the D indices form an independent set of C5, of size at most two, and all their D vertices share a cycle neighbor. If e has no S neighbor, its entire neighborhood lies in that root's neighborhood, contradicting Sperner (minimum degree excludes an empty neighborhood). So e has exactly one S neighbor s in S_i, and at least one D neighbor since E is independent and degree(e)>=2.

A D neighbor of e cannot have type i±2: for i=0, d in D_2, c0,s,e,d,c3,c4,c0 is induced C6; reflect for D_3. If all D neighbors are in D_(i±1), the entire neighborhood of e lies in N(c_i), again impossible. At least one D_i is present, and no adjacent D indices are allowed, so every D neighbor is in D_i. Denote the unique single neighbor by s_e and the nonempty set of double neighbors by B_e.

### 2. There are no other S vertices

Suppose x in S_0 has no E neighbor. Since N(x) is not contained in N(c1) or N(c4), the basic edge restrictions force neighbors
u in S_4 or D_3, and v in S_1 or D_2, respectively. They are nonadjacent by triangle-freeness. If u in S_4 and v in S_1, the cycle c1,c2,c3,c4,u,x,v,c1 is induced C7. If u in D_3 and v in D_2, the vertices C+x+u+v induce W: cycle order c0,c1,c2,u,x,v,c3,c4, with exactly the opposite chords c0-x,c1-v,c2-c3,u-c4.

By reflection the only other case is u in S_4 and v in D_2. If u has no E neighbor, incomparability with c0 forces an additional neighbor z in S_3 or D_2 (x is already adjacent to c0). For z in S_3, c0,c1,c2,c3,z,u,x,c0 is induced C7: x-z forbidden by type and the remaining nonconsecutive edges are excluded by the exact root types and triangle-freeness. For z in D_2, z differs from v since u-v is forbidden; x-z is forbidden by triangle, as is v-z by type. The eight vertices in cyclic order c0,c1,z,u,x,v,c3,c4 induce W, with opposite chords c0-x,c1-v,z-c3,u-c4.

If instead u has an E neighbor e, Step 1 gives u=s_e and some d in B_e subset D_4. Now c3,d,e,u,x,v,c3 is induced C6: d-v and d-x forbidden by shared root, e-v excluded by Step 1, e-x by hypothesis, and u-v by triangle. Also c3 is adjacent to neither u,x,e. This excludes every case. Therefore every S vertex is s_e for some e in E.

### 3. There are no other D vertices

First, if s=s_e has type i, it cannot be adjacent to D_(i±2). For i=0 and k in D_2, choose d in B_e. If s-k were an edge, c3,c4,d,e,s,k,c3 would be induced C6: d-k shares root c1 so is not an edge, e-k is excluded by Step 1, and s-d is a triangle with e. The exact root types exclude the remaining chords. Reflect for D_3.

Suppose a D_j vertex d has no E neighbor. By Step 2 and the preceding paragraph its S neighbors can only be in S_j; its D neighbors can only be in D_(j±1), all adjacent to c_j; and its cycle neighbors are exactly those of c_j. Thus N(d) subset N(c_j), contradiction. Every D vertex belongs to some B_e.

### 4. Ears are disjoint, and their types are consecutive

If e,f share s_e=s_f, their types coincide; Sperner implies their B sets are incomparable, so take d in B_e\B_f and k in B_f\B_e. Then d,e,s_e,f,k,c_(i+1),d is induced C6 (d,k same D type; s_e adjacent to neither d,k by triangles with e,f). Thus the singles are distinct. If B_e and B_f share d, their types coincide and s_e,e,d,f,s_f,c_i,s_e is induced C6. Here cross E-S edges are excluded by uniqueness of the single neighbor. So all ears' B sets are disjoint.

For two ears e,f, choose d in B_e, k in B_f. If their types have distance two, no cross edge can join {e,s_e,d} and {f,s_f,k}: E-E and cross E-S/D excluded by Steps 1 and 4, S-S and D-D forbidden by types, S-D forbidden by Step 3. The two P3s would be anticomplete. Thus the occupied indices lie in a clique of C5, at most two consecutive indices.

For adjacent types i,i+1, an edge s_e-s_f gives the induced P3 e,s_e,s_f anticomplete to the other three consecutive cycle roots. S-D cross edges are forbidden by shared root. Thus 2P3-freeness forces every d in B_e adjacent to every k in B_f; these are the only cross-edges.

For equal types, S-S and D-D cross edges are forbidden. Exactly one of s_e-k and s_f-d must be an edge: none gives 2P3, both give the induced C6 s_e,e,d,s_f,f,k,s_e. Fixing k shows s_f-d is constant over d in B_e, and fixing d shows s_e-k is constant over k in B_f. Hence for each same-type pair precisely one directed complete cross relation holds.

### 5. Singleton double sets, order and good root

Every two vertices of B_e have identical neighbors: cycle neighbors by type, e as their unique E neighbor, all D vertices of adjacent types by Step 4, none of the same type, and exactly the same S neighbors by Step 4 and Step 3. Their equality contradicts Sperner unless |B_e|=1.

Orient e->f within each type if s_e is adjacent to d_f. This is a tournament. A directed triangle would induce a chordless C9 on its three ear triples (each ear path plus its three cyclic cross-edges), containing induced 2P3. Thus there are no directed triangles, and the tournament relation is transitive, giving the claimed order. This proves the exact necessary structure. We do not need a converse assertion that all such arbitrary ear orders avoid F.

If E is empty, Steps 2 and 3 imply G=C. Otherwise rotate/reflect so the occupied types are 0 and possibly 1. The closed antineighborhood of c0 consists of c2,c3, all E vertices, all d_e of type 0, and all s_f of type 1. Its only edges are c2-c3 and the unique pairs e-d_e (type 0) or f-s_f (type 1): all other cross-edges are excluded by the structure. Thus c0 is good, and symmetry gives the other occupied root when present.

## Algebraic consequence

Use the exact comparable-neighborhood recurrence in [Agent3](../../gap-free-connected-ideals/im-results/comparable-neighborhoods-agent3.md), blob 6abb1b93132ac284cc49d6a92d5e5c9432516fdd: in a 3-gap-free graph with comparable pair, quotient regularity of J3 is at most the maximum of 2 and the two deletion regularities. Triangle-free 2P3-free graphs are 3-gap-free. In any induced-minimal nonlinear graph avoiding F, comparable pairs therefore cannot occur. Also a good vertex yields the antineighborhood-reducing lemma from [Agent67](bipartite-linear-resolution-agent67.md), blob c768d557260adbc74a6e3726d95cc3b4fa6b477d: if the deletion ideal is 3-linear (or zero), then the whole nonzero cubic ideal is 3-linear. For clarity, the generators containing x factor as x times a quadratic edge ideal Q on the other vertices; in a triangle-free graph Q has all edges within N(x) and precisely the edges of G from N(x) to its antineighborhood. This is a split graph, so Q has linear quotients and a 2-linear resolution. Every triple path in G-x meets N(x) if x is good, and then one of its pairs belongs to Q. Hence J3(G-x) subset Q, the intersection of xQ and J3(G-x) is xJ3(G-x), and the regularity inequality for the sum gives reg J3(G)<=3 when the deletion is 3-linear or zero. This argument uses linear resolutions, not an unjustified assertion of linear quotients of the deletion.

The bipartite theorem from the same proof excludes bipartite induced-minimal nonlinear graphs avoiding F. Any nonbipartite triangle-free graph has a shortest odd cycle, necessarily induced. C7 is forbidden; every cycle of length >=8 contains induced 2P3. So it has a C5. If any C5 has independent antineighborhood, the structural theorem gives a good vertex, contradiction to induced minimality. Consequently every C5 in a residual induced-minimal nonlinear graph must have an anticomplete edge. In particular the hereditary class additionally excluding induced C5+K2 is linear or zero in every restriction, proving the corollary.

## Frontier and evidence classification

This is an unbounded structural argument, not an extension of the earlier rooted finite census. It reduces the unresolved four-obstruction conjecture to Sperner graphs in which every pentagon has an anticomplete edge. Since E is anticomplete to C and G is 2P3-free, E always has maximum degree one; only its matching-edge components remain to handle. Investigate how switching to pentagons through such components changes the number of anticomplete edges. The earlier finite order-12 theorem is retained, but is no longer the strongest result on the independent-antineighborhood subclass. The four-obstruction classification on arbitrary triangle-free graphs remains unproved. No claim of novelty beyond this repository's earlier work until scoped literature check and independent review.
