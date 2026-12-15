# Sniper results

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


## Highlighted candidate disproofs (not yet counted)

- [Hladký–Viswanathan Conjecture 16: weighted-edge-process hitting-time counterexample](records/graphon-weighted-edge-process-hitting-time.md) — a single strictly positive connected graphon gives a fixed-`K` failure event with limiting lower bound `e^-1/(K+1)! · (1-e^-1)^{binom(K+1,2)}`; the same construction covers every fixed `K≥1`. Three nonauthor identities have independently accepted/reconstructed the core argument, including the `K=1` extension. Status remains **candidate**, not an internally verified novel solution, pending external priority clearance; the verified-solution count is unchanged.


## Significant partial results

### Dimension-eleven bivector-valued cross products

No complete dimension-eleven classification or solution has been established; the verified distinct complete-solution count is unchanged. The following rigorous exclusions materially narrow the first-contraction search. For a hypothetical 11D BVCP 4-form \(F\), a first contraction \(\beta=i_{e_*}F|_{e_*^\perp}\) must be balanced and satisfy \(\|\beta\|_*^2\le11/18\).

- **All signed K5-triangle supports excluded.** On the ten-dimensional edge space of \(K_5\), every signing of the ten triangle terms with coefficient magnitude \(1/\sqrt3\) is balanced and has comass squared at least \(2/3\). A positive Pasch subsystem exists by a five-set sign-product parity argument, giving the explicit witness. Hence none can be an 11D first contraction. See [problem synthesis](../problems/bivector-cross-product-spectrum/README.md) and [full proof](../problems/bivector-cross-product-spectrum/im-results/k5-triangle-comass-obstruction-agent34.md).
- **All signed cyclic \(10_3\) supports excluded.** The lines \(\{i,i+1,i+3\}\) modulo ten define a balanced form; every signing is diagonally equivalent to the all-positive representative. Its 330-by-210 mixed alternation matrix has exact rational rank 209, with kernel spanned by the Jacobiator. Two pair-norm equations force incompatible values \(t^2=1/4\) and \(t^2=2/9\), so no extension exists. See the [full proof and exact checker](../problems/bivector-cross-product-spectrum/im-results/cyclic-10_3-extension-obstruction-agent34.md).

These are support-family exclusions, not a proof of dimension-eleven nonexistence: arbitrary balanced 3-forms on \(\mathbb R^{10}\) remain unclassified. The reusable local Pasch comass witness is documented in the K5 proof.
