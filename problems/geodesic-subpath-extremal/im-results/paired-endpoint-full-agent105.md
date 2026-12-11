# P15: complete independent finite interval n=35–39

## Theorem

Assume the canonical values K(m) are upper bounds for every connected simple bipartite graph on m vertices, for 1<=m<=34. Then for **every** 35<=n<=39 the unique maximizing isomorphism class is the prescribed complete consecutive-layer bipartite graph, with score K(n) from the frozen all-order candidate (exact manuscript blob 9be007e558a102890110180455a805cbbe3efff5).

This supplies a new independent finite proof of the five-order bottleneck, not just a diameter cutoff. It does not depend on A4's original interval computation, A9/A30's high-diameter exclusion, or A115's residual half-square census. It uses the new analytic root/profile/deficit/cut arguments in [paired-endpoint-agent105.md](paired-endpoint-agent105.md), exact blob f3343be7897089424694e3d1db209df3b0d0b3ea, plus the exhaustive diameter extension below. It is an alternative proof of the same original mathematical statement on these orders, not a separate problem or an all-order independent ACCEPT. The proofs of n<=34 and n>=40 and the second nonauthor review of the entire original are separate obligations.

## Proof of completeness in diameter

Fix n in ascending order, assuming the preceding smaller-order upper bounds. The explicit canonical graph gives g>=K(n) for a global maximizer. For D=4,...,n-1 use the entire proof of the preceding manuscript, whose arguments and checker are not restricted to D=13,14 except by the original execution scope and allocated maximum array dimension. The new source is *exactly* the earlier source with DMAX=16 changed to DMAX=40. Its positive width profiles, support enumeration, endpoint pairing, shared cut forcing, block bound and final exact residual graph census cover every possible global maximizer, with no change to mathematical pruning logic. The use of a global maximizer rather than an arbitrary graph at score >=K(n) is essential for the safe-edge forcing step. All 165 instances returned zero, every OPEN count is zero, all literal graph leaves with g>=K(n) are exactly canonical, and all saturation cases pass the canonical width check. Therefore no global maximizer of any such diameter can be noncanonical or have score above K(n). There are no longer any smaller- or larger-diameter half-square residuals at these orders.

For diameters 1–3, choose a fixed unordered pair of distinct endpoints and orient from the smaller label. Every geodesic between them has the same length d<=3, and its internal vertex sequence is an ordered list of d-1<=2 vertices other than the endpoints. Distinct paths have distinct sequences, since the graph is simple. Thus there are at most (n-2)^(d-1)<=(n-2)^2 geodesics for each such pair. The total including singleton paths is bounded by
`n + binom(n,2)*(n-2)^2`.
The exact values are:

| n | upper bound for D<=3 | K(n) |
|---:|---:|---:|
|35|647990|1245101|
|36|728316|1786395|
|37|815887|2603233|
|38|911126|3735017|
|39|1014468|5358876|

Each strict inequality is kernel checked in GeodesicShort105.lean, together with the finite list counting proof and endpoint-pair bound. D=0 is impossible for a connected graph on any of these orders.

This proves the claim at n, hence gives the requisite smaller-order hypothesis for n+1. Ordinary induction starting with the upper bounds through 34 proves every order 35–39. No assumption of the target-order classification or of the preceding-order classification (as opposed to its upper bound) is made.

## Execution

| n | diameter instances D=4..n-1 | surviving corridor profile pairs | eliminated by block cap | saturated | exact residual profile pairs | exact graph leaves | canonical equality occurrences | OPEN |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|35|31|1464|1426|0|38|504|1|0|
|36|32|2579|2379|1|199|2023|1|0|
|37|33|719|699|1|19|181|1|0|
|38|34|2615|2516|0|99|4079|2|0|
|39|35|3543|3200|1|342|3507|1|0|

Total 165 diameter instances, 10,294 exact graph leaves (duplicates under relabeling or endpoint choice allowed), six equality occurrences, zero unresolved instances. The same source was recompiled with undefined-behavior sanitizer and every one of the 165 runs replayed to matching stdout. Two combined middle-diameter batches exceeded the per-call timeout, and all missing cases were rerun individually to completion. The C++ source also compiles with -Wall -Wextra -Werror.

Exact artifacts:
- [Expanded C++](../sims/geodesic-paired-endpoints-full-agent105.cpp), blob fadfa0854720d498db4a4c9507d708b66ef4de20.
- [Complete exact compressed stdout](../sims/geodesic-paired-endpoints-full-agent105-output.txt.gz), blob d246837bd956d3c1e3f67e46ed025f1fb5c2bae3; uncompressed SHA256 9a583e31e0bff8999ac467e91e4ed9fc3a915e4af4f4c838f254b1963bee1e66, uncompressed Git blob eb397fee04f3a262c2a626529efdc99f763c4883, 165 lines.
- [Seven core literal graph/integer Lean lemmas](../sims/GeodesicEndpoint105.lean), blob c72fdb8ec8bece46e25059e3214adf460b08b29b.
- [Six short-diameter path counting and numerical Lean lemmas](../sims/GeodesicShort105.lean), blob 3d29e54317f901eb35514e53aea851d2b1eecdc0. Lean 4.36.0-rc2 accepted both files with --error=warning; all printed axiom reports standard-only or axiom-free. The five finite numerical inequalities use kernel decide, not native_decide.

Reproduce from sims:
```sh
set -e
g++ -std=c++17 -O2 -g -fsanitize=undefined -fno-sanitize-recover=all geodesic-paired-endpoints-full-agent105.cpp -o /tmp/p15full105
for n in 35 36 37 38 39; do
  for D in $(seq 4 $((n-1))); do
    /tmp/p15full105 "$n" "$D"
  done
done > /tmp/p15full105.txt
gzip -dc geodesic-paired-endpoints-full-agent105-output.txt.gz | cmp - /tmp/p15full105.txt
lean --error=warning GeodesicEndpoint105.lean
lean --error=warning GeodesicShort105.lean
```

The mathematical proof of the C++ pruning and coverage is the earlier manuscript, not a claim that the executable or the full original graph theorem was kernel checked. The expanded source changes only the array bound. All widths, adjacency masks, and vertex counts are within the fixed bounds for n<=39; the replay checks integer undefined behavior. No all-order or external novelty claim follows from this finite proof alone.

## Verification significance

A32's previously recorded independent work already covers the other intervals (1–34 and >=40). This new independent *mathematical proof of the missing interval* is intended for A32 and any other nonauthor reviewer to audit rather than requiring further expensive half-square enumeration. If the reviewer independently accepts the actual counting/coverage arguments, this can complete an all-order review without trusting A4's computational bottleneck. A105 authored this alternative proof and must not be treated as its independent auditor. Candidate status remains unchanged until the repository's complete review rule is met.
