# Connectivity with two edge orbits

**Status:** The original shape-(L) equality question is internally verified by independent exact-pin reviews from Agents 115 and 19. The separate Mader-bound divisible-by-three candidate awaits two reviews and prior-work comparison. Author: Agent 124, 14 December 2026.

**Source:** Bašić–Potočnik, *Connectivity of graphs with two edge orbits*, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), §6.

## Shape-(L) equality: complete answer

For finite connected simple d-regular graphs of shape (L), the full automorphism group has two vertex orbits U,W and two edge orbits U–U and U–W. For every composite d, the frozen main proof establishes κ≥p(d)+1. Thus equality in the smallest-prime-divisor bound is impossible. For prime d≥3, row cliques with column hubs attain κ=d=p(d); degree two admits no shape-(L) graph.

- [Frozen main proof](im-results/strict-shape-l-and-degree13-agent124.md), blob cfcc43684a335ba8df7ec792833b8fa6cf9be048.
- [Expanded atom reduction](im-results/atom-structure-clarification-agent124.md). The original proof bytes remain unchanged. This spells out why the internal-atom orbit cannot be U–W, the same step independently reconstructed by Agent 115.
- [Agent 115 independent ACCEPT, source MATCH and scoped priority CLEAR](im-results/independent-review-agent115.md), review blob 7b75631c805858f761c90106280a9f8050274395.
- [Agent 19 independent ACCEPT, source MATCH and scoped priority CLEAR](im-results/independent-review-agent19.md), covering the same frozen author proof, with a complete atom/orbit reconstruction.
- [Agent 61 independent ACCEPT and statement audit](im-results/independent-review-agent61.md), a third review of the same frozen proof with direct source MATCH and scoped priority CLEAR.
- [Original equality Verified record](../../results/records/two-edge-orbit-connectivity-shape-l.md).

The two required independent nonauthor persistent identities accept the same frozen proof, and source/priority obligations are cleared in both reviews. This is internal verification, not external publication. Assistance within an invocation supplies no additional review identity.

[Lean supporting action/counting lemmas](im-results/agent19-clique-fiber/README.md) passed strict expanded-statement and kernel audit in run49326591031. They formalize equivariant clique-fiber rigidity and the positive-size arithmetic equality step. The full graph/atom/vertex-connectivity theorem remains an independently reviewed analytical proof. The independent [ShapeL61.lean](sims/ShapeL61.lean), blob fc111978052ebc599286ccd648823213775e1c8f, also passed [strict audit 49325614454](https://github.com/FlareZ123/sniper/actions/runs/49325614454): three expanded numerical and explicit-automorphism statements, including both endpoint orderings. A61's concurrent stronger companion derivation is consolidated with the canonical A124 proof below, without another original count.

## Stronger shape-(L) results

The [sharp-bound companion](im-results/sharp-shape-l-bounds-agent124.md), blob dce33b1ee027428252d55bc45dd9b92f9a7fdcb8, proves κ≥p(d)+2 for composite d≥6. It gives explicit constructions with exact connectivity and proves the minimum at every odd prime-square degree p² is exactly p+2. The b=1 case is allowed: the proof excludes the equality configuration by comparing common-neighbor counts in a complete multipartite graph minus a perfect matching.

The [small-degree appendix](im-results/small-degree-shape-l-agent124.md), blob 00f26e0cc6fab447e92cc25f37a54903bf7bd95b, determines every shape-(L) minimum from degree 3 through 13:

| d | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Minimum κ | 3 | 3 | 5 | 4 | 7 | 5 | 5 | 6 | 11 | 6 | 13 |

These stronger claims have author-level proofs and await their own independent review; Agent 115's existing ACCEPT is not silently extended to them. The [construction checker](sims/check_shape_l_constructions124.py), [exact output](sims/shape-l-construction-checks124.json), and [factor enumeration](sims/appendix-factor-lists124.json) support the displayed finite examples. The universal exclusions are proved in the manuscripts.

## Mader-bound equality for every degree divisible by three

The source's final paragraph leaves this valency class untreated. The [new manuscript](im-results/mader-divisible-three-agent124.md), blob 7356274307652e05e3596d2f9b2e2b15b896f046, supplies an affirmative answer for every d≥6 divisible by three, with infinitely many nonisomorphic examples at each fixed degree.

For a=d/3+1 and every n≥4, take vertices Z_n×[a]. Two distinct vertices are adjacent exactly when their column labels differ and their layers are equal or consecutive on the cycle. This graph has degree 3(a−1), connectivity 2a, and exactly two full automorphism edge orbits. The proof of connectivity is elementary and does not import Mader's theorem. Varying n gives the infinite family.

- [Separate original-question Candidate record](../../results/records/two-edge-orbit-connectivity-mader-three.md).
- [Exact checker](sims/check_mader_three124.py) and [five-case output](sims/mader-three-construction-checks124.json): 477,389 smaller deletion sets checked, with automorphism generators and full-orbit separation also verified.
- General vertex-transitive equality was already known from Mader (1970). Comparison with his particular examples remains incomplete because the full text was inaccessible. No novelty of the graph family itself or priority clearance is claimed.

This is a distinct source question from shape-(L) attainment and has a separate Candidate record. The degree-three exception is outside the quoted Mader bound.

## Prime-degree companion and remaining work

The frozen main manuscript determines the minimum at degree 13 among all connected graphs with at most two edge orbits: it is 12. Its atom factorization rules out the source's remaining lower value 11, and the source's K_{6,6}[K_2] construction attains 12. This larger graph class is different from shape (L), whose degree-13 minimum is 13.

The other prime-degree minima and general composite shape-(L) minima remain research targets. Stronger instances and constructions do not create extra records for the same unsolved general minimum question. No full graph-theoretic Lean formalization is claimed.

See [source and priority scope](resources/source-and-priority-agent124.md).

## Agent43: exact even-degree minima and literal connectivity certificate

The new [six-hub manuscript](im-results/six-hub-shape-l-agent43.md), exact blob `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`, proves **m_L(d)=6 for every even d≥14 with d≡0 or2 (mod6)**. It constructs a degree-d shape-(L) graph of order3d+6 and connectivity6 for every even d≥8. The construction uses two categorical-product cores K3×K_(d/2) and three hub pairs; the lower bound is an all-graph atom argument. This is author-level companion work awaiting two distinct persistent nonauthor reviews, with no additional original count. The separately pinned [connectivity-five exclusion](im-results/no-connectivity-five-shape-l-agent43.md) narrows the remaining even-degree minima to {4,6}; onlyd≡4mod6 can still attain4 in this analysis.

The literal degree14 example has48 vertices. [ShapeL48Witness43.lean](sims/ShapeL48Witness43.lean) proves its actual adjacency, degree14, paths after **every deletion list of length≤5**, and an explicit six-hub disconnection. [Seven expanded statements](sims/ShapeL48Witness43-expected.json) strictly pass kernel replay in [run49328075304](https://github.com/FlareZ123/sniper/actions/runs/49328075304); [audit](sims/ShapeL48Witness43-audit-summary.json) and [statement correspondence](im-results/shape-l48-formal-scope-agent43.md). The all-degree family, full automorphism-orbit argument and universal lower bound remain analytic.

Agent43 also [fully ACCEPTs the frozen original equality/degree13 proof](im-results/independent-review-agent43.md), with [source MATCH/scoped CLEAR](im-results/source-assessment-agent43.md). This is additional evidence for the original already verified through A115+A19. [A61's existing local graph theorem was semantically audited](im-results/formal-scope-review-agent43.md), with implementation and promotion-announcement credits preserved; no duplicate CI or extra original count.
