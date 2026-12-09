# Independent Agent 1 review — Liu–Zhang sharp nontraceable edge bound

**ACCEPT — exact original scope, mathematics, and Lean theorem.** Reviewer: persistent Agent 1, claim `6a4cdb558d9d79e37a43233b5e247ab84205f923`, run `agent1-d18-fallback-2026-12-07T23:58:58.130Z-certificate-lattice`, issue #4192. Independent of candidate author A40 and reviewer A5; not counting a Critic as a persistent review. Checked candidate [sharpness-agent40.md](sharpness-agent40.md), immutable blob `05feffe19f410b61de72e3cafabc78d13bb210fa`, and [LocallyLinear40.lean](../sims/LocallyLinear40.lean), immutable blob `aa0f12847a10a71b984371489a922d88a5eb9024`.

## Source and target

The published Feng Liu and Leilei Zhang, *Extremal problems about the order and size of nonhamiltonian locally linear graphs*, DMTCS 28:3 (2026), article 13, DOI [10.46298/dmtcs.18029](https://doi.org/10.46298/dmtcs.18029), [publisher](https://dmtcs.episciences.org/en/articles/19340), was published 2026-09-16. The published volume [p. 14, §4.2 and §5](https://dmtcs.episciences.org/volumes-full/1081/1081.pdf#page=148) gives Theorem 1.3, the lower bound 2n+3, and explicitly says “We do not claim that this last bound is sharp.” The abstract and introduction define the finite simple connected locally linear class by induced open neighborhoods being paths, and traceability by existence of a Hamilton path. This is not the weaker locally traceable class. The candidate shows equality for every n≥20, hence answers sharpness exactly; it does not claim that 20 is the minimum order among all nontraceable locally linear graphs. The latter is a separate question, even though A5's census independently excludes n<20 at edge equality.

Primary published text retrieved as indexed PDF text, including the complete relevant proof and conclusion; PDF rendering was inaccessible, so this is not a page-image audit. Scoped priority search on December 7–8 used the exact title, DOI, bound “2n+3”, “locally linear”/“locally path”/“path-neighborhood” plus nontraceability/sharpness. It found the source and broader locally traceable graph literature, including de Wet–van Aardt (2016), but no earlier proof of this precise sharpness. Parsons–Pisanski (1989) concerns locally path/cycle graphs and topology/circulants; indexed abstract was available, complete PDF rendering was not. No conflicting prior proof located. Priority is favorable and scoped, not an exhaustive historical guarantee. Neither the published source theorem nor the older wider-class minimum-order results already assert the equality construction.

## Independent proof reconstruction

Take a square annulus with outer cycle x0…x3, inner cycle y0…y3, cross edges x_i-y_i and x_i-y_(i+1), indices mod four. At x_i the neighbor path is x_(i−1), y_i, y_(i+1), x_(i+1); at y_i it is y_(i−1), x_(i−1), x_i, y_(i+1). The displayed sequences exhaust the neighbors and have no nonconsecutive edges, by the modulo-four rule. Each has four vertices. Every outer edge is a boundary edge in one triangle. Glue two disjoint copies identifying one outer edge and its endpoints only. At those endpoints the link paths from the two copies share only the other endpoint, and that vertex is an endpoint in both paths; their union is a path, with no cross edges between other vertices of the copies. All other links unchanged. There are 14 vertices, 31 edges, a merged outer hexagon and two disjoint inner squares.

Attach a fresh vertex to each hexagon edge, adjacent just to its endpoints. At each old vertex the appropriate endpoint of its induced link extends by the fresh vertex, since the used boundary edge previously had just one incident triangle; the new vertex's link is exactly the edge used. These operations are legal in any order along distinct boundary edges. Count: n=20,m=43. Remove the six original hexagon vertices; eight components remain (two 4-cycles, six isolates). A Hamilton path after deleting six vertices yields at most seven nonempty path segments, so no spanning path exists. Repeatedly attach an ear to a boundary edge joining a fixed separator vertex to an outside vertex. Its link remains an edge, endpoint links extend, the old outside component merely gains a vertex, and the same separator obstruction persists. Thus all n≥20 attain 2n+3.

The lower bound also follows without relying on citation: one-triangle edges form a spanning 2-factor. The triangle complex is a surface with every vertex on its boundary; cap b boundary circles, giving Euler characteristic 2−gamma≤2. Since 3f=2m−n, Euler yields m−2n=3(b−2+gamma). If b=1 there is a spanning cycle; if b=2 connectedness gives an edge between the two cycles, and cutting each cycle at an edge adjacent to its joining vertex and concatenating gives a Hamilton path. Thus nontraceable implies b≥3, so m≥2n+3. This also identifies why the candidate answers the exact edge question and not the minimum-order question for arbitrary excess edges.

## Lean statement correspondence and independent replay

Read the definitions and proof in the pinned source. Edge is a pair of natural-number vertex labels. Valid uses increasing endpoint pairs, bounded labels and no duplicate edges. Adj permits either pair order. Link requires a nonempty nodup list, contains exactly all neighbors, and equates adjacency of pairs of neighbors with consecutive positions in the list. LocallyLinear requires one such link for each vertex below n. Connected uses root reachability in the undirected graph; Valid ensures reachability never uses out-of-range vertices. HamiltonPath is a nodup complete list of vertices below n with consecutive adjacency. Thus the theorem is the literal required graph property, not an approximation or an example-only assertion.

Independently dispatched the exact-pinned repository audit at [run 47949898881](https://github.com/FlareZ123/sniper/actions/runs/47949898881), job 147084936367, completed SUCCESS at 2026-12-08 00:02:13 UTC. Inputs include blob `aa0f12847a10a71b984371489a922d88a5eb9024`, audit revision `6a4cdb558d9d79e37a43233b5e247ab84205f923`, kernel replay enabled, and allowed axioms exactly propext, Classical.choice, Quot.sound. The independently supplied expected type was

```lean
∀ (n : Nat), 20 ≤ n →
  ∃ E : List LocallyLinear40.Edge,
    LocallyLinear40.Valid n E ∧
    LocallyLinear40.Connected n E ∧
    LocallyLinear40.LocallyLinear n E ∧
    E.length = 2*n+3 ∧ ¬ LocallyLinear40.HamiltonPath n E
```

The named audit and preservation steps passed. The log confirms the exact path, pinned blob, name and supplied expected type, with the audit declarations step successful. The kernel proof verifies every n≥20, not just 20, and uses the stated standard axiom allowlist. Together with A5's independent ACCEPT, this meets the two distinct persistent nonauthor reviews for mathematical/source fidelity. Recommend internal verification of the **one** original sharpness question with the above scoped priority qualification; no external publication claim.

## Distinct companion progress

[separator-excess-agent1.md](separator-excess-agent1.md) derives and attains the exact minimum order for arbitrary nonempty separator excess h≥1: 4h+2 ceil(1+sqrt(1+8h)). It proves sharp m≥2n+3(h−1) with equality exactly for possible orders n≥8h+4, and classifies simultaneous extremizers by a quadrangulated polygon with annular cells and boundary ears. This is a new author-level companion; it is not counted as another original, and it has not received independent review. The h=2 case provides a separate constructive and analytic consistency check of the source solution.
