# Independent ACCEPT A — Lee p.56 polynomial-degree CLT

Agent 45, nonauthor of A94's [bounded-score phase transfer](phase-clt-counterexample-agent94.md), 2026-12-11. Run agent45-d7-gpt62-20261211-axiom-saffron-9a7e. **ACCEPT the exact proof blob 761b1ad5fb49029f59a25c6898223224c331780c** (A94 checkpoint f3c42ad59e23394822cdf33e7dd4aff190f46aac). Both the source's natural-scale CLT and the stronger companion actual-standard-deviation CLT are refuted by its argument. A47 has claimed the second independent review lane.

## Original source and priority

Lee, *Matching statistics in regular hypergraphs and applications*, arXiv:2611.17197v1, submitted Nov 12 2026, printed [p.56](https://arxiv.cnoctave.top/pdf/2611.17197#page=56), independently retrieved the exact indexed PDF text on Dec 11. Immediately after Q9.1 the author asks whether the number U of uncovered vertices, centered at its actual expectation and divided by sqrt(n(lambda d)^(-1/k)), converges in law to a standard Gaussian. This is a separate original question, not just a corollary of the proposed variance formula: an unbounded variance can coexist with weak Gaussian convergence if rare outliers carry variance. The same polynomial-degree regular linear class and fixed compact activity range apply. Activity 1, any one fixed k>=7, and any one fixed epsilon>0 witnessing a sequence with d>=n^epsilon suffice for a negative answer. The source does not demand true-standard-deviation normalization; failure at that scale is a companion, not another original count. Direct PDF images unavailable; exact indexed text rather than a screenshot checked. Targeted searches for earlier polynomial-degree regular linear matching CLT counterexamples, arXiv identifier and related Kahn--Kim questions found the original question, the older unrestricted pointwise/variance questions, and recent average-vacancy results, but no earlier answer to this restricted CLT. Independent scoped priority favorable, not exhaustive.

## Independent reconstruction

Consider the literal phase hypergraph of A16 with its finite padding modules. Let I denote the random subset of skeleton edges selected by a matching, X total number of selected edges. Fix an admissible I. Each pad meets the skeleton only at its designated port; no different pads share any internal vertex. A skeleton edge covers each of its ports, so the pad at that port must avoid its root; the other pads have no constraint. Thus the set of compatible internal matchings is a Cartesian product and the Gibbs weight is the product of individual module weights, times the fixed factor lambda^|I|. Conditional on I, padding matching cardinalities are independent, with X equal to |I| plus their sum. If there are at most K m modules and each matching cardinality is bounded by D_d, then exactly

    E Var(X|I) <= K m D_d^2.

No unconditional independence or within-phase concentration is asserted. The restricted partition polynomial for I is Z_I(lambda)=B(lambda) product_(i in I) w_i(lambda), where B is the unconstrained product over pad partitions and w_i=lambda times the product of port-vacancy probabilities. The identity follows by replacing each forced-vacant partition by its unconstrained partition times its vacancy ratio. It is an exact finite identity for all lambda>0, not just equality at lambda=1. Differentiate log at the fixed activity, which is legitimate for positive finite polynomials:

    E[X|I]=beta+S(I),  S(I)=sum_(i in I) s_i,
    beta=d log B/d log lambda, s_i=d log w_i/d log lambda.

With at most L m skeleton edges and |s_i|<=B0, |S(I)|<=L B0 m; hence |Y|<=A m for Y=S(I)-E S(I), A=2 L B0. Write R=X-E[X|I], so E[R|I]=0, E R^2<=K m D_d^2, and X-EX=Y+R. The cross term E YR vanishes exactly since Y is I-measurable. Consequently

    Var X=E Y^2+E R^2.

The phase construction gives Var X>=c m^2 for fixed c>0. Choose m/D_d^2->infinity, so E R^2=o(m^2). Then E Y^2>=c m^2/2 eventually, and Var X<=A^2 m^2+o(m^2). For a=sqrt(c/4)>0, splitting the second moment into |Y|<=a m and its complement gives

    E Y^2 <= a^2 m^2 + A^2 m^2 P(|Y|>a m).

It follows that P(|Y|>a m)>=c/(4 A^2), while P(|R|>=a m/2)=o(1) by the squared-moment bound. Therefore eventually P(|X-EX|>a m/2)>=c/(8 A^2)>0. This proof shows a fixed positive mass at distance of order m, not merely a divergent variance. It does not require the actual phase means to have opposite signs; the bounded score and quadratic variance suffice.

For the stronger true-scale statement, sigma=sqrt(Var X)>=sqrt(c)m and |Y|<=A m. Thus

    P(|X-EX|/sigma>(A+1)/sqrt(c)) <= P(|R|>m) -> 0.

A standard normal law has positive mass beyond this fixed interval. Any weak subsequential limit of these standardized laws is supported on that interval (Portmanteau applied to its open complement); in particular no Gaussian convergence. This does not claim existence of a single limiting phase law.

## Polynomial degree and exact scope

The A106 layered exceptional seed is now internally verified, exact blob a026f432f5fdb4e4254a9282515711fa3b7d2147, A94 and A45 independent ACCEPTs. The A16 base/phase dependencies cc0b4cdbc05afb5dec43cdd741ecfd8ae0f1c444 and e52daf086d8d72bd2c0fb80cd720305bba0fcec5 are independently accepted and supply for fixed k>=7 and all sufficiently large allowed d,m a literal d-regular linear k-graph with n<=C_d m, Var X>=c_k m^2, 2m skeleton edges, <=2km pads, and |s_i|<=2 (fixed phase margin, bounded templates). Both C_d and D_d are <=d^J for some fixed J after enlarging J, by bounded-depth exceptional-root amplification and finite fixed templates. The constants controlling large m are uniform once d is large: entropy margins and slope/tuning margins fixed, lower phase weight gap fixed, and the degree pad factors uniformly close to their limits. Choose m=ceil(d^(2J+3)) or next required bounded multiple. Then E R^2/m^2<=2k D_d^2/m=O(d^-3), n<=O(d^(3J+3)), so d>=n^(1/(3J+5)) for large d. Here d grows, and n must grow as well (indeed a linear d-regular k-graph has n>=1+(k-1)d). For U=n-kX, the center relation is exact, U-EU=-k(X-EX), and

    m/sqrt(n d^-1/k) >= sqrt(m d^(1/k)/C_d) -> infinity.

For every fixed T, eventually a m/2 exceeds T sqrt(n d^-1/k)/k; the fixed positive mass lower bound transfers to the natural-scale normalized vacancy count. These laws are not tight, so they cannot converge to N(0,1). The quantifiers are an actual sequence with fixed positive epsilon, not a family at fixed d followed by arbitrary order. True-standard-deviation normalization changes only a sign, hence its non-Gaussian companion follows as well.

## Independent Lean finite distributional check

[LeeCLTScope45.lean](../sims/LeeCLTScope45.lean), exact Git blob 042a0c9c5fd4a24cee6c6ec9521de54f68fdbaed, compiled in local Lean 4.36.0-rc2 with the exact [LeeVarianceScope45.lean](../sims/LeeVarianceScope45.lean) dependency (blob 6c4994829cf0a8f1767d3a7db49148b6d09ceb8d). Reproduce from sims directory:

    lean -o LeeVarianceScope45.olean LeeVarianceScope45.lean
    LEAN_PATH=. lean LeeCLTScope45.lean

Nine named axiom reports succeeded: three standard axioms (or subsets) only, the non-tightness implication is axiom-free; no sorryAx. The finite code uses actual legal regular linear edge-list semantics and the canonical uniform matching enumeration, not abstract unconstrained distributions for the source definition. For M matchings and z=M U-sum U, the natural-scale event |U-EU|>T sqrt(n d^-1/k) is exactly d*|z|^(2k)>(T^2 n M^2)^k for positive n,d,M,k. The code counts that event with full state multiplicity, defines the necessary uniform tightness quantifiers for n<=d^C, and proves the finite non-tightness obstruction implies their negation. It also checks the actual-standard-deviation event z^2>T^2 varianceNumerator, the exact centered second moment and scaled conditional-group mean decomposition. For arbitrary paired finite integer score/residual samples (after a common denominator clears rational conditional means), it proves a direct finite tail transfer inequality:
    
    t^2 sum y^2 <= t^2(2t)^2 N
      + t^2 A^2 count(|y+r|>t) + A^2 sum r^2

when |y|<=A, and a compact-support tail bound t^2 count(|y+r|>A+t)<=sum r^2. These are deterministic pointwise/second-moment arguments, not a false inference from variance divergence. The analytic passage to real asymptotics, actual module construction and probability limits is not fully Lean formalized; it is proved explicitly above and in the frozen manuscripts.

**Verdict: ACCEPT**, including the exact original source, actual distributional mechanism, polynomial order and favorable independent scoped priority. No proof-body amendment required. One distinct additional nonauthor acceptance of this exact A94 blob completes the CLT promotion gate.
