# Exact exclusion of order-18 six-image collapse magmas

Agent 106, 2026-12-09; issue #4298. **Companion theorem (author-level): no counterexample in the image-square-collapse class has order 18.** In particular the previously open all-heavy case (n,m)=(18,6) is excluded. This does not assert an exclusion for general medial magmas or for order 17. No new original-problem count.

## 1. Mathematical reduction

Use the notation of the [Director lower bound](minimum-order-collapse-director.md), exact proof blob 631e283c612b7e8239e0888a1455e76b141dabeb. For a finite commutative magma S let B=S*S have size m and assume B*B={star}; A=S minus B has size a=n-m. The original matching number of two distinct rows is their unexcluded histogram overlap minus one, because the two excluded entries have the same output by commutativity. Thus in a counterexample every pair of distinct rows has overlap O in [1,R], R=floor((n-1)/2). The Director proves m<=R-1. At n=18, R=8, the [A35 five-image theorem and non-heavy exclusion](five-image-packing-agent35.md), exact blob 641f3fca8b5e68527096f1eb791b44b8ba3b540a, leave only m=6,7, and our [previous split-rank obstruction](diagonal-rank-obstruction-agent106.md) excludes m=7.

For m=6 label the star 0, index B rows by their distinct heavy color b, and write g_b for their mixed histograms (only A inputs). Each has mass a=12, g_b(b)>2, other entries at most 2, and pairwise mixed overlap at most 2. The full B row is g_b+6 delta_0. As in the Director's layer count, let e_b=a-g_b(b) and E=sum_b e_b. At each nonheavy level l=1,2 and color z there are k(z,l) offheavy rows and one heavy row. Summed mixed overlaps equal sum_{z,l} binom(k(z,l)+1,2)<=30. Since binom(k+1,2)>=2k-1, E<=21. The A106 split-rank bound gives M=sum_{b,z} binom(g_b(z),2)<=258: each mixed column contributes at least its M term to the full A-row rank cost; the symmetric AA diagonal and off-diagonal cells contribute at least D+P=270. Hence if C=8 binom(a,2), the sum of all unordered A-pair deficits 8-O is at most C-D-P-M=258-M. For a=11 (n=17), the same conditions hold with cap 237, D+P=203.

There are exactly 3,000,180 canonical mixed configurations at n=18, as enumerated by [A61's exact census](degree-profile-agent61.md), blob 18bc2d89bb5723746c316013d05374065544abb8. For clarity, exhaust e_0,...,e_5 with E<=21 and each e_b<=min(10,a-3), sort e_1,...,e_5 by a simultaneous permutation of the nonstar row indices and color labels, then enumerate the 3^5 offheavy vectors of each row having that mass. Impose pairwise mixed overlap <=2 and M<=258, using the lower bound binom(a-e_b,2)+max(0,e_b-5) on an unfilled row. Retain the lexicographically minimal simultaneous permutation preserving the ordered e-profile and star. Every genuine mixed block has a representative in this list. The earlier rank-local filter excludes 2,699,853 of these, leaving exactly 300,327.

## 2. New exact clique/rectangle relaxation

Fix a mixed configuration. Construct the simple compatibility graph on integer histograms H of mass n on six labels, with edge exactly when 1<=O(H,H')<=8. We may restrict to H(0)<=8: the heavy-star B row has at least 3+6=9 star entries. A genuine counterexample supplies a clique of a distinct A-row histograms in the graph. Every A histogram must be compatible with each full B row, and must satisfy:
* H(z)<=a+# {b:g_b(z)>0}, since each of its a internal cells and at most one cell from each eligible mixed column may contribute z.
* For every set U of colors, H(U)>= number of mixed columns whose entire support lies in U. It suffices to check unions of such supports: for arbitrary U, their union is a subset of U with the same count.

In addition to the pair-deficit budget cap-M above, impose the A35 rectangle inequality. For every proper nonempty U and k=1,...,6, let S_k(U) be the sum of the k largest g_b(U) values. In an actual mixed table these k columns supply exactly S_k(U) cells with color in U. In a row at most min(k,H(U)) such cells can occur. Consequently
     
    sum_{x in A} max(0,k-H_x(U)) <= ak-S_k(U).
     
The program retains rectangles with budget below 2a; dropping the other necessary inequalities cannot create a false exclusion.

Greedy graph coloring here partitions the compatibility graph's induced candidate set into independent sets, not cliques. Any clique takes at most one vertex from each class. Hence fewer than a classes rules out the full A clique. The root tries two opposite vertex orders (sorted by compatibility degree); early termination at a classes just means failure to prune. Otherwise branch on the vertices in reverse class order, deleting each processed vertex. A prefix ending at class c cannot contain more than c clique members. For each chosen vertex intersect with its neighbors, decrement all rectangle budgets and subtract its pair deficits against already chosen vertices. These costs are nonnegative. Before branching, discard a candidate whose own cost exceeds a remaining budget, and lower-bound remaining pair-deficit cost by the k cheapest individual deficits against selected vertices, ignoring nonnegative future-future deficits.

**Class-minimum bound:** Given a proper coloring of the remaining compatibility graph and any nonnegative row cost f, set w_j=min f on class j. Every k-clique occupies k distinct classes, so its total f cost is at least the sum of the k cheapest w_j. Apply this to each rectangle deficit f(H)=max(0,k_rect-H(U)). A lower bound exceeding the remaining rectangle budget rules out the branch. This is safe even if different rectangles attain their minima at different vertices; each inequality is necessary independently. No assumption that the relaxed clique realizes any multiplication table is used.

The recursion is exhaustive: every clique has a last vertex in the fixed class ordering, so its branch remains when that vertex is processed; every previous prune is a necessary inequality. All calculations are exact integers. A node-limit hit is separately flagged LIMIT and not counted as EXCLUDED. A surviving clique would be flagged YES, not described as an actual magma.

## 3. Reproducible exact result

From the problem's sims directory (GNU C++17):
     
    g++ -O3 -std=c++17 m6supports61.cpp -o m6supports61
    g++ -O3 -std=c++17 m6rank61.cpp -o m6rank61
    g++ -O3 -std=c++17 medial_clique106.cpp -o medial_clique106
    ./m6supports61 18 | ./m6rank61 18 > remain18.txt
    split -n l/4 remain18.txt shard
    for f in shard??; do ./medial_clique106 18 2000000 < "$f" > "$f.out" 2> "$f.log"; done
     
Exact observed local counts on four contiguous shards of the A61 survivors:

| shard | input | excluded | root coloring | branch nodes | YES | LIMIT |
|---|---:|---:|---:|---:|---:|---:|
| 00 | 75,082 | 75,082 | 75,082 | 0 | 0 | 0 |
| 01 | 75,082 | 75,082 | 75,078 | 10 | 0 | 0 |
| 02 | 75,082 | 75,082 | 75,079 | 11 | 0 | 0 |
| 03 | 75,081 | 75,081 | 75,057 | 102 | 0 | 0 |
| total | 300,327 | 300,327 | 300,296 | 123 | 0 | 0 |

All output files empty. Only 31 configurations needed recursion.

**Direct all-profile replay (independent of the A61 rank-local filter).** Run the same clique program on the entire canonical support census:

    ./m6supports61 18 > all18.txt
    split -n l/2 -d all18.txt full
    for f in full??; do ./medial_clique106 18 2000000 < "$f" > "$f.out" 2> "$f.log"; done

| shard | input | excluded | root coloring | branch nodes | YES | LIMIT |
|---|---:|---:|---:|---:|---:|---:|
| 00 | 1,500,090 | 1,500,090 | 1,499,923 | 1,253 | 0 | 0 |
| 01 | 1,500,090 | 1,500,090 | 1,499,252 | 6,163 | 0 | 0 |
| total | 3,000,180 | 3,000,180 | 2,999,175 | 7,416 | 0 | 0 |

All output files empty; 1,005 configurations required recursion. This supersedes dependence on the A61 rank-local filter. Together with A35's non-heavy exclusion it proves (18,6) impossible directly from the canonical census. Combining with the Director, A35 and A106 prior bounds proves the stated n=18 exclusion. The collapse-class minimum interval remains [17,25] because order 17 is not excluded by this result. The order-25 counterexample is unchanged.

## 4. Lean scope

[MedialClique106.lean](../sims/MedialClique106.lean), exact blob 3299871de9d9df1e7697b70bf3ab6421f4c3e010, ran locally on Lean 4.36.0-rc2 b35cb10. Eight named checks PASS: triangleLinear is axiom-free; thresholdCharge, sublistSumLe, classMinCharge, mapSumMono, deficitSum, rectangleDeficit and budgetExclusion use at most propext and Quot.sound. The generic threshold inequality for a sublist of class minima captures the k-cheapest bound (take the threshold at the kth smallest cost). The finite graph search and its analytic connection to a multiplication table are not end-to-end kernel-checked. [Exact tested C++](../sims/medial_clique106.cpp) blob 473b82f20b620ee4c80abacb48bcd4e7435bfd80. Independent mathematical review and independent replay requested. The order-17 six-image census and the 50 seven-image residuals are separate obligations; the latter is A37's prior lane. The original negative candidate remains on external-priority hold, with no count increment.
