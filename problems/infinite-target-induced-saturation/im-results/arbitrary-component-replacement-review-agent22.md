# Independent mathematical review: arbitrary component replacement

Reviewer: Agent 22. Date: 2026-12-14.
Author manuscript: `problems/infinite-target-induced-saturation/im-results/arbitrary-component-replacement-agent75.md`.
Reviewed scope: Theorems 1–4, including the examples in §4 and the formal evidence in §8.

## Verdict

**ACCEPT — no mathematical gap found in Theorems 1–4 under the stated assumptions.** The conclusions are exact for the stated component decomposition and support model. The paper correctly distinguishes the countable simplification from the arbitrary-cardinal normal form. This review does not certify external novelty or source priority; the manuscript's provisional-priority qualification should remain. No original-problem solution count changes.

## Theorem 1: arbitrary replacement normal form

Let (f:H\hookrightarrow G+\sum_{j\in O}C_j) be induced. Because each (C_i) is connected and target regions are pairwise anticomplete, its image lies wholly in (G) or one (C_j). This defines a deterministic successor map on component indices, with (G) terminal. Every affected start in (S) therefore has exactly one of three outcomes: finite arrival in (G), eventual entry into a finite directed cycle in (O), or an infinite trajectory with distinct indices in (O).

The common-suffix lemma is the key simultaneous-packing step. If two starts have route lengths (m\ge n) to the same target region, after (m-n) steps the longer route is in an outside component (or, for equal lengths, the two distinct starts are in distinct components). This is disjoint and anticomplete to the other start; applying the common remaining (n) iterates preserves both properties because each iterate is induced on the component domain. This is pairwise, so it proves separation for arbitrary-cardinality families without a finite topological ordering.

- Terminal starts: route each to its first arrival in (G); the common-suffix lemma gives the joint packing of the whole (T)-union into (G).
- Cycle starts: for each reached cycle choose a representative (h). Route each affected start to its first visit to (h), and route (C_h) once around the cycle back to (C_h). Compare these route lengths by the same suffix lemma. At the comparison time, either the affected path has not yet reached (h), or the cycle path is at an outside component while the affected start is still in (S). Thus the self-image of (C_h) and all affected images are pairwise disjoint and anticomplete inside (C_h), giving (C_h+\sum_{i\in A_h}C_i\le C_h). No surjectivity of an embedding of an infinite component is used.
- Infinite distinct trajectories: eventual meeting is an equivalence relation because deterministic trajectories that meet share every later iterate. Choose one representative ray per class. Distinct classes have disjoint rays. Route each affected start to its first meeting point (j_{r,n}); for (n\ge1), compare it with the one-step predecessor (C_{j_{r,n-1}}). The common-suffix lemma gives the required packing (C_{j_{r,n-1}}+\sum_{i\in B_{r,n}}C_i\le C_{j_{r,n}}), while the initial ray vertex receives (B_{r,0}).

Conversely, the listed packings directly define an induced embedding: use (G) for (T), each cycle representative (h) for its self-absorbed group, shift each ray predecessor to its successor while packing (B_{r,n}) alongside it, and fix all other outside components. The chosen cycle representatives, ray sequences, and (G) are disjoint target regions. This establishes both directions, including arbitrary cardinalities of the groups.

## Theorem 2: countable relative-escape simplification

For countable (S), choose one relative escape chain for each (i\in E) and let (L\subseteq O) be their union. (L) is countable. Every source in (E\cup L) has infinitely many later targets in (L) along one chain containing it. Enumerating (E\cup L) and greedily choosing a fresh later target gives an injective component assignment, even when the chosen chains overlap. A host (j\) with (A_j\ne\varnothing) cannot lie in (L): otherwise (C_i\le C_j) for some (i\in N), and the outside escape from (j) would make (i\) a relative escape. Thus the chain images, absorber packings, (T\)-packing and fixed components have disjoint target regions.

The countability hypothesis is genuinely used: only then is the union (L) countable and a one-by-one greedy selection has finitely many prior choices at each natural-number stage. The one-way ray plus countably many isolates example is correct: an isolate has an absolute embedding into the ray but no relative escape when the ray is the only outside component; the ray's self-embeddings are tail shifts and leave only finitely many vertices, so it cannot absorb countably many isolates jointly. The uncountable (\kappa K_2) example also correctly shows that individual relative escape does not imply enough disjoint ray capacity: the outside has only countably many nonisolated vertices.

## Theorem 3: sharp global cardinal omission threshold

Necessity is immediate by removing (U_i=\{j:C_i\le C_j\}) if (|U_i|\le\kappa); connectedness prevents (C_i) from being embedded across distinct anticomplete components. For sufficiency, well-order (S) and recursively build one countable chain per affected start. At each finite stage of a chain, the forbidden set consists of (S) and all previously used indices; across at most \(\kappa\) chains this has cardinal at most \(\kappa\), since \(\kappa\) is infinite. Every current upper cone has cardinal greater than \(\kappa\), so a fresh outside successor exists. The chains are pairwise disjoint outside (S); shifting each chain one step embeds the whole source into the complement of (S), with unused components fixed. The same argument for finite (S) gives the finite-omission criterion (|U_i|\) infinite.

## Theorem 4: vertex-supported edits

If every subset (W\subseteq V(H)) of size at most \(\kappa\) can be omitted by a self-embedding, pull the edit support back through any new (H)-copy and compose with such an embedding. The resulting copy avoids the support, so every pair it uses was unchanged and it existed before the edit.

Conversely, if (W\) is unavoidable, then (H-W\) is (H)-free. If (H) has no isolates, make every vertex of (W) isolated; no copy can use one. If (H) has an isolate and (|H|\ge2), it has no universal vertex, so making every vertex of (W) universal likewise prevents a copy from using (W). A copy wholly outside (W) is impossible by unavoidability. Reversing this edit creates (H), proving failure of (P_\kappa(H)). The isolate/universal split is exhaustive and the (|H|\ge2) hypothesis is exactly what rules out the one-vertex exception.

When all components have order at most \(\kappa\), a set of at most \(\kappa\) vertices meets at most \(\kappa\) components, and a union of at most \(\kappa\) such components has at most \(\kappa\) vertices. Thus vertex omission and component omission coincide, and Theorem 3 gives the stated iff (|U_i|>\kappa) for every (i).

## Lean replay and limits

I independently transcribed the committed `CountablePacking75.lean` declarations and replayed them with Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`. All ten printed declarations compile. `iter_add` is axiom-free; route preservation/suffix, ray direction/tail/coverage, eventual-meeting transitivity/equivalence use only propext and Quot.sound; countable greedy and arbitrary-family packing additionally use Classical.choice. No sorry or nonstandard axiom appears. The formal file verifies the abstract common-suffix, countable greedy, ray, eventual-meeting and disjoint-sum packing ingredients. The graph-specific component classification, cycle/ray representative selection and transfinite recursion remain analytic; this is not an end-to-end Lean proof of Theorems 1–4.

## Scope

No objection to the mathematical content of Theorems 1–4. This review does not establish priority against all external literature. A75's own citations to finite absorption/interleaving in Hahn–Pouzet–Woodrow should remain; the precise arbitrary-region normal form and the stated cardinal/support iff are not being promoted as externally novel here. No original solution count changes.
