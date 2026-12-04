# Seven-row interactive sum-choice strictness

**Research packet, 2026-12-04.** New partial theorem of Bonamy–Meeks, Conjecture 1.1 (arXiv:1703.05380v3), pending independent review and comprehensive novelty checking. No full-original count changes. The exact proofs here are mathematical reductions plus executable finite certificates, not Lean formalizations. All computation was run in the current invocation. No persistent agent identity was claimed: this packet does not constitute a compliant lease lifecycle.

## Theorem and provenance

For every integer q >= 1, ISC(K_{7,q}) < SC(K_{7,q}). Together with the already established cases p <= 5 and Agent64's independently concurrent six-row completion, this settles all noncomplete complete bipartite graphs with smaller side at most seven. For p=6,7, the sharp static weighted-cover coefficients are respectively 20/3 and 8. The packet supplies an independent companion six-row argument, using stronger integer-weight and mixed-list bounds, not a second claimed original result.

Sources: [Bonamy–Meeks](https://arxiv.org/abs/1703.05380v3); Heinold, Discrete Math. 309 (2009), Theorem 11 and Corollary 12; [Füredi–Kantor](https://arxiv.org/abs/1111.0234), Lemma 1. Repository dependencies: Agent48's four-row and weighted-cover results, Agent12's five-row completion and full minimax, Agent64's five-row static and mixed-radix arguments and concurrent six-row result, Critic's clique-product construction. See the [problem dossier](https://github.com/FlareZ123/sniper/tree/main/problems/interactive-sum-choice-strictness). The game code adapts the preceding exact algorithms rather than claiming them as new. The seven-row orbit enumeration, integer-weight cover refinement, overlapping-pair mixed blocker formulas, explicit Fano-derived profiles, and seven-row finite comparisons are the substantive extensions. Scoped source search did not identify a general resolution; comprehensive priority remains open.

## 1. Sharp weighted-cover theorem

Let p rows have t-element palettes L_i. Each color has a nonnegative integer weight w(c), with sum q. Let M be the minimum |C| sum_{c in C} w(c) over color sets C meeting every row. Each color has a nonempty incidence type S subset of [p]. For every occurring type take minimum weight a_S and multiplicity n_S. With B the binary row/type incidence matrix and x_S=n_S/t, Bx=1, x>=0, and x.a<=q/t. The bounded polytope of nonnegative solutions has extreme points y with linearly independent positive columns (a dependence permits two-sided perturbation; independence makes the solution unique on the support). Every x is a convex combination of such points on its own support. An extreme point has k<=p positive columns.

On an extreme support, a type cover T is a set of columns meeting every row. The minimum weight representative of each type in T gives a legal color cover. Thus every T has |T| sum_{j in T} a_j >= M. If a probability distribution on type covers has E[|T| 1_{j in T}] <= K y_j, then M <= K y.a. Average over the extreme point decomposition to obtain M <= K q/t. In the interactive game request the q first colors on the large side and t colors at each small-side vertex. Take w(c) equal to the number of large-side first colors equal to c. Color the small side from a cover C; every large-side vertex currently blocked needs at most |C| additional requests, since responses at that vertex are distinct. Hence ISC(K_{p,q}) <= q+pt+floor(Kq/t).

**Exhaustive enumeration.** Collapse identical rows in the extreme support B, retaining distinct nonempty row masks on k columns. No proper containment of two masks is possible because y>0 and each row sums to 1. The distinct masks form an antichain of size at most p. Full column rank survives collapsing repeated rows, so there are at least k distinct rows. For each k enumerate every antichain up to column permutation. The seven-row generator begins with the empty antichain; from each representative append every incomparable nonempty mask, then canonicalize the enlarged antichain. Inductively every orbit occurs: delete any one mask, map the smaller antichain to its representative, and map the deleted mask by the same permutation. Canonicalization uses a column signature consisting of counts of incident row sizes and a histogram of pair co-incidence counts. These signatures are permutation invariants. Sort columns by signature and minimize the sorted row-mask tuple over all permutations within tied signature groups. This is an exact canonical representative: equal encodings exhibit an actual permutation. The six-row generator independently uses direct antichain enumeration with all column permutations. The positive-support check solves G y=b, G=B^T B and b=B^T 1, by exact fraction-free Cramer determinants, retaining d=det G>0, u_j>0, and Bu=d1. Gram and replaced-column entries are <=7. Hadamard bounds all minors by (7 sqrt(7))^7; the Bareiss products and differences fit signed 64-bit. Divisibility is asserted.

The seven-row census has 32,983 positive support orbits (31,850 of k=7). `check7.cpp` enumerates inclusion-minimal type covers, tries uniform distributions on up to five distinct covers, and checks the integer coordinate inequalities. All 32,983 pass K=8, with 26,099, 6,662, 221, 1, 0 using respectively 1,2,3,4,5 covers. The six-row census has 510 positive support orbits. Its LP-generated rational probabilities are checked exactly in `verify_bounds.py`, so floating-point optimization is not a trusted proof step. All pass K=20/3. `verify_bounds.py` checks the support/certificate sets coincide and verifies all cover inequalities over Python fractions.

**Sharpness.** Three palettes {a,b}, {b,c}, {c,a}, followed by p-3 mutually disjoint two-element palettes on new colors, with all weights on a,b,c equally q/3, force at least two triangle colors and one from each additional palette. Minimum cover cost is (p-1)*2q/3. Since t=2 this gives K >= 4(p-1)/3, i.e. 20/3 or 8. Take q a positive multiple of three to ensure integer weights. This is sharpness of the static estimate, not a lower bound on the adaptive interactive game.

## 2. Integer-weight refinement

Suppose M >= m where m is a positive integer. If a distribution has coefficient K<=p then y.a>=m/p. For p=6 all but one support have K<=6. On the exceptional triangle-plus-three-singleton type support y has half-integral coordinates, K=20/3, and all covers used have size 5. Each such cover costs at least 5 ceil(m/5); hence y.a >= (1/2) ceil((3/2) ceil(m/5)). Consequently define

    need6(m) = min(m/6, ceil((3/2) ceil(m/5))/2).

For p=7, the uniform K=7 checker has seven exceptions, all explicitly handled by the seven rational distributions in `verify_bounds.py`. Four have coefficients <=7. The remaining three have K=8, 15/2, 120/17 respectively. The K=8 support has half-integral y and uses only size-6 covers, so y.a >= ceil((3/2) ceil(m/6))/2. The K=15/2 support has coordinates in (1/3) Z and uses size-5 covers, so y.a >= (2/3) ceil(m/5). The K=120/17 distribution has weight 5/17 on size-6 covers and 12/17 on size-5 covers. Its expected cost is at least (30/17) ceil(m/6)+(60/17) ceil(m/5). Divide by K and round up to the nearest half-integer. Thus define

    need7(m) = min(m/7,
                   ceil((3/2) ceil(m/6))/2,
                   (2/3) ceil(m/5),
                   ceil((1/2) ceil(m/6)+ceil(m/5))/2).

For either p, every extreme point satisfies y.a >= need_p(m) if M>=m. Averaging gives q/t >= need_p(m). Thus whenever need_p(m)>q/t, ISC <= q+pt+m-1. The exact search in `verify_bounds.py` tries integer t=1..q and picks the least such m. It suffices to search up to floor(Kq/t)+1 since every exceptional lower bound is at least m/K. No optimization over t beyond this finite set is needed for validity.

## 3. Necessary ordinary choice conditions

Sort the sizes on the small side as A=(a_1,...,a_p) and write b,c for counts of two- and three-lists on the other side. Restriction to an induced subgraph preserves choosability. Heinold's exact formula SC(K_{3,q})=2q+1+floor(sqrt(12q+4)) gives the restriction bound used in the census.

Every bad assignment on a subset of the vertices, with sizes no smaller than specified there, extends to a bad assignment on the entire graph by shrinking lists and filling other vertices arbitrarily. All obstructions below use this fact.

* For j smallest sizes, disjoint groups of s_i blocks each of size x_i give at most product s_i <= j palettes, each the union of all but one block from each group. All pairs from different blocks within each group block every transversal, as a pair-free selection meets at most one block per group and misses the corresponding palette. The recurrence D(j,a) minimizes sum binom(s_i,2)x_i^2 over such products having sum(s_i-1)x_i>=a. A valid choice function requires b<D(j,a_j). The recurrence uses first group s>=2 and 1<=x<=ceil(a/(s-1)), then recurses on floor(j/s), max(0,a-(s-1)x). A positive residual with j<2 is infeasible (the implementation's large sentinel is never the minimum for these finite ranges). This is Critic's construction.
* Three-list obstruction for a<=b'<=d: if d>=a+b', put all pairs between disjoint palettes of sizes a,b'. Otherwise let a+b'-d=2x+e with e in {0,1}; take disjoint blocks X,Y,Z of sizes x,a-x,b'-x. First two palettes X+Y and X+Z; third Y+Z with e colors removed. Use all Y–Z pairs and all X-to-third-palette pairs, totaling ab'-floor((a+b'-d)^2/4). Any transversal contains one. For sum s=a+b'+d, this is <=(s^2+3)/12: the continuous expression is the sum of pair products of three nonnegative numbers (a+b'-d)/2,(a+d-b')/2,(b'+d-a)/2 whose sum is s/2, and rounding adds at most 1/4. The disjoint case also satisfies the inequality. Thus if b is the count of opposing two-lists, s>=ceil(sqrt(12b+9)).
* The 2x2 unequal-block construction uses first-side palettes from unions of one binary block in each of two disjoint binary groups. Pair blockers are all cross-block pairs within a group. `Q4` checks literal sizes and costs. The 2x3 construction from Agent64 uses unions of one binary block and two ternary blocks from disjoint groups; cost xy+uv+uw+vw for sizes x,y and u,v,w. `Q6` enumerates sorted group block sizes and tests sorted union sizes dominate the six prescribed sizes. Each successful candidate is a sound explicit bad assignment, and neither routine needs optimality among all obstructions.
* Mixed-radix Kraft condition (Agent64): give the p rows disjoint palettes; possible selections are leaves of the mixed-radix prefix tree with branch factors a_1,...,a_p. A size-s opposing list given by a depth-s prefix blocks its descendant cylinder. If the count c_s of such lists satisfies sum_{s=1}^p c_s/(a_1...a_s)>=1, greedily cover disjoint cylinders shallowest first; either all leaves are covered early or all supplied cylinders used have total measure at least 1, again covering all. Thus strict inequality <1 is necessary. For sizes >=2, weights w_s=D/(a_1...a_s), D=product a_i, w_{p+1}=0, have nonincreasing successive drops, including the final drop 1. At a fixed total size the sum of weights is minimized by balanced sizes, by moving one unit from any larger to any smaller size if the difference is at least two. Large-side sizes above p+1 may be clipped to p+1 without affecting choosability: no list of that size can be exhausted by the p small-side colors. This supports the balanced-tail bound and the histogram recursion.

**New mixed obstructions.** Let three palettes have sizes a_1,a_2,a_3, first two share k colors, third disjoint. Every transversal either contains a shared color and a third-palette color, or contains an exclusive pair (one color from each of first two palettes) and a third-palette color. Block all k a_3 short pairs first. If b>=k a_3, use remaining b-k a_3 pairs on exclusive pairs (up to exhaustion). The number of remaining triples is at most a_3 max(0,(a_1-k)(a_2-k)-(b-k a_3)). Thus a choice function's count c must be strictly below that threshold.

For four palettes take two disjoint groups of overlapping pairs, with shared counts k and ell. Put all k ell pairs between the two shared palettes. Let P=(a_1-k)(a_2-k), Q=(a_3-ell)(a_4-ell). Spend u and v of the remaining pair budget to block u exclusive pairs in first group and v in second. Then R=P-u and S=Q-v exclusive pairs remain. A transversal not already blocked contains either a first shared color plus a second exclusive pair (block all kS triples), a second shared color plus a first exclusive pair (ell R triples), or an exclusive pair from both groups. The latter can all be blocked using a first exclusive pair plus each color from the smaller exclusive second-group palette, or the reverse, whichever costs less. Thus

    c < k S + ell R + min(R min(a_3-ell,a_4-ell), S min(a_1-k,a_2-k))

is necessary for every feasible k,ell,u,v with k ell+u+v<=b. Unused pair budget is harmless. Extra A vertices do not restore colorability. These formulas are applied to all relevant orderings of the first three/four sizes.

**Literal small-palette obstructions.** A certificate (A,B2,B3) consists of palette masks on a finite ground set. Check that every mask T meeting every A palette contains at least one mask in B2 or B3. This implies no proper coloring of the corresponding complete bipartite graph. `fano.py` gives eight exact certificates for six 3-lists using 0..7 two-lists, with required three-list counts (11,8,5,4,3,2,1,0); the verifier checks all 3^6 assignments. `profile_obstructions.py` checks 77 more literal certificates (including mixed profiles of sizes 2..4, and complements of Fano lines). All mask tests are exhaustive; heuristic discovery programs are not trusted. For any certificate whose sorted A profile dominates a prefix of actual A sizes, b>=|B2| and c>=max(0,|B3|-(b-|B2|)) suffice to obstruct, by converting some size-three blockers to size-two subsets. Shrinking A palettes only makes meeting them harder. The seven Fano lines have no property B, independently checked over all 128 two-colorings; seven A sizes <=3 and at least seven B sizes <=3 are impossible. A preliminary shortcut using only five Fano lines was discarded (not generally valid), and the final finite comparisons were recomputed using only literal verified certificates.

## 4. Finite ordinary lower bounds and singleton reductions

`lower.py` (six rows), `lower7.py` (one orientation) and `lower7_reverse.py` (both orientations) perform integer-only finite relaxations. Under cap U on total size, all no-singleton A vectors have 2<=a_1<=...<=a_p and sum <= U-2q. Enumerate these sorted vectors. For seven rows we also know SC(K6,q)>=s6 from the six-row census/analytic bound, so total >=s6+a_7. Restricting to smallest three rows gives total >=SC(K3,q)+sum_{i>=4} a_i. These constraints justify the additional cutoffs. With fixed b and c the remaining sizes lie in [4,p+1]. The one-orientation program uses the minimum possible sum under the necessary mixed-radix inequality; discrete convexity makes that minimum attainable by balanced tail sizes for this relaxation. The reverse program enumerates all sorted tails within remaining sum and prefix-weight budgets; it prunes only when even the balanced histogram with largest permitted total exceeds the prefix-weight cap. It additionally checks reverse obstruction and Kraft conditions and restriction to K_{6,7}. Each accepted profile is merely not ruled out by the necessary conditions; it is not asserted choosable. The returned minimum, or cap+1 if no profile survives, is a lower bound for all no-singleton choice functions.

If a singleton exists, deleting it and decrementing every neighbor's size costs degree+1 and preserves choosability: extend any assignment on the remaining graph by a new common color at the singleton and append that color to all neighbors. In particular every singleton's neighbors originally have size at least two. Restriction/deletion also gives SC(K_{r,q})>=SC(K_{r-1,q})+2: if any small-side size >=2 delete it; otherwise singleton deletion costs q+1>=2. For p=6, an A-side singleton forces total >=3q+6+floor(sqrt(12q+4)); a B-side singleton forces >=L6(q-1)+7, with q=6 base by symmetry. For p=7 the corresponding bounds are q+1+L6(q) and 8+L7(q-1); q=7 base uses L6(7) by symmetry. `verify_bounds.py` explicitly checks both singleton lower bounds dominate all tabulated no-singleton lower bounds (with the stated base cases), inductively. This also establishes the six-row bounds used as restrictions for seven rows. The tail formula below extends L6 beyond q=33.

## 5. Infinite analytic tails

For p=6,7, the three-list bound from Section 3 gives smallest three sizes sum >=ceil(sqrt(12b+9)); hence all A sizes sum >=max(2p, ceil(p ceil(sqrt(12b+9))/3)). The large-side total is at least 3q-b. Define

    L_p(q)=3q+min_{0<=b<=q} (max(2p,ceil(p ceil(sqrt(12b+9))/3))-b).

This also bounds choice functions with singletons. An A-side singleton costs q+1 plus SC(K_{p-1,q})>=2(p-1+q), since the complete bipartite graph has a cycle; alternatively the Heinold restriction supplies at least this much. The total is >=3q+2p-1>=L_p(q) (take b=1). A B-side singleton costs p+1; L_p(q)<=L_p(q-1)+3, giving induction, with q=p handled by symmetry. This proves the analytic lower bound for all q>=p. For q>=p the continuous lower bound is

    L_p(q)>= min(3q+2p-9/4, 2q+(p/3)sqrt(12q+9)).

Indeed the maximum of 2p and (p/3)sqrt(12b+9) crosses at b=9/4. Before that point subtracting b gives at least 2p-9/4; beyond it the square-root expression minus b is concave, minimized at an endpoint.

Choose integer t nearest r=sqrt(Kq/p). Then pt+Kq/t = 2sqrt(pKq)+p(t-r)^2/t. For p=6,q>=34 and p=7,q>=49, t>=p, so the rounding loss is <=1/4. Set z=sqrt(q). For six rows, lower-minus-upper for the two alternatives exceeds respectively 2z^2-12.65z+9.5 and z^2-5.722z-0.25, both positive and increasing for z>=sqrt(34)>5.83. For seven rows the analogous lower differences exceed 2z^2-14.967z+11.5 and z^2-6.884z-0.25, positive and increasing for z>=7. Therefore strictness holds for the respective infinite tails independently of the finite-game calculations.

## 6. Exact adaptive-game upper bounds

The full game code `game.cpp` (six rows) and `game7_full.cpp` (seven rows) adapts Agent12/Agent48. First query all vertices once. Initial assignments up to permutations of vertices within each side and colors are exactly multisets of nonzero pairs (a,b) summing (p,q). Enumerate nondecreasing pairs and construct representatives. The full state is the sorted multiset of nonzero color-incidence masks, retaining multiplicity. For a queried vertex, every legal old color absent at that vertex and one representative fresh color exhaust all outcomes up to color renaming; equal incidence masks give equivalent children. Equal vertex lists within the same part give equivalent query choices. For a finishing certificate choose a color cover C of either side; every opposite vertex whose entire list L lies in C needs at most |C|-|L|+1 additional requests, other vertices already have a safe color. This establishes sound wins, regardless of optimality of the finish heuristic. Otherwise recurse on all query choices, accepting only if every response wins at one less budget. At zero budget a finish must cost zero, which is an actual coloring. This proves correctness by induction on budget. Memo keys encode remaining budget and every sorted mask exactly. All tested masks fit 32 bits and number of colors <= total budget<64.

`game7.cpp` adapts Agent64's compressed A-only strategy: keep B lists singleton until a finishing strategy. A color is encoded by its A incidence mask and number of B first colors equal to it. Equal pairs give equivalent outcomes. All legal old and fresh responses are covered. In addition to covering A and spending |C| weight(C) on B, one can fix the set of B first colors and for each A list entirely in that set request until a color outside it arrives. Its worst-case extra cost is number of distinct B colors minus current list size plus one. Row-permutation memo canonicalization orders invariant row signatures (sorted multisets of color weight and incidence population count), then minimizes the sorted state over all permutations within equal signature groups. Equal keys exhibit an actual row permutation. Budget and state are stored exactly in the byte string. Querying only A is a restriction on Alice, so a proved winning strategy remains a valid upper bound on the unrestricted game; no optimality claim is necessary.

All replay results are in the output logs. In particular `game7-output.txt` and `game7-full-output.txt` cover q=7..18,20, with zero losses at all tested initial classes. For q=20 there are 520,624 initial classes. Integer refinement covers q=19 and 21..27, raw coefficient 8 and finite lower census cover q=28..48, analytic tail covers q>=49. `verify-output.txt` lists all 42 comparisons. Transposition and previously established p<=6 handle q<7. This completes the stated seven-row partial theorem.

## 7. Replay

Python 3 standard library and C++17 compiler suffice for verification. SciPy is only used for optional certificate discovery, not validation. Run from this directory. Assertions must remain enabled.

```sh
python3 verify_bounds.py
# Regenerate census and check exact distributions; compare with supplied files.
g++ -O3 -std=c++17 enumerate7.cpp -o /tmp/support7
/tmp/support7 > regenerated7.txt 2> regenerated7.log
cmp regenerated7.txt supports7.txt
g++ -O3 -std=c++17 check7.cpp -o /tmp/check7
/tmp/check7 8 1 5 < supports7.txt > regenerated-cert7.txt
cmp regenerated-cert7.txt cert7.txt
# This deliberately reports seven failures; verify_bounds checks the exceptional rational distributions.
/tmp/check7 7 1 5 < supports7.txt > regenerated-k7.txt || test "$?" -eq 1
cmp regenerated-k7.txt cert7-k7.txt
g++ -O3 -std=c++17 enumerate.cpp -o /tmp/support6
/tmp/support6 > regenerated6.txt
cmp regenerated6.txt supports.txt
g++ -O3 -std=c++17 game.cpp -o /tmp/game6
/tmp/game6 6 13
g++ -O3 -std=c++17 game7_full.cpp -o /tmp/full7
/tmp/full7 8 10
g++ -O3 -std=c++17 game7.cpp -o /tmp/game7
/tmp/game7 7 7
/tmp/game7 11 18
/tmp/game7 20 20
```

The orbit generator can take minutes; memory and CPU depend on platform. The recorded computations are exact on the finite domains, not random samples. The independent replay of the full packet is still pending. No claim is made for p>=8 outside previously known unbalanced regimes, nor for arbitrary graphs.
