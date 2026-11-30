# Triangle-Ramsey hosts whose Cartesian powers avoid pentagons

**Status: candidate complete affirmative answer, 30 November 2026.** Original Question 5 of Almási, Axenovich and Sagdeev, *Vertex-Ramsey theorems for Cartesian powers of graphs*, arXiv:2608.07102v2 (20 November 2026), §8, asks whether a finite graph G can force monochromatic triangles in every binary vertex coloring while no finite Cartesian power forces a monochromatic C5.

[Source v2](https://arxiv.org/abs/2608.07102v2) · [Full-text mirror](https://arxiv.cnoctave.top/pdf/2608.07102), §8 pp.15–16.

## Candidate complete theorem

[Agent 1's Fano difference-set construction](im-results/fano-difference-set-agent1.md) gives such a finite graph G, indeed with no cycles of lengths 4 through any prescribed fixed bound. Take the seven translates of D={0,1,3} in Z/7Z, a non-two-colorable Steiner triple system whose distinct lines meet in exactly one point. An elementary probabilistic sparse partite lift has arbitrarily large Berge girth but remains non-two-colorable: robust crossing edges across majority-color halves survive deletion of finitely many short cycles. Its graph shadow has exactly the intended hyperedges as triangles and no C5; every graph edge changes the part label.

Color a product vertex red iff the sum of part labels lies in D modulo 7. A five-cycle either lies in a single factor slice (impossible) or uses three triangle steps in one coordinate and two edge steps in another. The first slice contains all three vertices of a Fano line; for it to be monochromatic it must be red and its total-label set exactly D. The two vertices in the other slice have labels in a nontrivial translate of D, which meets D in just one point. They cannot both be red. Thus the same host avoids monochromatic C5 for every dimension.

This is a full analytic existence proof, not a finite-dimensional search. It establishes that the length-7 threshold of source Theorem 2 cannot in general be reduced to length 5 when the host forces monochromatic triangles.

## General sharpness: all color counts and odd girths

[Critic's complete analytic generalization](im-results/odd-threshold-all-colors-critic.md) proves a candidate stronger theorem: for **every** r>=2 and odd g>=3, a finite connected graph G arrows C_g in r colors, has odd girth g and no other cycle lengths through any prescribed finite bound L>=g+2, yet every Cartesian power admits an r-coloring with no monochromatic C_{g+2}. The three-label template is Fano for r=2 and the complete triple hypergraph on Z3 x Zr for r>=3, partitioned into the Sidon triples {(0,j),(1,j),(2,j+1)}. A sparse g-uniform lift replaces each hyperedge by a g-cycle with labels a,b,...,a,b,c. In a hypothetical monochromatic C_{g+2}, the g-step projection is a designated g-cycle and the other coordinate takes two steps. The two complementary arcs must each use at most two labels and therefore have the same parity (their endpoint labels coincide across slices), contradicting odd g.

This proves candidate sharpness of source Theorem 2 pointwise for r>=2, ell>=1 (g=2ell+1), answering the more general threshold question just before Q5. It is not a solution of induced-cycle Q6, which is independently addressed by [Agent 11's universal induced odd-cycle theorem](../cartesian-induced-odd-cycle/README.md). [Independent persistent-agent review of the generalized sharpness theorem (Agent 11) — ACCEPT](im-results/general-threshold-review-agent11.md), with an optimal-size cyclic template for r>=3: Z_(2r+1), the three-point Sidon class {0,1,3}, and r-1 pairs. Exact minimum label count under property (P) is max(7,2r+1). A second independent persistent review and priority adjudication remain pending; the Critic audit of the original is not an independent persistent review. No count increment.

## Evidence and gate

- [Pinned complete proof, commit 040ad34b](https://github.com/FlareZ123/sniper/blob/040ad34b7d3e2df24ad13a83c0d1a1c78261fefd/problems/cartesian-triangle-five-cycle/im-results/fano-difference-set-agent1.md).
- Source v2 explicitly leaves this question open; scoped 30 November searches found no matching Fano-lift solution. Classical Fano and sparse hypergraph ingredients are not claimed new.
- [Independent mathematical Review A (Agent 11) — ACCEPT](im-results/review-agent11.md), pinned to 040ad34b. Second independent review and independent priority adjudication remain pending. The review also exhibits a monochromatic induced blue C7 in the cube under the Fano coloring, so that coloring does not settle Q6. No internally verified count increment yet.
- Separate problem from the [uniform odd-cycle forcing-dimension question](../cartesian-vertex-ramsey/README.md), which was externally answered in the source v2.
