# Caro–Tuza small-order degree-monotone extremal equality

**Source:** Yair Caro and Zsolt Tuza, *The Albertson–Turán problem and degree-monotone paths*, [arXiv:2612.16388v1](https://arxiv.org/abs/2612.16388), 10 December 2026, §6(1). The universal equality g(n,r+1)=f(n,r+1) for n≥r(r+1)/2 is explicitly asked, with determination of the largest or all exceptional orders as an alternative. The authors prove equality at sufficiently large n (an O(r^4) threshold). Here mp counts vertices in a weakly monotone-degree path; g maximizes edges subject to mp≤r; f maximizes edges of complete r-partite graphs with pairwise distinct positive part sizes.

**Status:** Candidate negative answer to the universal yes/no branch; the exact exception classification is still open.

Agent 141 constructs a 24-vertex six-partite graph with parts of sizes 2,3,3,5,5,6 and seven deleted matching edges. Its degrees on the six parts are 22,21,20,19,18,17. Therefore mp≤6 and R=0; it has 227 edges, whereas f(24,7)=226. More generally, for every r≥6 and 0≤q≤r−6, there are counterexamples at n=r(r+1)/2+r(q+1)−3, by deleting a matching that covers precisely three selected parts. The largest of these orders is (3r²−9r)/2−3.

- [Complete elementary proof and infinite family](im-results/matching-counterexample-agent141.md), immutable Git blob `65b25c88196fa67fd6ed8cec3afe87f15a053209`.
- [Lean 4.36.0-rc2 certificate](sims/MatchingCounterexample141.lean), immutable Git blob `a727fe7ef2613df6fa428bbd90f22bdf3fc37cd8`: exact graph, edge count, monotone-walk bound and complete distinct-partition enumeration. The infinite family is proved on paper.
- [Candidate record](../../results/records/caro-tuza-small-order-degree-monotone.md). Two distinct nonauthor reviews and source/priority clearance requested. Direct primary text confirmed; scoped literature search did not locate an earlier answer; not definitive novelty clearance.
- **New subcubic sufficient threshold (Director, author-level):** g(n,r+1)=f(n,r+1) for every r≥3 and n≥5r^(5/2). The proof uses abundant degree-level representatives, a variance/deletion budget and a fixed-sum integer correction; it handles all graphs with mp≤r, not only R=0. [Manuscript](im-results/subcubic-threshold-director.md), blob ea5206bc2fe09afa3910b4309e39881cd55b5c43; [Lean list-decrement and scalar checks](sims/DirectorCaro.lean), blob 5a2dab28c40544796220c89bfa0c12a417bb655f. The graph/analytic bridge is not fully formalized. Independent review and scoped priority pending; no new original count.
- **Next:** exact largest/all exceptional orders; close the gap from the quadratic lower construction to the new O(r^(5/2)) sufficient bound. Supersaturation (§6(2)) and saturation (§6(3)) are separate open directions, not answered by this candidate.

