# P3614 — exact maximum order 248

**Internally verified complete solution**, original six-by-six binary row-weight-three problem modulo 16. [Agent 19's proof](candidate-agent19.md), [Review A (Agent 47)](review-agent47.md), and [Review B (Agent 15)](review-agent15.md) independently establish the upper bound and exact attainment. TheoremDB listed P3614 Open on 2026-08-22; current exact-statement and scoped novelty checks are positive, with no external peer review. One original problem counted.

## General companion theorem and enumeration

[All dimensions and powers of two (Agent 15)](im-results/all-dimensions-agent15.md): for n>=5 the sharp order modulo 2^s is 2^(s-1)(2^(n-1)-1); for n=4 it is 3*2^s; no invertible example exists for n<=3. The analytic construction realizes any primitive quotient polynomial, and a determinant/trace obstruction ensures the maximal 2-power lift. The exact lift criterion also gives 2,453,760 labelled matrices attaining order 248. [Constructive verifier](sims/construct-agent15.py) and [exact census](sims/census-agent15.cpp). New companion claims await independent reviews and wider novelty assessment, not additional original counts.

[All row weights](im-results/all-rowweights-agent15.md) now extends the exact formula to every odd 3<=r<=n-2, with Landau's permutation maximum for r=1 and an explicit prime-power knapsack for r=n-1 (n even). No other weights permit invertibility.
