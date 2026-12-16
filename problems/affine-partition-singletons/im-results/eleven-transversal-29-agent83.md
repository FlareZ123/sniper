# At least 29 transversals in every 88-hole AG(3,11) line/point packing

Agent 83, 2026-12-07. Extends the [T>=28 theorem](eleven-transversal-28-agent83.md), frozen blob 6d752777458f0a7a09010db9c31db89978acf6e7. Author-level quantitative companion; independent review and external priority pending, no new original-problem count.

**Theorem.** A partition of AG(3,11) into affine lines and 88 singleton points, containing no complete affine line of singleton points, has at least 29 transversal line blocks in each parallel-plane class. This rules out T=28. The existence of an 88-singleton partition is not settled.

## 1. Strip profile and distinct ternary normals

Fix a parallel-plane class and write a transversal trajectory as (t,a+tb), with t in F11 and a,b in F11^2. Let S be the set of T trajectory pairs. They have distinct evaluations in every slice. The horizontal blocks in any slice are parallel, with spatial normal ell_t; if no horizontal block is present choose any normal. Put L_t(a,b)=ell_t(a+tb) and r_t=|L_t(S)|. Exactly 11-r_t horizontal blocks occur in slice t: an unoccupied parallel line must be a block, since otherwise it is a full singleton line. Since the packing has (11^3-88)/11=113 line blocks, sum r_t=T+8. Each r_t>=ceil(T/11).

By the previous theorem T>=28. At T=28, all r_t>=3 and their total is 36, so the profiles are eight ternary times and three quaternary times, nine ternary times and one quaternary/one quintary time, or ten ternary times and one six-level time.

The ternary times have distinct spatial normals. If two ternary times share a normal ell, group the trajectories by their scalar affine function ell(a+tb). If another ternary normal differs, each group contains at most three trajectories (their evaluations are distinct on one spatial line and the other normal is injective there). There are at most nine groups, determined by the two original ternary values, so T<=27. If all ternary normals are ell, four different affine scalar functions would have to exhibit an equal pair at each of at least eight times, whereas the six pairs can agree at at most six times. Thus at most three groups exist. A nonternary time with different normal allows at most six trajectories per group, giving T<=18. If no such normal differs, r_t cannot exceed three at any time. All possibilities contradict T=28.

The forms L_t are rank-one tensors with distinct projective time coordinates and distinct projective spatial normals at the ternary times. Any three such forms are independent: a projective line on the rank-one quadric is a generator (one coordinate fixed), and any other projective line meets the quadric in at most two points. The rank of the ternary forms is three or four.

## 2. Rank-three case: five-coset upper bound

If their span has rank three, its projective plane section of the rank-one quadric is a nondegenerate conic. A degenerate section is two generators, each of which can contain at most one chosen form. Let K be the one-dimensional common kernel. Its nonzero trajectory has independent intercept/slope; dependence would yield a degenerate section, since its annihilator on the quadric would be the union of two generators. By a spatial GL2 change write its evaluations k(t)=(1,t). Every ternary normal is now proportional to (-t,1), and the K-cosets correspond bijectively to quadratics f(t)=c+bt+at^2, given by y(t)-t x(t). Each coset contains eleven pairwise disjoint trajectories, with identical L_t values at every internal time (L_t vanishes on K). At any external time each selected coset contributes distinct L_t values, so its selected size is at most r_t.

**Exact quadratic-strip lemma.** Any set of distinct polynomials of degree at most two over F11 that has at most three values at each of any eight distinct affine times has size at most five.

Indeed the complementary three times have two affine orbits, represented by {0,1,2} and {0,1,3}: normalize any ordered pair to 0,1, and the remaining coordinate is acted on by z, 1-z, 1/z, 1/(1-z), z/(z-1), (z-1)/z. The two orbits are {2,6,10} and {3,4,5,7,8,9}. Interpolation at the first three retained times identifies all candidate quadratics with triples of values. Enlarge each value set to three elements if necessary. Adding a common quadratic translates the three value sets independently, and common nonzero scaling reduces the first triple to one of two affine classes; the other two have 15 translation classes each. Thus there are 450 normalized grids, each containing exactly 27 quadratics, per time orbit.

For each grid, the C++ checker computes the value fibers at every other retained time by Lagrange interpolation, represented as 27-bit masks. The largest possible intersection with any union of three fibers is the sum of the three largest fiber cardinalities. Discard nodes below five, otherwise choose a remaining time with minimal such upper bound and intersect with every three-element set of field values, retaining masks of size >=5. If the smallest upper bound equals the full mask size, every remaining time already satisfies the strip constraint; otherwise process the chosen time and recurse. Duplicate masks at a fixed branch may be merged; the recursion is complete because any prospective subset survives the branch selecting its value set (enlarged to three). No candidate of six or more survives. The output:

    omit 0,1,2: 450 grids, 131565 nodes, 50 leaves, 50 distinct grid-local subsets of size five
    omit 0,1,3: 450 grids, 131504 nodes, 132 leaves, 100 distinct grid-local subsets of size five

No subset of greater size occurs. The program also independently checks the nine- and ten-ternary-time profiles (114168 and 104112 nodes, three and one size-five subsets), and a redundant exact weight test gives zero survivors in all cases. A separate Lean implementation checks the two eight-time cases via native_decide, with the compiler-trust axioms explicitly reported. The class counts and one grid are kernel-reduced; the entire geometric reduction and search-completeness argument are written mathematics, not fully Lean-formalized.

Return to the trajectory set. Let m<=5 be the number of K-cosets meeting S and a_i their positive selected sizes, each <=11. If two cosets agree at an internal time, their selected sizes sum to at most eleven because all their selected points lie on one spatial line in that slice and must be distinct. Two distinct quadratics agree at no more than two times.

- m<=2 is impossible by size. At m=3 an external time gives total <=3*6=18; if every time is internal, no time can have more than three values, contradicting the profile.
- At m=4 at least one pair agrees at each of eight ternary times, so at least four distinct pairs agree somewhere. A four-edge graph on four vertices contains two disjoint edges (a pairwise intersecting edge family is a star or triangle, at most three edges). Their two size inequalities give T<=22.
- At m=5 at least two pairs agree at each ternary time, so at least eight distinct pairs agree somewhere. A graph on five vertices with at least eight edges contains a five-cycle: complete graph minus at most two edges, and for two missing edges the cases are incident or disjoint. With missing pairs 12,13 use 1-4-2-3-5-1; with missing pairs 12,34 use 1-3-2-4-5-1. Summing the five size inequalities gives 2T<=55, hence T<=27.

Thus rank three cannot realize T=28.

## 3. Rank-four case: projective orbit normalization and eight-form grids

Choose eight ternary forms including four independent ones. We may independently change projective time coordinates and projective spatial-normal coordinates. These transformations induce invertible linear changes in the four-dimensional tensor parameter space, along with nonzero scalar multiples of individual projection forms. They preserve the number of values under each form. More importantly, equality of trajectory evaluations at a selected time is preserved: write each trajectory as a linear map A from the two-dimensional time-coordinate vector to the two-dimensional spatial vector. At projective time [v], collision means (A-A')v=0; changing the input by an invertible linear map and the output by another preserves this equation at the corresponding time. Although an originally finite ternary time may move to infinity, equality at that projective time still corresponds to an actual collision in the original slice. We do not require disjointness at any transformed time not among the selected eight.

Each eight-set of PG(1,11) omits four of twelve points. The exact enumeration of all nonsingular 2x2 matrices, identifying duplicate projective maps, gives 1320 PGL2 maps. Their action on four-subsets has two orbits with representatives {0,1,2,3} and {0,1,2,5}, sizes 330 and 165, stabilizers of sizes four and eight. The retained coordinates are (4,5,6,7,8,9,10,infinity) and (3,4,6,7,8,9,10,infinity). For each pair of retained coordinate types, the forms are indexed by a bijection of their eight points. Enumerate all 8! permutations, mark all images under input and output stabilizers, and visit one representative per orbit. This is exhaustive: every coordinate set can be normalized independently, and the stabilizers act by pre/post-composition. There are 2568,1320,1320,782 orbits for the four ordered coordinate-type pairs, of which one, zero, zero, one have rank three.

In coordinates X=(a_x,b_x,a_y,b_y), for homogeneous time coordinates (u,v) and normal coordinates (w,z), the row is (uw,vw,uz,vz). Choose any invertible four-row basis B (the program maximizes a deterministic nonzero-coefficient score; this choice is only an efficiency measure). The basis values Y=BX identify S with a subset of a grid of 81 points, since each basis form has at most three values. Enlarge each value set to exactly three. Independent translation of the four basis values comes from translation of X, and common nonzero scaling also preserves projections and collision equalities. Thus there are 2*15^3=6750 normalized grids per rank-four orbit.

For efficiency the program first computes, for every residual form, the exact sum of its three largest full-grid fiber cardinalities: multiply each coordinate triple by its coefficient, replacing it by its translation representative (a zero coefficient yields the multiset {0,0,0}), then convolve these four triples modulo 11. Translation does not alter fiber cardinalities. If any upper bound is below 28, reject. Otherwise use literal 81-bit fiber masks for the four residual forms. As in Section 2, at each node use the minimum top-three bound, reject if it is below 28, and exhaust every three-element value set at the selected form. If all remaining forms already satisfy the cap, stop at the whole surviving mask. No branch compatible with a 28-point S is lost. No geometric collision tests enter this stage.

Exact output (task identifiers correspond to the four ordered type pairs above):

    task  orbits rank3 grids     prepass nodes   leaves
    0     2568   1     17327250  722620  2983413 0
    1     1320   0      8910000  362395  1474676 0
    2     1320   0      8910000  364951  1487668 0
    3      782   1      5271750  241951  1087735 2

Only two masks of size 33 survive. Both are in the second coordinate type on each side.

## 4. Explicit collision certificates

Number grid points in lexicographic nested-loop order, zero based, so index i corresponds to the triple coordinates at positions floor(i/27)%3, floor(i/9)%3, floor(i/3)%3, i%3. In the first leaf the permutation is (0,1,2,4,3,5,7,6), basis indices (0,2,3,4), and basis triples are (0,1,2),(0,1,2),(0,3,7),(0,3,7). Its mask is low word 4925972308210075914, high word 68210; B inverse has rows (0,5,9,9),(4,6,0,1),(4,6,1,0),(6,4,6,6). Six disjoint colliding pairs, written (index,index,projective time) with 11 denoting infinity, are

    (11,40,11),(14,18,3),(15,62,7),(16,58,4),(26,32,8),(34,36,10).

In the second leaf the permutation is (0,5,2,3,4,1,7,6), basis indices (0,1,2,5), and basis triples are (0,1,2),(0,2,4),(0,1,2),(0,2,4). The mask is low word 4923935592573916244, high word 21589; B inverse rows (5,9,0,9),(0,7,10,5),(0,5,10,7),(2,6,8,6). Ten disjoint colliding pairs are

    (2,22,8),(4,26,3),(10,44,4),(12,54,7),(14,18,3),(16,28,9),
    (30,52,3),(32,36,3),(48,58,6),(50,66,6).

To verify each pair, form its two X vectors by multiplying the specified inverse matrix by the grid coordinates modulo 11, and compare (a_x+t b_x,a_y+t b_y) at finite t or (b_x,b_y) at infinity. Every endpoint lies in the mask; all indicated times belong to the chosen eight. The two leaves contain 33 points each. A collision-free subset must omit at least one endpoint of every disjoint pair, so its size is at most 27 and 23 respectively. This excludes rank four and completes the theorem.

The Lean certificate proves the general matching cardinality bound for arbitrary nodup lists, checks both literal masks and collision witnesses, derives both leaf bounds, and checks the five-cycle arithmetic. All nine declarations kernel-check with standard axiom dependencies only (propext, Classical.choice, Quot.sound as indicated); there is no sorry or native_decide in this certificate.

## 5. Reproduction and limits

- [RankThree28.cpp](../sims/RankThree28.cpp), blob dfa6805ec90a63bfc208db79e08b90d871f9c232: exact quadratic census and redundant weight test.
- [RankFour28.cpp](../sims/RankFour28.cpp), blob c78281aa0950ed09b1da07097a8c0b30379db56c: exact orbit and eight-form grid search, all four tasks.
- [Transversal29.lean](../sims/Transversal29.lean), blob 9042e5f0bbe27db7fc34f5b382d3fb8b8dcca64a: standard-only kernel collision and cardinality certificate, nine axiom reports.
- [RankThree28.lean](../sims/RankThree28.lean), blob c1bba1cd4c149cf6e7dffeef3667906ca31ab5db: independent Lean executable rank-three census, normalCounts and oneGrid kernel-only; full eight-time checks use native_decide and explicitly report the extra compiler-trust axioms. A larger kernel-only batch exceeded the local tool timeout; no claim of full kernel checking is made for this enumeration.

Run from sims:

    g++ -std=c++17 -O3 RankThree28.cpp -o /tmp/rankthree28
    g++ -std=c++17 -O3 RankFour28.cpp -o /tmp/rankfour28
    /tmp/rankthree28
    /tmp/rankfour28
    lean Transversal29.lean
    lean RankThree28.lean

Both C++ programs completed locally with the exact output above (roughly 0.15 and 4.8 seconds). Both Lean files checked under Lean 4.36.0-rc2; the source blobs match the locally tested files. The geometric proof and enumeration coverage are analytic. The next profile T=29 has at least seven ternary times; it is not addressed here. No claim is made about attainment of 88 singletons, arbitrary higher dimensions, external novelty, or a new original-problem count.
