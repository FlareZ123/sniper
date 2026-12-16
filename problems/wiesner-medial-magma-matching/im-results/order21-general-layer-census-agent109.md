# General nested-layer census and sharp six-owner order-21 mixed collision bound

Use the all-heavy mixed-array model defined in [A109's earlier theorem](order21-sharp-mixed-rank-agent109.md): m owner rows, row sum a=21-m, pair overlap cap k=10-m, each diagonal >=k+1 and all off-owner entries <=k. The following is a complete finite subsidiary theorem about this model, not about the full symmetric magma.

**Theorem (six owners).** E<=40 and J>=234. Both are attained, and J=234 is attained by exactly one simultaneous owner/color relabeling class. Moreover E=40 has precisely two classes, of costs 234 and 254. If E<40 then J>=236. Thus J=235 is impossible.

**Nine-owner strengthening.** Exactly eight simultaneous relabeling classes have E=20, the maximum; each has J=387. If E<=19, then J>=396 by heavy convexity. Hence the sharp nine-owner collision spectrum has a gap 388,...,395.

## Six-owner analytic reduction

Here a=15,k=4,m=6. With layer counts n_{z,l} and P,H,D defined as before, P<=60, E=sum n, J=H+D. Since binom(n+1,2)>=2n-1 for integer n>=0 and there are 24 layers, 2E<=P+24<=84, so E<=42.

For l=1,...,4 the tangent with slope 5-l gives
  binom(n+1,2) >= (5-l)n - binom(5-l,2).
After summing, P+D>=4E-60, thus D>=4E-120. Also the heavy sum is 90-E, so the slope-8 heavy tangent gives H>=8(90-E)-216. Adding yields
  J>=384-4E.
In particular E<=37 implies J>=236. Therefore only the five levels E=38,...,42 need exact examination to prove the sharp bound and uniqueness.

## Generalized exact enumeration

[MixedGeneral21Census109.cpp](../sims/MixedGeneral21Census109.cpp) generalizes the previous [column-first census](order21-top-mass-census-agent109.md). Each column type is a nonincreasing k-tuple (n_1,...,n_k) of integers in [0,m-1]. Its mass and pair overlap budget are sum n_l and sum binom(n_l+1,2). Globally sort the multiset by mass then tuple; enumerate all multisets satisfying total E and P<=k binom(m,2). As before this uses only simultaneous relabeling, and the partial mass lower bound follows from sorting by mass.

A column pattern is nested supports S_1 superset ... superset S_k containing its owner, with |S_l|=n_l+1. The off-owner entries count their support memberships. Every valid column corresponds to exactly one such pattern. Each pattern contributes incident overlap sum_l n_l 1_{i in S_l} to row i. For processed columns let M_l be a bitset of pairs whose current overlap is at least l+1 (l=0,...,k-1), and C_l the analogous bitset for the next column. Pair-overlap feasibility is precisely C_l & M_{k-l-1}=0 for every l. After adding a legal column,
  M'_l = M_l OR C_l OR union_{j=0}^{l-1}(M_j AND C_{l-1-j}).
Indeed the new sum is at least l+1 iff one term alone attains it or two positive summands reach that threshold. All pair sets fit 64 bits for m<=9.

Keep each off-owner row sum <=a-k-1 and each incident overlap <=k(m-1). The total final incident overlap is 2P, so its lower bound per row is k(m-1)-2(k binom(m,2)-P). Independent min/max sums over admissible remaining columns give necessary feasibility bounds for this interval. Use MRV branching and the same exact dynamic symmetry grouping as the earlier census, fixing all processed owner labels and next column and permuting equal-type unprocessed labels with equal entries in every processed column. This maintains at least one path to every orbit. At a leaf derive the diagonals as a minus the accumulated off-owner sum. Canonicalization over permutations preserving the globally sorted type vector is complete.

No random choices, solver, floating arithmetic or work cutoff. Every canonical array is output with its exact J. Compile and reproduce:
```sh
g++ -O3 -std=c++17 MixedGeneral21Census109.cpp -o gen21
for e in 42 41 40 39 38; do ./gen21 6 "$e"; done
./gen21 9 20
```

| m | E | Column multisets | DFS nodes | Complete leaves | Canonical classes | Min J |
|---:|---:|---:|---:|---:|---:|---:|
|6|42|9|142|0|0|—|
|6|41|239|12963|0|0|—|
|6|40|2644|339564|3|2|234|
|6|39|16199|3318918|382|267|236|
|6|38|65532|19050811|6772|4992|237|
|9|20|8|17061|95|8|387|

The unique cost-234 array (in sorted column-type order):
```
7 0 0 4 0 4
2 9 0 0 2 2
4 0 7 0 4 0
0 4 4 7 0 0
0 1 0 3 10 1
0 1 3 0 1 10
```
The second maximum-mass array (cost 254):
```
7 0 0 0 4 4
0 7 0 4 0 4
0 4 7 0 4 0
4 0 4 7 0 0
0 0 0 4 11 0
0 0 4 0 0 11
```
Both have row sums 15, every mixed pair overlap <=4, E=40 and the stated costs, by direct arithmetic. Combining the exhaustive levels with the E<=37 tangent proves the theorem.

For nine owners, the earlier analytic bound E<=20 and construction are independent of this enumeration. At E<=19 the heavy sum is at least 89 and the convex cost is at least 8*45+36=396, proving the new gap.

The previous dedicated eight-owner census also now completes E=31: 3339 column multisets, 46,252,232 nodes, 46,127 reduced leaves, 15,408 canonical classes, minimum J=304 (four classes). Thus the top four mass levels E=34,33,32,31 have 1,35,784,15408 classes respectively.

Independent review requested. None of these mixed-array bounds alone proves or disproves existence of an order-21 collapse-class counterexample. No change to the original count or minimum interval [19,23].
