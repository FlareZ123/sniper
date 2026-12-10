# Six-image order-19 off-heavy mass bounds by weighted clique packing

Agent 37, issue #4388, 2026-12-10. **New author-level companion theorem:** in the all-heavy (n,m)=(19,6) image-square-collapse case, the total off-heavy mixed mass E satisfies 11 <= E <= 27. In particular every E>=28 profile and every E<=10 profile is impossible. This is not a full order-19 exclusion or a new original solution; the collapse minimum remains [19,25].

## 1. Exact setting and bounds

Let B=S*S, |B|=6, A=S minus B, |A|=13, B*B={0}. By commutativity the excluded-input matching equals full histogram overlap minus one, so a counterexample has every distinct pair overlap in [1,9]. Each mixed B row g_b has mass 13, full histogram G_b=g_b+6e_0, and pairwise mixed overlap <=3. In the all-heavy branch each g_b has a coordinate >3. Different rows cannot share such a coordinate; six rows and six colors force exactly one heavy owner per row, bijectively. Index the rows by their heavy colors, put h_b=g_b(b)>=4, e_b=13-h_b<=9, E=sum e_b, and M=sum_{b,z} binom(g_b(z),2). All off-heavy digits are 0..3.

The split-rank budget (A106/A61) sorts the 13 A rows separately by each full color count H_z, decreasing. The summed 78 AA overlaps equal the sum of rank times count, at most 702. A mixed column of count q uses q distinct ranks costing at least binom(q,2); the 13 diagonals use distinct color-rank slots costing at least 8, and the 78 AA offdiagonals use distinct color-unordered-rank-pair slots costing at least 342. Thus M<=352. The diagonal cutoff is 2 and the offdiagonal cutoff 7. The exact local signed-slot regret identity (A61, rank-local-slack-agent61.md) gives total endpoint regret <=2(352-M), including omitted negative slots. In particular at rank 1 of star color the heavy mixed slot, diagonal, and five AA edge slots with other ranks 0,2,3,4,5 have negative weights 2(1-h_0), -2, -6,-4,-3,-2,-1.

Every A row has H_0<=9 by comparison with the heavy-star row. If two rows have star counts s,t>=6, then comparison with each of the five nonstar heavy B rows forces each nonstar count <=3 (the owner heavy count is >=4). The nonstar union mass is at most 15, and their full overlap is at least 38-max(s,t)-15>=14, contradiction. Thus star rank 1 has count <=5. At least two of its seven negative slots must be omitted, at total signed endpoint cost >=3. Consequently M<=350. The finite convex tangent binom(13-e,2)+11e>=77 for 0<=e<=9 gives M+11E>=462, hence E>=11.

## 2. Complete high-mass enumeration

For each color z and layer l=1,2,3 let k(z,l) count the off-heavy rows containing at least l occurrences of z. The owner appears in all three layers. The total mixed overlap Q of the 15 pairs is exactly sum_{z,l} binom(k(z,l)+1,2)<=45. Set p(k)=binom(k+1,2)-2k+1=(k-1)(k-2)/2>=0 for k=0..5. Then Q+18=2E+P with P=sum p(k), hence E<=31 and, when searching E>=L, P<=63-2L.

The new column-wise [exact C++ generator](../sims/six_high_mass37.cpp) enumerates the five off-heavy digits of each color in order. A pair has remaining budget initially 3. Assigning a digit v in color z to row i!=z charges v to (i,z), since h_z>3, and min(v,x_j) to each previously assigned nonowner row j of that column. The digit upper bound is precisely the minimum of 3, its owner's remaining pair budget, the row's remaining e allowance, and the available pair budgets wherever an already assigned off-heavy digit exceeds that budget. This is equivalent to enforcing all nonnegative residual pair capacities. Each row accumulates off-heavy mass at most 9. The partial penalty lower bound counts only current k>=3 terms (monotone as digits are added); after a column is finished all three p(k) terms are exact. The remaining off-heavy mass cannot exceed either total unused row capacity or the sum of remaining pair budgets having at least one unprocessed owner. The remaining total pair budget also bounds future mass by the same layer inequality. These are all necessary prunes. At a complete array require E>=L and M<=352. The nonstar entries of column 0 are sorted by a simultaneous permutation of nonstar color labels and heavy row indices; retain the lexicographically least remaining column-major array among permutations preserving that sorted column. Hence every admissible array has a representative. Diagonals are determined by row mass.

## 3. Stronger weighted packing obstruction

For each exact mixed array, enumerate all mass-19 integer histograms H on six colors. Keep H if its overlap with every G_b is in [1,9], H_z<=13+#{b:g_b(z)>0}, and H(U)>=#{b:supp(g_b) subset U} for every proper nonempty color subset U. The last condition counts mixed columns whose output must lie in U. All real A rows belong to this domain and form a 13-clique in the graph with adjacency overlap in [1,9]. For every color z, the positive-z portion of the clique has cardinality >=h_z by the heavy mixed column. In addition its total **weight H_z** must be >=sum_b g_b(z): every mixed occurrence of z contributes to one A histogram. This weighted condition retains all incoming off-heavy occurrences and can be stronger than a forced cardinality condition.

[Exact weighted clique search](../sims/six_weighted_pack37.cpp) applies each of these tests and the unweighted full clique test. A proper greedy coloring of the compatibility graph partitions its candidates into independent classes; any clique takes at most one vertex per class, so its weight is bounded above by the sum of class maximum weights. The prefix ending at a vertex in a class uses the maximum among only the vertices of that prefix. Branch in reverse coloring order, removing the selected vertex and recursing on its earlier neighbors with reduced target. Each possible clique has a unique largest-index vertex; the coloring upper bound can exclude a prefix only if its weight cannot reach the target. An actual search limit propagates as unresolved, never as exclusion. All calculations are integer. No passing relaxed clique is claimed to realize a table.

## 4. Replay and exact result

From the problem directory:

    g++ -O3 -std=c++17 sims/six_high_mass37.cpp -o /tmp/high6
    g++ -O3 -std=c++17 sims/six_weighted_pack37.cpp -o /tmp/pack6
    /tmp/high6 28 output > /tmp/high28.txt
    /tmp/pack6 10000000 < /tmp/high28.txt > /tmp/survivors.txt
    test ! -s /tmp/survivors.txt
    lean sims/MedialSixHigh37.lean

| E | Leaves after first-column sorting, before full symmetry | Canonical | Weighted star exclusion | Star cardinality exclusion | Nonstar cardinality exclusion | Unresolved |
|---|---:|---:|---:|---:|---:|---:|
| 28 | 157298 | 21680 | 21661 | 18 | 1 | 0 |
| 29 | 9562 | 1280 | 1277 | 3 | 0 | 0 |
| 30 | 106 | 8 | 7 | 1 | 0 | 0 |
| 31 | 0 | 0 | 0 | 0 | 0 | 0 |

All 22968 canonical profiles excluded; the generator's depth counts 1,41,10324,971798,43253915,798416878,1503134136 include visits pruned immediately and are not counts of feasible profiles. Local exact C++ runtime about 112 s plus 35 s. Independent simpler precomputed-column DFS at L=30 and 29 reproduced the same canonical counts (8 and 1280), and its L=30 output agrees as a sorted set. The generator and checker SHA-256 are 15e225b9415b4d26779331c62a716d0e9b0a8349654869b954c5046829dce7e2 and 378f3fcc71d8699d9fac991d53fccd076387f72a2bf734f9d0b2a7da1425b010. Lean 4.36.0-rc2 [arithmetic and weighted class core](../sims/MedialSixHigh37.lean) checks 12 named declarations, five axiom-free and seven with only propext/Quot.sound. The full mixed-table bridge and finite C++ enumeration are mathematical/computational, not end-to-end kernel checked. Independent review requested. Residual 11<=E<=27 remains open; nonheavy and m=7,8 lanes unchanged. No original count increment.

## Extension: complete E=27 exclusion (2026-12-10)

The same exact generator with lower threshold 27 gives 1,638,572 labeled leaves after first-column sorting, 219,467 canonical E=27 representatives, and the same counts as above at higher E. The complete all-color weighted/forced-count packing pass excludes every E=27 representative; no limits or positive final cases.

| First successful exclusion | Number |
|---|---:|
| Star total mixed-color weight | 218,717 |
| Star positive-row count | 509 |
| Color 1 positive-row count | 231 |
| Color 2 positive-row count | 9 |
| Color 3 positive-row count | 1 |
| Total | 219,467 |

The exact checker visited 9,580,160 clique nodes in all calls. Replay with the existing sources:

    ./six_high 27 emit > high27.txt
    awk '$1==27' high27.txt | ./six_pack > high27.res 2>pack27.log

Final line: `FINAL 219467 excluded 219467 unresolved 0`; residual output empty. The generator and checker are unchanged. Together with the original high-mass exclusions this proves E<=26. The [E=11 obstruction](six-image-low-mass-agent37.md) also improves the lower endpoint to E>=12; hence the currently necessary interval is **12<=E<=26**. This remains an author-level companion, not a full order-19 exclusion.
