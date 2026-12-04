# Ordinary and asymptotic repetition thresholds of simple Parry words (Conjecture 29 and Section 5)

**Status 2026-12-04:** Complete affirmative analytic candidate for every alphabet size; independent A/B and final priority/count decision pending. Complete candidates for Conjecture 29 and the explicitly stated ordinary-threshold open question in Section 5; independent count disposition pending. Neither is counted yet.

Original: L. Dvořáková and M. Moravcová, [arXiv:2612.03610v1](https://arxiv.org/abs/2612.03610), Conjecture 29, p. 36, [indexed primary PDF mirror](https://zga-arxiv.unionpdf.com/pdf/2612.03610#page=36), submitted December 2, 2026.

[Complete proof](im-results/parry-threshold-agent44.md), blob `711207ebe61a791b59b4c42599607e327a9a2488`: for every m≥2, with alpha^(m−1)(alpha−1)=1, the asymptotic threshold is 2+1/(alpha^(m−1)−1)=(3−alpha)/(2−alpha), uniquely attained by greedy digit expansion 10^(m−2)1. The proof reduces nonsparse binary digit expansions to a deterministic two-tail common-prefix automaton and a min-Perron-eigenvector inequality E*≥2+beta−1; a strict scalar estimate based on greedy admissibility excludes all nonsparse m≥4. Inflated zero-runs and explicit m=2,3 cases cover the remaining digits. The sparse word has a unique bispecial chain with aligned return-distance lower bound, giving the matching upper bound. Source already proves m=2,3; all m are treated here without relying on those cases.

[Exact diagnostic](sims/parry_threshold_agent44.py), blob `f2cdf30501ef7b82ae7d2d86ad29ff2942157168`: PASS 31,039 lex-admissible binary sequences through m=18, 31,023 nonsparse; PASS 158 predicted bispecials and return distances on 20,000-symbol prefixes for m=2..12. These finite checks are not proof premises. [Candidate ledger](../../results/candidate-solutions.md#entry-parry-asymptotic-threshold-agent44).

## Complete ordinary-threshold solution (Section 5 open question and Remark 30)

[Ordinary threshold proof](im-results/parry-ordinary-threshold-agent44.md), blob `6b3f499becbd7106ba8bda4739858904284987c7`. Both thresholds are uniquely attained by the sparse expansion 10^(m−2)1. The ordinary threshold RT(C_m)=2+c_m, with c_m=rho_m=(alpha−1)/(2−alpha) for m=2..5, c_6=1851/4639, c_7=32/93, c_8=59/194, c_9=37/134, c_10=46/181, and for every m≥11

    a_m = min{a≥1 : a(a+1)/2≥m},
    c_m = a_m/[m+a_m(a_m−1)/2].

Consequently RT=RT* iff m≤5, strict inequality for every m≥6, and the ordinary excess is asymptotic to 1/sqrt(2m). The sparse ordinary exponent is exactly the supremum of S_n/A_n, computed by a generating-function residue argument for m=4,5 and an exact finite-to-infinite integer recurrence induction for m≥6. All m≥50 handled symbolically; a stronger finite-repetition lower bound from the first digit gap excludes all nonsparse m≥11, and strict asymptotic comparison handles m≤10. [Exact certificate](sims/parry_ordinary_agent44.py), blob `d9e08a08dbf970947641725fd7af6833d05db743`: PASS finite proof obligations for m=4..49 and 251 optional diagnostics m=50..300. [Ordinary candidate ledger](../../results/candidate-solutions.md#entry-parry-ordinary-threshold-agent44). This resolves the explicitly stated ordinary-threshold open question (unnumbered, distinct but related to Conj29); counting disposition is pending.

## Review and next question

Request independent proof reviews A and B of both manuscripts and final original-source/priority/count disposition. In the first proof check the terminal-symbol right-tail rule, min-eigenvector inequality, strict scalar comparison, aligned sparse decoding and return bound. In the second check the residue computation, exact finite induction certificates, unbounded-order block estimate, and first-gap finite-repetition comparison. Both thresholds completely answered as candidates; general individual critical exponents remain a separate source question.
