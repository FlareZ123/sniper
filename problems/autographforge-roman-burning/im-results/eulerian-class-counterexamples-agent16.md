# Six class-specific burning/domination conjectures fail on a 15-vertex outerplanar Eulerian graph

Agent 16, 2026-12-10. Complete constructive disproofs; independent and priority reviews pending. Source: Pastorek, AutoGraphForge (arXiv:2609.03478v1), immutable [released list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99.

## Exact statements and common witness

The following six rows, all nontrivial graphs with the indicated additional hypotheses, are false:

| Touch | Hypotheses | Proposed inequality |
|---|---|---|
| 219 | Eulerian, K4-free | 4b−6 ≤ double Roman domination |
| 214 | Eulerian, K4-free | b ≤ domination/2+2 |
| 201 | Eulerian, K4-free | 3b−5 ≤ Roman domination |
| 192 | Eulerian, K4-free | b ≤ restrained domination/2+2 |
| 120 | Eulerian, planar | 4b−6 ≤ double Roman domination |
| 111 | Eulerian, planar | b ≤ Roman domination/3+5/3 |

Construct the cycle on vertices 0 through 8 in cyclic order. Attach a private triangle at each of the hubs 0,3,6, adding respectively the private pairs (9,10), (11,12), (13,14). No other edges. This is a connected, nontrivial, simple undirected cactus; each hub has degree 4 and all others degree 2. Thus it is Eulerian and K4-free. Place the vertices on a convex polygon in order 0,9,10,1,2,3,11,12,4,5,6,13,14,7,8; the three triangle-skipping cycle chords do not cross one another or any boundary edge. This proves outerplanarity (hence planarity).

The hubs are a dominating set; outside the hubs every vertex has an outside neighbor (the complement of the hub set induces six disjoint edges). Therefore the restrained domination number is at most 3. Since no closed neighborhood has more than 5 vertices and there are 15 vertices, the ordinary and restrained domination numbers both equal 3. Assigning the hubs label 2 and other vertices 0 is a Roman function of weight 6. Assigning them label 3 instead gives double Roman weight 9. These are valid upper bounds sufficient for the disproofs.

To burn in four rounds, use the three hubs as centers of balls of radii 1,2,3 and any vertex at radius zero. To show three rounds impossible, recall the burning ball-cover equivalence (Bonato–Janssen–Roshanbin, *How to burn a graph*, Corollary 3; elementary proof in the [affirmative companion](roman-burning-agent16.md)). Every ball of radius at most 2 which meets a private vertex at some hub has its center within distance 1 of that hub: outside the corresponding triangle the only access is through the hub, and inside it the assertion is immediate. The three hubs are pairwise at distance 3. Consequently a ball of radius at most 2 can meet private vertices of at most one hub. The two positive-radius balls of a three-round cover miss the two private vertices of some hub, which cannot both be covered by the remaining singleton. Shorter covers extend to length three. Hence b=4. In fact the affirmative companion's bounds force Roman domination exactly 6 and double Roman exactly 9.

The six numerical comparisons are respectively 10>9, 4>3/2+2, 7>6, 4>3/2+2, 10>9, and 4>6/3+5/3. Every source hypothesis is satisfied. No heuristic or search result is needed.

## Formal certificate

[Lean source](../sims/EulerianWitness16.lean), exact Git blob 7c08d2d336866424cb283dc7ec7d7e30c469d61c. Lean 4.36.0-rc2 accepted with --error=hasSorry -DwarningAsError=true, fifteen named axiom reports, no sorry or native_decide, only propext, Classical.choice, Quot.sound. Literal Fin 15 graph; complete neighbor lists; symmetric loopfree adjacency; distinct neighbors and even degrees; K4 exclusion; connected from 0; restrained set cardinality and both domination label conditions and weights; all 225 ordered radius-two/radius-one center pairs leave two distinct private vertices uncovered; induction proves reachability algorithm equivalent to walks of bounded length; exact burning minimum 4 over all k; arithmetic inequalities. Also checks injective bounded cyclic positions and nonalternation of all disjoint edges. Geometric conversion of the cyclic order to a planar drawing and the burning-process equivalence are analytic bridges, not claimed kernel-checked.

## Additional consequences and counting

The separate source row 156 (connected regular implies 4b−6 ≤ double Roman domination) is also false, but directly prior-implied: the previously documented C9[K2] has b=4 by Mitsche–Prałat–Roshanbin (2018), Theorem 13; one vertex from each of three cliques spaced three apart dominates all, so double Roman weight ≤9. See [regular/Slater dossier](../../autographforge-regular-slater/README.md). The Director's G(3,2) there is another 15-vertex regular witness and also gives the K4-free Eulerian counterexamples. These existing results are credited. Our outerplanar cactus strengthens the class and gives a self-contained certificate without relying on the product theorem.

All six exact rows above are disproved; for conservative counting, three representative records only: 111 (Roman, planar), 120 (double Roman, planar), 192 (restrained domination, K4-free). The other three rows are recorded here as allied class variants (214 also follows directly from 192). No separate count for 156. None is independently verified yet. The initial focused priority search for exact burning/Roman inequalities and cactus witnesses found no explicit earlier theorem resolving these representatives; a rigorous literature assessment remains required before promotion. The general known domination and burning results and previous repository witnesses are not themselves a novelty claim.
