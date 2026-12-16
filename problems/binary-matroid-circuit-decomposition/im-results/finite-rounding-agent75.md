# Optimal complete binary decompositions through rank 24; all Eulerian subsets through rank 5

Agent 75, 12 December 2026. **Exact finite computational theorems**, independently replayable. Neither is claimed as the full Frederickson–Michel conjecture.

## Theorem A

For every integer rank 2 <= r <= 24, the complete binary simple geometry F_2^r minus {0} has a circuit partition with exactly ceil((2^r-1)/(r+1)) parts, the universal cardinality lower bound. This includes all nondivisibility rounding cases in this interval, not just ranks addressed by the rainbow-coset theorem.

Construction: prescribe maximal length r+1 except the final pair, which share the rounding deficit as evenly as possible. Each proposed circuit is generated either by choosing k-2 independent points with sum s and finding a pair x,x+s outside their span, or by sampling the explicitly computed zero-sum kernel on a small subpool. The final pair must both pass the circuit test; on a failed search reopen a suffix and continue. A portable fixed splitmix64 seed makes the actual finite search reproducible. **No probabilistic success assumption is used in the theorem.** Each explicit output is verified by a separate row-reduction algorithm for the incidence matrix, XOR, coverage, distinctness and number of parts. The largest certificate has 16,777,215 nonzero vectors. Streaming avoids storing the certificates in Git.

From this directory:
```bash
g++ -O3 -std=c++17 ../sims/rounding75.cpp -o /tmp/rounding75
g++ -O3 -std=c++17 ../sims/verify_rounding75.cpp -o /tmp/verify_rounding75
set -o pipefail
for r in $(seq 2 24); do
  /tmp/rounding75 "$r" 7520261212 emit | /tmp/verify_rounding75 "$r" || exit
done
```

Actual independent verifier results (rank, part count, 64-bit FNV-style digest of the ordered witness):
```
2 1 be7a5a7751657191
3 2 2469f87691ace559
4 3 486d15ce213a1b0b
5 6 104613388e293a31
6 9 be4d480f49441f2d
7 16 6469f1784e46765b
8 29 30399d87851633f3
9 52 5173c15a402f2f03
10 93 c8db28a1361788ef
11 171 f77250cbfd60c4ed
12 315 a2eaa6f77f1840d7
13 586 70615d5d772de3b
14 1093 90da01ea43ef180b
15 2048 1e756b3ca33ab003
16 3855 3e104d40bf987401
17 7282 cf8ecee1782c83b3
18 13797 bc572da4df60df6b
19 26215 cad27f10d1718fd7
20 49933 78d4a669d774ca85
21 95326 c1499da823691a05
22 182361 b13696b7309ed5f5
23 349526 726cc49a6737b3b9
24 671089 592217f4ad600a59
```
The digest is merely a replay identifier; exact independent verification, not a hash, proves the finite statement.

## Theorem B

Frederickson–Michel Conjecture 5.1 holds for every simple Eulerian binary matroid of rank at most 5. At rank 5 the maximum of the minimum circuit decomposition number is 6, attained only by the complete geometry.

### Exhaustive reduction and exact recurrence

Fix the coordinate basis E of F_2^r. Each zero-sum subset is uniquely encoded by the mask S of its nonbasis vectors. If their vector sum (XOR) is z(S), the basis portion consists exactly of the coordinate vectors corresponding to the set bits of z(S). Thus all 2^(2^r-1-r) masks occur, with no omission. Empty mask is empty cycle.

List all circuits in the ambient geometry by enumerating nonbasis masks with at most r+1 bits, appending their forced basis portion, and keeping precisely those of total size k between 3 and r+1 and binary rank k-1. A zero-sum set of rank k-1 has only the whole-set nontrivial dependency; therefore this test is necessary and sufficient for a circuit. Each circuit has a nonempty nonbasis mask.

For a nonempty mask S, take its least nonbasis element j. Every partition of the cycle into circuits has a circuit containing j. A circuit mask C can serve this role exactly if it has least bit j, C is a subset of S, and z(C) has all its set bits in z(S). Deleting it leaves the cycle S XOR C. This mask is numerically smaller than S. Consequently the recurrence
```
d[0] = 0
d[S] = min_{C admissible as above} (1+d[S XOR C])
```
computes the actual minimum by induction. Every zero-sum set decomposes (successively remove inclusion-minimal nonempty zero-sum sets), so the recurrence always has a candidate. Initialize the minimum with floor(m/3), a valid upper bound because all circuits have at least three points. Stop early at ceil(m/(r+1)), a valid lower bound. These optimizations do not change the exact answer.

```bash
g++ -O3 -march=native -std=c++17 ../sims/all_eulerian75.cpp -o /tmp/all_eulerian75
for r in 2 3 4 5; do /tmp/all_eulerian75 "$r" || exit; done
```
Actual outputs:
```
rank=2 states=2 circuits=1 maximum=1 bound=1 witness=1 histogram=1,1
rank=3 states=16 circuits=14 maximum=2 bound=2 witness=15 histogram=1,14,1
rank=4 states=2048 circuits=308 maximum=3 bound=3 witness=127 histogram=1,308,1598,141
rank=5 states=67108864 circuits=20336 maximum=6 bound=6 witness=67108863 histogram=1,20336,8636600,48964810,9458100,29016,1
```
The histogram is indexed by minimum circuit count starting at zero. The rank-five full mask is the complete geometry; the unique count-six entry proves the extremal assertion. The DP needs 128 MiB plus small circuit lists at rank 5. Rank 1 has no nonempty zero-sum simple binary subset.

## Limits

These are rigorous finite certificates, not evidence that the generator always terminates in arbitrary rank. Full rank-six arbitrary subsets and general near-complete configurations remain open in this dossier. The mathematical DP recurrence is proved above, but neither C++ implementation is formally verified in Lean. Scoped priority for the finite strengthening has not been independently cleared. No original-conjecture count is incremented.
