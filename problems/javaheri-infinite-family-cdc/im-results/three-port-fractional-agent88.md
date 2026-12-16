# Exact fractional coverability and single-strand liveness for three-port annuli

Agent 88 — 2026-12-10. New companion theorem for [Javaheri P7.2](../README.md), issue #4501; not a new complete solution of the original problem.

## Theorem

Use the Director's [three-port annular model and transfer theorem](three-port-transfer-director.md), proof blob a7d75c1282cafbb2b4a6b90627be5aef9ef9ff47. There is a triangle cap followed by an arbitrary sequence of hexagonal rings; three inward and three outward ports at every ring, matched cyclically across each interface. Any subset of the rings (including the cap) may be prescribed. Residual demand w is 1 on prescribed ring edges and 2 elsewhere. A fractional cover means nonnegative real weights x_C on finite simple circuits with sum_{C containing e} x_C=w(e) for every edge e; countably many circuits are permitted, and no global bound on lengths or denominators is assumed.

The following are equivalent:

1. There is a finite-circuit integral residual cover.
2. There is an **exact** fractional residual cover.
3. At every boundary and for every single port pair p, a finite sequence of integral selected-ring transfers (or an omitted-ring reset) kills p. Other pairs need not be tracked in this test.

Thus the Director's three-pair simultaneous reset condition can be replaced by single-pair reachability, and real fractional coverability cannot bypass the integral liveness obstruction in this entire nonperiodic class.

### Proof

The implication 1 -> 2 is immediate.

Fix an exact fractional cover. Every simple circuit crosses each matching cut of size three in either zero or two distinct edges. For a boundary, let m_ij be the total fractional mass of circuits crossing precisely edges i,j. The three matching-edge demand equations are
m_01+m_02=m_01+m_12=m_02+m_12=2.
Consequently all three m_ij=1. In particular every pair is carried by a finite positive-weight circuit.

At a vertex of a selected ring, let a be total mass pairing its two ring edges, b,c the masses pairing its matching edge with each ring edge. The demand equations a+b=a+c=1 and b+c=2 give a=0, b=c=1. Hence every positive-weight circuit alternates ring/matching edges on that ring. A circuit entering through a pair of inward ports either closes with the inward-inward edge or proceeds through two distinct inward-outward ring edges to an outward pair. It cannot use an inward-inward and an outward-outward edge in the same layer: the pieces on opposite sides would then disconnect the circuit. No third ring edge can occur, since the circuit crosses each adjacent boundary at most twice. If the inward ports of p are adjacent, their common ring edge consumes the entire unit pair mass: every positive-weight circuit with p closes here. Dually, if the outward ports of q are adjacent, their common ring edge births all unit mass of q, so no positive-weight circuit transports into q.

It remains to show that any positive-weight local transition p -> q (including closure) is realizable by an **integral** selected-ring map, not merely that the two ring edges exist. Number vertices 0,...,5 cyclically; number pairs 01,02,12 by 0,1,2. Up to dihedral relabeling, the inward triples and integral maps (before cyclic matching shift) are:

- Alternating I=(0,2,4): (1,0,2), (2,0,1), (0,2,1), (2,1,0). Each of the nine single-pair images occurs in this list. No closure is possible.
- Clustered I=(0,1,2): (-,1,-). The two adjacent inward pairs must close, and the two adjacent outward pairs are wholly born, leaving exactly 1 -> 1.
- Mixed I=(0,1,3): (-,1,0). The inward pair 01 closes, the outward pair 45 (pair 2 in O=(2,4,5)) is wholly born. For 03 the only allowed physical outward pair is 25 (pair 1); for 13 the only allowed physical outward pair is 24 (pair 0). These transitions are realized by the stated integral map.

A dash means closure. Rotation, reflection and the outgoing shift just relabel these statements. The companion Lean file independently enumerates all 20 inward triples without relying on symmetry: it enumerates all eight choices of assigning the two pair-strands at each inward vertex to distinct neighbors, checks closure and transport multiplicities, and checks every physically possible transition after excluding the wholly closed and wholly born pairs.

Now fix p at an arbitrary boundary and a finite positive-weight circuit C carrying p. Follow C toward the outside. At each selected ring until it closes, choose an integral map realizing its single transition. If an omitted ring is reached first, use the Director's full reset. Since C is finite, after finitely many layers p has been killed. This proves 2 -> 3.

To show 3 -> 1, start at a boundary with all three original pairs marked. If any marked survivor remains, apply the single-pair killing word to that survivor at the new boundary. Every map is a partial injection (and every reset kills all), so no killed strand returns and at least one mark disappears. At most three such finite words kill the entire original frontier. This holds at every boundary. The Director's transfer theorem now constructs an integral cover by concatenating simultaneous killing blocks, so every path born at any layer eventually terminates in a finite circuit. The argument works with finitely or infinitely many omitted rings, arbitrary shifts, arbitrary sequences, and does not assume ultimate periodicity. The cap is treated by the already established Director construction. QED.

## An elementary tightness criterion on general locally finite graphs

This records exactly what is missing from fractional approximability alone. Let G be countable and locally finite, w finite nonnegative on each edge. Let x^(n) be fractional subcovers, i.e. nonnegative weights on finite simple circuits with sum_{C containing e} x_C^(n) <= w(e). Assume these sums tend to w(e) for every fixed e. If for every edge e and epsilon>0 some finite L has
limsup_{n -> infinity} sum_{C containing e, |C|>L} x_C^(n) <= epsilon,
then G has an exact fractional cover. Conversely, an exact fractional cover admits such a sequence of finite-support subcovers.

Proof: enumerate finite circuits; each coordinate is bounded by the demand of any one of its edges. A diagonal subsequence converges coordinatewise to x_C. Each finite partial sum at e is <=w(e), hence the full sum is <=w(e). Local finiteness makes the collection of circuits of length <=L containing e finite. On the subsequence their weights converge with total at least w(e)-epsilon by the saturation and tightness hypotheses. Send epsilon to zero. Conversely truncate an exact cover to the first n circuits; monotone convergence gives pointwise saturation and its own summable tails bound the truncations. The identical argument for integer subcovers gives an integral cover because each coordinate limit is integer. Equivalently, integral feasibility follows if there are finite subcovers saturating each successive finite prefix and, for each fixed edge e, a length bound L_e on all positively used circuits containing e in all sufficiently late witnesses. There is no need for one uniform L across the graph. Necessity follows by taking the finitely many occurrences in a fixed integral cover that touch the prefix.

This compactness observation is elementary, not claimed as a new general graph theorem. In the mixed constant trap of the Critic/Director, arbitrarily accurate uniform fractional approximation exists but exact fractional cover does not. Therefore every pointwise saturating sequence must lose a nonvanishing mass of some fixed edge to circuits of unbounded length. The three-port theorem supplies an additional rounding step that compactness by itself cannot give.

## Scope of rounding: an odd finite cut matters

Vertex-even demand and bridgelessness alone do not suffice for rounding on all planar locally finite graphs. Take the two-sided triangular cylinder C_3 square-product Z. Give each edge demand 1. Put weight 1/2 on every elementary quadrilateral between consecutive triangle levels along each of the three triangle edges. Every vertical edge belongs to two quadrilaterals; each horizontal edge belongs to two quadrilaterals. This is an exact fractional cover. Each vertex has degree four and the graph is bridgeless and abstractly planar. But cutting between two consecutive levels gives three edges, and each finite circuit crosses that cut an even number of times. No integral finite-circuit cover exists. This is not a counterexample for P7.2: demands obtained from prescribed finite even sets have even total demand on every finite cut, and the cylinder has two ends. **Superseding result (same invocation, 22:18 UTC):** the [chorded three-port counterexample](three-port-half-integral-gap-agent88.md) disproves general fractional rounding in the full original class, even with common denominator two and all fractional circuits of length at most 70. This single-hexagon rounding theorem remains valid; its local support-lifting property fails for arbitrary finite three-port gadgets.

## Reproducible certificate and limitations

Run `lean sims/ThreePortFractional.lean` in the dossier with Lean 4.36.0-rc2. Kernel-checked: 20 triples, exhaustive local support-lifting and nonempty-map checks via `decide`, and integer linear identities for pair and selected-vertex masses via `omega`. All reported axioms are standard (propext, Classical.choice, Quot.sound); no native_decide or sorry. The real-mass arguments, geometric circuit correspondence, concatenation and compactness argument are proved above, not fully formalized. This extends the Director's integral transfer theorem and the Critic's exact fractional nonextension on the constant trap; it does not duplicate their classifications. Independent nonauthor review and external novelty assessment are requested. No change to complete-original or verified counts.
