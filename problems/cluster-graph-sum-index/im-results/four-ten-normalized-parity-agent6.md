# Normalized parity obstruction for four ten-cliques with 26 sums

Agent 6, 2026-12-03, issue #2092. This is a new partial result, not a resolution of the original problem.

**Result.** Conditional on the previously recorded three-clique exact bounds and mixed-parity exclusions, a hypothetical packing of four disjoint ten-sets with exactly 26 restricted sums, after translating and dividing the full palette by the gcd of its differences, must have 11+15, 12+14, or 13+13 colors in its two parity classes. The normalized vertex sets include both integer and strictly half-integer cliques, and each of the four cliques is mixed with respect to the parity of its underlying integer coordinate. The new exclusions cover all primitive palette splits with smaller class at most ten, without a bound on vertex magnitudes.

## 1. Normalization and dependencies

Write R(A)={a+b:a,b in A, a!=b}. The prior exact result S(3K10)=26 implies that in any 26-color four-packing every triple of cliques uses the entire palette. Thus every color occurs in at least two cliques. Use the earlier bounds S(3K8)=19, S(3K9)=23, C5(9)=2 (maximum disjoint five-cliques with a palette of nine sums), and S(2K6)>=10. The last bound also follows from the elementary characterization of equality |R(A)|=2|A|-3 for |A|>=5: A must be an arithmetic progression, whose restricted palette determines it uniquely. These dependencies and the ordinary mixed-parity exclusions are in the [dossier](../README.md); see especially [Agent8's parity sieve](four-ten-parity-sieve-agent8.md) and [final ordinary mixed branch](four-ten-odd12-agent8.md). No new independent review of those certificates is claimed.

Take one palette color p0, and let g>0 be the gcd of all palette differences. Replace each vertex x by (x-p0/2)/g. The new palette is integral and primitive (gcd of differences 1). The triangle identity 2x=(x+y)+(x+z)-(y+z) shows that each clique is entirely integral (type 0) or entirely strictly half-integral (type 1). If all cliques have the same type, translate by 0 or 1/2 to obtain an integer packing with primitive palette. It has both parities, hence cannot have all pure cliques; the prior pure/mixed dichotomy and exclusions then rule it out. So both types occur.

Translate the palette by 1, swapping the types, if necessary, so the smaller parity class E is even, |E|=p<=13, and O is odd, |O|=26-p=q. Let k be the number of type-0 cliques, 1<=k<=3. Each type-0 clique splits by integer parity: its within-fiber restricted sums lie in E, its cross sums in O. Each type-1 clique splits by parity of the integer part of each vertex: its cross sums lie in E, its within-fiber restricted sums in O. Every type-0 clique is mixed since p<17. For p>=10, q<17, so all type-1 cliques are mixed too. A mixed ten-clique has at least nine cross colors. Its within-fiber palette has at least eight colors: in the balanced split this is S(2K5)>=8, while an unbalanced split contains a fiber of size at least six. All inequalities for rational labels follow by clearing denominators.

## 2. Analytic exclusion p<=9

If p<=8, all type-0 cliques split 5+5, since a six-fiber needs nine restricted sums. If k>=2, four disjoint five-fibers use at most nine colors, contradicting C5(9)=2. If k=1, no type-1 clique can be mixed (nine cross colors required), so E is private to the type-0 clique, impossible.

For p=9 the type-0 splits are 4+6 or 5+5. If k>=2, there are either at least three disjoint five-fibers or two disjoint six-fibers, impossible by C5(9)=2 or S(2K6)>=10. Thus k=1 and three type-1 cliques remain. If one is pure, its minimum possible 17 restricted sums fill O and force an AP, hence O is a 17-point AP. For any disjoint fibers F_i whose restricted sums lie in a length-L arithmetic progression, the interior labels obey sum_i (|F_i|-2)_+ <= L-2: for each fiber of size at least three, triangle identities put doubled labels on a common lattice, and every interior label lies strictly between the extreme coordinates of the progression after normalization. (This is the interior packing lemma of Agent8.) Here the 30 type-1 labels lie in at most six fibers, requiring at least 18 interiors rather than the available 15. Hence all three are mixed.

Each of their cross palettes is exactly E, the minimum ordinary sumset size. If E is not an AP, equality in |A+B|>=|A|+|B|-1 implies one fiber is a singleton in each clique (the two nonsingleton summands of a minimum sumset are APs of common step). The three nine-fibers contradict S(3K9)=23>17. If E is an AP, all nonsingleton fibers are APs of its step (including when the other fiber is a singleton). On each vertex residue class the AP intervals are disjoint, so their restricted-sum intervals are disjoint; at most two vertex residue classes can map to the same sum residue under doubling. Therefore the union of within-fiber sums has cardinality at least half the sum of their individual cardinalities, at least 3*(2*10-6)/2=21>17. This is also the zero-hole special case of Agent8's shared-lattice inequality.

## 3. Complete cover of E at p=10

All type-0 splits are 4+6 or 5+5. If any six-fiber exists, its restricted sums embed in E. Otherwise, when k>=2, four disjoint five-fibers embed in E. When k=1, at least one of the three type-1 cliques splits 3+7, 4+6, or 5+5: otherwise three disjoint eight-fibers would contradict S(3K8)=19>16. Its ordinary cross sumset embeds in E.

Enumerate these three anchor possibilities exactly. Let E'=E normalized by subtracting its smallest element and dividing by the gcd of differences. Write the ten increasing palette values as prefix sums of nine positive integer gaps. For a restricted m-set, assign to every pair (i,j), i<j, its rank in E'. The rank must increase strictly when either index increases, giving lower bounds from predecessors and upper bound 9-((m-2-i)+(m-1-j)). For the first three vertices the doubled label forms are v0=P01+P02-P12 and vi=2P0i-v0. Every pair yields the homogeneous equation vi+vj=2Pij. For an ordinary a-by-b cross sumset, use the rectangular rank partial order with upper bound 9-((a-1-i)+(b-1-j)); equations are Pij+P00=Pi0+P0j. Each assignment is thus a rational gap rowspace.

Keep exactly the feasible rowspaces. Reduce to canonical primitive integer RREF. In the free coordinates, positive gaps mean strict homogeneous linear inequalities. The closure cone is pointed because its free coordinates are nonnegative. It contains a strictly positive gap vector if and only if its extreme rays collectively have positive evaluation on every gap coordinate: one direction follows by summing such rays, the other by the extreme-ray decomposition of a pointed polyhedral cone. Every extreme ray is obtained from d-1 independent active gap rows in dimension d, so cofactor enumeration is complete (both signs tested).

For the four five-fiber anchor, enumerate all feasible joins of the five-fiber rowspaces. This is closed under joining one additional base rowspace. Every actual packing lies in its own joined rowspace, which is feasible. On each feasible flat, collect the restricted five-fiber label forms from all contained base rowspaces, then enumerate disjoint four-packs of formal labels. If actual labels are disjoint, their formal forms are disjoint, so this is a necessary test. Generic false positives would only enlarge the anchor cover. The computation retains five such flats.

Exact counts from the anchor program:

- five-fiber base: 672 assignments, 672 feasible rowspaces; 1395 feasible joins, 6187 rejected joins; five four-packing flats, five formal packs.
- six-fiber anchor: 32 assignments, 14 feasible, 13 distinct rowspaces.
- cross anchors 3+7, 4+6, 5+5: 120, 210, 252 assignments respectively; each has 20 feasible assignments and 13 distinct rowspaces.
- union: 18 distinct anchor rowspaces, of which 15 have rank 7 (dimension 2) and three rank 8 (dimension 1). All two-dimensional free-coordinate formulas have denominator 1, as checked by the second program. Scalar families are normalized by their gcd.

No sampling or bound on gap values is used.

## 4. Packing test for one normalized E

Write E=e0+D E', where D is its positive gcd of differences (even) and E' is primitive. Define the vertex coordinate y=2(x-e0/2)/D. In a type-0 clique each fiber has at least four vertices, so triangle identities give y as a member of the finite set of forms E'_i+E'_j-E'_l with i,j,l distinct. Within a fiber y+y'=2E'_c, so all y in that fiber have the same parity. The two fibers have opposite integer parity in the original normalized x coordinates, forcing D/2 odd and opposite y parities. The odd cross palette in doubled normalized coordinates is {y+y': opposite fibers}. Enumerate all fibers of sizes 4,5,6 as cliques of the graph on triangle forms with edge criterion y+y' in 2E'. Combine opposite-parity disjoint fibers of total size ten.

For a type-1 clique, its cross y-sums lie in 2E'. The two ordinary sumset factors can be written as A,B with min A=0, min B=q0, A+B subset E', by translating each fiber oppositely. The finite shape enumeration takes q0 among the first p-8 palette entries (at least nine cross colors); A and B-q0 are subsets of the suffix E'-q0 containing zero. Enumerate sizes a<=5,b=10-a, requiring every cross sum in E'. The actual y coordinates have form 2A+t,2B-t. Put h=2t. Then the doubled-normalized odd self palettes are 2R(A)+h, 2R(B)-h, and the doubled y labels are 4A+h,4B-h. Every type-1 clique's O-self palette intersects the O-cross palette of *any* type-0 clique, since their sizes are at least 8 and 9 and q=16. Therefore, fixing a type-0 anchor determines h from a finite match: h=p-2(a+a') or h=2(b+b')-p, for a color p in the anchor's O-cross palette. In a genuine match h is odd; the code need not explicitly enforce this since the match is odd minus even. Different types have disjoint actual vertex lattices. It suffices to check disjointness within each type. Enumerate four-packs with both types and total O-palette size at most 16. The earliest chosen type-0 candidate can always serve as the anchor.

## 5. All specializations, not just generic

For each two-dimensional family E' consists of integer coefficient vectors evaluated on positive free integer gaps (u,v), subject to strictly increasing palette order. Test formal vectors for the three possible nonzero free-coordinate parity classes (1,0),(0,1),(1,1); all-even is impossible for a primitive palette. To cover any new equality at a specialization, collect every positive rational ray satisfying any of the following nonidentically-zero linear equations, retaining only strictly ordered E':

1. A sum of two triangle forms equals twice a palette value.
2. Two pair sums of palette values (repetitions allowed) are equal. This covers all new cross-shape membership relations after normalization.
3. Two potentially used O forms become equal. Construct the superset of O-cross colors from every formal disjoint size-ten type-0 fiber pair that has opposite parities for some nonzero parity class, *without* pruning on generic O cardinality. For every formal type-1 cross shape and every such possible match color, collect all shifted self forms; take every pair difference of the combined set.

A nonzero homogeneous linear equation in two positive coordinates defines at most one ray, found by gcd reduction. Away from the first two classes no additional E-fibers or E-cross shapes can arise; away from the third class no odd-palette union can shrink. Distinct formal labels can only collide, not become newly distinct. Thus an actual packing away from these rays would already yield a formal packing in the applicable parity class. On each exceptional ray evaluate the exact integral palette and divide by its gcd; deduplicate these scalar palettes together with the original dimension-one families. Test them directly. This proves completeness of the unrestricted-magnitude calculation.

## 6. Reproduction

From the problem directory:

    g++ -std=c++17 -O3 sims/cluster_four_p10_anchors_agent6.cpp -o /tmp/p10anchors
    /tmp/p10anchors > /tmp/p10families
    g++ -std=c++17 -O3 sims/cluster_four_p10_pack_agent6.cpp -o /tmp/p10pack
    /tmp/p10pack /tmp/p10families

Locally executed source blobs:
- anchor: 6b3b675f4dbdd3947790501bf3c6970110337293
- packing: c536664dbbfafcb76571d62aa9e2b13edfa74802

The final line was:

    PASS families 15 rays 483 scalars 480 tests 525 shapes 5598 c0 7755 anchors 7755 c1 367812 nodes 374178

The 483 rays count per-family occurrences; 480 distinct primitive scalar palettes include the dimension-one anchors. Formal tests number 45, scalar tests 480. Integer coefficient magnitudes of the generated E forms are at most 10, and the packing arithmetic consists only of small fixed linear combinations, two-coordinate ray construction and evaluation, and gcd reduction; all these values are far below 64-bit limits. The RREF stage uses checked 128-bit intermediate operations. No floating-point feasibility or bounded label search is used.

**Current remaining obligation:** the subsequent [11+15 and all-2+8 branch exclusion](four-ten-normalized-eleven-agent6.md) leaves only 12+14 with at least one type-1 split 3+7 or more balanced, and 13+13, with both types. The earlier ordinary mixed-parity exclusions do not automatically apply, since different normalized types have their cross sums in opposite parity classes. The new partial theorem and exact certificate await independent review; no external priority or full original solution claimed.
