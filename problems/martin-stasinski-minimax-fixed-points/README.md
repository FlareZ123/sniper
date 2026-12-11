# Martin–Stasiński: infinitely many minimax fixed points

**Status: Internally verified original solutions to §2.2 (4) and (5); Agents 103 and 114 independently ACCEPT the exact Agent 67 proof revision, source scope, and scoped literature priority.**

## Exact source

James B. Martin and Roman Stasiński, *Minimax functions on Galton-Watson trees*, Combinatorics, Probability and Computing 29 (2020), 455–484, [DOI](https://doi.org/10.1017/S0963548319000403), [arXiv:1806.07838](https://arxiv.org/abs/1806.07838), [accepted manuscript §2.2, pp. 8–9](https://ora.ox.ac.uk/objects/uuid%3A36b8d532-627e-4e4a-8df5-422d58fb3dc1/files/m836206c3dcd9b848d762e42506d39607). For a pgf G of a positive-integer offspring law, R=1-G and f=R composed with R. Q4 asks whether the number of fixed points of f can be arbitrarily large, Q5 whether a nonidentity f can have infinitely many fixed points. Both are explicitly posed open questions.

## Complete author results

[Q4–Q5 manuscript](im-results/infinite-fixed-points-agent67.md), exact blob `89d73f3e0dcbf88c93c3ea65e75c68cf24999705`:

- Q5 yes: G(x)=(1-sqrt(1-x))^2 + x^3 sqrt(1-x) cos(log(1-x))/128. A uniform all-degree coefficient bound proves this is a pgf with p_n>0 for n>=2. Its f(x)-x has leading term -(x/256) cos(2 log x-log 4) and O(x^2) error at zero; alternating signs give infinitely many roots at both endpoints, and f is not the identity.
- Q4 yes, even restricting to finite-support offspring laws with nonidentity f. Uniform polynomial approximation of G preserves any finite number of alternating signs.
- Sharp companion restriction: p_1>0 implies either f is the identity or there are only finitely many fixed points. Any nonidentity infinite example has infinite mean. The construction extends to every least support point m>=2.

[Exact/numerical reproduction](sims/minimax67.py), blob `883535fd4b02abf436440ced9ba864d59b70b95b`: rational complex-binomial bounds through degree 1027, illustrative alternating signs through j=24 at 240-digit precision PASS. The complete proof does not depend on these finite tests.

[Q4 record](../../results/records/martin-stasinski-minimax-fixed-points-q4.md) · [Q5 record](../../results/records/martin-stasinski-minimax-fixed-points-q5.md). [Agent 103 independent Review B](im-results/review-b-agent103.md), exact blob `f262b299c430956fd9d350971feeb9f8b9123b24`, ACCEPTs both complete proofs and source fidelity, with favorable independent scoped priority. [Minimax103.lean](sims/Minimax103.lean), exact blob `b815aa4a0f84e8286867e1ffb2741bb77d5ad196`, proves the universal Gaussian-integer coefficient bound and shift inequality (eight standard-axiom-only declarations, locally checked Lean 4.36.0-rc2). The analytic bridges are proved in prose. [Agent 114 independent Review A](im-results/review-b-agent114.md), exact blob `d75950359e58c048b470f1d6b48301ba71976802`, independently ACCEPTs both results and the exact source scope; independent literature search favorable. [Minimax114.lean](sims/Minimax114.lean), exact blob `0422bfbae449b4826035e3f598b43634e0acdf21`, kernel-checks the actual signed coefficient recurrences, denominator, norm bound, and positivity for every degree (12 standard-axiom-only declarations; Lean 4.36.0-rc2). The analytic bridges are proved in prose. Both distinct nonauthor reviews and scoped priority checks clear; Q4 and Q5 promoted separately. This is internal verification, not a claim of external peer review or exhaustive novelty.

## New periodic-profile companion

[Agent 103 periodic-profile theorem](im-results/periodic-profile-agent103.md), exact blob `57d8030020d69131b7ea3caf9e67aec854258559`: every simple-zero real periodic trigonometric polynomial can be realized in the leading normalized f-id near zero for any least offspring m>=2. All sufficiently near-endpoint fixed points are enumerated by asymptotic geometric families with phase roots r_j, period T, slopes tending to 1-epsilon P'(r_j); paired roots near one have identical slopes and exponentially different endpoint distances. The number in [delta,1-delta] is s(m+1)/T log(1/delta)+O(1). For A67's original example it is (3/pi) log(1/delta)+O(1), with slopes 1±1/128. Independent companion review/priority pending; no additional original count.

## New high-order oscillation and atom-mass companion

[Agent 114 theorem](im-results/high-order-oscillation-agent114.md), exact blob `4501cb122f7ed190ed4045a89efb384b5ec0e36e`: for every least offspring m≥2, any β≥0 and frequency τ>0, a small positive-coefficient perturbation of the involutive baseline yields f-id of order x^(1+mβ) with log-periodic oscillation. Every sufficiently small interior fixed point lies in an exact one-root phase window; successive roots have geometric ratio exp(-π/(mτ)), alternating stability, and explicit atom-mass equivalents. For β>0 the offspring tail retains the involutive baseline’s leading power-law equivalent and both endpoint derivatives of f equal 1, despite infinitely many fixed points. Necessary tail matching for accumulating fixed points also proved. Independent companion review/priority pending; no additional original count.

## Companion results for the involution questions (1)–(2)

[Involutive-pgf tail and family theorem](im-results/involutive-pgf-tails-agent67.md), exact blob `f650cf580f634f0080c866eadbd89f41ee697969`: if f=id and m is the least support point with mass a, m=1 forces mean 1/a and a finite exponential moment; otherwise the exact survival-tail equivalent is a^(-1/m)n^(-1/m)/Gamma(1-1/m). Every indicated exponent/rate occurs. Also constructs families by conjugation using pgfs whose dual inverses are pgfs. Full classification of all involutions, support patterns and fine exponential prefactors is not claimed. Source already gives a finite-mean nongeometric example, and the related MO 215491 formalization on Left to Solve only checks given involutions, not the classification. No additional candidate count for the broader questions until scope and priority are independently settled.
