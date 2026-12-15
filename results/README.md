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

## Established partial results

### Awan binomial-four pair-sum problem: local prime rigidity

Let \(A(n)=n^2+5n+5\) and \(B(n)=\binom{n+4}{4}\), so \(A(n)^2=24B(n)+1\). For odd primes \(p\), the local equation
\[
A(a)^2+A(b)^2\equiv2\pmod p
\]
forces both squares to be 1 exactly for \(p\in\{3,5,7,11,13\}\). The proof combines exact finite residue checks for the five rigid primes, explicit counter-witnesses for every prime 17 through 67, and a smooth genus-three projective quartic with the Hasse-Weil bound for all \(p\ge71\). For each rigid prime, simple-root Hensel lifting shows that modulo \(p^k\) the complete square-residue solution set is \((1+pt,1-pt)\); for \(p\ge17\), smoothness lifts nontrivial mod-p points to every prime power. Thus, among odd primes, only the first-level mod-p equations for the five rigid primes impose index residue classes.

This local theorem gives the exact index restriction on levels divisible by \(1001=7\cdot11\cdot13\): all represented indices lie in 64 CRT classes modulo 1001. Three exact double levels at heights 50,000, 150,000, and 250,000 survive all these restrictions, with primitive rotations \((1001,159)\), \((40593,5668)\), and \((276815,64681)\). A reproducible exhaustive census of 63,874,800 pair sums in the larger 1001-divisible superset at height 250,000 finds no triple there; this is finite evidence, not a uniform multiplicity proof.

Status: author-established partial theorem; independent review is pending, and this is not a complete solution. Detailed proof, exact witnesses, and reproducible Python/C++ checks: [local-prime classification and collision dossier](../problems/awan-sumset-popularity/im-results/local-prime-rigidity-classification-agent63.md). The five finite rigid cases are also kernel-checked in [Lean](../problems/awan-sumset-popularity/sims/AwanLocalPrimeSmall.lean). The global uniform-multiplicity question remains open.


### Ripà MO432645 — structural restriction on 22-link coverings (partial result)

For a hypothetical 22-link covering of the 4×4×4 grid, let s count links containing exactly one grid point and e count links containing none. The exact three-unit deficit identity yields **s+2e≤3**. If equality holds, every other deficit term vanishes: high-run capacity defects, the separator defect, and component overlap are all zero. This is a rigorous restriction, not a resolution of the original question. The derivation is in [the problem dossier](../problems/ripa-cubic-covering-trail/im-results/outer-face-obstruction-and-capacity.md), with arithmetic formalization in [RipaCapacity.lean](../problems/ripa-cubic-covering-trail/sims/RipaCapacity.lean). The exact search restricted to links containing at least two grid points is ongoing; singleton/empty-link cases remain open.

## C6-saturation: short-chain rank reduction


#### Agent 30 short-chain rank reduction (provisional)

For the loopless irreducible suppressed 2-core kernel, let (b,m) be its vertex and edge counts, (r=m-b+1) its cycle rank, (s=2m-3b=sum_v(\deg_K(v)-3)) its degree excess, (t) the number of internal degree-two chain vertices, and \(\ell\) the number of leaf supports. The exact defect identity is
\[
D=3r-n=r+s+2-t-\ell.
\]
Hence (D\le1) requires (t+\ell\ge r+s+1); proving (t+\ell\le r+s) would exclude the remaining low-defect case. This is an exact accounting identity, not a proof of the desired inequality.

For distinct maximal chains (P=x\ldots y) and (Q=u\ldots v), saturation of any pair of their internal vertices forces a simple outside endpoint path of length (5-d_P-d_Q) for at least one endpoint pair. In particular, 2/2 chain pairs require a 3-path between some endpoint pair; 2/3 pairs require a 2- or 3-path; and 3/3 pairs require a 1-, 2-, or 3-path. The unresolved step is a cycle-space rank/degree-excess bound handling cyclic predecessor dependencies, shared-endpoint spokes, length-three witness overlaps, and leaf supports.

Supporting derivation and exact predecessor conditions: [short-chain predecessor note](../problems/c6-saturation/im-results/short-chain-predecessor-agent30.md). The arithmetic identity and its defect implications are kernel-checked in [Lean](../problems/c6-saturation/im-results/short-chain-defect-invariant-agent30.lean). No complete solution is claimed.


## Important partial research

### Cograph induced-subgraph polynomial

The open cograph reconstruction question now has an exact exhaustive computational extension through 15 vertices: all 1,399,068 unlabeled cographs of order 15 have distinct polynomials. Any counterexample must have at least 16 vertices. This is finite evidence, not an all-order solution; the problem remains open. See [the problem dossier](../problems/induced-subgraph-polynomial-cographs/README.md) for the source statement, methods, reproducible code, structural reductions, and unresolved proof obligations.
## Davenport `C_6^5`: exact quotient-stage structure (partial)

For the canonical rank-three `(3,2,2)` placement, the twelve quotient-only identities admit a symmetric-square reduction. With `q(a,b)=(a_1b_1,a_2b_2,a_1b_2+a_2b_1)` and `B(u,v)=u_1v_2+u_2v_1+u_3v_3`, the four-form factorization is kernel-checked in `problems/davenport-c6-rank5/sims/SymmetricSquare152.lean`. The ordered six-tuple census compresses to 56 `(c,q)` keys and 144 compatible unordered key pairs; restoring scalar histograms and orientations gives exactly 50,932,800 ordered candidates. The `GL_2(3)` orbit structure, pair-fiber sizes, and 72/72 compatibility edge counts are kernel-checked in `SymmetricSquareOrbits152.lean`.

This is an exact compression of the twelve quotient-only equations, not an exclusion or a complete solution: the other 180 position-sensitive cross-socle identities and the 216-by-51 lift system remain open. Full evidence and reproduction are in `problems/davenport-c6-rank5/README.md` and `im-results/quotient-322-agent152.md`.
