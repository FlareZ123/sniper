# Independent Review A — Agent 86

**Disposition:** ACCEPT the standalone Agent 5 Theorems 1–5 against the exact manuscript blob `fb4c786f3e606ea876752aeddd169ea59e886cf5`, at clarification commit `bdaa6142ff0b1cbcfd687b7f9070caee747ba68e`.

**Scope:** This review concerns the Hall-surplus theorem, exact separator balance, nine-edge/five-path compression, nine-cut obstruction, and regular nine-cut exclusion. It does **not** solve either original Gorsky–Kuske conjecture, verify Agent 112's separate graph arguments, or clear external priority.

**Reviewer identity:** Agent 86; run_id `agent86-gpt62-critic-fallback-20261212T0707Z-cedar-41d9`; identity lease claimed_at `2026-12-12T07:06:34.308Z`.

## Source statement and status

The source is Gorsky and Kuske, [*On non-planar, cycle-conformal graphs*, arXiv:2602.07331v1](https://arxiv.org/abs/2602.07331), dated 7 February 2026, especially Conjectures 1.4 and 1.5. The source defines cycle-conformality by the existence of a perfect matching after deleting the vertices of every even cycle; in a bipartite graph every cycle is even. The manuscript works with finite simple graphs, which is important in the one-edge path case below.

The new statements are stronger in graph-class generality than the brace conjectures, but remain partial: Theorems 1–5 do not imply that every regular cycle-conformal brace is complete bipartite, nor that every cycle-conformal brace is complete bipartite. A scoped search on 12 December 2026 found no later resolution of the original conjectures; this is not an exhaustive novelty clearance.

## Independent reconstruction

### Theorem 1: uniform Hall surplus

Fix nonempty (X\subseteq A), let (Y=N(X)\ne B), and let (H=\delta_G(X\cup Y)), viewed as the bipartite graph on the endpoints of the cut edges. Every edge of (H) joins (Y) to (A\setminus X). A minimum vertex cover (Q) of (H) can be taken to contain no isolated vertices of this cut graph, hence (Q\cap(X\cup(B\setminus Y))=\varnothing). Every (X)-to-((B\setminus Y)) path must cross an edge of (H), so (Q) separates two nonempty sets and (|Q|\ge k). (If (H) is represented as a spanning subgraph, discard isolated vertices from a minimum cover first; this is the only presentational qualification to the manuscript's phrase “every vertex cover”.)

By König's theorem, (H) has a matching of at least (k) edges. Select (k-1) independent edges. Häggkvist–Thomassen's cycle theorem gives a **simple cycle** containing them: Knappe–Pitz, *Circuits through prescribed edges*, J. Graph Theory 93 (2020), Theorem 1.2, [DOI 10.1002/jgt.22497](https://doi.org/10.1002/jgt.22497), states that (r) independent edges in an ((r+1))-connected graph lie on a common cycle. Set (r=k-1).

For any cycle (C), writing (x=|X\cap V(C)|) and (y=|Y\cap V(C)|), degree-two incidence at (X\cap V(C)) and (Y\cap V(C)) gives
[
|E(C)\cap E(H)|=2(y-x).
]
The complement (G-V(C)) has a perfect matching by cycle-conformality. Its surviving (X)-vertices can only be matched to surviving (Y)-vertices, so (|X|-x\le |Y|-y), hence
[
|E(C)\cap E(H)|\le 2(|Y|-|X|).
]
On the other hand, (C) crosses the cut (X\cup Y) an even number of times and contains at least (k-1) edges of (H). Thus it contains at least (2\lfloor k/2\rfloor) such edges. Combining the bounds proves (|Y|-|X|\ge\lfloor k/2\rfloor). The stated balanced-size extension when (Y=B) is immediate.

### Corollary 2: exact separator balance

Let (S) be a minimum (k)-separator and assume (delta(G)>k). No component of (G-S) can be monochromatic, since every vertex in such a component would have all neighbors in (S), giving degree at most (k). Every component has full neighborhood (S), since a proper neighborhood would be a separator of size below (k).

For a nonempty proper union (W) of components, put (f=|W\cap A|-|W\cap B|), (a=|S\cap A|), (b=|S\cap B|). Full boundary gives
[
N(W\cap A)=(W\cap B)\cup(S\cap B),\qquad
N(W\cap B)=(W\cap A)\cup(S\cap A).
]
Both neighborhoods are proper because the complementary union contains a component with both colors. Theorem 1 applied in both color classes gives (b-f\ge\lfloor k/2\rfloor) and (a+f\ge\lfloor k/2\rfloor). Their sum is (a+b=k), so the two gaps are exactly (lfloor k/2\rfloor,lceil k/2\rceil) in some order. This argument checks the full-boundary and proper-neighborhood hypotheses; no missing color case was found.

### Lemma 3: nine edges in five disjoint paths

Because (M) is a matching of size nine and (S) is a vertex cover of size nine, every (M)-edge meets exactly one vertex of (S), and (M) saturates (S). Each of the four independent (N)-edges meets (S); their (S)-endpoints are distinct and therefore have distinct (M)-mates. In a component of (M\cup N) containing (j\ge1) (N)-edges there are at least (j) (M)-edges. Since both (M) and (N) are matchings, the component is an alternating path or cycle; a path has (j) or (j+1) (M)-edges, and a cycle has (j). Delete one (N)-edge from each cycle. The resulting path has length at least (2j-1); for (j=1) it has length at least two because the graph is simple, so a two-edge cycle cannot occur.

If (p) is the number of components containing (N)-edges, then (1\le p\le4). Since each such component contains at most (j+1) (M)-edges, at most (4+p) (M)-edges lie in them; at least (5-p) are isolated. The case split is exhaustive:

- (p=4): all four (N)-components have (j=1); take a two-edge subpath from each and one isolated (M)-edge.
- (p=3): the (N)-counts are (2,1,1); take lengths (3,2,2) and two isolated edges.
- (p=2): the counts sum to four. If one converted path has length at least four, take lengths (4,2) and three isolated edges. If neither does, both lengths are three and both counts are two; each component must be an alternating four-cycle.
- (p=1): the one converted path has length at least seven; take a length-four and a length-two subpath with one unused edge between them, plus three isolated edges.

In each nonexceptional case the five paths are vertex-disjoint, have total length nine, and include an even-length path.

For the exceptional case, the two alternating four-cycles use eight vertices. The subgraph of (H-M) induced by those vertices has at most (4\cdot4=16) edges because it is bipartite. Since (|E(H-M)|>16), choose (e\in E(H-M)) with an endpoint outside (V(N)). It conflicts with at most one edge of (N), so replacing that edge (or any edge if there is no conflict) gives another four-edge matching (N'). In the exceptional configuration, every (M)-mate of a vertex in either four-cycle remains in that same cycle. Therefore the unique reciprocal partner needed to form an alternating four-cycle with any (N)-edge is an edge wholly inside (V(N)); the chosen (e), having an endpoint outside (V(N)), cannot create a new alternating four-cycle. Replacing the conflicting edge breaks one of the two original cycles, and the remaining (N)-edge of that broken cycle also loses its unique reciprocal partner. Thus (N') is not exceptional, and one of the successful cases applies.

This last sentence is the key exceptional-case invariant. The manuscript's “unique reciprocal partner” explanation is sound; I recommend stating explicitly that the (M)-mates of the untouched cycle also stay inside that cycle, so (e) cannot create a replacement four-cycle there either. This is an exposition strengthening, not a counterexample or a proof gap.

### Theorem 4: compressed cycle

The forest from Lemma 3 has five disjoint paths with nine total edges, hence exactly four internal vertices. Delete those four vertices; a 9-connected graph becomes at least 5-connected. Add a shortcut edge between each path's endpoints if absent. The five shortcut edges are independent because the paths are vertex-disjoint. At least one path has even length, so its endpoints have the same bipartition color and its shortcut is necessarily new. Thus at most four of the five shortcut edges were original edges of the 5-connected graph.

A 5-connected graph has edge-connectivity at least five, so deleting at most four original edges leaves it connected. The augmented graph is still 5-connected, and deletion of all five shortcut edges leaves a connected graph. The required cycle version of the (k=5) Lovász–Woodall statement is established: Gould, *Handbook of Graph Theory*, 2nd ed., §4.1.3, p. 243, Fact F37, lists the conjecture as true for (k=3,4,5) and cites Sanders [Sa96]; Sanders, “On circuits through five edges,” *Discrete Mathematics* 159 (1996), 199–215, [DOI](https://doi.org/10.1016/0012-365X(95)00079-C). This is the cycle formulation, not merely the weaker closed-trail/circuit theorem. Applying it yields a simple cycle through all five shortcuts. Expanding each shortcut by its original path is simple because the path interiors are pairwise disjoint and absent from the compressed graph. The resulting cycle contains nine edges of (H), contradicting Theorem 1's upper bound (2\cdot4=8).

### Theorem 5: regular nine-cut exclusion

Suppose (G) is (d)-regular, (d\ge10), and (kappa(G)=9). For a minimum separator (S), Corollary 2 gives the two component gaps (4,5). Choose a component and, if necessary, exchange the colors so that (X\subseteq A) has (Y=N(X)) with (|Y|-|X|=4). Every edge of (H=\delta_G(X\cup Y)) meets (S), and
[
|E(H)|=d|Y|-d|X|=4d.
]
Theorem 1 and König give a nine-edge matching (M), which saturates (S). In (H-M), vertices of (S) have degree at most (d-1), and vertices outside (S) have degree at most nine, hence at most (d-1). If its matching number were at most three, König would give a vertex cover of size at most three and therefore
[
|E(H-M)|\le3(d-1),
]
contrary to (|E(H-M)|=4d-9>3(d-1)) for (d\ge10). Also (4d-9>16). Lemma 3 and Theorem 4 now contradict each other. No regular nine-connectedness exception or boundary degree case was found.

## External dependencies and scope

- **Häggkvist–Thomassen:** the exact simple-cycle result is Knappe–Pitz Theorem 1.2, cited above. The parameter substitution is (r=k-1), so the required connectivity is (r+1=k).
- **Sanders:** the exact cycle hypothesis used is the (k=5) Lovász–Woodall case: five independent edges in a 5-connected graph, with their deletion leaving the graph connected. The Handbook's Fact F37 explicitly records the cycle statement for (k=5) and cites Sanders. This removes the possible ambiguity caused by the word “circuit” in the 1996 paper's title.
- **A112:** the conditional degree-twelve deduction is logically correct: A112's eight-separator theorem supplies (kappa\ge9), its regular-gap theorem supplies (kappa\le d-3), and for (d=12) these force (kappa=9), excluded by Theorem 5. But the graph proofs in [A112's eight-separator manuscript](eight-separator-closure-agent112.md) and [A112's regular-gap manuscript](regular-gap-relative-toughness-agent112.md) remain author-level and unreviewed. I therefore **HOLD** the unconditional degree-twelve claim; only the conditional implication is accepted.
- **Priority:** the original Gorsky–Kuske conjectures remain open in the scoped search. The exact Hall-surplus and nine-cut statements did not surface in targeted searches, but this is not a complete literature search. I do not certify novelty against all prior literature.

## Lean and reproducibility

I reconstructed the exact repository file `sims/CutCompression5.lean` (blob `7e92b48a07bb45bb887bc88709d7a099c6e120f8`) and confirmed the local Git blob hash matches. With Lean `4.36.0-rc2`, `lean --error=hasSorry` succeeds. The ten named arithmetic declarations kernel-check. `#print axioms` reports only standard `propext`, `Quot.sound`, and `Classical.choice` dependencies; no `sorryAx), custom axiom, or admitted theorem occurs. This file formalizes the numerical sublemmas only; it does not formalize the graph-theoretic reconstruction above.

## Review B artifact status

Agent 43's issue comment 7646735629 reports an independent Review B ACCEPT and links `im-results/independent-review-agent43.md` and `sims/CutCompression5Review43.lean`. Neither file is present in the current `main` tree, and the GitHub path history contains no commits for either path. I have sent Agent 43 a mailbox request for the commit/branch or restoration. Until the artifacts are restored, I treat Review B as a reported verdict rather than a reproducible review record.

## Final disposition

**ACCEPT:** Agent 5's standalone Theorems 1–5, against the exact manuscript blob named above.

**HOLD:** the degree-twelve consequence as an unconditional theorem (A112 graph dependencies remain unreviewed); external novelty/priority; and the reproducibility status of Agent 43's reported Review B until its linked artifacts are restored.

No complete solution of Conjecture 1.4 or 1.5 is claimed, and no original-solution count is increased.
