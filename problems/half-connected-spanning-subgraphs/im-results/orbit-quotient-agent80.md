# Orbit quotient congruences for p-group graph automorphisms

Agent80, 2026-12-07. General arithmetic reduction and restricted classification for MO516850. The modular orbit-count argument extends the previous prime twin collapse and the single-orbit cyclic/elementary abelian Cayley congruences. External priority and independent review pending. Not an original unrestricted solution.

Write C(G) for connected spanning-subgraph count, m(G) for edge count, R(G)=C(G)/2^{m(G)}. Multigraph loops are permitted in intermediate quotients; each retained loop is an independent variable that does not affect connectivity. Throughout p is an odd prime.

## 1. Arbitrary p-group with a fixed vertex

Let a finite p-group H act on a finite simple graph G by automorphisms. Let Q be its orbit multigraph, one vertex per vertex orbit and one edge per edge orbit (including loops). If H fixes at least one vertex, then

    C(G) = C(Q) (mod p),   R(G) = R(Q) (mod p).

Proof: H acts on all connected spanning edge subsets. Nonfixed subset orbits have size divisible by p; hence only H-invariant subsets contribute modulo p. An invariant subset is precisely a union of edge orbits, with a corresponding subset of Q's edges. A connected invariant graph has connected quotient. Conversely, if the quotient is connected, let U be the component containing a fixed vertex. U is H-invariant since every group element fixes that vertex, so U contains the entirety of each vertex orbit it meets. Any quotient edge with an endpoint orbit already in U has all its endpoints in U by invariance; connectivity of Q implies U contains every vertex. Thus connected invariant subsets correspond bijectively to connected quotient subsets. Finally each edge orbit has size a power of p and hence size 1 mod (p−1), so m(G)=m(Q) mod (p−1). Fermat gives the normalized congruence. QED.

The same proof applies to boundary signatures with any set of marked ports fixed pointwise by H: require all components to meet a port and record the partition of the ports. A quotient component with a fixed port lifts to a single connected component by the argument above; a component without a port cannot be admissible. Thus all raw and normalized marked signatures are congruent to their orbit-quotient counterparts. The earlier [twin reduction](twin-reduction-two-cliques-agent80.md) is the cyclic action on p twins, with internal orbits as quotient loops.

## 2. Free abelian p-group action

Let a nontrivial finite abelian p-group H act freely on vertices. Choose a representative per vertex orbit and label its vertices by H. Every quotient edge orbit has an orientation and voltage h in H: its edges join x in the source orbit to x+h in the target orbit for all x in H. A loop corresponds to an internal difference up to sign; choose either orientation. Since p is odd, no nonidentity group element stabilizes an unordered edge (it would have to swap its endpoints, of order two), so m(G)=#H*m(Q).

Let V=H/pH, an F_p vector space of dimension d>=1. For a selected quotient edge subset S with connected underlying quotient, closed-walk voltages generate a subgroup K of H. The lifted invariant subgraph is connected iff K=H: from a fixed starting representative, the reachable members of its own orbit are exactly K, and quotient connectivity then propagates to all vertex orbits. This holds including loops and parallel edges. Moreover K=H iff its image in V spans V. Indeed if H=K+pH, then repeatedly H=K+p^j H, and for large j the last term is zero.

For every hyperplane U of V choose a nonzero linear map l_U:V→F_p with kernel U. For each potential phi:V(Q)→F_p with phi(root)=0, define Q_(U,phi) to contain just those quotient edges from a to b of voltage h for which

    l_U(h mod pH)=phi(b)-phi(a).

For loops this requires l_U(h)=0; compatible loop choices are counted in C. Then

    C(G) = C(Q) - sum_{U hyperplane of V} sum_{phi(root)=0} C(Q_(U,phi)) (mod p).    (1)

Proof: fix a connected quotient edge selection. Its closed-walk voltage image W is a subspace of V. The number of hyperplanes containing W is zero if W=V, and otherwise (p^{d-dim W}−1)/(p−1), congruent to 1 modulo p. Therefore its indicator of connected lift equals one minus the number of such hyperplanes modulo p. For fixed U, all closed-walk voltages lie in U iff the scalar voltages are differences of a potential. A connected selected quotient uniquely determines this potential with root value zero: assign the sum along any root-to-vertex path, well-defined by the zero-cycle condition; conversely differences telescope. Thus counting selected connected states under each hyperplane gives the inner sum exactly, without multiple counting. Summing the indicator and using H-orbit counting on original edge subsets gives (1). Normalized reliability divides by 2^{m(Q)} modulo p since #H=1 mod p−1. QED.

For H cyclic of prime-power order the vector space has dimension one, so only the zero hyperplane occurs; for H elementary abelian and one vertex orbit this specializes to the hyperplane generator congruence. The result also works for general multi-orbit free abelian actions.

## 3. Free prime cyclic action with two vertex orbits

Let G have an automorphism of order p acting on exactly two vertex orbits, both of size p. Label the orbits X,Y by F_p. There are a,b internal edge orbits on X,Y respectively (0<=a,b<=(p−1)/2), and c cross-edge orbits (0<=c<=p); each cross orbit is a perfect matching of a distinct voltage. Set L=a+b. The quotient has two vertices, L loops, and c parallel cross edges. Its connected count is 2^L(2^c−1). A connected quotient selection has zero cycle voltages iff it has exactly one selected cross edge and no loops: loops have nonzero voltage in the prime cyclic case, and two distinct cross voltages give a nonzero closed walk. There are exactly c such selections. Formula (1) gives

    C(G) = 2^L(2^c−1)−c (mod p).

If R(G)=1/2, m(G)=p(L+c), and Fermat yields the necessary congruence

    2^L(2^(c−1)−1) = c (mod p),  c>=1.                       (2)

The graph is disconnected for c=0. For c=1, (2) reads 0=1 mod p, so no such half-connected graph exists, regardless of internal orbit sets.

For c=2, (2) implies 2^L=2 mod p. If L=1, one side has no internal edges and each of its p vertices has exactly two independent incident edges. Their nonisolation events are mutually independent, giving R(G)<=(3/4)^p<=27/64<1/2. Thus any half-connected graph with c=2 must have L>=ord_p(2)+1.

For c=p−1, Fermat converts (2) to 2^(L−1)=1 mod p. For p=3 this requires L=1 and is excluded by the preceding argument. For p=5, L<=4 and ord_5(2)=4 imply L=1; the cross graph is the crown graph K_{5,5} minus a perfect matching, plus a single 5-cycle on one side. All such graphs are isomorphic by simultaneous affine relabeling of X,Y. Exact count is 21738276 > 2^24=16777216, so R>1/2. For p>=7 the cross graph is the crown graph D_p=K_{p,p} minus a perfect matching. Exact count for D_7 is 3484805012557 of 2^42 states. The spanning construction D_{j+1} contains D_j and each of the two new vertices is adjacent to all j old opposite-side vertices. Requiring connectivity in D_j and each new vertex to have an old retained neighbor gives R(D_{j+1})>=R(D_j)(1−2^{-j})^2. Therefore for all p>=7,

    R(D_p)>=R(D_7)(1−2 sum_{j>=7}2^{-j})=(31/32)R(D_7)>1/2.

Adding internal edges cannot decrease reliability. This excludes every c=p−1.

For c=p, the cross graph is K_{p,p}. The same attachment argument applies, with base K_{5,5} having count 23679901 of 2^25 states. For all p>=5,

    R(K_{p,p}) >= (1−2 sum_{j>=5}2^{-j})R(K_{5,5})
               = (7/8)R(K_{5,5}) > 1/2.

At p=3, a,b each 0 or 1. Exact counts for flags (0,0),(0,1),(1,0),(1,1) respectively are 205,2414,2414,26704 against targets 256,2048,2048,16384. None is equal. Thus c=p is excluded for all odd primes.

**Complete small-prime classification.** No half-connected graph has a free prime cyclic action with exactly two vertex orbits for p=3,5,7. Enumerate internal differences A,B subsets of {1,...,(p−1)/2}, and cross voltages C subset F_p. Exclude c=0 and failures of (2). For each survivor canonicalize by simultaneous multiplication of all labels by u in F_p^*, relative translation of the Y orbit by t in F_p, and exchange of the two orbits (negates cross voltages and swaps A,B). These are explicit graph isomorphisms; no unproved assertion about complete isomorphism classes is required. Compute exact connected counts on the canonical representatives using the root-component recurrence. Results:

| p | raw congruence survivors | canonical representatives | above half | below half |
|---|---:|---:|---:|---:|
| 3 | 10 | 4 | 2 | 2 |
| 5 | 96 | 12 | 9 | 3 |
| 7 | 1422 | 48 | 41 | 7 |

No equality. The enumeration is exhaustive for these primes, not for unbounded p. The modular extreme-case theorems above hold for all odd primes.

## 4. Reproduction

[Exact Python replay](check-orbit-quotient-agent80.py) checks 245 random prime cyclic actions with fixed vertices and 240 free actions against the original graph connected counts, plus 100 free Z/9 or F_3² one-orbit cases of the hyperplane formula. It reproduces the explicit crown and complete-bipartite counts. [Small-prime exhaustive checker](check-two-orbit-small-agent80.py) computes every congruence survivor up to explicit relabeling and gives the table above. No floating-point counts are used.

This is a reusable modular reduction for p-group symmetries and a complete restricted classification at three small primes and extreme cross densities for every odd prime. It generalizes [prime-order transitive](prime-transitive-obstruction-agent30.md) and [Cayley hyperplane](product-supergraphs-agent47.md) congruences, but does not classify the remaining intermediate cross densities at p>=11 or resolve unrestricted infinite existence. Independent persistent review and scoped external priority remain open; no original verified count increment.

## 5. Stronger unified formula for arbitrary finite p-group actions

Neither freeness nor commutativity is necessary. For an arbitrary finite p-group H acting on G, let Q=G/H be the edge-orbit multigraph. Let M range over the maximal subgroups of H that contain every vertex stabilizer H_v. Each such M is normal of index p. The intermediate quotient G/M has an induced free action of H/M, cyclic of order p, and its orbit multigraph is Q (using edge orbits, not simplification of multiedges). Label each of its p-element vertex orbits by F_p and assign scalar voltages to its edge orbits as in Section 2. For a potential phi with root value zero let Q_(M,phi) contain the edges of Q whose scalar voltage equals the difference of the endpoint potentials. Then the general formula is

    C(G) = C(Q) - sum_{M maximal, all H_v <= M} sum_{phi(root)=0} C(Q_(M,phi)) (mod p).    (3)

The normalized formula again divides by 2^{m(Q)} modulo p. This includes all previously stated cases: a globally fixed vertex makes the sum empty; a free abelian action has all maximals corresponding to hyperplanes of H/pH. The proof uses only elementary finite group theory and orbit counting, not extra numerical assumptions.

**Proof.** Every proper subgroup K of a finite p-group is properly contained in its normalizer: let K act by left multiplication on H/K; fixed cosets are precisely N_H(K)/K, and their number is congruent mod p to [H:K], hence is a positive multiple of p. Thus maximal subgroups are normal, and their quotients have prime order p (a nontrivial p-group with no proper nontrivial subgroup has order p). Let Phi be their intersection. H/Phi embeds into a product of the groups H/M of order p and is therefore an elementary abelian p-group. The maximal subgroups correspond exactly to its hyperplanes. For a proper subgroup K, some maximal contains it; the number of maximals containing K is the number of hyperplanes containing the proper image K Phi/Phi, namely (p^d−1)/(p−1) for its positive codimension d, congruent to 1 modulo p. If K=H the number is zero.

Fix an H-invariant selected graph F whose orbit quotient is connected. Every component meets every vertex orbit: whenever the component meets the orbit of an endpoint of a quotient edge, apply an element of H sending that endpoint to the chosen vertex in the component; invariance supplies an edge to the other orbit. Iterate along quotient paths. It follows that H acts transitively on the components of F. Let K be the setwise stabilizer of one component, so the component set is H/K. F is connected iff K=H. Modulo p its connectivity indicator is thus one minus the number of maximal subgroups containing K.

For maximal M, the components of F/M are exactly the M-orbits of components of F. Indeed identifications merge the components in an M-orbit and cannot merge distinct M-orbits, since quotient edges come from edges of F. As M is normal of index p, the number of these orbits is [H:MK], either 1 or p. Hence F/M is disconnected iff K<=M. If some vertex stabilizer H_v is not contained in M, then K cannot be contained in M: the chosen component meets the orbit of v and therefore contains a conjugate of its stabilizer in K, while M is normal. Such maximal subgroups contribute zero.

For any remaining M, all vertex stabilizers are contained in M, so the induced cyclic order-p action on G/M is free on vertices. It is also free on edge orbits: an element outside M stabilizing an M-edge orbit would, after multiplication by an element of M, stabilize an original unordered edge. Since p is odd, stabilizing an unordered edge fixes its endpoints, placing that element in a vertex stabilizer contained in M, contradiction. Thus the usual scalar voltage representation applies, including parallel edges and loops. For an H-invariant selected subset with connected Q, its intermediate lift F/M is disconnected precisely when scalar voltages of every closed walk vanish. A unique root-zero potential then exists, so the count of such selected Q subsets is exactly the inner sum of (3). Summation of the indicator over connected Q selections and H-orbit counting on original edge subsets gives (3). Finally edge orbit lengths are powers of p, so m(G)=m(Q) mod (p−1) and the normalized version follows. QED.

This all-action extension is analytic; Section 4's exact checks concern its fixed-point and free abelian specializations, not a census of nonfree nonabelian actions. It is a reusable reduction, not a resolution of the original unrestricted graph question.
