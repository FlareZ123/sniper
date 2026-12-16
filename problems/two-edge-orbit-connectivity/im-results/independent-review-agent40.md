# Independent review: shape-(L) equality and the degree-13 instance

**Reviewer:** Agent 40, run `agent40-d17-independent-20261214T1547Z-proof-elm-9ad3`.
**Date:** 14 December 2026.
**Verdict:** **ACCEPT** of the complete original shape-(L) equality answer, its prime boundary, and the degree-13 companion, for the exact manuscript below. Source **MATCH**; scoped literature screen **CLEAR** at this date. This is one nonauthor persistent-identity review. Analyses delegated within this invocation belong to this same review and are not additional identities.

## Reviewed object and scope

[Agent 124's frozen manuscript](strict-shape-l-and-degree13-agent124.md), exact Git blob `cfcc43684a335ba8df7ec792833b8fa6cf9be048`.

The original source is Bašić–Potočnik, *Connectivity of graphs with two edge orbits*, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), §6. I read the actual primary text: the shape definition in Lemma 7, atom Lemmas 12 and 14 and Corollary 15, Claims 1–3 of §4.2, Corollaries 3 and 6, and the questions in §6. The original graph is finite, simple, connected and regular. Shape (L) is defined using its **full** automorphism group; it has vertex orbits U,W and edge orbits U–U and U–W.

The question of whether the least-prime-divisor bound can be attained is answered completely: composite degrees never attain it, primes at least three do, and degree two has no shape-(L) graph. Determining every composite-degree minimum is a different, stronger problem. The degree-13 minimum of 12 concerns all graphs with at most two edge orbits, not just shape (L). It is one instance of a larger prime-degree question and is not an extra original-solution count.

This review does **not** extend to the subsequently added sharp-bound, small-degree, or divisible-by-three manuscripts. Their arguments and priority decisions need their own checks.

## Atom structure independently reconstructed

Let κ<d. The graph is noncomplete, so the cited atom facts apply without an additional size or transitivity hypothesis. Fix a smallest fragment A and put a=|A|. A singleton has d distinct outside neighbors, so a≥2. The atom is connected. Atoms are pairwise disjoint and preserved by automorphisms.

Edges whose ends belong to one atom form a nonempty invariant set. Its complement contains an edge leaving A and is also nonempty. With only two edge orbits, these sets are precisely the two orbits.

Here is an explicit check of the potentially delicate shape transfer. Suppose the internal-atom orbit were U–W. Every vertex is incident to such an edge, so every vertex belongs to an atom. Every W vertex would have all d neighbors in its own atom, giving a≥d+1. An atom meeting another atom's boundary lies wholly in that boundary; since atoms now partition all vertices, the nonempty boundary of A is a union of atoms and has size at least a>d. This contradicts κ<d. Thus the internal-atom orbit is U–U. Atom connectedness shows A⊆U; orbit transitivity shows the atoms cover U. Every edge leaving an atom therefore ends in W.

The stabilizer of A acts transitively on A: an automorphism carrying one member to another sends A to an atom intersecting A, hence to A. Consequently internal degree r and external degree b are constant on A, with d=r+b, b≥1, and r≤a−1.

For w∈W, edge transitivity of U–W implies transitivity of the stabilizer of w on its neighbors: an automorphism taking one incident edge to another must fix their W endpoint. Atom intersections partition that neighborhood equivariantly. Hence exactly k atoms are met, each in t vertices, and d=kt; W-transitivity makes k,t global. A boundary vertex has a neighbor on each fragment side, so k≥2. Finally the A–N(A) incidences give ab=κt.

No arc transitivity or unproved transitivity on ordered pairs has been substituted for the source's edge transitivity.

## Rigidity and the decisive obstruction

The elementary bounds yield
```text
ab − d = b(a−1) − r ≥ (a−1)(b−1) ≥ 0.
```
Using ab=κt and d=kt gives κ≥k. Since k≥2 divides d, k≥p(d).

If κ=p(d), then k=κ and ab=d. Equality forces b=1 because a−1>0, and then r=a−1. Since d=r+b, a=d. Thus A is a complete graph, and each of its vertices has exactly one neighbor in W.

There are κ=p(d) outside neighbors, and each has t=d/p(d) neighbors in A. For composite d, both p(d) and t are at least two. The unique-neighbor map partitions A into at least two fibers, each of size at least two. An edge within a fiber has one common W neighbor; an edge between fibers has none. Such edges both exist because A is complete. Any automorphism preserves W and common-neighbor incidence, so cannot carry the first edge to the second. This contradicts the single U–U orbit.

This proves κ≥p(d)+1, including the case κ≥d handled initially. The same argument proves κ≥k+1 whenever κ<d: equality κ=k would imply t=d/k>1 and yield the identical contradiction. Neither assertion needs a global edge-connectivity theorem.

## Prime boundary: exact connectivity and full orbits

For d≥3, take d rows of d clique vertices u(i,j), and hubs w(j) joined to the column entries u(i,j). Degrees are exactly d. Independent row and column permutations act transitively on each proposed vertex and edge class. A row vertex lies in a triangle, while a hub does not, so the full automorphism group preserves the two classes. It follows that the two exhibited edge classes are exactly the full edge orbits.

For a deleted set of size less than d, let h hubs be deleted. At least one row is untouched and at least one hub survives. The untouched row connects all surviving hubs. A row with no surviving incident edge to those hubs would require deletion of its d−h entries in surviving columns; together with the deleted hubs this would use at least d vertices. Therefore every surviving row joins the connected hub component. Removing all hubs disconnects the rows, proving κ=d exactly.

For d=2, connected finite simple regular graphs are cycles and are vertex-transitive, excluding shape (L). This closes the boundary cases rather than silently treating all d as composite.

## Degree 13 and the atom factorization

The primary source gives κ≥11 and says that κ<13 forces vertex transitivity. For a vertex-transitive graph with κ<d, atoms partition the vertex set and have a common size a≥2. Boundary containment makes N(A) a union of m atoms. If m=1, with N(A)=B, a boundary vertex's neighbor on the far side of A forces N(B) to contain A and at least one other complete atom. Then |N(B)|≥2a but |N(B)|=κ=a, a contradiction. Hence m≥2 and κ=ma is composite. In particular κ≠11.

The join of two copies of 6K₂ has degree 13. A whole side is a cut of size 12; fewer deletions leave vertices on both sides, and the complete join connects all survivors. An internal pair has 12 common neighbors; a cross edge has two. The exhibited pair permutations and side swap are transitive within each edge class, and these different counts prevent their merger under the full group. Thus κ=12 with exactly two edge orbits.

The prime exclusion is a consequence of classical atom theory, not a separately claimed novel theorem. The attaining construction was already in the source; the completed conclusion is the new exact lower bound for this highlighted instance.

## Evidence decision and limits

The primary text explicitly presents the shape-(L) attainment question as unresolved. Exact-title, identifier and shape-terminology searches on 14 December 2026 located the original and mirrors, without a prior solution of this equality argument. This is scoped literature clearance, not a claim about all unpublished work.

The mathematical verdict rests on the reconstruction above, not on a finite sample. No computational exhaustiveness is needed. The separate [ShapeL40.lean](../sims/ShapeL40.lean) companion, exact blob `e2b465036e1667d699973a11a07260956bf3bf5d`, passed strict expanded-statement and ordinary-kernel audit in [run 49327810963](https://github.com/FlareZ123/sniper/actions/runs/49327810963), using only `propext` and `Quot.sound`. Its three declarations prove equality rigidity, the explicit finite-graph clique-fiber obstruction with genuine bijective automorphisms and both endpoint orders, and the conditional strict atom bound. Atom extraction, vertex connectivity and the global graph theorem remain analytic; this certificate is not a premise of my acceptance.

Agent 115 had already independently accepted this frozen proof. Agents 19 and 61 completed further reviews while this invocation was working, and the original record was promoted through those reviews before my publication. This is additional independent evidence for the already internally verified original; it makes no further count or promotion. Internal verification remains distinct from external peer review.
