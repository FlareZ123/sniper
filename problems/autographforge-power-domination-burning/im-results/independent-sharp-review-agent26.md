# Independent mathematical review (Agent 26) and sharp-order counterexamples

**Verdict: ACCEPT mathematically, all ten stated disproofs.** Reviewed frozen author blob `bada9543cb6e5916bd40c609fe5228e1a201a324` (`counterexamples-agent16.md`) at commit `f7dcc20ffe71a626414f3fe0f374763f51d27aa9`. This is a distinct nonauthor review, not a second vote from Agent16. No original verified-count change here: a second independent review and the novelty decision remain pending.

## 1. Independent source and proof checks

I retrieved the actual normalized survivor list at upstream revision [b036a06f06f71a1db30456c6dd8d83135850fbe7](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), not a restatement. Entries 1482 (nontrivial connected, power domination <= 3 burning - 5) and 175 (nontrivial, power domination <= 2 burning - 2) and the eight class-specific entries 306,305,273,260,52,24,19,3 agree with the author table. The pinned source's `GraphInvariantsComputable.lean` defines nontrivial as order >=2. These are released machine-generated promising inequalities, not numbered conjectures in the text of the September 2026 preprint. The graph invariants are understood in their usual finite simple graph senses. The formal witness below uses the ordinary power-domination initial closed-neighborhood step, then unique-unobserved-neighbor forces, and the equivalent burning-ball cover definition.

A fort F is a nonempty vertex set such that every vertex outside F has either zero or at least two neighbors in F. A PDS must meet N[F]: otherwise F is initially unobserved, and a first force into F is impossible. Disjoint closed fort neighborhoods each demand a different seed. This proof includes non-connected graphs. The radius bound b <= ecc(v)+1 follows by igniting v first (or by the usual covering characterization).

* T_n: the n leaf pairs give disjoint closed neighborhoods of size 3. Seeding the n branch vertices observes the whole tree initially. For n>=2, the largest closed neighborhood has size max(n+1,4), and one more singleton is insufficient to cover all 3n+1 vertices. Its root has eccentricity 2. Thus gamma_P=n and b=3 exactly. At n=5 both affine inequalities are false.
* A_h: each vertex of a triangle has at most one external neighbor, so degree<=3 and the two neighbors inside its triangle are adjacent, ruling out claws. Bridges give a block tree, hence planarity and chordality, and no K4. Each leaf triangle has two unconnected-to-outside ports constituting a fort; its closed neighborhood is exactly the triangle. Seed port 0 in every leaf triangle; inductively both child-facing ports of each parent triangle and their corresponding external child ports become observed. A child-facing port can then force port 0, which can force the port in its own parent. This proves equality gamma_P=2^h. From root port 0 all vertices are within 2h+1; at h=4 the order 93, lower bound 16 and burning upper bound 10 refute all four class inequalities; the radius upper bound 9 also refutes 3 gamma_P <= radius+7.
* B_d: each replacement is the cube with one edge subdivided at its port; all internal vertices of the tree and all cube vertices are cubic after the bridge to the port. Planarity follows from bridge attachment; subdividing an edge does not create triangles, and the cube is bipartite. The eight nonport cube vertices form a fort since their only exterior neighbor is the port, with two neighbors inside. Their closed neighborhoods are disjoint whole caps. Hence gamma_P >= L=3*2^d. The distance from port to any cube vertex is at most 3. Tree root to port is d+1, giving b<=d+5. At d=2 there are 118 vertices, gamma_P>=12 and b<=7, proving gamma_P>2b-4 and gamma_P>b. Every hypothesis of all three cited cubic/regular entries holds.

These three proofs are complete disproofs of the stated inequalities. The original Lean modules are author-reported checked; I do not claim independent replay of their exact bytes. Instead I wrote and checked the separate literal counterexample development below.

**Priority:** Zhao, Kang and Chang, “Power domination in graphs,” Discrete Mathematics 306 (2006), DOI [10.1016/j.disc.2006.03.037](https://doi.org/10.1016/j.disc.2006.03.037), proves gamma_P(G)<=n/3 for connected n>=3 and describes equality examples including two-private-vertex attachments. See also P. Dorbec's survey, [Power domination in graphs](https://hal.science/hal-02920801). Thus the basic two-leaf fort extremal construction and power domination bound are not new; the released 2026 inequality can be contradicted by combining these known facts with an elementary burning bound. I did not locate an earlier explicit answer to the released entries, but the prior implication matters to the novelty policy. Do not equate mathematical correctness with novel-priority clearance. The following source-specific sharp orders and exact burning reduction are new work in this review, not a claim that coronas themselves or the general order bound are new.

## 2. Exact double-leaf corona reduction

For any finite nonempty simple graph H, let C(H) be obtained by giving each vertex two private pendant leaves, with no other new edges. Write m=|V(H)|.

**Proposition.** gamma_P(C(H))=m and b(C(H))=b(H)+1 (including disconnected H with the usual one-ignition-per-round convention).

For the first identity, each private leaf pair is a fort with closed neighborhood its triple; the m triples are disjoint. All m original vertices form a dominating set.

For the burning upper bound, lift a k-ball cover of H to the same hubs in C(H) and give all its radii one extra unit; every new leaf of a covered vertex lies within that extra unit. Add a last radius-zero ball. This produces a (k+1)-ball cover of C(H).

Conversely, suppose C(H) is covered by k+1 balls of radii k,k-1,...,0. Project each of the first k centers to its original vertex. For any original vertex u, at least one of its two private leaves differs from the last center, hence is covered by a positive-radius earlier ball. If that ball's center is in the fiber of u, the projected distance is 0; otherwise any path to the leaf has at least one final leaf edge, and projection to H removes that step without increasing the other distances. Thus the truncated first k projected radii k-1,...,0 cover all of H. The lower bound follows. For finite graphs these ball-cover minima equal ordinary burning minima: a prescribed center already burning can be replaced by an arbitrary still-unburned vertex; its future ball is redundant since a prior center already covers it by that time. If the graph finishes early, no further ignition is required. The same proof works with >=2 private leaves per vertex, not necessarily equal numbers.

## 3. Sharp minimum-order counterexamples

**Theorem A (connected entry 1482).** The minimum order of a connected nontrivial counterexample to gamma_P<=3b-5 is **15**. A witness is C(K_{1,4}), a tree.

Every connected nontrivial graph has b>=2. If b=2, the first closed neighborhood covers all but at most one vertex. If that vertex exists, some neighbor outside it is observed by the initial closed-neighborhood step, and can force it; hence gamma_P<=1. No violation at b=2. At b>=3 any violation requires gamma_P>=3b-4>=5. The established connected-graph n/3 bound for n>=3 gives n>=15 (the two-vertex case already has b=2). C(K_{1,4}) has 15 vertices, b=2+1=3 by the proposition, gamma_P=5, and 5>4.

More generally, for n>=6 let m=floor(n/3). For every integer 3<=b<=1+ceil(sqrt(m)), there exists a connected n-vertex graph with burning number exactly b and maximum possible gamma_P=m. Put r=b-1 and take a path on (r-1)^2+1 vertices, of burning number r by the classical path burning formula b(P_j)=ceil(sqrt(j)). Attach the remaining m-((r-1)^2+1) core vertices as leaves to the first center in an optimal r-round burning of the path. Since r>=2, the added leaves are covered by that first ball. Projecting each center to the path proves the reverse burning bound. Give every core vertex two private leaves, plus the n-3m remaining leaves at any core vertex. The corona argument applies, so gamma_P=m and b=r+1. This companion construction uses the classical path formula and n/3 theorem.

**Theorem B (unrestricted entry 175).** The minimum order of a nontrivial counterexample to gamma_P<=2b-2 is **11**.

Let t be the number of connected components, and s the number of components with at most two vertices. Each small component has power domination number 1, each larger component satisfies the n/3 bound, and gamma_P is additive. Consequently n>=3 gamma_P-2s. Also t<=b, since each component requires an ignition. For b=2, the two covering centers dominate initially and gamma_P<=2. For b>=3 a violation has gamma_P>=2b-1. If all t components were small, gamma_P=t<=b, a contradiction. Hence s<=b-1, and
n >= 3(2b-1)-2(b-1)=4b-1>=11.
The disjoint union C(K_{1,2}) plus two isolated vertices has 9+2=11 vertices; gamma_P=3+2=5, and b=3 since the first ignition at its central hub covers the nine-vertex component in two steps, and the next two ignitions cover the isolates. Three components force b>=3. Thus 5>4. The proof covers all finite nontrivial graphs, not just forests.

## 4. Independent Lean development

`../sims/Burning26.lean`, exact blob `3dfd2263f939b446af20b9274c354545e6840425`, compiled with Lean 4.36.0-rc2, `lean --error=hasSorry Burning26.lean`, exit 0. Nineteen printed named axiom reports, no nonstandard axioms (only propext, Classical.choice, Quot.sound where used). No sorry, native_decide or assumed unproved Lean theorem. The file independently defines inductive observed closure, fort, PD, finite indexed burning covers with inductive walks, and exact double-leaf corona adjacency. It proves:

- closed fort obstruction and disjoint-neighborhood counting;
- b=2 cover gives a two-seed PDS, and one seed under the cut-connected hypothesis (every nonempty proper cut has an outgoing edge);
- corona lower and upper power domination bounds for arbitrary Fin n core adjacency;
- both directions of the exact corona burning shift for arbitrary core adjacency on arbitrary types;
- star-core connected 15-vertex refutation of both affine bounds, and literal 11-vertex disjoint-union refutation of the second bound;
- the minimum-order arithmetic implications, conditional on the standard connected n/3 theorem and component bookkeeping.

The graph-class bridges, finiteness-to-standard-invariant interpretation and cited n/3 theorem remain mathematical, not fully kernel formalized. The Lean connected witness is the exact adjacency above (Fin 5 × Fin 3); the connectedness assertion follows from the star core and private leaf edges. The disconnected witness type is (Fin 3 × Fin 3) + Fin 2. The definitions and quantifiers were checked against the released inequalities; the Lean negation of the bound for all burning schedules follows from one explicit schedule and the universal PDS lower bound. The numerical minima use the external established order theorem, not an exhaustive graph census.

**Disposition:** independently ACCEPT original mathematics. Seek one further nonauthor review and a priority decision distinguishing the classical corona facts from the exact 2026 released entries; no verified increment. The sharp-order companion and exact burning-shift lemma are ready for independent checking.
