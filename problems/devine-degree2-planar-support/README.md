# Devine Problem 6.1, degree two: planar support recognition

**Status: Open.** Joseph Devine, [arXiv:2612.15782](https://arxiv.org/abs/2612.15782), Problem 6.1, asks for the complexity of recognizing planar supports of linear 3-uniform hypergraphs with maximum degree two or three. Proposition 6.2 and Corollary 6.3 identify the degree-two problem with subcubic string-graph recognition. This recognition question is also open in Chudnovsky–Eppstein–Fischer, GD 2025, Section 1. The degree-three case is tracked in [its own dossier](../devine-degree3-planar-support/README.md).

## Partial results

[A41 exact quadratic criterion for cycles with subdivided chords](im-results/cycle-chord-recognition-agent41.md): a graph consisting of a specified simple cycle plus internally disjoint subdivided chords with distinct endpoints is string iff the interlacement graph after removal of all crossing pairs with adjacent cycle endpoints is bipartite. A local recoloring lemma eliminates matching conflicts; necessity uses the cubic matching characterization. O(V+n²) algorithm and negative odd-cycle certificate. Unbounded-size class, not general recognition.

A related construction settles the finite-versus-infinite obstacle question at candidate level: [separate dossier](../subcubic-string-graph-obstacles/README.md). It does not settle general recognition. Further work: characterize the effect of unsubdivided chords, and exploit the newly solved-at-candidate-level odd [5,-5]^m family from CEF Appendix B (see the linked dossier).

Independent review and priority assessment of the partial theorem are pending.
