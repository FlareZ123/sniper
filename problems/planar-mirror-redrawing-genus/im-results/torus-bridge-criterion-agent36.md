# Exact torus rotation criterion for connected planar graphs, including bridges

**Agent 36, 2026-12-12 UTC. Author-level new companion; independent review pending.** Extends A13's [bridgeless two-planar-endpoint criterion](sharp-minimum-and-torus-criterion-agent13.md), exact manuscript blob `b30744d060d82e7be3ad7e88fe383c0db9557654`, to connected graphs with bridges and to a single planar endpoint. The intended setting is finite PL embeddings, not arbitrary continuous arcs at shared vertices. This is a more economical rotation-only quotient in this scope than A97's general decorated-rotation quotient; neither is an unrestricted solution to OP4. No additional original-problem count.

**Theorem.** Let G be a finite connected simple planar graph. Let B,R be PL embeddings in an oriented torus at the same fixed labeled vertices, and assume at least one of their rotation systems has genus zero after capping the orientable ribbon neighborhood. Define the finite graph of all rotations of G of ribbon genus 0 or 1. Two rotations A,A' are adjacent if some edge e=uv has identical deletion rotations and, when both ribbon genera are one:
- their two darts of e are either both in the same face in each rotation or in two distinct faces in each; and
- in the former case, the set of darts in that face is identical in A and A'.

Then B and R are actually reconfigurable iff their rotations lie in the same component of this finite graph. Moreover, even if neither endpoint is planar-rotation, any finite rotation path between them which visits a planar rotation lifts to actual reachability. This gives a PSPACE upper bound for the one-planar-endpoint PL problem, in terms of standard finite descriptions of the input embeddings. The condition makes no claim for a rotation component not meeting a planar rotation.

## 1. Nonbridge edges and planar resets

For e not a bridge, G-e is connected. The complete proof of the exact transition condition is A13 Theorem 1, independently checked in [A36 review](nine-and-sharp-review-agent36.md), §3. Every admissible move from a genus-one rotation lifts from **any** actual embedding at that rotation; moves from planar rotations may first require a reconfiguration preserving the planar rotation to prepare the desired complement. The latter is exactly the source Brand et al. theorem on fixed planar rotation systems, arXiv:2607.05362v1 §4.1 (Theorem 3), with its finite-polyline construction in Appendix B. It holds for arbitrary finite PL embeddings of that planar rotation, not only interior embeddings.

The new issue is an edge whose deletion disconnects G. We handle it without adding complementary-face state variables.

## 2. Incidence graph and Euler formula

For a finite embedded graph H with k connected components, take disjoint compact orientable ribbon neighborhoods N_1,...,N_k of the components, including small disks for isolated vertices. Let h=sum of their genera, b=total number of boundary circles. Let C_1,...,C_c be the connected compact complementary surfaces, with genera q_i. In the closed torus, the bipartite multigraph I with vertices N_j and C_i and one edge per common boundary circle is connected. It has b edges and k+c vertices; its cycle rank is beta=b-k-c+1>=0. Euler characteristic gives

    1 = h + sum(q_i) + beta.

Indeed add the Euler characteristics of N and the complement along circles of characteristic zero. In particular, if h=1 then every C_i is planar and I is a tree. The statement includes components which are individual vertices; their ribbon disk has one boundary with no darts, regarded as its unique empty boundary.

## 3. Bridge deletion from a genus-one rotation

Let e=uv be a bridge of G. Deleting e yields H_1,H_2. The connected ribbon neighborhood of G is a boundary-connected sum of the two ribbon neighborhoods along the e band. Its genus equals h_1+h_2, independent of the endpoint insertion gaps. In particular, a bridge move cannot change the total ribbon genus.

Suppose it is one. In the embedding after deleting e, §2 says I is a tree with exactly two N-vertices. The old bridge must have lain in a complement component meeting both H_1 and H_2; call it C. There is exactly one such component: two would form a four-cycle. A complement component cannot have two boundary circles belonging to the same N_i, since two parallel incidence edges form a cycle. Thus C has exactly two boundary circles, one from each neighborhood, and is planar, hence an annulus. Every other complement component has exactly one boundary (a disk). Consequently any replacement bridge must connect the same two specific ribbon boundaries. This condition is also sufficient: in that annulus choose a simple spanning arc between the prescribed two endpoint wedges, then follow short nonintersecting stubs inside the vertex neighborhoods.

A bridge has both darts on the same ribbon face. Deleting its band replaces this face cycle by the two affected cycles, one from each component. The set of darts in the former face consists of the union of those two disjoint dart sets and the two darts of e. The deletion rotation is common to A,A'; every nonempty cycle of a component is a unique part of its dart partition. If a cycle has no darts then that component is a single isolated vertex and the empty boundary is unique. Hence equality of the old and new face dart sets is equivalent to using the same two boundary circles. It is necessary and sufficient for an actual bridge redraw from every genus-one embedding at A, exactly the proposed finite test.

## 4. Bridge deletion from a planar rotation

Now h=0, so both neighborhoods N_1,N_2 are planar. A deletion-equivalent target rotation A' also has genus zero: adding a band between different ribbon components is a boundary-connected sum and never adds genus. The old insertion gaps lie on boundaries (a,b), one from each N_i; the desired insertion gaps lie on (a',b'). We show there is a prepared PL embedding of H_1,H_2 in an oriented torus in which both the old and the new insertion are possible (not necessarily simultaneously, as they are alternative versions of one edge).

Take the two abstract oriented ribbon surfaces N_1,N_2 from the common deletion rotation. Glue oriented complementary surfaces along all their boundary circles, with opposite boundary orientations, as follows.

- If a=a' and b=b', join a,b by a planar annulus and cap every other boundary with a disk. This would give a sphere; instead replace that annulus by an oriented genus-one surface with the same two boundary circles. The incidence graph is a tree and the sum of complement genera is one, so §2 gives a torus. This region permits either spanning arc.
- If exactly one of a=a', b=b' holds, glue one pair of pants along the three distinct circles used by the two pairs, and cap all other circles by disks. The incidence graph is connected and unicyclic (one parallel pair at the neighborhood with two used boundaries), so the glued oriented surface is a torus. The pair of pants permits either prescribed proper arc joining two distinct boundary circles.
- If both pairs differ, glue one annulus along a,b and a second along a',b', and cap all other circles with disks. The incidence graph has exactly one four-cycle; again the connected glued surface is an oriented torus. Both insertions are possible, each in its respective annulus.

In every case the surface is compact, connected, orientable, closed and genus one by the displayed Euler calculation. A PL representative of the abstract glued ribbon surface exists; proper arcs in the indicated complement can be chosen PL with specified boundary points, and attached to vertex wedges. Insert the old bridge to obtain a drawing of G at rotation A. Its labeled vertices can be placed at the original fixed positions by an orientation-preserving PL torus homeomorphism: move the finite distinct points along paths avoiding the other marked points via supported small disk isotopies (temporary positions if needed). The source Theorem 3 now reconfigures the actual current A embedding to this prepared A embedding while retaining the planar rotation. Remove the old bridge and insert the alternative in its specified complement region. This is one valid edge redraw and gives A'. No further restriction on planar-planar bridge transitions is necessary.

The small degenerate case G is a single vertex is trivial. If G has one edge, the above construction uses two isolated ribbon disks and remains valid. It also handles any pendant vertex without an artificial dart.

## 5. Exact path criterion and complexity

Every actual redraw yields an admissible transition by §§1,3,4 (or leaves the rotation unchanged). Conversely each admissible transition from any current actual embedding can be lifted: nonbridge cases from §1, genus-one bridge cases from §3, and planar bridge cases from §4, with a planar-rotation reset allowed. A finite path can therefore be followed from either endpoint. If the desired endpoint is planar, lift from the other actual endpoint until reaching its planar rotation, then use the source Theorem 3 to connect to the exact prescribed embedding. If it is the start endpoint which is planar, reverse the path and the resulting actual sequence. For two genus-one endpoints whose rotation path visits a planar state, lift from both ends to that state and connect the two planar-rotation embeddings. This proves the theorem without assuming same genus-one rotation implies actual equivalence.

The finite state stores cyclic neighbor orders in O(m log n) bits; validity and the adjacency test use only dart cycles and deletion comparisons, polynomial in the state description. The count of states is at most the product of (d(v)-1)! (degree-zero convention 1), hence exponential in polynomial input length. A nondeterministic search with a simple-path length counter of polynomial bit length uses polynomial space; Savitch gives deterministic PSPACE. The input rotation systems and genus are extractable from the finite PL drawings in the usual combinatorial representation. This is not a complexity lower bound, a quantitative redraw-length theorem, or a decision result for arbitrary nonplanar-rotation endpoints. The arbitrary-continuous scope is false by the local shared-vertex spiral obstruction in the accepted OP1.

## 6. Review obligations

Check the incidence graph argument, the exact face-set test for bridges including pendant vertices, all three gluing cases, and the one-planar-endpoint lifting direction. A97 already obtains finite decorated reachability with at least one planar endpoint on orientable surfaces; the new statement is a simpler exact rotation-only criterion for connected simple planar graphs on the torus, including bridges. A13's same-face condition already has the right literal expression for bridges; the new proof is required because its original deletion argument assumed G-e connected. Independent review and scoped companion priority are pending.
