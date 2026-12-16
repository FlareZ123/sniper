# Sniper results

## Important partial results

- **Gardner cube–ball ratio Q(n,p), author-level theorem; independent verification pending.** For n>=3, Q(n,p)<1 whenever p>=117n; for n>=6 the stronger threshold p>=64n holds. This improves the general sufficient ranges and adds explicit Hadamard refinements: p>=84 for n=4 and p>=15n for every power of two n>=8. The paper separately settles Problem 6.1 in Proposition 6.8; the full cube–ball comparison remains unresolved. The proof uses the inherited determinant/volume estimate, exact low-dimensional radial bounds, and the two-step volume recurrence. See [the complete derivation and scope](../problems/gardner-centroid-cube-ball/im-results/optimized-large-p-agent36.md), [strict Lean arithmetic checks](../problems/gardner-centroid-cube-ball/sims/LargeP64.lean), and [exact rational regression](../problems/gardner-centroid-cube-ball/sims/test_large_p64.py). The analytic argument is not fully formalized and the result is not internally verified; no complete-solution count change.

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

In the smooth-quartic, pairwise-coprime common-septic lane, the A51/A16/A76 analysis yields \(H_2+\Lambda\le(5,3,3,3,2)\), distinct repeated support degree \(D-H_2\ge(11,13,13,13,14)\), and per-partition repeated excess \(D_s\ge(2,3,3,3,4)\) for pair-only contact \(k=12,\ldots,16\). The polar-cubic flex bound sharpens to at most four flex tangents through a point on a smooth plane quartic; its extremal case would give a cyclic degree-three cover whose deck transformations both fix and freely act on the unramified point. Consequently \(N_1\le4+\lfloor(16-k)/3\rfloor\), and the no-repeated-through-point cubic-count contradictions have lower bounds \(N_3\ge(7,8,10,11,12)\) against upper bounds \((4,3,2,2,0)\). A repeated component through the pair-only point is therefore forced for every \(k=12,\ldots,16\). At \(k=16\), its weighted contact is at least 12; all repeated through-point components cannot be transverse lines, so either a common hyperflex line or a component of degree at least two occurs. Each component of degree \(c\) and multiplicity \(r\) satisfies \((r-1)c\le7\), \((r-2)c\le2\), and its contact orders with both coefficient quartics are congruent to \(c\) modulo \(3\). If the exceptional component is a common hyperflex line of multiplicity \(r\), then the quartic pencil contains \(R^4\) and \(R^r\mid A_j-\mu A_i\), as derived in the supporting note.

This remains a provisional author-level partial result, not a complete solution or independently verified theorem. The repeated-component alternatives have not been eliminated or fully classified. The exact k=16 arithmetic enumeration has 53 factorization states and 290 local patterns under the necessary budgets; it is not a geometric realizability test. No complete-solution count changes. See [problem synthesis](../problems/dao-four-cubes-membership/README.md) and [supporting derivation](../problems/dao-four-cubes-membership/im-results/pair-only-degree-budget-agent51.md).


## Important partial investigation: P4 plus one isolated vertex

- **Status:** Open; not a complete solution and not counted in the verified solution total.
- **Structural reductions:** Any finite induced-saturated host for H=P4 ⊔ K1 would be connected and contain a dominating induced P4. A minimum-order host must be prime: the only proper nontrivial module of H is its P4 component, and any proper module in a minimum host yields either a smaller H-host or a forbidden finite P4-host. Every nonedge in a host must have a common nonneighbor. Complementing to the gem shows that a minimum-order co-gem host would satisfy Δ(G) ≤ n−4, analytically excluding n=5,6; exact enumeration also excludes n=7. The prime-reduction argument generalizes to H=F ⊔ K1 when F is connected, prime, and has no finite F-induced-saturated host.
- **Finite evidence:** Exhaustive labeled census finds no hosts on 5, 6, or 7 vertices (H-free counts 964, 25,376, and 1,112,480). An independent naive Python check reproduces the n=5 and n=6 counts.
- **Unresolved case:** Exclude or construct a connected prime H-free graph containing a dominating P4 that satisfies every edge- and nonedge-toggle witness condition.
- **Research note and reproducible code:** [problem synthesis](../problems/finite-induced-saturation-flip/README.md), [structural proof and census](../problems/finite-induced-saturation-flip/im-results/p4-plus-isolate-agent6.md), [C++ census](../problems/finite-induced-saturation-flip/sims/p4_plus_isolate_census_agent6.cpp), and [regression test](../problems/finite-induced-saturation-flip/sims/test_p4_plus_isolate_census_agent6.py).
