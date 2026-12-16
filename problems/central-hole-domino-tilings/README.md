# P3680: domino tilings of a thirty-square with its central four cells deleted

**Status:** complete candidate exact answer by a classical determinant method; priority of the particular numerical value and independent identity reviews are pending. No original solution count is claimed.

## Problem and answer

TheoremDB [computation-ready index](https://theoremdb.org/problems/?collection=computation-ready), P3680, directory date 2026-08-22, displayed as open in the search snapshot retrieved 2026-11-30. Count domino tilings of a 30 by 30 square with its central 2 by 2 block removed.

The answer is

```
18391029864206715222143746901474259267028227271837020378539199427592498666347751704609685865745242117744640000
```

Equivalently, it is 2^14 times the square of 33503721903100156103450495812320084480270761697645775.

## Proof of the determinant formula

Take the cell centers as points (x,y) in {0,...,29}², removing {14,15}². Adjacent grid points represent potential dominoes. Order the black and white vertices (even and odd x+y) lexicographically. There are 448 of each. Define the square matrix K with rows black and columns white: its entry is zero for nonneighbors, +1 for a horizontal neighbor, and (-1)^x for a vertical neighbor in column x. Every nonzero term in det K represents exactly one perfect matching.

We show all nonzero terms have the same sign. Two matchings differ in disjoint simple alternating cycles. For a cycle C of length 2k, switching its alternating edges changes the permutation sign by (-1)^(k-1). The ratio of products of matrix signs is the product of the edge signs around C, since the signs are ±1. In the full integer grid each unit square has product -1, so the cycle product is (-1)^F, where F is the number of unit squares in its interior; interior edges cancel twice. By the lattice polygon area identity (or Euler's formula for the unit square cellulation), F=I+k-1, where I counts the full-grid lattice points strictly inside C.

The undeleted vertices strictly inside C are matched to one another in either matching: boundary vertices already use their alternating cycle edge, and grid edges cannot cross C. Their number is even. The deleted four points form a connected grid subgraph disjoint from C; all four lie on the same side of C, so the number of deleted points inside is either zero or four. Thus I is even. The sign ratio from switching C is (-1)^(k-1+F)=+1. Applying this to every symmetric-difference cycle proves that the number of tilings is |det K|. The same proof works for every even square side >=4 with a central 2 by 2 hole, and more generally for deletion of any union of pairwise disjoint connected even-cardinality vertex sets (each component must have even size), whenever the remaining bipartite sides balance.

## Exact computation and verification

[Pure Python certificate](sims/exact_crt.py) computes det K modulo successive distinct primes at most 2^31-1 by sparse row elimination, using deterministic trial division to certify each prime. Every row has Euclidean norm at most 2, so Hadamard gives |det K| <= 2^448. After the product M of the primes exceeds 2^(449), the signed integer determinant is the unique representative in (-M/2,M/2). Fifteen primes suffice. This is exact, not floating point. The script separately computes small-board matchings by a memoized recursion on remaining vertex masks; agreement at sides 4,6,8,10,12 gives 2,1444,1113032,44708565136,5142184702567200. For the target, a separate local SymPy integer DomainMatrix.det computation gave the identical decimal. The source code is self-contained and requires only Python standard library; run python3 sims/exact_crt.py from this directory.

## Prior art and limits

The determinant method is classical Kasteleyn/Fisher/Temperley. Tenner, *Tiling Parity Results and the Holey Square Solution*, EJC 11(2), R17 (2005), https://doi.org/10.37236/1874 (https://arxiv.org/abs/math/0409105), resolves Early's general conjecture on the odd-square factorization; the value above passes that established check. The numerical answer was not found in the scoped exact-string web search on 2026-11-30. This is weak evidence only; the classical method and earlier general theory mean the problem should not be counted as a novel solution absent a stronger exact-instance priority assessment. No Lean formalization or independent identity review yet.
