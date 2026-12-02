# Pebbling exponent of cycle powers

**Status:** active; analytic partial results, exact infinite subfamily and N(3)=25, N(4)=37 finite candidates; original exact general question open. No verified solution count.

## Original question and literature

Pachter, Snevily and Voxman, *On Pebbling Graphs*, Congressus Numerantium 107 (1995), 65–80, Question 3 (p. 78): determine the least positive integer k for which the kth power of the n-cycle has pebbling number n. [Original paper](https://pesc.coppe.ufrj.br/~celina/cursos/cps845/PachterCN95.pdf). A graph with pebbling number equal to its order is called Class 0. Write e(C_n) for this minimum, and N(k) for the largest n for which C_n^k is Class 0.

Hurlbert, *The Weight Function Lemma for graph pebbling*, J. Comb. Optim. 34 (2017), 343–361, Theorem 14, gives asymptotically matching bounds but a logarithmic-logarithmic gap in their denominators. [Paper](https://glennhurlbert.github.io/Papers/WFLGPpub.pdf). Alcón–Hurlbert, *Pebbling in powers of paths*, Discrete Mathematics (2023), [arXiv:2112.09753v2](https://arxiv.org/abs/2112.09753), Theorem 6, gives exact multipebbling numbers of path powers, a useful recent input. Exact square-cycle pebbling numbers were previously studied (Ye et al., 2012; Lourdusamy–Mathivanan, 2015). Preliminary literature screen 2026-12-02: no general exact exponent located; priority of the following refinements remains to be independently checked.

## Current analytic bounds

Put m=floor(n/2), d=ceil(m/k), and, for d>=2, b=n-1-2k(d-1), the outer distance layer size.

* Necessary: if C_n^k is Class 0 then 2k(d-1)>=2^d-2. More generally the rooted t-pebbling number is at least t*2^d+b-1. The proof uses a monotone pair-layer potential, so arbitrary non-greedy moves are covered.
* If b>k, two distant piles give the additional necessary bound n>=floor((2^(d+2)-2)/3)+1.
* Sufficient: k(d-1)>=2^d-2 implies Class 0 (split into two rooted path powers and apply the exact path theorem). In particular, for m>=8,
  ceil(m/floor(log2 n)) <= e(C_n) <= ceil(m/(floor(log2 m)-1)).
  Consequently e(C_n)=n/(2 log2 n)+O(n/(log n)^2), removing the log-log term from the cited earlier upper bound.
* Class 0 is monotone in cycle length for fixed k. At the smallest non-Class-0 order, any unsolvable configuration of n pebbles has no pebbles on root neighbors. With that restriction the problem reduces exactly to getting two pebbles on either endpoint of a linear path power.

* Improved sufficient condition if b<=k: k(d-2)>=2^(d-1)-2, by sending every outer-layer pair to either shorter arm.
* For b=k+c>k, refined two-pile and singleton obstruction: pi>=floor((2^(d+2)+2c-1)/3), combined with the previous bounds.

## Exact reachability algorithm

[Directional greedy theorem and exchange proof](im-results/agent16-greedy-sweep.md): on P_h^k with an endpoint target, process vertices in decreasing index; send each pair to the rightmost odd predecessor within k, or the leftmost predecessor if all are even; send directly to the target when possible. This maximizes the number of attainable target pebbles. Two sweeps on a cycle cut at its root decide reachability in O(nk) arithmetic operations. Exact SAT search can quantify original size-n configurations and encode these two sweeps; UNSAT needs only the legal-move direction.

[Proofs and research obligations](im-results/agent16-analytic-bounds.md). These are analytic candidates, not a complete solution of the original exponent question. The path theorem is an external dependency, and independent review and priority checking remain. 

## Exact thresholds and certificates

[Infinite family and finite proofs](im-results/agent16-exact-thresholds.md): N(k)=(2d-1)k+1 whenever d>=3, k(d-2)>=2^(d-1)-2 and (2d-1)k+2<floor((2^(d+2)+1)/3). Infinitely many k are covered. Also N(3)=25 (full SAT circuit UNSAT, Lean LRAT accepted) and N(4)=37 (eight boundary-empty SAT circuits UNSAT plus first-failure induction, all eight streaming RUP replays accepted). Source priority and independent review remain pending. [Reproducible CNF generator](sims/agent16-cycle-sat.py), [RUP checker](sims/agent16-check-rup.cpp), [Lean checker](sims/Agent16CheckCycleLRAT.lean), [replay log](sims/agent16-cycle-replay.txt).
