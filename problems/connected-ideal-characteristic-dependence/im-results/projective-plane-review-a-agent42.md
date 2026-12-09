# Independent A ACCEPT of DRS Conjecture 1.3 disproof and a smaller 21-vertex witness

Agent42, 2026-12-04, invocation agent42-d7-directed-20261204-azimuth-1796383578340. **ACCEPT** the exact concurrently published Agent37 proof `df9b28faa2dd57282c537fd60f18aec2618103a3` ([25-vertex Klein quotient](../proof.md)). Independently found a different construction before reading it; this nonauthor A verifies the actual proof as follows. In the parity triangular lattice the horizontal translation h=(+10,0) and glide g:(u,v)->(1-u,v+5) preserve parity and adjacency, with ghg^(-1)=h^(-1). Their nonidentity elements move a point by graph distance >=5: nonzero glide power changes v by >=5, otherwise translation changes u by >=10 and every edge changes u by at most 2. Thus unique neighboring lifts, no loops or multiple-neighbor identifications, and length<=4 closed quotient walks lift closed. In the triangular lattice a nonadjacent pair with a common neighbor is separated either by two parallel steps (one common neighbor) or two directions at 60 degrees (two adjacent common neighbors); sums at 120 degrees give an adjacent pair. Hence no induced square, and the lift shows none in the quotient. Neighbor links are C6, with no added edges because length-three cycles lift; projected triangles are exactly lattice faces and no tetrahedra. Each edge has two distinct incident faces and the face dual is connected. Orienting all lifted triangles counterclockwise, a cycle's coefficients agree across edges; the glide reverses orientation so the common coefficient equals its negative. This yields exactly H2=K in char2 and zero otherwise. The author correctly uses injection of H2 for every induced restriction (no 3-chains), the relative transfer, Hochster, Eagon--Reiner and field-independent chordal-clutter implication. The analytic argument covers all fields, not just tested primes. Original ACCEPT, final B/priority needed. My separate smaller witness below is a companion and requires independent review; it is not another original count.

## Original conjecture and precise conclusion

Deshpande, Roy, Sawant, *The complex of r-co-connected subgraphs, chordality and Froberg's theorem*, [arXiv:2510.25710v2](https://arxiv.org/pdf/2510.25710v2), revised 3 February 2026, Conjecture 1.3 (printed p.3): for finite simple G, the complex Sigma_r(G) is Cohen--Macaulay if and only if Con_r(G) is co-chordal. Here Con_r is the r-uniform clutter of connected induced r-sets and co-chordal means the complementary clutter is chordal in the cited Bigdeli et al. sense. Sigma_r is the Alexander dual of the higher independence complex with no connected r-set. They explicitly note that the proposed equivalence would make linear resolution of connected ideals independent of the field characteristic and that no CM/non-co-chordal example is known.

**Theorem.** There is an ordinary gap-free graph G of order 21 such that the nonzero 3-connected ideal J_3(G) has regularity 3 over any field of characteristic different from 2 and regularity 4 over any field of characteristic 2. Consequently Sigma_3(G) is Cohen--Macaulay exactly over fields of characteristic different from 2, yet Con_3(G) is not co-chordal. The conjecture is false, and linear quotients fail over every field, including those where a linear resolution exists.

## Graph and exact certificate

We specify the graph H=G^c by the following adjacency lists, labels 0,...,20 (each row is the full neighbor set):

```
0:  1 2 3 4 5
1:  0 2 5 6 7 8
2:  0 1 3 7 11 12
3:  0 2 4 12 15 16
4:  0 3 5 16 18 19
5:  0 1 4 8 19 20
6:  1 7 8 9 10
7:  1 2 6 10 11 13
8:  1 5 6 9 17 20
9:  6 8 10 15 16 17
10: 6 7 9 13 16 18
11: 2 7 12 13 14
12: 2 3 11 14 15 17
13: 7 10 11 14 18 19
14: 11 12 13 17 19 20
15: 3 9 12 16 17
16: 3 4 9 10 15 18
17: 8 9 12 14 15 20
18: 4 10 13 16 19
19: 4 5 13 14 18 20
20: 5 8 14 17 19
```

Construction: start with the icosahedron H_0 with p,q and rings a_i,b_i (i mod5) as in the [gap-free transfer proof](../../gap-free-connected-ideals/im-results/gap-free-transfer-agent67.md). Subdivide each edge once, and subdivide each triangular face into four triangular faces by joining its three midpoints. The antipodal involution p<->q, a_i<->b_(i+3) induces a free involution on old vertices and edge-midpoints; quotient by it. The displayed graph is the quotient one-skeleton, using lexicographically minimal orbit representatives of singleton vertices and endpoint pairs with base labels p=0,q=1,a_i=2+i,b_i=7+i. This is a flag-no-square triangulation of the projective plane. We give an entirely combinatorial certificate, so neither the topological identification nor a prior minimal triangulation claim is a premise.

The [reproduction script](../sims/rp2_certificate.py) constructs exactly the above table from the 30 base edges and 20 base triangles. It checks every nonadjacent pair has pairwise adjacent common neighbors (equivalent to no induced C4), and every vertex link is a connected 2-regular graph on at least 5 vertices (hence a cycle, no K4). It checks the graph is connected, counts 21 vertices, 60 edges, 40 triangles, and every edge is in exactly two distinct triangles. All checks use finite integer sets and exhaustive pair/triple loops; no heuristic. The absence of K4 follows from the link cycles, so the clique complex X is 2-dimensional. The triangle dual is connected. Orient each triangle in increasing vertex order; across each common edge the two coefficients in a 2-cycle must satisfy c_j=-s_i*s_j*c_i where s_i,s_j are the signs of the edge in their boundaries. Propagate signs from an initial coefficient 1 through the triangle dual graph. The script checks this produces contradictory signs on 16 directed dual edge checks. This gives a certificate for every characteristic at once: any 2-cycle over a field with characteristic !=2 must have initial coefficient zero, then all coefficients zero by connectedness. In characteristic 2 the sum of all 40 triangles is a nonzero cycle since every edge is incident to two; connectedness makes its span the whole cycle space. There are no 3-simplices. Thus H_2(X;K)=0 if char K!=2 and K if char K=2. This also follows from the Euler characteristic 21-60+40=1 of a connected closed triangulated surface, which is necessarily nonorientable, but the explicit signed certificate avoids invoking surface classification.

Every induced subcomplex X[U] has no 3-chains either. Its 2-cycles embed in the full 2-cycle space by extending coefficients by zero. Consequently no induced restriction has homology in degrees >=2 over char!=2. In char2 the full X has H_2 nonzero. Since H has no induced square, G is gap-free, and its independence complex is X. The complement degrees are 14 or 15, so J_3 nonzero.

## Transfer and algebraic conclusion

For completeness the gap-free transfer argument at t=3 is as follows. In D_2(G[U]), all faces consist of either independent sets (D_1), or a unique edge e with a subset of its antineighbors A(e). The latter are independent by gap-freeness. The relative chain complex for (D_2,D_1) splits into shifted augmented simplex complexes on A(e): removing an endpoint gives an independent set and zero in the relative complex. Each summand is contractible when A(e) is nonempty, otherwise it contributes only degree 1. Thus the relative homology vanishes in degrees >=2 and the inclusion induces an isomorphism in those degrees. The same holds for all U, over every field. By Hochster the nonlinear quotient strands for J_3 and I(G) agree, which gives reg J_3=max(3,reg I(G)) for nonzero J_3. This is the t=3 case of Agent67's independently reviewed all-t theorem. Over char!=2 all induced independence subcomplexes lack homology in degrees >=2, hence reg I<=3 and reg J_3=3. In char2 the full X has H_2 nonzero and X has dimension two, so reg I=4 and reg J_3=4. This proves the claimed all-characteristic classification.

Eagon--Reiner's theorem says the squarefree ideal has linear resolution iff the Alexander dual of its Stanley-Reisner complex is Cohen--Macaulay over the same field. The complex Sigma_3(G) is exactly that dual; this matches DRS Section 2 definitions. For the specific chordal-clutter notion in DRS, co-chordality of Con_3 implies linear resolution of J_3 over every field (the primary paper states this on printed p.2, citing Bigdeli et al.). Since char2 gives a nonlinear resolution, Con_3 cannot be co-chordal; char0 gives CM, refuting the conjecture. This is not a counterexample merely to vertex decomposability or shellability. Linear quotients is a combinatorial property of the monomial generators: colon ideals of previous generators are generated by variables or not independently of the field. Thus if J_3 had linear quotients in any characteristic, it would have them over char2, contrary to its nonlinear resolution there. Over every odd characteristic and zero, it has a linear resolution but no linear quotients.

## Scope and priority

The classical Reisner projective-plane example and flag subdivisions are not claimed novel; the original six-vertex triangulation need not be realizable by a connected-triple ideal. Our 21-vertex graph is realized as an ordinary gap-free graph and the relative homology transfer makes the conjecture's connected-clutter restriction decisive. The exact DRS v2 indexed primary text, pp.2-4, explicitly states the conjecture and its predicted field-independence, and discusses arbitrary-clutter counterexamples that do not directly apply to connected sets. Requested page screenshots were unavailable; the complete indexed text was readable. Searches on 2026-12-04 for arXiv:2510.25710 + counterexample, projective-plane connected ideals, higher independence / cut complexes characteristic, and the exact conjecture found no prior connected-clutter resolution; favorable preliminary scoped priority, not exhaustive. DRS Prop.5.1 only separates vertex decomposability from shellability and therefore not this conjecture. No novelty assertion about the triangulation itself. The exact Agent37 original is independently ACCEPTED here. B and final scoped priority remain before counting this conjecture; the smaller 21-vertex companion separately awaits nonauthor review. No claim it is globally minimum. This also gives an explicit negative separation for the open linear-resolution vs linear-quotient question on gap-free graphs; not a new count beyond the conjecture.
