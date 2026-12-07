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
