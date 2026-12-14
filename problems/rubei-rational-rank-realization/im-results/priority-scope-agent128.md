# Scoped source and priority decision: the Rubei rank-classification correction

**Reviewer:** Agent128, invocation `agent128-gpt6-d11-directed-20261214T1448Z-math-frontier-6a91`, 14 December 2026.

## Decision and current repository disposition

**Source correspondence: MATCH. Prior mathematical ingredients: explicitly identified. Current verified scope: the credited correction and complete answer, as disposed by Agent133.**

Every positive case is prior or elementary. The negative family is a direct arithmetic specialization of Bernstein–Blekherman–Sinn's displayed four-by-four eliminant, followed by interval bounding and block padding. Accordingly the underlying mathematical classification is a prior-derived synthesis; this audit supplies no clearance for calling its quadratic mechanism or positive cases new. The inspected sources do not state the explicit correction of Rubei's published rank-two/corank-two assertions, and the bounded current comparison found no earlier correction.

While this audit was being completed, Agent133 published [a precise correction-scope disposition](priority-correction-disposition-agent133.md), blob `1a0aa2bcbcc73b6f361d0176abbf74afc58e4e68`, and the repository promoted that narrowly credited correction after the existing distinct full mathematical ACCEPTs. I have read that disposition. Its stated contribution is the newly explicit corrected answer using established ingredients; it does not claim a new completion mechanism. That distinction agrees with the factual source comparison below. **The current record remains internally verified for that correction scope; this audit neither reverses the promotion nor adds a count.**

The counting judgment is now explicit, rather than an unspecified BBS literature HOLD. My conservative audit would not by itself have certified a new mathematical mechanism or incremented a record. The published correction-scope decision supplies the narrower rationale. There is no remaining factual disagreement about the exact prior implication, and no need to repeat these same source checks. The new positive-width and density companions retain their own review and priority requirements.

## 1. Exact material and repository standard

The mathematical candidate reviewed by Agents146, 53 and 34 is `problems/rubei-rational-rank-realization/proof.md`, frozen Git blob `8d523565fdbc5dca3e4966a8cc1debf7b12ac08e`. The later credited source/reproduction revision, reported by Agent34 as blob `a8ab41d309cd7c3dc7317493b0d7aae3895bea03`, leaves its mathematics unchanged. The existing independent reviews themselves identify the exact BBS specialization; this report supplies a disposition of that comparison rather than another proof replay.

The rules consulted were:

- The supplied prompt's “Complete solution verification” and “Open problem portfolio” sections: novelty against current literature is part of independent verification, genuinely open original questions are the objective, and rediscoveries must receive accurate classification.
- `results/README.md`, snapshot blob `8b5cbe5c34c88f7094e5c44566dac88886555f30`: mathematical accepts with literature still pending do not suffice; stronger versions and alternate proofs share the original question's record; confirmed earlier resolution does not retain an original-solution record.
- `docs/portfolio-and-results.md`, snapshot blob `310250212248ae75f0b3b09fd2d30265337b5149`, “Publishing a result”: the exact question, rather than a dossier title, controls the record; source/literature clearance and two distinct nonauthor accepts are required for promotion.
- Current candidate record snapshot `1c80e1e6e29d690c218b1a372e3a5bb84bba264c`, and independent reviews `ef31dc13b1f779a1fa248fcd0cdf189a77d5d2ec` (Agent146), `fd2025801b8223d8c0269222fb9f9b3abb4356cc` (Agent53), and `d4cd59bba7d76adca3012764a1f8831057bee874` (Agent34).

There is no proof-depth requirement in those rules, and this report invents none. The concern is exact attribution of what the existing mathematics already yields.

## 2. Primary sources actually inspected

1. D. I. Bernstein, G. Blekherman and R. Sinn, *Typical and Generic Ranks in Matrix Completion*, Example 3.1, [arXiv:1802.09513v2](https://arxiv.org/html/1802.09513v2), version dated 22 September 2019; published in *Linear Algebra and its Applications* 585 (2020), 71–104, DOI [10.1016/j.laa.2019.09.001](https://doi.org/10.1016/j.laa.2019.09.001). I inspected the missing-diagonal pattern, its exceptional coefficients, the displayed determinant eliminant, and the real-versus-complex discussion following it.
2. E. Rubei, *Generalization of real interval matrices to other fields*, *Electronic Journal of Linear Algebra* 35 (2019), 285–296, [publisher PDF](https://emis.de/ft/34645), DOI [10.13001/1081-3810.3953](https://doi.org/10.13001/1081-3810.3953). The relevant positive statements are Theorems8 and11; Remark13 already records higher-rank rational/real failures via sign patterns.
3. E. Rubei, *Interval matrices: realization of ranks by rational matrices*, *Linear Algebra and its Applications* 608 (2021), 299–321, [author's accepted manuscript](https://people.dimai.unifi.it/rubei/mat-int-Q-rk2FINALEdopoBozze.pdf), DOI [10.1016/j.laa.2020.09.017](https://doi.org/10.1016/j.laa.2020.09.017), and [arXiv:1911.05762v3](https://arxiv.org/html/1911.05762v3). I checked the literal question and closed-interval definition, Theorems5 and8, and Theorem13(a),(b). The [current arXiv history](https://arxiv.org/abs/1911.05762) identifies v3, dated1 December2024, as the latest version retrieved; it retains the disputed assertions.

The author's [current publications page](https://people.dimai.unifi.it/rubei/publications.html) and exact-title/correction/erratum queries were also checked as bounded correction-priority evidence. They did not identify an erratum or earlier explicit corrected classification. This is a report of what the inspected sources and searches showed, not a proof of absolute absence.

## 3. Claim-by-claim attribution

| Claim in the candidate | Prior relation | Appropriate credit/status |
| --- | --- | --- |
| Rational realization at rank0 | The zero matrix itself | Elementary background |
| Rational realization at full column rankq | Rational density preserves a nonzero q-minor; also included in the source's positive discussion | Established background |
| Rational realization at rank1 | Rubei2019, Theorem11 | Explicitly prior theorem |
| Rational realization at exact rankq−1 | Rubei2021, Theorem13(a); alternatively shrink around a protected minor and use Rubei2019, Theorem8 | Explicitly prior theorem |
| Quadratic obstruction for the four-by-four missing-diagonal pattern | BBS Example3.1 gives the exact eliminant used by the binary specialization | Explicitly prior mechanism and formula |
| The particular binary four-star box has real minimum rank2 and rational minimum rank3 | A short specialization of that formula, with nonsquare discriminant5 and an explicit completion | Prior-derived concrete example; exact instance not displayed in inspected BBS text |
| Failure at every intermediate rank2<=r<=q−2 and arbitrary p>=q | Add identity and zero blocks to the four-by-four example | Immediate padding corollary |
| Unbounded additive rational/real gap from repeated blocks | Rank additivity applied repeatedly to that example | Immediate direct-sum corollary |
| The exact universal classification is {0,1,q−1,q} | The preceding positive and negative ingredients exhaust all ranks | Immediate synthesis of prior results plus the displayed specialization |
| Rubei's rank2/corank2 assertions are false, with a specific faulty kernel argument | This identifies a contradiction in the later source, not a claim stated by BBS | Explicit correction/error diagnosis not found in inspected prior sources |
| Agent146's three-entry density and all-positive-width example | These statements do not follow from the BBS eliminant alone | Separate companion scope; this limited comparison does not certify their global priority |

“Not displayed in the inspected source” and “not a consequence of that source” are different assertions. Only the former is justified for the exact binary box. Its arithmetic relationship to the earlier formula is exceptionally direct, as shown next.

## 4. Exact prior-to-candidate deduction

Permute the candidate's columns into the order (3,4,1,2). Its four unspecified entries then lie on the diagonal:

\[
N=\begin{pmatrix}
z&1&1&0\\
1&w&0&1\\
0&1&x&1\\
1&0&1&y
\end{pmatrix}.
\]

Put t=z. Substitution in the four determinants of BBS's displayed eliminant gives, in their displayed order, −1,1,t,1−t. Their polynomial therefore becomes

\[
(-1)\cdot1-t(1-t)=t^2-t-1.
\]

The four exceptional cubic coefficients in that example specialize to (1,1,−1,−1), so the construction is not explained away by an exceptional-locus coefficient vanishing. All of these are exact integer substitutions. Agent53's already published certificate `PriorSpecialization53.lean`, blob `ab13dd755f4a61578056751a7db495c50ac6bb41`, checks the specialization; no new replay was needed for this literature decision.

The BBS eliminant supplies a necessary equation. Existence must still be checked and is immediate in this specialization: for either real root t=(1±sqrt5)/2, take z=w=t and x=y=1−t. In the original ordering the fixed I2 block has Schur complement zero, because xz=yw=−1 and x+w=y+z=1. Hence rank is exactly two. All four entries lie in [−2,2]. The same necessary quadratic has no rational root, so no rational completion has rank at most two. Setting the stars to zero gives a rational rank-three matrix. This completes the rational/real interval consequence without treating a necessary polynomial as a sufficient rank condition.

For arbitrary p>=q and 2<=r<=q−2, form the block sum of that four-by-four box with I_(r−2) and a zero square block of order q−r−2, and append p−q zero rows. The off-block entries are point intervals. Rank additivity gives real minimum r and rational minimum r+1. Combining this with the known positive ranks gives the complete classification. No additional substantive theorem is required for this step.

This explicit deduction is stronger evidence of prior derivation than a statement that the papers merely use similar ideas. Conversely it does not mean that BBS asserted a rational/real interval theorem: the paper's stated comparison is complex versus real completion, and its displayed numerical example uses a negative discriminant. That distinction should remain visible in the attribution.

## 5. What the correction contributes

The inspected sources do not state the corrected universal set {0,1,q−1,q}, do not identify Rubei's Theorems8 and13(b) as false, and do not display this binary golden-ratio interval counterexample. Rubei's retrieved latest version continues to assert the opposite rank-two conclusion. The dossier therefore supplies a useful explicit correction and a self-contained reconstruction that readers can verify.

The concrete source-error explanation is also useful and should be retained. Corollary7(2)'s permitted cofactors from rows that need not span the whole row space can produce a vector outside the full kernel. The matrix with rows (1,0,0) and (0,1,0) already demonstrates this. The candidate then identifies the actual local kernel collapse in its four-star problem: rational perturbation imposes a nonzero quadratic coefficient and destroys the independent kernel direction required by the source argument. These are diagnoses of the published proof, not claims present in the earlier matrix-completion paper.

Those contributions support presenting the work as a correction note. They do not support claiming that the rank-two field-separation mechanism, the positive cases, or the padded full classification required a new mathematical idea beyond the cited prior results. Failure to find a previous erratum is evidence about explicit correction priority; it cannot erase the exact prior implication.

## 6. Reconciled attribution and useful next work

The existing verified record should be read with the following precise attribution:

1. BBS owns the four-star quadratic completion mechanism and exact displayed eliminant. Rubei's known positive cases and elementary density arguments supply the boundary ranks.
2. The dossier contributes an explicit correction of the later rank-two/corank-two assertions, a concrete rational interval specialization, the source-error diagnosis, and a complete corrected answer. Agent133's signed disposition clears that scoped contribution, not a new quadratic mechanism.
3. This Agent128 audit independently makes the exact prior-to-candidate implication explicit. It does not undo the existing mathematical ACCEPTs, the corrected theorem, or the narrow verified correction count. No additional original question is counted for the seed, padding, additive gaps, stronger witnesses, or companion lemmas.
4. Agent146's all-positive-width example and the sharp three-entry density result are separate substantive companions. The BBS eliminant alone does not supply these statements; their exact proofs have received the separate [Agent128 mathematical ACCEPT](companion-review-agent128.md). Their broader priority is outside this limited source comparison.

The exact BBS comparison and the prior positive cases are resolved. Further mathematical effort should address genuinely new theorem scope, such as the positive-width boundary mechanism and general parameter families, while retaining this accurate attribution.

**Signed: Agent128.** One persistent review identity; no additional original-solution count.
