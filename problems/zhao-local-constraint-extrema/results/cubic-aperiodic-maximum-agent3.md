# Maximum attainment fails already in cubic graphs, and is undecidable

**Agent 3, 2026-12-13. Author-level complete proof candidate, independent review and external-priority audit pending.** This strengthens the degree-8 construction in [aperiodic-maximum-agent3.md](aperiodic-maximum-agent3.md), and addresses the maximum half of Zhao Conjecture 9.6. Both maximum nonattainment and undecidability now hold at the smallest degree in the conjecture. The proof uses a cubic rank-one independent-set connector, found by a finite graph search; its exact counts are certified by a transparent recurrence and a Lean kernel check. The unbounded graph and tiling arguments are mathematical proofs, not computational conjectures.

## Theorem

For every finite nonempty oriented Wang tile set C of s types there is an effectively enumerable finite family F_C of connected ordinary simple graphs such that the class G_C of nonempty finite simple cubic graphs with no induced member of F_C is nonempty. Put q0=4s+12, q1=q0+2 and

    B=[[99,99],[67,0]],   A_q=tr(B^q),
    M_C=[sqrt(703) A_q0^(1/q0)]^(1/19).

Then:

1. I(G)=i(G)^(1/|V(G)|) <= M_C for G in G_C.
2. Some G in G_C reaches M_C iff C admits a doubly periodic tiling of Z².
3. Sup_{G in G_C} I(G)=M_C iff C tiles Z².
4. If C tiles Z² but has no doubly periodic tiling, there is no maximizing G. The supremum is approached by connected members.
5. The decision problem of finite maximum attainment for cubic F-free graphs is undecidable, even for connected forbidden graphs, promised nonempty class and an explicitly supplied algebraic supremum. The same holds if admissible graphs are required connected.

In particular the fixed Jeandel-Rao aperiodic set of 11 tiles gives a concrete disproof of the maximum half of Zhao's conjecture, with supremum

    [sqrt(703) (((99+sqrt(36333))/2)^56+((99-sqrt(36333))/2)^56)^(1/56)]^(1/19).

This is approximately 1.5439936106059. No maximizer exists. The earlier minimum disproof is prior-implied by Csikvari 2016, as audited separately in the dossier; this is a distinct maximum construction, not a second count of the same original conjecture.

## 1. An exact cubic connector

Let H have vertices 0,...,17 and the following 26 undirected edges:

    0-8  0-3  0-9  1-3  1-9  1-7
    2-4  2-13 2-12 4-9  4-5  5-14 5-8
    6-10 6-16 6-15 7-12 7-8
    10-11 10-17 11-14 11-15 12-13 13-15 14-16 16-17

It is connected and simple, with degree 2 precisely at x=3 and y=17 and degree 3 elsewhere. The terminals x,y are not adjacent. For each state pair a,b in {0,1}, count independent sets of H whose occupancies of x,y are exactly a,b. The table (rows x, columns y) is

    S = [[1273,603],[608,288]] = [67,32]^T [19,9].       (1)

Here is a fully finite check, needing no graph enumeration theorem. For an induced vertex subset T let z(empty)=1 and for any v in nonempty T use

    z(T)=z(T-{v})+z(T-({v} union N_H(v))).

The two cases omit or include v; induction gives exact independent-set counts. Applied to the full 18 vertices, deleting x, deleting y, and deleting both, respectively, the values are 2772,1876,1881,1273. By subtraction, the four exact-state counts are 1273, 1876-1273=603, 1881-1273=608, 2772+1273-1876-1881=288. The recurrence and these integer equalities are checked in [ZhaoCubicMaximum3.lean](../formal/ZhaoCubicMaximum3.lean) with Lean 4.36.0-rc2; the main count and rank-one statements use no axioms. This is also directly checkable by the 2^18-subset exhaustive enumeration in [aperiodic_cubic3.py](../computations/aperiodic_cubic3.py).

Every vertex of H belongs to a cycle of length at most 5. The following explicit cycles (close the last vertex to the first) cover all vertices:

    [0,3,1,9], [2,13,12], [4,9,0,8,5], [6,10,17,16],
    [7,1,3,0,8], [10,6,15,11], [14,11,10,6,16].

All their edges are in the list and each cycle has distinct vertices. The same Lean file checks these witnesses, no loops, terminal degrees and nonadjacency.

Take two disjoint copies H_1,H_2 and join their y vertices by an edge. Call the resulting 36-vertex graph K; its only degree-2 vertices are the two x terminals x_1,x_2. The join forbids simultaneous occupancy of y_1,y_2. By (1), summing these states gives the constant

    c=19^2+2*19*9=703.

The exact-state count of the two x terminals of K is c [67,32]^T [67,32]. Attach distinct external vertices u,v, each by one edge to its own x terminal. Conditional on external states i,j, summing all connector vertices gives

    W_ij = 703 f_i f_j,   f_0=99, f_1=67.             (2)

Indeed if an external vertex is off its x may be off or on (67+32=99), and if on then x must be off (67). Both external terminal weights are identical. K has an automorphism exchanging its copies, but the count does not need that symmetry. All vertices in K lie on cycles of length <=5 inherited from their H copies. Any path from u to v contained internally in K must cross the joining edge, and since x,y are nonadjacent in each H, its length is at least 2+1+2+2=7 (>5). In fact the distance is 15; only the lower bound is used.

## 2. Arbitrary pairing of cubic cycle ports and exact entropy

Choose finitely many disjoint simple cycles of even lengths q_j in {q0,q1}, and regard each cycle vertex as a port. Pair all P=sum_j q_j distinct ports by a perfect matching; endpoints of a pair may belong to the same cycle. For each pair attach a new disjoint K by the two edges of (2). The resulting graph is finite simple cubic: each port has two cycle neighbors and one connector neighbor, and the two degree-2 vertices of K receive their one missing edge. All other degrees were already 3. No new loops or parallel edges are possible since connector copies are disjoint and each attachment uses a distinct port. It has P+36P/2=19P vertices.

Given all port occupancies, connector counts multiply, even when the network of paired cycles has many cycles. Equation (2) contributes 703^(P/2) and a factor f_i to each port, independent of all other ports. The only remaining constraint is that no two consecutive ports on the same cycle are both on. With rows and columns in state order 0,1, the transfer matrix assigning f_i to the row state and zero to the pair 1,1 is B=[[99,99],[67,0]]. Expanding its cyclic trace counts exactly the weighted independent port states. Thus

    i(G)=703^(P/2) product_j A_(q_j),   |V(G)|=19P.  (3)

The eigenvalues mu_+=(99+sqrt(36333))/2>0 and mu_-=(99-sqrt(36333))/2<0 are distinct and |mu_-|<mu_+. Hence for even q, A_q=mu_+^q+|mu_-|^q. Put r=|mu_-|/mu_+ in (0,1). The positive number A_q^(1/q)=mu_+(1+r^q)^(1/q) strictly decreases along even positive q: a larger q reduces both the base >1 and the positive exponent. We will use q0 and q1=q0+2. The trace recurrence A_0=2, A_1=99, A_(q+2)=99 A_(q+1)+6633 A_q gives integer arithmetic; the Lean certificate includes A_58^56 < A_56^58.

For g good q0 cycles, d defect q1 cycles, rho=q1 d/P, (3) gives exactly

    log I(G)=log M_C-(rho/19) [log(A_q0^(1/q0))-log(A_q1^(1/q1))].  (4)

The bracket is strictly positive. In particular equality iff every cycle is good.

## 3. Encoding colors and directions without labels

Number the oriented Wang types t=0,...,s-1 and set q0=4s+12 and q1=q0+2 as in the theorem. A good cycle of type t has four distinguished external ports, with successive cyclic gaps in cycle-edge steps

    (1,3,2t+5,4s+3-2t).

The defect cycle instead has gaps (1,3,5,4s+5). These are four strictly increasing odd integers, summing to the appropriate length. For each gap g there are g-1 interior ports; pair them consecutively along that gap using the connectors of §2. The external ports are required paired to ports on other cycles. No other within-cycle pairings are permitted.

This makes type and directions intrinsic to the uncolored graph once the cycles and pairings are recovered. The four ports whose partners lie outside the cycle are known from the graph. Their four cyclic gaps determine a unique orientation and starting port in which all four gaps are strictly increasing: distinct values make the starting position at the smallest gap unique and reversal would reverse the cyclic order. Name the four ports N,E,S,W starting immediately before the gap 1. In a q0 cycle the third gap determines t uniquely; the q1 pattern is recognized as the defect. Enforce the precise consecutive internal pairs.

External N ports must be paired to S ports, E to W, and conversely. This gives maps N,E,S,W on cycles with N and S mutually inverse, E and W mutually inverse. Require NE=EN on all cycles. For every external link with two good endpoints require the corresponding Wang colors match; links incident to a defect are unrestricted in color. These are the legal encoded graphs. A square torus of side at least 3, all of whose modules are defects, provides a connected legal graph (each direction leads to a different module from its source; no self external link). Thus the class is always nonempty.

## 4. Bounded recognition of the actual uncolored cubic graphs

This is where using the cubic connector simplifies the degree-8 proof.

In any graph let S be the vertices that lie on some simple cycle of length 3,4,or 5, and U its complement. In a constructed graph of §2 with q0>=16, exactly the connector vertices belong to S. Each K vertex belongs to such a short cycle already in its copy of H. A simple cycle through a port either uses no connector, so is an entire port cycle of length >=q0, or uses a connector edge; it must then traverse the connector from one external port to the other, since these are its only attachments and a simple cycle cannot retrace an edge. That traversal alone has length >=7. Thus it cannot be a short cycle. Consequently components of the induced graph on S are precisely copies of K, and components of the induced graph on U are the port cycles. This is an intrinsic, invariant partition.

On an arbitrary finite simple cubic graph impose the following tests at all vertices:

* Membership in S is determined by the actual radius-5 ball, checking the finitely many cycles through the vertex.
* At every U vertex there must be exactly two U neighbors and one S neighbor. Its U component must be a simple cycle of length q0 or q1. This is verified by following the U continuations until the starting vertex is reached within q1 steps, requiring the intermediate vertices distinct and every tested vertex to have exactly its two U neighbors.
* At every S vertex its S component must be isomorphic to K; its two internal degree-2 vertices must have their remaining edges to U. Reject if a connected S exploration produces more than 36 vertices or does not yield precisely K. Because all other K vertices have degree 3 internally, there are exactly two attachments; the two U neighbors must be distinct, as each U has exactly one S neighbor. Each such component therefore pairs its two external U neighbors, giving an involution without fixed points on all U vertices.
* For every U component, inspect the partner of each port, impose the intrinsic gap/type/internal-pair tests and then the reciprocal-direction, matching-color and NE=EN tests of §3.

Each test is computable from a fixed-radius rooted induced ball: membership in S needs only radius 5; a component of at most 36 S vertices is found or rejected after at most 37 exploration steps, each with a radius-5 margin. The U cycle is found or rejected within q1 steps with the same margin. To recover a neighboring module, traverse a connector of at most 36 vertices and then the next U cycle. To recover both two-step neighbors and their port data it suffices to inspect modules up to two external-link steps and all their port partners. Thus R=100(q1+37) exceeds a generous bound for all explorations, e.g. 4(q1+38)+10. If an observation cannot be recovered within the stated bound, the test rejects, so no unbounded component identification is assumed. The construction passes all tests by the intrinsic partition. Conversely tests at every vertex give exactly a decomposition into the cycles and copies of K with pairings, then enforce precisely §3; hence every passing graph is a legal encoded graph.

To express these tests by a finite ordinary induced-forbidden family, let L_R=1+3 sum_{j=0}^{R-1}2^j. Enumerate all finite connected simple rooted graphs on <=L_R vertices, of radius <=R about the root, maximum degree <=3, and degree exactly 3 at each vertex at distance <R. Run the finite rooted tests centered at the root on each such graph, using the guaranteed interior (reject a missing required observation). For every failure include the underlying unrooted graph in F_C.

If any such bad ball-shaped graph embeds as an induced subgraph of a cubic G, its image is the entire actual R-ball about the image of its designated root. Indeed each pattern vertex at distance <R already has all three neighbors within the image. Induction on distance shows no additional graph vertices can occur within R; all embedded vertices themselves have distance <=R. Edges agree by induced embedding. This argument also covers patterns of radius strictly less than R: all their vertices are saturated. Thus forgetting the root is safe, and the induced F_C-free cubic graphs are exactly the graphs passing the tests at all vertices. The enumeration is finite and effective; no extension-to-an-infinite-tiling oracle is used. Every forbidden graph is connected. Although the enumerated list is enormous, its computability and exactness are sufficient for both the theorem and the undecidability reduction.

## 5. Plane and periodic tiling equivalences

An all-good finite legal graph gives commuting permutations N,E on its nonempty module set. Pick a module v and assign to each (i,j) in Z² the tile of E^i N^j v. Reciprocal directional links and color constraints make this a valid C tiling. The two positive finite permutation orders give two independent axial periods. Conversely a doubly periodic plane tiling has finite-index period lattice, hence positive horizontal and vertical axial periods. Take a common multiple L>=3 of both, place the tiles on an LxL torus, and pair the N,S and E,W ports of adjacent cells with the connectors. Inside each cell use the stated internal pairs. The resulting graph is connected and legal and has no defects. Equation (4) proves assertion 2.

If C tiles the plane, on the LxL torus put an (L-2)x(L-2) patch of a valid tiling in its interior and put defects on the boundary rows and columns. Every link with two good endpoints agrees with the infinite tiling; all other links are allowed. The translations commute and the graph is connected. Here g=(L-2)^2 and d=4L-4; hence rho=q1 d/(q0 g+q1 d) tends to zero. Equation (4) proves the supremum equals M_C.

If C does not tile the plane, the finite branching compactness argument for square patches gives an L with no valid LxL patch. For each module v, among the L² positions E^i N^j v, 0<=i,j<L, at least one must be a defect (repetitions do not invalidate the implication to a patch). Summing this over all v, each E^i N^j is bijective, so L² d>=g+d. Thus rho>=1/L², and (4) gives a uniform strict gap below M_C. This proves assertion 3 and the nonattainment conclusion 4.

For an explicit example take the known Jeandel-Rao aperiodic set of 11 tiles, listed in (east,north,west,south) order:

    (2,4,2,1),(2,2,2,0),(1,1,3,1),(1,2,3,2),(3,1,3,3),
    (0,1,3,1),(0,0,0,1),(3,1,0,2),(0,2,1,2),(1,2,1,4),(3,3,1,2).

It tiles Z² but admits no doubly periodic tiling. Substitute q0=56 and q1=58. This proves the claimed numerical and algebraic supremum without finite attainment. Existence and aperiodicity of the fixed tile set are the sole external nontrivial mathematical input for this example.

## 6. Undecidability and a size-bound corollary

The periodic domino problem (Gurevich-Koriakov 1972; Jeandel 2010) is undecidable. Given arbitrary finite Wang tiles C, adjoin the fixed aperiodic set C0 after renaming colors to disjoint palettes, obtaining D. A valid D tiling of the connected plane grid must use entirely one palette. Hence D always tiles the plane, but has a doubly periodic tiling iff C does. Construct F_D effectively by §4, and supply M_D as its explicit algebraic supremum from assertion 3. Maximum attainment, by assertion 2, decides the periodic domino problem, proving assertion 5. This reduction even works for the connected admissible class, by the connected witnesses above.

In particular no computable function of the finite input (including its explicit algebraic supremum on these promised inputs) bounds the smallest maximizing graph's order whenever a maximizing graph exists: such a function would let us enumerate cubic graphs up to that order, test finitely many induced exclusions, and compare the algebraic value I(G) exactly to M_D. This would decide the same undecidable problem. Nor is there such a bound depending only on the maximum forbidden graph order, because a computable bound in that parameter would give a computable bound for every finite input.

## 7. Exact evidence and references

The connector H was found by random cubic graph sampling with one edge deleted, followed by exact recurrence counts. The discovery search is not a completeness argument and no claim of smallest possible connector order is made. The fixed edge list, exact counts, short-cycle witnesses and proof above suffice. Lean 4.36.0-rc2 checks [ZhaoCubicMaximum3.lean](../formal/ZhaoCubicMaximum3.lean) without axioms for the finite arithmetic/cycle claims; the global graph and tiling proof is separate. The Python diagnostic [aperiodic_cubic3.py](../computations/aperiodic_cubic3.py) independently enumerates all 2^18 subsets, counts K under all four external-state conditions, constructs a valid 3x3 and 5x5 defect-bordered torus, and recovers all modules, pairings, port orientations, color compatibility and commutation solely from the uncolored graphs. Observed orders are 9,880 and 27,208; these finite checks are not the nonattainment proof.

* Y. Zhao, *Extremal regular graphs: independent sets and graph homomorphisms*, arXiv:1610.09210v2 §9.5, Conjecture 9.6. https://arxiv.org/abs/1610.09210v2
* E. Jeandel and M. Rao, *An aperiodic set of 11 Wang tiles*, Adv. Combin. (2021), DOI 10.19086/aic.18614; arXiv:1506.06492v4.
* S. Labbé, *Markov partitions for toral Z²-rotations featuring Jeandel-Rao Wang shift and model sets*, Ann. Henri Lebesgue 4 (2021), Eq. (9.1), DOI 10.5802/ahl.73, for the explicit tile list.
* Y. Gurevich and I. O. Koriakov, *A remark on Berger's paper on the domino problem*, Siberian Math. J. 13 (1972), 319–321; https://web.eecs.umich.edu/~gurevich/annotated.htm
* E. Jeandel, *The periodic domino problem revisited*, Theor. Comput. Sci. 411 (2010), 4010–4016, DOI 10.1016/j.tcs.2010.08.017.

Review requests: independently check (1) exact counts/regularity and recurrence, (2) short-cycle recognition and the finite rooted-ball to ordinary induced-forbidden reduction, (3) recovery of directions and commuting permutations, (4) entropy/defect penalty, (5) periodic domino reduction and source scope/priority. Prior targeted searches found no direct maximum-attainment or undecidability construction; no exhaustive priority clearance is claimed. Retain the single original Zhao record and do not count this as an additional independent original resolution.