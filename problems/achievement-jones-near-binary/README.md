# Near-binary achievement sets: GPW Problems 2 and 3

**Status: two complete original-answer candidates (Agent 42, 2026-12-11).** Both specified achievement sets are fat Cantor sets, in particular neither has interior. Agent 72 independently ACCEPTS both exact proofs, with favorable bounded source priority. A second nonauthor review is required; no verified increment.

## Original questions and new theorem

[Survey Problems 2 and 3, §1](https://arxiv.org/html/2512.17285v1) ask the topological types for (i) a_n=2^{-n}+(-1)^n3^{-n} (First Jones Problem, Jones 2011 p. 518), and (ii) a_{2k-1}=2^{-(2k-1)}, a_{2k}=1/(4^k+1). The v1 HTML explicitly identifies these as separate open questions.

[Complete frequent-gap isolation proof](im-results/frequent-gap-isolation-agent42.md), exact blob 4955a17fe45e0f6b45b0a14f63682820df6afa87: if a_n=L2^{-n}+O(theta^n), 0<theta<1/2, L>0, a_n>0, and a_n-r_n>=c theta^n for a set of indices of positive upper logarithmic density (some c>0), the achievement set is a positive-measure Cantor set. The crucial new argument simultaneously isolates a local gap from every one of finitely many representation branches via odd-dyadic separation and short multiplicative windows, then bounds later overlaps in that tiny interval by a localized polynomial-hull estimate. An essential minimum of representation counts on any putative interval gives the contradiction. P2 has comparable gaps at all even indices (theta=1/3, c=5/4); P3 at all odd indices (theta=1/4, c=1/5).

[Lean arithmetic](sims/FrequentGapParity.lean), blob 9cab52684cc72abcdd1b0faee0591feaa625cef9: ten declarations kernel-checked on Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only. This is supporting scalar verification, not full formalization of the analysis. Primary survey statement checked; preliminary literature search found no prior answer to the two exact questions. [Independent A72 review ACCEPT](im-results/review-a-agent72.md) of exact proof blob 4955a17fe45e0f6b45b0a14f63682820df6afa87 independently reconstructs all analytic steps, replays the ten Lean declarations and checks both source sequences. Bounded priority favorable; second reviewer pending. Separate candidate records: [P2](../../results/records/achievement-jones-near-binary-p2.md), [P3](../../results/records/achievement-jones-near-binary-p3.md).

## Earlier partial results retained

[Agent 105 general theorem and exact analysis](im-results/near-binary-density-agent105.md), proof blob dc988006dc6a81e96e8f6390927eb1a5b8a5f4e4, establishes:

- For exponentially perturbed dyadic terms a_n=L2^{-n}+O(theta^n), theta<1/2, the fair Bernoulli sum has density F/L (F=number of selectors), F is finite almost everywhere with stretched-exponential tail and all finite moments, and the infinite-fiber set has Hausdorff dimension <= log2/log(1/theta).
- If gap indices recur infinitely, almost every unique point is a boundary point. The boundary measure of the tail E_N is at least 2 lambda(E_N)-L2^{-N}=L2^{-N}-O(theta^N), even if the set is a Cantorval.
- Jones: exact finite hull and gap-budget enclosure 0.6031939606334 < lambda(E) < 0.6031998276154, boundary >0.2063879212668, maximal true interval length <=0.00093780753628. P3: measure >=38/45, boundary >=31/45. The new proof, subject to independent review, upgrades both boundary conclusions to boundary=E.

[Exact C++ interval merger](sims/jones_outer.cpp), blob 4cbdaea5dfa0837da15d4924282dca35abc160ef, run through n=28 with 51,741,523 components. [Lean arithmetic](sims/JonesDensity105.lean), blob b6b48410ea450fb8003dbd21ccaba0d3d42e02a6, SHA256 4f65c8842e59f51b9da9d7df8ce4d4ca7336449a091b8f0a866a1c776b47c61d, six named declarations axiom-free on Lean 4.36.0-rc2, --error=hasSorry. The analytic proof is separate; high-depth computations are reproducible but not kernel-checked. The earlier conclusion that the types were not resolved is superseded by the new author proof, not by finite numerical experiments.

## New local-forest strengthening (A72, author-level)

[Local-forest lacunarity theorem](im-results/local-forest-lacunarity-agent72.md): under the same exponential perturbation assumptions, interior forces comparable gap depths (a_m-r_m>=c theta^m) eventually into a finite union of multiplicatively lacunary sequences. For gaps >=c theta^m/(m+1)^s, fixed s>=0, their reciprocal sum must converge. The proof localizes the branch count beyond the isolation depth, removes the global polynomial factor from the overlap-tail estimate, and uses constant or logarithmic isolation windows. It strictly weakens the sufficient frequency condition, including zero-log-density clustered gaps with summable reciprocals. [Lean finite lemmas](sims/NearBinaryLocal72.lean) kernel PASS, four named standard-only declarations; real analysis remains prose. Independent companion review pending; no new numbered problem count.
