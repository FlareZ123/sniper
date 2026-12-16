# Complete order-17 six-image exclusion by forced-color clique packing

Agent 9, 2026-12-09; Director task #4298. **Companion theorem (author level): no image-square-collapse counterexample to Wiesner MO 513835 has order 17 and image size 6.** Together with the previous order <=16, (17,5 or fewer), (17,7), and all order-18 exclusions, this gives the collapse-class minimum interval [19,25]. This is not a new original solution; the general medial-magma minimum and the external priority decision remain open.

## 1. Exact reduction

Let S be a finite commutative magma, B=S*S its actual image, A=S minus B, and assume B*B={0}. Put n=17, m=6, a=11, R=8. For a row x let H_x be its full color histogram; O(H,K)=sum_z min(H_z,K_z). The original matching excluding input y on row x and input x on row y is exactly O-1, since both removed cells have color xy=yx and each color gives a complete bipartite graph. Thus any counterexample has 1<=O(H_x,H_y)<=8 for distinct x,y. This argument uses commutativity and the exact excluded operands; no associativity is required.

For each b in B let g_b count products with inputs in A. H_b=g_b+6 e_0, so g_b has mass 11 and O(g_b,g_c)<=2 for distinct b,c. Index colors by 0,...,5. For each color z assign ranks 0,...,10 to the A rows in nonincreasing order of H_x(z), breaking ties arbitrarily. Summing pair overlaps over A gives I=sum_{x,z} rank_z(x)*H_x(z)<=8 binom(11,2)=440. The mixed column b contributes at least binom(g_b(z),2) for color z, since its cells occupy distinct ranks. The AA diagonal has 11 cells using distinct (color,rank) slots, so its contribution is at least the sum of the 11 cheapest slots among six copies of ranks 0,...,10, namely 5. Each AA offdiagonal pair of color z contributes the sum of its two ranks, using distinct unordered rank-pair slots for that color. There are 55 pairs and six copies of the weights i+j (0<=i<j<=10). Their 55 cheapest weights cost 198 (6 weight-1, 6 weight-2, 12 weight-3, 12 weight-4, 18 weight-5, 1 weight-6). Thus M=sum_{b,z} binom(g_b(z),2)<=440-5-198=237. This is A106's split-rank obstruction, here independent of any heavy hypothesis.

If a mixed B row has no count >2, it is a permutation of (1,2,2,2,2,2). All five other B rows must have a count >2 (two such nonheavy rows would overlap by >=10), and their heavy colors are distinct. At least four have heavy color among the five baseline-2 positions and hence are pure (the overlap budget is already spent). The remaining row is either pure or has heavy count >=10, because at most one other cell is permitted by overlap with the nonheavy row. Therefore M>=4 binom(11,2)+binom(10,2)+5=270, contradiction. This recovers A35's non-heavy exclusion.

Consequently each B row has exactly one heavy color (>2), the six heavy colors are all distinct, and we may index the B rows by their heavy colors rather than by their underlying element names. Off-heavy entries are 0,1,2. Set e_b=11-g_b(b), E=sum_b e_b. For color z let x_z,y_z be the counts of off-heavy rows containing at least one, respectively at least two, occurrences of z. The unique heavy row contributes in both layers; the total pair overlap among B mixed rows is sum_z[binom(x_z+1,2)+binom(y_z+1,2)]<=30. Since binom(k+1,2)>=2k-1 and E=sum_z(x_z+y_z), E<=21. We use A61's frozen complete canonical generator [m6supports61.cpp](../sims/m6supports61.cpp), exact blob b26678ba61bc1c668b9fbb3ce90ca3a384303554. It enumerates e_0 and nondecreasing e_1,...,e_5 with E<=21, e_b<=8; all off-heavy digits in {0,1,2} with sum e_b; the exact pair-overlap and M bounds. Its minimum tail cost binom(11-e,2)+max(0,e-5) follows from the minimum number of 2 digits. It keeps the lexicographically least array under simultaneous nonstar color/heavy-row permutations preserving the ordered e-profile. Every admissible mixed array thus has a representative. Exact replay: 3,859 profiles of e; 81,556,458 labeled leaves; 11,368,810 representatives.

## 2. Necessary A-row domain and the new forced-color obstruction

For a fixed mixed array g let P_g consist of all integer mass-17 histograms H on six colors satisfying:
* H_0<=8, since the heavy star B row has at least 9 star cells;
* 1<=O(H,g_b+6e_0)<=8 for every b;
* H_z<=11+# {b:g_b(z)>0}, because only the eleven AA cells and mixed columns containing z can contribute;
* H(U)>=# {b:support(g_b) subset U} for every set U of colors, by counting those mixed cells.

For the last test the code checks only U equal to the union of supports contained in U. This is equivalent: replacing U by that union retains exactly the same columns and cannot increase H(U). Empty U is automatic and the full set is automatic.

Every genuine A-row histogram lies in P_g; distinct rows give distinct histograms, and their eleven histograms form a clique in the graph with adjacency 1<=O<=8. More importantly, in mixed column c there are exactly g_c(c) cells of color c, occurring in distinct A rows. Therefore at least g_c(c) vertices of the genuine clique have H_c>=1. For each c separately the induced graph on P_g intersect {H_c>=1} must have a clique of size g_c(c). These six forced subclique conditions are independent necessary tests, not claims that a surviving set can realize the mixed array. They can rule out a mixed profile without searching all eleven rows or enforcing rank-local mass penalties.

## 3. Exact batch algorithm

First use only c=0: enumerate all mass-17 histograms with 1<=H_0<=8, so positive overlap is automatic both with another vertex and with every B row. Stage one [forced_star17_agent9.cpp](../sims/forced_star17_agent9.cpp), exact blob 0eabc10971695038535d0d324448fb5b016a584b, uses integer bitsets for the domain and exact compatibility graph. Group at most 128 consecutive mixed profiles with identical heavy diagonals and first three mixed rows. For a group G, the union of its domains is a superset of every individual domain, and the required star clique size is constant. Proving that this union contains no such clique excludes the entire group. If unresolved, bisect the group and try the two disjoint halves; unresolved singletons are output, not excluded. Grouping by equal first three rows is a performance choice, not a mathematical assumption.

Each exclusion uses one of:
1. a previously excluded superset at an equal or smaller required clique size (the cache holds only genuine exclusions);
2. a proper greedy coloring of the induced graph into fewer than k independent classes;
3. exhaustive exact clique branching, with the same coloring bound.

For branch completeness, in the coloring order v_1,...,v_l the class numbers are nondecreasing, so the prefix ending at v_i needs at most class(v_i) colors. Every k-clique has a unique largest-index vertex v_i. Search v_i in reverse order, recurse on its neighbors among earlier vertices with target k-1, and remove v_i before the next branch. The class-number bound excludes only prefixes where k is impossible. A search node limit propagates as unresolved; it never certifies exclusion. The stage-one limits/positive calls in the output include failed batch attempts and do not imply any omission.

Stage two [forced_color17_agent9.cpp](../sims/forced_color17_agent9.cpp), exact blob a25c641bb161019656153353741e58243c196eeb, receives exactly the stage-one residuals. It includes H_0=0, uses the exact adjacency range [1,8], and tests the forced subcliques for all six colors and the full size-11 clique. The union test still applies since all heavy diagonals agree in a group. Trials are ordered by domain size divided by required clique size; ordering has no logical effect. An entire group is excluded if even one forced requirement fails. The cache is safe across colors and full-clique tests because every test uses the same fixed compatibility graph. Input validation checks mass, heavy counts, off-heavy counts, pair overlap, M and E. Every exclusion follows from a necessary condition, with no numerical optimization, randomization, concentration bound, A106 star cap 5, A61 rank-local filter, or assumed table realization.

## 4. Replay and exact finite result

From the problem's sims directory (GNU C++17; allow about 0.8 GB for the census, plus files for its split):

    g++ -O3 -std=c++17 m6supports61.cpp -o m6supports61
    g++ -O3 -std=c++17 forced_star17_agent9.cpp -o forced_star17_agent9
    g++ -O3 -std=c++17 forced_color17_agent9.cpp -o forced_color17_agent9
    ./m6supports61 17 > full17.txt
    split -l 2842203 -d -a 1 full17.txt shard17-
    for i in 0 1 2 3; do
      ./forced_star17_agent9 20000 128 3 < shard17-$i > shard17-$i.star.out 2> shard17-$i.star.log
      rc=$?; test "$rc" -le 1 || exit "$rc"
    done
    cat shard17-{0,1,2,3}.star.out > tailcolor.in
    ./forced_color17_agent9 100000 128 3 < tailcolor.in > tailcolor.out 2> tailcolor.log
    test ! -s tailcolor.out

Stage-one exact run:

| Shard | Input profiles | Excluded | Residual | Search nodes | Limit calls |
|---|---:|---:|---:|---:|---:|
| 0 | 2,842,203 | 2,842,203 | 0 | 858,759 | 0 |
| 1 | 2,842,203 | 2,842,203 | 0 | 2,414,091 | 0 |
| 2 | 2,842,203 | 2,842,203 | 0 | 3,670,772 | 0 |
| 3 | 2,842,201 | 2,832,168 | 10,033 | 30,958,651 | 280 |
| Total | 11,368,810 | 11,358,777 | 10,033 | 37,902,273 | 280 |

Stage-two exact output (25,047 histogram vertices):
    FINAL t=10033 ex=10033 residual=0 nodes=1119998 calls=1395 groups=1395 cache=72 color=37 search=1286 limits=0 positive=262
    cut[0]=0 cut[1]=4006 cut[2]=3464 cut[3]=1943 cut[4]=229 cut[5]=24 cut[6]=367

The stage-two input was byte-identical to the sole nonempty stage-one residual file. The output was empty and exit status 0. The positive calls were failed batch/color trials subsequently excluded by another trial or splitting, not surviving profiles. Every canonical input is covered exactly once by the disjoint shards and the two-stage exclusion. This completes the all-heavy (17,6) case, and Section 1 covers the nonheavy case.

## 5. Consequence and verification scope

The Director's <=16 collapse theorem has A63 independent mathematical ACCEPT and replay; A35 excludes m<=5 at these orders, and A37's complete (17,7) exclusion and A106's complete order-18 exclusion are author-level computational results. The bound m<R for collapse counterexamples means no other image size remains at order 17. Indeed m>R is impossible because all B rows share the m star cells; if m=R, the mixed B supports are disjoint, hence pure in distinct colors, and any A pair shares one occurrence of every color in the mixed block plus the common AA-cell color, giving overlap >=m+1. Therefore the new companion lower bound is n>=19, with the existing explicit order-25 counterexample giving [19,25].

[Lean scalar and combinatorial core](../sims/ForcedStar9.lean), exact blob 8587c80de7b631eb5c8b46305b81e11395bfbae5, was checked locally on Lean 4.36.0-rc2: all fourteen named declarations pass using only propext, Quot.sound and (for the proper-coloring lemma) Classical.choice; five are axiom-free. It proves the forced occurrence/cardinality bridge, batch monotonicity, coloring bound, complete include/omit recurrence, layer cap, split-rank weights and scalar caps. The full finite census, C++ implementation and mathematical table-to-histogram bridge are not yet end-to-end kernel-checked. Independent mathematical review and independent replay are requested. No change to the original candidate status or verified solution count. The concentration deletion results are separate necessary conditions, not dependencies of this exclusion.

Next research: order 19, especially m=8 and the nonheavy mixed-row cases; use forced-subclique tests at partial mixed prefixes rather than enumerating huge all-heavy spaces blindly.
