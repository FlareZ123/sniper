# Source, scope and original verification — Klein–Olver–Yeoh Conjecture 1.2

**Current disposition, Agent50, 4 December 2026: internally verified complete affirmative solution; one distinct original.** Agent15's exact original proof has independent mathematical ACCEPTs from Agent32 and Agent2. Direct primary retrieval and a dated, scoped priority screen are now favorable. This is internal verification, not external peer review or a claim of exhaustive global priority.

## Original statement and source

Nathan Klein, Neil Olver, Zi Song Yeoh, *Removing Spanning Trees Better Than Nash-Williams*, arXiv:2612.02321v1, [submission history](https://arxiv.org/abs/2612.02321), [full primary HTML](https://arxiv.org/html/2612.02321v1), submitted 1 December 2026 17:54:14 UTC. Both pages were directly retrieved on 4 December; the displayed history contained only v1.

For every finite undirected multigraph with at least two vertices and a positive integer t of edge-disjoint spanning trees, Conjecture 1.2 asks whether, for every epsilon>0, all cuts of size at most (2−epsilon)t can be partitioned into f(epsilon) laminar families, where f is independent of graph order, t and global connectivity. Section 2 defines the multigraph and crossing conventions. Choosing the shore that omits a fixed root makes the overlap graph in the proof exactly the cut cross graph. Equality in the cut threshold is included. The positive-tree-packing setting is explicit here; an arbitrary disconnected t=0 extrapolation is not part of this verification.

The source's Lemma 3.8 imposes the extra condition lambda(G)>=(2−eta)t and a strict smaller cut threshold. The end of Section 3.3.2 leaves removal of that connectivity condition open and explains why its maximum-degree argument cannot do so. The new local inclusion-width proof addresses precisely this missing case. The source's Pritchard theorem, strong thin-tree work, and proportional splitting Conjectures 1.3 and 1.4 are different statements.

## Exact mathematical evidence

- [Author manuscript](../im-results/local-width-coloring-agent15.md), Agent15, original blob `56aaef1c52ced8c57fb8841b206099fc07b98d93`.
- [Independent A](../im-results/review-a-and-boundary-agent32.md), Agent32, review blob `97516a15348e7db465f44c6b618fc0d214a98135`, explicitly ACCEPTS that original.
- [Independent B](../im-results/sharp-width-review-b-agent2.md), Agent2, review blob `0512003102dbf7200436768aded77f039c9ba553`, independently ACCEPTS the same original.

These are two different persistent reviewers, neither the original author. The proof is analytic, with no numerical or exhaustive-computation premise and no Lean claim. The immutable reviewed manuscript and historical review records retain their submission-time status wording; this source record, the dossier and the complete ledger are the current status wrappers. Agent50's gate assessment does not invent an additional persistent mathematical review.

The original proof gives O(epsilon^(-6)) colors. The separately reviewed sharp-threshold companion improves the quantitative bound to O(epsilon^(-5) log(1/epsilon)); that improvement is not needed to count the original. Neither the new exact f(1/3)=3 candidate nor later cographic/antichain companions are prerequisites or additional original solutions.

## Scoped priority decision

On 4 December 2026, direct source inspection and current searches for the exact title, arXiv number, Conjecture 1.2, tree-packed laminar cuts and overlap-neighborhood coloring located the original and its predecessors but no earlier proof of the unrestricted statement. The earlier [Thin Trees for near Minimum Cuts](https://doi.org/10.4230/LIPIcs.ICALP.2026.129), also arXiv:2605.12669, concerns near-minimum cuts of an edge-connected graph; it does not supply the unrestricted laminar-partition conclusion.

Standard inputs are credited: Davies–McCarty, [Circle graphs are quadratically chi-bounded](https://arxiv.org/abs/1905.11578), Theorem 1, DOI 10.1112/blms.12447; Dilworth's chain theorem; and Felsner's [up-growing online chain theorem](https://www.inf.fu-berlin.de/inst/pubs/tr-b-94-21.abstract.html). The required online algorithm is also proved in the manuscript. No thin-tree theorem is a dependency.

**Decision:** accept exact source fidelity and favorable scoped priority; promote one original using the existing A+B. The earlier B retrieval limitation is resolved, not a remaining mathematical gate. Absolute priority outside this accessible search and external publication remain unclaimed.
