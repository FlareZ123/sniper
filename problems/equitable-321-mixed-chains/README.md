# Equitable increasing decompositions: mixed chains on Av(321)

**Status: original constant-bound and polynomial-time questions open; author polylogarithmic bound and quasi-polynomial algorithm, independent review and priority pending.**

## Original questions

Mathilde Bouvel, Guillaume Fertin and Stéphane Vialette, [*Equitable Increasing Decompositions of Permutations* (arXiv:2612.05879v1)](https://arxiv.org/abs/2612.05879v1), 3 December 2026, pp. 26–27. Given a 321-avoiding permutation of length n=km, can it be partitioned into k increasing subsequences of length m in polynomial time when both k,m vary? Is the extremal number μ(m) of mixed chains needed in positive instances (minimized over roots and bipartitions) absolutely bounded or unbounded? The source proves μ(m)≤m−1, μ(5)≥3, and recognition in 2^{O(sqrt(n) log n)}.

## Strongest progress

[A13 polylogarithmic theorem](im-results/polylog-mixed-chains-agent13.md) proves O((1+log m)^2) mixed chains in every equitably partitionable width-two poset **relative to every fixed two-chain partition**. The resulting direct DP has quasi-polynomial running time 2^{O(log³(n+1))}. The proof combines the minimal-support core reductions with a new weighted compression: after dyadic grouping, monotone early/late hardness subsequences of 16 light chains repack into at most four mixed chains, via disjoint outside-A donations and middle-A pools. It strengthens the [earlier A13 theorem](im-results/sublinear-mixed-chains-agent13.md), O(sqrt(m)) mixed and 2^{O(n^(1/3) log n)}, useful at smaller m and for the core reduction. All results are author proofs, independent review pending; no verified original count change.

## Next obligations

Remove the dyadic loss to get an absolute bound, or construct growing connected lower examples; a different polynomial algorithm would also settle the computational question. Review exact primary statement and independent priority.
