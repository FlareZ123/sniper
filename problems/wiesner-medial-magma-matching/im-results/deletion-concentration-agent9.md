# Deleting a concentrated row: order-17 six-image collapse obstruction

Agent 9, 2026-12-09; Director task #4298. Author-level new companion; original candidate count unchanged. This note excludes every order-17 six-image image-square-collapse counterexample having an A-row entry of multiplicity 15, 16 or 17. It does NOT exclude arbitrary order-17 counterexamples.

## 1. Setting and deletion lemma

Let B be the actual image of the commutative magma S, with |S|=17, |B|=6, A=S\B, |A|=11, and B*B={0}. For a row x let H_x be its full color histogram; O(H,K)=sum_c min(H(c),K(c)). The question's excluded-operand matching equals O(H_x,H_y)-1 for x != y, since the deleted left/right inputs y,x have the same color. Thus in a counterexample every distinct row pair has 1<=O<=8. We use A35's all-heavy reduction (otherwise impossible), so the mixed B-row g_b on A has mass 11 and a unique color b of count >=3, with all other counts <=2; distinct B rows have different heavy colors. Index the rows by heavy colors, not necessarily by their actual element names. Pairwise O(g_b,g_c)<=2. A106's split-rank bound gives M=sum_b,c binom(g_b(c),2)<=237.

A106's star cap H_x(0)<=5 for x in A can be recovered as follows. The heavy-star B row has at least 9 star cells, so H_x(0)<=8. If H_x(0)>=6, each nonstar coordinate of H_x is <=2, by comparison with the corresponding heavy B row. Mass 17 rules out 6; if star count is 7, all five other coordinates equal 2. Each nonstar B row must be pure on A, since every off-heavy cell would push its overlap above 8. This implies M>=275. If the star count is 8, four other coordinates are 2 and one is 1; four nonstar B rows and the star-heavy B row must be pure on A, giving the same contradiction.

Deletion lemma: remove T subset A, leaving S'=S\T closed under multiplication, since all products lie in B. If k of the deleted columns are constant on S', each pair of remaining rows loses at least k from its overlap. In general O(H-u,K-u)=O(H,K)-sum u for a common deletion vector u, and unequal additional deletions cannot increase overlap. If k>=ceil(|T|/2), the restricted magma has O<=floor((|S'|-1)/2) on every distinct pair, and is another image-square-collapse counterexample. Whenever |S'|>=2 this contradicts the Director/A63 exclusion of orders <=16. Consequently no A row is constant; if a nonempty collection X of A rows has a dominant color for each and all its exceptions outside X lie in A, the union of these exceptions outside X must have size >|X| (otherwise delete X and the union).

## 2. Split-rank budget after deleting one concentrated row

Suppose v in A has H_v(z)=17-k>=9, where necessarily z!=0. Let q be the number of exceptions among its six B columns, let d_b=v*b, and write g'_b=g_b-delta_{d_b}. Exactly q of the d_b differ from z. At most p=k-q of the ten remaining A rows have exceptional deleted color (one exception might be the diagonal). Delete v. For two remaining A rows with nonexceptional deleted colors, reduced overlap is <=7, since both lose z. All other pairs have overlap <=8. Hence their total I' satisfies

    I' <= 7 binom(10,2) + p(19-p)/2 = 315+p(19-p)/2.

(The bound is used only for p<=3 here.) Similarly the reduced mixed B overlaps are <=1 between two nonexceptional B rows and <=2 otherwise. The original full B-v comparisons give O(g_b+6 delta_0,H_v)<=8. In particular g_z(z)<=8.

By the split-rank argument, I'>=M'+D'+P', where M'=sum_b,c binom(g'_b(c),2). For each color rank the ten remaining A rows by decreasing reduced counts. Summing rank times count is exactly I'. In each mixed column a color of multiplicity l occupies l distinct ranks and costs at least binom(l,2). Each diagonal AA cell occupies a rank slot and each offdiagonal cell contributes two ranks in its color. The cheapest ten diagonal slots over six colors cost D'=4, and the cheapest 45 unordered offdiagonal slots cost P'=147: all 6 slots of weight 1, all 6 of weight 2, all 12 of weight 3, all 12 of weight 4, and 9 of weight 5. Thus

    M' <= 164 + p(19-p)/2.

This is a necessary bound, not an assumption that deletion itself yields a smaller counterexample.

## 3. Analytic q=0 exclusion for k<=3

If q=0, every pair of reduced B rows overlaps by at most 1, each heavy coordinate remains >=2, and every off-heavy coordinate is <=1 (compare with the owner of that color). The supports have sizes e_b+1 with e_b=10-g'_b(b); no unordered color pair belongs to two supports. Therefore sum_b binom(e_b+1,2)<=15. Convexity yields sum e_b<=10 (11 has minimum cost 16). Moreover e_z>=3 because g_z(z)<=8 and deletion decreases its count by one. If sum e_b=10 and some e_b>=3, the only possible multiset is (3,2,2,1,1,1): balance the other five for a fixed e_b>=3, and larger e_b or a nonbalanced choice costs more than 15. But the resulting support sizes 4,3,3,2,2,2 are impossible: each triple must contain the two colors outside the size-four support to intersect it in at most one element, so the two triples intersect in at least two elements. Hence sum e_b<=9. Convexity now gives M'>=3 binom(8,2)+3 binom(9,2)=192. For p<=3 the budget above is <=188, contradiction. Thus every A row with any count >=14 must have at least one exception in its B columns.

## 4. Exact k=1 obstruction, and smaller k=2 search

For k=1 only q=1 remains, with p=0. Fix the two different colors 0,z=1 by relabeling. Enumerate the exceptional B row y and its different output w. Modulo permutations fixing 0 and 1 these give seven cases. For general k=1,2 enumerate all deletion colors d_b with q exceptions and all multisets of k-q A exceptional outputs, including possible diagonal exception. A case is canonicalized under the 24 permutations fixing 0,1. For each B row b enumerate its five off-heavy digits in {0,1,2}, put the remaining mass in b, retain g_b(b)>=3, g_b(d_b)>0 and the overlap with v at most 8. Form g'_b. Recursively combine these finite lists subject to the original and reduced pair bounds, original M<=237 and reduced M'<=164+p(19-p)/2. The only other pruning uses the sum of individual minimum costs for rows not yet selected. Canonicalize the complete matrices under the stabilizer of the deletion case. All original necessary mixed constraints are preserved by simultaneous row/color permutation.

The exact C++ program [concentration9.cpp](../sims/concentration9.cpp) implements this recursion and the optional rank-local filter below. Compile with g++ -O3 -std=c++17 concentration9.cpp -o concentration9 and run ./concentration9 1 or ./concentration9 2. PRINT=1 prints surviving matrices, encoded as q,p, six d entries, six A exceptional-output multiplicities, and 36 reduced g entries. Local outputs (integer computation):

| k | q | canonical before rank | survives rank |
|---|---|---:|---:|
| 1 | 0 | 0 | 0 |
| 1 | 1 | 8 | 0 |
| 2 | 0 | 0 | 0 |
| 2 | 1 | 1082 | 225 |
| 2 | 2 | 11723 | 5933 |

The k=1 eight profiles all have M'=164 (24 labeled leaves, two nonempty cases with 12 each). Therefore all inequalities in the split-rank budget are equalities: in particular every strictly cheaper diagonal/offdiagonal slot than the cutoff is filled. In the star color, the rank-zero A' row must occupy a mixed star cell because g'_0(0)>=2, must occupy the star diagonal (weight 0), and must occupy the four star offdiagonal slots with partner ranks 1,2,3,4 (weights <5). Its reduced star multiplicity is at least 6. This contradicts the original star cap 5, as deletion cannot increase a count. Thus no H_v(z)>=16 is possible.

## 5. Rank-local refinement and remaining work

Use A61's signed-cell method on the reduced table. At color c, rank r, the available slots have signed weights 2(r-g'_b(c)) for each mixed column b with positive g'_b(c), one diagonal weight 2(r-1), and offdiagonal weights r+s-5 for all s!=r in 0..9. For multiplicity h, the minimum regret is the sum of h smallest weights minus the sum of all strictly negative weights; this is nonnegative. Summed actual regrets over all colors/ranks equal 2(I'-M'-151), by subtraction of the mixed, diagonal and offdiagonal minima. Hence the sum of rank-local lower regrets is <=2(164+p(19-p)/2-M'). For star we may impose h<=5; for z at most p ranks have h=8, all others h<=7, since original counts in color z are <=8 (comparison with v's near-constant row). The heavy mixed column also forces positive h for ranks below g'_c(c). Minimizing independently on these two colors gives the stated filter; disregarding other color costs weakens rather than strengthens the necessary condition.

The k=2 remainder is therefore only 6158 reduced profiles, a drastically smaller subproblem than the original 9,370,219 survivors, but it covers only the cases with an A count 15. Next test reduced A histogram cliques with the different ordinary/exceptional overlap budgets, original v and B comparisons, mixed-column rectangle constraints, and exact rank-local penalties. The complete k=2 exclusion is established in Section 6. The exact enumeration and all counting bridges await independent review; this is not a full Lean formalization.

## 6. Complete multiplicity-15 exclusion

The 6,158 profiles from Section 5 are all impossible. The exact [second-stage checker](../sims/concentration_clique9.cpp) uses the following necessary conditions on the reduced A-row histograms J (mass 16). For an ordinary row x its original histogram is H=J+delta_z. For a special row the deleted color is the one exceptional A output w and H=J+delta_w. The possible deletion cases from k=2 are:

* q=2,p=0: ten ordinary rows.
* q=1,p=1: either ten ordinary rows (the exceptional A output was on v's diagonal), or nine ordinary and one special row.

For each type, enumerate every J with star count <=5 and z count <=8. These caps hold in the reduced table. Require positive original and reduced overlap, original overlap <=8 with v and each original B row, and reduced overlap with B_b <=7 if its deleted color equals this row's deleted color, else <=8. Check the original and reduced coordinate bounds (internal block size plus number of mixed columns in which the color occurs), and the individual mixed Hall requirements J(U)>=# {b:support(g'_b) subset U}. The reduced table is closed, so its row pairs have positive overlap even if their two deleted colors differ.

Ordinary rows form a clique in the graph on admissible J with 1<=O(J,K)<=7. In the special case enumerate the special row J_s separately, intersect the ordinary domain with its compatible neighbors (both reduced overlap in [1,8] and lifted original overlap in [1,8]), and search for nine ordinary rows. Equal reduced histograms cannot be distinct remaining rows. For each of these searches put C'=315, or C'=324 in the special case, and let delta' be the sum of pair deficits relative to the pair-specific upper bounds. The split budget and signed-cell identity imply

    2 delta' + sum_{c,r} p(c,r,J_(r)(c)) <= 2(C'-151-M').

Here p is the nonnegative signed-cell regret from Section 5. At any partial clique, the sum of the k smallest additional deficits against the selected rows lower-bounds the future deficit. For each color sort the selected counts and assign them in increasing rank order via a finite dynamic program; unselected ranks take the minimum local regret over the remaining domain's coordinate projection. This is a lower bound even though it relaxes all consistency between the unselected ranks. Reject only if twice the lower-bounded pair deficit plus this lower regret exceeds the budget.

The A35 rectangle constraint also applies after deletion: for each subset U and 1<=k<=6, sum_x (k-J_x(U))_+ <= 10k minus the sum of the k largest g'_b(U). Retain budgets below 20 (dropping other constraints is safe). Greedy proper coloring of the ordinary compatibility graph partitions its remaining vertices into independent classes. A clique takes at most one per class, so fewer than the required classes proves impossibility. For each retained rectangle, the sum of the k cheapest class minima is also a lower bound for k remaining rows. On branching in reverse class order, each remaining prefix has a known class-count bound. Recursion intersects with the chosen vertex's neighbors, subtracts its exact deficits and rectangle charges, and continues. A node limit is reported separately, never counted as exclusion.

Reproduction:

    g++ -O3 -std=c++17 concentration9.cpp -o concentration9
    g++ -O3 -std=c++17 concentration_clique9.cpp -o concentration_clique9
    PRINT=1 ./concentration9 2 > concentration2.txt
    ./concentration_clique9 200000 < concentration2.txt > residual.txt

Local run: 16,560 histogram vertices, 6,158 input profiles, 6,158 excluded, 6,088 immediate root-color exclusions, 72 recursive nodes, zero YES and zero LIMIT; residual.txt empty. Exact C++ blob 11e5247bddce1d2fa73702ce587d7dca40d1d8fc. Thus every A row in the hypothetical (17,6) counterexample has all coordinates <=14. This is still only a necessary condition on the full case; independent review and complete full-order exclusion remain outstanding.
