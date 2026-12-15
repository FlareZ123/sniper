# Nonzero-singleton exclusion for 30 Davenport mass-(p+1) placements (Agent 4)

**Conditional author-level partial theorem, 15 December 2026.** This extends the six-exception/four-mark mass-(p+1) analysis in the Davenport (C_6^4) dossier. It does not settle the original Davenport constant, close the full six-singleton frontier, or change the verified-solution count. Independent review is pending.

## Statement

Assume the inherited family-B, four-mark mass-((p+1)), six-exception reduction for (p\ge 11), including the binary minimum-Fourier-orbit identity and the two positive common-fiber masses whose sum is (p-1). Let (E) be one of
[
(4,5,6,8),\ (4,5,8,10),\ (4,5,8,12),\ (4,5,8,14).
]
Choose an ordered placement of two common fibers (Csubset E), a singleton type (S\in E\setminus C), and the remaining five-position fiber type (F\in E\setminus(C\cup\{S\})).

For **30 of the 48** such ordered placements, the nonzero-singleton branch is impossible whenever the five projected positions in type (F) have maximum multiplicity at most two. The exact covered placements and their certificates are listed below. The remaining placements are classified by the integral and rational profile certificates below.

## Exact binary certificates

Encode a character by (w\in\mathbb F_2^4\), with type (g\in\{4,\ldots,15\}) hit when (w\cdot g=1). **Profile-search scope.** There are 252 possible positive sets P for each ordered placement, hence 12,096 candidates total. The 30 profiles tabulated here are a verified sufficient subfamily; each has exactly three zero-gap characters. The exact binary Python checker exhausts all 12,096 0/1 candidates and finds 42 integral certificates covering exactly 30 ordered placements. A second exact search over all 96,096 nonnegative integer compositions of 5 across the ten noncommon types also finds exactly 42 certificates on the same 30 placements; thus allowing integer coefficients larger than one creates no new feasible placement. The remaining 18 are not covered by an integral profile in this shift family. The exact rational relaxation below further separates these into four half-integral feasible placements and fourteen dual-obstructed placements. No statement about other shift families is intended. The 18 placements not covered by the 30 integral certificates are classified by the auxiliary rational relaxation below: four are half-integrally feasible and fourteen are ruled out by exact dual certificates.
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

## Signed affine incidence cancellation: a candidate bridge

For each of the two fractional-only placement classes, there is an exact signed affine combination of ordinary five-subset profiles \(P\). The coefficients \(c_P\in\frac12\mathbb Z\) sum to \(1\), and their marginals reproduce the fractional shift vector: \(\sum_{P\ni g}c_P=\delta_g\). More strongly, for every forbidden character \(w\),
\[
\sum_{P:\,\operatorname{gap}_P(w)=0}c_P=0.
\]
The first combination (common pair \(C=\{5,8\}\)) has 14 nonzero terms; the second (\(C=\{5,12\}\)) has 16. The exact signed coefficients are tabulated in [the dedicated affine-cancellation certificate](affine-profile-cancellation-agent4.md) and checked by the Python and Lean certificates. Python and Lean also verify that the signed affine combination reproduces every one of the 16 fractional gap values, in addition to the marginal equations and every forbidden-character cancellation.

This gives an incidence-level cancellation of unsafe zero-gap characters while preserving a common \(1/2\) right-hand side, provided the minimum-orbit identities for the constituent \(P\)'s can be combined linearly. It is not yet a proof that the corresponding exterior-algebra products cancel: the high-degree term for a fixed \(w\) may carry a \(P\)-dependent product of \(H\)-only factors. The remaining bridge can be isolated as a finite linear-algebra problem: if the unsafe top-degree term factors as \(\alpha_P E_w\Omega\), normalized cancellation exists exactly when \((1/\alpha_P)_P\) is outside the row space of the forbidden-incidence matrix. A same-incidence-pattern pair with distinct \(\alpha\) is sufficient. The exact criterion and caveat are recorded in [the affine-cancellation certificate](affine-profile-cancellation-agent4.md). Until then, this is a rigorous combinatorial certificate and a concrete route, not a Davenport exclusion.

## Exact rational relaxation and dual classification

Relax the integral profile search by fixing \(\delta_g=-1\) on the common pair \(C\), allowing arbitrary rational \(\delta_g\ge0\) on the other ten types, and imposing \(\sum_{g\notin C}\delta_g=5\). For \(H_w=\{g:w\cdot g=1\}\), put
\[
b_w=|H_w|/2+|H_w\cap C|.
\]
The gap condition is \(\sum_{g\in H_w\setminus C}\delta_g\le b_w\). Require a strict margin \(\varepsilon>0\) on every forbidden character (one hitting \(C\), or hitting both \(S\) and \(F\)); equivalently add \(\varepsilon/2\) to the left side of each such constraint.

The exact classification is **34 strictly feasible placements and 14 infeasible placements**:
- The existing 30 integral placements are the complete integer-feasible set: exhaustive enumeration of all 96,096 nonnegative integer compositions of 5 over the ten noncommon types finds exactly 42 valid vectors, all on those same 30 placements. The four fractional-only placements below therefore cannot be repaired by allowing larger nonnegative integer shifts.
- Four further placements in \(E=(4,5,8,12)\) have half-integral witnesses. For \(C=\{5,8\}\), put \(\delta_g=1/2\) for \(g\in\{6,7,10,11,12,14,15\}\), \(\delta_{13}=3/2\), and zero elsewhere outside \(C\). This works for either ordering of \((S,F)=(4,12)\). For \(C=\{5,12\}\), put \(\delta_g=1/2\) for \(g\in\{6,7,8,10,11,14,15\}\), \(\delta_9=3/2\), and zero elsewhere outside \(C\); this works for either ordering of \((S,F)=(4,8)\). In each case all gaps are nonnegative and every forbidden gap is at least \(2\). In fact each of these four witnesses is LP-optimal with margin exactly \(2\). For \(C=\{5,8\}\), use the four-row dual support \(W=\{1,3,5,7\}\); for \(C=\{5,12\}\), use \(W=\{1,3,13,15\}\). In either case all four rows are forbidden, every noncommon type is hit by at least two rows, and \(\sum_{w\in W}b_w=14\). Summing the four constraints and subtracting \(2(\sum\delta_g-5)=0\) gives \(2\varepsilon\le14-10=4\), hence \(\varepsilon\le2\). The displayed primal witnesses attain this bound.
- The remaining 14 placements have the following sparse dual certificates. Each row gives \(C\), the three characters \(W\), and multiplier \(\lambda\); both orders of the two remaining shape elements as \((S,F)\) are covered.

| \(E\) | \(C\) | \(W\) | \(\lambda\) |
|---|---|---|---:|
| (4,5,6,8) | {4,5} | {2,8,10} | 2 |
| (4,5,6,8) | {4,6} | {1,8,9} | 2 |
| (4,5,6,8) | {5,6} | {7,8,15} | 2 |
| (4,5,8,10) | {4,5} | {2,8,10} | 2 |
| (4,5,8,10) | {8,10} | {1,4,5} | 2 |
| (4,5,8,12) | {4,5} | {2,8,10} | 1 |
| (4,5,8,14) | {4,5} | {2,8,10} | 2 |

For each row, every \(g\notin C\) is hit by at least two members of \(W\), \(\sum_{w\in W}b_w=10\), and \(\lambda |W\cap F_{\rm bad}|/2\ge1\), where \(F_{\rm bad}\) is the forbidden-character set. Multiply the corresponding LP inequalities by \(\lambda\), sum over \(W\), and subtract \(2\lambda(\sum_{g\notin C}\delta_g-5)=0\). Every coefficient of \(\delta_g\) is nonnegative, the coefficient of \(\varepsilon\) is at least one, and the right-hand side is \(10\lambda-10\lambda=0\). Hence \(\varepsilon\le0\), proving infeasibility for these fourteen placements.

The pure-Python verifier checks the 30 integral profiles, four half-integral primal witnesses, fourteen exact dual certificates, and the disjoint exhaustive partition of all 48 placements. ProfileLPAgent4.lean kernel-checks all four primal and fourteen dual certificate predicates with the strict Lean trust and sorry checks.

## Signed affine incidence cancellation: a candidate bridge

For each of the two fractional-only placement classes, there is now an exact signed affine combination of ordinary five-subset profiles \(P\). The coefficients \(c_P\in\frac12\mathbb Z\) sum to \(1\), and their marginals reproduce the fractional shift vector: \(\sum_{P\ni g}c_P=\delta_g\). More strongly, for every forbidden character \(w\),
\[
\sum_{P:\,\operatorname{gap}_P(w)=0}c_P=0.
\]
The first combination (common pair \(C=\{5,8\}\)) has 14 nonzero terms; the second (\(C=\{5,12\}\)) has 16. The exact signed coefficients are embedded in the Python and Lean certificates. Lean checks the marginal equations and every forbidden-character cancellation.

This gives an incidence-level cancellation of unsafe zero-gap characters while preserving a common \(1/2\) right-hand side, provided the minimum-orbit identities for the constituent \(P\)'s can be combined linearly. It is not yet a proof that the corresponding exterior-algebra products cancel: the high-degree term for a fixed \(w\) may carry a \(P\)-dependent product of \(H\)-only factors. The remaining bridge is to show that this factor is common up to a normalizable scalar (or to solve the stronger product-valued cancellation system using the actual-position weights). Until then, this is a rigorous combinatorial certificate and a concrete route, not a Davenport exclusion.

**Scope warning.** This is an exact classification of the stated auxiliary profile relaxation. The four half-integral points are not yet imported into the Fourier/exterior-degree proof: the weighted-product construction must be generalized to justify arbitrary rational shifts. Thus the original mathematical exclusion remains established for the 30 integral placements only. The remaining 14 placements are impossible for this entire relaxation, not automatically for the original Fourier problem. The inherited \(p\ge11\) hypotheses, five-fiber multiplicity-at-most-two condition, and unresolved 3+3/larger-exception branches remain unchanged.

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
