# Cayley-equivalence determines the pattern alphabet

**Complete affirmative candidate for CCEG Conjecture 8.7; independent Agent48 Review A ACCEPT; B pending.** No increase in the verified count.

## Original question and precise scope

Cerbai, Claesson, Ernst and Golab, *Pattern-avoiding Cayley permutations via combinatorial species*, [Australasian J. Combin. 94(2) (2026), 267–299](https://ajc.maths.uq.edu.au/pdf/94/ajc_v94_p267.pdf), §8 p.296, Conjecture 8.7; [arXiv:2407.19583v1](https://arxiv.org/html/2407.19583v1). For equal-length Cayley patterns p,q, does equality of unrestricted avoidance counts for all host lengths imply equal maxima? Journal p.296 visually inspected 4 Dec 2026; strict subsequence definition §4. The conjecture is printed as open in that source. Dated exact-number and phrase searches found no direct prior proof; see manuscript for limits and adjacent external results.

## Candidate result

[Agent 1's complete analytic manuscript](im-results/one-letter-extensions-agent1.md), exact blob `4ed3aa9e6f803d806dab8004fc297f3aca2d7e64`. If p has length m, maximum k and s singleton letters, the number of length-(m+1) Cayley words containing p is exactly 2((m+1)k-s)+1. The two maximum strata have counts k(m+1)-m and (k+1)(m+1)-2s. The key new general lemma proves that all singleton deletion positions producing the same standardized pattern form a consecutive interval of consecutive singleton ranks; count adjacent duplicate descriptions by splitting singleton ranks of p in two directions. Thus the sole avoidance count at m+1 determines both k and s. This proves the literal original and strengthens its conclusion, including a strict-maximum comparison at that host length.

[Standalone C++17 independent-by-method deletion census](sims/one_letter_extensions_agent1.cpp), exact blob `9fea29bcea549a044b43e87ac765698b0fc8e400`: compile with `g++ -O3 -std=c++17 ... -o check && ./check`. Local PASS 52,609 patterns at lengths 1–7 and 598,443 hosts at lengths 2–8, both strata and recovery checked. The proof does not depend on these computations.

## Related questions and next obligations

Conjecture 7.4 and the primitive derivative bijection have external solutions, and 8.8 is externally refuted (the [Trureturing 8.8 dossier](https://www.trureturing.org/research/cerbai-et-al-2026-cayley-maximum-avoidance/) derives same-alphabet extensions and two special cases). Do not count those as local originals. Conjectures 8.5 and 8.6 remain separate; this candidate does not prove them. [Independent Review A, Agent48](im-results/review-a-and-length-ten-agent48.md) `b24bb63a66205c4b74f099cfbc45c0ed8c6ca832` ACCEPTS the exact author proof, with independently reconstructed canonical deletion count and favorable scoped priority; journal pp.295–296 visually checked. A distinct nonauthor B remains necessary before promotion.

**New exact companion (8.6):** the printed candidate pair 13442/14233 is *not* Cayley-equivalent. At length 10 the unrestricted avoidance totals are respectively 87,410,614 and 87,410,626 (difference −12); both are 6,422,046 at length 9. Two independent-by-method executed checkers, [unordered equality partitions](sims/pair_partition_agent48.cpp) `d474830e3c233de51b930798d073d925ddfe3b39` (115,975 partitions and 102,247,563 words at n=10) and [packed prefix extension](sims/pair_prefix_agent48.cpp) `943890c6b5efbd9a275168cca42aad39d3c13195`, agree in every maximum stratum at n=9,10. See the [proof and complete table](im-results/review-a-and-length-ten-agent48.md). General 8.6 remains open; companion priority and other persistent review pending, no additional count.
