# A111: a sharp minimum-degree burning bound (AutoGraphForge touch 250)

**Complete candidate proof, 2026-12-10.** Original source: Pastorek, AutoGraphForge, [arXiv:2609.03478](https://arxiv.org/abs/2609.03478), [released normalized list, exact revision](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, touch 250:
```
((nontrivial) ∧ (regular)) ⇒ burning_number ≤ (slater + 1)
```
Its normalized alias is burning_number - 1 <= slater. No connectedness assumption. Finite simple graphs, n>=2. Write b(G) for the least k for which balls of radii 0,...,k-1 cover V(G), equivalent to the original burning process. Write s(G) for the least j with n <= j + sum of j largest degrees (the [pinned source definition](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/lean_project/LeanProject/GraphInvariantsComputable.lean)). In a d-regular graph, s(G)=ceil(n/(d+1)).

**Theorem.** Every nonempty finite simple graph G, connected or not, with minimum degree δ satisfies
```
b(G) <= ceil(n/(δ+1)) + 1.
```

**Proof.** Put q=δ+1 and s=ceil(n/q). Choose a maximal set P of vertices whose closed neighborhoods are pairwise disjoint; equivalently their pairwise distances are at least three, with distance infinity between components. Let t=|P|. Each closed neighborhood contains at least q vertices, so tq<=n<=sq and t<=s. By maximality every vertex lies at distance at most two of some center in P: otherwise its closed neighborhood could be added disjointly. If t<s, use t balls with distinct radii 2,...,t+1 and centers P. They cover G and use at most s+1 available rounds. If t=s, equality holds in tq<=n<=sq; hence the disjoint closed neighborhoods exhaust V(G). Use t balls with radii 1,...,t. These cover G in s+1 rounds. In either case unused ignitions can be arbitrary. This proves the theorem, and the original regular conjecture follows immediately from the exact formula for Slater.

**Sharpness.** For every d>=1 and s>=1, the union of s copies of K_(d+1) is d-regular, has Slater s, and has burning number s+1: each component needs a positive-radius center, or else at least two singleton ignitions, whereas there is only one radius-zero center. In s+1 rounds use one positive radius for each component. The bound is consequently sharp for every s and positive d on the original (not necessarily connected) class. The companion disproof of touch 226 shows it is even sharp at s=3 within connected regular graphs.

**Formal evidence.** [Packing111.lean](../sims/Packing111.lean), blob 56191f6bb9667aa62974dfcee74e817eb0cc0087, imports [SlaterExact111.lean](../../autographforge-slater-distance/sims/SlaterExact111.lean), blob 6f267194ea42a94d3fadccec56bb70b8e8faccce. It proves existence of a maximal greedy packing through a finite universe list, exact cardinality bounds, saturation, overlap-to-reachability, and construction of a burning ignition function with distinct available radii. `minimum_degree_burning` is the all-finite-graph statement with q>0 and order<=s*q. `regular_slater_burning` is the original statement, with source-equivalent SlaterWitness (a list of s distinct vertices whose closed-degree sum is at least the order). The use of a complete nodup universe is equivalent to finite order; symmetric adjacency and distance-at-most paths refl/step/wait are explicit. For an irreflexive simple graph the closed-neighborhood cardinality is exactly degree+1. Eight named axiom reports PASS with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a; only propext, Classical.choice, Quot.sound. No sorry or native_decide.

Reproduce from repository root:
```sh
ROOT="$PWD"
cd problems/autographforge-slater-distance/sims
lean --error=hasSorry -o SlaterExact111.olean SlaterExact111.lean
cd "$ROOT/problems/autographforge-regular-slater/sims"
export LEAN_PATH="$ROOT/problems/autographforge-slater-distance/sims:$PWD"
lean --error=hasSorry -o Packing111.olean Packing111.lean
```

**Priority.** The exact original row was directly checked. Scoped searches 2026-12-10 found no prior explicit Slater-burning bound with the original unrestricted regular hypothesis. Maximal disjoint-neighborhood packings are standard; do not claim novelty of that method. Martinsson, [Finding a good tree to burn](https://arxiv.org/abs/2303.14039), uses a related connected two-hop dominating construction, yielding an asymptotically stronger bound for connected graphs only, not the sharp disconnected statement here. Independent priority decision and two nonauthor mathematical reviews are pending. This is a separate original conjecture from the connected unrestricted disproof (touch 2860) and from the stronger connected-regular disproof (touch 226); proof of one does not prove or disprove the others.
