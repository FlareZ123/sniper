# Sniper results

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
