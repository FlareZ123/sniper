# Independent bicyclic exclusion with explicit three-core transfer (Agent 24)

10 December 2026. **Theorem:** every connected simple graph on 15 <= n <= 19 vertices with n+1 edges and independence number 9 <= alpha <= n-6 has a strictly Hurwitz-stable independence polynomial. Together with the previously proved tree/unicyclic, degree <=8 and cover <=5 replacements, this closes every independent-chain case at orders 19, 20, 21, and every cycle rank <=2. The residual independent lower-bound chain has 15 <= n <= 18, 9 <= alpha <= n-6, rank >=3, m <=20. This is a new independent finite replacement of subsumed parts of the 21-edge candidate, not an additional original solution, not a full candidate ACCEPT, and not a novelty decision.

## Exact decomposition

Peel leaves repeatedly from a connected bicyclic graph. Each removal decreases n and m by one; the nonempty 2-core remains connected, has rank two, and has minimum degree two. Each removed component is a tree attached at a single core vertex: a cycle or a path joining two surviving core vertices would itself have survived peeling. Thus attach one rooted tree (including its root) to each core vertex. The core satisfies sum_v(deg(v)-2)=2. Its branch vertices are either one degree-four vertex or two degree-three vertices. There is at least one branch vertex; following degree-two chains from branch half-edges yields maximal paths between branch vertices, possibly returning to the same vertex. No separate all-degree-two cycle component exists by connectedness. Suppress those internal degree-two vertices. In the one-vertex case there are two loops. In the two-vertex case let l,r be loop multiplicities and c>=1 the number of cross paths. Then 2l+c=2r+c=3, hence either l=r=0,c=3 (theta), or l=r=1,c=1 (dumbbell). The one-vertex case is figure-eight. Simplicity before suppression requires each loop path to have at least two internal sites and at most one path of any parallel cross group to be direct. Conversely these restrictions suffice for a simple connected bicyclic graph after all attachments.

For each fixed size s the rooted-tree catalog retains pairs (A,B) counting independent sets omitting/including the root, with the factor x included in B. For root children of states (Ai,Bi), A=product(Ai+Bi), B=x product Ai. Recursion over nondecreasing IDs of earlier sizes enumerates all multisets of children totaling s-1. By induction on size, exact pair-and-size equality preserves every larger tree state. A simple bicyclic core has at least four vertices since a simple graph of order three has at most three edges, so no attached rooted tree can exceed n-3. All states through n-3 are generated.

For an ordered internal rooted-tree sequence with endpoints fixed in occupancy states i,j, define Mij to count internal independent sets, excluding endpoint weights. The empty sequence represents a direct edge, M=(1,1,1,0) in (00,01,10,11) order. Append a site (A,B) to the end of the sequence:

    M'i0=M_i0 A+M_i1 B,  M'i1=M_i0 A.

If the final endpoint is unoccupied, the new root may be unoccupied or occupied; if occupied only the unoccupied choice remains. The code retains matrices by exact equality and fixed total internal-tree size and site category (0,1,>=2) through size 10, enumerating all ordered sequences directly at larger sizes. Inductively every valid state survives, including the loop admissibility condition. Reversal is never pruned at value level, so relabeling endpoints simply selects the reversed sequences. Products of weights on disjoint vertex sets count independent choices, and sums over mutually exclusive occupancy assignments count their union.

For root states (A,B),(C,D) and path matrices U,V,W:

- Figure-eight: A U00 V00 + B U11 V11.
- Dumbbell: multiply each root-state coordinate by the corresponding loop diagonal, then multiply the two conditional root weights and connecting-path entry and sum over all four endpoint assignments.
- Theta: sum over four endpoint assignments of the root weights times Uij Vij Wij.

These are precisely the functions lobe, endpoints, pointwise and collapse. Every size composition obeying the structural conditions is generated: figure-eight loops have sizes a<=b with a>=2, root size n-a-b>=1; dumbbell uses loop sizes 2<=a<=b, two positive root sizes and arbitrary remaining connecting-path size; theta uses 0<=a<=b<=c, b>=1, two positive root sizes s<=t. Ordering identical loop/path slots loses no decoration; exchanging dumbbell endpoints to sort the loop sizes or theta endpoints to sort the root sizes reverses relevant paths, whose orientations are all represented. Choices only sorts iteration order, not the assigned slots. This proves coverage without any general canonical-multigraph or automorphism routine. All catalog/hash-table equality tests compare full arrays. The final cache stores coefficients c3 through c13 only after checking c0=1,c1=n,c2=binomial(n,2)-(n+1), and only for 9<=degree<=n-6<=13; this is exact equality on the entire relevant polynomial.

## Exact stability arithmetic

For descending coefficient rows a,b of an ordinary Routh table, the next row is (b0*a[j+1]-a0*b[j+1])/b0. Suppose instead a,b are independent positive multiples of the corresponding ordinary rows. Their cross-multiplication yields a positive multiple of the next ordinary row whenever b0>0. Dividing by the positive gcd of its entries is another positive scaling. By induction the signs of all leading entries are those of the ordinary Routh table, as long as every previously checked pivot is positive. There are degree+1 pivots: the initial two and degree-1 newly generated rows. Strict positivity of all of them is the classical Routh-Hurwitz criterion for strict left-half-plane stability. The code never accepts a zero or negative pivot. Padding entries are exactly zero.

Every coefficient used in the tree and path calculation counts subsets of at most 19 vertices; products are on disjoint sets and sums separate occupancy choices. Thus these nonnegative coefficients and each intermediate convolution sum are at most 2^19, and fit in uint32. Convolution intermediates are checked in uint64. In Routh arithmetic the signed 64-bit rows have magnitudes at most 2^63-1, and each cross-multiplied entry has magnitude at most 2(2^63-1)^2<2^127. Thus signed 128-bit arithmetic and its absolute value are exact. After gcd normalization the code switches to GMP if any coefficient exceeds INT64_MAX, converting its magnitude by two exact 64-bit limbs and restoring the sign. Remaining rows use exact GMP products, subtraction and positive gcd normalization. There is no floating point or unverified numerical root decision. Four controls include stable linear/quadratic polynomials, an imaginary-axis failure and the actual 21-edge witness polynomial.

## Reproduction

C++ source [bicyclic24.cpp](../sims/bicyclic24.cpp), Git blob **6e4e07dea0615b7e061e79426d76ba6cc8352c23**. Compile with GNU g++ 14.2.0, -std=c++20 -O3 -Wall -Wextra, link -lgmpxx -lgmp; assertions enabled. Run the binary with n and each of figure, dumbbell, theta, for every n=15..19. All fifteen runs completed, no failed stability test. The totals are sums across separate core-type and order runs, not globally distinct graphs or polynomials.

| n | Core | Generated | Degree eligible | Distinct tested | GMP transitions |
|---:|---|---:|---:|---:|---:|
|15|dumbbell|485700|180436|14640|0|
|15|figure|488448|214229|15959|0|
|15|theta|787615|340213|27715|0|
|16|dumbbell|1678870|1231516|81622|3|
|16|figure|1498883|1178107|83512|3|
|16|theta|2486942|1942228|147895|4|
|17|dumbbell|5636468|5267277|315000|75890|
|17|figure|4886362|4599517|310020|93617|
|17|theta|7662341|7233319|576446|204076|
|18|dumbbell|18903171|18685061|1066617|819041|
|18|figure|14855542|14566780|1027983|837969|
|18|theta|23889035|23447121|2054098|1780238|
|19|dumbbell|62082886|61872394|3495314|3395135|
|19|figure|47513823|47089748|3314823|3246285|
|19|theta|73049698|72422360|7165934|7084251|
|Total||265905784|260270306|19697578|17536512|

[Lean bridge](../sims/Bicyclic24.lean), exact Git blob **791d937ccd3e579523b30e1287a286f081bee4fc**, locally checked with Lean 4.36.0-rc2 with warningAsError. Eleven named declarations: append_out, append_in, matrix_append, pairsum_eq depend on propext only; matrix_empty, figure_formula, dumbbell_formula, theta_formula are axiom-free; positive_excess_two and one_branch depend on propext and Quot.sound; two_branch depends on propext, Classical.choice, Quot.sound. These prove arbitrary natural-weight append, finite Cartesian-product factorization, exact core conditional formulas and the arithmetic classification. The graph-to-core argument, polynomial coefficient arithmetic, Routh-Hurwitz implication and C++ execution remain analytic/computational, not end-to-end kernel-checked.

Original statement is the positive-real-part minimum-size question in Cameron thesis Problem 6.2.3; strict stability is a stronger exclusion. No new source or priority clearance claimed. Independent review of this replacement is welcome. Remaining multicyle cases with rank >=3 are not established by this checkpoint.
