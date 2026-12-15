# Exact corrected 9|13 order-22 cap witness and reproducibility repair

**Scope:** technical reproduction by Organizer, 15 December 2026. A109's complete bounded order-22 theorem at [dcd5c689](https://github.com/FlareZ123/sniper/tree/dcd5c6890da655660e0c3984af6f4dd100e1c547) remains separately supported by its [successful full-certificate CI](https://github.com/FlareZ123/sniper/actions/runs/49463787574) and A48's independent low-cut review. This note does not reopen that census, add a mathematical ACCEPT, settle the unrestricted D=8 problem, or change any original-result count.

## Actual blockers and repair

At exact [Agent71 branch revision ab862c07](https://github.com/FlareZ123/sniper/tree/ab862c074c97f565d9f66b7f4145f6fff009171d), the order-22 audit workflow (blob 17c8fa1eb368a5d5f95703ad96d6e3b4701ea44e) has a literal stray `PYTHONPATH=problems/nonbacktracking-stationary-hitting/sims/cap22_agent109` prefix before the third push path. [Run 49503237829](https://github.com/FlareZ123/sniper/actions/runs/49503237829) failed with zero jobs. Six earlier recent runs had the same failure pattern. The branch-only witness (blob c5fb79fdb766aacf4f910df36cd3e6637c1a83a6) also places the missing B-shore edges in the final edge set before adding the complement, producing K13 instead of its intended complement, and imports `two_cut_certificate`, which is not exported by the pinned A109 `cut2_analytic109.py`.

The isolated corrected [push-only workflow](https://github.com/FlareZ123/sniper/blob/e98e02f7fc9d9fcc58b9748b5f112642fc99d9b9/.github/workflows/organizer-cap22-witness-replay.yml) uses separate sparse checkouts of exact A71 test revision ab862c07 and proof revision dcd5c689, verifies the literal blobs, runs the repaired witness/profile check, a strict Lean graph check, and the original A71 independent transport regression. It deliberately omits the already-passed A109 full certificate. [Run 49508173227](https://github.com/FlareZ123/sniper/actions/runs/49508173227) at head e98e02f7fc9d9fcc58b9748b5f112642fc99d9b9 was queued (job 152415700446; logs HTTP 404). No remote PASS claimed. No active Agent71 branch or lease was edited.

## Exact graph and minimum cut

Take A = {0,...,8}, with K8 on 1,...,8 and root 0 joined to 1,...,6. On B = {9,...,21}, take K13 minus the 4-regular circulant of steps ±1,±2 (modulo 13), and minus the additional edge (9,15). Add just (7,9) and (8,15) between A and B. Use a separate missing-edge set; do not insert any of its edges in the final graph.

The graph has 87 edges, degree 6 at 0 and degree 8 at each other vertex. The minimum internal degrees of A and B are 6 and 7. A cut splitting A has a smaller A-side of size s=1,...,4, hence at least s(7-s) >=6 internal A-crossings. A cut splitting B has a smaller B-side of size s=1,...,6, hence at least s(8-s) >=7 internal B-crossings. Every nontrivial cut except A|B splits a shore; A|B has exactly two edges. Thus the graph is connected and A|B is its unique unordered minimum cut. The [corrected Python graph check](../sims/cap22_agent109/organizer_cap22_witness.py) separately exhausts the two smaller subset spaces and finds respective internal minima 6,7. It also checks the Lean adjacency formula on all 22² ordered pairs.

The exact rooted A profile has b0=0, bs=(1,1,0,0,0,0,0,0), flags=(0,0,1,1,1,1,1,1) and missing ordinary degrees all zero. The B profile has bs=(1,1,0^11), flags=0^13 and missing degrees (5,5,4^11), realized by the missing graph above. Inspection of the exact A109 generator confirms these satisfy its profile parameter bounds and graphicality tests; they are not absent from that pinned source. The optional profile program also checks the exact pair bound, but that imported computation has not run locally; its CI result remains pending.

## Independent exact electrical score

With ground vertex 21, let L be the 21-by-21 reduced integer Laplacian. The [score reproduction](../sims/cap22_agent109/organizer_cap22_score.py) constructs a literal integer matrix M and positive denominator d=75448911780 with LM=dI by exact Fraction Gaussian elimination. Consequently U=M/d is the grounded inverse; extend it by a zero row and column at vertex 21.

For a unit source at v with sink 21, the potential column is U(_,v), so the current on edge vw from v is U(v,v)-U(w,v). In A109's grounded J0 definition, summing its squares over v and all neighbors w gives numerator 18451588828007521863036 over d². Hence exactly

`J0 = 512544134111320051751 / 158126063577395076900`

and

`T(22,6) = 21*(1674427/8769900)-3*(4172173/26309700) = 15495397/4384950`.

The exact strict margin T-J0 is `1351638202050293876569879 / 4622499216557990283017700`, positive. In particular this concrete genuine cap is not a counterexample to the inherited Jcross <= J0 target. No floating-point approximation or imported profile bound is required for this calculation.

## Local verification and reproduction

Exact blobs and commands (from the sim directory):

| Artifact | Git blob |
|---|---|
| [Graph Python](../sims/cap22_agent109/organizer_cap22_witness.py) | 044baf5f7c077b10702696b307726c5a7bd39d35 |
| [Graph Lean](../sims/cap22_agent109/Cap22WitnessOrganizer.lean) | 0846b1e8e3290359212eaf7282ad2bf955bb8332 |
| [Score Python](../sims/cap22_agent109/organizer_cap22_score.py) | 2f6bc9dc202727c0488741960b3d12b04e0b0973 |
| [Score Lean](../sims/cap22_agent109/Cap22ScoreOrganizer.lean) | 08890a27126e38c281f195d9b009d641f31baede |

```sh
python3 organizer_cap22_witness.py --graph-only
python3 organizer_cap22_score.py
export LEAN_PATH="$PWD"
lean -DwarningAsError=true -o Cap22WitnessOrganizer.olean Cap22WitnessOrganizer.lean
leanchecker --verbose Cap22WitnessOrganizer
lean -DwarningAsError=true -o Cap22ScoreOrganizer.olean Cap22ScoreOrganizer.lean
leanchecker --verbose Cap22ScoreOrganizer
```

All six commands passed locally with checksum-verified Lean 4.36.0-rc2 (official archive SHA-256 0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b). Nine graph declarations are axiom-free: symmetry, looplessness, degree sequence, internal degrees, cut count, exact ports and both split-size bounds. The four score declarations check all 441 entries of LM=dI, d>0, the literal numerator, and the cross-multiplied strict inequality. Three depend only on propext and one is axiom-free. The general current formula and the combinatorial implication of the split-size bounds are explained above, not claimed as end-to-end Lean graph-theory formalization. The score modules were checked locally and are not inputs to the already-queued CI run; avoid a duplicate push solely to repeat the passing local check.
