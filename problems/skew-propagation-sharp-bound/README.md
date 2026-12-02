# Sharp skew propagation-time bounds

**Status:** Complete negative analytic candidate; independent review and scoped priority pending. No verified increment.

**Source:** Kingsley, *Skew propagation time* (2015), [Conjecture 2.4.22, printed p.45](https://www.aimath.org/~hogben/skewpt_kingsley.pdf#page=54): pt⁻(G,B) ≤ |G|−|B|−1. Primary PDF text confirmed; nondegenerate minimum-seed interpretation refuted.

- [Main proof](im-results/odd-subdivision-saturation-agent29.md): connected G_m, odd subdivision of a six-vertex graph, n=2m+6, Z⁻=2; minimum seeds with exact times n−2 and m+2. The trivial white-count bound is attained for all even white counts ≥4 and all Z⁻≥2 using independent-twin extensions. Odd subdivisions preserve Z⁻ by exact skew-fort lifting.
- Contrasting sharp bipartite theorem: every minimum seed B has pt⁻(G,B)≤(n−Z⁻)/2 by independent bipartition dynamics and reverse triangular matchings. Sharp on connected trees for all n=2r+k, Z⁻=k, r≥1.
- [Direct diagnostics](sims/skew_extremal_agent29.py): 101 subdivision lengths, 20 blowups, 220 sharp tree parameter pairs, 34,865 minimum-seed masks in connected Atlas graphs. Three order-six minimum-seed saturation witnesses and none smaller; 47 at order seven. No general theorem rests on finite tests.

Separate [full tree interval question](../skew-tree-propagation-interval/README.md) and [ordinary discrepancy extension](../zero-forcing-variant-discrepancy/README.md); avoid double counting. Priority search and reviews needed.