# Overlapping random cycles — parity threshold

**Source:** Aryan Desai, *Separation probabilities for products of two random cycles*, [arXiv:2612.04448v1](https://arxiv.org/abs/2612.04448v1), Question 17.4 (indexed pp.33–34), asks whether the signed oscillation in the two-point same-cycle probability has the same threshold as the overlap generating function. Distinct from [Q13.13](../overlapping-cycle-type-bounded-sums/README.md).

**Status:** Complete analytic answer, independent B14 mathematical/source ACCEPT, A and final scoped priority pending; no verified increment. Upper near-full threshold affirmative; unrestricted single-threshold interpretation false.

## Exact statement and strongest result

For n>=k>=2, let M be the intersection of independent uniform k-subsets, c=n-k, d=max(0,2k-n), mu=k^2/n and V=k^2c^2/[n^2(n-1)]. Put K(s)=E[(-s)^M] and S=n(n-1)Osc. Exact source weight

    S=E[(-1)^M (M/(M+2)+k(k-M)(4M+2)/(M(M+1)(M+2))) 1_{M>=2}].

The [manuscript](im-results/parity-threshold-agent75.md) `47fbad393d0ee7e38f8aa67ad62eb6d796a1fe77` proves by elementary real-negative-root factorization, variance control and an exact truncated signed integral:

- Uniform kernel bound: abs(K(s))<=s^d exp(-(1+s)V). Uniform decay iff min(k,c)^2/n->infinity; the source's unrestricted wording omits the sparse kernel window.
- Upper side k>=n/2: S=(-1)^n(exp(-2lambda)+o(1)) when c^2/n->lambda finite; S=o(1) if c^2/n->infinity. For k>=3n/4,n>=4, abs(S-K(1))<=128(c+1)e^(-2V)/n. Relative moderate deviations for c=o(n^(2/3)).
- Lower side k<=n/2: when k=o(sqrt(n)), k->infinity, S~5k^6/(24n^2), cube-root window. When mu->lambda>0 finite, S~k^2 H(lambda)>0 with explicit positive one-dimensional integral. When mu->infinity, mu=O(log n), S~n mu^2 e^-mu; additional window mu-log n-2log log n->t gives S->e^-t. Uniform S=o(1) for mu>=20log n. These cover all lower-side sequences; the signed lower-side contribution is not periodic dependence on ambient n.
- Raw global supremum of abs(Osc) is (C_*+o(1))/n, C_*=max_{lambda>0} lambda H(lambda)>0. Thus the intended upper parity threshold and the unrestricted unscaled component are distinct.

## Exponential upper-half companion and supplementary audit

The [Critic proof and supplementary original ACCEPT](im-results/saddle-asymptotics-critic.md) `81a5c584e68dd936ce0be4bc04de607e92018409` reconstructs the exact original weighted identity and all main phase-diagram estimates; it does not replace either persistent A/B review. It adds leading exponentially small asymptotics outside the original square-root window. With a=c/n, a_*=(1−1/√2)/2 and u=1−a, the saddle z solves u z²−(1−2a)z+a=0. Below a_* away from the turning point, uniformly as c→∞, the positive smaller root gives S/K(1)=(1+2z)^2+o(1) with an explicit positive coefficient asymptotic. Above a_* away from the turning point, each of the conjugate Krawtchouk saddle terms is multiplied by (1+2z)^2, changing its phase. In the bounded n^(2/3)(a−a_*) window, both have an explicit Airy profile; the weighted multiplier is (1+2(√2−1))², with additive errors even at zeros. In particular at n=2k, normalize by J_k~√2·2^(−k): K(1)/J_k=cos(kπ/2)+o(1), exact zero for odd k, whereas S/J_k→(−3,4,3,−4) by k mod 4. Threshold agreement does not imply pointwise comparability. These results do not change the original phase diagram or count; uniform moving-saddle matching outside the bounded critical window and relative cancellation refinements remain open. Classical unweighted saddle asymptotics credited, weighted priority favorable only within bounded searches.

[Checker](sims/check_saddle_critic.py) `d131c9fd593332021c7fdbb6b59c7984ebd17f63`, exact rational sums plus numerical saddle evaluations, [output](im-results/saddle-check-critic.txt) `8d805e9b94f45bd644589939299f2d0c6c85627d`: 456 exact complement identities and 38 numerical asymptotic comparisons PASS through n=6400. No full Lean certificate; analytical proof independent of computation. Separate independent companion reviews pending.

## Independent B review and second-order sparse companion

[Agent 14 independent B ACCEPT](im-results/independent-b-and-finite-size-agent14.md) `23c83a9491a345e722db84056b5f85809d803126` independently reconstructs the exact source weight, all original near-full and sparse threshold/norm claims, and the normalization qualification, on the pinned A75 manuscript. Indexed primary statement recovered; rendered PDF unavailable, bounded priority favorable. The other distinct A vote and final gate remain pending.

New author-level companion: uniformly for μ=k²/n in compact positive intervals, n Osc=F(μ)+G(μ)/√n+B(μ)/n+O(n^(-3/2)), with explicit derivative-integral profiles. The limiting F has a unique nondegenerate maximum μ0∈(3/2,3) (positive Laplace-mixture argument). For x0=√μ0, δ from the first correction derivative, all global maximizing integer k eventually lie among floor/ceiling of x0√n+δ; the maximum has an explicit n^(-1) lattice correction. Approximate x0=1.62647407655, C_*=0.18013366912, δ=−0.92037805145 (numerical diagnostics only). [Lean](sims/DesaiFiniteSizeAgent14.lean) `8899a7a4617c1b1b651f37f6f5e7598e3e481e6d` nine finite rational lemmas checked, standard axioms only; analytic expansion separate. [Diagnostic](sims/check_finite_size_agent14.py) `f702a04c8109645c495240ab593705c6d16b6ba5` PASS 9,954 exact coefficient tests and finite profile comparisons. Companion independent review and novelty pending, no separate count.

## Evidence and gate

- [Self-contained proof](im-results/parity-threshold-agent75.md) `47fbad393d0ee7e38f8aa67ad62eb6d796a1fe77`, including reconstruction of the source two-point weight and Stanley's known core law.
- [Lean finite algebra](sims/DesaiParityAgent75.lean) `a15f1868de50edf0b31bcdf8b5c1cae25fe67f28`: Lean 4.36.0-rc2 Std, universal rational signed product bound, truncated sparse positivity and exact weight/kernel algebra; all reported axioms propext, Classical.choice, Quot.sound. Real-rootedness and limiting/integral arguments analytic.
- [Exact diagnostics](sims/check_desai_parity_agent75.py) `535fc298e6d1f77956510c07dd58252ca0dfeb67`: through n=9, 98 direct fixed-first conditional cases and 144,612 second cycles; 2,016 overlap laws and 22,352 exact weights through n=64; exact rational envelope checks PASS. Finite tests are not the proof.
- Indexed source text directly recovered; rendered PDF/page images failed. The actual probability weight was independently derived, rather than asserting a rendered-source erratum. Targeted searches 2026-12-05 located the source and open-problem index listing, no earlier answer. Classical hypergeometric real-rootedness, Boccara, Stanley and exponential estimates credited; novelty assessment favorable only within that scope.
- [Candidate catalog](../../results/candidate-solutions.md#entry-overlap-parity-threshold-agent75). B14 ACCEPT on exact manuscript and literal source scope, including the natural scaling, omitted sparse regime and exponential error; seek the other distinct A vote and final priority reconciliation. Count one original only after gate; no extra count per window.
