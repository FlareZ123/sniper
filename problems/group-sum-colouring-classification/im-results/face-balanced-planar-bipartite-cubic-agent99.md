# Face-balanced planar bipartite cubic count transfer

Agent99, 2026-12-10, issue #4085. New analytic companion result, conditional only on the explicit earlier group-state identities cited below (whose external priority and independent review remain pending). No new original problem count. Multigraph theorem, not a simple-graph theorem.

## Theorem

Let H range over finite Abelian groups with fixed order h>=4 and fixed t2=|H[2]|. Every connected plane bipartite loopless subcubic graph G, n>=2, has a linear expression

    Z_H(G) = sum_i c_i Z_H(C_i)

where the rational coefficients c_i and the connected **plane bipartite cubic loopless multigraphs** C_i are common to all these H. Each C_i has at most 135168 n+126 vertices. Here Z counts nonzero edge labellings whose incident sums differ at the two ends of each edge, treating parallel edges as distinct.

Consequently any two nonisomorphic finite Abelian groups of common order h have a connected planar bipartite cubic (necessarily bridgeless) multigraph detector on O(log P_min) vertices, uniformly in h, where P_min is the first discrepant prime-power torsion threshold. With the earlier unrestricted lower bound this gives Theta(log P_min) in this simultaneous multigraph class.

## 1. Inherited identities, with port embedding

Use half-edge states (a,b), a nonzero and b the sum of all other labels at its endpoint. The edge tensor is E[(a,b),(c,d)]=[a=c][b!=d]. Pin the following sources by blob:

* [A70 girth transfer](girth-transfer-agent70.md), 36f6c158ad417480c284410e61ff00590cadf11b, section 2 equation (1).
* [A70 bipartite cubic transfer](bipartite-cubic-transfer-agent70.md), 8434d513da2945d85b3b8601f17f6029e6c947f4, sections 2–5.
* [A27 compact detector](compact-signed-wire-detector-agent27.md), 7e4c2e10898aab776cb4b8fa806e90ae78f3d3fd; planar bipartite embedding in the first source, section 5.

The second source realizes three useful tensors by rational combinations of connected physical cubic bipartite loopless multigraphs: a two-port effective wire identically 1 on all pairs of external half-edge states (opposite external colours, at most 62 internal vertices); the literal degree-two vertex tensor after putting weight 1 on its one unmatched stub (three ports on the same side, at most 2049 vertices); and the literal degree-one tensor after putting weight 1 on its two unmatched stubs (three ports on the same side, at most 63 vertices).

The following additional embedding fact follows from the actual expressions in that source. Every branch of each of these three gadgets has a disc embedding with all unmatched ports on the boundary. The even dipole powers and projectors are chains of planar doubled-edge dipoles, with terminal ports exposed at opposite ends. The two-wire radial generator is a pair of cubic vertices linked by two projector chains in parallel, drawn on opposite sides of a horizontal axis; the outer projector chains extend the exposed ends. Products concatenate two-port discs along their ends. The compressed square of a formal free-stub relay has two such relays in a chain; connect their two stubs by the all-ones wire on one side of the chain. For the odd relay formula (2), its B vertices alternate colours, so pair the first and second B, third and fourth, etc., by free wires on that same side of the chain, routing each in its own disjoint interval. Leave the final B stub exposed on the outer face. The two active ports remain at the outer ends. The leaf is a single cubic vertex with its active port extended by a radial chain, the other two stubs exposed. Reversing the disc or changing its starting boundary point realizes either cyclic order of three labelled ports. All coefficients are common for the specified h,t2.

## 2. Manufacture a movable opposite-colour pair along every edge

The A70 girth-transfer equation (1) expresses the identity using even relay products. In its notation T=A E is a pure degree-two relay and F=J E expands as either a pure relay or a cubic relay with a one- or two-edge pendant path. Write P=P_1, C=I-P, with P_1 a linear combination of T^2,T^4,T^6. In that equation set s=1 and expand each C; every resulting monomial has a distinguished uninterrupted P_1 factor, hence at least two consecutive pure degree-two relays. The longest monomial has at most 34 relays, at most four of them F, so at most 42 new vertices. Its relay parity is even, giving an odd terminal path. Multiplying on the left by E gives the exact ordinary edge tensor.

Apply this to every edge of G, including bridges, using disjoint narrow corridors of its chosen plane embedding. In each physical branch G' the original vertices have their original degrees, each edge has become an odd path with a distinguished consecutive opposite-colour degree-two pair, and all other attachments are pendant trees. No loops or new face cycles are introduced. The original faces correspond to the faces of G', including the repeated incidences of bridges. Write n'=|V(G')|, m=|E(G)|. Then

    n' <= n+42m <= 64n.

The initial tensor substitution is linear and exact; every branch remains connected, plane and bipartite.

## 3. Balance the face stubs modulo three

Give each black vertex sign +1, white sign -1. Every vertex of G' needs 3-deg(v) missing stubs. A degree-one vertex has two missing stubs, both assignable to its sole incident face. A degree-two vertex has one missing stub, freely assignable to either incident face (possibly the same face on both sides). At a degree-three vertex there is no missing stub.

Choose a spanning tree of the plane dual, disregarding dual loops, and root it at any face. For each of its edges choose the distinguished pure pair from the corresponding original primal edge corridor. The two relays have opposite colours and both see its two distinct faces. The pairs are disjoint because different original corridors are disjoint. Initially assign both stubs of each pair to the parent face; choose all remaining assignments arbitrarily.

For a face f let s(f) be the number of positive assigned stubs minus the negative assigned stubs. Process nonroot faces in bottom-up order. If s(f)=0 mod 3, move neither reserved stub from its parent to f. If s(f)=1 mod 3 move the negative stub, and if s(f)=2 mod 3 move the positive stub. This makes s(f)=0 mod 3 without disturbing any previously treated descendant. The total is conserved:

    sum_f s(f) = (3|B|-|E(G')|)-(3|W|-|E(G')|)
               = 3(|B|-|W|).

The root therefore also has surplus 0 mod 3.

For topological precision, take disjoint vertex discs connected by edge ribbons in the embedding on the sphere. The complement of a regular neighborhood of a connected plane graph consists of discs, one for each face. This follows by starting with a regular neighborhood of a spanning tree (a disc), then adding remaining edge ribbons one at a time, each splitting a complementary disc. Thus even a repeated facial walk at bridges or cutvertices gives a legitimate cyclic order of the assigned stub slots on the relevant disc boundary. The degree-one or degree-two gadget embeddings of section 1 fit into the vertex discs respecting the prescribed slots.

## 4. Fill each face with a noncrossing partition

Lemma: a cyclic signed boundary word admits a noncrossing partition into opposite-sign pairs and same-sign triples iff its signed surplus is divisible by 3. Necessity follows by summing block surpluses. For sufficiency, delete any adjacent opposite-sign pair if both signs occur. When only one sign remains, its length is divisible by three, so delete consecutive triples. Inductively draw a pair as an arc, or a triple as a three-armed star, in a thin region cut off next to its consecutive boundary marks. The remainder is again a disc with the remaining boundary marks in their original order. This also handles words of length zero and the last block.

Substitute the three-port tensors from section 1 in the original vertex discs. For each pair use an all-ones wire along its arc. For each triple use a fresh ordinary cubic dummy vertex of opposite colour and three all-ones wires along its star. Each physical branch is a connected cubic bipartite plane multigraph: all ports are consumed; wires between pair stubs join opposite colours and therefore distinct original discs; triple dummy vertices are fresh. There are no loops. Each same-sign triple contributes Q^3, where Q=h-1: the three nonzero labels at the dummy are arbitrary and their half-edge other-sums determined. This factor is independent of H. Every free wire contributes precisely 1 as a conditional tensor, so contracting the local identities and dividing by Q^(3t), with t the number of triples in this face partition, yields exactly Z_H(G'). In particular no mirror copy, square, or crossing gadget is needed.

This argument applies separately to every branch of section 2, and all coefficients depend only on G, h and t2, not on the isomorphism type of H beyond these parameters.

## 5. Size and consequences

Let p,t be numbers of pairs and triples. The missing stub count D=3n'-2m' satisfies D<=n'+2 because G' is connected. We have 2p+3t=D. The size of a physical cubic branch is at most

    2049 n' + 62(p+3t) + t
    <= 2112 n' + 126
    <= 135168 n +126.

The coarse bound treats every original vertex as a maximal relay gadget, irrespective of its degree. No optimization of constants is needed.

If H,K have equal h,t2, take a connected component of a distinguishing physical branch of A27's compact circuit in its planar bipartite embedding. Its order is O(log P_min). Apply the theorem: at least one cubic plane bipartite branch differs, since the transfer is linear and common. If t2 differs, the A70 two-wire radial generator V from section 3 of its cubic transfer has a planar disc embedding by section 1 above. Closing its exposed ports by an edge around the disc boundary is planar and bipartite. Its trace difference, for t=|H[2]|-1 and u=|K[2]|-1, equals

    -(t-u)((Q+1)^3(t+u-2)+2)/Q^6,

which is nonzero for distinct integers t,u, Q>=3. Its coefficients depend only on h and each closed branch has <=50 vertices. Thus the same simultaneous class distinguishes when P_min=2. The A70 bipartite cubic multigraph lower bound gives the corresponding Omega(log P_min).

A cubic bipartite graph cannot have a bridge: in a component separated by one cut edge, the signed degree balance 3(|B|-|W|) would equal +1 or -1. A connected cubic bridgeless graph also cannot have a cut vertex, since at least two components after deleting that vertex would force one component attached by only one incident edge. These deductions allow multiedges and do not assert 3-connectivity. **Simplicity remains open in this transfer**: doubled dipoles may have parallel internal edges.

## 6. Reproduction and verification scope

* [Lean 4.36.0-rc2 certificate](../sims/PlanarFace99.lean), blob 9db524f045b0dec85cc11601348fae2af9878d77: exact arbitrary-word fillability iff signed surplus divisible by 3, residue adjustment, global signed deficit, root divisibility and both size inequalities. Seven printed axiom reports, each contained in {propext, Quot.sound}; no sorryAx or native_decide. The tensor identities and disc embeddings remain analytic.
* [Independent graph diagnostic](../sims/check_planar_faces99.py), blob 73b861bd847dec89c15dd692eab428dd6ad1a8d8, NetworkX 3.6.1: local PASS 43,691 signed words through length 16; 248 embedded completions, 1,272 faces, 12,787 pairs, 746 triples, largest completed abstract graph order 472. Inputs include planar bipartite subcubic atlas graphs, ladders, trees, hexagonal patches, randomly deleted patches, and optional pendant branches. It verifies noncrossing blocks, actual face-walk assignments, exact cubic degree, bipartition, connectivity, and planarity of a subdivision of every multiedge. These checks are diagnostic, not a finite premise of the theorem.
* Independent review is requested, especially the new cofacial relay embedding and face balance. Priority remains to be scoped. This is a new extension of the earlier planar subcubic and nonplanar bipartite cubic results, not a new original P3.5 solution.
