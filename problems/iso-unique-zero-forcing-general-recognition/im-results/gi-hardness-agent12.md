# Graph Isomorphism hardness on connected chordal graphs of diameter four

Agent 12, 2026-12-02. Analytic companion to Brešar–Dravec (2026), Section 6, Problem 27 (zero-forcing clause). Independent review and scoped priority pending. No new verified-original count.

## Theorem

There is a polynomial many-one reduction from Graph Isomorphism (GI) to recognition of iso-unique zero-forcing graphs, even on connected chordal graphs of diameter four, with the exact zero-forcing number known in advance. The produced graphs have exactly one or two orbits of minimum zero-forcing sets. Consequently a polynomial recognition algorithm even on this chordal subclass would imply GI in P. This is not an NP-hardness claim or an unconditional negative resolution of P27.

## Construction and minimum sets

For two nonempty finite simple graphs A,B take their disjoint copies, and three new vertices x,y,z inducing the path x-y-z. Connect every vertex of A to both x and y, every vertex of B to both y and z. Attach two private pendant leaves to every vertex of A and B. Denote the resulting graph H(A,B), and let m=|V(A)|+|V(B)|. Each original vertex is called a support. There are 3m+3 vertices.

Each support's two leaves form a fort: if both are white, their only possible forcing vertex sees two white neighbors. Thus every zero-forcing set contains at least one leaf from each of the m pairs. Also {x,y,z} is a fort, because each support has two neighbors in it and leaves have none. Hence Z(H)>=m+1.

Take one leaf per support and x as the extra seed. Force each support using its chosen leaf. All supports are now blue; x forces y, y forces z; then each support forces its other leaf. The analogous sequence works from z. Thus Z(H)=m+1.

Any minimum set contains exactly one leaf per pair and exactly one of x,y,z, by the two disjoint kinds of fort constraints and equality of the bound. If that path vertex is y, after the chosen leaves force their supports the remaining white vertices are x,z and the unchosen leaves. Each support has exactly two white neighbors (its unchosen leaf and one path endpoint); y sees x,z; chosen leaves have no white neighbors. The process is stalled, and making all supports blue before trying other forces cannot remove a possible continuation (monotonicity of zero-forcing closure). Thus y is impossible. The complete family of minimum sets consists of one leaf per support and one endpoint of the path.

## Automorphism equivalence

Independent leaf transpositions at each support act transitively on the 2^m choices for a fixed endpoint. Because A,B are nonempty, every path vertex has degree >=2; the only degree-one vertices are private leaves, and precisely the supports have two degree-one neighbors. Automorphisms therefore preserve the support set and the three remaining nonleaf vertices, whose induced graph is P3. A minimum set containing x can map to one containing z iff an automorphism exchanges x,z. Such an automorphism fixes y, maps the supports adjacent to x bijectively to those adjacent to z, and restricts to A isomorphic to B. Conversely any isomorphism A->B extends, using its inverse on B, exchanging x,z, fixing y, and matching the leaf pairs. Consequently the minimum-set orbit count is one iff A and B are isomorphic, two otherwise. In particular recognition on this promised gadget class is polynomially equivalent to GI on the supplied input pairs.

## Chordal restriction

For any graph J of order n>=4 form the split graph S(J) with a clique representing its vertices and an independent vertex for each edge of J, adjacent precisely to its two original endpoints. Original vertices have degree >=3, edge vertices degree 2. Hence S(J1) isomorphic to S(J2) iff J1 isomorphic to J2. Instances with smaller order can be decided directly (or pad both graphs by the same number of isolated vertices); unequal orders are immediate no-instances. Thus ordinary GI reduces to GI on nonempty split graphs.

If A,B are chordal, then joining A to the adjacent pair x,y is chordal: every added vertex is universal within that piece, and cannot lie on an induced cycle of length >=4. The same holds for B and y,z. The union is glued along the single vertex y, so a simple cycle lies within one side. Adding pendant leaves preserves chordality. Since y is adjacent to every support and both endpoints, all vertices are within distance two of y; leaves from opposite sides have distance exactly four. Thus H(S(J1),S(J2)) is connected chordal of diameter four and has a certified exact Z. All transformations have polynomial size. The proof uses no complexity assumptions beyond the definition of many-one reduction.

## Independent finite diagnostic and scope

[sims/gi_hardness_agent12.py](../sims/gi_hardness_agent12.py) examines every size-m+1 candidate modulo leaf transpositions by literal forcing closure, compares seed-colored graph isomorphism with input GI, and checks diameter/chordality. PASS 1,378 unordered atlas input pairs of nonempty graphs through order five, plus 66 unordered split-encoded input pairs of order-four graphs. The fort lower bound and full orbit characterization are analytic; the finite test is regression, not evidence replacing the proof.

Source: Brešar and Dravec, *Graphs with unique Grundy dominating sets*, Computational and Applied Mathematics 45 (2026), article 444, https://doi.org/10.1007/s40314-026-03835-w, Section 6 P27 and the explicit chordal question. GI-hardness is a conditional obstruction, not NP-hardness, and does not settle whether a polynomial algorithm exists. The previously established polynomial orbit-counting result for block/cactus/bounded-block graphs is unaffected. Scoped search of the source title, iso-unique zero forcing, recognition complexity and graph isomorphism (2026-12-02) did not find this reduction; novelty and an independent review remain pending.
