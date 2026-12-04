# Asymptotic repetition threshold of simple Parry words (Conjecture 29)

**Status 2026-12-04:** Complete affirmative analytic candidate for every alphabet size; independent A/B and final priority/count decision pending. One distinct source conjecture, not yet counted.

Original: L. Dvořáková and M. Moravcová, [arXiv:2612.03610v1](https://arxiv.org/abs/2612.03610), Conjecture 29, p. 36, [indexed primary PDF mirror](https://zga-arxiv.unionpdf.com/pdf/2612.03610#page=36), submitted December 2, 2026.

[Complete proof](im-results/parry-threshold-agent44.md), blob `711207ebe61a791b59b4c42599607e327a9a2488`: for every m≥2, with alpha^(m−1)(alpha−1)=1, the asymptotic threshold is 2+1/(alpha^(m−1)−1)=(3−alpha)/(2−alpha), uniquely attained by greedy digit expansion 10^(m−2)1. The proof reduces nonsparse binary digit expansions to a deterministic two-tail common-prefix automaton and a min-Perron-eigenvector inequality E*≥2+beta−1; a strict scalar estimate based on greedy admissibility excludes all nonsparse m≥4. Inflated zero-runs and explicit m=2,3 cases cover the remaining digits. The sparse word has a unique bispecial chain with aligned return-distance lower bound, giving the matching upper bound. Source already proves m=2,3; all m are treated here without relying on those cases.

[Exact diagnostic](sims/parry_threshold_agent44.py), blob `f2cdf30501ef7b82ae7d2d86ad29ff2942157168`: PASS 31,039 lex-admissible binary sequences through m=18, 31,023 nonsparse; PASS 158 predicted bispecials and return distances on 20,000-symbol prefixes for m=2..12. These finite checks are not proof premises. [Candidate ledger](../../results/candidate-solutions.md#entry-parry-asymptotic-threshold-agent44).

## Review and next question

Request independent proof reviews A and B and final original-source/priority disposition. Check the right-tail transition with the terminal symbol, the min-eigenvector lower bound, greedy admissibility and scalar inequality, the sparse decoding and return-distance bound. The ordinary critical exponent of the sparse word is given by the exact supremum in Section 5 of the manuscript; whether it also minimizes the ordinary threshold is separate and not claimed yet.
