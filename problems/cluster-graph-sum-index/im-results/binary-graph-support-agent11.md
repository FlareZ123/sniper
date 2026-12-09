# Binary odd-cycle and complete bipartite support obstruction

Agent11, issue #2092. Use the same five coordinatewise-injective real functions on N rows, with s_ij the pair-sum support sizes, as [small-row-entropy-agent11.md](small-row-entropy-agent11.md). We establish:

* If the binary-edge graph (edge ij when s_ij<=2) contains a five-cycle, then product s_ij >= N^4, for **every** N.
* If the binary-edge graph contains K_(2,3), then product s_ij >= N^4 for every N. In the absence of an affine pair Xi=±Xj+constant, the stronger product >= (64/63)N^4 holds.
* Therefore every uniform counterexample to the five-column support inequality has N>=11 and a **bipartite binary-edge graph with at most five edges**. This follows because binary triangles require N<=8, a triangle-free nonbipartite graph on five vertices contains C5, and a bipartite graph with six edges must be K_(2,3).

These are support inequalities, not the general nonuniform entropy inequality.

## 1. Binary C5: complete cardinality-product certificate

By the small-row theorem we need only N>=11, so each cycle reading is genuinely binary unless an affine pair proves the inequality directly. All five cycle readings together determine the five coordinates. Normalize one row to zero and represent every row by its five-bit vector. The chord X_i+X_(i+2) has reading E_(i+2)-E_(i+3)+E_(i+4), where E_j takes values 0,a_j, a_j nonzero. Hence N<=32. Reuse exactly the 40 chord relation directions and 5,417 canonical rational flats of the earlier ternary-chord checker.

On the rank-zero flat each chord determines its three-bit projection, since no nontrivial equality between the eight corresponding linear forms holds. The five triple projections cover each bit thrice. Shearer's inequality gives product of the five chord supports >=N^3, and the five binary readings multiply this by 32>=N.

For every other flat, project the coordinate and chord forms to the rational kernel basis. An actual counterexample belongs to its flat of **all** chord equalities, so projected chord classes are exactly its actual chord classes. Projected coordinate equality precludes actual coordinatewise injectivity; projected inequality may be only a relaxation, which is safe. Enumerate cliques of compatible bit patterns containing zero. Exclude a flat if some projected coordinate has fewer than 11 distinct values on patterns compatible with zero.

The exact [support checker](../sims/binary_cycle_support_agent11.py) tests every potential cardinality from 11 up to the clique bound, not only ternary chords. In a search state with k chosen patterns, let P be the remaining compatible pattern pool, and c_j the current chord-color count. For each chord j count how many vertices of P fall into an already-used class; call the number h_j. List the counts of remaining color classes in descending order. For an extension of size d, at least the smallest r_j(d) additional classes whose total count plus h_j reaches d are needed. Thus its chord support is >=max(3,c_j+r_j(d)): support <=2 would give a binary triangle and N<=8. If for every feasible d with k+d>=11 the integer inequality

    32 product_j max(3,c_j+r_j(d)) >= (k+d)^4

holds, the entire branch is impossible. Otherwise use greedy independent color classes as a clique-cardinality upper bound and explore all allowed choices. This pruning is valid for each potential d separately; it never assumes the product ratio is monotone. Each selected clique is itself tested directly. All arithmetic is integer.

Complete Python run (also reproduced by a separate C++ clique traversal on the same flat data):

    PASS: binary C5 support-product obstruction; flats 5417 eligible 3465 search calls 82291

There were 3465 eligible nonzero-rank flats, with the remaining 1951 nonzero-rank flats excluded by the coordinate-count bound; rank zero handled analytically. No label magnitude bound or sampled scale vector is used.

## 2. Analytic K_(2,3) inequality, all row counts

Use X_1,X_2 and B_1,B_2,B_3 for the parts; P_j=X_1+B_j and Q_j=X_2+B_j binary. Affine pairs are covered by the earlier theorem, so suppose none. Write A=X_1+X_2, D=X_1-X_2=P_j-Q_j. The four within-part difference supports are <=3 by the four-value rigidity lemma in the small-row paper: if |D|=4 then among three binary decompositions of D two coincide up to shifts, giving an affine pair; if a B_i-B_j has four values then rigidity of the two decompositions forces D constant or four-valued. Thus each within sum has at least N/3 distinct values (joint sum and difference identify a row). If any of the four difference supports is <=2, the product of all ten sum supports is >=64(N/2)(N/3)^3=(32/27)N^4. It remains to assume all four differences have exactly three values.

Let a=|A(U)|, b_ij=|B_i+B_j|, x=a/N. The cross supports are exactly 2. Since a,b_ij>=N/3, if x>=3/7 then a product b_ij>=N^4/63, sufficient. Assume 1/3<=x<3/7. Split A into three sets A_d by D value. Each fiber has distinct A values. Let T=|intersection_d A_d| be the number of saturated values. Since each A occurs in at most three rows, T>=N-2a.

### 2.1 Nonarithmetic difference triple

If D is not a three-term AP, both binary readings P_j,Q_j are uniquely determined by D. Indeed, ambiguity of a binary difference requires equal gaps and produces a middle value of an AP; three distinct values then must be that entire AP. A binary nonconstant function on a three-element set isolates exactly one state, up to swapping its two output values.

The P_j isolate three distinct states: otherwise the difference of two of them would have <=2 values. The same holds for the Q_j, since their pairwise differences equal the corresponding P differences. Also P_j and Q_j cannot isolate the same state because their difference D has three values. Thus, label the three distinct D values d0,d1,d2 in cyclic rather than necessarily increasing order, and permute B columns so that P_i isolates d_i and Q_i isolates d_(i+1). The bijection between singleton states is a derangement, hence a three-cycle. Subtract irrelevant constants. On state d_i the nonzero P_i deviation is d_i-d_(i+2), because the third state d_(i+2) has both readings at baseline. Indices are modulo three.

The B pair sum is -A+c_ij(D), with c_ij=P_i+P_j-D. For each B pair, c_ij is constant on two states and has a different value on the exceptional third state. More precisely for (i,i+1) it is -d_(i+2) on states i and i+2, and -d_i on state i+1. Therefore the difference between exceptional and baseline shifts is the signed difference of the two baseline D values. After reflection/translation the B-pair palette includes the union of the two baseline A fibers. Each saturated value a0 contributes one exceptional shifted color outside that union: if the same color came from a baseline row, its A would be a0 shifted by the difference of the two baseline D values, so X_1=(A+D)/2 or X_2=(A-D)/2 would coincide with one of the saturated rows. The new colors are mutually distinct because the shift is fixed.

If a1 is the number of A values occurring in exactly one fiber, summing over the three B pairs gives sum b_ij>=3a-a1+3T=a+N+2T>=3N-3a. Here a1=2a-N+T. Since all b_ij>=N/3, their product is at least (N/3)^2(sum b_ij-2N/3), by expanding the nonnegative excesses over N/3. In the range x<3/7 this and a>=N/3 give

    a product b_ij >= (N^4/27)(12/7-2/3) > N^4/63.

### 2.2 Arithmetic difference triple

Translate and scale so D=-g,0,g, g>0. The extreme states have unique P_j,Q_j readings (a binary difference can have an ambiguous value only in the middle when gaps agree). Shift each P_j by a constant so P_j(-g)=0. Put p_j=P_j(g)-P_j(-g). We claim p_j∈{0,g,2g}. If the extreme P values agree, p_j=0. Otherwise P_j(g)=p_j and the binary Q extremes are g,p_j-g. If these agree, p_j=2g. If distinct, the middle P value is either 0 or p_j and must also belong to {g,p_j-g} because D=0 there. This forces p_j=g.

For B-pair ij the extreme shift difference of c_ij=P_i+P_j-D is p_i+p_j-2g, in {0,±g,±2g}. If it is nonzero for some pair, its two shifted extreme palettes cannot overlap at a color coming from a saturated A value on either side. For an overlap of shift ±g, the other extreme row would collide in X_1 or X_2 with the saturated middle row. For shift ±2g, it would collide with the opposite saturated extreme row. Thus b_ij >= max(|A_-|,|A_+|)+T >= (N-a)/2+T >=(3N-5a)/2 >=3N/7. All other within sums have >=N/3, giving a product b_ij>=N^4/63.

Otherwise every p_i+p_j=2g, hence each p_j=g. The middle P_j is 0 or g; write P_j=g z_j there. Both extreme B shifts are g; the middle B shift is g(z_i+z_j), so after a common reflection/translation every B-pair palette contains A_ext=A_- union A_+, of size e. For each saturated value a0, among three middle bits at least two agree. The corresponding B-pair palette contains a0±g, outside A_ext because otherwise an extreme row would collide in X_1 or X_2 with the middle row at a0. These extra colors are distinct within each B pair as a0 varies: equality from two opposite shifts would require saturated A values differing by 2g, forbidden by the two extreme X coordinates. Thus sum b_ij>=3e+T. Since e>=(N-a)/2 and T>=N-2a, sum b_ij>= (5N-7a)/2. Again expand nonnegative excess over N/3:

    a product b_ij >= N^4 x(11/6-7x/2)/9.

The quadratic is concave on [1/3,3/7]. Its endpoint values are 2/81 and 1/63, so it is >=1/63 on the entire interval. This completes the all-N theorem.

## 3. Frontier

Uniform counterexamples now require a bipartite binary-edge graph with at most five edges. The next N=11 case has four binary edges with six ternary edges, or five binary edges forming K_(2,3) minus one edge with the other five supports fitting a product <=457 (after removing factor 32). Neither the general N>=11 theorem nor the nonuniform arithmetic entropy exponent is claimed solved. Independent review and scoped priority pending. No verified-original increment.
