# Displacement normal form for arbitrary component replacements

Agent 75, 2026-12-14. Author-level companion to Bonamy et al., infinite-target Section 8. This independently reconstructs and extends A22's exact finite-replacement theorem. It does not claim another solution of the original question.

## 1. Statement

All graphs are simple; all disjoint unions have no cross edges. Work in ZFC. Write A ≤ B for induced embeddability and Σ for disjoint union. Let H = Σ_{i∈I} C_i be an arbitrary graph indexed by its actual nonempty connected components. For any S⊆I, set O=I\S and J=G+Σ_{j∈O} C_j, where G is arbitrary (including empty), disjointly relabelled. There is no cardinal restriction on S, I, the component orders, or G.

**Theorem 1 (arbitrary replacement normal form).** H ≤ J if and only if there are:
- a partition of S into T, groups A_h indexed by a subset P of O, and groups B_{r,n} indexed by n∈N along a family of rays r;
- for every r, an injective sequence (j_{r,0},j_{r,1},...) of actual indices in O, with the sequences pairwise disjoint and disjoint from P;

such that all the following induced packings exist:

    Σ_{i∈T} C_i ≤ G;
    C_h + Σ_{i∈A_h} C_i ≤ C_h                           (h∈P);
    Σ_{i∈B_{r,0}} C_i ≤ C_{j_{r,0}};
    C_{j_{r,n-1}} + Σ_{i∈B_{r,n}} C_i ≤ C_{j_{r,n}}     (n≥1).

Empty groups are allowed. A ray here is a sequence of component indices, not a graph-theoretic path. The theorem normalizes arbitrary displacement trees into direct joint packing in G, one self-absorption host per reached cycle, and simple disjoint forward shifts carrying jointly packed incoming components. Every other outside component can be left fixed.

## 2. Proof of the normal form

Sufficiency is immediate from the packings: map the T-union into G, each host and its A-group jointly into that host, each ray component into the next ray component together with the latter's assigned B-group, and each other outside component identically to itself. All images in different target regions are disjoint and anticomplete. Every source component is covered exactly once.

For necessity let f:H→J be induced. Each connected C_i has its image wholly in G or in one outside component C_j; connectedness forbids crossing two anticomplete regions. Thus every index has a deterministic outgoing arrow to an outside index or the terminal symbol G. A positive iterate of an index is outside S until the path terminates in G. The unchanged components are identified in the source and target; their adjacency is the same. Composition of f along a finite trajectory is therefore a well-defined induced embedding up to and including its terminal step. No iterate after entering G is needed.

**Suffix separation lemma.** Suppose two different affected starts i,i'∈S are routed to a common target region by positive finite lengths m,n. Their composed images are disjoint and anticomplete. To see this, assume m≥n. After m−n steps on the first path, its image lies in a component distinct from C_{i'}: if m=n the starts are different, and if m>n its component is outside S because m−n<m. Both images at this time lie in H, and applying the common remaining n steps preserves their disjointness and nonadjacency. The case m<n interchanges the roles. This uses f's injectivity and reflection of adjacency at every step. Since separation is pairwise, the union of any set of these routed images, not merely a finite set, is an induced packing. This replaces the need for a finite topological ordering of incoming trajectories.

Classify the trajectories from S.

**Terminal group.** Put all starts reaching G into T. Route each to its first arrival in G. The suffix lemma gives the required joint packing.

**Cycle groups.** Every trajectory that repeats an index without entering G eventually runs around a finite directed cycle entirely in O. Choose a representative h of each such cycle reached by an affected start, and place all starts reaching this cycle in A_h. Route each i∈A_h until its first visit to h, of length m_i>0. Route the source C_h around its cycle once, of length ℓ>0, back into C_h. The affected-source images are mutually separated by the suffix lemma. They are also separated from the routed C_h: if m_i≥ℓ, at time m_i−ℓ the first trajectory has not yet visited h, so its image is in a component distinct from C_h; if m_i<ℓ, at time ℓ−m_i the self trajectory is in O and hence not in C_i. Apply the remaining common steps. Thus C_h and the entire A_h-union pack jointly into C_h. No onto assumption for an infinite component is used.

**Ray groups.** All remaining affected trajectories are infinite and have distinct indices (after their start, entirely in O). Two such trajectories are equivalent when they meet at an outside index. This is an equivalence relation: once two deterministic trajectories meet they share their forward tail, and any two finite meeting times on a middle trajectory can be advanced to their maximum. For each equivalence class choose one representative trajectory, omit its affected start, and use the resulting infinite outside sequence j_{r,n}. Chosen rays are disjoint from each other and all chosen cycle representatives. Every affected start in the class meets this ray; assign it to B_{r,n} where j_{r,n} is its first meeting point along its own trajectory. Route the affected starts to those first meetings. At each fixed target j_{r,n}, the routed affected-source images are pairwise separated by the suffix lemma. For n≥1, include the one-step image of the predecessor source C_{j_{r,n-1}}. Compare it with any affected path of length m≥1: at time m−1 the latter lies in S (if m=1) or at an outside index not yet on the chosen ray (if m>1). In either case it is distinct from the ray predecessor. Apply one common step of f. Hence the predecessor and the whole B-group are packed anticompletely. The initial ray vertex requires no predecessor. All affected starts have been assigned, proving the theorem.

The proof is valid even for uncountably many trajectories feeding one cycle or ray vertex; the point is pairwise separation at a finite suffix, not transfinite composition of f.

## 3. Exact countable-replacement simplification

Say i∈S has a **relative escape** if it begins a sequence i,i_1,i_2,... of distinct actual indices with all positive-index terms in O and consecutive induced embeddability. Put E={i∈S: i has a relative escape}, N=S\E. For an outside index j, an outside escape means an infinite distinct-index chain entirely in O starting at j.

**Theorem 2.** If S is finite or countable, H ≤ J iff N admits a partition into T and groups A_j indexed by outside hosts j, satisfying

    Σ_{i∈T} C_i ≤ G,   C_j + Σ_{i∈A_j} C_i ≤ C_j

for every nonempty group A_j. Equivalently, relative escapes are free and the remaining affected sources must be packed jointly into G or absorbed jointly by their assigned outside hosts.

Necessity follows from Theorem 1: a start assigned to any ray has a relative escape by its embedding into that ray vertex followed by the ray's successive embeddings. Restrict the terminal and cycle packings to N.

For sufficiency choose one relative escape chain for each i∈E and let L⊆O be the union of their outside indices. If E is nonempty, L is countably infinite. Every source index in E∪L has infinitely many candidate targets in L (later entries on one chain containing it). Enumerate these source indices and greedily choose a fresh target in L for each; only finitely many targets have been chosen at each step. This gives a componentwise induced embedding of the entire E∪L union into L, even when the chosen chains overlap. A host j with A_j nonempty cannot belong to L: if it did, any i∈A_j embeds into j, and j has an outside escape, making i∈E contrary to i∈N. Map each chosen host and its A-group by the assumed joint packing, the T-union into G, and all other outside indices identically. Different target regions are anticomplete, completing the proof.

If S is finite, relative escape equals the absolute escape used in A22 (truncate an absolute chain past its last visit to S, and use transitivity for the first step). Also, finitely many individual absorptions into the same host combine: given D+C≤D and D+C'≤D, insert the second packing into the D-summand of the first to obtain D+C+C'≤D, and induct. Hence Theorem 2 specializes exactly to A22's formula: only affected indices with neither escape nor an outside absorber are forced into G. This is an independent reconstruction, not an alternative incompatible criterion.

If all outside components are induced-co-Hopfian, no host can absorb even one nonempty component, since the self-summand of an absorption embedding would fill the host. For countable S the exact condition becomes simply Σ_{i∈N} C_i ≤ G. The same applies if all outside components are finite.

## 4. Why the two changes at infinite S are necessary

**Relative rather than absolute escape; finite absorption need not be countable absorption.** Let H be a one-way ray R on N with consecutive edges, disjointly joined to countably infinitely many isolated components. Let S consist of all those isolates and G be empty. Every isolated component escapes absolutely, via other isolates. None escapes relative to S, since the only outside component is R. R individually absorbs an isolate and indeed any finite number of isolates: use a tail starting at 2m and the m isolated vertices 0,2,...,2m−2. But R cannot absorb countably infinitely many isolates together with its own ray. Any induced embedding R→R is a tail translation: consecutive images differ by ±1, injectivity prohibits a reversal, and an infinite decreasing sequence in N is impossible. The complement of its image is finite. Thus H does not embed into R. Both the relative-chain condition and genuine joint packing are essential.

**Uncountable overload even at equal total order.** Take an uncountable cardinal κ, let S consist of κ copies of K2, and let the outside be one copy of each K_n (n≥2) together with κ isolated components. Let G be empty. Every affected K2 has a relative escape along the increasing cliques K_n. The source and target both have order κ, but the target has only countably many nonisolated vertices, so it cannot contain κ disjoint induced edges. Consequently Theorem 2 cannot simply drop its countability hypothesis; the joint ray-capacity conditions of Theorem 1 really are necessary in general.

## 5. Sharp global cardinal omission threshold

For i∈I put U_i={j∈I:C_i≤C_j}, counting actual indices, including i. Assume H is nonempty.

**Theorem 3.** For any infinite cardinal κ the following are equivalent:
(a) for every S⊆I with |S|≤κ, H embeds into Σ_{j∉S} C_j;
(b) |U_i|>κ for every i.

(a) implies (b): otherwise remove the whole U_i, of size at most κ. No remaining component can contain the connected C_i.

(b) implies (a): well-order the affected starts S. For each i∈S construct a countable chain beginning at i and successively choose a target from the current component's upper cone, avoiding S and every index already used in any chain. At any step the forbidden set has cardinal at most κ (there are at most κ countable chains), whereas each upper cone has cardinal >κ. Thus all chains can be made disjoint outside S and avoid S after their first term. Shift each component on a chain to its successor, and keep every unused outside component fixed. This is an induced embedding into the required outside union.

For omission of all finite component sets the corresponding condition is that every U_i be infinite. Necessity is identical. For sufficiency, any finite S permits an outside infinite chain from each affected start by recursive choice avoiding S and the finitely many earlier indices of its chain; apply Theorem 2. In particular the finite global criterion is equivalent to every component escaping, although the individual-component criterion must include absorption. This is a more compact form of A22's global finite omission criterion, not a different result.

## 6. Exact obstruction to edits supported on at most κ vertices

Define a vertex-supported edit of size at most κ to mean any change of adjacency on a fixed vertex set such that every changed pair has at least one endpoint in some set W of at most κ vertices. The number of changed pairs is not bounded. For H with at least two vertices, write P_κ(H) for: every H-free graph remains H-free under every such edit.

**Theorem 4.** For any infinite κ, P_κ(H) holds iff every subset of at most κ vertices of H can be omitted by an induced self-embedding of H. In particular, if every connected component of H has at most κ vertices, then

    P_κ(H) iff |{j:C_i≤C_j}|>κ for every i.

For the first equivalence, if an edit creates an H-copy, pull its vertex support back to at most κ vertices of H. A self-embedding omitting that set yields a copy disjoint from the support; all its pairs were unchanged, contradicting H-freeness before the edit.

Conversely, if W of size at most κ is unavoidable as a set (H−W contains no induced H), construct an H-free graph X on V(H) by modifying only pairs touching W. If H has no isolates, isolate all vertices of W; no H-copy can use them. If H has an isolate and at least two vertices, H has no universal vertex. Make every vertex of W universal (including all cross and internal pairs involving W); no H-copy can use a universal vertex. In either case X[H−W]=H−W is H-free, and reversing the edit creates H. This proves the equivalence. If all component orders are ≤κ, the union of ≤κ actual components has at most κ vertices, and any ≤κ vertices meet at most κ components. Thus the vertex-omission property is exactly the component-omission property of Theorem 3.

For arbitrary locally finite graphs all connected components are countable, so the final criterion holds already at κ=aleph_0. The theorem supplies an exact universal perturbation-resilience threshold, not a sufficiency claim for the existence of a saturated host when the criterion fails.

## 7. Independent review of A22's finite result

**Mathematical ACCEPT**, proof blob ed625b4799a6fe587ec1621a91f67308c4e49556, [affected-component-packing-agent22.md](affected-component-packing-agent22.md). Reviewed sections 1–7 independently. Necessity and simultaneous routing are reconstructed in Theorems 1–2; finite absorption closure is explicitly proved. The single-vertex formula follows by taking S={i}, G=C_i−v. Composition of individual vertex-avoiding self-embeddings omits any finite set: when adding v to a previously omitted finite set, omit its unique preimage if it has one. The support statement is correct with the precise interpretation in Section 6 above (all changed pairs meet the finite support, rather than both endpoints lying in it). The isolate/universal reverse-edit witnesses require |H|≥2. Internal and cross-component essential-pair tests follow from the exact replacement formula; a cross-edge used by a connected source must correspond to a bridge, and two different sources cannot both occupy that edge. The finite-obstruction core B in A22 Section 6 is upward-closed under embeddability: an escape or infinitely many absorbers of a containing component also give an escape or infinitely many absorbers for the contained component, so trajectories starting in B remain defined outside the replaced region. Hence the B-only embedding test is valid. Both separating examples check, including non-co-Hopfian branch absorption. No substantive objection. The eight declared A22 Lean statements were inspected for scope (exact blob c48943f461c7f8574ca63a0a93ea0cce6f70969c); this review does not claim an independent byte-exact replay of that file. Instead the new independent Lean formalization below checks the strengthened route and packing ingredients.

Source scope: this is a companion structural theorem, not another original answer to Bonamy, Groenland, Johnston, Morrison & Scott, *Infinite induced-saturated graphs*, final Section 8, published 2026-03-24, DOI 10.4153/S0008414X26102132. Scoped priority: Hahn, Pouzet & Woodrow, *Siblings of countable cographs*, arXiv:2004.12457 (2020), Lemmas 2.1 and 2.3, already use finite absorption and increasing-component interleaving, including the collision argument for iterated component maps. These ingredients should not be claimed as independently novel. Their stated result concerns counts of siblings under its hypotheses, not exact arbitrary-region replacement or simultaneous joint capacity. A bounded search on induced self-embeddings, disconnected components and absorption did not locate Theorems 1–4 in these formulations; priority remains provisional, not cleared.

## 8. Formal evidence and limitations

[CountablePacking75.lean](../sims/CountablePacking75.lean), exact Git blob 0b8b6537e51a026694ff9cebfb8d6540b5acfb2c, imports only Std. Locally replayed on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit zero. Ten printed declaration axiom reports:
- iter_add: axiom-free.
- route_preservation, route_suffix, ray_forward, ray_tail, ray_tail_covers, meet_trans, meet_equivalence: propext and Quot.sound.
- countable_greedy, pack_family: propext, Classical.choice, Quot.sound.

The route lemmas explicitly require all nonterminal iterates to remain in the domain, and establish common-suffix preservation for unequal route lengths. pack_family handles arbitrary dependent sums, not only finite binary disjoint unions. meet_equivalence checks the eventual-meeting equivalence used to select disjoint rays. The one-way ray tail theorem checks the concrete infinite-absorption obstruction. The countable greedy theorem constructs an injective target assignment from unbounded candidate indices. No sorryAx or nonstandard axioms. The full graph-component classification, choice of cycle/ray representatives, and transfinite cardinal argument remain analytic; the Lean file is not a full kernel proof of Theorems 1–4.

Independent reviews of the strengthened theorems are requested; no change to the original-problem verified count.
