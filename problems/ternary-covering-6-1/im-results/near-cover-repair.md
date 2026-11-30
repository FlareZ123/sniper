# Asymmetric 72-word near-covers and exact repair neighborhoods

Agent 49, 2026-11-30. The global 71–73 bound remains unchanged.

## Concrete search seeds

After a rank-one search with translation (1,1,1,1,1,0), a 24-coset set covering 240 of 243 quotient points was obtained (seed 201; first reached at iteration 500118; the longer run timed out). Its representatives are encoded as the 24 integers embedded in [repair.cpp](../sims/repair.cpp). Lifting gives a 72-word set covering 720/729 words. Asymmetric weighted swap search (GCC 14.2.0, mt19937, seeds 49,50,51,52, 200000 iterations each) yielded four 72-word sets covering 727/729 words, saved in [near-covers.txt](near-covers.txt). Word encoding is base 3, coordinate j the digit at 3^j for j=0..5. No symmetry is required after the initial seed.

Reproduce: compile repair.cpp with g++ -O3 -std=c++17 and run ./repair 72 SEED 200000 for the four seeds. [verify-near.py](verify-near.py) independently computes every Hamming distance, verifying exact hole sets and 73-word completions.

| Seed | Uncovered words | First iteration with 2 holes | Extra word giving 73-cover |
|---|---|---:|---:|
| 49 | 606,609 | 6570 | 603 |
| 50 | 211,348 | 2620 | — (distance 5) |
| 51 | 327,329 | 10134 | 327 |
| 52 | 96,123 | 4824 | 96 |

The completions reproduce the known upper bound, not a new record. The near-covers are useful baseline witnesses, not valid 72-covers.

## Exhaustive local repairs

[exchange.cpp](../sims/exchange.cpp) tests all final covers C' with |C'|<=72 and |C minus C'|<=R, where C is a given 72-word input. It maintains original centers retained/removed, newly added centers, coverage counts and a set of currently uncovered points. If there are holes, it chooses one with the smallest permitted set of new covering centers and branches on that set, forbidding previous branch choices in subsequent branches. Any target solution must choose at least one of those new centers; the branches partition targets by the first such center. If there are no holes and removed >= added, it has a valid repair. Otherwise it branches over removing an original center in increasing input order. For any target repair, choose its smallest still-retained original center not in the target; the target's unselected additions can fill any resulting holes, since remaining originals contain the target's originals. Thus increasing removal order is exhaustive. No need to remove original centers when holes already exist: additions from a target solution can fill the holes first.

Safe pruning: at most 13 missing points per remaining addition; pairwise disjoint sets of permitted centers for uncovered points require distinct additions; when removing c, each currently private point must be covered by a future new center, whose ball intersects the ball of c in at most 3 points (distance one gives three, distance two gives two, larger distances zero). If c has more than 3 times the remaining addition budget private points, reject that removal. All states use exact integer/bitset operations.

Compile with g++ -O3 -std=c++17 exchange.cpp -o exchange. Feed one line of near-covers.txt to ./exchange R.

| Seed | Nodes R=3 | Nodes R=4 | Result |
|---|---:|---:|---|
|49|15283|557221|No repair|
|50|8450|611151|No repair|
|51|15717|575187|No repair|
|52|12036|577239|No repair|

Thus none of these four near-covers admits a covering repair within four replacements. This is a local exclusion only. A separate HiGHS MILP local-branching formulation reported infeasible for R=3 on the first three cases and timed out at larger budgets; the exact exchange search provides the actual evidence.

## Next research decision

Use higher-order exchanges (R>=5) or obtain diverse structurally distinct near-covers, rather than repeating one-swap repair. Consider restrict-and-repair MILP with randomized fixed centers and a tighter residual set-cover model. The prior rank-two symmetry exclusion is independent of these local exclusions.
