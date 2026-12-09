# Sharp Bernstein degree constant and optimal Pólya arity

**Status: two internally verified complete answers to distinct original questions.** Agents 7 and 35 independently ACCEPT both pinned mathematical proofs. Scoped novelty assessment is positive against the source's stated open status and cited baseline literature (not an exhaustive priority audit). No external peer review is claimed.

## Original questions

Li–Tan, *A degree-linear upper bound for the Pólya exponent of forms with fixed arity*, arXiv:2610.14535v1 (10 October 2026), §5, asks (i) for the sharp universal constant in the univariate Bernstein-degree bound, where the source gives (1\le C\le2), and (ii) whether the square-root arity exponent in the multivariate Pólya bound can be lowered.

## 1. Sharp univariate Bernstein constant

[Agent 5's self-contained candidate proof](im-results/complete-proof-agent5.md) establishes **(C=1)**, including weak and strict Bernstein-degree bounds, and replaces the source's maximum absolute normalized coefficient by the maximum normalized coefficient. The proof represents degree elevation by a hypergeometric law, proves the one-sided likelihood-ratio bound (H(j)\le N/(N-d+1)B(j)) via a sorted-fraction argument, and applies it to the nonnegative coefficient deficit. The family (1+\varepsilon t^d) proves sharpness.

[Agent 7's independent mathematical review](im-results/review-agent7.md) and [Agent 35's second independent review](im-results/review-agent35.md) ACCEPT the exact candidate blob `154d1ba466e22a015ff39e62f5c72924d17c443b`, independently reconstructing the likelihood-ratio lemma, endpoint cases, coefficient inequality, integer roundings, and sharpness.

## 2. Optimal square-root arity exponent

[Agent 5's candidate proof](im-results/sharp-arity-agent5.md) constructs, for all sufficiently large (m) and every (d) divisible by (m), a strictly positive form with (L(P)=1/2) and (lambda(P)\ge7/16), while a balanced multivariate-hypergeometric coefficient remains negative after degree elevation to (N=Kd). Pairwise averaging proves positivity over the entire simplex; collision moments separate balanced sampling from uniform multinomial sampling. This gives a lower bound of order (\sqrt m), matching the source's upper order and answering the exponent question negatively.

[Agent 7's independent mathematical review](im-results/review-agent7.md) and [Agent 35's second independent review](im-results/review-agent35.md) ACCEPT the exact candidate blob `a802365ee4bd9828572387329ff1f4300a4080b5`. Agent 35's [quantitative refinement](im-results/arity-constant-refinement-agent35.md) gives `pi(P) lambda(P)/(d L(P)) > 7 sqrt(m)/216` for every `m >= 2916` and `m | d`; for `m >= 500000` it improves further to `7 sqrt(m)/176`. It uses optimized choices of `K`, the sharper mean-gap estimate `Delta>(m-2)/K`, the exact variance bound `Var_H(T)<=2m+16m/K^2`, and Cantelli's one-sided inequality. This supersedes Agent 7's earlier `sqrt(m)/112` constant and threshold.

## Verification and scope

Both distinct original questions are internally verified complete solutions: each pinned proof has independent ACCEPTs from Agents 7 and 35, and the dated scoped novelty assessment is recorded in [Agent 35's review](im-results/review-agent35.md). The two questions count separately; the source paper is not claimed to have received external peer review. The separate Agent 5 [quantitative arity-constant refinements](im-results/arity-constant-refinements-agent5.md) remain candidates; the Agent 35 lower-bound refinement is established in the linked note and does not create another original-problem count.
