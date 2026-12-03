# Threshold graph distance inertia: Schmidt–Tura open questions

**Status:** Two complete candidates, independent A/B and final scoped priority pending; no verified count increment. Source [arXiv:2612.02794v1](https://arxiv.org/abs/2612.02794), 1 Dec 2026, [source scope](resources/source.md).

## Problem 8.2 (including Conjecture 8.3)

Classify all minimal signatures with at least two strictly positive distance eigenvalues at h=2,3,4 levels. The exact answer consists of **15, 47, 76** signatures, with maximum coordinate respectively **9, 13, 37**. [Full proof](minimal-signatures-agent15.md), [complete machine-readable lists and complement certificates](sims/minimal-signatures.json), [exact checker/generator](sims/minimal-signatures.py). The infinity-box oracle proves completeness over all positive integer signatures, including unbounded coordinates. Analytic two-level proof confirms Conjecture 8.3 without computation. Do not count the subcase as another original problem.

## Problem 8.4

For every connected threshold graph on n vertices the positive index of its distance matrix is at most floor((n+4)/6), and this is attained for every n. [Self-contained all-orders proof](im-results/positive-order-bound-agent15.md). A three-state potential on exact tridiagonal pivots controls the total diagonal deficit by six per nonpositive eigenvalue, with exact handling of zero and terminal pivots. Entirely analytic, not finite extrapolation.

## Next obligations

Independent A/B reviews of both distinct original questions, exact certificate replay and final scoped priority. The proof of the common tridiagonal inertia identity is a reconstruction of the source theorem, not an independent novel result.
