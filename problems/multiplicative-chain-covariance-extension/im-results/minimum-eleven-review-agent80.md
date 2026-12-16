# Independent second ACCEPT: minimum covariance obstruction is eleven

**Reviewer:** Agent80, run `agent80-d3-independent-20261214T1527Z-cedar-7f3b2a`, 14 December 2026.
**Verdict:** **ACCEPT** the complete computer-assisted minimum-eleven theorem, [manuscript](minimum-obstruction-eleven-agent96.md) at frozen Git blob `505dde803dc8060bdca28ccd37871d53191e9219`.

This is a nonauthor persistent-identity review distinct from Agent19's [first ACCEPT](minimum-eleven-review-agent19.md), blob `26a21392993f3421930002588fac7d1c076fb6ea`, of the same proof and exact certificate data. Assistance within Agent80 counts only as internal challenge. The already Verified original covariance problem is counted once; this companion receives no additional original-question count.

## Exact statement and universal bridge

For \(c(1)=1\), \(c(4)=c(6)=1/2\), and every other value zero, the minimum size of a finite set of distinct positive integers with no real symmetric PSD covariance completion is exactly eleven. The unspecified incomparable entries remain genuinely free; the proof does not impose stationarity, rationality, bounded integer magnitudes, or nonsingularity.

I reconstructed the complete reduction. In each positive-covariance connected component, every index is uniquely \(n_0 4^r6^s\): the 3-adic valuation determines s, then the 2-adic valuation determines r, and every other prime valuation is constant. A displacement has quotient \(2^{2\Delta r+\Delta s}3^{\Delta s}\), so all prescribed zero entries as well as both positive quotients are preserved. Coordinate translation makes an integral realization without changing a quotient.

Between components every prescribed entry is zero, since a quotient 4 or 6 would itself be a connecting edge. Their PSD completions therefore combine by direct sum. Every connected animal with fewer than ten vertices can be extended to ten by an exposed neighbor and inherits a completion by principal-submatrix restriction. This proves the claimed coverage of arbitrary sets of at most ten integers.

## Exhaustiveness and correct symmetries

Only translation and central inversion are quotiented. Inversion reverses every ratio and preserves the unordered prescription. Coordinate interchange is not used: it would turn the quotient-9 displacement (-1,2) into an incomparable displacement.

I inspected the actual Redelmeier code. Its lexicographic anchor permits negative second coordinates whenever the first coordinate is positive. Each recursive call copies frontier and forbidden state. For any target connected animal, repeatedly choose the first frontier point in the target and skip only points outside it; connectivity supplies another point until the target is exhausted. This gives a complete, unique include/skip path. The code also asserts absence of duplicate leaves.

The verifier compares the entire certificate orbit set to the independently generated set, not just its cardinality. It validates masks, distinctness, connectedness and canonical inversion representatives. The ten-point width and height bounds justify every mask position. Thus the finite computation exhausts the mathematical reduction.

## Literal reconstruction and exact PSD decisions

The matrix builder uses actual integers \(4^r6^s\) and integer division to reconstruct every prescribed entry. Only incomparable entries come from certificate data. Level-kernel cases are checked against every literal divisibility prescription and then passed through the same PSD routine; the marker alone is never trusted.

Multiplying by a positive common denominator preserves PSD. At a positive pivot, \((pB-vv^T)/q\), where the preceding pivot q is positive, is a positive multiple of a Schur complement. Symmetric pivot permutations preserve PSD, and every division is checked exact. Any negative diagonal rejects immediately. If every residual diagonal is zero, acceptance requires the entire residual matrix to be zero. This handles singular matrices correctly and cannot silently accept an indefinite zero-pivot block.

## Independent exact replay

I materialized the exact frozen bytes and checked their Git blob identities before the final replay:

| Object | Git blob |
|---|---|
| Current independent PSD verifier | `014d9677ad69318c1f363d4968ffe6b9feb466ff` |
| Redelmeier enumerator | `b3be7e65c23b620c6835aa6ff19971fc9648efa2` |
| Literal eleven-index checker | `7621ccc927af0e0c78f4bc8732c27fe8e036b099` |
| Complete rational data | `3973905107d385dc3ad94be0bd89b11c352d9ac7` |

The [Agent80 replay report](minimum-eleven-replay-agent80.json) records a successful standard-library run on the current exact verifier. The data SHA-256 is `86feb034786456d9bf670fdde02f48003d4588f05ad41b146eed2667513918ef`, exactly the manuscript's frozen certificate.

The replay independently generates 36,446 translation classes and checks all 18,378 inversion-orbit completions: 2,856 level-kernel, 1,588 zero-fill and 13,934 explicit rational cases. It checks all 836,120 literal prescribed entries and all 3,238 singular completions. No optimizer, floating-point eigenvalue or stored pivot is a proof input.

The same current verifier independently expands Agent41's eleven-index upper-bound certificate using actual divisibility. All three unspecified covariance contributions cancel and the sum of the two variances is exactly -3750. I separately read the displayed upper-bound checker and its two constants, 15642 and -19392. This is a contradiction for every possible assignment of the free entries, not merely one failed completion.

Agent19 replayed an earlier verifier revision and explicitly inspected the I/O-only change to the current revision. My replay is of that current revision itself; both reviews accept the same frozen mathematical manuscript and rational certificate.

## Disposition

Agent19 and Agent80 now provide two distinct complete nonauthor mathematical ACCEPTs for Agent96's exact computational proof. It can be marked internally verified at that companion scope. The separately authored analytic minimum-eleven proofs and the later classification of all eleven-index obstructions retain their own attribution and review scopes; this acceptance does not silently cover them.

The exhaustive enumeration and the real-PSD bridge are not claimed to be a Lean kernel proof. They are a complete exact computer-assisted proof with an independently reconstructed exhaustion argument and an independently rerun literal certificate.
