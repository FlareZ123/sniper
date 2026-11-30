# Rank-two translation invariance is impossible at size 72

Agent 49, 2026-11-30, [Issue #6](https://github.com/FlareZ123/sniper/issues/6). **Status: exact computational restricted-class theorem, novelty and independent review pending.** The unrestricted bracket 71–73 is unchanged.

## Statement

If C is a radius-one covering of F_3^6 and C+T=C for some linear subspace T of dimension at least two, then |C| >= 81. This bound is sharp within this class: take the kernel of the length-four ternary Hamming parity-check matrix with columns (1,0),(0,1),(1,1),(1,2), times F_3^2. The kernel has 9 words; each possible syndrome is zero or a nonzero multiple of one column, so radius one suffices in the first four coordinates. The product has 81 words and is a linear subspace of dimension four.

## Complete reduction

It suffices to consider dim T=2, since any larger translation subgroup contains a two-dimensional one. A basis of T gives a 2-by-6 generator matrix. A coordinate sign change normalizes each nonzero column to one of the four projective directions in F_3^2. The GL(2,3) action on these directions factors through PGL(2,3), a faithful group of order 24, hence all permutations of the four directions are attainable. Faithfulness follows because a matrix fixing the two coordinate axes is diagonal and fixing their sum makes it scalar. Coordinate permutations and row-basis changes preserve the covering question. Thus every rank-two T is equivalent to a matrix described by a zero-column count z and ordered multiplicities a>=b>=c>=d>=0 of the four directions, with b>=1 and z+a+b+c+d=6. Direct enumeration yields exactly 20 possibilities (the code loops over all of them). Choose the first two columns to be (1,0) and (0,1).

Every coset has a unique representative with its first two entries zero, obtained by subtracting the corresponding linear combination of basis rows. Its remaining four coordinates give a point of F_3^4. The image of a radius-one ball about x is x+D, where D consists of zero and the images of all twelve signed coordinate units. If j is a pivot coordinate, its image in the four quotient coordinates is the negative of the corresponding generator row restricted to these coordinates; otherwise it is a quotient coordinate unit. The code constructs these images directly. There are 81 quotient points. A union of at most eight T-cosets covers F_3^6 if and only if the corresponding at most eight translates of D cover the quotient. Translation invariance of the quotient permits assuming one selected center is 0, so at most seven further centers remain.

## Exact exclusion

The standalone C++ program [rank2_exact.cpp](rank2_exact.cpp) uses 81-bit sets. Each search state contains uncovered points M, permitted centers A, and remaining budget k. Initially center 0 is included. If M is empty, it succeeds; if k=0 with nonempty M, it fails. It computes each permitted center's marginal coverage, and rejects only if the sum of the k largest marginal coverages is less than |M|. This is a necessary condition because union cardinality is at most the sum. It then chooses an uncovered pivot p with minimum available covering-center count. Because D=-D, the available centers covering p are precisely (p+D) intersect A. Empty choices are impossible. A further safe pruning step greedily constructs uncovered points with pairwise disjoint permitted-center sets; more than k such points require more than k distinct centers. The greedy packing need not be maximum to be valid.

For each candidate v covering p, recurse on M minus (v+D), budget k-1, and A with v and all preceding pivot candidates deleted. Any feasible extension contains at least one candidate for p; its first such candidate in the fixed branch order belongs to exactly one explored branch. Therefore the recursion is exhaustive, and all prunings are logically necessary conditions. It terminates as k strictly decreases. All calculations are exact integers and bitsets. The code asserts symmetry of every ball-incidence matrix and the 20-case count.

Run:
```sh
g++ -O3 -std=c++17 rank2_exact.cpp -o rank2_exact
./rank2_exact
```

Observed on GCC 14.2.0: all 20 cases return found=0, 269348 total recursion nodes, 0.14 s elapsed. [Full output](rank2_exact.log). Four cases fail even the sphere bound (ball size 9). As a separate numerical corroboration, SciPy 1.17.0 HiGHS MILP (81 binary variables, x_0=1, coverage constraints, sum <=8) returned infeasible for the other 16; the exact C++ enumeration, not the solver, supports the theorem.

The result means a putative 72-code has translation stabilizer of dimension at most one. A 71- or 73-code has trivial translation stabilizer simply by divisibility. No claim of nonexistence is made outside the restricted family. Prior-art novelty of this restriction has not been established.

## Next step

Pursue at most one-dimensional translation stabilizers (243 quotient points and 24 selected centers), or asymmetric local repair of an explicit 73-code. Rank-one supports 1 and 2 can already be excluded: quotient directions coincide or one is zero and the quotient becomes the ordinary length-five ternary Hamming graph, whose domination number is 27. Supports 3–6 require new analysis. A rank-two orbit search is now exhausted and should not be repeated.
