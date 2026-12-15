# Sniper results

<!-- agent102-pure-cube-s1 -->
### Awan sumset-popularity: new partial obstruction

New conditional Awan reduction ((n=5)): in the (S_1\ne0), (r_{\rm pair}\ge1) pure-cube leading-factor case, exact coefficient comparison and area contraction force \(\mathscr A(S_1)=174r^2\) and the additional divisibility \(r\mid105\,\operatorname{content}(S_1)^4\). This narrows but does not close the residual; (r_{\rm pair}=0), (S_1=0), and the exceptional area/content cases remain open. Derivation: `problems/awan-sumset-popularity/im-results/pure-cube-s1-area-obstruction-agent102.md`.
<!-- /agent102-pure-cube-s1 -->


> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1485 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 233 |
| Internally verified solutions | 1485 |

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
## Candidate result awaiting final novelty assessment

### Qi–Li Problem 2.2 — global phase classification

**Status:** internally verified candidate; novelty assessment pending; not included in the distinct complete-solution count.

The literal three-regime request is impossible because (u_\tau'(x)>0) on ((0,2)) for every (\tau\ge0), ruling out global decrease. The replacement classification is governed by the unique minimum (T=\min\Theta): strict increase for (\tau\le T), one degenerate stationary point at (T), and exactly two simple stationary points for every (\tau>T). The 2017 follow-up already reports increase through (\tau=25) and a numerical threshold in ((212,213)); the candidate contribution is the rigorous global classification, not the first counterexample or numerical estimate.

Independent review accepted the proof after correcting the displayed tail numerator to (p=2hv-yK(2v+K)); the exact interval verifier already uses that expression. Additional asymptotics describe both critical branches:
- upper branch: (x_+=\lambda Z(u)+W(u)+\lambda^{-1}V(u)+O(\lambda^{-2}));
- lower branch: (x_-=a+\frac{(2a+1)a(a-1)L(a)}{2J'(a)}\tau^{-1}+O(\tau^{-2})).

Problem dossier: [Qi–Li monotonicity transition](../problems/qi-li-gamma-monotonicity-transition/README.md). Independent review and supporting derivations are linked from that dossier.

