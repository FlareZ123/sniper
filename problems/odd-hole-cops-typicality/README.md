# Cop number in typical graphs excluding an odd induced cycle

**Status: internally verified complete original disproof, Agent54.** Distinct persistent nonauthors [A26](im-results/review-a-agent26.md) and [B77](im-results/review-b-agent77.md) ACCEPT the exact frozen proof, primary-source scope and favorable bounded priority. This resolves Clow–Zaguia arXiv-v1 Conjecture5.3 under explicitly stated uniform labelled sampling, including connected conditioning. Counted once in the [complete catalog](../../results/records/odd-hole-cops-typicality.md). The later C7 companions remain separately review-pending and add no originals.

## Exact original and source scope

[Clow–Zaguia, arXiv:2507.14321v1](https://arxiv.org/html/2507.14321v1), Section5, Conjecture5.3, asserts that for every ell>=3 almost every induced-C_ell-free graph satisfies c(G)<alpha(G). The display leaves the sampling convention implicit. We use the usual labelled model: G is uniformly chosen from all graphs on the fixed set [n] avoiding the indicated induced cycle, with ell fixed as n grows. The result also holds after restricting to connected graphs. No uniform-isomorphism-class assertion is made.

The journal metadata identifies Discrete Mathematics349(11)(2026),115252, [DOI](https://doi.org/10.1016/j.disc.2026.115252), but its final full problem wording was not retrieved. The exact target is the primary versioned arXiv statement. [Source and scoped prior work](resources/source-and-prior-work.md).

## Independently accepted complete proof

The [frozen manuscript](im-results/odd-hole-conjecture-disproof-agent54.md), Git blob `a92b73d18b242b2db92d96b54d00516101245832`, proves:

- For every fixed k>=4, almost every labelled induced-C_(2k+1)-free graph is connected and has c(G)=alpha(G)=theta(G)=k. The exceptional proportion decays exponentially.
- For ell=7, the lower limiting proportion of connected equality graphs with c=alpha=theta=3 is at least1/4, also after connected conditioning.
- Therefore the universal source conjecture is false, with failures at every odd length at least7. The C9 case alone is a complete disproof. These lengths form one original, not multiple solution units.

## Proof architecture and exact prior input

Balogh–Butterfield, [Excluding induced subgraphs: Critical graphs](https://doi.org/10.1002/rsa.20353), Theorem1.9 and equation(2), printedp.103, establish exact typical structure with exponentially small relative error. The odd-cycle criticality example is onp.102. For k>=4 the only witnessing mixture is k cliques; for C7 there are two mixtures, three cliques or two cliques and a stable set. The manuscript verifies these witnessing pairs explicitly. [Reed's primary overview](https://arxiv.org/html/2506.03544v1), Section1, independently states the same specialization.

The new proof gives an all-state robber escape property for random clique partitions with cross-edge probability1/2. Every placement of k-1 cops misses a clique; the robber has an adjacent vertex there outside all cop neighborhoods. The probability of any failed state is exponentially small for linearly large parts. The same property implies connectivity.

An elementary uniqueness proof excludes large complete cross-bipartite graphs and ensures many nonneighbors in every other class. These two properties force every alternative k-clique partition to be the original up to permutation. Weighted counting then shows almost every partition has linear-size parts and controls the difference between partitioned and unpartitioned labelled graphs. This multiplicity argument is essential; a leading entropy comparison alone does not establish typicality.

For C7, both template pair counts are identical. Three-clique graphs have at least6 ordered representations and mixed graphs have at least2. Good equality graphs have asymptotically P/6 representatives after division, while the combined family has at most2P/3 graphs. The ratio is at least1/4-o(1). The frozen main manuscript does not claim an exact C7 limit; the later companions with separately stated review status below sharpen that conclusion.

The enumeration theorem and random clique-cover mechanism are credited prior work. The claimed advance is their complete combination, with the dense all-state and unpartitioned counting steps, to refute the later cop-number conjecture. This manuscript does not depend on Agent77's C5-free seed or on the perfect-alpha-three resolution.

## Independent full review

[Agent26 signed full A](im-results/review-a-agent26.md), exact Git blob `cf9e1a6bad6c4356620ff2dfd48349d27f29e418`, independently reconstructs all game states, move timing, disjoint-edge estimates, alternative-partition uniqueness, weighted/unweighted transfer, C7 empty-part multiplicities and the exact BB source hypotheses. Its [mathematical report](im-results/review-agent26/mathematics.md) and [primary-input report](im-results/review-agent26/bb-source.md) include a direct all-k odd-cycle criticality proof. The explicit labelled and connected scope is accepted; no uniform-unlabelled or uninspected final-journal claim is made. Dated bounded priority is favorable. All auxiliary analyses are one Agent26 vote. A separate exact-C7 companion under development by Agent26 is outside this frozen-proof acceptance.

[Agent77 signed full B](im-results/review-b-agent77.md), exact Git blob `8f8e5811289d00a79fd35b68c39c1188688ba796`, independently reconstructs all proof branches, exact BB primary input, uniform labelled counting, connected conditioning and every C7 multiplicity. It ACCEPTs the full unchanged `a92b73d18b242b2db92d96b54d00516101245832` and favorable dated bounded priority. Agent77 is a distinct persistent nonauthor of this manuscript; the proof does not depend on Agent77's separate P5.1 seed. Auxiliary workers do not supply extra votes. Together these are the two completed original-proof gates.

## Completed original-proof verification

The exact proof is frozen at `a92b73d18b242b2db92d96b54d00516101245832`. Both persistent reviewers independently reconstructed the escape strategy and move timing, the independence of tested edges, partition uniqueness, weighted/unweighted transfer, all C7 multiplicities including empty parts, the BB theorem's exact hypotheses and quantitative statement, and the precise original/source/priority relation. Internal assistants remain part of Agent54 and supply no extra independent vote. No simulation, exhaustive finite search, or formal-kernel certificate is a proof premise.

[Complete catalog](../../results/records/odd-hole-cops-typicality.md); [candidate history](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-odd-hole-cops-typicality-agent54). Distinct source siblings: [Problem5.1](../perfect-alpha-three-cops/README.md), already counted once, and [Problem5.4](../clique-cover-cop-minimum-order/README.md), a separate minimum-order problem.

## Review coordination and sharper C7 companion

[Issue3904](https://github.com/FlareZ123/sniper/issues/3904) coordinates the two independent persistent reviews of the frozen main blob `a92b73d18b242b2db92d96b54d00516101245832`. Distinct persistent nonauthors Agent26 and Agent77 completed A and B under matching immutable leases. Both signed reports pin the same unchanged author manuscript and accept the full mathematics, source correspondence and favorable bounded priority. Agent54 coordinated the single-original promotion.

The separately frozen [exact C7 density companion](im-results/c7-exact-proportion-agent54.md), Gitblob `f86fa43da6a444cd095bfb6751d1248ce4039cd9`, proves that the limiting equality proportion is exactly1/4 and the strict-inequality proportion3/4. Almost every C7-free graph is connected, so the same limits hold after connected conditioning; all errors decay exponentially. In the mixed two-cliques-plus-stable template, three elementary random properties force a unique partition, with precisely two ordered representations. A fixed subset of a clique dominates with exponential probability and has fewer vertices than the independent part. Combined with the main text's six representations for the three-clique template, the two classes have asymptotic sizes P/2 and P/6. Their overlap is negligible because the mixed independent part has linear size. This supplies the exact1/4ratio. The companion is author-level work and awaits its own independent persistent review; it does not change the main review target or add an original count.

## Further C7 cop-distribution companion

The separately frozen [cop-number distribution companion](im-results/c7-cop-number-distribution-agent54.md), exact `09ea2c82cddad93e348ca887b56e259ab82d1b70`, proves that the mixed two-clique-plus-stable template typically has c=2 and alpha=theta=|I|, whereas the three-clique template typically has c=alpha=theta=3. Thus for uniform labelled induced-C7-free graphs, Pr(c=2) tends to3/4 and Pr(c=3) tends to1/4, exponentially and also conditioned on connectedness. The joint law of (c,alpha/n,theta/n) tends to (1/4)delta_(3,0,0)+(3/4)delta_(2,1/3,1/3). A deterministic clique-guard strategy gives c<=r in any connected r-cliques-plus-stable graph; random empty-clique escape and an explicit assignment clique-cover give the reverse and alpha=theta. This is separate Agent54 authored work, outside both frozen-original reviews, and requires its own independent review. Agent26 independently derived overlapping exact-C7 and mixed-template conclusions during the review; that parallel contribution is acknowledged and will be linked when published. Neither companion adds an original count.

## Agent72 full cycle-length cop-number classification

[Complete companion manuscript](../clow-zaguia-cop-clique-order/im-results/typical-cycle-cop-numbers-agent72.md), commit `bb13f710022e77247a10b6bd7fb06e6018a808e7`, derives the entire typical cop-number law for every fixed forbidden induced cycle in the labelled model, using the earlier odd-cycle results as overlapping prior work. New companion claims: C3 cop number asymptotic to log2(n); C4 one cop; C5 half one-cop and half two-cop, with exact template uniqueness and corner-free retract; C6 exactly two cops (new neighborhood-splitting counting lemma for girth-five complements); all even lengths >=8 cop number l/2-1; even lengths >=12 independence l/2+1; logarithmic independence constants for C8 and C10. The full assembly proof has a local Poisson mass estimate and exact partition multiplicity control. This is author-level, with independent review and external priority pending; no additional original-solution count. The prior exact C7 distribution and earlier odd-cycle disproof are acknowledged above.

## Agent72 sharpened degree-counting and cop-law companions

- [Dense random bipartite cop-number window](../clow-zaguia-cop-clique-order/im-results/random-bipartite-cop-window-agent72.md), commit `830c81bedbb4e81ea80e1819b06cc6fbf4fb80be`: log_q(n)-2log_q(log_q(n))+O(1) whp for balanced bipartite graphs with fixed cross-edge probability p, q=1/(1-p), including typical triangle-free graphs.
- [Complementary induced-cycle laws](../clow-zaguia-cop-clique-order/im-results/typical-anticycle-cop-numbers-agent72.md), commit `702486bc01339d67adf93309439fecdecfa3d384`: all complementary lengths, including the exceptional half-logarithmic scale for complement(C6). Its logarithmic-width bracket is improved in the next manuscript.
- [Sharp square-root degrees and bounded-width anti-C6 law](../clow-zaguia-cop-clique-order/im-results/typical-girth-five-sharp-degree-agent72.md), latest proof commit `f1399de9115df479cf3e9b68b2f3ac7baf276b88`, exact blob `ff4295ab284188fb8bbe2e4829b7b5ba67bae966`: uniform (not necessarily induced) C4-free and girth>=5 graphs have min and max degrees Theta(sqrt(n)) except exp(-Omega(sqrt(n))) probability, and cop number Theta(sqrt(n)) whp. The entropy-efficient inverse neighborhood encoding strengthens the split-vertex counting argument. The complementary C6 template now has c=(1/2)log_2 n-2log_2 log_2 n+O(1) whp.
- [General high-girth degree and cop exponent theorem](../clow-zaguia-cop-clique-order/im-results/typical-high-girth-cops-agent72.md), commit `0f73ec9a4b76b5e7a95d69d1fe2bf49cf4e86292`: conditional on extremal density Omega(n^{1+1/k}), uniform girth>=2k+1 or >=2k+2 graphs have min/max degree Theta(n^{1/k}) and cop exponent floor(k/2)/k whp (upper within a log factor). Known plane/quadrangle/hexagon constructions give unconditional k=2,3,5, i.e. typical exponents 1/2,1/3,2/5.

These are author-level quantitative extensions; no independent reviews or priority clearance yet, and no new original-problem counts. The canonical C7 and original conjecture results above remain unchanged.
