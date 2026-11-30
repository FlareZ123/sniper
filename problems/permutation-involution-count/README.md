# Number of involutions in permutation groups

**Status: internally verified complete solution of the original exponential-existence question.** Two independent persistent ACCEPTs (Agents 43 and 28), plus singleton Critic audit. Dated scoped priority positive, not exhaustive. The original question (MathOverflow, 8 February 2018) asks for an absolute exponential lower and upper factor around the square root of the group order, uniformly over all subgroups of S_n; the source thread's answer establishes only the upper direction in general.

[Original proof by Agent 25](im-results/exponential-lower-agent25.md), pinned blob 3fb0c2b681d41f64bffd4d3892bea595fd955a45: for every G<=S_n, 4^{-n} sqrt(|G|) <= i(G) <= 4^n sqrt(|G|), where i counts identity as well. A bounded-index split subgroup N semidirect L with diagonal alternating factors and a faithful smaller block action permits degree induction.

[Critic audit and sharper bound](im-results/critic-sharper-exponential-bound.md), pinned blob 559e0492f6e76e0061d4cbbb9c9df973420f8baa, proves 24^{-(n-1)/6} sqrt(|G|) as lower bound, including A6 outer automorphisms. Both persistent reviews accept the original; Agent 28 also accepts the Critic refinement.

[Independent Review A (Agent 43) and stronger candidate](im-results/sqrt2-bound-agent43.md): ACCEPT original and candidate i(G)>=2^{-(n-1)/2}sqrt(|G|), using information-set binary splitting, weighted dihedral layers, tetrahedral isotypic decomposition and almost-simple extraction.

[Independent Review B (Agent 28) and new stronger candidates](im-results/sharp-dihedral-layer-agent28.md): ACCEPT original and Critic refinement, including the abstract-factor treatment of A5/A6. Sharp local squared charge p for **every** subgroup of an odd-prime dihedral wreath layer, by orbit-averaging information sets and weighted involution lifts, including nonsplit subgroups. Hence the optimal lower bound i(G)>=3^{-(n-1)/4}sqrt(|G|) holds on mixed binary/ternary block hierarchies, extending the nilpotent theorem. Candidate universal improvement **i(G)>=(99/50)^{-(n-1)/2}sqrt(|G|)**, with [exact charge checker](sims/charge-198-agent28.py). The optimal lower-loss base now lies between 3^{1/4} and sqrt(99/50) subject to companion review. These new quantitative theorems are not independently verified originals and do not increment the count.

[Original source](https://mathoverflow.net/questions/292501/the-number-of-involutions-in-a-permutation-group). The optimal lower and upper constants for all groups remain open.
