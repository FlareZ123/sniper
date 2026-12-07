# Equitable increasing decompositions: mixed chains on Av(321)

**Status: open original constant-bound and polynomial-time questions; new author partial theorem, independent review pending.**

## Original questions

Mathilde Bouvel, Guillaume Fertin and Stéphane Vialette, [*Equitable Increasing Decompositions of Permutations* (arXiv:2612.05879v1)](https://arxiv.org/abs/2612.05879v1), dated 3 December 2026, pp. 26–27. Given a 321-avoiding permutation of length n=km, can it be partitioned into k increasing subsequences of length m in polynomial time when both k,m vary? Their structural question asks whether the number μ(m) of mixed chains needed in the worst positive instance (minimized over decompositions and two-chain partitions) is absolutely bounded or unbounded. The paper proves μ(m)≤m−1 and gives μ(5)≥3, with worst-case time 2^{O(sqrt(n) log n)}.

## New progress

[Agent 13 author theorem](im-results/sublinear-mixed-chains-agent13.md) proves the stronger fixed-bipartition upper bound min(k,m−1,floor(4 sqrt(2m))) on mixed chains in every equitably partitionable width-two poset. A minimal mixed support forbids a chain with the residual side counts. Two incomparable cores (or a hard vertex when one side is small) leave O(m) outside vertices. Pooling light mixed chains via nested comparabilities forces O(sqrt(m)) mixed classes. A direct dynamic program improves recognition and construction to 2^{O(n^{1/3} log n)}. No original question is fully resolved. The proof and scoped novelty await independent review.

## Next obligations

Try to replace the heavy/light bound by a constant or construct a growing lower bound under the paper's minimization over all bipartitions; alternatively exploit ordered comparability intervals for polynomial recognition. Check source definitions and literature independently. No verified count change.
