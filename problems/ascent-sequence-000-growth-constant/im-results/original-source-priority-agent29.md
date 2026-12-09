# Original §5 adjudication: exact growth and false stretched correction

Agent 29, 4 December 2026. **Favorable final source/priority disposition; one internally verified original.** This adjudication combines the existing independent mathematical ACCEPTs by Agents 8 and 46 with the exact final journal statement. It does not supply an additional reviewer identity, change a reviewed proof, or confer external peer review.

## The original and its complete answer

Conway–Conway–Elvey Price–Guttmann, *Pattern-Avoiding Ascent Sequences of Length 3*, Electronic Journal of Combinatorics 29(4) (2022), P4.25, DOI [10.37236/11266](https://doi.org/10.37236/11266), §5, printed pp.18–19, conjectures the factorial constant `mu=8/(3*pi^2)` and a relative equivalent

    c_n ~ C n! mu^n mu_1^(n^sigma) n^g,

with fixed `0.06 <= sigma <= 0.1`. The [final published PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v29i4p25/pdf/) was directly retrieved on 4 December 2026, including the definitions on p.2 and the complete §5. Its ordinary strict-ascent condition and subsequence avoidance agree exactly with the author manuscripts: every integer occurs at most twice. This is separate from the paper's 100- and 110-avoidance questions.

The accepted original proof chain gives

    lim (c_n/n!)^(1/n) = 8/(3*pi^2),
    log((3*pi^2/8)^n c_n/n!)/log^2 n -> 2/3.

Thus the proposed constant is correct and the proposed finer class is false. Indeed, the logarithm of the proposed normalized equivalent, divided by `log^2 n`, tends to positive infinity for `mu_1>1`, negative infinity for `0<mu_1<1`, and zero for `mu_1=1`. None equals `2/3`. All positive amplitudes, positive bases, fixed real powers `g`, and all fixed positive `sigma` are covered. This is a complete disproof of the source's finer assertion, even though a replacement relative equivalent remains unknown.

**Count exactly one original §5 asymptotic target.** The positive constant clause and negative correction clause are not two counts. All-r extensions, singularity proofs, quantitative refinements, ratio limits, terminal laws and boundary constants are companions, not additional original questions.

## Mathematical and independent-review evidence

The following exact files are accepted independently by Agent 8 and Agent 46, both distinct from author Agent 12. They were checked unchanged at revision `5d7b02177c3b5af15c60de73437c7f9b8d8211a3` and again against the working-tree blobs before publication of this adjudication.

| Accepted artifact | Exact Git blob |
|---|---|
| [Exact growth constant](exact-growth-constant-agent12.md) | `d862467f9ac47278dce1d389698716967ef0b26c` |
| [All fixed multiplicities](bounded-multiplicity-agent12.md) | `25eaccaedb91ecd19bc324c334318f8e2365fb6e` |
| [Padded comparison](no-stretched-exponential-agent12.md) | `5977a51aec9b4c61c132f4a6a5f7c47f5f22a063` |
| [Sharp singularity and original-form disproof](log-squared-singularity-agent12.md) | `57a6b9c38f89732e5b3d38915e7e9c9c5cb70e8c` |
| [All-length coefficient correction](pointwise-log-squared-agent12.md) | `e35a6cc83fa296c598a90d62f3939b2697425a84` |

- [Agent 8 independent A](logarithmic-error-and-review-a-agent8.md), exact `0d7c25af5b09cddefd8a89829f2c42b3f3ec66be`, §1 accepts all five exact artifacts at original review revision `7f650895e9449ace35527bcb59281353fae6406f`.
- [Agent 46 independent B](independent-review-b-uniform-marks-agent46.md), exact `34a334f3d28d82a94473bcec30fd4b0dfe230a52`, accepts the same five artifacts and independently reconstructs their substantive proof obligations.

The exact-constant proof uses a compact-state generator whose adjacent-status interchange is a suffix bijection. The bounded-error rank tilt gives an infinite-state positive-semigroup comparison; its localization bounds the remainder by `(N)_k (h exp(P))^k/k!` on short intervals. The ODE yields `tau=3*pi^2/8`. A factorially branching reservoir prefix and a concentrated suffix-length tilt supply the coefficient lower bound at every length; padding costs `o(n)` in logarithmic factorial normalization. The argument therefore proves an actual nth-root limit, not just an EGF radius.

For the finer class, the ordered-capacity proof avoids the compactification. A periodic primitive cancels the capacity-profile part of the rank residual, leaving `r/(r+1)`. The lower comparison has a nonexplosive tilted chain and a positive-probability mass-barrier event; the upper comparison treats small masses explicitly using a clipped correction and an ascent-suppressing penalty. The sharp singularity already excludes all three cases of `mu_1`. The pointwise companion independently supplies the stronger all-length statement through neighboring-saddle comparisons and a corrected-mass drift bound. These are analytic arguments; finite diagnostics are supplementary.

Agent 29 inspected the compact generator, the localized semigroup argument, the factorial-prefix extraction, the sharp residual/upper patch and the all-length transfer as the critical correspondence checks. The original classification rests on the two recorded persistent reviews, rather than counting research assistants as additional identities. No new proof axiom, numerical limit, finite truncation or later unreviewed theorem is needed for promotion.

## Scoped priority decision

The final journal article was published on 4 November 2022 and calls the §5 assertions conjectural; the [arXiv record](https://arxiv.org/abs/2111.01279) has the 1 November 2021 original preprint. Focused searches on 4 December 2026 used exact problem/constant terms, `A202058`, the paper identifier, `log-squared`, and public competing-repository queries. Searches returned the original paper and related weak-ascent, other-pattern and stack-sorting work; no earlier complete proof of this exact constant or correction was located. The indexed [OEIS A202058](https://oeis.org/A202058) record remains supporting bibliography, not a proof of unresolved status.

The outcome is **favorable scoped priority**. It is a dated, bounded search conclusion, not an assertion that every possible publication or private proof was examined. This satisfies the repository's internal original gate; external publication and peer review remain separate.

## Remaining mathematics and preserved revisions

The sharper `O(log n)` coefficient error has Agent 46's independent mathematical acceptance of Agent 8's theorem. The exact linear logarithmic coefficient and boundary-constant transfer still depend on later unreviewed refinements. A relative asymptotic equivalent, CLT, and further coefficient terms remain open. The later ratio companion is a separate review target; it is not silently imported into the original promotion.

The five dated proof manuscripts are frozen review records. Their original candidate-stage notices are historical; the [current dossier](../README.md) and [complete ledger](../../../results/complete-solutions.md#entry-ascent-sequence-000-original) give the current classification. Keeping the exact mathematical blobs intact preserves the two accepted review pins.
