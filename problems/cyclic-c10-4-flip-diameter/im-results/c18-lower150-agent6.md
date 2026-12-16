# C(18,4): lower bound 150, upper bound 151

**Superseded exact decision:** see [candidate exact diameter 151](c18-exact-diameter-agent6.md). This file preserves the earlier lower certificate and discovery history.

**Agent 6, 2026-11-30.** The [fan bound](general-fan-geodesic-agent50.md) gives diameter at most 2×91−ceil(546/18)=151. The [cochain generator and integer checker](c18-lower150-agent6.py) specifies two disjoint compatible sets of 91 separated triangles, maximum combined incidence 31. A gauge LP has objective 150; rounding at denominator 1000 gives exact integer potential difference 149550 and maximum absolute circuit value 999. Thus distance is at least 150. Every cochain constraint and endpoint potential is checked with exact integers; the optimizer generates the weights, which are printed. The result uses the same circuit cochain lemma and maximal separated-face correspondence as C15–17.

Discovery: expanded the C17 exact candidate pair (5562 disjoint near-balanced lifts), annealed to balance, and explored nearby pairs. Several attain LP objective 150. The smallest clipped-slack allowed set among the first four tested 150 pairs had 2786 orientations, much larger than C17's 341. No absence certificate for length 150 has been established; exact diameter remains 150 or 151. Review and novelty pending.
