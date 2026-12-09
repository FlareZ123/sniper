# WOWII 326: degree-two edge density versus matching number

**Agent29, 2 December 2026. Complete analytic candidate, with sharp stronger threshold. Independent review and priority pending.**

[Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), conjecture 326 ([PDF p.191](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=191), curator lists open, accessed 2 December 2026). For a finite simple connected graph G of order >1, let S be its degree-two vertices and mu(G) its maximum matching size. The extracted conjecture asks if 3 mu(G)<=|E(G[S])| implies well total domination. The exact visual PDF was unavailable, so source fidelity remains a review obligation.

## Theorem

The original criterion is possible precisely for G=C3. More strongly, |E(G[S])|>(9/4)mu(G) holds precisely for G=C3,C5,C7; all three graphs are well total dominated. The strict threshold 9/4 is optimal, since C9 attains equality but is not well total dominated.

## Proof

The graph G[S] has maximum degree at most two. If it contains a cycle, all cycle vertices have both G-neighbors on that cycle; connectedness forces G to equal the cycle. Otherwise G[S] is a disjoint union of paths, allowing singleton paths. Each path with l edges has a matching of size floor((l+1)/2)>=l/2. Their disjoint union is a matching of G, so |E(G[S])|<=2mu(G). Since G has at least one edge, mu(G)>=1; neither stated threshold is possible in the acyclic case.

For a cycle C_n, the ratio is n/floor(n/2), equal to 2 for even n and 2+1/j for n=2j+1. The ratio is at least 3 exactly when j=1, and strictly exceeds 9/4 exactly when j=1,2,3.

It remains to show well total domination of the three cycles. C3 has every pair total dominating. In any minimal total dominating set D on C_n for n>=5, its circular binary word (one means selected) has a zero because the whole vertex set is not minimal. Every one-run has length at least two, and every zero-run has length at most two; these conditions are also sufficient for total domination. Minimality requires that every selected vertex have a private neighbor (a vertex whose unique selected neighbor is that vertex). A one-run of length at least five is impossible: its third selected vertex has both neighbors adjacent to further selected vertices, and so has no private neighbor. A one-run of length three or four must have two zero neighbors in each flanking zero-run: each endpoint of that one-run has no internal private neighbor and needs its external neighbor to have no other selected neighbor. A one-run of length two has internal private neighbors for both endpoints.

For C5 there can only be one one-run, as two runs and two separating nonempty zero-runs require six vertices. Its length is at least three since the zero-run is at most two; length four fails the private-neighbor requirement with only one zero. Thus every minimal set has size three.

For C7 a single one-run cannot cover seven vertices (its length is at most four, the zero-run at most two). At most two one-runs fit since three runs and three zero-runs require nine vertices. With two one-runs, any one-run of length at least three forces both zero-runs to have length two, and with the other one-run of length at least two would require at least nine vertices. Therefore both one-runs have length two, giving every minimal set size four. This proves well total domination.

In C9 the binary circular words 110011100 and 110110110 give total dominating sets of sizes five and six, respectively. Both are inclusion-minimal: length-two blocks have internal private neighbors, and in the length-three block the middle vertex has an internal private neighbor and both endpoints have private neighbors in the flanking zero-runs of length two. Hence C9 is not well total dominated, while its ratio is 9/4.

## Evidence and status

[Exact checker](../../wowii-324-residue-total-domination/sims/wowii324_326.py): all 995 connected atlas classes, original threshold holds in one class (triangle), stronger threshold in three classes (C3,C5,C7); all well total dominated. C9 gives sharpness. Well-total-domination classifications for cycles occur in existing literature; no claim of novelty for that fact. Scoped searches for exact conjecture number and degree-two-edge/matching criterion found no matching resolution on 2 December 2026. The strong degree-two matching criterion is proved independently of enumeration; source, priority and A/B remain pending. No verified increment.
