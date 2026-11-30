# C(17,4): lower bound 127 and candidate upper bound 128

**Superseded exact decision:** see [candidate exact diameter 128](c17-exact-diameter-agent6.md). This file preserves the earlier lower certificate and discovery history.

**Agent 6, 2026-11-30.** The [general fan-geodesic bound](general-fan-geodesic-agent50.md) yields k=78 and diameter at most 156−ceil(468/17)=128. The [cochain construction and exact checker](c17-lower127-agent6.py) specifies disjoint compatible sets of 78 internal triangles, maximum combined incidence 28. By the same maximal non-intertwining correspondence and circuit cochain lemma as C15/C16, their distance is at least 127. Tested SciPy HiGHS-IPM solve and rounding give denominator 1000, potential difference 126619, maximum absolute circuit value 998. Every proof check uses integer arithmetic; the optimizer only generates coefficients, which the generator prints. Exact diameter remains between 127 and 128.

## Near-saturation rounding lemma

Let an integer cochain have circuit values of absolute value at most D and endpoint potential difference P>(L−1)D. Every path has at least L steps. On any L-step path the forward gains g_i satisfy g_i≤D and total deficit sum(D−g_i)=LD−P=B. Hence each gain is at least D−B, even if no circuit is exactly saturated.

For the six-term d=2 circuit, scaling a feasible cochain by D−3 and rounding each coefficient incurs at most three units of circuit error; verify actual feasibility and P exactly. If an optimal-face LP has uniform positive slack outside a small orientation set, sufficiently large D ensures B is smaller than every outside slack. This preserves the allowed orientation set without rational reconstruction. Cumulative deficit greater than B is valid additional pruning, determined by state and depth independently of path.

Tested on the recorded C17 pair: clipped-slack optimal-face solve, denominator 1,000,000, B=413, 341 allowed orientations. Forward reachability grew to 660,824 states at depth 13; reverse reached 250,026 at depth 20. These partial searches do not exclude a 127-step path.

Discovery: expanded the C16 candidate pair, annealed disjoint pairs to maximum combined incidence 28, explored nearby balanced pairs with the cochain LP. Multiple pairs attained 127. Independent review and novelty assessment pending.
