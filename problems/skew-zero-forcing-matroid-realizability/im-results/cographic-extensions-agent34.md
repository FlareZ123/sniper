# Disconnected all-star cographic classification and multipartite corollary

Agent34, 2026-12-02. Candidate analytic restricted classification, independent review and external priority pending. Builds on cographic-hamiltonian-agent34.md.

## 1. Complete component-pairing theorem

Let H be a disjoint union of connected simple graphs H_i of order at least 3 such that each cographic matroid is simple and every vertex star is a circuit-flat (e.g. all H_i are 3-connected). Isolated vertices can be discarded. Then M(H)* is SZF-realizable iff the components can be partitioned into singleton and unordered pairs satisfying the conditions below.

A singleton must satisfy the Hamiltonian-reflection theorem in cographic-hamiltonian-agent34.md. For a pair A,B, orders must agree, say n. Choose Hamiltonian cycles with vertices a_i,b_j and edges s_i^A=a_i a_(i+1), s_j^B=b_j b_(j+1). Choose maps p,q, modulo n, of either form:
- p(i)=k-i, q(j)=k-j;
- p(i)=i+k, q(j)=j-k-1.

Define representative r_(a_i)=s_(p(i))^B and r_(b_j)=s_(q(j))^A. For every circuit-flat bond of A, its intersection with S_A must consist of exactly two edges s_x^A,s_y^A and b_(q^-1(x)) b_(q^-1(y)) must be an edge of B. Analogously for every circuit-flat bond of B with the inverse p and an edge of A. These conditions suffice. All realizing row matrices arise from such a partition and these choices, up to choices of the mandatory star representatives.

Equivalently form the component compatibility graph: a component has a loop iff standalone-realizable, two distinct components joined iff their pair is compatible. The full matroid realizes iff a matching of distinct components covers every vertex without a loop (unmatched looped components realize singly). Once compatibility is computed, this last decision is polynomial by maximum-weight matching, with edge weight the number of unlooped endpoints. This theorem also applies to direct sums of 3-connected planar graphic matroids via duality, including primal graphs formed by gluing blocks at cut vertices. Coloops may be added/deleted with empty rows.

## 2. Necessity

Let R be any symmetric cyclic row realization containing every mandatory circuit-flat. Select distinct edge representatives r_v of all stars globally. Put S={r_v}. For each edge uv, R_uv intersects S in precisely {r_u,r_v}; this is the same exact incidence count as in the connected theorem. For each vertex v, R_(r_v)=delta(v) therefore implies exactly two S edges at v, so S is a spanning 2-factor across H.

Cyclicity forces r_u,r_v to lie on the same S-cycle for every edge uv: otherwise the endpoints of r_u remain connected along the rest of its S-cycle, outside R_uv, contradicting cyclicity in the cographic matroid. Hence all representatives of vertices of any connected component A lie on one S-cycle in some component B. Call this target cycle T(A).

Take any S-cycle T in A. Each of its edges e is the selected representative r_v of a vertex v somewhere. Since R_e=delta(v) and its selected neighbors are r_u,r_w for endpoints u,w in A, those edges belong to T(A), so v lies in the component B containing T(A). Because all representatives of B lie on one S-cycle, and one lies in T, T(B)=T. Thus every edge of every S-cycle in A represents a vertex of the same B and all representatives of B lie on that one cycle T. There cannot be two different S-cycles in A. Consequently each component has one Hamiltonian S-cycle, the induced component map A->B is an involution, and for paired distinct components their orders agree.

For e=uv in A, all S edges except r_u,r_v lie outside R_e. All vertices in every component except B are connected within their intact S-cycles. Cyclicity thus prohibits R_e from containing edges in those components. In B, deleting r_u,r_v leaves two spanning paths; exactly as before, cyclicity forces the row to be the full cut between these paths, with no internal edge. In particular every row crosses only to the uniquely paired component; no additional cross-component edges can occur.

For A=B use the connected result. Otherwise write p,q for the representative permutations as stated. Symmetry of star rows gives
{q(p(i)),q(p(i)+1)}={i-1,i}, and {p(q(j)),p(q(j)+1)}={j-1,j}.
Surjectivity of p implies q preserves adjacent index pairs, hence is a dihedral permutation. Similarly p is dihedral. If q(j)=j+l, the first identity forces p(i)=i-l-1; if q(j)=l-j, it forces p(i)=l-i (n>=3 eliminates the other cyclic ordering). This is exactly the two stated forms. Finally, all rows are two-path cuts, so mandatory bonds need exactly the stated coverage.

## 3. Sufficiency

Construct rows within singleton components by their connected witness. In a paired component, for e=uv of A let R_e be the cut in B defined by S_B minus {r_u,r_v}; construct rows from B to A analogously, all other entries zero. The rows are bonds and cyclic. Star rows correct by the displayed composition identities. To check cross symmetry, use the two abstract circles with integer vertex positions. The isometry J:A-circle->B-circle sends i to p(i)+1/2, reflection or rotation; its inverse sends j to q(j)+1/2. For e of A and f of B, f in R_e iff endpoints of f alternate with J(e); applying J^-1 gives iff e in R_f. Coverage is exactly the mandatory-bond condition. The cyclic-row criterion then realizes the full binary matroid. This proves both directions without assuming direct-sum cancellation.

## 4. Explicit planar repair with 24 ground elements

Graphs on vertices 0..6 (edge order as displayed):
A = 03,05,06,12,15,16,24,26,34,35,45,46.
B = 03,04,06,13,15,16,23,24,25,35,36,46.
Both are simple 3-connected planar graphs (can check directly by deleting <=2 vertices and planar embedding; replay verifies). A has two nonstar flat bonds, cuts of {0,3,4,5} and {0,3,5}. B has one, cut of {0,4,6}. All others are stars. This small enumeration can be checked by listing connected bridgeless induced sides of size 3 or 4; size 2 is not bridgeless.

A does not realize. Its six Hamiltonian orders starting at 0, with second vertex smaller than last, are below; for each the two sets of reflection parameters k that cover the two nonstar bonds are listed (h denotes the odd half-turn, whose edge-index shift is 3). The sets never intersect:
- (0,3,4,2,6,1,5): {2,4,h} vs {0,5}.
- (0,3,4,5,1,2,6): {1,5,6,h} vs empty.
- (0,3,4,6,2,1,5): {4,5,h} vs {0,1}.
- (0,3,5,1,2,4,6): empty vs {0,4,5,h}.
- (0,3,5,4,2,1,6): {1,2} vs {4,5,h}.
- (0,5,3,4,2,1,6): {2,4} vs {0,5,h}.
The list is exhaustible by following the three neighbors of vertex 0 and checking successive adjacency and closure. Each parameter set follows from the two required cycle-edge indices and inverse-map adjacency.

But pair A,B using S_A=(0,3,5,4,2,1,6), S_B=(0,4,2,3,5,1,6), p(i)=i+3, q(j)=j-4. Direct cross-row verification (edge indices 0-based in order above):
A->B:
[4,8,9]; [3,5,8,9]; [0,3,6,9,10]; [1,7,11]; [0,5,7,10]; [6,7,8]; [0,1,2]; [1,6,8,11]; [2,3,4,10,11]; [3,4,5]; [2,5,10,11]; [0,2,6,8,11].
B->A:
[2,4,6,11]; [3,6,7]; [6,8,10,11]; [1,2,8,9]; [0,8,9]; [1,4,9,10]; [2,5,7,11]; [3,4,5]; [0,1,5,7,11]; [0,1,2]; [2,4,8,10]; [3,7,8,10,11].
They are transposes, cuts with connected sides, and cover all 17 required flat bonds. Thus M(A)* fails but M(A)* direct sum M(B)* realizes. This gives another graphic block-repair example through plane duals, with both primal cyclic blocks 3-connected, unlike the earlier mixed-paged construction. The pair theorem identifies all possible repairs within the all-star class, not only this example.

## 5. Exact 3-connected complete multipartite cographic classification

Let H=K_(a1,...,ak) with n vertices and n-max(a_i)>=3 (equivalently 3-connected in this family). Then M(H)* realizes exactly in the following cases:
- n=4 or 5;
- n=6 and max(a_i)=3.

In particular the six-vertex positives are K3,3, K3,2,1, K3,1,1,1. No n>=7 example.

Proof. Hamiltonicity necessary implies max(a_i)<=floor(n/2), because vertices in a part cannot be adjacent along the cycle. Every graph with this inequality and n<=6 in the listed positive cases has an explicit Hamiltonian order by alternating the largest part with the remaining vertices (for n=5 with max part 2, put the two vertices of each size-two part in different nonconsecutive positions; for complete graph any order). In a simple complete multipartite induced subgraph, connected bridgeless iff singleton, at least three nonempty parts, or exactly two parts each of size >=2. For n<=5 a nonstar bond would need both sides of size >=3, impossible. For n=6 and a part of size 3, a nonstar bond would require two induced triangles, impossible to split three same-part vertices between them. Thus only stars mandatory in these cases and the Hamiltonian reflection realizes them.

For n=6 and all parts size <=2, write r for number of size-two parts. The number of three-vertex sides with both sides triangles is 2^r * binom(6-2r,3-r), equal to 20,12,8,8 as r=0,1,2,3. Each side defines a circuit-flat bond. If a Hamiltonian cycle supported realization, all these sides would be consecutive triples on that cycle (exactly two boundary edges), but there are only six consecutive triples. Contradiction.

For n>=7 and k=2, Hamiltonicity forces equal parts t>=4. Each choice of two vertices from each part gives a bridgeless four-vertex side with bridgeless complement, hence a mandatory bond. There are binom(t,2)^2>2t=n such sides, but only n consecutive four-vertex intervals along a Hamiltonian cycle. Contradiction (complementary sides counted separately, which is valid because both would need be intervals).

For k>=3 merge the smallest two parts repeatedly while more than three remain. Their sum <=floor(n/2), because they are at most the average pair size when k>=4. We obtain three nonempty merged parts a<=b<=c<=floor(n/2), with original H a supergraph of the resulting complete tripartite graph. If a>=2, every one of abc triangles taking one from each merged part has complement with at least three nonempty parts, hence connected bridgeless. If a=1, b,c>=3 since b+c=n-1 and c<=floor(n/2); every one of bc such triangles has complement with two parts each >=2. Adding edges preserves connected bridgeless subgraphs and the triangles, so all these triangle sides give mandatory bonds in H. In both cases their number exceeds n (abc>a+b+c for a,b,c>=2, and bc>1+b+c for b,c>=3). There are only n consecutive triples in any Hamiltonian order, a contradiction. This finishes the classification.

## 6. Reproduction

sims/cographic-extensions-agent34.py checks all 104 complete multipartite profiles of order 4--10 with 3-connectivity, seven positive, and the explicit planar component repair (24 rows, 17 mandatory bonds). The all-star base checker independently verified arbitrary row assignments on the smaller atlas. Proof is analytic except for the tiny explicit example's finite Hamiltonian list and direct matrices, fully reproducible. Source Hall--Pfeil--Taylor arXiv:2611.15741v2; their Prop.4.1 is only sufficient. No claim to solve the unrestricted original classification or increment verified original problems.
