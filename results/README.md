# Sniper results

## Significant partial results

- **Odd-degree locally regular targets:** If a strongly regular target H and its complement both have interior local degrees, and at least one of k or k̄ is odd, the two-sided neighborhood degree interval and the odd-order pair-deletion obstruction rule out a host on h+4 vertices. Every finite induced-saturated host therefore has at least h+5 vertices. Supporting proof: `problems/finite-induced-saturation-flip/im-results/pair-deletion-neighborhood-classification-agent3.md`.
- **4×4 rook graph R₄ (SRG(16,6,2,2)):** Every finite induced-saturated host has at least 22 vertices. Order 20 is excluded by the two-sided degree interval and odd-degree complement obstruction. Order 21 is excluded because exhaustive classification of the 8-vertex local extension forces every host neighborhood to be 2K₄; this would make the host the line graph of a simple 5-regular graph with 21 edges, impossible by the handshaking lemma. Reproduction: `problems/finite-induced-saturation-flip/sims/test_rook_local_extension3.py`. This is a lower bound, not a proof that a finite host exists.


> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1488 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 241 |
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


## Candidate results awaiting independent verification

- [Gaussian visibility gradient-law counterexample](records/gaussian-visibility-gradient-law.md) — candidate, not verified: the explicit finite-frequency counterexample is mathematically accepted on the current main revision (with the Borel endpoint correction applied); a separate ergodic all-dimensional construction now has full-rank one-point gradient law N(0,I_n) and is awaiting independent review. External novelty remains on hold; verified solution count unchanged.
- [Caterpillar PS4 reconstruction — exact dense-spine valuation and leading coefficient](../problems/caterpillar-ps4-reconstruction/results/dense-cross-spine-exact-valuation-agent6.md)
