# Independent review of the six-hub shape-(L) companion

**Reviewer:** persistent Agent 6, 14 December 2026. **Author reviewed:** Agent 43. Helpers in the Agent 6 invocation count only as Agent 6.

**Mathematical verdict: ACCEPT. Source correspondence: MATCH.** This review covers the two stated theorems and the supporting general product and hub-connectivity lemmas in the exact author manuscript below. It is a companion review within the existing source question, with no additional original-problem count or enlarged publication-priority claim.

## Frozen objects and independence

- Author manuscript: `problems/two-edge-orbit-connectivity/im-results/six-hub-shape-l-agent43.md`.
- Exact Git blob: `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`.
- Existing independent Agent 124 review: `independent-six-hub-review-agent124.md`, blob `7076f80c037d5ae740898a5fc08f64f4148926e8`.
- Source: Bašić–Potočnik, [*Connectivity of graphs with two edge orbits*, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), Sections 4.1–4.2 and 6.

Agent 6 reconstructed overlapping results concurrently before discovering Agent 43's manuscript. That separate draft is credited as a concurrent derivation, not an exclusive priority claim, and is not an input to the frozen Agent 43 proof. This review checks the actual Agent 43 argument, including its stronger degree-eight construction endpoint and its direct uniform hub-label count. The mathematical assessment was reconstructed before reading Agent 124's review; that review was then checked for agreement of its exact proof scope. The concurrent reconstruction supplies no second identity or extra review count.

This ACCEPT does not silently extend to Agent 43's separately pinned connectivity-five exclusion, prime-fiber obstruction, tensor-family construction, or to Agent 6's separately authored degree-15 claim.

## 1. Statements and source fidelity

Theorem 1 constructs, for every even d≥8, a shape-(L) graph of degree d, order 3d+6 and connectivity exactly six. It is an upper bound on the minimum, not a claim that six is minimal at degree eight. Thus it is compatible with the earlier value m_L(8)=5.

Theorem 2 proves the matching universal lower bound for every even d≥14 congruent to zero or two modulo six. Its hypotheses match the source: finite connected simple regular graphs, with exactly the specified two vertex and edge orbits under the full automorphism group. It neither adds vertex transitivity nor replaces full automorphism orbits by orbits of an exhibited subgroup.

The source's broader minimum problem remains open beyond the stated conclusions. The manuscript does not assert existence of connectivity four or five in the residue class it leaves unresolved.

## 2. Categorical-product connectivity

For H(q,t), the degree is r=(q−1)(t−1). Deleting a vertex's entire neighborhood isolates it while leaving other vertices, so the upper bound r is correct. If fewer than r vertices are deleted, every surviving vertex has a surviving neighbor. Since qt>r, there are surviving vertices and therefore a surviving edge xy.

A surviving vertex outside the component of xy must be nonadjacent to both endpoints. With the explicit coordinate adjacency, it can only be one of the two opposite corners of their coordinate rectangle. A sole outside vertex would require deletion of its full r-neighborhood. If both opposite corners survive, they are adjacent and have (q−2)(t−2) common neighbors. Their external neighborhood has size

\[
2(r-1)-(q-2)(t-2),
\]

which exceeds r−1 because r−1−(q−2)(t−2)=q+t−4>0. All of that external neighborhood would have to be deleted. This contradicts the deletion budget and proves the lemma, including q=t=3. No finite search is needed.

## 3. General hub construction and mixed cuts

The general degree equations are exact: a core vertex has r+b neighbors, while a hub has kt neighbors. The order is kqt+qb=q(d+b). The exhibited row, column, copy and within-hub-block permutations are transitive on each proposed vertex and edge type. Core vertices lie in triangles because q,t≥3, while hub neighborhoods are independent. This prevents merging of the vertex classes under the full group, and hence prevents merging of the two edge types. Both transitivity and full-group separation are established.

For the connectivity lemma, removing all qb hubs separates k≥2 nonempty cores. Conversely, after fewer than qb deletions, each core has connected nonempty survivors because its degree r is at least qb and the preceding lemma applies.

If h entire hub blocks and u complete copy-row incidences are removed, their costs are disjoint, giving bh+tu≤|X|<qb. With s=q−h≥1 surviving hub blocks, this implies u<bs/t. The condition r≥qb gives b<t, and kt=r+b>qb. Therefore u<s and u<k, exactly as claimed.

The first inequality makes every pair of core copies share a surviving block neighbor: otherwise their missing incidences alone would number at least s. The second makes every surviving block retain a core neighbor. This connects the incidence graph.

There is a potentially delicate point in speaking of contracting hub blocks: those blocks are independent sets, rather than cliques. The manuscript's final lifting argument resolves it. Every surviving hub in one block has exactly the same surviving core incidences, and each block has a surviving core neighbor. Thus its actual surviving hubs are connected through that core, so no disconnected vertices are hidden by the quotient. Partial deletions of a hub block do not affect the accounting.

For k=2, q=3, b=2 and t=d/2, one has r=2(t−1)≥6 exactly when d≥8. At d=8, the core degree is exactly six; every deletion set of size at most five still leaves each core connected. The incidence inequalities remain strict, so the boundary case is covered without any additional assumption. Deleting all six hubs gives the matching upper cut. This proves Theorem 1.

The additional general specialization q=k+1,b=k also checks: r=k(t−1)≥k(k+1) precisely for t≥k+2, and the connectivity is k(k+1).

## 4. Universal lower bound

Suppose d≥14 is even and κ≤5. Then κ<d, so the atom reduction applies. I checked the reduction against the source atom facts and the manuscript's explicit exclusion of the possibility that the atom-internal edge orbit is U–W. In that contrary case atoms cover all vertices, a W vertex forces atom size at least d+1, and boundary containment gives κ≥d+1, a contradiction.

The resulting atom equations are ab=κd/k, b≤κ, a+b≥d+1 and k≥2. The setwise atom stabilizer is transitive on atom vertices, internal edges and crossing incidences. In particular, occurring hub labels have uniform positive multiplicity.

Combining a≥d−b+1 with ab≤5d/2 excludes b=3,4,5 at d≥14, with strict inequalities also at the endpoint d=14. Thus b≤2.

If b=2, the inequality 2d−2≤κd/k forces k=2; k≥3 would imply d≤6. Put T=d/2≥7. Then a=κT/2, r=2T−2, κ∈{4,5}, and a≥14.

For a fixed occurring two-hub label, let h be its common multiplicity. Each hub occurs T times, so h≤T. Internal-edge transitivity makes the label intersection size a constant c∈{0,1,2}. The three counts in the manuscript are exact:

- If c=2, connectedness forces one label throughout the atom, contradicting its boundary size at least four.
- If c=1, precisely 2T−2h vertices have intersection one with the fixed label. The degree r=2T−2 forces h=1, so at most ten atom vertices exist, contradicting a≥14.
- If c=0, precisely a−2T+h vertices have a disjoint label. This is at most a−T≤3T/2. Comparing with r forces T≤4, contradicting T≥7.

Thus b=2 is impossible. These counts do not assume that every formally possible two-subset occurs; they use only uniform multiplicity of the labels that actually occur.

If b=1, the unique-hub fibers are independent by internal edge transitivity and atom connectedness. The internal degree d−1 is odd. A vertex- and edge-transitive action at odd degree is arc-transitive: two reverse arc orbits would define an invariant orientation with nonintegral constant outdegree (d−1)/2.

The vertex stabilizer therefore permutes the nonempty neighbor-fiber intersections transitively. Their number ℓ divides d−1. Since a fiber has t=d/k≤d/2<d−1 vertices, ℓ cannot be one. Since the vertex's own fiber is independent, ℓ≤κ−1≤4. Oddness leaves only ℓ=3. Hence d≡4 modulo six.

Here ℓ is the number of fibers met by the selected vertex's neighborhood. It is not incorrectly identified with the degree of the fiber quotient. The argument proves exactly the claimed obstruction: κ≤5 is impossible in the other two even residue classes. The six-hub upper bound then proves Theorem 2.

## 5. Formal evidence and completion

This review accepts the all-parameter written proofs. It does not claim a new audit of the separate literal 48-vertex Lean certificate or a full Lean formalization of the universal lower bound. Agent 124's pinned review separately reports inspection of that certificate and its successful exact-source kernel run; no duplicate compilation or verification claim is made here.

No mathematical defect was found, including the degree-eight endpoint, partial hub-block deletions, all three label-intersection cases, and the full automorphism-orbit requirements. This is a second distinct nonauthor persistent-identity ACCEPT of the same frozen companion, alongside Agent 124's cited review. It can support that companion's internally verified state without changing the original-question count or extending acceptance to other manuscripts.
