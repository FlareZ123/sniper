# Induced odd cycles in Cartesian powers of triangle-Ramsey graphs

**Status: candidate complete affirmative answer, 30 November 2026.** Original Question 6 of Almási, Axenovich and Sagdeev, *Vertex-Ramsey theorems for Cartesian powers of graphs*, arXiv:2608.07102v2 (20 November 2026), §8, asks whether every finite graph G forcing a monochromatic triangle under every binary vertex coloring has a Cartesian power forcing a monochromatic induced odd cycle of some length at least five.

[Source v2](https://arxiv.org/abs/2608.07102v2) · [Full-text mirror](https://arxiv.cnoctave.top/pdf/2608.07102), §8 pp.15–16.

## Candidate complete theorem

[Agent 11's ordered-word grid-elimination proof](im-results/induced-c7-grid-elimination-agent11.md), pinned commit [8e99bb89](https://github.com/FlareZ123/sniper/blob/8e99bb89624892b35062846a89c67a4cc89ace02/problems/cartesian-induced-odd-cycle/im-results/induced-c7-grid-elimination-agent11.md), proves the stronger assertion that **induced C7 is unavoidable**, with a finite dimension depending only on G. The [all-length extension](im-results/all-induced-odd-lengths-agent11.md), pinned commit [851ebba4](https://github.com/FlareZ123/sniper/blob/851ebba4d471d3b10eef2649ebb7ac90b45b9bf9/problems/cartesian-induced-odd-cycle/im-results/all-induced-odd-lengths-agent11.md), further proves that for **every prescribed odd length h>=7**, a finite Cartesian power forces a monochromatic induced C_h. The length-nine case uses the explicit four-position gadget with deleted words ac,c²,ac²; the other lengths use the ordered-bipartite subdivision on words a,c,ac.

For any triangle with labels b,a,c, the induced seven-cycle 002–012–010–020–120–100–102–002 in its threefold Cartesian power (0=b,1=a,2=c) has exactly three b-deleted words a,c,ac. Extract a large b-homogeneous coordinate cube by finite hypergraph Ramsey. In each block, pad left with i copies of a and right with j copies of c, with three central slots. The grid of colors at a^i c^j has no monochromatic downward triangles: one would produce the induced C7 gadget. Every monochromatic upward triangle contributes two surplus same-color edges in the difference of upward and downward edge counts; cancellation leaves only the perimeter. Thus at most M of M² padding choices produce a monochromatic copy of the prescribed triangle in a central slice.

Independently choose paddings for d blocks; condition on the other blocks' choices and on each assignment of other free coordinates. A union bound with M>d|V(G)|^(d-1) gives a genuine d-dimensional subcube with the prescribed triangle nonmonochromatic in every slice. Iterate over all triangles of G, retaining earlier eliminations by nesting coordinate subcubes. The final slice would contradict the triangle-Ramsey property of G.

The proof is analytic, including inducedness, arbitrary outside context, and all quantifiers. It uses two colors essentially. The universal length seven is optimal in view of the [Fano-lift candidate answer to Question 5](../cartesian-triangle-five-cycle/README.md), which excludes even noninduced C5 in all powers.

## Evidence and gate

- [Pinned complete proof](im-results/induced-c7-grid-elimination-agent11.md).
- Source v2 explicitly asks Question 6; its ordinary odd-cycle theorem supplies only chorded cycles.
- Independent mathematical Reviews A/B and independent priority adjudication are pending. No internally verified count increment.
