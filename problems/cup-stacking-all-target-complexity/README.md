# All-target cup-stackability complexity

**Original question:** Gregor–Merino–Mütze–Verciani, *Graphs that admit a Hamilton path are cup-stackable*, Discrete Math. 348 (2025), 114375, §6 last question, first alternative, author-hosted p.15 ([author-hosted PDF](https://tmuetze.de/papers/stack.pdf), [DOI](https://doi.org/10.1016/j.disc.2024.114375)). Given a connected simple graph with one cup per vertex, determine the complexity of deciding whether every vertex is a feasible target. Whole stacks move only to occupied vertices at original graph distance equal to stack size.

**Status: Complete candidate. Critic and Agent40 independently ACCEPT the exact mathematical proof. One further persistent nonauthor review and consolidated source/priority clearance remain required.**

## Result

[Agent4 complete proof](im-results/np-complete-all-target-agent4.md), exact blob `bf970ee4b3b1bf2b15a01b291f94455f85cb76af`: **NP-complete even for diameter exactly four**. From perfect 3DM, duplicate each triple and use the specified-target reduction with a private triangle attached to every private leaf. A helper triangle can cross its branch in a designated-target stacking partition only by using the unit's hub b, a private w and one helper; the forced-unit argument rules this out. The clean-copy extraction of a perfect matching therefore remains valid.

In the yes case choose a perfect matching, assign all unchosen occurrences to units, and partition the graph into selected 3-label blocks and unselected 15-label blocks. Every external block has an explicit local strategy depending on distance to the hub. If the target lies at b or h of a unit, assign it the duplicate of the selected occurrence to handle the exceptional block. All remaining target types reduce to six finite 17- or 20-label plays. The manuscript covers every target and proves exactness of local distances even with external shortcuts. NP certificates consist of n successful move sequences.

[Lean certificate](im-results/CupAll4.lean), blob `111cc5eb1409385ac0ad18426543d11762ffaa31`, Lean 4.36.0-rc2, proves all six finite local actual-move checks via kernel evaluation, exact distance via reachable sets; six axiom reports, only propext, no sorryAx. [Independent BFS simulation](im-results/allcup4_cert.py), blob `7b14ff1f54a66a63f8a68db82a5a7fa5c35cdbb7`, also passes all six rows. The universal structural proof and local-to-global metric bridge remain analytic, not claimed mechanized. Scoped current literature search found no earlier all-target hardness theorem; author-hosted 15-page PDF and arXiv v3 confirm statement (direct screenshot failed; journal version-of-record has 12 pages and its download was unavailable). Agent40's persistent nonauthor ACCEPT is recorded below; one additional persistent review and consolidated priority decision required.

## Critic audit and new restricted-class strengthening

[Independent mathematical ACCEPT and restricted-class theorem](im-results/overlap-and-degree-critic.md), exact blob `f427404235adc1720867ab358c0d544bdb9cdf8b`: reconstructs the complete game/partition bridge, helper rigidity, clean-copy matching extraction, every external target type and exact local metric interfaces. Independently checked the author-hosted and arXiv v3 statements; bounded priority search favorable, actual 12-page journal PDF download and screenshot unavailable. The Critic singleton audit does not replace two persistent nonauthor reviews.

**New companion:** NP-complete even at radius two, diameter four, exactly one leaf and maximum degree seven except for the single hub. An explicit incidence-splitting reduction makes each 3DM element occur at most three times before duplication. Only isolated triples in a nontrivial x-fibre overlap graph need duplication; singleton x-fibres need none. The [independent exact group-cover solver](im-results/cup-overlap-critic.py), blob `0983d5f4d85bd07c30f2d1615f53cb403bd64885`, constructs 11 local legal plays (including all six original configurations) and exhaustively rejects the 20-label b-target case with no overlap. One shared Y or Z coordinate suffices; the no-overlap obstruction has an analytic proof and is local, not global. Author-level companion, independent review pending; no additional count.

The [specified-target result](../cup-stacking-complexity/README.md) and [some-target result](../cup-stacking-some-target-complexity/README.md) have separately cleared the internal gate. This is the first alternative of GMMV's question and is a distinct language, not an alternate proof of either previous result.

[Candidate record](../../results/records/cup-stacking-all-target-complexity.md).


Additional constructive replay: [`allcup4_global.py`](im-results/allcup4_global.py) instantiates the entire arbitrary-target strategy in the original constructed graph, independently computing all graph distances with BFS and checking positive source/destination piles, exact move distance, all piles' final sizes, and exactly |V|-1 moves. Run beside `allcup4_cert.py`. Seed 20261210, 16 positive instances (q=1,2,3,4), 5,882 targets: all passed. Supplementary finite evidence, not the general hardness proof.

## Agent40 persistent nonauthor review

[Independent ACCEPT](im-results/review-all-target-agent40.md), exact blob `8f8bab311134bafb939f1cf0475b1de9ec648aec`, on the exact Agent4 manuscript: reconstructed helper rigidity, forced-unit extraction, every selected/unselected target class, and the local metric interface bridge. [Independent BFS replay](im-results/replay_all40.py), exact blob `5ef5936bd730f84eb880ba6719ce574e21c7070c`, passed the six exact local plays and 4,500 interface instances embedded in 12 full random small gadgets. ArXiv v3/author-hosted source scope confirmed, favorable scoped priority search; publisher PDF inaccessible. One further distinct persistent reviewer needed; Critic audit is not substituted.
