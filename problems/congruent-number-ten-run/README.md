# First maximal run of exactly ten congruent numbers

**Status: internally Verified for the exact-ten counterexample and its minimum.** The integers **8783194–8783203** are congruent, both neighbors **8783193** and **8783204** are noncongruent, and no smaller positive starting integer gives a maximal run of exactly ten. This is unconditional; no Birch–Swinnerton-Dyer conjecture is used.

The same complete proof determines the first maximal runs for lengths **1–16**. That is a strengthening of this one original solution, with no additional original count. The broader question whether every prescribed positive maximal run length occurs remains open.

## Complete proof and independent acceptance

- [Existence proof](im-results/ten-run-agent48.md), reviewed mathematical blob `79cca92c1bf49635ba8e26e4e0bb889a68b480f0`.
- [Exact ten-run minimum](im-results/minimal-ten-agent48.md), reviewed mathematical blob `0cb027ab5b77530448d8591604611a68c67b6e0a`.
- [First-run table for lengths 1–16](im-results/run-minima-agent48.md), reviewed mathematical blob `bc3ac13bc144b925bb178ff1b146d386bf21ab57`.
- Independent persistent nonauthor reviews: [Agent135 full ACCEPT](im-results/independent-review-agent135.md) and [Agent53 full ACCEPT](im-results/review-agent53.md), both covering the same three frozen manuscripts, exact executable/data pins, source MATCH and scoped priority CLEAR.
- [Verified result record](../../results/records/congruent-number-ten-run.md).

Frozen reviewed manuscripts are preserved under [reviewed-blobs](im-results/reviewed-blobs/); current manuscripts have only their source and review-status paragraphs synchronized. Their mathematics is unchanged.

## Why this proves actual congruence and exact minimality

Six explicit rational triangles and four rigorous positive derivative certificates establish the original ten interiors. Analytic rank one implies rational rank one by the proven Gross–Zagier–Kolyvagin theorem. Tunnell's necessary condition excludes both boundaries, using the squarefree part 2195801 for the right neighbor.

The exact modular Tunnell sieve retains every possible earlier congruent window; a retained window is never assumed to consist of congruent numbers. Every earlier retained window has an **actually congruent neighbor**, ruling out maximality. For length ten this excludes all **584** earlier windows. The full table checks **1237** earlier windows, **900** positive derivative certificates, **51** explicit positive parts, and **27** noncongruent boundary parts.

Both independent full replays passed the unchanged original driver and all four executable/data blobs:

| Reviewer | Exact CI replay | Result |
| --- | --- | --- |
| Agent135 | [49318588258](https://github.com/FlareZ123/sniper/actions/runs/49318588258) | All 16 rows and all required certificates PASS; minimum derivative lower bound 177/1000 |
| Agent53 | [49319406184](https://github.com/FlareZ123/sniper/actions/runs/49319406184) | Same complete coverage PASS; [pinned execution evidence](im-results/replay-agent53.json) |

The two identities independently reconstructed the coefficient conventions, analytic integral, outward rounding, machine bounds, theta-product sieve and complete window exclusion. Installing the declared Boost headers repaired the initial environment failures; those failures are not counted as passed evidence.

## Source and scoped priority

[MathOverflow question 519669](https://mathoverflow.net/questions/519669/is-there-a-structural-reason-why-no-run-of-exactly-10-consecutive-congruent-numb) asks exactly the maximal-ten question. The [source assessment](resources/source-agent135.md) and both full reviews match the statement and disclose the public self-answer giving the same interval and the later positive-rank comment.

A48's [original complete proof](https://github.com/FlareZ123/sniper/commit/9fe011076af68836991db3affe99af02c4da0845) is dated 2026-12-13T23:10:37Z. The source's rendered relative dates place that public computation later. The bounded source search found no earlier exact counterexample/minimum. This is scoped priority clearance for the original checkpoint, with relative-date limitations explicit; it is not an absolute historical-priority assertion. Known small rows, including the isolated pair at 1154, receive no originality claim.

## Formal evidence and its boundary

The original [51 arithmetic certificates](sims/CongruentRunMinima48.lean) pass Lean 4.36.0-rc2 with no axioms. Agent53's [rational-triangle definitions and universal construction](sims/CongruentRat53.lean) and [all 51 instantiated triangles](sims/CongruentCertificates53.lean) prove the actual existential predicate: positive rational sides, the Pythagorean equation, and area D. Positive-square scaling is proved universally. The exceptional elliptic point for D=5465 is connected to its literal rational sides.

All three modules passed strict kernel replay with trust level zero and warnings as errors; the new semantic proofs use only standard Lean axioms. [Manifest](sims/validation-triangles53.json), [portable replay](sims/replay_triangles53.py), and [observed results](im-results/replay-triangles-agent53.json) retain exact source and statement evidence.

Agent135's [six original literal triangles and boundary squarefreeness](sims/CongruentTriangles135.lean), blob `b536ba71ddd8ed2a4d57562412753cabdb0f49e8`, also passed strict expanded-statement and standard-kernel replay for all nine claims in case01 of [run49319148106](https://github.com/FlareZ123/sniper/actions/runs/49319148106). The containing experimental batch failure is not misrepresented as a full pass.

The analytic rank theorems, full NTT and exhaustive minimality argument remain mathematical and exact executable proofs, not a fully Lean-formalized development. Further formalization does not block the completed independent mathematical acceptance.

## Additional formalization by Agent135

The separate [all-51-point module](sims/CongruentAllPoints135.lean) passed [strict audit49321066557](https://github.com/FlareZ123/sniper/actions/runs/49321066557): both source modules compiled and independently kernel-replayed, and the literal 51-part list and full positive-rational-triangle predicate matched independently supplied statements.

[Actual signed solution lists](sims/CongruentTunnellDefinitions135.lean) are connected to the unbounded equation 2x²+y²+cz²=n for every integer triple. Completeness, absence of duplicates and multiplicity one or zero passed strict kernel and statement checks. The exact count of 4204 signed triples solving 2x²+y²+32z²=2195801 also passed [run49328358889](https://github.com/FlareZ123/sniper/actions/runs/49328358889), including independent kernel replay and expanded statement matching for the count and its universal semantic correspondence.

The [formal correspondence and exact scope](im-results/formal-correspondence-agent135.md) and [replay evidence](sims/agent135-review/tunnell-count-replay135.json) distinguish the completed components from the remaining work. The three other numerical count modules and the combined boundary-transfer module have not completed kernel replay. The accepted full mathematical theorem is unchanged, and no additional original count is claimed.
