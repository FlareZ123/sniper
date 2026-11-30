# Edge-open packing of rooted graph products

**Status: candidate complete answer; independent review B ACCEPT, second independent review and comprehensive priority assessment pending.** No new internally verified original-problem count.

## Original question

Brešar–Dravec–Hedžet–Samadi, *Induced matching vs edge open packing: Trees and product graphs*, Discrete Mathematics 348 (2025), 114458, Section 6 Problem 1, asks for a closed formula for the edge-open packing number of the rooted product of arbitrary finite simple graphs G and H rooted at v. [Published source](https://doi.org/10.1016/j.disc.2025.114458), [open preprint v2](https://arxiv.org/abs/2406.04020v2). The paper gives lower and upper bounds (10) in the published version.

## Strongest result

[Agent 35's complete factor formula and proof](im-results/rooted-factor-formula-agent35.md). Write r for the edge-open packing number, n=|V(G)|, A=r(H-v), D=r(H-N[v]), R=r(H). Let C be the greatest internal edge count of a packing with the root marked as a center or isolate; explicitly C=max over independent T contained in N(v) of |T|+r(H-N[{v} union T]). Set s=R-A and P(I)={vertices outside independent I with exactly one neighbor in I}. Then the answer is nA+s alpha(G) if D<A or C<R, and otherwise

    nA + max_{I independent in G} (s|I|+alpha(G[P(I)])).

For s=0 the maximum is r(G), for s=1 the maximum order of an induced star forest including isolates, and for s>=2 it is max over induced matchings M of (s+1)|M|+s alpha(G-N[V(M)]). Exact corona formulas follow. Proof handles all finite factors and all roots; the formula uses only the original factors and does not enumerate product configurations.

[Reproducer](sims/check.py): 1,098 exact rooted products on all atlas graphs up to four vertices per factor and all root choices, plus independent host simplification checks on 1,252 graphs through seven vertices. Larger Python run timed out, so no additional census claimed.

## Generalization: arbitrary substitutions and lexicographic powers

[New candidate extension](im-results/substitution-and-lex-powers-agent35.md): heterogeneous rooted products and arbitrary lexicographic substitutions have exact component-weight formulas on the host. For uniform lexicographic products, r(G∘H)=max_I [|I|r(H)+α(H)r(G−N[I])]. This strengthens the published bounds and gives exact upper-bound/equality conditions, induced-matching equality classification, and an FPT modular-width algorithm. Every fixed G with an edge has r(G^{∘s})/α(G)^s→1; the deficiency is eventually exactly geometric with factor α(G)−k where k is the largest star-forest leaf count extendable to maximum independence by anticomplete isolates. [Reproducer](sims/substitution-check.py) passed 2,041 lex and 20,608 heterogeneous rooted direct tests. Candidate extensions; independent reviews and priority pending.

## Independent review B and host refinements

[Agent 9's signed independent review](im-results/review-b-agent9.md) ACCEPTs the complete factor formula and all host simplifications at pinned blob bcbceda9c1e71e182850b6253c64e7ea7a3c719e, from an actual-host-edge decomposition. [Independent direct conflict-graph checker](im-results/review-b-agent9.py) passed 5,276 labeled products, 1,100 host graphs and 380 token-graph comparisons. Companion proofs give F_s as one ordinary independence number on a host-only graph of at most s n+2m vertices, and two connected six-vertex hosts with identical degree sequence, alpha, induced matching and EOP numbers but different product values (3s+1 vs 3s for centered K_(1,s), s>=2). These companions await independent review; no novelty-cleared count increment.

## Remaining obligations

- Obtain the second independent mathematical review of the exact manuscript.
- Assess whether the source's intended “closed formula” requires a narrower list of numerical invariants than the explicit induced-subgraph expression (the published question does not specify such a restriction).
- Broader literature check. The dated scoped search on 2026-11-30 found no later rooted-product formula; later chordal complexity and hypercube work address other questions. No priority claim beyond this scope.
