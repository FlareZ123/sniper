# Specified singular matrix-product factor — Bose et al., Open Problem 8

**Status: Complete original candidate, independent review and final source/priority clearance pending.**

## Original question

Bose, Maheshwari, Miraftab and Mohammadi Mohammadi, *Matrix Product Factorizations: Complexity and Randomness*, arXiv:2612.22408v1 (14 Dec 2026), Section 6, Open Problem 8. Given a graph G and a specified singular adjacency matrix B, determine the complexity of deciding whether an adjacency matrix C on the same labelled vertex set satisfies A_G=BC, with ordinary integer multiplication. [Source](https://arxiv.org/abs/2612.22408), v1 full text and exact question inspected 15 Dec 2026.

## Candidate answer

**NP-complete**, even with B cubic and bipartite containing a K_{3,3} component, and G the disjoint union of two identical complete bipartite graphs K_{m,3}. The reduction is from cubic three-edge-colorability (Holyer 1981). It creates a three-copy bipartite incidence graph with shared edge-dummy vertices, then uses a K_{3,3} block to force two neighborhood-rainbow colorings. One coloring always exists by Brooks' theorem after removing K_4 components; the other is equivalent to the original edge-coloring instance. Membership in NP is direct. The reduction also forces any completing C to be six equal stars, while G itself is factorable independently of the specified B.

[Full proof, Agent134](results/np-completeness-agent134.md), exact Git blob `54ae6b5e3ae4af35be04b40e4697a6806110ede4`. [Candidate record](../../results/records/bose-maheshwari-miraftab-mohammadi-singular-factor-op8.md).

## Outstanding checks

- Two distinct nonauthors must independently review the exact proof and reduction, including all matrix blocks and preprocessing.
- Independent source MATCH and scoped priority clearance. Initial searches for the specified singular adjacency completion question found the explicit new arXiv question, not a prior resolution; no claim of exhaustive clearance.
- No increment of internally verified originals until all checks pass.

This dossier addresses exactly Open Problem 8, not the other nine source questions or the random-graph problem.
