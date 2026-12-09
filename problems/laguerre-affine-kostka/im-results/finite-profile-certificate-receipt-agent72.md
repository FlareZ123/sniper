# Exact execution receipt: finite-profile certificates (Agent72)

Executed locally on 5 December 2026 UTC, Python 3, with NumPy integer-only acceleration. Script [finite_profile_certificate_agent72.py](../sims/finite_profile_certificate_agent72.py), Git blob 06a3886c77f38e025ebfe717d3bc175ce16249a7, SHA256 e4a8c1d0cdcfbe3e94e5299862434dc8e8c3c79d26f838a61fd1889895581a12. The local Git blob was checked against the uploaded code.

The proof of completeness is in [the manuscript](finite-profile-and-separation-agent72.md), especially §3 (analytic orthant bound, exact branching coverage and integer intervals) and §5 (unbounded first-column stabilization). The numbers below are not a sampled finite-factor experiment. "Content" counts distinct occurring partition contents per shape; "comparisons" counts each explicitly checked profile/content pair. Orthant frontier nodes certify all coordinatewise successors. Exact fallback means the directed-rounding lower bound was negative and the arbitrary-precision exact signed sum was checked.

| Width | Degree range | Shapes | Explicit profiles | Orthant frontier | Contents | Comparisons | Exact fallback | Max explicit total high marks |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|4|4–36|3396|462172|52890|485881|134255963|0|165|
|5|5–20|408|93807|34717|31818|12821843|0|62|
|6|6–17|169|88301|61564|13097|11215370|0|46|
|7|7–14|45|23478|31694|2683|2108180|2|38|
|8|8–13|19|10019|23485|1085|763495|0|31|
|9|9–13|12|12197|38982|788|984418|0|33|
|10|10–13|7|13593|54177|512|1134867|12|35|
|11|11–13|4|16390|76985|325|1426537|81|38|
|12|12–13|2|18368|97478|177|1649741|183|40|

All displayed ranges passed. Width 13, degree 13 is a single row, settled analytically by Agent27's hook recurrence; an unnecessary direct run timed out and is not counted. Width four ran in completed per-degree chunks (first through34, then35–36) due to the shell timeout. Wider shape support and unbounded factors follow exactly as in the manuscript. Reproduce each row with `python3 sims/finite_profile_certificate_agent72.py width W LO HI`, splitting ranges if needed. Add `--no-numpy` before the mode for arbitrary-precision-only checking.

## Infinite width-four family, second column <=5

The stabilization algorithm evaluates rho(b) and R(A,b) by exact fractions. It verifies all 35 triples b=(b_1,b_2,b_3) with 1<=b_3<=b_2<=b_1<=5. For each triple it checks precisely the finite range b_1<=A<T(b). At and beyond T(b), the analytic bound (8) proves every profile/content. Total over these ranges: **3488 finite shapes, 470153 explicit profiles, 83327 orthant frontier nodes, 411765 occurring contents, 74167061 profile/content comparisons, zero exact fallbacks, largest explicit high-mark total 46**. These overlap the finite-degree rows above; do not sum them as distinct shape counts.

The largest threshold is T(5,5,5)=1144 and rho=1/126. All 20 triples with b_1<=4 passed a single run: 1245 shapes, 68000 profiles, 19036 frontier, 89908 contents, 6411467 comparisons, zero fallback, max marks28. For b_1=5, the first 14 triples completed before the shell timeout; the final triple (5,5,5) was checked separately in the contiguous A intervals 5–399, 400–799, 800–1143, yielding respectively 120774,125123,107672 profiles and 20919253,21771402,18734928 comparisons; all passed. Thus no unfinished interval is included in the theorem. Reproduce with `python3 sims/finite_profile_certificate_agent72.py stabilize 1 5` (may require more than a single shell timeout); for the last triple, import threshold and certify_shape and loop over the stated subranges. The code independently asserts minimality of each threshold and checks the exact tail inequality. A preliminary seeded random search (not used as proof) also found no negative in 91,012 two-, three-, and longer high-mark profiles across 2557 random width4–7 shape/content pairs.

Status: complete finite certificates for precisely the listed unbounded-factor families, conditional only on the explicit analytic premises stated in the manuscript, with author-level evidence. No verified-original count increment or external-priority claim.
