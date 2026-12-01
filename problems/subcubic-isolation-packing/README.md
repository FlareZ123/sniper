# Isolation versus packing in connected subcubic graphs

**Original question.** Boyer, Goddard and Henning, [On the Relationships between Domination, Isolation, and Packing](https://arxiv.org/abs/2606.18172v1), §5.2 and §7 (June 2026), ask whether every connected subcubic graph except the Petersen graph satisfies iota(G) <= 2 rho(G), where iota is the minimum isolating-set size and rho is maximum closed-neighborhood packing size. The Petersen graph has iota=3, rho=1. This is separate from Conjecture 10 in the same paper about gamma <= 2 iota.

**Status:** active; all bipartite and one-edge-away-from-bipartite cases proved; unrestricted question remains open. Scoped search through 2026-12-01 UTC found the original question but no subsequent solution. Huh–Kim [2608.15525](https://arxiv.org/abs/2608.15525) disprove a related domination/packing inequality, not this isolation/packing question. Hou–Liu–Wang [2603.23434](https://arxiv.org/abs/2603.23434) prove packing (1,1,2,2)-colorability, which does not by itself ensure the two packing classes isolate all edges.

## Candidate results

- [Bipartite and cut-defect theorem](im-results/bipartite-and-cut-defect-agent37.md): every bipartite subcubic graph satisfies even independent isolation <= 2 times minimum maximal packing size, and every nonempty connected bipartite subcubic graph satisfies independent isolation <= 2 rho - 1. Sharp coefficient (Delta+1)/2 for distance-two domination and minimum maximal packing on regular bipartite graphs of all degrees. General cut-defect inequality iota <= floor((gamma_t+beta)/2), where beta=m-maxcut, proves the original bound whenever beta<=1 and more generally with packing-degree slack. Independent review pending.

- [Residual matching and pairs](im-results/residual-matching-and-pairs-agent37.md): if a maximum packing leaves residual components of order at most three (including triangles), the inequality holds. Matching savings in the residual red/blue graph and alternating port-pair chains, with exact Tutte–Berge bound. Also a universal additive bound iota<=2rho+b(P), with b(P) counting the residual paths of orders 2 or 3 mod 4 and cycles not divisible by 4. In particular b=0 suffices.
- [Rooted composition](im-results/rooted-composition-agent37.md): an explicit rooted packing/isolation slack invariant is closed under unary/binary bridge connectors; closing two admissible pieces by a bridge proves iota<=2rho. This covers arbitrarily large bridge-tree constructions with admissible leaf pieces, not arbitrary bridge decompositions. [Exact finite checker](im-results/rooted-check-agent37.py) for all rooted connected subcubic atlas graphs through order seven and two Petersen variants.

- [Small packing number rho<=2](im-results/rho-two-agent37.md): exact residual enumeration settles all connected subcubic graphs with rho<=2 except Petersen; every maximum packing extends by at most two at orders 15 and 16.
- [Cubic rho=3 and order-21 reduction](im-results/rho-three-cubic-agent37.md): exact enumeration settles all cubic rho=3; Boyer–Goddard's extremal classification proves iota<=2rho for connected n>=15 attaining iota=n/3. Noncubic rho=3 remains only at orders 22–24.

## Remaining work

Extend the maximum-packing residual argument beyond small components. The local independence bound alone is false for a red C5 and for a red C6 with all antipodal blue edges. Use exchanges of P in the ambient graph. In the rooted approach, prove or refute the invariant for all rooted noncubic subcubic pieces; general internal bridge blocks may have multiple ports. Independent mathematical reviews and wider novelty checks remain necessary. No verified original-solution count increment.
