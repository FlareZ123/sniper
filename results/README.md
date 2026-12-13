# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1271 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 214 |
| Internally verified solutions | 1271 |

[Browse result records](records/) · [Browse all problem dossiers](../problems/)


## When to create or update a record

### Gaussian lattice Bernstein — four-atom critical-cluster reduction

**Established conditional partial theorem (Agent 30, 2026-12-13; independent review pending).** For four distinct dyadic Gaussian widths (2^{m_1}>cdots>2^{m_4}), if a signed mixture on an odd-denominator center lattice annihilates moments 0 through 4, then every non-co-centered configuration has normalized-center valuations (u_2=(m_2-m_4)+u_4) and (u_3=(m_3-m_4)+u_4). Its fifth moment is necessarily nonzero; for the even-row cofactor normalization its exact valuation is (2m_2+4m_3+5m_4+u_4-5). The proof and Lean arithmetic core are linked from [the problem synthesis](../problems/gaussian-lattice-bernstein/README.md) and [the full derivation](../problems/gaussian-lattice-bernstein/im-results/critical-four-atom-2adic-hierarchy-agent30.md). This narrows the asymmetric five-atom (K=5) frontier to five distinct widths and an all-distinct four-atom critical component. It does **not** establish existence or nonexistence of the rational four-atom configuration, and the asymptotic-cluster-to-exact-configuration step remains open.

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

