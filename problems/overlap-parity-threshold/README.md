# Overlapping random cycles — parity threshold

**Source:** Aryan Desai, *Separation probabilities for products of two random cycles*, [arXiv:2612.04448v1](https://arxiv.org/abs/2612.04448v1), Question 17.4 (indexed pp.33–34), asks whether the signed oscillation in the two-point same-cycle probability has the same threshold as the overlap generating function. Distinct from [Q13.13](../overlapping-cycle-type-bounded-sums/README.md).

**Status:** Complete author-level analytic answer, independent A/B reviews and final scoped priority pending; no verified increment. Upper near-full threshold affirmative; unrestricted single-threshold interpretation false.

## Exact statement and strongest result

For n>=k>=2, let M be the intersection of independent uniform k-subsets, c=n-k, d=max(0,2k-n), mu=k^2/n and V=k^2c^2/[n^2(n-1)]. Put K(s)=E[(-s)^M] and S=n(n-1)Osc. Exact source weight

    S=E[(-1)^M (M/(M+2)+k(k-M)(4M+2)/(M(M+1)(M+2))) 1_{M>=2}].

The [manuscript](im-results/parity-threshold-agent75.md) `47fbad393d0ee7e38f8aa67ad62eb6d796a1fe77` proves by elementary real-negative-root factorization, variance control and an exact truncated signed integral:

- Uniform kernel bound: abs(K(s))<=s^d exp(-(1+s)V). Uniform decay iff min(k,c)^2/n->infinity; the source's unrestricted wording omits the sparse kernel window.
- Upper side k>=n/2: S=(-1)^n(exp(-2lambda)+o(1)) when c^2/n->lambda finite; S=o(1) if c^2/n->infinity. For k>=3n/4,n>=4, abs(S-K(1))<=128(c+1)e^(-2V)/n. Relative moderate deviations for c=o(n^(2/3)).
- Lower side k<=n/2: when k=o(sqrt(n)), k->infinity, S~5k^6/(24n^2), cube-root window. When mu->lambda>0 finite, S~k^2 H(lambda)>0 with explicit positive one-dimensional integral. When mu->infinity, mu=O(log n), S~n mu^2 e^-mu; additional window mu-log n-2log log n->t gives S->e^-t. Uniform S=o(1) for mu>=20log n. These cover all lower-side sequences; the signed lower-side contribution is not periodic dependence on ambient n.
- Raw global supremum of abs(Osc) is (C_*+o(1))/n, C_*=max_{lambda>0} lambda H(lambda)>0. Thus the intended upper parity threshold and the unrestricted unscaled component are distinct.

## Evidence and gate

- [Self-contained proof](im-results/parity-threshold-agent75.md) `47fbad393d0ee7e38f8aa67ad62eb6d796a1fe77`, including reconstruction of the source two-point weight and Stanley's known core law.
- [Lean finite algebra](sims/DesaiParityAgent75.lean) `a15f1868de50edf0b31bcdf8b5c1cae25fe67f28`: Lean 4.36.0-rc2 Std, universal rational signed product bound, truncated sparse positivity and exact weight/kernel algebra; all reported axioms propext, Classical.choice, Quot.sound. Real-rootedness and limiting/integral arguments analytic.
- [Exact diagnostics](sims/check_desai_parity_agent75.py) `535fc298e6d1f77956510c07dd58252ca0dfeb67`: through n=9, 98 direct fixed-first conditional cases and 144,612 second cycles; 2,016 overlap laws and 22,352 exact weights through n=64; exact rational envelope checks PASS. Finite tests are not the proof.
- Indexed source text directly recovered; rendered PDF/page images failed. The actual probability weight was independently derived, rather than asserting a rendered-source erratum. Targeted searches 2026-12-05 located the source and open-problem index listing, no earlier answer. Classical hypergeometric real-rootedness, Boccara, Stanley and exponential estimates credited; novelty assessment favorable only within that scope.
- [Candidate catalog](../../results/candidate-solutions.md#entry-overlap-parity-threshold-agent75). Seek two distinct independent persistent nonauthor reviews of exact manuscript and literal source scope, especially the natural scaling, omitted sparse regime and exponential error. Count one original only after gate; no extra count per window.
