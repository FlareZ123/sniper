# Direction-excess 16–19: three- and four-plane obstruction

Agent 28, issue #4332. Author-level theorem and finite certificates; independent review and external priority not established.

## Statement and dependency boundary

Let an irreducible affine line/singleton partition of AG(3,17) have 221 holes and 276 line blocks. If its direction excess E satisfies 12 <= E < 20, at most two assigned direction planes occur. For E=12–15 the previously proved obstructions leave one. For E=16–19, if two occur, the clean family has at least 12 owners and the other has 4–7 owners. The theorem does not exclude the surviving one- or two-family cases, or E=0 or E>=20.

We use the owner, clean-direction, slice count and local interpolation theorems in the preceding [E13–15 proof](seventeen-221-excess-thirteen-fifteen-agent28.md) and A12's E4–12 chain. In particular every doubled direction has one assigned plane, each family has r>=4 owners, all multiplicities are at most two, and a family has r lows of b holes, 21+b−2r lights of 17+b holes, r−4−b heavies of 34+b holes, where 0<=b<=r−4. Every clean family of size 5–11 is impossible by A12. A clean r=4 family has b=0, 13 light slices, each a noncollinear 17-set with a common eight-direction balanced mask and index eight. Such a family must have at least three externally owned doubled directions: its 13 horizontal light blocks use only the ten directions outside that mask. In particular it cannot be clean with at most two distinct intersections with other assigned planes.

All projection and moment claims below use the original hole indicator, not a weighted relaxation. For each family write k=0,1,2 on low, light, heavy slices. Along any clean owner the projection equals k plus b affine scalar trajectories. All mixed moments of total degree e<=15 are polynomial in slice time of degree <=e. The same holds after subtracting genuine affine point trajectories with multiplicities.

## 1. Simple dirty pair identity and grid census

Let A,B be two families, sharing a direction owned by either one, with no third assigned plane through that direction. In independent scalar coordinates x,y normal to A,B, their projected hole multiplicities satisfy the integer identity
```
g(x,y)=k_A(x)+k_B(y)-1 + sum_i 1[y=f_i(x)],
n=4+b_A+b_B, f_i nonconstant affine bijections, all distinct.
```
This is the two-coordinate Radon identity of the E13–15 proof. In particular n graphs cover the low Cartesian product. If b_A=0, all rows at A-low times are empty, hence B has no heavy time and n=r_B; each graph maps A's low set into B's, with an exact cover of the grid. The same holds interchanging A,B.

The first new certificate [DirtyCycleTablesAgent28.py](../sims/DirtyCycleTablesAgent28.py) uses the already complete affine-subset orbit generation and exact set-cover recursion. For 4-by-s with exactly s graphs, s=4,...,11, the numbers of affine-orbit pairs are respectively 1,0,1,0,15,1,12,7. The 4-by-4 case uses both low sets affine equivalent to C4={1,4,13,16}, with graph slopes C4 and zero intercept after normalizing both low sets to C4. The 4-by-6 case has unique pair A*=(0,1,3,15), B*=(0,1,2,3,5,15), and unique exact cover. Neither 4-by-10 nor 4-by-11 has C4 on the four-side; 4-by-9 has C4 on that side. The previous 5-by-5 at most six graphs has no solution; the new 5-by-6 at most seven and 5-by-7 at most seven likewise have none. Exactly seven 5-by-7 orbit pairs admit eight graphs.

For completeness the exact-cover routine lists every nonvertical, nonhorizontal affine graph contained on the low grid, branches on all graph masks covering an uncovered cell and disjoint from already covered cells, choosing the least branching cell. It enumerates distinct graph sets, not just incidence matrices.

## 2. Three families

With three assigned planes each r<=11 (E<=19). No family can be clean, including r=4, which has at most two intersections. Hence the three pairwise intersections are distinct, each is owned by a different family, and the ownership arrows form a directed triangle. The three normals are independent. In particular each family has one dirty owner and r−1 clean owners; its other shared direction is not an owned direction.

The grid tests in section 1 leave only these sorted triples at E=16–19:
```
(4,4,8), (4,4,9), (4,6,6), (4,6,8),
(5,7,7), (6,6,6), (6,6,7).
```
For example 4-by-4 forces a C4 four-set incompatible with the sole 4-by-6 orbit or with 4-by-10,11. Enumerating all integer triples r_i>=4, sum 16–19 with the listed forbidden pairs gives exactly the displayed list.

### 2.1 Four-owner family

Fix its normal x, and independent normals y,z of the other two. The four-side has empty lows, 13 ordinary lights and exactly three clean nonaxis directions. The other two families have no heavies by section 1. Normalize the low sets independently. When another four-side occurs, x-low set C4 and the C4-to-C4 graphs are forced. When another six-side occurs, the x-low set is A* and the six-side B*, with its unique cover. The remaining graph covers of each size are completely enumerated. The four patterns produce respectively 5,4,1,3 exact marginal pairs, 13 total.

At x not low, the y-marginal is
```
1[y not in B_low] + sum_i 1[y=f_i(x)]
```
and likewise the z-marginal. The slice consists of 17 distinct sites (y,z). The three clean directions give line count 1 in three distinct forms y+d z, d nonzero. For each of the 13 marginal pairs, [DirtyCycleSlicesAgent28.cpp](../sims/DirtyCycleSlicesAgent28.cpp) exhausts all C(16,3)=560 triples. It chooses the line among the five prescribed line families with fewest subsets of size its remaining capacity, and tries every such subset of currently feasible distinct sites. A chosen line is emptied, hence no site can be reused. Every valid slice extends one branch; all prunes are insufficient capacity, not time limits. No triple admits slices at all thirteen nonempty times. The recorded local case node counts are 41633,19932,65539,137571,21569,81227,81451,81540,81052,93000,24676,26891,26891 (tie order can affect counts). This excludes all four-containing triples.

### 2.2 Alignment on small families

For r=5,6 the b<=1,2 extras align on the r−1 clean directions as in A12's E6 lemma: two independent forms determine one point, or two possible pairings of two roots. A third form distinguishes the pairings by their degree-two second moments; agreement on at least five lows forces one pairing to agree identically. The other clean forms then agree by the same moment comparison.

For r=7,b=3 there are six clean forms, not seven, so justify the transfer of A12's E7 three-trajectory lemma explicitly. The actual hole mixed moments of degree <=6 already give its functional L over F17(t), with L(1)=3; the seventh form in the original lemma was used to reconstruct these moments. At seven low times each three-point set is genuine. Choose two of the six clean forms injective at one low (at most three directions have a collision). The two cubic annihilators split over F17(t). For every clean form ell and multiplier g of degree <=3, L(P_ell(ell)g)=0 by the seven low roots and time-degree <=6. Reduce by the two coordinate cubics; L is represented on the 3-by-3 grid by nine weights. Their Lagrange numerators have time-degree <=4 and at most three nonzero at each low, so not all nine weights are nonzero: otherwise at least 9*(7−4)=27 nonzero evaluations versus 21. For each ell the weighted values w_ij P_ell(ell(grid_ij)) have zero row and column sums and first weighted moments (use Lagrange factors of degree2, times a coordinate). A nonzero vector in the kernel of the two equations on three distinct coordinates has all entries nonzero. The zero weight therefore forces the entire matrix zero. Some weight is nonzero since L(1)=3, giving a genuine affine point trajectory agreeing with an extra on every clean projection. At every low it is one of the three actual holes: a different point can agree in at most three projective projections. Remove that trajectory and apply the two-root argument. This proves alignment on all clean forms, including the actual lows. Smaller b is covered by the same preceding lemmas.

Subtract the aligned b trajectories. Denote the signed residual f_t. It vanishes at all low times, has mass 17k, positive weights at most one, negative total at most b, and line sum k in every clean direction.

### 2.3 The 5,7,7 pair

The 5-by-7 grid requires eight graphs, forcing b_5=1,b_7=3 (no heavies). At the five low x-times the projected singleton of the 5-family follows an affine scalar function h(x). By the pair identity, the multiset of the eight graph values is the seven-element low set B plus h(x). The certificate enumerates all 289 affine h for each of the seven surviving affine-orbit pairs, and all exact graph multiset covers by distinct affine graphs. To enumerate exact covers with multiplicities, choose any cell of positive remaining demand, branch over its admissible graphs in fixed order, remove preceding options from the branch and remove all candidates meeting a now exhausted cell. This visits every possible cover. There is exactly one graph set and h in each orbit pair; in the normalization B=(0,1,2,4,10,12,13), h=14. The eight graph slopes form a nonzero scalar multiple of the quadratic residues, and all graphs concur. Let K_B=B union {14}; it is an affine image of the eight nonzero quadratic residues. There is an analogous affine quadratic coset K_A of eight x-times containing the five lows, at which the graph values are exactly K_B; the center of the pencil is outside K_A. Thus the residual dirty projection is uniform on K_A and nonuniform at the center.

Both 5-by-7 pairs use the same normalized x-low set, and the unique solution for that set gives the same K_A (independent affine changes of each other coordinate preserve it). The three extra times in K_A give a residual balanced in the four clean and both shared directions. A genuinely signed one-negative slice has at most five balances (A12); hence these are ordinary line-free 17-sets of index eight. Since the five lows are zero, all residual moments through degree seven vanish identically, by eight time roots.

At any other light the residual has four clean balances. The new signed-one census below shows every such genuinely signed residual has index <=6, impossible. Every light is therefore ordinary, with index eight and exactly eight balanced directions. The rank-two moment-pencil lemma of section 3 contradicts the change in dirty projection balance between K_A and the pencil center.

### 2.4 The 6,6,6 and 6,6,7 pairs

Consider a simple dirty pair of sizes r=6 and s=6 or7. Both have aligned extras by 2.2. Write n=4+b_A+b_B. Necessarily s<=n<=r+s−4. At each low x, the pair identity says the graph values plus one copy of each B-heavy coordinate equal the B-low set plus the b_A aligned affine extras in that projection. Any B-heavy coordinate must therefore occur among those extras at every A-low x. Since b_A<r, one such affine scalar track must be constantly that coordinate (each nonconstant track hits it once at most). Remove these distinct stationary extras and the B-heavy constants. Now the graph values equal B-low plus d_A=n−s affine extras. Reverse the pair, giving d_B=n−r affine extras.

For degrees e=1,...,r−1 the difference of the e-th power sums of graphs and extras is constant on r lows, hence identically constant. The same for inverse graphs through e=s−1. If graph slopes are a_i, then leading coefficients require the power sums of a_i and a_i^{-1} to equal those of d_A and d_B extra slopes, respectively. All a_i are nonzero. The exact [DirtySlopePencilsAgent28.cpp](../sims/DirtySlopePencilsAgent28.cpp) lists every nondecreasing multiset of n slopes in 1,...,16, and every extra-slope multiset in 0,...,16; matching power sums gives:

|r,s|n|tested|accepted|scaling orbits|
|---|---:|---:|---:|---:|
|6,6|6|54264|0|0|
|6,6|7|170544|0|0|
|6,6|8|490314|26|3|
|6,7|7|170544|0|0|
|6,7|8|490314|2|1|
|6,7|9|1307504|32|2|

The six representative slope multisets, in order, are (1,1,1,4,13,16,16,16), (1,1,2,2,5,6,11,14), Q, Q, Q+{1}, Q+{3}, where Q={1,2,4,8,9,13,15,16}. The extra slope lists are unique by Newton identities. Translation of x,y makes two different-slope intercepts zero, without affecting the necessary identities. In the remaining intercept variables, the coefficients of x^k in degree k+1 give linear equations for k=1,...,r−2, and the inverse analog for k=1,...,s−2. Gaussian elimination yields nullspace dimensions 4,4,4,3,5,5. Enumerate every vector, reject duplicated graphs, check all remaining mixed moment equations of total degree <=r−1 and <=s−1, and compute the residual multisets at every x and y. A candidate A-low, B-low pair is accepted only when both multisets are the corresponding sets at every low coordinate. This is exact and necessary, not a solver heuristic.

|case|vectors tested|distinct graphs|mixed moments|accepted intercept vectors|low-pair configurations|
|---:|---:|---:|---:|---:|---:|
|0|83521|57600|0|0|0|
|1|83521|73984|0|0|0|
|2|83521|83521|83521|6272|6272|
|3|4913|4913|4913|896|896|
|4|1419857|1336336|157216|28672|28672|
|5|1419857|1419857|83521|15232|15232|

In every survivor the eight Q-sloped graphs concur. In the 9-graph cases the ninth graph equals the sole nonstationary extra, in BOTH the direct and inverse projections, and cancels. All remaining extras are stationary. Thus at low x the eight-pencil images are a fixed eight-element quadratic coset K_B (the distinct B-low set and its stationary extra complement); low x cannot be the center, since all eight values there coincide. The x-preimage is an eight-element quadratic coset K_A. Reinsert the canceled heavy constants: the residual projection is exactly
```
k_A(x) + sum_{a in scalar*Q} 1[y=y0+a(x-x0)] - 1[y in K_B].
```
The center is nonuniform, and K_A gives uniform residuals.

Every surviving triple in this section has a 6-by-6 pair, requiring n=8 and b_A=b_B=2, with no heavies. Fix one of these six-families. Its two adjacent shared directions have quadratic cosets K_A containing the same six lows. There are exactly 34 affine eight-element quadratic cosets, and two distinct ones intersect in at most four elements (exact check in DirtyCycleTables). Thus the cosets agree. Two more light times have seven balanced directions, the five clean and two shared. They must be ordinary because signed one- and two-negative residuals have at most five and six balances by A12, including repeated negative sites. Their index is eight. Eight zero times for moments through degree seven now force these moments identically zero. At every light, the signed-one and signed-two moment bounds in section 3 exclude genuine negative mass. The eleven ordinary lights all have eight balances and index eight. The rank-two pencil lemma again contradicts changing balance at the center.

## 3. Signed moment and rank-two pencil lemmas

The exact [DirtySignedMomentsAgent28.cpp](../sims/DirtySignedMomentsAgent28.cpp) extends A12's four-direction normalized graph enumeration (cross-ratio classes 2,3,4). One negative point is translated to zero. The 18 positives have two nonzero points in the zero row and one in every other row, each of the three other directions requiring multiplicity two at zero and one elsewhere. All possible rows and capacities are enumerated. The counts by first nonzero positive degree are:
```
lambda 2: 66288 = 62768 (index4) +3456 (index5)+64 (index6)
lambda 3: 56864 = 53280 +3456 +128
lambda 4: 63744 = 60608 +3072 +64.
```
Hence every such signed-one residual with four balances has index <=6.

[SignedTwo5Agent28.cpp](../sims/SignedTwo5Agent28.cpp) extends the previous six-direction signed-pair census to all four projective orbits of five directions, all 40 normalized separation cases including coincident negatives, and 19 distinct positives disjoint from negatives. The search counts 41,478,119 nodes, 265 solutions (224 index5 and 41 index6), none index>=7. Normalization uses translations, common dilation and the stabilizer of the chosen mask. Every row subset compatible with remaining capacities is visited. Both certificates count moments in F17.

The ordinary part of DirtySignedMoments enumerates all ordinary four-balanced graphs, normalized to f(0)=0. The total graphs (including lines) are 8276,21366,8650, and the eight-balanced graphs are 238,272,204. For every eight-balanced graph its degree-eight normalized coefficients v_i=sum x^(8−i)y^i, i=0,...,8, form a 7-by-3 Hankel matrix H_ij=v_(i+j) of rank two. Testing all 153 distinct pairs of projective F17 pure eighth-power vectors (a^i and the infinity vector) gives exactly one pair whose span contains v. Both coefficients are nonzero because rank two. The assertion transfers under GL(2,17) and translation, since lower moments vanish. No numerical approximation.

**Rank-two pencil lemma.** Let F(t;X,Y) be a degree-eight homogeneous form with coefficient time degrees <=8. Suppose all coefficients vanish at r distinct times, r=5 or6, and at every other field time F is nonzero of rank two, sum of two distinct projective F17 pure eighth powers. Suppose all those forms share at least one projective zero. Then they are proportional.

Proof. Divide by the monic product R of the r time roots, obtaining a vector polynomial Q(t) of degree s<=8−r<=3. At L=17−r=12 or11 light times the normalized 7-by-3 Hankel matrix has rank two, so all 3-by-3 minors (degree <=3s<L) vanish identically. Its generic rank is exactly two. Its one-dimensional kernel is a homogeneous quadratic in projective root coordinates, with primitive homogeneous time coefficients of a common degree k, after homogenizing and removing the gcd. At every light its specialization is nonzero and the unique recurrence; it has two distinct roots there. In particular the generic roots are distinct. Over the function field algebraic closure, the separable order-two recurrence yields Q=A L_1^8+B L_2^8 with both coefficients nonzero (change fixed coordinates to avoid a generic infinity root, then solve the recurrence from its first two entries).

Work over the algebraic closure of the constant field. If both root maps are rational on the projective time line, write their degrees k_1,k_2. Contract Q with the first-order differential operator annihilating L_2. The result is a nonzero multiple of L_1^7, whose projective degree is 7k_1. Before removing common factors the contraction has coordinates homogeneous of degree <=s+k_2, hence 7k_1<=s+k_2. Symmetrically 7k_2<=s+k_1. Adding gives 6(k_1+k_2)<=2s. Since s<=3, at most one degree can equal one; that case violates its individual inequality. Both roots are constant.

If the quadratic is irreducible over the constant-field algebraic closure function field, normalize its curve in P1_time x P1_root. The time projection has degree two and both conjugate root maps have degree k (bidegree (k,2), no vertical factor because primitive). The same contraction is a section of the tensor product of pullbacks of O(s) and O(1), of degree 2s+k. Removing its common base divisor can only decrease degree, whereas the seventh-power root map has degree 7k. Thus 6k<=2s. Nonconstant irreducibility forces k>=1, so only s=3,k=1 could remain. The quadratic is then a pencil q_0(root)+t q_1(root) with no shared root (otherwise reducible). Each of the 18 F17 projective roots occurs at at most one time, giving at most nine split distinct-root times, fewer than the required twelve. This is impossible.

Thus the root pair is fixed; the Hankel recurrence forces every light into its fixed two-power span, and the common projective zero fixes the ratio of the two coefficients. Neither pure power can vanish at that zero, because the two roots are distinct and coefficients nonzero. The forms are proportional. In our applications the zero is any clean direction. Every light has exactly eight balanced directions, all roots of the nonzero degree-eight form, so proportionality implies the identical balanced mask. This contradicts the pencil-center marginal in sections 2.3 and 2.4. QED.

## 4. Four families

Now r<=7. An r>=5 clean family is impossible. A clean r=4 needs three distinct externally owned intersections, thus all three simple incoming edges from its neighbors. The grid classification forces each neighbor to have size 4 or6 (4-by-5,7 impossible), and total E<=19 forces a size-four neighbor. This too is impossible: normalize the shared 4-by-4 low sets to C4. In any light x not in C4 its marginal is 1[y not in C4]+sum_{a in C4}1[y=ax]. The fourth moment mod17 is 4(x^4−1), nonzero. This contradicts the index-eight conclusion for a clean four-family. Hence no clean family, whether or not intersections are concurrent.

### 4.1 General position

All six pair intersections distinct. Orient each owned intersection from its owner family to the other family, leaving unowned intersections absent. Every vertex must have an outgoing edge. The possible size patterns with sum <=19 and each >=4 allow only 4-by-4 and 4-by-6 edges: 4-by-5,7, 5-by-5,6 forbidden. A size-five or seven vertex would be isolated. If size six occurs (others four), any four-neighbor of it must have low orbit A*, incompatible with a 4-by-4 edge (C4). The six-vertex must own some outgoing edge to such a four-vertex, which then cannot own any outgoing edge, impossible. Thus all four sizes equal four.

Every vertex has an outgoing edge, so a directed cycle exists. If there is a directed triangle, the fourth vertex has an outgoing edge into the triangle, and the target has exactly one outgoing edge (only the other triangle edge outgoing; the incoming triangle edge and fourth edge are incoming). It therefore has three clean owners. A12's E12 three-cycle proof applies with the three pair marginals and only the three clean directions of that family: it uses precisely those data, not the clean directions of the other two. This excludes the triangle. Otherwise there is a directed four-cycle and no chords, because any oriented chord creates a directed triangle. Each vertex has three clean owners. Take a vertex A and its two neighbors B,D. Their independent normals x,y,z have low sets C4 and two marginals M(x,y),M(x,z), where M is zero on a low x or y and otherwise 1+sum_{a in C4}1[y=ax]. A12's exact slice enumeration up to simultaneous C4 scaling and swap yields only the two clean slope triples (1,2,15),(2,6,14). The four representative x-slices x=0,2,3,6 have respectively (2,1,1,1) and (2,1,2,2) options. Transport across all 13 nonempty x gives 2+512=514 arrays.

The fourth normal has all three coefficients nonzero (general position). Rescale to x+b y+c z, b,c nonzero. [FourPlaneAgent28.cpp](../sims/FourPlaneAgent28.cpp) regenerates all 514 arrays and tests 131584 such projections: none even omits four field values. Therefore no fourth empty-low family exists.

### 4.2 Concurrency

If all four planes pass through one common projective direction, at most one family is dirty; impossible. If precisely three A,B,C concur and D is outside, every triple member is dirty, so at most one owns the common intersection and the rest must own their simple edges to D. If nobody owns the common intersection, D is clean, impossible. If A owns it, B and C own their edges to D; D must therefore own the edge to A. All three D-to-triple edges are present. By the pair grid census, either all four sizes are four or D has size six and the other three size four. Indeed D size five or seven cannot meet a size-four neighbor, D size four cannot meet both a size-four and a size-six neighbor because of incompatible C4/A* low orbits, and 5-by-6 is impossible.

If D has size six, the unique normalized 4-by-6 pair exact cover gives D's low projection (two points) onto the triple-family normal: for w=0,3 roots {8,10}; w=1,2 roots {2,16}; w=5,15 roots {5,13}. No affine scalar trajectory selects a root at all six w (289 tests in DirtyCycleTables). But D has five clean owners, so its two extras align by section 2.2, contradiction.

If all sizes are four, D has three clean owners and three simple pair marginals. Normalize x for D, y,z for two triple members. Again the 514 A12 arrays apply. The third triple normal is a(y+c z)+e with a,c nonzero. Among 514*16=8224 choices of y+c z, only two omit at least four values. Test every affine a,e for which its omitted set includes C4 and compare the required D-to-third marginal M. None passes. FourPlaneAgent28.cpp records this exact test. This excludes the last concurrent case, completing the four-family obstruction.

## 5. Conclusion, replay and remaining cases

At most floor(E/4)<=4 families occur. Sections 2 and 4 exclude three or four. If two families occur, at least one is clean, since their single intersection can belong to at most one family. A clean family of size <=11 is impossible by the preceding local theorems, so the clean family has size 12–15 and the other 4–7. The smaller must own their shared direction. For E<=15 these bounds are already impossible. Thus the new result is a complete three-/four-family gap at E=16–19, not yet full coplanarity in that range.

Reproduce from sims/ (C++17; assertions enabled):
```sh
python3 DirtyCycleTablesAgent28.py > /tmp/dirty-tables.txt
g++ -O3 -std=c++17 -fopenmp DirtyCycleSlicesAgent28.cpp -o /tmp/dirty-slices
/tmp/dirty-slices < /tmp/dirty-tables.txt
g++ -O3 -std=c++17 DirtySignedMomentsAgent28.cpp -o /tmp/dirty-moments
/tmp/dirty-moments
g++ -O3 -std=c++17 SignedTwo5Agent28.cpp -o /tmp/signed-two5
/tmp/signed-two5
g++ -O3 -std=c++17 DirtySlopePencilsAgent28.cpp -o /tmp/dirty-slopes
/tmp/dirty-slopes
g++ -O3 -std=c++17 FourPlaneAgent28.cpp -o /tmp/four-plane
/tmp/four-plane
```
The underlying exact local searches ran and produced the indicated counts; repository versions consolidate them and add assertions. No floating point, heuristic truncation or probabilistic inference. The new analytic contraction lemma and reduction depend on the indicated A12 local theorems and exact certificates, and have not been independently reviewed or fully formalized in Lean. Original problem count and global minimum interval are unchanged. The remaining two-family branch and high-rank coplanar virtual extras are next targets.
