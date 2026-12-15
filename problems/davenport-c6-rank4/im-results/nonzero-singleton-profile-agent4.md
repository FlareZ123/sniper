# Nonzero-singleton exclusion for 30 Davenport mass-(p+1) placements (Agent 4)

**Conditional author-level partial theorem, 15 December 2026.** This extends the six-exception/four-mark mass-(p+1) analysis in the Davenport (C_6^4) dossier. It does not settle the original Davenport constant, close the full six-singleton frontier, or change the verified-solution count. Independent review is pending.

## Statement

Assume the inherited family-B, four-mark mass-((p+1)), six-exception reduction for (p\ge 11), including the binary minimum-Fourier-orbit identity and the two positive common-fiber masses whose sum is (p-1). Let (E) be one of
[
(4,5,6,8),\ (4,5,8,10),\ (4,5,8,12),\ (4,5,8,14).
]
Choose an ordered placement of two common fibers (Csubset E), a singleton type (S\in E\setminus C), and the remaining five-position fiber type (F\in E\setminus(C\cup\{S\})).

For **30 of the 48** such ordered placements, the nonzero-singleton branch is impossible whenever the five projected positions in type (F) have maximum multiplicity at most two. The exact covered placements and their certificates are listed below. The other 18 ordered placements are not covered by this certificate.

## Exact binary certificates

Encode a character by (w\in\mathbb F_2^4\), with type (g\in\{4,\ldots,15\}) hit when (w\cdot g=1). **Profile-search scope.** There are 252 possible positive sets P for each ordered placement, hence 12,096 candidates total. The 30 profiles tabulated here are a verified sufficient subfamily; each has exactly three zero-gap characters. The Python checker now exhausts all 12,096 candidates without imposing an exact zero-gap-count restriction and reports how many valid profiles and placements it finds. Until that broader replay completes, the 18 triples listed below mean only “not covered by the selected 30-profile table”; they are not claimed to be impossible for every profile in this shift family. No statement about other shift families is intended. The 18 currently uncovered triples (C,S,F) are:
- E=(4,5,6,8): ({4,5},8,6), ({4,5},6,8), ({4,6},8,5), ({4,6},5,8), ({5,6},8,4), ({5,6},4,8).
- E=(4,5,8,10): ({4,5},8,10), ({4,5},10,8), ({8,10},4,5), ({8,10},5,4).
- E=(4,5,8,12): ({4,5},8,12), ({4,5},12,8), ({5,8},12,4), ({5,8},4,12), ({5,12},8,4), ({5,12},4,8).
- E=(4,5,8,14): ({4,5},8,14), ({4,5},14,8).

For each row, set (delta_g=-1) on the common pair (C), (+1) on the five types (P), and (0) elsewhere.

| Shape (E) | Common (C) | Singleton (S) | Five-fiber (F) | (P=\{g:\delta_g=1\}) |
|---|---|---:|---:|---|
| (4,5,6,8) | {4,8} | 5 | 6 | {7,11,12,13,14} |
| (4,5,6,8) | {4,8} | 6 | 5 | {7,11,12,13,14} |
| (4,5,6,8) | {5,8} | 4 | 6 | {7,10,12,13,14} |
| (4,5,6,8) | {5,8} | 6 | 4 | {7,10,12,13,14} |
| (4,5,6,8) | {6,8} | 4 | 5 | {7,9,12,13,14} |
| (4,5,6,8) | {6,8} | 5 | 4 | {7,9,12,13,14} |
| (4,5,8,10) | {4,8} | 10 | 5 | {7,11,12,13,14} |
| (4,5,8,10) | {4,8} | 5 | 10 | {7,11,12,13,14} |
| (4,5,8,10) | {4,10} | 8 | 5 | {7,9,12,14,15} |
| (4,5,8,10) | {4,10} | 5 | 8 | {7,9,12,14,15} |
| (4,5,8,10) | {5,8} | 10 | 4 | {6,11,12,13,15} |
| (4,5,8,10) | {5,8} | 4 | 10 | {6,11,12,13,15} |
| (4,5,8,10) | {5,10} | 8 | 4 | {6,9,13,14,15} |
| (4,5,8,10) | {5,10} | 4 | 8 | {6,9,13,14,15} |
| (4,5,8,12) | {4,8} | 12 | 5 | {5,9,12,14,15} |
| (4,5,8,12) | {4,8} | 5 | 12 | {5,9,12,14,15} |
| (4,5,8,12) | {4,12} | 8 | 5 | {5,8,10,11,13} |
| (4,5,8,12) | {4,12} | 5 | 8 | {5,8,10,11,13} |
| (4,5,8,12) | {8,12} | 4 | 5 | {4,5,6,11,15} |
| (4,5,8,12) | {8,12} | 5 | 4 | {4,5,6,11,15} |
| (4,5,8,14) | {4,8} | 5 | 14 | {7,11,12,13,14} |
| (4,5,8,14) | {4,8} | 14 | 5 | {7,11,12,13,14} |
| (4,5,8,14) | {4,14} | 8 | 5 | {7,8,10,11,13} |
| (4,5,8,14) | {4,14} | 5 | 8 | {7,8,10,11,13} |
| (4,5,8,14) | {5,8} | 4 | 14 | {7,10,12,13,14} |
| (4,5,8,14) | {5,8} | 14 | 4 | {7,10,12,13,14} |
| (4,5,8,14) | {5,14} | 8 | 4 | {7,8,10,11,12} |
| (4,5,8,14) | {5,14} | 4 | 8 | {7,8,10,11,12} |
| (4,5,8,14) | {8,14} | 4 | 5 | {4,5,6,9,15} |
| (4,5,8,14) | {8,14} | 5 | 4 | {4,5,6,9,15} |

For each row,
[
\sum_{g=4}^{15}\delta_g=3,\qquad
\operatorname{gap}(w)=\sum_{g:w\cdot g=1}(1-2\delta_g)\ge0
\quad(w\in\mathbb F_2^4).
]
Each profile has exactly three zero-gap characters. Every zero-gap character avoids both common fibers and **never hits both** exceptional fibers (S,F). Thus in each zero-gap term at most one exceptional fiber is active. There are 30 distinct ordered placements and 480 checked character gaps.

The [exact Python checker](../sims/agent4_nonzero_singleton_profiles.py) independently enumerates all 480 gaps. The [Lean kernel certificate](../sims/NonzeroSingleton4.lean) checks the profile count, placement partition, all gap inequalities, the common-fiber avoidance, the exceptional non-coincidence condition, and the exact zero-gap support size using `--trust=0 --error=hasSorry -DwarningAsError=true`. These certificates prove the finite binary profile statement, not the Fourier reduction.

## Mathematical deduction

Since the five projected values have multiplicity at most two, their multiplicity pattern is one of (1+1+1+1+1), (2+1+1+1), or (2+2+1). In each case partition the five positions into a triple with pairwise distinct projections and a pair with distinct projections.

For a distinct triple (x_1,x_2,x_3), the Vandermonde system
[
\sum_i\lambda_i=1,\quad
\sum_i\lambda_i x_i=0,\quad
\sum_i\lambda_i x_jx_k=0
\quad(\{i,j,k\}=\{1,2,3\})
]
has a unique solution over the field. It makes the weighted selected singleton (H)-only and the weighted complementary pair have exterior degree at most one. For a distinct pair (u,v), weights (\mu=u/(u-v)) and (1-\mu) make the weighted complementary singleton (H)-only. Multiplying these independent weights yields a normalized weighted family of two-position selections for which both the selected product and its three-position complement have exterior degree at most one. Exchanging selected and complementary products gives the same bound for baseline selections of size three.

Now take any zero-gap term in the inherited minimum-orbit Fourier identity. Neither common fiber is hit. At most one of the singleton and five-position fibers is hit:
- if only the singleton is hit, its one actual factor has exterior degree at most one;
- if only the five-position fiber is hit, apply the normalized weighted selection above, giving exterior degree at most one in either baseline orientation;
- if neither is hit, there is no exceptional contribution.

The common fibers contribute exterior degree at most
[
(m_{c_1}-1)+(m_{c_2}-1)=p-3.
]
Every unmarked actual label lies in (H), so unmarked hits contribute no exterior degree. Every weighted term therefore has total exterior degree at most (p-2). The coefficient functional extracting degree (p-1) vanishes, contradicting the inherited Fourier identity whose right-hand side is (1/2).

This is a conditional branch exclusion, not a proof of the whole mass-((p+1)) case. It does not cover the 18 other ordered placements, five-fiber multiplicity at least three, or the remaining 3+3/larger-exception branches; the inherited reduction still requires (p\ge11). The earlier full zero-projection-singleton exclusion remains a separate stronger result for that subcase.

## Reproduction

```bash
python3 problems/davenport-c6-rank4/sims/agent4_nonzero_singleton_profiles.py
lean --trust=0 --error=hasSorry -DwarningAsError=true problems/davenport-c6-rank4/sims/NonzeroSingleton4.lean
```

The Python and Lean checks are finite-certificate replays. The weighted-product and inherited Fourier arguments are mathematical proof obligations stated above and remain subject to independent review.
