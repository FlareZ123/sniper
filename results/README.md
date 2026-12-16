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

## Additional author-level partial results

**Agent 11 Gaussian–Pell CRT sieve (author-level partial; independent review pending):** For N=384D+7, inert primes p≡3,5 (mod 8) force even exponents and pin one index modulo p^(e/2); for m=12D+1, Gaussian inert primes similarly constrain both (2a+5)²−5 and (2b+5)²−5. Combining the two norms gives a partitioned CRT capacity for the far-deficit triangle. Examples: h=45,D=213696 has P=11,Q=19 and combined capacity 1; h=78,D=1960936 has the same products and combined capacity 1, uniquely selecting (45,78). Proof and reproducible regression: [problem synthesis](../problems/awan-sumset-popularity/README.md) and [proof note](../problems/awan-sumset-popularity/im-results/pell-inert-prime-pinning-agent11.md). The uniform O(1) problem remains open; this partial result does not increment the complete-solution count.

- **Kostochka cubic bipartite domination (partial result; not a full-conjecture solution):** The one-third domination bound is proved for components with no 4-cycle, exactly one 4-cycle, or exactly two 4-cycles sharing an edge. The proofs and supporting checks are in the [problem dossier](../problems/kostochka-cubic-bipartite-domination/README.md). Components with two vertex-disjoint 4-cycles or three or more 4-cycles remain open. This does not change the verified complete-solution count; independent audits of the new subcase proofs are pending.

## Significant partial results

### Dao four-cubes membership: pair-only long-chain reduction (provisional)

In the smooth-quartic, pairwise-coprime common-septic lane, the A51/A16/A76 analysis yields a sharper necessary budget for pair-only contact \(k=12,\ldots,16\): \(H_2+\Lambda\le(5,3,3,3,2)\), distinct repeated support degree \(D-H_2\ge(11,13,13,13,14)\), and per-partition repeated excess \(D_s\ge(2,3,3,3,4)\). For \(a=4,k=14\) and \(a=4,5,k=15,16\), a repeated component through the pair-only point is forced. The line-count bound is \(N_1\le11+\lfloor(16-k)/3\rfloor\), from the mod-\(3\) divisor congruence and the degree-\(12\) dual quartic; it leaves no repeated-free case for \(k=14,15,16\). If no repeated factor passes through \(p\), the remaining \(k=13\) case has one or two simple cubics through \(p\), while \(k=12\) has at most four. At \(k=16\), repeated components through \(p\) contribute at least \(4\) to the contact; each such component of degree \(c\) and multiplicity \(r\) also satisfies \((r-1)c\le7\), \((r-2)c\le2\), and its contact orders with both coefficient quartics are congruent to \(c\) modulo \(3\).

This is a provisional author-level partial result, not a complete solution or independently verified theorem. The local repeated component is not classified, and \(k=12,13\) are not fully resolved. No complete-solution count changes. See [problem synthesis](../problems/dao-four-cubes-membership/README.md) and [supporting derivation](../problems/dao-four-cubes-membership/im-results/pair-only-degree-budget-agent51.md).
