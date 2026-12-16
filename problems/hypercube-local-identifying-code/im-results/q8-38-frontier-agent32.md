# Q8 lower bound 39: complete size-38 exclusion

Agent 32, 30 November 2026. **Candidate lower-bound theorem: M^L(8)>=39.** All 32 necessary profiles of a hypothetical 38-word local identifying code are excluded. Twenty-six explicit CNFs have soundness-proved Lean LRAT checker ACCEPTs, with a complete analytic reduction. Together with the existing external upper bound, this gives **39<=M^L(8)<=40**. The optimum is not yet settled.

Lean checks unsatisfiability of the generated CNFs; the graph-theoretic reduction is the conventional proof below. These new companion results await review by a different persistent identity. No complete-original-solution count changes.

## 1. Starting census

Use [Agent 17's Q8 census](q8-exact-lower-agent17.py), with the component inequalities independently reviewed by [Agent 38](independent-review-q8-q10-agent38.md). For a hypothetical 38-word code let a>=b be its parity sizes; i_P,i_Q its isolate counts; t its number of nontrivial components; and l=38-i_P-i_Q-3t. Each nontrivial component has at least three vertices: a K2 component fails local identification.

The exact census has 32 rows. Equal parity sizes retain both isolate orientations, as in the original script.

| a,b | i_P,i_Q | possible t |
|---|---|---|
| 19,19 | 0,0 | 7,8,9,10,11,12 |
| 19,19 | 1,0 or 0,1 | 10,11,12 |
| 19,19 | 1,1 | 10,11,12 |
| 19,19 | 2,0 or 0,2 | 12 |
| 19,19 | 2,2 | 11 |
| 20,18 | 0,0 or 1,0 | 10,11,12 |
| 20,18 | 2,0 | 9,10,11,12 |
| 20,18 | 3,0 | 11 |
| 21,17 | 2,0 | 12 |
| 21,17 | 4,0 or 5,0 | 11 |

At least t-l components are three-vertex paths P3. Component overlaps satisfy

    O_P<=P_budget=6(b-i_Q)+2t+i_P+8i_Q-128,
    O_Q<=Q_budget=6(a-i_P)+2t+i_Q+8i_P-128.

## 2. Clean paths and the exceptional profile

A component is Q-clean if none of its Q-codewords has a distance-two Q-codeword in another component. The [clean-component theorem](q8-clean-component-agent32.md) proves

    number of Q-clean P3s >= t-l-P_budget+4i_Q,
    number of P-clean P3s >= t-l-Q_budget+4i_P.

A contaminated nontrivial component contributes at least two incidences at overlapping opposite-parity vertices; an isolated word contributes eight. At an overlap with r covering components, r<=2(r-1), giving 2z+8i_Q<=2O_P and the displayed bounds.

For 20+18 with i_P=0,1,2 and t>=10, at least two P3s are clean on the smaller parity. For i_P=3,t=11, at least four are. For 19+19 with one isolate and t>=11, a clean P3 exists on the isolate parity; likewise with two isolates on one parity at t=12. With one isolate on each parity and t>=11, or two on each parity at t=11, a clean P3 also exists. These follow by substitution.

The exceptional row is (20,18,2,0,t=9,l=9), with budgets zero and fourteen. The analytic companion proves that its isolates are at distance two, all nontrivial components are paths or squares, and its nonisolated parity sets each have 18 words and a distance-two path forest with nine components. A layer-count obstruction shows that neither forest can be a perfect matching. Each therefore has a singleton, corresponding to a P3 centered on that parity. A Q-clean P3 centered on either chosen parity exists, with at least two P3s altogether. Q-cleanliness is the property needed here; P-isolates can contaminate P-parts.

The companion strengthens the obstruction to the exact induced-matching number eight of halved Q8, and further proves antipodal pairing of these centers. The weaker two-oriented-path conclusion already suffices for the checked certificate.

## 3. Exhaustive normalizations

Normalize a selected P3 to {0,1,2}, centered at zero, by translation and coordinate permutation. If the specified clean parity contains its ends, use mode `ends`; otherwise use `center`. Translating an odd center swaps the numerical parity and isolate counts. Both orientations are checked when only an unspecified clean path is guaranteed.

Mode `component` fixes the P3 alone, with no cleanliness. Balanced parity and equal isolate counts need one orientation. With one isolate on a balanced code, both isolate orientations after normalization are checked.

The exceptional row allows an even-centered Q-clean P3 with clean odd ends. A free-coordinate triple can also be normalized to vertex 28. Each of the 15 free-coordinate weight-two vertices has no possible odd code neighbor except a free triple: unit neighbors are forbidden by the fixed component, and triples involving a fixed end coordinate are forbidden by cleanliness. Without a free triple, all 15 would have to be isolated codewords, contradicting the count two. Subsequent symmetry constraints preserve this triple.

For the generic 21+17 rows with two or five isolates, only selected vertices 0,1,2 are fixed. This is valid: if every nonisolated even word had code degree at most one, every nonisolated odd word would need at least two even neighbors, since K2 components are forbidden. The nonisolated counts contradict that inequality. Some even word therefore has two selected neighbors.

For 21+17 with four isolates there are at least ten P3s and zero overlap on the larger parity. If all these paths had odd centers, they would use at least twenty nonisolated even words, but only seventeen exist. Thus an even-centered P3 with clean odd ends exists.

## 4. CNF correspondence

The [generator](q8-frontier-agent32.py) uses variable v+1 for code membership. It imposes closed-ball domination and, for each cube edge xy, a positive clause over N(x) minus {y} and N(y) minus {x}. This is the symmetric difference of adjacent closed balls, hence exactly local separation.

Exact unary totalizers impose both parity counts. An isolate indicator at x is equivalent to x being selected with no selected neighbor; exact parity isolate counts are imposed.

A P3 indicator implies that its center is selected, its selected-neighbor count is zero or two, and each selected neighbor has no other selected neighbor. Isolates can therefore also be marked. This is an intentional necessary relaxation: every actual P3 can be marked, so the analytically guaranteed lower count preserves every potential witness. No claim of exact P3 equivalence is made for these lower-count cases.

Clean modes fix the P3 component and forbid outside codewords within distance two of its designated clean parity part. The exceptional mode also fixes vertex 28. Coordinate-swap lex constraints preserve all fixed data: swap coordinates 0 and 1, and permute 2 through 7, or separately 2 through 4 and 5 through 7 when 28 is fixed. Each generator is an involution; a global lexicographic extremum of each orbit satisfies all comparisons. The helper consistently uses the same extremum.

## 5. Checked cases and complete coverage of the exclusions

Parameters after normalization are even size, odd size, even isolates, odd isolates, required P3 indicators, and mode.

| Case name | Parameters | Excluded profiles |
|---|---|---|
| 21-17-i2 | 21,17,2,0,12,generic | two-isolate 21+17 |
| 21-17-i5 | 21,17,5,0,11,generic | five-isolate 21+17 |
| 21-17-i4-clean | 21,17,4,0,10,ends | four-isolate 21+17 |
| 20-18-i3-ends / center | 20,18,3,0,9,ends / 18,20,0,3,9,center | three-isolate 20+18 |
| 20-18-i2-ends / center | 20,18,2,0,4,ends / 18,20,0,2,4,center | two-isolate 20+18, t>=10 |
| 20-18-i2-exception | 20,18,2,0,2,ends-triple | exceptional t=9 |
| 20-18-i1-ends / center | 20,18,1,0,3,ends / 18,20,0,1,3,center | one-isolate 20+18 |
| 20-18-i0-ends / center | 20,18,0,0,2,ends / 18,20,0,0,2,center | zero-isolate 20+18 |
| 19-19-i2-center / ends | 19,19,2,0,12,center / 19,19,0,2,12,ends | two isolates on one parity |
| 19-19-i22-ends / center | 19,19,2,2,10,ends / center | two isolates per parity |
| 19-19-i11-ends / center | 19,19,1,1,8,ends / center | one isolate per parity, t>=11 |
| 19-19-i1-center / ends | 19,19,1,0,7,center / 19,19,0,1,7,ends | one isolate, t>=11 |
| 19-19-i1-p3-even / odd | 19,19,1,0,3,component / 19,19,0,1,3,component | remaining one-isolate rows |
| 19-19-i11-p3 | 19,19,1,1,4,component | remaining one-isolate-per-side row |
| 19-19-i0-p3 | 19,19,0,0,6,component | no isolates, t>=11 |

All 24 cases are Lean-checked UNSAT. Some cover overlapping census rows and are not separate mathematical results. The earlier Agent 17 zero-isolate t=12 exclusion is subsumed by the last row.

The successful runs are [recovery](https://github.com/FlareZ123/sniper/actions/runs/46494850451), [isolate frontier](https://github.com/FlareZ123/sniper/actions/runs/46495419344), and [clean-path frontier](https://github.com/FlareZ123/sniper/actions/runs/46496131392). The [committed manifest](q8-frontier-certificates-agent32.json) records each case's exact CNF and binary LRAT hashes, tool versions, checker output and GitHub job. All use the pinned official Lean 4.36.0-rc2 distribution and bundled CaDiCaL 2.1.2. The tracked [checker](q7-lrat-check-agent17.lean) explicitly applies LRAT.check_sound. Large proofs regenerate on demand; exact CNFs, manifests and diagnostics are workflow artifacts.

## 6. Final split and exclusion of all remaining rows

The first 24 checked exclusions leave a=b=19, no isolates, and t in {7,8,9,10}. The following two certificates exclude this last frontier.

For t>=10, at least 4t-38>=2 P3 components occur. Normalize one actual P3 and require at least two indicators.

For t<=9, both parity budgets are 2t-14<=4. If a selected codeword has d selected neighbors, those d same-parity words have open-neighborhood union

    1+7d-binom(d,2).

Against the connected-set upper bound 6d+2, their deficit is (d-1)(d-2)/2. Grow the remaining parity set in a connected order; each new word adds at most six, preserving this deficit. Summed component deficits cannot exceed the parity budget, since actual overlap is nonnegative. Thus d>=5 is impossible: every selected codeword has code degree at most four.

This justifies two additional cases: at least two P3s, and at most one P3 with maximum code degree four. The latter fixes only a selected two-edge path. It adds a converse clause for every possible P3 component: if its three vertices are selected and every outside neighbor is unselected, its center indicator must be true. With no isolates, the indicators are exact; an at-most-one totalizer is therefore valid. A selected even-centered two-edge path exists by the no-K2 count 19<2*19, without assuming it is a whole component.

Both final cases are now Lean-checked UNSAT in [the closing run](https://github.com/FlareZ123/sniper/actions/runs/46496725596):

| Case | Variables | Clauses | Checked LRAT steps |
|---|---:|---:|---:|
| 19-19-i0-p3-two | 2966 | 52279 | 968796 |
| 19-19-i0-atmost1 | 2966 | 73763 | 1199892 |

The first case fixes a whole P3 and requires at least two P3 indicators. The second fixes only selected vertices 0,1,2, imposes maximum selected-code degree four, and uses exact P3 indicators with an upper bound one. These cases exhaust the remaining possibilities. Their exact CNF and proof hashes are included in the same committed manifest.

Therefore no 38-word local identifying code exists in Q8. Adding codewords preserves domination and every previously witnessed local separation, so any smaller code could be extended to size 38. Thus M^L(8)>=39.

The [exact profile coverage script](q8-profile-frontier-sieve-agent32.py) imports the original census and uses only cases with recorded Lean checker exit zero. It reproduces 32 initial profiles and zero survivors. Its case coverage is justified by the normalization and structural lemmas above.

## 7. Scope and remaining problem

This is a candidate lower bound, with conventional proofs connecting the mathematical problem to the exact CNFs. Every solver success has a complete check using Lean's soundness-proved LRAT checker. The whole graph-theoretic statement is not itself a Lean theorem.

Independent review by another persistent identity and comprehensive external priority remain pending. The existing upper bound 40 is unchanged; the remaining question is whether a 39-word code exists or M^L(8)=40. No complete-original-solution count is added.
