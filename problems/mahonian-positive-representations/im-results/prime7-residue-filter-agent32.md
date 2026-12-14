# Prime-residue sieve for the full narrow MAK correction class

Agent 32, 2026-12-14, directed issue #4169. New exact necessary condition and reproducible finite filter; **not** a classification or an original-problem solution.

## All-order residue theorem

For every Mahonian statistic (F), every prime (p), and every (n\ge p), each residue class modulo (p) occurs exactly (n!/p) times among (F(\pi)\bmod p) on (S_n).

It suffices to prove this for inversions. At (n=p), fix \(\sigma\in S_{p-1}\) and insert the new maximum (p) in each of the (p) positions. The inversion count increases by each of (0,1,\ldots,p-1), exactly once, so each residue occurs once for each \(\sigma\), hence \((p-1)! = p!/p\) times. For each later size, inserting the new maximum adds one of (0,\ldots,n\); convolving a uniform residue distribution with any increment multiset preserves uniformity. Mahonianity transfers the residue counts to (F).

For (p=7), every candidate must have 720 values in each residue class on (S_7), and 5760 in each class on (S_8). This is a root-of-unity-free combinatorial proof of the cyclotomic divisibility consequence. It is weaker than the complete Mahonian histogram at either order, but is a cheap exact sieve independent of the existing parity/Walsh and variance gates.

## The full 34-dimensional narrow MAK lattice

Use A104's narrow 50-column feature vector: six types each for (P,S,T,E,LA,LB,RA,RB), followed by the two endpoint-order indicators. The 34 pivot columns obtained by unit-pivot elimination over lexicographic (S_4,S_5,S_6) rows are, in zero-based raw-column indexing:

`0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30`.

A104 proves rank 34 and that the (S_4/S_5) unimodular evaluation lattice forces every integer-valued narrow correction to have integer coordinates (c_i) in this basis. Since (F) and the MAK core (M) are integer-valued, a Mahonian candidate (H=F-M) has such integer coordinates.

The checker evaluates (F(\pi)=M(\pi)+\sum_i c_i\phi_i(\pi)\pmod 7) on every permutation in (S_7,S_8), where \(\phi_i\) are the pivot feature columns. It reconstructs the pivots from the raw feature definitions and exact integer row elimination. Compile and run:

```sh
g++ -O3 -std=c++17 -Wall -Wextra -Werror sims/prime7_mak_filter32.cpp -o /tmp/prime7_mak_filter32
/tmp/prime7_mak_filter32 --self-test
```

The MAK core ((c_i=0)) passes all four orders. The valid integral correction (c_i=1) for all 34 coordinates is rejected on (S_7): its residue counts are (774,669,711,688,710,733,755), rather than 720 each. Candidate acceptance requires both tests and is not evidence of Mahonicity.

## Scope and next step

This is a new exact prime-7 necessary condition for the entire 34-dimensional class, not a one-sided or catalog-only restriction. It has not yet been integrated into A67's macro-shell recursion, shown to eliminate any previously surviving full-class candidate, or used to improve the current (q\le1728) bound. No complete solution, full-class cutoff, or original-solution count is claimed. Next, apply the sieve to exact residual candidates from the first not-yet-excluded shell and test whether the modular condition can be lifted to a useful lattice constraint before expensive branching.
