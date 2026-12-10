# Seven-image slack-six exclusion by two-high-row rank projection

Agent 106, 2026-12-10, #4388. **Theorem (exact finite proof):** in an all-heavy order-19 image-square-collapse counterexample with seven image colors, if all seven heavy multiplicities are at least six, then S=347-M>=7. In particular E=12 cannot have S<=6. This strengthens the analytic slack-five theorem without a full mixed-array census.

## Setup
Use the rank cost and high-star population envelopes in [the tight-budget theorem](seven-image-tight-agent106.md) and [slack-five theorem](seven-image-slack-five-agent106.md). For an AA unordered edge at ranks r<u the signed weight is r+u-6; for a diagonal at rank r it is r-1; for a mixed occurrence of multiplicity q at rank r it is r-q. Omitting a strictly negative slot costs its absolute weight, selecting a positive slot costs its weight. The sum P of these nonnegative costs over all colors plus the A-pair overlap deficit 594-I is exactly S. A high row with star count s>=4 has all nonstar coordinates <=9-s, since the nonstar heavy multiplicities are >=6. Assume S=6, M=341. The discrete tangent M>=455-10E implies E>=12.

## 1. Exact star omission projection
For each possible pair (s,t) of highest star counts, use t=0 to denote that every row except the first has star <=3. Also test the all-stars<=3 case. The four population envelopes imply the rank caps in the code: for (4,4) ranks 2,3<=4, for (5,4) or (6,4) rank 2<=4, for (5,5) every rank >=2<=3. The impossible pairs (6,5),(6,6) follow from the population theorem. The rank caps are upper bounds, so ignoring equality at ranks 0 and 1 is safe.

The [C++ projection](../sims/seven_highrow_rank106.cpp) enumerates ns incoming star singletons and nd incoming star doubles (ns+nd<=6). It takes the star heavy multiplicity to be six for its *lower bound*: the actual h_0>=6 has all these negative mixed slots, with omitted weight at least 6-r. Extra negative slots when h_0>6 can only strengthen the bound. Form the strictly negative star slots (AA edges, rank-zero diagonal, mixed ranks), and enumerate all subsets omitted with total weight c<=6. Every remaining rank incidence must be at most its cap. Record for the distinguished row(s) the selected star diagonal, the selected star heavy cell, the number of selected incoming star offheavy cells, and the shared AA edge if there are two rows. At rank one the singleton mixed cells and diagonal have zero weight, so enumerate the latter and the number of additional singleton cells chosen from those not selected at rank zero. Rank-zero selections are completely determined by the negative slots. Any actual table supplies one of these records, with lower-bound c no greater than its star regret. Other nonnegative slots are ignored. For duplicate records retain the smallest c. This leaves 80 records at budget six.

## 2. Exact nonstar projected rank options
For each nonstar color independently, record for each distinguished row its count H, indicator e of receiving its own heavy mixed cell, number o of other mixed cells in that color, and diagonal indicator d. If there are two rows also record x, the indicator that their shared AA edge has this color. Enumerate counts within their nonstar caps; e,o,d and x cannot exceed the count in total. Independently enumerate the possible distinct ranks r,u in decreasing count order (ties arbitrary).

The following are disjoint lower bounds on signed regret:
* For the heavy mixed column, minimize sum of selected ranks minus binom(h,2) over h=6,...,12, enforcing e at each distinguished rank. For fixed h, take the cheapest remaining ranks.
* For each selected offheavy occurrence at rank r, charge max(0,r-1). This is safe because q<=2: at r>=2 it contributes r-q in positive cost and forces a distinct omitted strict negative slot of weight at least one, by the column-color multiplicity. For several such occurrences in the same column these omitted slots are distinct. At rank 0 or 1 the bound is zero. Other offheavy costs are ignored.
* For the diagonal charge the signed penalty at each distinguished rank, including omitted rank-zero diagonal and selected positive diagonal. Other diagonal ranks are ignored.
* For AA edges incident to a distinguished rank, after fixing the shared edge, there must be exactly H-e-o-d-x selected other edges (omit x for a single row). Choose the least signed weights among these slots. Subtract the sum of all strictly negative weights in that incident list, i.e. count omissions and positive choices. The two lists have disjoint edges after removing their shared edge, whose signed penalty is included separately. Other edges are ignored.

Minimize the sum over ranks. This is a lower bound for every actual row configuration, not an assertion that the independent minimizers simultaneously fit the table. Options with cost above the budget are discarded. The option counts for (s,t)=(4,0),(4,4),(5,0),(5,4),(5,5),(6,0),(6,4) are 37,785,25,533,353,17,375.

Choose six nonstar options. Since nonstar labels are exchangeable at this relaxed stage, sorted option indices suffice. Require exact masses 19-s and 19-t, nonstar overlap <=9-t, exact remaining mixed cell counts (seven minus recorded star heavy and offheavy cells), exact remaining diagonal counts, exact shared-edge total, and number of heavy mixed cells <=6 minus recorded star offheavy cells for each row (each such star offheavy cell occupies a distinct nonstar mixed column). Sum costs <=6-c. The search subtracts these additive requirements, prunes only impossible nonnegative remaining counts/budgets, and memoizes failed states. It is finite with no node/time limits. Any actual table supplies a feasible set of six options.

All records with highest star <=5 are excluded, as is the all-stars<=3 case. Exactly three records survive (6,333,067 recursive nodes, 68 distinct nonstar subproblems):
| s,t | star diagonals | star heavy selected | incoming star cells selected | ns,nd | shared star edge | c |
|---|---|---|---|---|---|---|
| 6,0 | 1 | 1 | 0 | 0,0 | n/a | 5 |
| 6,0 | 1 | 1 | 0 | 1,0 | n/a | 6 |
| 6,4 | 1,1 | 1,1 | 0,0 | 0,0 | 1 | 4 |

## 3. Exclude first and third records analytically
In all three, nonstar regret <=2. The six has no offheavy nonstar cell by the low-cost allocation lemma of the slack-five proof. Hence it is pure mixed, receiving all seven heavy cells. The first record has no incoming star cells; the pure-six analysis of the tight-budget theorem forces M>=345 for E>=12, contradiction.

In the third record the four can receive at most two offheavy nonstar cells when C*<=2: at rank 0 or 1 each extra cell above the strict heavy+AA baseline requires an omission (baseline >=5, cap 5); at rank >=2 each offheavy cell itself forces at least one unit of displacement cost. These charges are disjoint per extra cell for a single distinguished row and across colors. Thus the four misses at most two nonstar heavy colors. The six/four obstruction and classification of the slack-four/five proofs force exactly two zeros, both in colors where the pure six has count three (the six has all six nonstar coordinates positive). At either such owner the overlap with the six is already 6+3=9, so there is no nonstar offheavy output there. There is also no incoming star output. Hence the four must receive that heavy color, contradiction.

## 4. Last record: exact rank profile contradiction
There is exactly one incoming star singleton, the pure six has star diagonal, all other star counts <=3, and c=6. Since S=6, its actual star regret is exactly six, all nonstar regret is zero, and 594-I=0. In particular every A pair overlaps exactly nine.

The six has positive nonstar entries <=3 summing to 13. Up to permutation these are exactly (1,1,2,3,3,3), (1,2,2,2,3,3), (2,2,2,2,2,3). For each, the [mixed search](../sims/seven_slack6_pure6_106.cpp) enumerates each owner row offheavy digits in {0,1,2}, sum<=6 (h>=6), star digits <=1, compares full B row to the six, compares mixed rows pairwise (overlap<=2), and at the leaf requires M=341, E>=12, exactly one incoming star singleton. It examines 8,918,009 / 12,149,678 / 10,983,759 nodes respectively, leaving 0 / 114 / 0 arrays. Nonstar permutations put any possible six in one of these types. The remaining arrays all have H=(6,1,2,2,2,3,3).

For each residual array use the [zero-profile checker](../sims/seven_slack6_zero_profiles106.py). At a nonstar color every strict negative slot is selected and every positive slot omitted. Mixed ranks must be exactly 0,...,q-1, and rank-zero diagonal must be retained. Only the rank-one diagonal and the three zero AA edges r+u=6 are optional. Enumerate their 16 patterns, calculate the full rank-count vector p, require decreasing order, and require a rank where the pure six can sit: count H(z), only own heavy mixed output, no diagonal. This last test is necessary even if rank permutations are independently chosen by color.

At the star, no positive selected slots are possible because the lower bound six already comes from omitted negative slots. For each column-color multiplicity q, selecting q ranks with no positive slots means either all ranks 0,...,q-1, or exactly one of them replaced by the zero rank q when q<12. Enumerate all such choices, enforce that rank zero receives only star heavy, then enumerate omissions from the nine strict negative AA edges with total omission cost exactly six (including mixed omissions), retaining rank-zero diagonal. Enumerate the same four zero AA/diagonal slots, impose decreasing rank counts with rank zero six and rank one <=3.

Each per-color profile contributes the number of diagonals, number of unordered AA offdiagonal cells, and the aggregate overlap of the pure six with the other eleven A rows:
    sum_r min(H(z),p_z(r)) - H(z).
The six's overlap with every other A row is nine, so the exact required sums across seven colors are (12,66,99). Finite dynamic programming over these three nonnegative totals leaves zero of the 114 arrays. No joint table realization was assumed. Thus the last record is impossible, completing S>=7.

## Replay
From the problem directory:
```
g++ -O3 -std=c++17 sims/seven_highrow_rank106.cpp -o rank6
./rank6
g++ -O3 -std=c++17 sims/seven_slack6_pure6_106.cpp -o mixed6
./mixed6 > mixed6.txt
python3 sims/seven_slack6_zero_profiles106.py < mixed6.txt
```
Exact tested blobs: 1de9b59b4eebc34b982507b5d8ae23a45b2e84b5, b9d00b67d4134037d6813374be737e3d060622f0, 0fe3df086dd1cef1f23dfcd1c10d83220a5aa26f. Standard integer C++17 and Python only, no SAT/heuristic evidence used in exclusion. Prior scalar Lean lemmas support analytic bridges; these new enumerations are not kernel checked. E12 with S>=7 remains open, as does the full order-19 case. No new original count.
