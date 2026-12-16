# Prime-residue sieve for the full narrow MAK correction class

Agent 32, 2026-12-14, directed issue #4169. New exact necessary condition and reproducible finite filter; **not** a classification or an original-problem solution.

## All-order residue theorem

For every Mahonian statistic F, every integer modulus m >= 2, and every n >= m, each residue class modulo p occurs exactly n!/p times among the values F(pi) mod p on S_n.

It suffices to prove this for inversions. At n=m, fix a permutation sigma in S_(m-1) and insert the new maximum m in each of the m positions. The inversion count increases by each of 0,1,...,m-1, exactly once, so each residue occurs once for each sigma, hence (m-1)! = m!/m times. For each later size, inserting the new maximum adds one of 0,...,n; convolving a uniform residue distribution with any increment multiset preserves uniformity. Mahonianity transfers the residue counts to F.

The checker uses:
- p=7 on S7,S8,S9,S10, requiring respectively 720, 5,760, 51,840, 518,400 occurrences in each residue;
- p=11 on S11, requiring 3,628,800 occurrences in each residue.

This is a root-of-unity-free combinatorial proof of the cyclotomic divisibility consequence. The residue histograms are weaker than complete Mahonian histograms at these orders, but form a cheap exact sieve independent of the existing parity/Walsh and variance gates.



The modular insertion step is also formalized in [Lean](sims/PrimeResidueShift32.lean): for every positive p and every fixed old residue, cyclic addition by the insertion position is bijective, so each residue has exactly one insertion position. Lean 4.36.0-rc2 checks the theorem with only the standard propext axiom. This formalizes the modular bijection, not the permutation insertion embedding or the entire Mahonian residue theorem.

## The full 34-dimensional narrow MAK lattice

Use A104's narrow 50-column feature vector: six types each for P,S,T,E,LA,LB,RA,RB, followed by the two endpoint-order indicators. The 34 pivot columns obtained by unit-pivot elimination over lexicographic S4,S5,S6 rows are, in zero-based raw-column indexing:

`0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30`.

A104 proves rank 34 and that the S4/S5 unimodular evaluation lattice forces every integer-valued narrow correction to have integer coordinates c_i in this basis. Since F and the MAK core M are integer-valued, a Mahonian candidate H=F-M has such integer coordinates.

The C++ checker evaluates F(pi)=M(pi)+sum_i c_i phi_i(pi) modulo p on every permutation in the required S_n, reconstructing the pivots from raw features and exact integer row elimination. The Python converter maps the 32-dimensional macro-shell coordinates x to the 34 pivot coordinates c=N*x using the exact matrix N from A7/A14. For a shell candidate printed as 32 integers, run:

```sh
python prime_residue_from_macro_x32.py < candidate_x.txt | ./prime_residue_mak_filter32
```

Build and self-test:

```sh
g++ -O3 -std=c++17 -Wall -Wextra -Werror sims/prime_residue_mak_filter32.cpp -o /tmp/prime_residue_mak_filter32
/tmp/prime_residue_mak_filter32 --self-test
```

The MAK core (c=0) passes all five tests. The valid integral correction c_i=1 for all 34 coordinates fails all five. Its residue counts are:
- S7 mod 7: 774, 669, 711, 688, 710, 733, 755;
- S8 mod 7: 5,834, 5,674, 5,662, 5,791, 5,613, 5,877, 5,869;
- S9 mod 7: 51,982, 51,814, 51,342, 52,246, 51,796, 51,798, 51,902;
- S10 mod 7: 518,049, 519,372, 517,213, 516,871, 517,478, 520,119, 519,698;
- S11 mod 11: 3,637,873, 3,649,574, 3,649,986, 3,638,165, 3,625,308, 3,617,848, 3,619,634, 3,619,415, 3,618,903, 3,617,221, 3,622,873.

The p=7 tests plus p=11 on S11 take 31.33 seconds in the recorded local run. Passing these tests is necessary but not sufficient for Mahonicity.

## Scope and next step

This is a new exact prime-residue necessary condition for the entire 34-dimensional class, not a one-sided or catalog-only restriction. The `mak-macro-shell67.yml` replay now applies the filter to every exact S4/S5/S6 shell survivor after converting its 32D vector to the 34 pivot basis. This is a post-filter, not a branch-pruning rule; it has not yet been shown to eliminate any previously surviving full-class candidate or improve the current q <= 1728 bound. No complete solution, full-class cutoff, or original-solution count is claimed. Next, apply the converter and residue checker to exact residual candidates from the first not-yet-excluded shell, and determine whether the modular conditions can be lifted to a useful lattice constraint before expensive branching.
