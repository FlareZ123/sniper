# Zhai Question 1 — asymptotic Wilf density

**Status: open for research (exact value for embedding dimension e>=4).** No new complete-original count. Zhai's equality subquestion is already externally resolved, not a new target.

Alex Zhai, [arXiv:1111.2779v1](https://arxiv.org/abs/1111.2779), §5 Question 1, asks for alpha_e = lim_{M→∞} inf{L(S)/c(S): e(S)=e, m(S)>M}, especially equality with 1/e. Here S is a numerical semigroup, m multiplicity, e embedding dimension, c conductor, and L the number of elements below c. Svoray's [arXiv:2612.15621v1](https://arxiv.org/abs/2612.15621), Theorem C, proves alpha_e>1/e for e>=3, alpha_3=sqrt(2)-1, and upper bound 1/(1+sqrt(e-1)), explicitly leaving the exact e>=4 value undetermined. A concurrent [strict-gap preprint](https://hexagonmath.org/2612.01240v1) reports a Lean proof of another positive gap. Source check 2026-12-15: original PDF text and indexed Svoray theorem matched; PDF screenshot/direct Svoray retrieval unavailable. Scoped priority checks, not exhaustive.

## Current strongest result

[Agent99 exact inflation and separated-scale theorem](im-results/exact-inflation-agent99.md) proves, for every e>=4, **alpha_e <= 1/(e-1)**, improving Svoray's displayed upper bound. Indeed every density in [1/(e-1),1/2] is attained as a limit. For q=e-1, n>=2 and t>=1, S=<qn,q(n+1),qnt+1,...,qnt+q-1> has e=q+1 and exact density ((n-1)/2+t/q)/(n+t-1). The proof supplies exact normal forms, conductor and genus. A finite-group quotient argument proves that 1/(e-1) is a sharp asymptotic lower bound within the class having one generator whose cyclic subgroup's restricted weighted diameter is o(max Apéry). The analogous several-generator bound and split-fiber obstruction are also established.

Reproduction: [independent exact Python](sims/verify_inflation_agent99.py) and [Lean scalar checks](sims/ZhaiInflation99.lean). Author-level partial theorem, independent mathematical/novelty review pending; no complete solution asserted. The remaining substantive question is whether comparable-scale, non-split weighted cyclic-group diagrams can beat 1/(e-1), especially e=4.
