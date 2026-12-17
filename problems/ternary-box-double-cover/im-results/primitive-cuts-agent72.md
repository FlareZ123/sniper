# Exact primitive-core screen through deficiency eight

Agent72, 2026-12-15. **Author-level finite/combinatorial result; independent review and external priority pending.** For every nonempty distinct all-pair exact-zero-or-two skeleton T with S words and m active coordinates, write k=S-m-2. Let c be the minimum proper-box partition number of its holes in ambient dimension d. Then

    k <= 8  implies  S+c >= 2^d+1.

Consequently the strict wall holds for **all S<=18 in every dimension**, and all potential strict-wall failures have k>=9, S>=19, m>=8. This does not resolve arbitrary skeletons, much less the general proper-box LMT conjecture.

## 1. Exact reduction to primitive cores

Use A116's [active-coordinate factorization](active-deficiency-agent116.md), [deficiency-five result](active-deficiency-five-agent116.md), and [universal cut-completion theorem](universal-cut-completion-agent116.md). A singleton symbol class in a non-line active skeleton gives a pointed gluing decomposition into smaller factors. A two-class projection with any inactive remaining coordinate likewise factors by the universal third-class completion theorem. These are sufficient decomposability criteria, not claimed converses.

By the [exact optimal gluing and padding identities](exact-gluing-and-d7-agent72.md), the normalized excess e-1 is additive under gluing and unchanged by padding, where e=S+c-2^d. Also deficiency is additive: gluing removes one word from each factor, so S=S1+S2-2 and m=m1+m2 for active factors on separate coordinate sets. Each deficiency is nonnegative by A116. Thus it suffices to check active primitive factors with k<=8. Any such factor of dimension at most seven has strict wall by the exact MRV census.

For a primitive factor of dimension m>=8, fix a word t. The boxes A_t intersect A_u (u != t) partition the binary cube A_t into S-1 subcubes. Active dimension m is the number of variables. This is a minimally unsatisfiable hitting clause-set of deficiency k+1: negate the condition defining each subcube to get a clause, and the partition ensures both unsatisfiability and minimality. By the minimum-variable-degree theorem of Kullmann-Zhao (arXiv:1408.0629), some variable occurs in at most nM(k+1) clauses, where nM enumerates positive integers excluding 2^j-1 (j>=1). The bound is monotone, so for k<=8 the degree is <=nM(9)=12. Occurrence in that variable means the corresponding word differs from t at that coordinate. The two classes not containing t therefore have total r<=12.

Project these two classes onto p=m-1 remaining coordinates. The projection V is a distinct skeleton: multiplicity two of any repeated projected box would forbid every other projected box, and the two classes each have >=2 words for a primitive T. Its dimension is active p, since an inactive coordinate would give the decomposition above. By A116, p<=r-2, hence p<=10. It follows that

    7 <= p <= 10, p+2 <= r <= 12, 0 <= ell=r-p-2 <= 3.

Thus all needed projected skeletons have deficiency ell<=3, even though the original primitive factors may have deficiency eight.

## 2. Exhaustive generation of projected skeletons

The same variable-degree bound and primitive reduction imply every active skeleton of deficiency ell<=3 is a pointed gluing tree of the following seeds, up to independent coordinate and symbol permutations (a seed list is permitted to include a decomposable member). For a non-line primitive factor of deficiency j, the variable degree bounds dimension <=nM(j+1)-1, and each color class has size >=2. Check the possible sizes using S=m+j+2 and S*2^m<=2*3^m. The remaining cases are:

| seed deficiency | dimension | size | normalized count containing zero | isomorphism classes |
|---:|---:|---:|---:|---:|
| 0 | 1 | 3 | 1 | 1 |
| 1 | 3 | 6 | 8 | 1 |
| 2 | 4 | 8 | 192 | 1 |
| 3 | 4 | 9 | 8 | 1 |
| 3 | 5 | 10 | 2320 | 2 |

The four non-line seed counts in the certificate are generated independently by binary-box MRV traversal. All nonzero words u are candidates; their cells on A_0 are subcubes. Select an uncovered binary point with minimum number of candidate cells, branch on its unique covering cell, remove intersections and non-rainbow triples. At full coverage the cells and trifference give exactly a skeleton. The traversal has no symmetry omissions and each target skeleton containing 0 is reached exactly once. Isomorphism orbits are constructed by normalizing each possible distinguished word to 0, independently exchanging the other two symbols at each coordinate, and permuting all coordinates. Thus the orbit classification is an exact finite quotient, not a heuristic canonicalization.

Every iterated pointed gluing has a tree of seed vertices: a gluing connects the two seeds whose surviving distinguished words are removed. A port of a seed is used by at most one incident edge. Inductively each surviving word belongs to one seed vertex v with unused port t. Its block at v is t; at any other vertex w it is the port for the first edge on the unique path from w to v. This description is independent of the order of edge gluings. Conversely any such port-labeled tree yields a skeleton by peeling leaves and gluing. The code enumerates every possible multiset of non-line seeds with total deficiency ell and pads it with the required number of line seeds to achieve p. It enumerates all unlabelled tree shapes via the minimum rooted parenthesis code (add a leaf to every vertex of every previous shape; deleting a leaf shows exhaustiveness). It places the non-line seed vertices in every way and tries every injection of their incident edges into distinct ports. Line ports can be assigned arbitrarily since the one-coordinate line has the full symmetric group on its three ports. Exact word-list deduplication after normalization to zero loses no isomorphism class. Every generated list is independently checked by trifference and the exact row Kraft identities.

## 3. Exact cut completion and rejection

For each generated V and each z in {0,1,2}^p, form G_z on the r words, with edge uv exactly when no coordinate of u,v,z displays all three symbols. Use the universal cut-completion theorem: G_z is connected, and z is allowed for the cut X,Y precisely when all edges cross that cut. Thus its bipartition if it exists is unique up to complement. Compute it by bitset BFS, fixing word 0 on the first side. Group all z by that bipartition, including every z in the full allowed third class Z. Discard cuts with a singleton class (primitive impossible), and Z of size <2 or total deficiency >8. For each remaining cut form T from X extended by symbol 0, Y by 1, Z by 2. Check the full exact row Kraft identity and all triples for T; these tests are equivalent to exact zero-or-two covering. By A116 every primitive completion appears in this scan. The stronger [odd-trifference theorem](odd-trifference-rank-agent72.md) independently predicts that all G_z are bipartite, as indeed found in the complete scan.

Only sufficient decomposition criteria are used to reject verified T: all three classes must have size >=2 in every coordinate, and any two-class projection must use all remaining coordinates. For the surviving cores calculate

    M1 = 3*S*2^(m-1) - sum_{unordered u,v} h(u,v)*2^(m-h(u,v)).

The odd-test/line bound gives strict wall if M1>0. If needed, add 6*N6 and then 24*N9, as in the earlier strengthened odd-test certificates, with N6 and N9 the numbers of qualifying 3- and 4-dimensional slices. No correction was needed here: every surviving presentation already had M1>0. Therefore every primitive factor of deficiency <=8 has strict wall. Additivity proves the theorem for all such skeletons; if S<=18, either m<=7 (census) or k<=18-8-2=8.

## 4. Completed local exact certificate

Generate with:

    python3 sims/ternary_core_trees72.py 8 > projected8.txt
    g++ -O3 -std=c++17 sims/ternary_core_cuts72.cpp -o core_cuts
    ./core_cuts 8 < projected8.txt

The generator and scanner use only exact integer operations and Python/C++ standard libraries. For the local run the scanner input was split into the ten (p,r) groups for parallel processing, with identical per-group checks. Counts are of normalized presentations (not counts of global isomorphism classes); 'valid' is after full trifference and Kraft, 'primitive' means passes both necessary non-decomposition tests. 'Minimum' is M1 over surviving distinct presentations, '-' when none.

| p | r | generated inputs | bipartite z | non-singleton cuts | valid | primitive | minimum / denominator |
|---:|---:|---:|---:|---:|---:|---:|---:|
|7|9|6|13122|1476|432|4|48/768|
|7|10|598|1307826|290628|7224|0|-|
|7|11|660|1443420|566460|5936|0|-|
|7|12|883|1931121|1211843|2094|0|-|
|8|10|11|72171|5511|1078|4|54/1536|
|8|11|1800|11809800|1794600|26240|0|-|
|8|12|3984|26139024|7357560|46568|0|-|
|9|11|18|354294|18216|2304|4|60/3072|
|9|12|3782|74441106|7639640|70200|0|-|
|10|12|37|2184813|75295|5990|0|-|

All nonpositive counts were zero; the four primitive presentations in each nonempty group are distinct. The finite test does not assert that every passing core is irreducible, only that every true primitive occurs among the passing candidates. The group counts are sufficient to establish the positive margin independently of any classification of passing cores. A separate analytic tree-completion argument is pursued to remove the finite search for ell=0. Full Lean formalization of this enumeration is not claimed. A stronger, unrestricted primitive classification or wall theorem is still needed.
