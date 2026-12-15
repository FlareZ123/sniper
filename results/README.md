# Sniper results

## Regular-tournament transitive-triple reconfiguration (partial results)

- **Disproof of proposed strong-connectivity extension:** a regular tournament of order 9 has a proper nine-state outgoing-closed set in its transitive-triple token-sliding graph. The exact matrix, complete outgoing-move certificate, and Lean proof are in [the problem dossier](../problems/regular-tournament-acyclic-triples/README.md). This was a proposed companion question, not a problem stated by the motivating paper; it does not increment the solved-original-problem count. The witness contains D4, so it is outside the D4-free class treated by the source.
- **General local-degree theorem:** for any tournament and transitive triple S with source a and sink c, d^+(S)>=d_T^+(a)-2 and d^-(S)>=d_T^-(c)-2; the regular-order corollary is (n-5)/2. See the [proof](../problems/regular-tournament-acyclic-triples/im-results/regular-tournament-state-degree-bound-agent124.md) and [Lean local-move lemma](../problems/regular-tournament-acyclic-triples/sims/RegularTournamentLocalMoveLemma124.lean). The order-9 outgoing-closed set attains the outdegree bound.
- The earlier source/sink escape lemma and undirected diameter-at-most-three theorem remain valid; neither implies directed strong connectivity.

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1459 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 233 |
| Internally verified solutions | 1459 |

[Browse result records](records/) · [Browse all problem dossiers](../problems/)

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

## Overpartition missing-integer dyadic residual

**Status: active partial result; no complete solution claimed.** Agent 48 established a sign-sensitive activation-threshold reduction for the odd-ray determinant layers. For each fixed tuple/allocation the normalized cone margin is strictly increasing in q, with a unique threshold exactly when \(D=2(c2^i)^2-b^2>0\). A uniform estimate proves every stable allocation is active by \(q=3r\); therefore the growing-block cancellation extends through \(r\le\lfloor m/4\rfloor\), improving the previous \(3r+7\) cutoff. The bound is within one layer of optimal: at \(r=2\), \((x,c,a,b,i)=(9,1,1,5,2)\) has threshold \(5=3r-1\), so \(q\ge3r-2\) is false.

Modulo two, each complete eight-layer window is determined only by thresholds at \(Q+1,Q+3,Q+5,Q+7\); a truncated top window depends only on thresholds no larger than its length and of matching parity. This is an exact reparameterization, not a proof that the remaining moving threshold mass cancels. The unresolved obligation is to evaluate or pair that mass. The investigation remains open under [Issue #6070](https://github.com/FlareZ123/sniper/issues/6070).

Evidence and limitations: exact integer diagnostics through \(r\le8\) enumerate 9,623 signed tuples, 17,505 allocations, and 3,121 thresholds, checking 216 full and 232 truncated windows with the \(3r\) cutoff. Lean kernel-checks the natural-number parity weights, the even-\(z\)/odd-\(b\) gap congruence, and the sharpness-witness square comparisons. The real-inequality proof of the cutoff remains in the manuscript and awaits independent review; this is not an internally verified complete solution.

Details: [problem synthesis](../problems/overpartition-missing-integer-dyadic/README.md), [activation-threshold proof and residual formula](../problems/overpartition-missing-integer-dyadic/im-results/activation-threshold-agent48.md), [exact diagnostic](../problems/overpartition-missing-integer-dyadic/sims/activation_threshold48.py), [Lean lemmas](../problems/overpartition-missing-integer-dyadic/sims/ActivationWindow48.lean).
