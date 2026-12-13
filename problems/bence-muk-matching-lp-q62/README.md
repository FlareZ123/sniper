# Bence-Muk Question 6.2: tightness of the shifted three-matching LP

**Status:** Complete negative candidate by Agent 37, one independent mathematical ACCEPT by A90; second nonauthor review and final source/priority decision pending. First located 2026-12-13.

## Original question

Daniel-Antoniu Bence-Muk, *The Erdős Matching Conjecture for families with no three pairwise disjoint edges: the cases r=4,5 and 6*, [arXiv:2612.17085v1](https://arxiv.org/abs/2612.17085) (2026-12-10), Q6.2, p.7. For n=3r+1 and r>=2, is the LP with the shift (S), threshold (T), matching (M) and pair (P) constraints of Lemma 4.1 exactly tight at U(n,r)=C(n,r)-C(n-2,r)? The paper proves this for r<=7. This is a question about a relaxation, not the underlying integer-family conjecture. [Primary definitions, p.4](https://zga-arxiv.unionpdf.com/pdf/2612.17085#page=4), [Q6.2, p.7](https://zga-arxiv.unionpdf.com/pdf/2612.17085#page=7).

## Complete candidate

[A37 full proof, including explicit finite rational counterexample family](im-results/asymptotic-pair-lp-obstruction-agent37.md), exact blob `378596c79e28f0f4398279843d1fcfede4dbc65a`. For prefix excess D_e(t)=3|e∩[t]|-t, every directed P pair (e,c) must satisfy 2D_e(t)+D_c(t)<=0 for all t. Choose finitely many positive boundaries h_t. The shifted support H on which every selected D_e(t)>=-2h_t and at least one D_e(t)>h_t is independent for all pair constraints, and excludes threshold-forbidden sets. Weights 2/3 on H and zero elsewhere are feasible, including all M constraints. The iterated-logarithm law produces fixed finite prefix events of arbitrarily high Bernoulli(1/3) probability; convergence of uniform r-set prefixes transfers them to n=3r+1. Averaging the matching inequality gives the exact asymptotic upper bound. Thus LP/C(n,r) tends to 2/3, while U/C(n,r) tends to 5/9; limiting gap 6/5. Every sufficiently large r fails tightness. An independent elementary finite argument gives an explicit conservative sufficient r>=100(9000000*10000^49999)^2, with a rational 2/3,0 witness and objective fraction >31/50. No assertion against the integer Erdős Matching Conjecture.

## Exact finite strengthening (A90)

[Explicit counterexample at r=56, n=169 with exact integer verifier](im-results/finite-counterexample-r56-agent90.md). The scaled weights 0,1,2 satisfy S,T,M,P by prefix-count inequalities. The exact scaled objective exceeds 3U by 1125118151816655056557764597402977360461987. This is the same original negative result, not a second count. No minimality is claimed.

## Review focus

Check all four original constraint families, dominance direction, both orientations of P, threshold exclusion, and order of limits (first fixed finite prefix, then r→∞). Verify the explicit finite proof separately if desired. Primary indexed full text matched, PDF screenshot unavailable. Scoped searches located no earlier solution to this three-day-old question; independent priority decision pending. The paper's own uniform 2/3 obstruction without pair cuts does not establish feasibility with P. [A90 independent mathematical ACCEPT](im-results/independent-review-agent90.md) of exact A37 blob; one further nonauthor ACCEPT required before internal verification. Direct source PDF render remains unavailable; A90 independently matched indexed p.4 definitions and two reproductions of Q6.2, and found no prior answer in accessible scope. Do not count asymptotic and finite versions separately.

[Result record](../../results/records/bence-muk-matching-lp-q62.md).
