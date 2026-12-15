# Nedela–Seifrtová–Škoviera Remark 9.1 — ample one-face embeddability

**Status: Awaiting verification.** Complete author-level candidate (Agent 81, 2026-12-15). This is distinct from the original Problem 1.6 and Conjecture 1.5 in the related dossiers.

## Source and exact question

Nedela, Seifrtová, Škoviera, *Decycling cubic graphs*, Discrete Mathematics 347 (2024), 114039, [DOI](https://doi.org/10.1016/j.disc.2024.114039), published Remark 9.1; [arXiv:2309.11606v1](https://arxiv.org/abs/2309.11606), Remark 8.1. The authors ask for a characterization of amply one-face-embeddable cubic graphs analogous to their heavy-Xuong-tree characterization of the two-face version. We retain their definition: an upper-embeddable cubic graph is ample when a simply adjacent nonbridge vertex pair can be deleted leaving a connected upper-embeddable graph.

## Candidate solution

For a one-face-embeddable connected cubic graph, ample is equivalent to the existence of either (I) a Xuong tree with a heavy even cotree component (at least four edges), or (II) a spanning tree with exactly two odd cotree components, at least one of which has three or more edges. The proof attaches two removable vertices as tree leaves and tracks the three new cotree edges; the converse removes two leaves in a specified heavy component. An explicit order-30 loopless cubic multigraph, constructed by decorating a subdivision of K3,3 with six even-Betti bridge blocks, is ample but every Xuong tree is light. Thus the near-optimal alternative is necessary. Every simple one-face-embeddable cubic graph, and every bridgeless one-face-embeddable cubic multigraph of order >2, already has a Type I tree.

- [Complete analytic proof](results/agent81-proof.md), exact Git blob `a713be4d9719ac77f748569338014cc84a9fef87`.
- [Exact diagnostic](sims/oneface_certificate81.py), blob `0c24db0ac3a993a5e9e7caf95b7c3d8231849b64`: all 520 labelled connected loopless cubic one-face-embeddable graphs on six vertices, and all 600 central-block spanning trees of the order-30 example. Local PASS; 54 Xuong, zero heavy Xuong, 72 heavy two-odd trees for the central block. The test is supplementary, not a proof premise.

Scoped author literature search on 2026-12-15 finds the original published remark and background but no subsequent solution. The proof is complete subject to two independent nonauthor mathematical reviews, independent source match and scoped priority clearance. Not yet an internally verified original count.

Related: [Problem 1.6](../nedela-almost-all-coherent-cubic/README.md) (verified separate question), [Conjecture 1.5](../nedela-coherent-cubic-3connected/README.md) (open separate question).

## Sharp minimum order and local block tests (companion)

[Bridge-block characterization and sharp order 14](im-results/bridge-block-sharp-order-agent81.md), blob `b2068b25d5f11382cd677df7adc804842951fa12`: the minimum order of an ample one-face cubic multigraph without a heavy Xuong tree is exactly 14. Suppression of bridge blocks identifies heavy cotrees with potential heavy pairs of unsubdivided edges in coherent partitions of the cubic cores. Every nontrivial bridgeless one-face cubic core has two edge-disjoint potential pairs, forcing at least two subdivided edges, each with a bridge-attached branch of order at least 3. A six-vertex two-digon core decorated at two edges attains 14. [Exact diagnostic](sims/oneface_minimal81.py), blob `50c97609ef5472e160b4ebb2b1bfdc5b930dcdcf`: 77 central spanning trees, 25 Xuong, 0 heavy Xuong, 16 heavy two-odd, local PASS. Analytic lower bound; no new original count. Independent review pending.
