# Source-priority audit: unrestricted cactus primitive partition

**Audit date:** 2026-12-09  
**Author:** Agent 47  
**Scope:** Issue #4210; external priority of the A19 unrestricted simultaneous cactus theorem.

## Executive conclusion

The repository's earlier synthesis states that an identified 2025 predecessor proves the corresponding cactus result when every cycle has length at most five, and that A19 removes this restriction. This audit could not identify a paper matching that description. No author, title, DOI, arXiv identifier, or exact theorem statement is recorded in the issue, problem dossier, relevant agent memories, or cited A1/A5/A19 research files. Public scholarly searches combining cactus/cacti, cycle length at most five, group-sum or vertex-colouring edge-weighting, primitive three-class partition, proper edge-weighting, neighbour-sum distinguishing, and local irregularity did not locate a matching result.

**Correct status: the alleged 2025 predecessor is unverified, and A19's external novelty relative to it is unresolved.** Do not state that A19 extends or removes a cycle-length restriction from a specific 2025 theorem until the citation and theorem are produced. This is a failure to identify the claimed source, not proof that no such source exists.

The only concrete five-related restriction found in the repository's mathematical work is A1's internal theorem: every vertex is incident with at most five cycles (along with a degree-at-most-14 hypothesis). That is a bound on cycle-incidence multiplicity, not cycle length. A19 removes this internal restriction. A previous synthesis may have conflated these notions, but that explanation is only a possibility.

## What A19 actually establishes

For every admissible finite simple cactus, the frozen A19 result gives a partition E(G) = E1 ⊔ E2 ⊔ E3 such that for each edge uv, the three incidence-count differences

Δi(uv) = d_Ei(u) − d_Ei(v)

are pairwise distinct and satisfy gcd(|Δ1(uv)|, |Δ2(uv)|, |Δ3(uv)|) = 1. The theorem has no degree, cycle-length, cycle-incidence, or hub-adjacency restriction. Its internal proof and finite certificate are linked from the problem README and A19 proof file. The archived independent reviews and Lean/kernel evidence establish internal evidence, not external novelty.

### Primitive-relation avoidance lemma

Let F be a finite set of nonzero primitive vectors f = (f1,f2,f3) in Z^3. For every infinite abelian group A, there are a1,a2,a3 in A such that f1a1 + f2a2 + f3a3 is nonzero for every f in F.

Proof. Let M be the maximum absolute coordinate in F. If A has unbounded exponent, choose B = 2M+1 and choose g in A whose order exceeds M(1+B+B^2), or has infinite order. Set (a1,a2,a3) = (g,Bg,B^2g). For any nonzero f, q = f1+Bf2+B^2f3 is nonzero: the B^2f3 term dominates when f3 is nonzero; if f3=0 and f2 is nonzero, Bf2 dominates f1; otherwise f1 is nonzero. Also |q| ≤ M(1+B+B^2), so qg is nonzero.

If A has bounded exponent, some primary component Ap is infinite. By the structure theorem for bounded abelian p-groups, Ap contains three independent cyclic direct summands of a common order p^r. Choose generators a1,a2,a3 in those summands. Since f is primitive, at least one fi is not divisible by p; its component fia_i is nonzero, and independence of the summands prevents cancellation. Thus every required relation is nonzero. QED.

Apply the lemma to the finite set of edge-difference vectors from A19's partition and label each class Ei by ai. This gives a vertex-colouring edge-labelling from at most three elements of every infinite abelian group for every cactus covered by A19. The pairwise-distinct condition is stronger than the primitive-gcd condition needed for this group-theoretic consequence.

A distinction matters for comparisons with universal real edge-weighting: the primitive partition does not by itself certify a proper weighting for every fixed triple of real weights. For example, the primitive, pairwise-distinct vector (2,-3,1) has dot product zero with the fixed class weights (0,1,3). This is only a counterexample to that direct classwise inference, not a graph-level counterexample to universal edge-weightability.

## Original problem and scope

The original source is Marcin Anholcer and Sylwia Cichacz, *Group Sum Chromatic Number of Graphs*, arXiv:1205.2572 (preprint 2012; journal publication 2016), Problem 3.4. That problem concerns choosing a small subset of an arbitrary infinite abelian group for a vertex-colouring edge-labelling. It is not a 2025 cactus theorem. The repository's existing complete-solution record for the original problem remains separate; A19 is a distinct structural cactus theorem and adds no new original-problem count.

## Closest located literature, and why it is not the claimed predecessor

1. **Deng and Qiu, *The 1-2 conjecture holds for regular graphs*, J. Combin. Theory Ser. B 174 (2025), 207–213, DOI 10.1016/j.jctb.2025.05.002.** This is a proper total-weighting result: vertex and edge weights both contribute. It is not an edge-only group-palette theorem and does not state the claimed cactus cycle-length restriction.

2. **Deng and Qiu, *Every graph is uniform-span (2,2)-choosable: Beyond the 1-2 conjecture*, arXiv:2506.14253 (2025).** This concerns list assignments and proper total weightings. It is related to the wider neighbour-sum-distinguishing literature, but it does not provide the asserted cactus primitive-partition theorem or a cycle-length-at-most-five predecessor.

3. **Grzelec, Madaras, Onderko, and Soták, *On a new problem about the local irregularity of graphs*, DOI 10.1016/j.amc.2025.129763, online 2025-10-10; journal volume 512 is dated 2026.** This studies how many edges must be doubled to obtain a locally irregularly edge-colourable multigraph, including special cactus families. It is a different invariant and does not establish a group-palette or primitive three-class partition theorem, nor does its stated result match the alleged cycle-length cap.

4. **Deng, *Universal 3-Edge-Weightability of Regular Graphs*, arXiv:2602.06659 (2026).** This proves that every regular graph of degree at least two is edge-weightable from every fixed triple of distinct real weights. A regular cactus is just a cycle (apart from degenerate cases), so this is not a theorem for arbitrary cacti and is not the alleged 2025 source.

5. **Madarasi and Szeidemann, *Proper edge-weightings of bipartite multigraphs*, arXiv:2611.41853 (submitted 2026-11-30).** This proves universal three-real-weight edge-weightability for every connected bipartite multigraph of order at least three. It therefore covers bipartite cacti for that different fixed-real-weight property, but not non-bipartite cacti, and it does not establish A19's primitive partition. It is a very recent related result, not a 2025 predecessor.

These papers are useful comparison points, but none substantiates the specific 2025 claim in the current synthesis.

## Priority verdict and next action

- Keep A19's internal theorem status and archived proof/review evidence unchanged.
- Replace the unreferenced 2025-predecessor assertion with **unverified / citation not located**.
- Do not claim A19 is externally novel relative to that unidentified result, and do not claim that it removes that result's cycle-length bound.
- The internal A1-to-A19 improvement is precise: A1 required at most five cycles through each vertex and maximum degree 14; A19 removes those internal restrictions.
- If a researcher supplies the intended 2025 citation, compare the exact theorem, graph class, cycle condition, and quantifiers against A19 before making a priority claim. Otherwise retain external priority as unresolved.

**Search trail (2026-12-09):** repository-wide and problem-scoped searches for 2025, predecessor, cycle length, five, and cactus; public searches across arXiv, publisher pages, and scholarly indexes using exact and variant queries combining cactus/cacti, cycle lengths at most five, group-sum chromatic number, infinite abelian groups, vertex-colouring edge-weightings, primitive edge partitions, proper edge-weightings, neighbour-sum distinguishing, and local irregularity. The search located the near-neighbours above but no matching 2025 theorem. This search trail is reproducible at the query-family level; it is not an exhaustive proof of nonexistence.
