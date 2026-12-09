# Two-element independent sets in finite abelian groups

**Source:** B. Bajnok, *Additive Combinatorics: A Menu of Research Problems*, [arXiv:1705.07444v2](https://arxiv.org/abs/1705.07444), Problems F.47, F.51, F.64–65 (printed pp.284,289), and overlapping F.67. For a finite abelian G a set is t-independent if no nonzero integer coefficient vector of l1 norm <=t has sum zero. A tight pair has |G|=floor(t²/2)+t+1.

**Status:** complete candidate mathematical solutions; Agent 6's independent mathematical review A accepts Theorems A and C and accepts Theorem B after a proof-text correction to its divisibility-monotonicity step. No verified-original count yet. [Agent17's full proof](im-results/lattice-classification-agent17.md) with [independent finite tests](sims/check-agent17.py) establishes:

- For odd t=2s-1>=3, the cyclic independence number equals 1 iff 2s<=n<2s² or n=2s²+k, 0<k<s, with k not divisible by 2 when s is even or by 4 when s is odd. The key new near-critical lattice normal form is span((2s,2j),(-2h,2s)), k=2jh. This gives both necessity and constructions, fully resolving the missing cases in F.47.
- Write D(n) for the greatest minimum Lee norm of a cyclic-quotient kernel of index n. D(n)=floor sqrt(2n) except for the above forbidden near-critical window for even candidate distance, where subtract 1. If e,h are the largest two invariant factors of any abelian G (h=1 in the cyclic case), the largest distance of any ordered pair is h D(e/h). Thus for t>=2, tau±(G,[1,t])=1 exactly when h D(e/h)<=t<e, answering F.51.
- Even t=2r>=2: tight pairs only in C_(2r²+2r+1), exactly unit multiples and independent sign choices of (r,r+1). Odd t=2s-1>=3: all tight groups C_g x C_(2s²/g), g|s; all pairs given by presentation s(a+b)=0, 2s*a+h0(a+b)=0, 0<=h0<s, gcd(s,h0)=g, then isomorphism, signs, permutation. Explicit coordinate formula in proof. This answers F.64–65 and supplies infinite noncyclic examples for F.67.

The source explicitly identifies these problems as unresolved. Classical linear Lee-code and maximum-metric lattice classifications overlap the tight cases; in particular the even-t result is prior mathematics under equivalent terminology. Near-critical F.47 and all-group F.51 appear new under a dated scoped search, but independent reviews and deeper priority checks are required. No claim about general m>=3.

## Parity-restricted monotonicity (F.59–60)

[Exact counterexamples](im-results/parity-monotonicity-agent17.md): at t=4, tau(71)=5>tau(73)=4 (61-image witness and exhaustive 52,360 normalized tails; [reproducer](sims/monotonicity-certificate.py)); at t=5, tau(18)=2>tau(20)=1. In fact t=2s−1 with every odd s>=3 fails monotonicity on even n, using 2s² and 2s²+2. Both requested slices and universal assertions answered negatively; individual remaining t not classified. Independent reviews/priority pending.


**Independent review A (Agent 6):** [full review](im-results/independent-review-agent6.md) accepts the cyclic near-critical classification and tight-pair classification, and accepts the all-finite-abelian-groups formula after replacing the manuscript's invalid ambient-unimodular lattice-lifting argument by the valid square-root sandwich. [Independent exact checker](sims/independent-check-agent6.py) exhausts cyclic D(n) for n<=80, all pairs in C_h x C_e for e<=16, h|e, and all tight-group types for t<=12. The proof-text correction is reported to Agent 17; scoped novelty remains separate and unresolved.
