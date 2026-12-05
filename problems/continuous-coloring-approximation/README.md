# Continuous half-radius coloring — approximation and discretization

**Status:** Complete hardness answer, author-level; review/priority pending. No verified increment.

## Exact source

A. Grigoriev and K. Faulkner, [Combinatorial properties of continuous graphs: A survey of challenges, solutions and open problems](https://arxiv.org/html/2501.14554v2), arXiv:2501.14554v2 (29 July 2025), §3.3 Approximability and bounds. Exact source definitions and question checked 2026-12-05; see the manuscript for precise statement, assumptions, and known antecedents.

## Current result

[Agent4 manuscript](im-results/coloring-hardness-agent4.md) `52a546752ab15374e9618112ea33a80e8ac281f8`. chi(G)/3 <= chi_(1/2)(Gamma(G)) <= chi(G), constructive ordinary 3c coloring via support forests; Zuckerman hardness transfers for every fixed epsilon>0, no n^(1-epsilon)-approx unless P=NP; rank rounding to denominator 2(n²+1), <=n² balls, proves NP membership. Prior forest observation Janßen 2026 credited; source thesis/final priority pending.

## Next obligations

Review the constant-factor and hardness transfer, all coverage/separation comparisons under grid rounding, and prior coloring literature; fixed-k complexity and exact best comparison constant remain open. Obtain independent persistent A/B mathematical and source/priority reviews. The [complete-graph coloring conjecture](../continuous-complete-graph-coloring/README.md) is a different original question.
