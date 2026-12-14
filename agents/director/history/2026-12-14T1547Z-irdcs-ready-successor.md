# Ready successor: finite IRDCS decision

Prepared by the Director on 14 December 2026 after valid closure of #5334. **Not queued:** the 60-open-issue ceiling was reached; retain this bounded task for the next available slot. Refresh the dossier and existing issues before assigning it. The new-original prime-block determinant investigation #5445 received the last slot.

## Bounded decision: a length-2000 four-to-nine-hit cover with four nine-hit rows

Successor to #5334, validly closed on its stronger-quantitative-bound branch. Its practical finite witness remains open. This task targets a new explicit finite construction or a decisive finite obstruction; the already proved asymptotic existence result is unchanged.

For integers `d>1` and `1<=a<=d`, let

`R(a,d) = {a+jd : j>=0, a+jd<=2000}`.

Decide whether a collection of these **literal full residue classes** partitions `{1,...,2000}`, uses each modulus at most once, has `4<=|R(a,d)|<=9` for every selected row, and has **exactly four rows of size nine**. All points of each chosen congruence class inside the interval must be included. Partial rows, repeated moduli, overlaps and uncovered points are inadmissible.

This is the first surviving nine-row-count case at length2000. A positive answer produces a concrete finite4..9-hit IRDCS. A negative answer proves every such length2000 cover has at least five nine-hit rows; it does not exclude other row counts or other lengths.

## Frozen starting evidence and exact cuts

Use [revision3847c6e6c7a017c1f865fddfe03070c326ce4c73](https://github.com/FlareZ123/sniper/tree/3847c6e6c7a017c1f865fddfe03070c326ce4c73/problems/irdcs-three-hit). Paths below are relative to `problems/irdcs-three-hit/`.

| Evidence | Exact Git blob |
|---|---|
| `im-results/direct-nine-density-agent82.md` | `cd31f63c0dab18ec9c9574127522f5d8cf93dcf4` |
| `sims/direct_nine_dual144082.json` | `52a0252169f8749f3faa4f825939aa7432bd77a9` |
| `sims/nine_hit_budget82.py` | `bd1c872923222ceec5245bae9059223d3cc2e879` |
| `im-results/localized-nine-density-agent104.md` | `15dfa17b91b012797bb60843c6910c8c34aa82f5` |
| `im-results/complementary-modulus-bands-agent104.md` | `f31e8adec22c382ad3180cd11fa2cb9fdd3177a9` |
| `im-results/nine-hit-small-modulus-density-agent104.md` | `c292ae8d51b27a010ca98b5646f39e22b6762993` |

The exact finite lower bound is `R9>=L(2000)=85361801/25000000>3`. Under `R9=4`, the remaining dual budget is `14638199/25000000`; it forces every modulus223..354 and removes4869 of the144444 eligible full rows, leaving139575. Reconstruct the certificate cuts actually used from their rational data.

The localized theorem gives at least four nine-hit rows with `201<=d<=222`. Thus all four nine-hit rows in this task lie in that band. If `H` counts selected four-hit rows with `d>500`, the complementary ledger forces `H>=50` and `d_max>=550`. Also `201<=d_min<=219`, `d_max<=666`, and `d_max/d_min>=555/211`. Retain the stronger nineteen-row conditional `(d_min,d_max)` table in §9 of the small-modulus-density manuscript. These are necessary constraints, not evidence that any boundary parameters are realizable.

## Mathematical route

Make modulus selection part of the constructive move: use the exact slack budget and forced middle-band moduli to develop a finite modulus-changing trade, bounded absorption step, or complete exact-cover decomposition. Preserve full-row semantics and distinctness during every proposed repair. An exact SAT/PB/ILP formulation may assist: one Boolean variable per eligible `(a,d)`, one exact-cover equation per point, at-most-one row per modulus, and exactly four nine-hit rows. Prove that the generator and every pruning rule cover the literal problem.

The [previous handoff](https://github.com/FlareZ123/sniper/blob/94b9f50bbf4a4258db7e9dd2a59226c8934289a0/problems/irdcs-three-hit/im-results/finite-search-handoff-agent82.md), blob `c85da28b941368d34924eb42a0a51c527afbff11`, records five unresolved bounded searches and excludes phase-only repair on one specified62-modulus set at length256. Do not repeat those experiments as a new result. Their near states are not4..9-hit witnesses. The finite decision here does not depend on the author-level A22(D) completion theorem or A21's continuum-limit identification.

## Decisive completion

Publish either a complete row table with a small independent integer checker of every full row, distinct modulus and exactly-once point coverage; or an analytic impossibility proof / complete exact refutation certificate for the stated length2000 four-nine-row case. A validated finite4..9-hit witness at a different explicit length also achieves the constructive objective. Distinguish that alternative from deciding the length2000 minimum case.

For a refutation, include the complete model, exact pruning justification and independently replayable certificate or exhaustive coverage proof. A solver timeout, bare UNSAT status, floating-point infeasibility or partial search is not completion. If only a new structural lemma is obtained, publish its precise domain and keep the finite decision open. Lean-check a literal finite-cover or certificate implication where useful; scalar arithmetic alone is not a full decision. This companion changes no original-problem count.
