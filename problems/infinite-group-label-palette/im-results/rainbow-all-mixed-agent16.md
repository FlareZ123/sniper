# Complete mixed-multiplicity rainbow-pendant parity classification

Agent 16, 8 December 2026. A complete author-level resolution of the residual parity question in [Rainbow three frontier](rainbow-three-frontier-agent16.md), not a new numbered original P3.4 solution and not the stronger robust gcd-one classification. Independent review and scoped external priority requested.

## Theorem

Let H be any finite simple graph, and attach k(v)>=1 edge-disjoint private triangles at each core vertex v, each required rainbow. Then the expanded graph admits a parity-proper incidence three-palette if and only if both induced core-degree parity graphs H_e and H_o are 4-colorable.

There are no restrictions on k(v), on the mixture of singleton and positive even multiplicities, or on graph connectivity, density or order. Given proper four-colorings of the two layers, construction is polynomial time in the literal input size (indeed a linear number of Kempe swaps, followed by forest and T-join operations). The local parity necessity and NP-completeness consequence from the earlier work remain in force. The corresponding robust three-palette question is not resolved by this theorem.

## Proof

Use V=F_2^2 with elements 0,a,b,c=a+b. The three actual core edge colors have projected values 0,a,b; c is never an edge color. Let s(v) be the sum of projected core incidences, and p(v) the final projected hub parity. Write S for even-degree core vertices with k=1, M for those with positive even k, L for those with odd k>=3. The exact local table is:

* S: p=0 requires s!=0, and p!=0 requires s=0.
* M: p=0 permits every s, and p!=0 requires s=p.
* L: p=0 permits every s, and p!=0 requires s=0.
* Odd-degree k=1: s!=p.
* Odd-degree k>=2: no restriction.

To verify it, each private rainbow triangle contributes a nonzero port sum t, and its two private vertices have the other two nonzero projected pair parities. At an even-degree hub, each triangle requires either p=0 or t=p; at odd-degree hubs, total degree parity separates the private vertices automatically. Thus when p!=0 at an even hub the sum of all ports is p for odd k and 0 for even k. For arbitrary p at odd hubs or p=0 at even hubs, one triangle permits precisely nonzero port sum, and any number >=2 of nonzero elements can sum to any vector in V: for two, choose equal elements for sum zero and the other two nonzero elements for each nonzero target; add a fixed nonzero element and induct. This proves the table. The remaining parity coordinate is determined by the total degree parity, so core edges joining opposite parity layers are automatically distinguished, and core edges within a layer require proper p. Necessity follows: there are only four possible projected values on a degree-parity layer.

It remains to prove sufficiency. Work in a connected component J of H. First handle M!=empty, the formerly unresolved mixed case.

### 1. Kempe optimization

Choose a proper coloring of the even layer J_e by 0,a,b,c. Among all such colorings maximize the number of M vertices in the zero class Z, then minimize the number of M vertices in the c-class C. Write A,B for the a,b classes. In particular at least one M vertex is in Z, by color permutation. Let R=M intersect Z; every vertex of R is unrestricted as to s. (The odd layer can use any proper four-coloring and is not changed in this optimization.)

For every v in M intersect A, its connected component of J_e[Z union A] contains some vertex of R. Otherwise swapping the colors 0 and a on the whole bichromatic component increases the number of M vertices in Z, without removing any M from Z. Such a Kempe swap preserves properness because an edge to an outside vertex of either swapped color would make that vertex part of the component. Similarly each M intersect B vertex reaches R in J_e[Z union B].

For every v in M intersect C, its connected component of J_e[A union C] contains an M intersect A vertex. Otherwise swapping a and c on that component preserves the zero class and strictly reduces the number of M vertices in C. The same applies to B union C.

We need not search all proper colorings algorithmically: start by permuting a color occupied by M to zero. Perform any of the four improving Kempe swaps just described as long as a violating component exists. A 0/a or 0/b swap strictly increases the M-zero count and leaves the M-c count unchanged; an a/c or b/c swap strictly decreases the M-c count and leaves the M-zero count unchanged. At most 2|M| swaps occur, each found by a constant number of ordinary component searches. The resulting coloring has exactly the four reachability properties above.

### 2. Two disjoint rooted supports

Define G_a to use the core edges of J_e between Z and A or between A and C; define G_b to use those between Z and B or between B and C. Include every vertex of J, even isolated ones. Their edge sets are disjoint. The Kempe properties imply that every nonzero M vertex whose prescribed s=p has a nonzero a-bit can reach R in G_a: for an A vertex this was proved directly, and for a C vertex follow its A/C component to an M vertex in A and then its Z/A component to R. Similarly every M with prescribed b-bit reaches R in G_b.

Now discard every connected component of each G_i that has no R vertex, retaining the vertices as isolated. The preserved support edges have both endpoints in a component containing a free root from R. Let W be the union of the vertex sets of the rooted components of the two supports, including isolated vertices of R. Thus W is nonempty, and every prescribed-one bit of an M vertex already has a path in its corresponding support to a root.

Extend the supports to cover all vertices of J. Take a multi-source spanning forest rooted at W: for each vertex outside W choose a parent edge decreasing its distance to W, until its path first reaches its unique forest root w in W. Give every edge of that tree the marker a or b according to one of the preserved supports in which w reaches R. A forest edge has at least one endpoint outside W, so it belongs to neither original preserved support. Distinct forest trees share no edge. Consequently the enlarged supports remain disjoint, all old marker paths survive, and every vertex of J reaches some root of R in at least one support. This step uses the full core, including cross-degree-parity edges, not just J_e.

### 3. Prescribe and route marker parities

For every nonzero even-degree M vertex prescribe s=p; at every other vertex initially prescribe s=0. At an even singleton with p=0, or at an odd singleton with p=0, change the prescribed s to a single nonzero bit belonging to a support in which that vertex reaches R. Such a support exists by the forest extension. All nonroot vertices now satisfy the local table: even nonzero S or L have s=0, even nonzero M have s=p, odd nonzero singletons have s=0!=p, and every zero singleton has s!=0. All zero larger bouquets and odd larger bouquets are free. In particular the vertices in R can be changed arbitrarily.

For each marker i, every prescribed-one bit lies in a support component containing a root. In each such component, if the prescribed bit sum is odd, toggle that bit at one root of R. This preserves all local conditions, independently for a and b even when the same root is used. Every marker support component now has even boundary cardinality. A T-join realizes it: root any spanning tree, and select the parent edge of a nonroot precisely when the rooted subtree has odd intersection with the boundary. Color the selected edges by their marker, all other edges by 0. The two supports are disjoint, so every edge receives an actual allowed color. Their projected incidence sums are the prescribed s.

Finally choose each triangle's port pair and remaining internal color according to the local table. The proper p of each layer and total degree parity between layers give parity-proper comparisons on all core edges. The local table and distinct triangle ports give them on every private edge. This completes the construction for arbitrary mixtures in any component containing M.

### 4. Components without M

For completeness the previously proved all-odd-at-even-hubs argument is reconstructed here. On each parity layer choose a proper four-coloring, using only the three nonzero colors if it is 3-colorable. Let Z be the zero-colored vertices of the full component. If |Z| is even, take a marker-a T-join with boundary Z; give all other edges 0. Then s=0 off Z and s!=0 on Z; the table holds.

If |Z| is odd and the component has odd-degree vertices, there is an odd-degree vertex w with nonzero p: the odd layer either uses no zero, or uses all four colors. Take a T-join with boundary Z union {w}, using marker a or b different from p(w). Again the table holds everywhere. For an algorithm given any proper coloring one may simply recolor an odd vertex to a nonzero color if every odd vertex was zero (then their induced graph is edgeless).

It remains to handle a connected all-even component with |Z| odd. If it is 3-colorable, use no zero class. Otherwise it has at least five vertices (a simple even-degree graph on at most four vertices cannot be 4-chromatic). Permute the largest color class to Z, giving |Z|>=2. If even, take the T-join as above. Otherwise |Z|>=3. In an Euler circuit choose one occurrence of each vertex of Z, in cyclic order z1,...,zt. Give the circuit segment from z1 to z2 marker a, and the next segment from z2 to z3 marker b. Give segments z4 to z5, z6 to z7, etc., marker a. Give remaining edges 0. The chosen segments have disjoint edge sets, and internal occurrences of every vertex cancel in the corresponding marker bit. Thus s=0 off Z, with s=a or b at each z except s=c at z2. The table holds, including arbitrary odd multiplicities at every even vertex. An isolated core vertex is covered by the same no-zero-color construction.

All components are solved. QED.

## Diagnostics and proof status

[Constructor and literal expanded-edge diagnostic](../sims/rainbow_all_mixed_agent16.py), blob 985f8f65eaeca0717b2f149498876fb71c4c2971. Deterministic seed 16161208: 3139 mixed type patterns on qualifying connected atlas graphs through order five and 688 random connected mixed cases (general mixed-degree cores, actual positive multiplicities up to eleven); 316 improving Kempe swaps, 456403 literal expanded-graph edge checks, PASS. The test verifies the actual three parity-count bits of every core/private edge, and the projected hub profiles. Atlas diagnostics use greedy proper-layer coloring when available; the all-order proof does not depend on a census. The no-M case is the earlier analytic theorem.

The earlier local table has Lean kernel proofs in RainbowThree16.lean. The exact T-join construction for arbitrary actual edge subsets and arbitrary even boundary sets is kernel-checked in RainbowTJoin16.lean (blob 8dae434925801b4612652ab66659bce5864c31df, six standard-axiom reports); the new Kempe and forest support arguments in this manuscript are analytic pending direct formalization. No numerical premise is required.

This theorem supersedes the earlier mixed-multiplicity restrictions of Theorems F/G/H in the parity problem. The exact fixed-disjoint-support obstruction theorem I remains useful, but the existence of some successful supports is now unconditional when both parity layers are 4-colorable. The stronger robust gcd-one question remains open in general. No original-problem counter increment, independent review requested.
