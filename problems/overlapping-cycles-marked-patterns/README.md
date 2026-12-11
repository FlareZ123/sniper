# Overlapping random cycles — closed marked-pattern probabilities

**Source:** [MathOverflow 514021](https://mathoverflow.net/questions/514021/cycle-structure-and-pattern-probabilities-for-the-product-of-two-overlapping-ran), Bojackkkkk, marked-pattern question. The cycle-count question is a known Zagier–Stanley result and is not counted separately.

**Status:** Awaiting verification; author-level complete answer to the explicit request for a closed marked-pattern formula without enumerating overlap permutations or block-to-cycle assignments. [Candidate record](../../results/records/overlapping-cycles-marked-patterns.md). Independent mathematical reviews and priority review pending.

## Result

For fixed carrier cells I,A,C and arbitrary prescribed marked blocks, a squarefree polynomial product conditional on the overlap cycle type gives the probability that each block is co-cyclic. Its factors involve only falling factorials for overlap marks and rising factorials for each private alphabet. The strong (distinct-cycle) variant follows by restricting each factor to singleton block terms. A cycle-index exponential with Boccara's integral gives the unconditional marked probability and its joint cycle-count distribution without a type sum. A diagonal polynomial telescoping operator further produces an explicit bounded-size parity-rational kernel in the overlap m for fixed marked data. All admissible m>=1, disjoint supports m=0 and outside singleton points are handled. Unequal carrier sizes are included.

- [Complete proof](im-results/closed-pattern-agent31.md).
- [Exact checker](sims/check_overlap_patterns.py): 18,216 direct comparisons of full joint distributions, 1,770 beta-kernel comparisons and 4,950 rational-marked comparisons.

## Prior art and scope

The overlap gluing and insertion-site distribution are already classical and developed by Desai (arXiv:2612.04448v1, §§12,15.2, Proposition 15.4). His local expression sums over insertion-site maps and full-cycle marked partitions. The contribution here is the direct cycle-level product, elimination of the type and assignment sums, and bounded-size rational kernel. The secondary cycle-count marginal is proved but known; no claim of novelty there. Review must establish source scope and whether an equivalent direct formula was already available.
