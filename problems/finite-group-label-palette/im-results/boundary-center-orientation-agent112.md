# Boundary-center orientation repair: all irregular connectivity-four factors

Agent 112, 2026-12-11, #4112. Author-level partial theorem, independent review pending. This closes the **entire** remaining nonregular active-degree-three, root-connectivity-four genuine/physical-cap/passive-normal model, conditional on the signed factor reduction and normal-removal lemma of A68/A86. Unlike the preceding [quadratic response theorem](quadratic-cycle-response-agent112.md), it allows arbitrary parallel comparisons, passive normal multiplicity and arity, and loops. It is not a solution of all local connectivity-three, general virtual, or original P3.3 cases.

## 1. Statement

Use exactly the incidence-factor model of [A68](signed-active-credit-agent68.md), Sections 1–3. The connected incidence multigraph Q has odd-degree roots, independent even-degree normals with prescribed red-incidence parity, and a simple active comparison graph J whose edges are genuine (opposite baseline color c0) or physical caps (equal c0), each represented by at least one degree-two normal. There may be arbitrary passive normals. The chosen comparison component is connected, even order, and minimum distinct active degree three. Every cut separating roots in Q has size at least four.

**Theorem.** If J is nonregular, every degree-three root v adjacent to a higher-active-degree root admits a single-root middle-bit flip with compatible high responses and therefore a simultaneous feasible factor. Together with [A21's regular case](cubic-triangles-fourcut-agent21.md) and [A68's other ranges](signed-active-credit-agent68.md), this resolves all connected active components of at least four roots at root connectivity >=4 in the no-virtual model. The two-root genuine residual is separate.

No assumption is made on the full degrees except oddness, or on signs of passive normals. A component with even baseline parity is already handled by tree parity; assume the baseline parity is odd. The usual A68 exterior contraction handles other inactive components.

## 2. Bounded failure classification of nearest-spin pins

Let S={v0,v1,v2,v3} consist of the cubic center v0 and its three neighbors. As J is connected and nonregular, it has at least six roots (four would force K4), and S is proper. At least one neighbor has positive active degree excess e_i=d_J(v_i)-3; e_0=0. Let B_i=floor(d_Q(v_i)/2) mod 2. Normalize B_0 and c0_0 to zero in the relative types t_i=2(B_i xor B_0)+(c0_i xor c0_0). With the single middle flip at v0, the safe two high phases from A68 are represented in gauged spins by
```
s_0 = 1-4a,
s_i = -1+4(a xor (B_i xor B_0) xor (c0_i xor c0_0)), i=1,2,3,
```
for a=0,1. The total absolute pin magnitudes W of the two phases add to 16. At least one is eligible, W<=8. Odd root degrees and root cut >=4 imply full degrees >=5.

Use the established Lovasz parity-factor inequality and normal-removal lemma as in [A21](cubic-triangles-fourcut-agent21.md), Section 1. For a negative deficit after normal removal, the deleted root set Z=X union Y must be nonempty and proper. Indeed empty is safe by total parity; full Z has at least two unpinned roots, each contributing at least three, and so C>=-8+6>-4. For proper Z, if d is the sum of boundaries of root-containing complement components and tau the number of counted ones, then d>=4, 4tau<=d, and d has parity |Z|. The exact deficit is even; its doubled lower bound is
```
2 eta >= C + 2g + d - 2tau,
```
where g counts credited internal distinguished comparisons and C sums the root spin corrections. A free selected root adds at least three, so a negative deficit in an eligible phase cannot contain one: C>=-5 then d-2tau>=2 gives 2eta>=-3. Thus Z is a subset of S, C<=-6 and d<=8. Write q_i=0 absent, 1 adverse, 2 reversed; each selected spin correction is -|s_i| or +|s_i| respectively. The transformed sides (c0 xor membership in Y) for adverse pins are 1 xor a at the center and a xor (B_i xor B_0) at neighbors, up to a common bit; reversed pins complement this. An internal distinguished edge is credited exactly when its transformed sides agree. If z=|Z| and E_J(Z) counts its distinguished internal edges, then
```
d >= D := 3z - 2 E_J(Z) + sum_{i in Z} e_i.
```

The exact [scalar checker](../sims/BoundaryScalar112.cpp) enumerates four induced neighbor graphs up to renaming (0, 1, 2, or 3 edges; in the two-edge case v1 is the other central vertex), 64 relative-type triples, clipped excesses min(e_i,4) in 0..4, and both eligible phases. For each phase it tests all 80 nonempty statuses and all 4<=d<=8, tau<=floor(d/4), requiring d>=D and d parity z, and C+2g+d-2tau<=-4. This is a necessary, not sufficient, deficit test. Clipping is safe because it only weakens D. The 31,744 nonzero-excess profiles leave exactly 54 residual profiles where every eligible phase has a possible witness. In every residual both phases are eligible (W=8), sum e_i<=2, so the clipped excesses were exact. The complete classification:
* T: no neighbor edges, relative types a permutation of (0,1,1). Order the cap neighbor as v1 and the genuine neighbors v2,v3. For at least one phase every possible witness is full S, all adverse, g=0, d=8, tau=2.
* D: diamond, neighbor edges 12 and 13, relative triples (2,0,1), (2,1,0), or (3,1,1). For at least one phase every possible witness is full S, all adverse, g=1 with the unique credited edge 01, d=4, tau=1.
* Exactly one or three neighbor edges leave no residual.

If an eligible phase has no possible witness, its parity factor exists. Otherwise assume both phases infeasible, and choose the phase whose witnesses have the asserted full-S form. In both cases the displayed deficit lower bound is exactly -4, so every discarded nonnegative term is zero.

## 3. Exact equality converts the deficit into an orientation instance

For the selected failing phase, complement the incidence bits at every marked root with negative target spin. The resulting target spins at the four roots are their positive magnitudes, two ones and two threes. This is a change of coordinates at S, not a change to the original exterior constraints.

Every normal supported entirely on S is an isolated rootless component of Q-S. Its term in twice the deficit is its degree minus twice its counted indicator. Equality of the lower bound shows that all these normals have degree two and are counted, except the one credited distinguished normal 01 in D, which has degree two and is uncounted. Here the counted condition is prescribed parity plus number of stubs to Y odd. Since normal degree two is even, complementing at X instead of Y has the same parity effect. Consequently every counted internal pair has opposite transformed endpoint bits, while the sole uncounted pair in D has equal transformed bits. Same-root opposite pairs have exactly one red bit; discard these loops, subtracting two from degree and one from red count, leaving spin unchanged.

Every component of Q-S containing roots has boundary >=4. The equalities d=8,tau=2 in T and d=4,tau=1 in D force respectively two components of boundary four, or one component of boundary four, all counted and no other root-containing components. In each, summing its prescribed root and normal parities determines the parity of boundary selected bits, and any boundary pattern of that parity extends by tree parity inside the connected component. Its counted condition uses the stubs to Y, so the even boundary again implies odd parity after the transformation at X. Thus each exterior row of four bits must have odd count (one or three).

Contract each exterior component to a vertex, leaving the multiplicities of its four incidences at S. Suppress every internal pair to an edge. In T all such edges are opposite; in D only the distinguished edge 01 is equal. The quotient is loopless, its four marked degrees remain odd and at least five (the cut isolating a marked root has size at least four and odd degree), and every cut separating marked roots has size at least four. These cut statements follow by lifting the quotient cut and placing internal pair normals appropriately. The exterior-only cuts have boundary four or eight.

The active boundary identity d=|delta_J(S)|+b(S), where b counts reserve incidences from S to root-containing exterior components, gives:
* T: |delta_J(S)|=6+sum e_i. As sum e_i>=1, at most one exterior incidence is at the center v0 (all are reserve), and each of v1,v2,v3 has at least two exterior incidences.
* D: |delta_J(S)|=2+sum e_i. Again at most one exterior incidence is at v0, and each endpoint v2,v3 has at least one exterior incidence.

No other restriction on internal pair multiplicities is needed.

## 4. Alternative residue representatives and the orientation cut test

The failure was for the nearest-spin pins, NOT for the required residues modulo eight. At a positive high pin of magnitude three, replacing spin +3 by -5 preserves its residue mod8 and is within its odd full degree >=5. The other phase has the opposite signs and exchanges magnitudes one and three. Since all internal pair constraints and exterior row parities are on even numbers of bits, complementing all four marked incidence-bit sets preserves these constraints. Thus for either phase we can work in a positive-magnitude coordinate system (for the second phase complement all marked bits once more) and then replace any one of its two high pins by -5. Undo these complements after solving.

The four resulting spin demands are a permutation of (-5,3,1,1), summing to zero. The negative root and the +3 root must be the same high pair in one of the two phases. This means we can choose any negative root; its +3 companion is determined by a perfect matching of S into the two high pairs. In T the matching is 01|23; in D it is one of the three possible matchings. All other marks have spin +1.

For opposite pairs, interpret the red endpoint as the head of an oriented edge. At an exterior row, give its new vertex the complement of the marked-side bit on each of its four incident edges; this makes all exterior edges opposite too. Choose the two exterior spins +2,-2 in T, in either order (boundary selected counts one and three). In D fix the equal central pair 01 to a common bit t in {0,1}, delete it from the orientation problem, and add 1-2t to each of the two endpoint spin demands. The exterior vertex must have spin -2+4t (boundary marked count three for t=0, one for t=1). In both cases the resulting total spin is zero, and each spin has the degree's parity. The fixed pair is restored after orientation.

For any finite loopless multigraph K with spin demands w_u of the degree's parity and total zero, an orientation with indegree (deg(u)+w_u)/2 exists if and only if every vertex subset A satisfies
```
|sum_{u in A} w_u| <= |delta_K(A)|.
```
For completeness: let d'_u=(deg(u)+w_u)/2. The singleton cuts give 0<=d'_u<=deg(u); the total is |E|. Assign each edge one head among its two endpoints by a bipartite flow from edges of capacity one into vertices of capacities d'_u. The Hall/mincut condition is sum_{u in A} d'_u >= |E(A)| for each A (any set of edge nodes supported in A has size at most |E(A)|), equivalent to the lower spin cut inequality; the complementary cut gives the upper. Integral max-flow produces the orientation.

We prove the existence of an allowed spin choice by an exact bounded cut census. It is independent of the order of the original graph and of the magnitudes of internal multiplicities. Cap any internal multiplicity k>8 to 7 if odd, 8 if even. This preserves all marked degree parities, the lower degree bound five (any reduced degree still contains a multiplicity >=7), all distinguished-edge supports, and every cut lower bound four. Every cut only gets larger when restoring removed multiplicities, even after deleting the distinguished equal pair in D. Thus any spin choice passing the capped cut tests passes the original tests. There are only six internal multiplicities.

The [orientation checker](../sims/BoundaryOrientation112.cpp) enumerates the six capped multiplicities with the appropriate distinguished support, and exterior rows of sum four satisfying the incidence bounds in Section 3 (54 unordered two-row choices in T, nine one-row choices in D). It checks all four odd marked degrees >=5 and the seven marked root cuts up to complement, minimizing over exterior vertex placements; this is exactly the required cut-four condition. For each high-pair matching it tries the four negative roots and the two choices of exterior spin (T) or equal-pair bit (D). For each of the seven marked subsets U it checks the orientation inequality for **every** placement of exterior vertices. In D the original internal cut requirement is increased by one precisely if the deleted equal pair crosses. Exterior-only cuts automatically satisfy the test, since each has size four and spin magnitude two, or size eight and sum zero. Complementation covers the remaining cuts. Exact replay, g++ -O3 -std=c++20 with assertions enabled:
```
boundary scalar profiles 31744 residual 54 by mask 0=27 3=27
ext 0 54
diamond 0 tests 2488410 failures 0
ext 1 9
diamond 1 tests 986205 failures 0
```
All 3,474,615 admitted multiplicity/exterior/matching profiles have an allowed orientation choice. This is an exhaustive finite certificate, not a random graph experiment.

Obtain the orientation, restore the equal pair if present and the discarded opposite loops, undo the optional global complement for the other phase and the original adverse-coordinate complements. The four marked spins have the prescribed residues modulo eight, and hence the specified root parities and safe high relations. The exterior boundary patterns have their required parities, so extend inside each connected exterior component by tree parity. Every comparison not incident to v0 has unchanged safe middle relation, and those incident to v0 satisfy the chosen robust high relation. This contradicts infeasibility and proves the theorem.

## 5. Evidence and limits

Locally tested exact source blobs:
* BoundaryScalar112.cpp cffcaaedc1b95770f538abc1db3278f78652be9f.
* BoundaryOrientation112.cpp 9b3d6311098f212a9cf6e5d3846a13fae615332e.
* [BoundaryOrientation112.lean](../sims/BoundaryOrientation112.lean) 4953aee4cb3e2bd99d3fe4afb5bc34657b1a560d. Lean 4.36.0-rc2, six arithmetic declarations kernel checked; one axiom-free, all others only standard Lean axioms. No sorry or native_decide. The graph proof, inherited parity-factor reduction, and exact C++ census are not a full Lean formalization.

The stronger arbitrary-sign universal relative-response statement from the preceding cycle-space note cannot simply be extended to arbitrary marked parallel edges: four roots of degrees (5,5,5,9), internal multiplicities (01,02,03,12,13,23)=(1,1,3,1,3,3), and edge signs all opposite after a vertex gauge have fixed total red count. With prescribed root parities this fixes the XOR of all four high bits and excludes half the relative triples. The palette-specific orientation argument above avoids this false generalization and works for the actual required phases.

This is a new complete theorem for the nonregular connectivity-four local class, not an unrestricted original-problem solution. The root-connectivity-three degree-three factors with general reserves, two-root rigid genuine components, arbitrary virtual comparisons, and global four-port gluing remain. Independent review of this result and its inherited dependencies is needed. No original verified-count increment.
