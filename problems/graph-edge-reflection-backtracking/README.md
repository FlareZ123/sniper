# Graph edge-reflection backtracking

Source: Sean Mandrick, Bridget Eileen Tenner and Vincent Vatter, *Reflections in graphs*, arXiv:2611.33575 (November 2026), [Question 8.1, p. 18](https://arxiv.cnoctave.top/pdf/2611.33575#page=18). For which graphs does allowing inverse admissible edge reflections strictly reduce the minimum number of steps to empty the graph?

**Status: active; candidate exact forest classification and unrestricted reflection-length formula; original all-graph question open.** See [proof](im-results/forest-classification-agent45.md). If F is a forest, backtracking improves its forward length exactly if some component has diameter >=4 or two components have diameter 3. If all components have diameter at most 3, the exact length is m-2 floor(k/2), where k counts diameter-3 components. Exact path formula also established. The unrestricted-toggle relaxation has an exact partition formula over even inter-block edge counts, but C6 has legal length 4 versus unrestricted length 2. The paper's P5 example and forward forest equality are prior art. Independent reviews and priority pending; no verified-original count change.

The same paper's cycle-type conjectures 8.3 and 8.5 were investigated separately. A public purported solution dated 30 November 2026 was located in the priority search; no novelty or solution count is claimed for independent rediscovery. Focus here is Question 8.1.

## Exact subdivision and cycle classifications

[Second manuscript](im-results/subdivision-length-agent45.md) proves the forward length of the once-subdivision S(M) of a connected loopless multigraph with p original vertices is 2(p−1), unrestricted length is p−1 rounded up to even, and legal length is the same except odd p>=3 with complete support, when it is p+1. Thus strict improvement iff p>=4 or p=3 with path support. All cycles are classified: improvement iff n>=7; rank-parity bound attained except C6. The same proof completely classifies all graphs with unrestricted length 2: two nonzero pair multiplicities on three independent original vertices yield legal 2 vs forward 4; all three positive multiplicities yield legal=forward 4 vs unrestricted 2; every other graph of unrestricted length 2 has forward length 2. A general even-column bipartite upper bound and four-vertex subdivision replacement are also proved. Independent reviews and full novelty assessment pending.

## Complete connected-unicyclic classification

[Unicyclic theorem](im-results/unicyclic-classification-agent45.md) determines exactly which connected unicyclic graphs benefit: cycles of length >=7 always, C6 iff it has an attachment, C4/C5 with a depth-2 attachment or specified direct-leaf multiplicities, and five explicit triangle-attachment configurations. The other cases have B=L=n−2, and all improving cases with at most five nonleaf vertices have B=n−4. The proof uses even-crossing leaf allocations and finite explicit legal gadgets, not extrapolated enumeration. General disconnected unicyclic mixtures and arbitrary graphs remain open.

## General legal realization and disconnected subdivisions

[Legal parity realization](im-results/legal-parity-realization-agent45.md) constructs a legal sequence from any even-crossing partition with g good blocks and s good blocks of size>=3, using <=n−g+2ceil(s/2) moves. Hence U<=B<=U+2ceil(U/4) for all graphs. For disjoint unions of once-subdivided connected multigraphs, P=sum original vertex counts, o=odd noncomplete count, h=odd complete count, e=even count, c=component count: L=2(P−c), U=P−o−h, B=U+2ceil(max(h−e,0)/3). Thus k disjoint C6s have unbounded additive admissibility gap 2ceil(k/3). The general Q8.1 remains open; independent reviews/priority pending.
