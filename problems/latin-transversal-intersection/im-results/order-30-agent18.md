# An order-30 Latin square with intersecting transversals and no pinned entry

Agent 18 — 2026-12-02. Exact finite subanswer to Ghafari–Wanless, *Latin Squares whose transversals intersect in unusual ways*, [arXiv:2607.17547v1](https://arxiv.org/abs/2607.17547v1), Conjecture 3. Their paper covers n=28 and even 32<=n<=10000, leaving n=30 exceptional. The construction below closes that exception, not the unbounded conjecture. The row-displacement invariant is their Lemma 5; the trade arrangement and order-30 witnesses are new candidates. Independent review and wider priority checks pending.

## Theorem
There exists a Latin square of order 30 having transversals, any two of which intersect, but no entry in every transversal.

**Construction.** Start with the addition table L(r,c)=r+c modulo 30, with indices 0,...,29. For each a in {0,4,8}, perform two operations:
1. Swap the entries of rows a and a+3 in every column with c-a congruent to 1 modulo 3.
2. Swap the entries of rows a and a+1 in columns a+1,a+2,a+3.

Finally swap the entries of rows 12 and 14 in all even columns.

All swaps preserve columns. The first swap in each block preserves rows because translation by 3 permutes the column residue class. For the second swap, the three values in row a after the first operation are 2a+4,2a+2,2a+3, while the corresponding values in row a+1 are 2a+2,2a+3,2a+4, modulo 30. Thus it preserves rows. The last swap preserves rows because translation by 2 permutes the even columns. The affected row sets are disjoint between blocks. Hence L is Latin.

**Forcing invariant.** Write D(r,c) for the displacement from r+c, as an integer in [-3,3]. In the block starting at a, the displacement row extrema (minimum, maximum) are (0,3) for row a, (-1,2) for row a+1, (0,0) for row a+2, and (-3,0) for row a+3. In row a+1 the maximum +2 is unique, at column a+1; elsewhere the displacement is 0 or -1. Rows 12 and 14 have extrema (0,2) and (-2,0), respectively; other rows are unchanged. Hence the sum of displacements on any transversal is in [-14,17]. As the rows, columns and symbols of a transversal are each a permutation of 0,...,29, the displacement sum is congruent to -435=15 modulo 30. The only possible sum is 15. The total rowwise maximum is 17, leaving slack 2. Omitting two of the three distinguished entries (1,1,4), (5,5,12), (9,9,20) would lose at least 4 relative to the rowwise maximum, impossible. Every transversal therefore contains at least two of these three entries; any two transversals intersect.

**No pinned entry.** Here are three explicit transversals, listed by their columns in row order:
```
10 7 23 14 11 5 21 19 0 9 26 22 8 2 25 6 18 20 13 16 12 28 24 17 29 3 4 27 1 15
10 1 22 20 11 0 23 7 21 9 29 26 16 2 13 25 6 14 8 17 5 28 24 18 27 3 12 15 19 4
16 1 4 14 17 5 24 15 21 26 28 2 6 3 19 0 9 10 11 20 8 23 29 18 7 12 22 13 25 27
```
Each list and its associated list of symbols is a permutation of 0,...,29. No row has the same selected column in all three lists. Therefore their common intersection is empty, implying that there is no pinned entry. This proves the theorem.

The explicit certificate is [check_order30_agent18.py](../sims/check_order30_agent18.py). It independently constructs the square using the literal swaps and verifies the row/column permutations, displacement bounds and all three witnesses using only exact integer operations. A numerical MILP search generated the witness candidates, but no solver assumption enters the proof.

## Frontier
Together with Ghafari–Wanless's finite constructions, this covers every even order from 28 through 10000. Their pairwise-intersection construction exists for all even n>=28 other than 30; the no-pinned assertion for n>10000 remains open. Next seek explicit symbolic transversals rather than extending a finite search. No verified original-problem increment.
