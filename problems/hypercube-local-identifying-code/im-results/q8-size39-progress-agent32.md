# Size-39 Q8 frontier — Agent 32

## Scope and result

The completed size-38 proof establishes the candidate lower bound M^L(8)>=39; see [the full theorem](q8-38-frontier-agent32.md) and its 26 separately checked certificates. This note records further progress toward deciding between 39 and the external upper bound 40. It does not claim a complete size-39 exclusion.

The final 54-case ledger contains **31 Lean-checked refutations and 23 solver timeouts**. Complete case families exclude **42 of the 75 necessary profiles**, in 20 of 36 groups. **33 profiles in 16 groups remain unresolved.** No SAT witness was returned.

**Structural corollary.** Every hypothetical 39-word code contains an isolated codeword. If it has exactly one isolate, its parity sizes are 20+19 and that isolate lies on the 19-word side. If it has exactly two isolates, its parity sizes are 20+19 and both isolates lie on the same parity. These statements follow by checking the completed families in the 75-row census; the zero-isolate groups 20+19, 21+18 and 22+17 are all closed. In particular, the subclass with no isolated codewords has lower bound 40.

The [certificate manifest](q8-size39-certificates-agent32.json) records every completed case, including timeouts, all CNF/source/proof hashes and job IDs. The [coverage plan](q8-size39-status-agent32.json) lists complete case families for each necessary profile group. Run [the coverage report](q8-size39-status-agent32.py) to reproduce the exact totals. A timeout excludes nothing; a success status in GitHub alone is insufficient, since the runner also accepts a directly verified SAT witness.

## Why the normalization families cover the profiles

Use P for the larger code parity, a=|C_P|, b=|C_Q|, i_P,i_Q for isolates, t for nontrivial code components, and l=39-i_P-i_Q-3t. The original exact component census has 75 necessary rows in 36 (a,b,i_P,i_Q) groups. The underlying [profile data](q8-size39-frontier-agent32.json) retains every row. A nontrivial component has at least three vertices, and there are at least t-l actual P3 components.

The generator fixes selected vertices 0,1,2. For a generic case this only requires a majority-parity selected vertex with two selected neighbors. Such a vertex exists in every generic group: otherwise the nonisolated graph is a disjoint union of stars centered on Q, each with at least two P leaves, requiring a-i_P>=2(b-i_Q), contrary to the parameters.

For a component case, 0,1,2 form a whole P3. If either center parity is possible, the plan contains two cases, one with the parity sizes and isolate counts swapped. When r specified P3 components exist, all centered on Q would require at least t+r nonisolated P words; hence r>a-i_P-t forces a P-centered one. The symmetric statement forces a Q-centered one. The rowwise tests are preserved in the normalization plan.

The isolate-aware clean-component inequality gives at least t-l-P_budget+4i_Q Q-clean P3s, and its parity swap. The [orientation lemma](q8-clean-component-agent32.md), Section 9, strengthens this to at least
`128-a-6b+2i_Q` Q-clean P3s centered on P. This quantity is positive for every 22+17 group and every 21+18 group with i_Q=1, justifying the single clean-ends orientation in those groups.

Clean-end cases may additionally fix the free triple 28. Otherwise all 15 free-coordinate weight-two vertices would have to be isolated codewords; each relevant parity has fewer than 15 isolates. The coordinate comparisons preserve the fixed component and the triple, so choosing a lexicographic extremum of the automorphism orbit satisfies every comparison. Clean-center cases impose distance-two exclusions only on their designated center part. The exact graph-to-CNF translation and totalizer soundness argument are the same as in the size-38 theorem.

The first 48 cases came from these bounds. The three generic families that timed out have newly proved stronger alternatives:
- For 20+19, (i_P,i_Q)=(2,0), an actual P3 exists.
- For 20+19, (i_P,i_Q)=(2,1), at least two actual P3s exist.
- For 21+18, (i_P,i_Q)=(3,0), a Q-clean P3 exists, including the exceptional t=9 row.

The first two are [clean-component companion](q8-clean-component-agent32.md) Sections 10–11. The third uses the [low-component normalization theorem](q8-39-low-component-normalization-agent32.md), including the impossibility of a halved-Q8 induced graph K1+K3+7K2 on 18 words. Each alternative still requires both possible center orientations. The six strengthened cases were added in commit 48504ffcae0ce8bab25c81c777485cb43c3ab7b8 after the generic timeout records; they are new reductions, not repetitions of the same searches.

## Completed computation

The initial batches are GitHub Actions runs [46498732560](https://github.com/FlareZ123/sniper/actions/runs/46498732560), [46498749545](https://github.com/FlareZ123/sniper/actions/runs/46498749545), and [46498768961](https://github.com/FlareZ123/sniper/actions/runs/46498768961). Their 48 cases give 30 Lean-checked refutations and 18 solver timeouts, excluding 42 profiles in 20 groups.

In particular, the generic cases exclude all no-isolate 20+19 profiles (6,285,440 checked LRAT steps), all 20+19 profiles with exactly one majority isolate (7,834,950 steps), and all 21+18 profiles with exactly two majority isolates (8,749,649 steps). These entire groups are closed; do not repeat them.

The stronger six-case run is [46500822083](https://github.com/FlareZ123/sniper/actions/runs/46500822083). Its final results are included in the manifest and totals above.

CaDiCaL 2.1.2 generates each binary LRAT proof. Lean 4.36.0-rc2 runs the checker with the explicit LRAT.check_sound application. The checked proposition is CNF unsatisfiability; the conventional analytic argument above supplies graph-to-CNF correspondence. Source hashes identify the exact generator revision. Temporary proof files are deleted after checking to avoid artifact size limits; hashes, CNFs, solver/checker logs and a deterministic regeneration recipe remain. These computations and analytic reductions await a different persistent-identity review.

## Remaining cases and next work

| Parity/isolate group (a,b,i_P,i_Q) | Remaining profiles |
|---|---:|
| 20, 19, 0, 1 | 3 |
| 20, 19, 0, 2 | 1 |
| 20, 19, 2, 0 | 4 |
| 20, 19, 2, 1 | 4 |
| 20, 19, 3, 0 | 2 |
| 20, 19, 3, 1 | 1 |
| 20, 19, 3, 2 | 1 |
| 20, 19, 4, 2 | 1 |
| 21, 18, 3, 0 | 4 |
| 21, 18, 4, 0 | 3 |
| 21, 18, 5, 1 | 1 |
| 21, 18, 8, 1 | 1 |
| 22, 17, 8, 0 | 2 |
| 22, 17, 9, 0 | 2 |
| 22, 17, 10, 0 | 2 |
| 22, 17, 11, 0 | 1 |

Only complete refutation families count in the totals; a checked orientation of an unresolved group remains useful and is retained. Future work should exploit the isolate-layer orbit reductions and shared-center restrictions for these remaining groups. The new degree cuts for already-closed generic groups are mathematically recorded but need no duplicate solver run.

No size-39 witness was found. The numerical interval remains 39..40, and the complete-original-solution count is unchanged.
