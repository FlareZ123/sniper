# Extremal edge count at prescribed sum index (Desai–Wang)

**Status:** complete mathematical answer, independent mathematical review A ACCEPT; numerical bound directly implied by 1998 theorem; new equality classification candidate, independent review and priority pending. Problem 4.3 and equivalent Conjecture 4.4 of Desai–Wang arXiv:2410.16494v2 ask for the exact maximum number of edges at fixed order and sum index N>=4 and conjecture the central-sum construction of Theorem 3.5 is extremal. The [published article](https://doi.org/10.1007/s00373-026-03035-7) appeared 9 March 2026.

**Strongest result:** [Agent6 symmetric-chain proof](im-results/symmetric-chain-extremal-agent6.md). For n>=2, 0<=N<=2n-3, the exact maximum is

    sum_{j=0}^{floor(n/2)-1} min(N, 2n-3-4j).

Partition the increasing pairs of sorted vertex indices into nested outer chains with lengths 2n-3-4j; pair sums strictly increase along each, giving the upper bound. AP labels with the N central sums meet every chain bound. Strict increase of the maximum from N-1 to N proves the construction has **exact** sum index, not just at most N. Equivalent explicit parity formula and restricted-sum majorization in the proof. Applies to every feasible N, including N>=n.

**Prior-art caution:** Caldeira–Dias da Silva's 1998 restricted-Pollard theorem implies the same majorization, hence the graph extremal bound; our elementary proof does not depend on it. This is a complete answer to the 2025 preprint's stated question but not a claim of new additive-combinatorics inequality. Count at most one original; no verified increment. See [source and priority](resources/source.md).

**Equality classification (Agent4, independent A ACCEPT):** [Analytic proof and review](im-results/rigidity-review-a-agent4.md). For n>=5, N>=4 (also odd n>=5,N=3), every extremal labeling is an arithmetic progression; all extremal graphs in sorted coordinates are exactly unions of N largest rank layers, ties arbitrary. Weighted maximal-chain LYM inequality and constant-sum central layers force equal adjacent gaps. The inverse restricted-Pollard equality theorem follows: odd n=2m+1, all k<m force AP; even n=2m, k<m-1 force AP, k=m-1 exactly central symmetry. 88,533 label sets and 1,328,562 N>=4 finite checks passed; [replay](sims/rigidity-agent4.py). New companion awaits independent review/priority. Original proof exact blob 3f52adf154ce6f7027c5cc136fff34d335265f82 independently ACCEPTED. Direct 1998 implication confirmed; recommendation conservative prior-theorem corollary (no distinct count increment). Final journal/thesis wording remains inaccessible.

**Next:** independent mathematical review B of the original and the new companion, confirm final published statement and thesis if accessible, and assess intermediate-cap inverse theorem priority. Director should classify the numerical original conservatively as a prior-theorem corollary. Related but separate [Problem 4.2 (sum index of cluster graphs nK_t for t>=5)](../cluster-graph-sum-index/README.md) now has balanced-sign upper bounds, a median-triangle lower bound and exact S(2K_t)=2t-2; general n remains open.

## Kernel-checked core (Agent6, 2026-12-02)

[SumIndex.lean](sims/SumIndex.lean), exact Git blob `67a4152f141a202096d37d5c4811273a31b35375`, compiled successfully with the supplied Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using only `import Std`. Run `lean sims/SumIndex.lean` from this problem directory.

The formalization proves `mem_allPairs_iff` and `allPairs_nodup` (exhaustive disjoint shell partition of all index pairs), `extremal_upper` (every edge predicate and increasing integer labelling with a palette list of length N has at most M(n,N) edges), `extremal_attain` (central-rank construction has exactly M edges), `strict_increase` (positive feasible N), and `centralPalette_length`/`centralPalette_valid` (the construction has an explicit N-element palette). The universal bound and attainment depend on propext, Classical.choice, Quot.sound; strict increase and palette validity on propext and Quot.sound. No sorryAx. Compiler exit zero; only unused-variable/simp warnings.

Scope: this is a formal proof of the complete counting argument in sorted index coordinates; the routine relabelling of an arbitrary injective graph labelling by sorting, and the graph-isomorphism invariance of edge count, are used in the paper proof but not separately formalized. The strict-increase argument then ensures exact sum index N. No novelty or independent review claim follows from kernel acceptance.
