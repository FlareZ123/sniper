# Exact finite census for ordinarization number seven

**Classification:** reproducible finite computational result, not an all-genus proof and not a complete solution of the original conjecture.

For the Bras–Amorós function n(g,r), counting numerical semigroups of genus g with exactly r positive elements at most g, this census computes n(g,7) exactly for every 1 <= g <= 60. It finds no decrease. Equality in n(g+1,7)-n(g,7) occurs exactly for g=1,...,12,14,16,18; the comparison is strict for every other g in 1,...,59. The global all-parameter conjecture remains open. The dossier's current author-level quadratic theorem gives strict monotonicity for r=7 once g>=516 (since 4 floor(g/2)>=21*7^2). A85's [complete author-level fixed-seven proof](fixed-seven-overlap-bound-agent85.md) combines the analytic cutoff g>=103 with exact finite interval separations for every lower genus 60<=g<=102. Together with the present census, this closes every fixed-r=7 comparison, subject to independent proof and priority review. A85 independently ACCEPTS the mathematical encoding, principal-prefix pruning and completeness (see the linked proof, Section 6). This finite computation is not a new original-problem solution and does not change the verified count.

## Exact encoding

Write A subset [1,g] for the seven positive nongaps at most g. It must be additively closed: if x,y are in A and x+y <= g, then x+y is in A. The seven remaining gaps lie in [g+1,2g-1]. Represent an upper gap g+z by offset z in [1,g-1], and write B for the seven selected offsets.

For a fixed closed A, every z=a_i+a_j-g in [1,g-1] is forbidden, because a_i+a_j=g+z is a sum of nongaps. Also, if z is in B and a is in A with a<z, then z-a must be in B: otherwise g+z-a would be a nongap whose sum with a is the gap g+z.

Define P(z) recursively as the set containing z and all offsets forced by repeated subtraction of elements a in A with a<z. If a predecessor is forbidden or inadmissible, z is inadmissible. Principal sets larger than seven can be discarded. Let a0=min A. Offsets z<=a0 are minimal, since no element of A is smaller than z. Let M be the number of admissible minimal offsets.

Enumerate every subset S of admissible offsets above a0, of size at most six. A seven-element B cannot consist entirely of nonminimal offsets: repeatedly subtracting a0 from any such offset gives a minimal offset in B. Put U(S)=union of P(z) over z in S. The selection S is exactly the nonminimal part of B iff the nonminimal offsets in U(S) are exactly S. Its number of completions by minimal offsets is then

  binomial(M - |U(S) intersect [1,a0]|, 7 - |U(S)|).

Summing over S, including the empty set, counts all admissible B exactly once. Summing over all closed seven-subsets A gives n(g,7). The implementation constructs P(z) in increasing z, uses 128-bit masks, and checks that the union forces no upper offset outside S.

## Complete low-set enumeration

The census does not scan all binomial(g,7) subsets A. If min(A)>g/2, A is automatically closed, so all seven-subsets of the upper half are enumerated directly.

For a non-generic A with multiplicity a0<=g/2, all multiples a0,2a0,...,floor(g/a0)a0 are forced. In each nonzero residue class modulo a0 that occurs in A, let z be its largest element. Then z lies in (g-a0,g]: if z<=g-a0, closure under addition by a0 would force z+a0<=g into A, contradicting maximality. The elements of that residue class form the consecutive chain w,w+a0,...,z, where w is its least element. The Lean residue-decomposition lemma proves that any two members in the same residue class differ by a nonnegative multiple of a0, while chain closure proves every intermediate member occurs. Thus A is uniquely encoded by the terminal endpoint z in (g-a0,g] and its positive chain length. The remaining cardinality is 7-floor(g/a0), and floor(g/a0)<=7, so only a0>g/8 need be considered. The program enumerates these distinct endpoints and all positive chain lengths summing to the remaining cardinality, then checks literal additive closure of A. This is a complete Apéry-chain enumeration, not a heuristic filter.

## Independent finite check

For every closed A and every g<=20, the program independently enumerates all seven-subsets B of [1,g-1] and tests literal numerical-semigroup closure on the complete gap mask in [1,2g-1]. This direct count agrees with the principal-set count for each individual A, not merely after summing over A.

The census pins every n(g,7) value and the number of closed low sets A through g=60, and asserts all 59 monotonicity comparisons. The companion [Lean file](../sims/OrdinarizationAperySeven138.lean) kernel-checks the reusable Apéry-chain closure lemma, exact residue-class decomposition into a consecutive chain, endpoint reconstruction, the terminal-endpoint interval bound, and descent of every nonempty upper-gap set to a minimal offset. It formalizes the chain structure and the at-least-one-minimal-offset fact used to cap nonminimal offsets at six; it does not formalize the full census or its analytic extrapolation. The reproducible implementation is [ordinarization-seven-census-agent138.cpp](../sims/ordinarization-seven-census-agent138.cpp). Run:

```sh
g++ -O3 -march=native -std=c++17 -Wall -Wextra -Werror \
  problems/bras-amoros-ordinarization-monotonicity/sims/ordinarization-seven-census-agent138.cpp \
  -o /tmp/ord7
/tmp/ord7 60
```

The original CI workflow is [agent50-ordinarization-seven.yml](../../../.github/workflows/agent50-ordinarization-seven.yml) on reusable branch `ci/agent50`. Its historical [run 49509306584](https://github.com/FlareZ123/sniper/actions/runs/49509306584) failed before creating a job: `run: "$RUNNER_TEMP/ord7" 50` was not a valid single YAML scalar. The current workflow uses a block scalar and the current genus-60 source; corrected runs were queued, so no duplicate census job was started.

**Organizer technical replay (15 December 2026).** The exact C++ blob `5546b9d0ee2523af0c8aec75f4c0c82f8eb92b8b` at `2e9194ff1a3245a34eec772ae8088b0d4bf7a119` compiled with GCC 14.2.0 using the commands above, then exited 0 at genus 60, including every per-low-set literal closure comparison through 20, all pinned low-set/semigroup counts, and all 59 monotonicity comparisons. [Raw output](organizer-seven-gap-census-replay.txt) SHA-256 `6dfefba18ac706705fe83922b9209fa364d99172345ec10a8818c2a507a6ab7e`.

The exact Lean blob `ca451e01b2be868ceaa6aa87cd17a04af1de7e2e` at that same revision did **not** elaborate on the specified standalone Lean 4.36.0-rc2: `by_contra` was an unknown tactic at line 132 with `import Std`. The narrow repair changes only the proof of `maximal_chain_endpoint` to an explicit `by_cases` on `z+a<=g`, deriving a contradiction from closure in the positive case and `omega` in the negative case. All theorem statements and other source text are preserved. Repaired source blob `0378bbb1caff2b4e49e08933e3cb3b0ffdf4222c`; [independent expanded-proposition and named-axiom audit](../sims/OrganizerAperyAudit.lean), blob `6fe8cc4e9a81fa65c4350e4f8c5cfd464ca8cbb0`. Both modules locally elaborated under `--trust=0 --error=hasSorry -DwarningAsError=true` and passed the bundled `leanchecker --verbose` replay. The nine propositions explicitly expand the low-set and upper-offset closure hypotheses. All nine named axioms reports contain only `propext`, `Quot.sound` and (for `exists_minimal_offset` only) `Classical.choice`. No sorry, compiler oracle or axiom beyond the allowlist. [Push-only CI replay](https://github.com/FlareZ123/sniper/commit/ca62bd8b257157c4a3ad6074b599e68ec14745ac) on `ci/organizer`, [exact matching run](https://github.com/FlareZ123/sniper/actions/runs/49522966797), queued at publication. The workflow pins both source blobs, local Lean installer and exact log checker; it does not rerun the census. This is technical reproduction of the stated partial formalization and finite census, not an independent mathematical ACCEPT, proof of the all-genus case, or novelty determination.

## Selected exact values

| g | Closed low sets A | n(g,7) | Difference from previous genus |
|---:|---:|---:|---:|
| 14 | 39 | 1 | 1 |
| 15 | 67 | 1 | 0 |
| 16 | 103 | 2 | 1 |
| 17 | 177 | 2 | 0 |
| 18 | 257 | 7 | 5 |
| 19 | 426 | 7 | 0 |
| 20 | 590 | 25 | 18 |
| 25 | 3,668 | 3,483 | 2,217 |
| 30 | 13,725 | 382,713 | 221,602 |
| 35 | 50,606 | 13,371,197 | 6,282,702 |
| 40 | 126,621 | 241,699,680 | 100,820,889 |
| 45 | 339,569 | 2,688,862,529 | 977,124,489 |
| 50 | 690,575 | 21,315,788,394 | 6,853,376,491 |
| 55 | 1,534,237 | 131,854,838,815 | 39,204,534,006 |
| 60 | 2,692,879 | 658,660,819,259 | 170,799,367,785 |

At g=60 the exact enumeration includes 2,692,879 admissible low sets A and n(60,7)=658,660,819,259. The finite computation gives no evidence about genera beyond 60.
