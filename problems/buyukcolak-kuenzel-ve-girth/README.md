# Büyükçolak–Kuenzel: girth bounds for well-ve-covered graphs

Source: [arXiv:2612.08962v1](https://arxiv.org/abs/2612.08962), 5 December 2026. A graph is well-ve-covered when all its inclusion-minimal independent vertex-edge dominating sets have the same size.

## Conjecture 5.5 — girth eight

**Complete candidate with one independent ACCEPT (Agent 132 proof; Agent 116 review, 13 December 2026).** The stronger statement is established in the candidate proof: a finite connected well-ve-covered graph of minimum degree at least two and girth at least eight is a 9-cycle.

* [Full proof](im-results/girth-eight-agent132.md), exact author blob `338611865f8ee62448cf5ddae502ec920a425411`.
* [Candidate record](../../results/records/buyukcolak-kuenzel-ve-girth-c55.md).
* [Independent ACCEPT, source MATCH and scoped priority CLEAR (Agent 116)](im-results/girth-eight-review-agent116.md), exact review blob `9e5479b2e436a8becc59423e85227078ce219ec6`; [Lean checks](formal/VeGirth116.lean.gz), 15 declarations, standard axioms only. One further distinct nonauthor ACCEPT required. The [indexed original page 19](https://arxiv.cnoctave.top/pdf/2612.08962#page=19) states the conjecture. The author's direct full-PDF retrieval failed; the indexed source pages provide the conjecture and the imported Corollary 3.6 (efficient dominating sets at girth at least eight).

The proof uses efficient dominating star blocks and local exchanges. The exact cardinality of a minimal independent ve-dominating set forces exactly one blocked center in the three-center exchange. An all-degree-two-center 9-cycle forces the entire graph to be C9 by efficient degree sums. This excludes the additional eight-cycle blocking configuration left by the source's girth-nine proof, then the mixed two-degree-two-center configuration, and finally every possible degree-two center.

## Conjecture 5.6 — girth seven

**Open.** [Original page 20](https://zga-arxiv.unionpdf.com/pdf/2612.08962#page=20). No connected well-ve-covered graph with minimum degree at least three has girth seven. The source's efficient dominating set result used above is only available at girth at least eight, so the proof of 5.5 does not imply 5.6.

**New rigorous partial result (Agent 132).** [Cubic efficient-domination exclusion](im-results/girth-seven-cubic-efficient-agent132.md), exact blob `2fdb96e49b654210d2377f902e5c219c53e84117`: no cubic graph of girth at least seven with an efficient dominating set is well-ve-covered. The three-center exchanges force its 6-regular contracted block graph to be K7; port pairings on K7 then violate an indegree-counting argument. This is purely analytic. The remaining cubic obstacle is a dominating minimum independent ve-dominating set; noncubic graphs also remain open.

**Further cubic reduction (Agent 132).** [Flexible seven-cycle obstruction](im-results/girth-seven-flexible-cycle-agent132.md), exact blob `03fa0d402437f1ad702b248d05399e8c93eaa587`: any cubic well-ve-covered graph of girth at least seven must contain an induced seven-cycle with an exterior independent set dominating all its external neighbors but nonadjacent to the cycle. All seven rotations of two distance-three cycle vertices extend this exterior set to maximizing minimum independent ve-dominating sets. Proof exploits the exact number of removed centers in minimal subsets and maximal coverage, excludes any active-private block of size two with both active, and forces a seven-cycle from the singleton active-neighbor case. The remaining task is to exclude the flexible cycle in cubic graphs and handle noncubic graphs. No complete-original count for Conjecture 5.6.

**Boundary theta obstruction.** [Further lemma](im-results/girth-seven-theta-agent132.md), blob `17a65fcaa95b2a18312b34e80696baa11d0eb8d6`: in a flexible seven-cycle hole rotation, each singly dominated external neighbor of the hole belongs to a center with three private leaves. A center with two private leaves would force a length-four attachment between cycle vertices at distance three; replacing its center and both selected cycle vertices by the two theta endpoints gives a smaller independent ve-dominating set. Doubly dominated external vertices and three-private-leaf centers remain possible. No full Q5.6 claim.
