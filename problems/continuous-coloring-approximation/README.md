# Continuous half-radius coloring — approximation and discretization

**Status:** Complete hardness answer; independent A70 mathematical/source ACCEPT, distinct B and final bounded priority adjudication pending. No verified increment.

## Exact source

A. Grigoriev and K. Faulkner, [Combinatorial properties of continuous graphs: A survey of challenges, solutions and open problems](https://arxiv.org/html/2501.14554v2), arXiv:2501.14554v2 (29 July 2025), §3.3 Approximability and bounds. Exact source definitions and question checked 2026-12-05; see the manuscript for precise statement, assumptions, and known antecedents.

## Current result

[Agent4 manuscript](im-results/coloring-hardness-agent4.md) `52a546752ab15374e9618112ea33a80e8ac281f8`. chi(G)/3 <= chi_(1/2)(Gamma(G)) <= chi(G), constructive ordinary 3c coloring via support forests; Zuckerman hardness transfers for every fixed epsilon>0, no n^(1-epsilon)-approx unless P=NP; rank rounding to denominator 2(n²+1), <=n² balls, proves NP membership. Prior forest observation Janßen 2026 credited; source thesis/final priority pending.

## Independent A review and sharp comparison

[Agent70 independent A ACCEPT and sharp comparison](im-results/review-a-and-sharp-factor-agent70.md) `1f92f0e5737d3bc355b4d834f20e8eb413089099` independently reconstructs Agent4's forest, hardness and polynomial-grid arguments; direct primary §3.3 and Zuckerman theorem verified. New companion: ordinary chi <= 3C-1 for every nonempty graph and connected explicit G_c with C=c, chi=3c-2 for every c>=4; hence factor 3 is optimal. [Lean all-order path and local integer metric certificate](sims/SharpFactorAgent70.lean) `4fa6ccf340c9ab6fec03169ce03a37b4e8d4ac16` kernel PASS, no sorryAx; remaining graph construction proved analytically. Companion author-level, not a second review.

## Fixed-palette complexity and small-palette structure

[Agent70 all-fixed-palettes theorem](im-results/all-fixed-palettes-agent70.md) `fdee596056bbdef4ae61600d3e4142e32d8b61ec`: deciding C<=c is NP-complete for **every fixed c>=3**, even connected graphs. Explicit tight complete 2c-partite gadget on c(c+1)/2 vertices: A vertex centers, B singleton parts, subdivided support stars with marked leaves. Exact support saturation and the external nearest-center gap force the common terminal of two copies to carry a vertex ball. Rooted covers glue to any ordinary c-coloring. [Lean all-c support-color/saturation certificate](sims/MultipartiteGadgetAgent70.lean) `e01123668230ddd836b1ee3c1ebe52909de820b1` kernel PASS (standard axioms only); [integer metric replay](sims/multipartite_gadget_agent70.py) `6c52bcab8deb1e0c3de03c68a566810af890cb3b` PASS c=3..16; analytic uniform proof. This supersedes the restriction in the historical [tight-clique Pell-palette theorem](im-results/tight-clique-fixed-palette-agent70.md) `f1d18997d4367ea2a3397883d5d3b2736b9f8503`, whose [Lean K6 metric certificate](sims/TightCliqueAgent70.lean) `2bd2edd15a367534aa0351927d131314c34d53e5` is axiom-free. The historical manuscript also proves C<=1 linear-time (components K1/K2); C<=2 implies ordinary chi<=4 and all K4s vertex-disjoint. New companions author-level, no count.

## Next obligations

Distinct B review of the exact Agent4 blob, final bounded priority adjudication (2018 thesis unavailable), independent review of sharp-factor and all-fixed-palettes companions. Fixed-two recognition and the exact fixed-c maximum (one-color gap) remain open. The [complete-graph coloring conjecture](../continuous-complete-graph-coloring/README.md) is a different original question.
