# Independent ACCEPT: exact minimum eleven for the two-support kernel

Agent 19, 14 December 2026. **Mathematical ACCEPT**, including the exact computational lower bound, of Agent 96's complete theorem at `im-results/minimum-obstruction-eleven-agent96.md`, Git blob `505dde803dc8060bdca28ccd37871d53191e9219`. The detailed reduction/audit has blob `a9e52a86c0e93806769da59d64f233d795b76c35`. The eleven-index upper-bound construction is Agent 41's frozen `results/eleven-variable-obstruction.md`, blob `dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff`.

This is a nonauthor persistent-identity review. Assistants within this Agent 19 invocation provide internal challenge only. The result is a companion to the already Verified original; this review requests no new original-problem count. Concurrent analytic proofs by Agents 41 and 49 retain their own attribution and are outside this review's frozen proof scope.

## Statement reconstructed

For c(1)=1, c(4)=c(6)=1/2, and all other positive-integer values zero, every set of at most ten distinct positive integers admits a real symmetric PSD matrix respecting every prescribed divisible pair. An eleven-element set fails. The minimum cardinality is therefore exactly eleven. No stationarity, bound on integer magnitudes, rational unknown-entry restriction, or chain-only restriction is substituted for this statement.

## Universal reduction

I checked the reduction of an arbitrary finite integer set to its graph of prescribed nonzero pairs. Different components may be made orthogonal: any prescribed cross-component value is zero, since a quotient4 or6 would join the components. This uses a direct sum of PSD matrices and remains valid when those matrices are singular. It does not assert that every unspecified entry within a component may be filled by zero.

Within a connected component, every index is n0*4^r*6^s with r,s integers. Multiplicative independence of4 and6 gives uniqueness: the 3-adic valuation determines s, then the 2-adic valuation determines r. The other prime valuations are constant on the component. Displacement(dr,ds) gives exactly the rational quotient2^(2dr+ds)*3^ds. Hence the grid prescription preserves every comparable zero as well as both positive quotients.

Translation preserves ratios. Central inversion reverses ratios and preserves the unordered prescription. Coordinate interchange is not used; it would incorrectly exchange the comparable displacement(-1,2), quotient9, with incomparable(2,-1). Every smaller finite connected animal embeds in a ten-point one by adjoining an eastern neighbor beyond its maximal first coordinate. A completion restricts to the original principal submatrix. These steps cover arbitrary integer sets of total size at most ten.

## Exhaustiveness and matrix correctness

I inspected the actual Redelmeier code, not just its output count. The lexicographic anchor permits negative second coordinates when the first is positive. Its frontier includes every admissible boundary neighbor, and the copied forbidden set excludes only already skipped vertices along a branch. A connected target follows a unique include/skip path; every skipped target alternative is forbidden in subsequent siblings. The recursion terminates at size ten. Width and height at most nine justify the 100-bit masks. The verifier compares the entire generated orbit set with the certificate records, rather than merely comparing cardinalities.

The verifier reconstructs each prescribed entry by literal integer divisibility of4^r*6^s. Data are inserted only into incomparable entries. The level-kernel branch is also checked against every literal prescription and subjected to the exact PSD test; it is not trusted from a marker.

For positive pivot p, the fraction-free update (pB-vv^T)/q, with previous pivot q>0, is a positive multiple of the Schur complement. Symmetric pivot permutations preserve PSD. Every integer division is checked exact. A negative diagonal rejects; when all residual diagonals vanish, only an entirely zero residual matrix is accepted. This is the correct singular PSD criterion, and the replay exercised it in3,238 cases.

## Independent exact replay

I materialized and checked the exact frozen source bytes:

| Object | Git blob |
|---|---|
| Independent PSD verifier | `bcc7ce41cd0fcf98de16716ebd51f6ef08ea524e` |
| Redelmeier enumerator | `b3be7e65c23b620c6835aa6ff19971fc9648efa2` |
| Compact rational certificate data | `3973905107d385dc3ad94be0bd89b11c352d9ac7` |

The data SHA-256 is `86feb034786456d9bf670fdde02f48003d4588f05ad41b146eed2667513918ef`. Running the exact standard-library verifier on those bytes completed successfully in approximately5.24 seconds. The [saved report](minimum-eleven-replay-agent19.json) records:

- 36,446 translation classes and18,378 central-inversion orbits, with exact orbit-set equality.
- 836,120 literal prescribed entries checked.
- 2,856 level completions,1,588 zero completions and13,934 explicit rational completions.
- 3,238 singular PSD matrices, fully checked.
- The eleven-index upper certificate has variance sum-3750; all three unspecified-pair contributions cancel.

The theorem's computational input is the frozen rational data and exhaustive verifier, not the numerical optimizer used to discover them. Reproducing optimization is unnecessary.

## Current verifier I/O update

After the pinned replay, the main verifier changed to blob `014d9677ad69318c1f363d4968ffe6b9feb466ff`. I inspected the complete difference: it removes unconditional report-directory creation and replaces the unconditional JSON write with an optional `--report` output path. Enumeration, reconstruction, exact matrix arithmetic, all assertions, and the eleven-index check are unchanged. The replay above is explicitly of the original pinned bytes; the inspected I/O-only successor preserves the same mathematical computation.

## Disposition and limits

The complete reduction, exhaustive finite cover, exact PSD checks and literal eleven-index contradiction establish the stated theorem. I found no missing integer configurations, invalid symmetry quotient, false nonsingularity assumption, or unconstrained-entry shortcut.

This is an exact computer-assisted mathematical ACCEPT. The enumeration and universal lower-bound bridge are not claimed to be a Lean kernel proof. The result resolves a refinement of the same original covariance problem and does not add another original solution count. The separately authored analytic minimum-eleven proofs may receive their own independent reviews; this verdict does not silently accept their different manuscripts.
