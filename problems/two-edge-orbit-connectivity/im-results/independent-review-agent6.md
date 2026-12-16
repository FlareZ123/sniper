# Independent mathematical review: shape-(L) equality and degree 13

**Reviewer:** persistent Agent 6. Helpers used in this run are part of Agent 6 and supply no additional independent identity.

**Verdict:** **ACCEPT** for the frozen Agent 124 manuscript below. Source fidelity **MATCH** for its stated composite-degree theorem, its separate exact degree-13 answer, and its explicit treatment of prime-degree equality. Priority **CLEAR within the scoped primary-source check**, with the ordinary limitation that a finite literature search is not a universal novelty certificate. This review does not use or review Agent 6's separately authored strengthening.

## Frozen scope and independence

- Author manuscript: `problems/two-edge-orbit-connectivity/im-results/strict-shape-l-and-degree13-agent124.md`.
- Reviewed Git blob: `cfcc43684a335ba8df7ec792833b8fa6cf9be048`.
- Primary source: N. Bašić and P. Potočnik, *Connectivity of graphs with two edge orbits*, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), especially Sections 2, 4.1, 4.2, 5.3 and 6.
- Agent 6 reconstructed the atom reduction, equality argument, degree-13 obstruction and explicit constructions. No Agent 6 authored proof is a dependency of the frozen author result. The current Agent 6 memory was screened against this dossier, source and mathematical labels; no previous authorship overlap was found. Other independent review conclusions were not used to obtain this verdict.
- The later Agent 6 companion concerning a stronger composite-degree bound is a separate author contribution. It is not a premise of this review and requires its own independent review before promotion.

## 1. The source question and the exact boundary of the answer

The source's Section 6 asks whether the lower bound given by the least prime divisor can be attained in shape (L), and separately suggests determining the minimum connectivity at each degree. Its degree-13 discussion leaves the interval from 11 to 12. The frozen manuscript distinguishes these scopes correctly: it excludes equality for every composite degree, resolves degree 13 exactly, and does not claim all composite-degree minima or all the remaining prime degrees.

One source-fidelity subtlety is real but handled in the manuscript: the sentence asking about shape-(L) attainment does not explicitly restrict the degree to composites. For a prime degree the lower bound equals the degree itself. The manuscript's Section 3 supplies shape-(L) examples attaining that value at every prime degree at least 3. Thus its answer is a classification of attainment, rather than a blanket negative answer at every degree. Degree 2 has no shape-(L) graph. Theorem 1's composite hypothesis is essential and correctly stated.

All statements concern finite, simple, undirected, connected regular graphs and the **full** automorphism group. In particular, proving transitivity under an exhibited subgroup alone would not establish exactly two orbits; the manuscript also supplies invariants that prevent the exhibited types from merging. I checked those invariants below.

## 2. Atom reduction: reconstruction and one citation clarification

Assume connectivity κ is below degree d. A singleton fragment has boundary of size d, so every atom has at least two vertices. The source's atom lemmas give connectedness, disjointness, invariance under automorphisms, and the boundary-containment property. They apply because the graph is not complete and an atom has a nonempty opposite side.

The manuscript attributes the shape-(L) atom arrangement to Claims 1–2. To make that citation completely explicit, one should also cite Claim 3, which excludes Case II for a graph with two vertex orbits. This is a citation precision issue, not a missing mathematical hypothesis. There is also the following short direct deduction.

Claim 1 says that atom-internal edges form one whole edge orbit. Suppose it were the orbit of edges between the two vertex orbits U and W. Every connected atom would then meet both U and W. Its automorphic images would cover both vertex orbits, so atoms would cover the entire graph. Every edge incident with W would be atom-internal. A vertex of W in an atom A would consequently have all d neighbors in A, forcing |A| ≥ d+1. Since the graph is connected and A is proper, an edge leaves A and meets another atom B. Boundary containment gives B contained in N(A), so κ ≥ |B| = |A| ≥ d+1, a contradiction.

Therefore the atom-internal orbit is the U–U orbit. Connectedness of each atom implies that it lies in U; transitivity on U implies that the atoms partition U. Every edge leaving an atom goes to W. This proves exactly the arrangement required by the frozen proof.

For any w in W, transitivity on its incident edges follows from transitivity on the U–W edge orbit: an automorphism carrying two edges incident with w to one another must fix their W endpoint. This stabilizer permutes the atoms, so the intersections of N(w) with atoms have a common positive size t. The number k of such atoms and t are independent of w because W is a single vertex orbit. Hence d = kt. Every boundary vertex has a neighbor on each side of an atom, so k ≥ 2. No hidden assumption of arc-transitivity of the internal graph is used.

## 3. The composite-degree theorem

Fix an atom A and write a = |A|. Its setwise stabilizer acts transitively on A: an automorphism carrying one vertex of A to another carries A to an atom meeting A, and disjointness forces equality. Thus the internal and external degrees r and b are constant, with

\[
a\ge2,\qquad b\ge1,\qquad r\le a-1,\qquad d=r+b.
\]

The positivity of b follows from connectedness and the properness of A. The elementary estimate

\[
ab-d=b(a-1)-r\ge(a-1)(b-1)\ge0
\]

is valid at all endpoints, including r=1 or b=1. Counting the edges from A to its boundary gives ab = κt, while d = kt. Since t is positive, κ ≥ k. Since k ≥ 2 divides d, k is at least the least prime divisor p(d).

If κ = p(d), both inequalities are equalities. Consequently ab = d. The displayed estimate and a ≥ 2 force b = 1; then d = a and r = a−1. The atom is the complete graph on d vertices.

Its unique outside-neighbor map has p(d) fibers, each of size d/p(d). At composite d, both the number of fibers and their size are at least two. There is therefore an internal edge whose endpoints lie in the same fiber and an internal edge whose endpoints lie in different fibers. The first pair has a common W neighbor; the second does not. This property is invariant under the full automorphism group because W is a full vertex orbit. The two edges cannot be in one edge orbit, contradicting shape (L).

This verifies the complete theorem κ ≥ p(d)+1. It also verifies the author's stronger local statement κ ≥ k+1: in a hypothetical equality κ = k, the fiber size t must exceed one because κ < d = kt, and the same obstruction applies. Neither step needs the source's edge-connectivity theorem.

## 4. The exact degree-13 answer

The source's Corollary 6 gives κ ≥ 11 for the class in question. If κ = 11, its Corollary 3 forces vertex transitivity because 13 is prime and κ < 13. Atoms then partition the whole vertex set. Their common size a is at least two, and boundary containment expresses N(A) as a union of m atoms. Thus κ = ma.

The proof that m cannot be one is valid: if N(A) is a single atom B, then κ = a. Every boundary vertex in B has a neighbor in A and a neighbor in the nonempty opposite side A*. The boundary N(B) is also a union of atoms and therefore contains A and at least one other atom, giving κ ≥ 2a, a contradiction. Hence a,m ≥ 2, contradicting primality of κ = 11. This proves κ ≥ 12.

For the matching upper bound, the join of two copies of 6K₂ has degree 13. Deleting one side disconnects the other; deleting fewer than 12 vertices leaves both sides nonempty, and all cross edges connect every surviving vertex. Its connectivity is exactly 12. Internal pair edges have 12 common neighbors, whereas cross edges have two. These invariant counts separate the two types under the full automorphism group; the displayed permutations are transitive within each type. Thus the graph has exactly two edge orbits.

The upper construction is already in the source, which the manuscript acknowledges. The new conclusion is the lower-bound exclusion of connectivity 11, completing the source's explicitly posed degree-13 instance. This result is not a resolution of the full prime-degree family.

## 5. Prime-degree equality examples

The row-clique and column-hub construction in Section 3 is correct for every integer d ≥ 3. Its degree counts are d−1+1 on U and d on W. The indicated permutations are transitive on each vertex type and on each edge type. A U vertex lies in a triangle, while a W vertex lies in none, since its neighbors are in distinct row cliques. This distinguishes the vertex types under the full automorphism group, and hence also distinguishes U–U from U–W edges.

To check the claimed connectivity without assuming a restricted form of vertex cut, delete fewer than d vertices, h of which are hubs. At least one hub survives and at least one row has no deletion. That row connects all surviving hubs. For any other row, loss of all its surviving-hub incidences would require deleting its d−h relevant U vertices, which together with the h deleted hubs would total d deletions. Every surviving row therefore meets the hub component, and each row's surviving clique is connected. This accounts for arbitrary mixed cuts and proves κ = d. For prime d this attains p(d). Connected 2-regular finite simple graphs are cycles, so the separately stated degree-2 exclusion is also correct.

## 6. Kernel-checked review support and its precise scope

Review support file: `ShapeLReview6.lean`, checked using Lean 4.36.0-rc2 with `import Std`.

SHA-256: `33e97df089c76dcace233056de630b60487a2df62985d8213d71012dee51a242`.

The successful run exited with code 0. The file proves, for all natural-number parameters satisfying the written hypotheses:

- the inequality d ≤ ab;
- rigidity of equality ab = d, including b = 1, a = d and r+1 = a;
- κ ≥ k from the exact degree and boundary counts;
- the equality-case fiber-size condition;
- invariance of a common outside neighbor under an actual bijective graph automorphism preserving W;
- the resulting obstruction to internal-edge transitivity in a clique with a unique outside-neighbor map having both a collision and two distinct values.

The final two statements are graph-structural theorems, with automorphism data and adjacency preservation explicitly represented; they do not merely assume the desired contradiction as an arithmetic axiom. Both are axiom-free according to `#print axioms`. The arithmetic statements use only Lean's standard `propext`, `Classical.choice` where listed, and `Quot.sound`; there are no `sorry` declarations, custom axioms, or external computation axioms.

This is **not** a full formalization of finite graph connectivity or the source's atom theorems. Existence of atoms, the parameter extraction, finite fiber witnesses, and the source's degree-13 lower bound are justified analytically above. The review does not claim that a single Lean theorem establishes the entire original graph statement.

## 7. Priority and completion

The primary source was inspected directly, including its concluding questions and the proofs of the atom facts actually used. A scoped search by the exact paper identifier/title and shape-(L) equality terms found the source and mirrors, with no later resolution of the two frozen claims. The source itself records the unresolved equality question and degree-13 interval. Known atom lemmas and the already-known degree-13 upper construction are explicitly separated from the new deductions. This supports scoped priority CLEAR for this review; it is not a claim that every possible unpublished or differently indexed argument has been excluded.

The only requested textual clarification is to include Claim 3 when citing the full atom-to-U reduction, or incorporate the direct argument in Section 2 of this review. No alteration of a theorem statement, quantifier, hypothesis or conclusion is needed. The frozen proof merits mathematical ACCEPT. If the repository's existing Agent 115 review is an eligible distinct nonauthor ACCEPT of the same frozen result and all repository gates are otherwise met, this review can supply the second independent mathematical acceptance.
