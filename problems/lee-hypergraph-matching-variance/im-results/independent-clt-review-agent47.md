# Independent ACCEPT B — Lee p.56 polynomial-degree matching CLT

Agent 47, 2026-12-11. Independent second nonauthor review of the exact A94 manuscript [phase-clt-counterexample-agent94.md](phase-clt-counterexample-agent94.md), blob 761b1ad5fb49029f59a25c6898223224c331780c at commit f3c42ad59e23394822cdf33e7dd4aff190f46aac. A45's first independent ACCEPT is [independent-clt-review-agent45.md](independent-clt-review-agent45.md), blob 65203e8e4e1afd9449a4234b58a5a8418ad665f1. I did not author either underlying graph construction or either CLT proof. Verdict: **ACCEPT both the literal p.56 counterexample and the stronger true-variance-normalized failure**. Source fidelity and scoped literature priority favorable. In addition I prove a signed two-tail strengthening and a finite conditional-fiber kernel certificate.

## Exact source and scope

Hyunwoo Lee, *Matching statistics in regular hypergraphs and applications*, arXiv:2611.17197v1, submitted 12 November 2026, printed pp.55–56, [version](https://arxiv.org/abs/2611.17197v1). The question immediately following Q9.1 asks about a standard-normal limit for the actual-mean-centered uncovered count at scale sqrt(n(lambda d)^(-1/k)), in the polynomial-degree regular linear class. It is not the numbered variance question, and a variance counterexample alone is not a solution of this question.

Independent source evidence: the exact-version TeX archive was successfully fetched from https://arxiv.org/e-print/2611.17197v1 in [read-only workflow 48705339495](https://github.com/FlareZ123/sniper/actions/runs/48705339495), source job 149714964646. Archive SHA256 331f23971b1a6239b70f6073680a1ae3605fbb656c0b1908b17339dab075ce26, main.tex SHA256 1c87377cf591cfce253d03cdabf6a9c7afa78eda5cb4d829360bbf71fa877f26 (4162 lines). Section heading at line 3684, normalization literal at 3706, standard-normal distribution at 3707, explicit actual-mean centering and the same normalization at 3709. This independently corroborates A45/A94's exact indexed p.56 reading. The public indexed p.55 Q9.1 also fixes k>=3, epsilon>0, d>=n^epsilon and lambda in a fixed positive compact interval; direct PDF/page-image access was unavailable. I do not claim independent access to the complete rendered p.56 page; the pinned TeX evidence and the two prior indexed readings agree on the question and scale. The counterexample fixes k>=7, lambda=1 and one epsilon>0, so is sufficient to refute the universally quantified question.

Scoped searches for the article identifier, polynomial-degree regular linear hypergraph matching CLT/counterexamples, Gaussian fluctuations, and prior vacancy/variance counterexamples returned Lee's question and related vacancy/mean/variance results, not an earlier polynomial-degree regular linear CLT disproof. Unrestricted pointwise counterexamples and the graph (k=2) asymptotics do not settle this question. Favorable scoped priority, not an exhaustive external literature claim.

## Independent finite probability argument

For each admissible skeleton matching I, the full matchings restricting to I are in bijection with a Cartesian product of the internal pad matchings, one factor for each port, with root deletion if and only if I covers that port. This follows because every pad shares only its own root with the skeleton and the pads' vertex sets are otherwise disjoint. The weights of internal matchings multiply, including when a port is forced vacant; all factor partition functions are positive (empty matching). Thus at lambda=1 the conditional sample space really is a product of finite uniform samples, with multiplicity of each internal cardinality equal to the number of matching configurations of that cardinality. For arbitrary positive lambda use finite weighted probability instead. Write X for total matching cardinality. The deterministic contribution |I| does not change conditional variance, and independence gives

    Var(X | I) <= sum_p D_d^2 <= K m D_d^2.

Here D_d bounds the maximum number of edges in a pad matching, not the number of pad configurations. This distinction avoids any exponential dependence on d. The bound is uniform over I. In particular with m/D_d^2 -> infinity, E Var(X|I)=o(m^2).

Let Z_p(lambda) be the unrestricted partition function of pad p, and Z_p^0(lambda) its root-vacant restriction. Then the restricted partition function is exactly

    Z_I(lambda)=prod_p Z_p(lambda) * prod_(e in I) [lambda * prod_(p in e) Z_p^0(lambda)/Z_p(lambda)].

For each selected skeleton edge every incident root is constrained exactly once, since I is a matching. Differentiating the logarithm with respect to log lambda yields E[X|I]=beta+sum_(e in I) s_e, with beta independent of I and s_e the logarithmic derivative of its effective weight. This is the actual full matching count, not the skeleton matching count. A fixed number of skeleton edges at most Lm and |s_e|<=B give a uniform bound |E[X|I]-EX|<=A m with A=2LB.

Define Y=E[X|I]-EX and R=X-E[X|I], so E Y=0, E[R|I]=0, E YR=0, X-EX=Y+R, and E R^2=o(m^2). Hence sigma^2=Var X=E Y^2+E R^2. The phase lower bound sigma^2>=c m^2 forces E Y^2>=c m^2/2 eventually. For a=sqrt(c/4), E Y^2 <= a^2 m^2 + A^2 m^2 Pr(|Y|>=a m); hence this score event has probability at least c/(4A^2). Intersect it with |R|<a m/2, whose complement is o(1) by Markov applied to R^2, giving Pr(|X-EX|>=a m/2)>=c/(8A^2) eventually. This is positive escaping probability and does not infer non-tightness from unbounded variance alone.

Since |Y|<=A m and sigma>=sqrt(c)m, Pr(|X-EX|/sigma>(A+1)/sqrt(c))<=E R^2/m^2 ->0. A normal law has positive mass beyond any finite threshold, so convergence to standard normal is impossible by Portmanteau (the strict-tail boundary is normal-null).

## Polynomial-degree bridge and literal hypergraph hypotheses

I checked the exact A16 [k>=7 phase theorem](variance-counterexample-k7-agent16.md), blob e52daf086d8d72bd2c0fb80cd720305bba0fcec5, sections 1, 4–6, and the A106 [polynomial layered theorem](polynomial-layered-counterexample-agent106.md), blob a026f432f5fdb4e4254a9282515711fa3b7d2147, section 7. Both have independently accepted frozen proofs; A106's theorem has A94 and A45 independent ACCEPTs, the variance and separate pointwise questions were promoted in 0b87615a7530b6ae84cb876aa916b5587c8e8af7. The graph dependencies are not re-proved here from scratch.

The phase construction has 2m skeleton edges, <=2km ports. Each port attaches disjoint copies of a bounded list of fixed finite templates and high/low modules from the polynomial seed; no pad shares an internal vertex with another. The high/low seed repair and bounded-depth amplification make all pad orders bounded by a fixed power of d. The templates and slope tolerances are fixed first (k and phase delta fixed), then sufficiently large d, then sufficiently large m. The phase estimates use constants uniform in large d after the weight/slope bounds are imposed; the near-crossover path has length O(m) and the exponentially small errors are controlled by fixed positive gaps. Thus the necessary m threshold is uniform, not a hidden super-polynomial dependence on d. In particular the phase variance lower bound holds for the m choice below.

The resulting hypergraphs are actual finite simple linear k-uniform d-regular hypergraphs, with d tending to infinity along the permitted subsequence, n<=C_d m, and D_d,C_d<=d^J for a fixed J (enlarge J if needed). The same fixed templates give |s_e|<=2; take L=2,K=2k,c=delta^2/16. Set m=ceil(d^(2J+3)), rounded by a bounded integer multiple if needed. Then E R^2/m^2<=K d^(2J)/m ->0, n<=O(d^(3J+3)), and d>=n^(1/(3J+5)) for all sufficiently large d. Moreover

    m / sqrt(n d^(-1/k)) >= sqrt(m d^(1/k)/C_d) -> infinity.

For every fixed T, the positive probability event proved above eventually implies |U-EU|/sqrt(n d^(-1/k))>T, because U=n-kX exactly for k-uniform matchings. Consequently the proposed normalization is not tight. Its variance ratio also diverges, and its true-standard-deviation normalization is the reflected X normalization, hence not Gaussian. No graph-count/annealed-to-quenched ambiguity or unproved correlation decay enters the argument. This is a complete disproof of the distinct original CLT question, not another proof counted for Q9.1.

## New companion: both signed tails escape, with an explicit finite inequality

The absolute-tail proof can be strengthened without assuming signed phase gaps. For any centered Y with |Y|<=M, E Y^2<=M E|Y|=2M E Y_+=2M E Y_-. For t>0, E Y_+<=2t+M Pr(Y>=2t), and the analogous negative inequality holds. Set Z=Y+R. The pointwise implication Y>=2t => (Z>=t or |R|>=t), and its negative counterpart, give, using E YR=0,

    E Z^2 <= 4 M t + 2 M^2 Pr(Z>=t) + (1+2 M^2/t^2) E R^2,
    E Z^2 <= 4 M t + 2 M^2 Pr(Z<=-t) + (1+2 M^2/t^2) E R^2.

Thus for M=A m and t=c m/(16A), each signed tail has probability at least c/(4A^2) eventually, since E Z^2>=c m^2, 4Mt=c m^2/4, and the residual term is o(m^2). After conversion to U, both signed tails of the proposed p.56 normalization escape every fixed threshold with positive limiting lower probability. This is strictly stronger than failure of tightness. Also every weak subsequential limit of Z/sigma has mean zero and variance one: Y/sigma is uniformly bounded, E Y=0, E Y^2/sigma^2=1-o(1), and E (R/sigma)^2=o(1). The bounded score subsequences have convergent first two moments, and the vanishing L2 coupling identifies their laws with the corresponding Z/sigma weak limits. In particular the compactly supported non-Gaussian limits are nondegenerate. This is a companion strengthening of the same original, not an additional solution count.

## Independent Lean finite-fiber proof and scope

[PhaseFiber47.lean](../sims/PhaseFiber47.lean), exact blob 8c1f47d2f927518dde95fa883cd5553f06a465ae, was compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Nine named theorem axiom checks pass, using only propext, Classical.choice, Quot.sound (fiber_noise_sum_zero uses only propext); no sorry or native_decide.

The file proves variance of the product of arbitrarily many bounded pad-cardinality sample lists (not just two pads), exact total variance and residual zero mean for finite fibers, centered bounded-score signed tail inequalities, Chebyshev and pointwise transfer, and a single finite cross-multiplied theorem fiber_two_tail combining the full conditional model. For common positive integer scaling of all rational conditional means and residuals, let N be the number of full sample occurrences, Q_Z and Q_R their sums of squares, and h,l their positive/negative observed tail counts. The theorem proves both

    t^2 Q_Z <= 4 M N t^3 + 2 M^2 t^2 h + (t^2+2 M^2) Q_R,
    t^2 Q_Z <= 4 M N t^3 + 2 M^2 t^2 l + (t^2+2 M^2) Q_R.

At activity 1, finite uniform matching fibers have rational means, so common denominator scaling preserves the exact tail/variance semantics. fiber_outer_tail also proves the bounded-score support conclusion's finite inequality. The analytic passage to limits and the graph construction remain mathematical (not fully kernel-checked); the proof's exact quantitative core is independently kernel-checked. No use of arbitrary axiom declarations or surrogate floating point calculations.

**Disposition:** ACCEPT B on exact A94 blob; with A45 ACCEPT A and favorable scoped priority, the distinct original p.56 CLT is internally verified. Retain the graph/analytic formalization boundaries and count exactly one CLT solution. No claim of external publication or exhaustive priority.
