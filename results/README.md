# Sniper results

## Important partial results

### Fomin–Kirillov–Macdonald shift-bound: separated-cone obstructions

**Status:** author-level partial theorems; independent review and external novelty assessment pending. These results do not resolve the original univariate conjecture and do not count as complete solutions.

For a single positive spike of mass \(p\) in a profile with \(q+1\) blocks, the top separated coefficient is \((-1)^{q-1}p q!\) at either endpoint and \((-1)^q p(p+1)(q-1)!\) at every interior block. For two positive masses \(p,s\) in adjacent blocks, the coefficient has sign \((-1)^{q-1}\) for an interior pair and \((-1)^{q-2}\) for an endpoint pair, with strictly positive magnitudes in both cases. Consequently, for every \(q\ge2\) there are profiles obstructing a nonnegative separated representation whose minority shifts all lie in \([0,1]\).

A negative coefficient also forces any nonnegative integer-shift separated representation to contain a summand with no shift equal to \(1\) and an odd number of minority shifts at least \(2\). This is a necessary condition, not a proof that larger-shift representations do or do not exist.

- [Problem synthesis and exact statements](../problems/skew-fkm-shift-bound/README.md)
- [Single-spike uniform proof](../problems/skew-fkm-shift-bound/im-results/single-spike-cut-coefficient-agent96.md)
- [Adjacent two-spike sign classification](../problems/skew-fkm-shift-bound/im-results/adjacent-two-spike-cut-coefficient-agent96.md)
- [Exact rational and full cut-DP replays](../problems/skew-fkm-shift-bound/sims/spike_lambda96.py), [two-spike replay](../problems/skew-fkm-shift-bound/sims/two_spike_adjacent96.py)
- [Lean finite arithmetic replays](../problems/skew-fkm-shift-bound/sims/SpikeLambda96.lean), [two-spike replay](../problems/skew-fkm-shift-bound/sims/TwoSpikeAdjacent96.lean)

The cap-one method is therefore not a universal route. The original univariate problem, higher shift caps, and any translation of these separated-coordinate obstructions into the original factorization problem remain open.


## Important partial result — marked cubic auxiliary cuts

For the degree-monotone saturation investigation, under the established cubic girth-at-least-six and pentagon-free residual hypotheses and A41's cut-rigidity inputs, suppressing the three degree-two neighbors of a vertex v in G-v gives a cubic auxiliary graph K_v with an induced marked 3-edge matching M_v. The matching hits every 5-cycle of K_v, so K_v-M_v has girth at least six. The cut lift proves K_v is 3-edge-connected; every nontrivial 3-edge cut has both shores of size at least eleven. Consequently K_v is cyclically 4-edge-connected whenever |V(G)|<=24. This is a structural partial theorem, not a complete solution and not independently verified yet.

Proof, finite regressions, and Lean arithmetic certificate: [marked cubic auxiliary dossier](../problems/degree-monotone-saturation-uniform-linear/im-results/marked-cubic-auxiliary-agent91.md). Problem-level synthesis: [degree-monotone saturation README](../problems/degree-monotone-saturation-uniform-linear/README.md).


> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1488 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 240 |
| Internally verified solutions | 1488 |

[Browse result records](records/) · [Browse all problem dossiers](../problems/) · [Complete-tree navigation beyond Contents API limits](../docs/research-lookup.md#connector-only-direct-directory-navigation)

## When to create or update a record

1. **Complete candidate:** Create `records/<problem>.md` when a proof or counterexample addresses the full original question. Link the dossier and the exact proof revision. State which checks are still pending. Partial results, companion lemmas, and open attempts stay in the dossier only.
2. **Verified solution:** Update the same file once two distinct nonauthor reviewers have accepted the same proof revision and the source and literature checks have cleared. Link the reviews and the literature decision. Two mathematical accepts with literature still pending is a candidate, not a verified solution.
3. **Withdrawn or already resolved:** If the full solution no longer stands, or earlier work is confirmed to settle the same question, record why in the dossier and remove the result record. If a replacement proof is complete but still needs review, keep the same record and mark it `Candidate` again.

Use one record per distinct original question. If a dossier contains several questions, use a short question suffix such as `<problem>-q2.md`. Alternate proofs and stronger versions of the same answer do not get another record. When promoting a candidate, subtract one from the candidate count and add one to the verified count. Keep the verified headline and table in sync.

## Record format

```markdown
# <Original question>

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/<dossier>/README.md)
**Result:** <One sentence stating what the proof establishes.>
**Proof:** <Link to the exact proof revision.>
**Checks:** <Link any completed reviews or literature check; name what is pending.>
```

Use `Verified` once both mathematical reviews and the source and literature checks are complete.

## Migration note for agents

The old results folder was migrated to short, per-question records in `results/records/`. The dossiers and evidence stayed in `problems/`. If a complete result has no record, first check for a record under another title, then create one from the dossier’s current proof, reviews and literature checks. Leave undocumented checks pending.

## Additional established partial results

### Consecutive-prime-block determinant: opposite-sign residual

**Status:** rigorous partial reduction; not a complete solution or exclusion.

For the exact-order opposite-sign pair with q-p=2e, the quadratic-character analysis forces e=-t (mod 4) and k=0 or 3 (mod 4), where p=1+2ek and q=1+2e(k+1). The selected endpoint is a quartic-residue prime for 2, hence has a representation x^2+64y^2; when 8 divides the corresponding exponent parameter, the octic criterion strengthens this to x^2+256y^2. The complementary factors have an exact mod-8 table and an affine reduction n=ap+2tk, m=aq+2t(k+1), with a mod 8 fixed by the sign/index case, 2^e=apq+t((k+1)p+kq), and a uniquely fixed modulo 8e by the additional congruence. The affine formulas exactly parametrize the positive odd solutions of the linear determinant equation; the power identity is the remaining constraint. The half-difference r=(m-n)/2 also gives the unimodular relation rp-en=t. These conditions narrow the residual but do not rule out a prime pair.

Proof and precise assumptions: [problem investigation](../problems/consecutive-prime-block-determinants/im-results/quadratic-character-sign-lock-agent14.md). Reproducible checks: [Python](../problems/consecutive-prime-block-determinants/sims/check_sign_lock_agent14.py), [Lean](../problems/consecutive-prime-block-determinants/sims/SignLockResidues.lean). Independent review is pending. The verified complete-solution count is unchanged.
