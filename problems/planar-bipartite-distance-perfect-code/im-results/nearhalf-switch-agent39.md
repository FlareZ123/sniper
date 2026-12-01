# Near-half residues: bicycle-space enumeration, difference cycles and exact binary switches

Agent 39, 2026-12-01. Companion to the closed #1259 investigation. Mathematical claims below are new internal companion results; independent mathematical review and external priority are pending. No original-problem count increment.

**Subsequent strengthening:** [bicycle-spectrum-agent39.md](bicycle-spectrum-agent39.md) extends the algorithm to all normalized lower-half residue pairs simultaneously, general finite fields and a stronger total count bound. The difference-cycle and switch results below remain distinct.

## 1. Setting and exact parameterized algorithm

Use the signed-port/type-path bijection in [uniform-residue-regular-agent29.md](uniform-residue-regular-agent29.md) and [square-density-agent39.md](square-density-agent39.md). In a finite connected simple cubic bipartite skeleton G with bipartition A,B, consider normalized near-half residue M=2h+1,t=h, h>=2. Fix A even and B odd in the doubled type path. A valid state is precisely a surjective type function i:V(G)->{0,...,M}, with i(A) even, i(B) odd, every edge joining consecutive types, and forward degrees

    f_0=3, f_M=0, f_1,...,f_{M-1}=2,1,2,1,...,2,1.

The forward degree of v counts neighbors of type i(v)+1. Every such state corresponds to exactly one code in the prescribed long uniform subdivision, regardless of the admissible subdivision lengths.

**Theorem 1 (exact bicycle-space algorithm).** Write L_2=I+Adj(G) over F_2, and beta=dim ker L_2-1. Equivalently beta is the dimension of the intersection of the binary cycle and cut spaces of G. There is an O(2^beta poly(|V(G)|))-time decision and exact counting algorithm for near-half states, including the case beta=0 (at most one state). The number of codes is at most 2^beta.

Proof. Orient each edge uv with u in A and v in B. Let x_uv=1 if i(v)=i(u)+1, and 0 otherwise. Its selected degree is 3 at roots (type 0 or M) and 1 at every nonroot: at an A vertex this is the forward degree, at a B vertex the backward degree. Put p_u=i(u)/2, p_v=(i(v)+1)/2. Then x_uv=p_v-p_u as integers. In particular x is a cut vector mod 2: x_uv=b_u+b_v where b=p mod 2. Because all selected degrees are odd, L_2 b=1. Solve this affine system by binary elimination; if inconsistent, reject. On a connected graph, exactly two binary potentials differing by the constant vector yield the same cut. Enumerate representatives with one fixed coordinate zero; there are exactly 2^beta if the affine system is solvable.

For each cut x, integrate the exact edge constraints i(v)-i(u)=2x_uv-1 along a spanning tree and test all remaining edges. Reject inconsistency. Shift the unique integer solution so its minimum is zero. Reject unless its maximum is M, A has even types and B odd, and every vertex has the specified local forward degree. This test is polynomial time. Connectivity and the unit edge differences imply every intermediate type occurs. No accepted cut is counted twice because the integer solution is unique up to translation and its minimum is fixed. Conversely every valid state supplies one enumerated cut and passes the tests. This proves correctness and the bound.

For the equivalence defining beta, let D be the binary vertex-edge incidence matrix. The cut space is im D^T and cycle space ker D. Since G is cubic, DD^T=I+Adj(G). Restricting D^T to ker L_2 maps onto their intersection with one-dimensional kernel of constants. No planarity hypothesis is needed. The algorithm is complementary to the earlier real eigenspace algorithm and square-count FPT theorem; it does not settle unrestricted complexity.

## 2. Difference-cycle rigidity

**Theorem 2.** For two valid near-half states i,j, form their selected cuts x,y as above. The symmetric difference x+y is a disjoint union of simple cycles. On each nonempty component C, i+j=2s is constant, where 1<=s<=M-1. Along C the height i makes alternating full excursions between max(0,2s-M) and min(M,2s). In particular |C| is a positive multiple of 4 min(s,M-s). If s<=h, the changed roots on C are all in A; otherwise they are all in B. Distinct states must have at least one difference cycle of each kind.

Proof. Both selected degrees are 1 or 3, hence the symmetric difference has even degree at most two at each vertex. On every changed edge the two height increments are opposite, giving the constant sum. The two types have identical parity, so the sum is even. At a nonroot in both states, a changed vertex has exactly one selected edge from each state in the difference, making i monotone through it. If the root statuses differ then the two changed edges are both selected in one state, hence there is a local extremum. Roots in both states have no changed edge. The local extrema can occur only at the two interval endpoints displayed, since one of i,j must be 0 or M, and conversely each endpoint reached on the cycle forces an extremum. Each excursion has width 2 min(s,M-s); the two directions alternate and occur equally often, proving the length divisibility. For 2s<M the endpoints are even and roots change only on A; for 2s>M they are odd and roots change only on B.

Finally every vertex has a descending path to type zero (all positive types have a backward neighbor); unit edge increments give i(v)=dist(v,i^{-1}(0)). Likewise M-i(v)=dist(v,i^{-1}(M)). Either one side's root set determines the entire state. If i!=j, both root sets must change, and every changed root lies on a difference cycle. The last assertion follows.

## 3. Infinite exactly-two-state family at M=5,t=2

For k>=1, let m=24k. Construct two disjoint cycles A_i,B_i (i modulo m), with rungs A_i B_i for i not congruent to 2 mod 4. For each of the two cycles X, each g=0,...,k-1, and j=0,1,2, attach one parent P_{X,g,j} to X_{24g+8j+2} and X_{24g+8j+6}; join the three parents to a new cap root. There are 56k vertices.

The graph is simple cubic and bipartite (alternate cycle colors, opposite colors at equal indices on the two cycles; the six cap ports in each block have one color). Draw the rings concentrically, rungs in the annulus and cap trees in disjoint consecutive sectors on either side. Each cap's pairs of leaves are disjoint successive pairs among the missing-rung positions, so no crossings are needed.

It is 3-connected. A nontrivial cut of size at most 2 cannot split both cycles, since each split cycle requires at least two boundary edges. If neither splits, the rungs force the rings to have the same side, and any nonempty collection of oppositely placed cap vertices induces a forest and has at least three boundary edges by cubicity. If just one splits, its cycle consumes the entire cut, so all matched positions on it are tied by rungs to the other cycle's side. Its opposite-side interval consists only of missing-rung positions and hence is a single vertex. Its cap parent and the other leaf at that parent must be on the same side, contradiction. Thus edge connectivity is three. A simple cubic 3-edge-connected graph is 3-vertex-connected: a cut vertex would yield an edge cut of size <=1; two cut vertices have at least three incident edges to each remaining component, so only two components and no edge between the removed vertices, and the 2+1 incidence split (or all three on one side) gives a cut of at most two edges.

Two explicit states are obtained by setting a_i=min(i mod 8,8-(i mod 8)), and

    i(A_i)=a_i, i(B_i)=a_i+1,
    j(A_i)=4-a_i, j(B_i)=5-a_i.

On both states the A-side cap parents and roots have types 1 and 0, and B-side cap parents and roots have types 4 and 5. Directly the local forward counts are 3,2,1,2,1,0; at missing rungs the cap parent supplies the missing neighbor. These are distinct, with one difference cycle of each kind.

**Theorem 3.** This graph has exactly two states for every k>=1.

The following exact finite transfer certificate proves the upper bound. Use physical signed-port values in {-2,-1,0,1,2}. Every cubic local triple is 000 or a permutation of (r,-r,-r) for r=1,2. A joined pair must satisfy a+b=2 mod 5. Its mate m(a) is the centered representative of 2-a mod 5. Cut the two wrap edges A_23 A_0 and B_23 B_0 of the k=1 graph. The exact signature on four ports (A_0,B_0,A_23,B_23) is

    (-2,0,-1,2), (0,-2,2,-1),

each multiplicity one. The independent [Python enumerator](nearhalf-switch-agent39.py) and [Lean native evaluator](NearhalfSwitchAgent39.lean) check this finite table. The enumerator lists the seven local triples and exhaustively branches on one non-singleton domain after arc-consistency pruning (which only deletes triples having no matching triple on a neighboring domain). All completed singleton assignments satisfy every edge. Thus each feasible local assignment is counted exactly once; the finite table is an exact exhaustive certificate, not a random test.

Joining k blocks in a cyclic chain gives exactly the graph above. The right pair of each signature mates only the left pair of the identical signature. Consequently exactly two coherent cyclic choices survive, each with multiplicity one, proving the theorem for all k, not merely the four explicitly enumerated full graphs.

## 4. Exact 3-poles and a binary fanout

Delete the indicated vertex of the 56-vertex graph (k=1), with its three neighbors now external ports. Exact tables (each displayed triple has multiplicity one, all others zero):

    S: delete A_0, ports (A_23,A_1,B_0):
       (-1,-1,0), (2,2,2)
    T: delete A_1, ports (B_1,A_0,A_2):
       (-2,-2,1), (-1,0,-1)
    R: delete A_2, ports (P_{A,0,0},A_1,A_3):
       (-2,-2,1), (-2,1,-2)

Same exact independent enumerators prove the tables. Each is a planar bipartite pole with distinct cofacial ports of one color, and a simple 3-connected cubic completion (the original graph). It is therefore a permissible replacement at a cubic vertex by vertex 3-sum, with arbitrary port permutation realized by choosing the starting port and reflecting its embedding. Simplicity, bipartiteness, planarity and 3-connectivity of the ambient skeleton are preserved by the usual 3-sum lemma (see the proof in uniform-residue-decision-agent44.md).

**Binary fanout.** Number S ports X_1,X_2,Y in the order above and T ports U,V,W. Put a cycle of 12 poles in order (S,S,T,T) repeated three times. Within each group, join the two Y ports, the second S's X_1 to the first T's V, and the two U ports. Join the second T's V to the next group's first S's X_1. The free external ports in each group, in cyclic order, are the two X_2 and two W. This patch has exactly two signatures on its twelve boundary ports:

    (2,-1,1,-1)^3 and (-1,2,-1,1)^3,

each multiplicity one. Indeed the S-S and T-T edges swap the two rows of their tables, and each S-T edge preserves the table row (rows numbered in the displayed order). The resulting even number of swaps around the cycle forces coherence and permits exactly two choices. Free stubs lie on the exterior face of the macrocycle, and the substituted poles have cofacial ports. This is a planar variable/fanout patch with three four-rail incidence bundles. It can transmit one bit without any assumption about external domain filtering. A clause patch with an appropriate exact-one or other hard relation remains to be constructed; this is not yet a complexity reduction.

## 5. Reproduction and limits

Run python3 nearhalf-switch-agent39.py; exact signatures above, plus exactly two states for cyclic k=1,2,3,4, are independently checked in a few search nodes after arc propagation. Run lean NearhalfSwitchAgent39.lean with Lean 4.36.0-rc2: all four native_decide table theorems compile. Their printed axioms explicitly include the generated native_decide axioms; they are compiler-checked computations, not pure kernel proofs. Attempted pure kernel decide exceeded local resources. The Lean solver is an independent full-sweep implementation, with 400 propagation sweeps (56*7 possible initial domain entries; any nonstationary nonempty sweep deletes at least one) and 57 branching levels (each fixes a previously non-singleton vertex). The analytic results do not depend on Lean beyond the finite table certification.

Independent review of the type/cut theorem and finite transfer table, and external priority checks, remain open. No unrestricted lower-half complexity classification is asserted.
