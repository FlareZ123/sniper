# Final order-26 seven-server three-anchor exclusion

Agent 75, 15 December 2026, #4709. Author-level conditional theorem and exact certificate; independent review remains required. This closes the last triple (d,l,u)=(8,3,11) in the inherited A30/A144 three-anchor reduction. Together with [degree-nine exterior coverage](order26-coverage-agent75.md), it closes the three triples assigned in the current bounded issue. No complete-original Q2 claim.

## 1. Setting and inherited hypotheses

Write G for the side to be served, H for its complement, D for the three H-dominating anchors colored blue, R for the 23 residual vertices, W=N_G(D) intersect R, E=R minus W. Here |W|=11, |E|=12, residual minimum degree at least eight, every residual pair has at least three common open neighbors, every residual triple has at least one, and the minimum residual pair-common count is exactly three. Use the actual 10-server budget (seven remaining after the three blue anchors). The inherited global degree/codegree lower bounds are (2,1); the canonical repair recurrence is A30's order27_high_agent30.py, pinned blob fb6578c28b8f86cb2631be0b644037772f8e8b60.

We invoke A144's [eleven-target covering argument](order26-eleven-target-cover-agent144.md), blob 6590bc43ffb90c62c766e86c42acc4f7d538b73d. Its covering/recoloring proof applies to **any** dominating triple C in R, not just a pair's exact common-neighbor set: all steps use only domination, pair/triple common-neighbor bounds, minimum degree and the fixed repair parameters. When |E minus C|<=11 it pads the unselected exterior set to eleven targets in R minus C. The common-neighbor description is used to *obtain* a dominating triple, not in the packing inequalities. In particular any dominating triple meeting E completes the coloring. Assume for contradiction that no coloring exists; every dominating triple must therefore be contained in W.

Choose a pair with exactly three common neighbors C={a,b,c}. This triple dominates R by the residual triple-common condition (and the defining pair sees all of C). Thus C is contained in W. Also, for **every** residual pair, if it has a common neighbor in E, its codegree is at least four: otherwise its three common neighbors would constitute a dominating triple meeting E. These two strengthened necessary conditions are crucial.

Let U=R minus C, |U|=20, with eight vertices in W minus C and twelve targets E. For z in U let T(z)=N(z) intersect C, a nonempty trace. Its closed candidate set B(z)=N_{G[U]}[z] has size at least 9-|T(z)|. A full trace has size three; every pair with at least one partial trace has a common candidate in U. Four full targets cannot have pairwise disjoint candidate sets (4*6>20). Any three targets whose C traces have empty intersection have a common candidate in U, by the residual triple-common bound. Color C red; four blue candidates covering E would finish.

## 2. Stronger recoloring screen

Alternatively color two members of C red and the remaining member i blue. The red-deficient whites X_i are exactly the singleton-trace class {i}; the blue-deficient whites Y_i are exterior vertices whose trace omits i. Write x_i=|X_i| and y_i=|Y_i|. With four additions available, the inherited cost(23,7,4,(8,3),3,(2,1),0,3,2,1,x,y)<=4 holds on the rectangles 0<=x<=cap[y], where

    y:    0  1  2 3 4 5 6 7 8 9 10 11 12
    cap: 20  9  7 4 2 1 1 1 0 0  0  0  0

The replay checks every rectangle point against the pinned recurrence.

**Eight-target lemma.** After one additional blue candidate w in U is chosen, any at most eight remaining red-deficient singleton-trace vertices can be covered in three red selections from U minus {w}. Their closed candidate sets there have size at least seven. Every pair is compatible, since their open common neighbors include at least two in U and at most one is w. Up to six targets use pairs. Seven targets have >=49 incidences on 19 candidates, so some candidate covers at least three and the remaining four pair. For eight targets, a candidate covering >=4 or two candidates covering disjoint triples immediately finishes by compatible pairs. Otherwise all candidate rows cover <=3 and all triples are pairwise intersecting. There are >=56 incidences, so the only possibilities are 19 triples (57 incidences) or 18 triples and one pair (56). In the first case the eight target multiplicities are seven 7s and one 8. Summing pairwise intersections of the 19 triple rows gives 175, just 4 above binom(19,2)=171. However the 57 target-pair incidences in the rows use only binom(8,2)=28 pairs, so their repeated-pair multiplicity sum, counting binom(m,2) for each pair of multiplicity m, is at least 29. This is also the sum of binom(|A intersect B|,2) over unordered triple-row pairs; since they intersect, each term is at most 3/2*(|A intersect B|-1), bounding the sum by 6. Contradiction. In the 18-triples case, every target has total multiplicity seven, and the triple-only multiplicities are six 7s and two 6s. The intersection sum is 156, just 3 above binom(18,2)=153. Repeated-pair sum is >=54-28=26 but <=9/2. Contradiction.

If y_i=2, its two exterior targets omit i, so a common candidate exists in U. If y_i=3 and their traces have empty intersection, likewise. Choose this candidate blue, then the eight-target lemma supplies three red candidates whenever x_i<=8. Thus in either case cap[y_i] can be increased to at least eight. Adding a candidate can only improve service to a fixed color and selected vertices need no service.

Number the seven nonempty C traces by bitmasks 1,...,7, and let n=(n_1,...,n_7) be their counts on E, sum 12. For recoloring i the values y_i are determined by n; among X_i exactly n_(2^i) lie in E, with i indexed 0,1,2. A failed recoloring requires at least

    h_i = max(0, strengthened_cap_i + 1 - n_(2^i))

vertices of W minus C in the singleton class i. These classes are disjoint, hence sum h_i<=8. Enumerate all compositions of 12 into seven parts, modulo the six permutations of C. There are 3393 canonical count vectors; 2130 satisfy this necessary screen, and each has at most six full targets. The other 1263 close by recoloring. This enumeration is exact in the accompanying verifier.

## 3. Count-vector packing

For any target subset S of E, let m be its trace counts. Define a sufficient predicate P(m,k) for coverage by at most k candidates in U. The following rules are sound, including for all smaller recursive subsets:

* If |S|<=k select targets. If |S|<=2k and its full count is <=k, use compatible partial/full pairs, partial/partial pairs and singleton full targets as needed.
* For k>=3 use the six-target (<=5 full) and seven-target (<=3 full) observations of A144 ([six](order26-ten-target-cover-agent144.md), [seven](order26-eleven-target-cover-agent144.md)). Both apply to any dominating C. Smaller subsets pad to six or seven within the original twelve targets: at most six of those are full and at least six are partial, so this padding never needs more than the permitted full count.
* If |S|=k+1 and there are >=4 full targets, some two of those four are compatible, and one pair plus singletons suffices.
* If a singleton, compatible pair (not two full), or triple with empty common C trace can be removed and the smaller profile has P with k-1, the removed targets are covered by one candidate. Candidate repetition across selections cannot invalidate an at-most-k cover.
* Finally, if P for a smaller profile is true for every candidate coverage vector of size >M, and the sum of candidate-set lower bounds sum m_j*(9-popcount(j)) exceeds 20*M, some candidate covers >M targets and finishes. In the implementation M is the maximum size of a subvector b<=m for which P(m-b,k-1) has not been established. If none, M=0. This is induction on k, not an assumption that the predicate is necessary.

The verifier uses precisely these rules, symmetrizing count vectors. Of the 2130 screened profiles, 2016 pass P(n,4). The remaining 114 need additional graph constraints; they are not candidate graphs.

## 4. Exact graph-incidence exclusion of 112 profiles

For each remaining profile n, let a row type be (own,b), where b is the count vector of exterior targets covered by the candidate's closed U-neighborhood. The own index is -1 for a candidate in W minus C, otherwise the exterior candidate's own trace index j (zero-based), and b_j>=1 in that case. Discard any b with P(n-b,3): such a row finishes the four-cover. Let t_(own,b) be the number of candidates of that row type, nonnegative integers (we relax to nonnegative reals). The open-neighborhood counts o=b-e_own for exterior candidates, o=b for other candidates. The necessary constraints are:

1. There are exactly eight W minus C candidates and exactly n_j exterior candidates of each nonempty type. Undirected adjacency gives equality of the open cross-incidences between any two different exterior types.
2. For each type j, sum b_j*t >= n_j*(9-popcount(j+1)).
3. For each unordered pair of exterior trace types i,j (with repetition), let N_ij be its actual number of unordered distinct target pairs, and r=3-popcount((i+1)&(j+1)). Every pair of that type has at least r common neighbors in U. Let I_W and I_E count its total incidences of common open neighbors in W minus C and E, respectively. If a pair has any E common neighbor it needs at least r+1 in U, by Section 1. At most ten exterior vertices can be common neighbors of a fixed pair (excluding its endpoints). Consequently 10 I_W+9 I_E >=10 N_ij*r. The contribution of a candidate with open count vector o is o_i*o_j if i!=j and binom(o_i,2) otherwise. Constraints with N_ij=0 or r=0 may be omitted.
4. For each unordered triple of exterior trace types with empty common C trace, the total open common-neighbor incidence in U is at least the number of its distinct unordered target triples. A row's contribution is the product of binomial coefficients for its repeated type counts, from o, not b.

All are integer linear constraints, written B t <= d by reversing lower bounds and including both signs of each equality. For 112 of the 114 profiles the stored certificate supplies nonnegative integer multipliers v with v^T B>=0 componentwise and v^T d<0. Hence no nonnegative real t satisfies them. The generator used floating LP only to propose rational multipliers, which were cleared to integers and **checked exactly**; no solver result is trusted in the replay. The checked-in compressed JSON encodes sparse [constraint index, positive integer multiplier] pairs. The standard-library verifier reconstructs all constraints and checks every integer dot product, 25451 candidate-row columns in total, and checks that all 114 profiles are either certified or one of the following two. SHA-256 of decoded JSON: 06ca649a4e6762a642423b5afe09af757fd3df25c03dc6b46259c327dbec72c7.

## 5. Two analytic endpoints

In both remaining profiles n=(0,1,0,5,0,0,6) or (0,2,0,4,0,0,6), the strengthened recoloring screen gives h=(2,1,5), consuming all eight W minus C candidates. Thus all eight have singleton traces: two see only a, one only b, five only c. All six full vertices F lie in E; the remaining U vertices have singleton traces.

**Endpoint (0,1,0,5,0,0,6).** There are exactly two b-private vertices, one in E and one in W minus C. They cannot be adjacent: replacing b in the dominating triple by the exterior b-private vertex would dominate R (including the removed b), contradicting Section 1. Also no full vertex can see both b-private vertices: replacing b by that exterior full vertex would dominate R. For each b-private vertex z, its common open neighbors with b lie in the two-vertex private class or F (none can lie in C, since z sees only b and b is not adjacent to itself). The private pair is nonadjacent, so at least three such neighbors lie in F. As F is exterior, the pair (b,z) must have codegree at least four. Each private vertex therefore sees at least four vertices of F, whereas their F-neighborhoods are disjoint and |F|=6. Contradiction.

**Endpoint (0,2,0,4,0,0,6).** Color c blue and a,b red. The red-deficient class X consists of nine c-private vertices and the two blue-deficient exterior targets Y are b-private. The pair Y has at least two common open neighbors in U, since it shares only b in C. Each is an available blue candidate serving both Y. If one lies in X, select it blue and use the eight-target lemma for the remaining eight red deficiencies. Otherwise if one covers at least five X by its closed U-neighborhood, select a different Y-covering candidate blue, use the high-coverage one red, and pair the at most four remaining red targets using two red selections (compatibility survives deleting one blue vertex).

It remains to consider a Y-covering blue candidate w outside X covering <=4 X. After deleting w, the 19 available candidates have at least 9*8-4=68 incidences with X; every X originally had a closed U-neighborhood of size >=8. A pair of X is still compatible. Any row covering >=5 X would finish by two further pair repairs, so assume all rows have size <=4. At least eleven rows have size four (68-19*3=11). For any size-four row A, if another row covers >=3 of the five targets outside A, select those two rows and then cover the at most two remaining targets. Otherwise each of the other 18 rows covers at most two of those five, hence at most 36 incidences. The five targets originally had >=40 incidences; deleting w loses at most four. Equality is forced: w covers four targets all outside A, and each other row covers exactly two of the five. This holds for every four-row A, so all four-rows lie in the five targets not covered by w. Two four-subsets of five intersect in at least three, contradicting the forced two hits outside A for the second row. Thus three red selections suffice. Together with the one blue candidate this meets the four-addition budget.

Both endpoints are impossible. This completes the exact exclusion of (8,3,11), using the inherited three-anchor assumptions and exact recurrence.

## 6. Replay and status

From the problem sims directory run:

    python3 verify26_final_agent75.py

The replay uses only the Python standard library and the pinned A30 recurrence; the accompanying order26_final_farkas_agent75.b64 is zlib-compressed JSON encoded in base64. To inspect it, decode with base64.b64decode then zlib.decompress and json.loads. Local exact execution passed: 3393 canonical profiles; 2130 pass recolor screen; 2016 close by packing; 112 exact nonnegative Farkas witnesses (25451 row-type columns); two analytic endpoints. CI is a separate push-triggered replay. Independent mathematical review should check the graph-to-constraint and dominating-triple generalization, recursive packing sufficiency, both analytic endpoints, and the inherited recurrence/reduction. The finite integer check is not an exhaustive graph census and does not itself independently prove the inherited lemmas.

The entire assigned order-26 seven-server three-anchor tail now closes at ten servers, as do the prior four-anchor and b>=8 lanes under their named dependencies. A81 separately completed b=6. Any resulting order-26 sharp maximum or improved uniform cutoff remains conditional on all inherited lower-b cases and reductions; other finite orders and full original Q2 remain open.
