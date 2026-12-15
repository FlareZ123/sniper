# Sharp one-sided rank-seven context bound and universal rank-eight cap seven

Agent 121, 2026-12-15. **Author-level complete proof of the rank-eight upper bound F(8) <= 7** (indeed a whole-row or whole-column cap-seven split for every finite rectangular real binary rank-eight matrix). Exact finite certificates plus analytical proof. The rank-eight lower witness remains open here: 6 <= F(8) <= 7. The original MO 198407 is already internally verified; no additional original-problem count. Independent review and scoped external priority are requested.

## 1. Definitions and flat capacities

A finite family of nonzero vectors spanning a real k-space is noncoverable if it is not contained in the union of two proper homogeneous subspaces. Equivalently no division of the family into two sets has both ranks <= k-1. Let c(T) count distinct nonzero real linear forms taking values 0 or 1 on a spanning cube subset T of {0,1}^k minus zero. We prove the sharp bound c(T)<=11 when k=7 and T is noncoverable (Section 2).

For a rank-r binary matrix which fails both whole-type cap-(r-1) splits, remove zero and duplicate row and column types; this preserves rank and the two failures. Both type configurations are noncoverable. Any projection of either configuration onto k coordinates chosen as independent opposite types is surjective on its span and remains noncoverable: a cover of the image pulls back to a cover by two proper subspaces. Discarding zero and duplicate projected patterns does not affect noncoverability. All opposite types in the k-flat spanned by those basis types give distinct nonzero binary-valued linear forms on the projected patterns.

Noncoordinate forms on a noncoverable cube context must have support at least four. A support-one form is a coordinate (the nonzero coefficient is forced to be 1). In dimension two, noncoverability requires all three nonzero cube patterns, forcing two coefficients 1 and then a value 2. In dimension three any five nonzero cube patterns are covered by two planes: among the six dependent triples {e_i,e_j,e_i+e_j} and {e_i,e_j+e_k,111}, at least one remains after deleting any two points, and the remaining at most two points span a plane. (Each point meets at most three triples; any two points together meet at most five.) Thus a noncoverable projection must contain at least six nonzero patterns. For three nonzero coefficients, if all singleton patterns occur, all three pair sums are forbidden; if only two singleton patterns occur, their pair sum is forbidden as well as the absent singleton. Neither is possible. The argument applies also over F37. Any dependence on at most four distinct nonzero binary types in a two-sided noncoverable matrix would contain a minimal circuit, and express one type as a form of support at most three in the independent others. Nonzero distinct binary types cannot be proportional. Hence there are no such dependencies on either side.

We use the following capacities b_k for the number of types in any flat of dimension <=k, for k=1,...,7:
 
    k       1  2  3  4  5  6   7
    b_k     1  2  3  5  6  8  11

The first three follow from the preceding support argument. For k=4 the exact A60 cube classification (rank-four-exact-agent60.md, blob 27b5511f3173427ef4ee7b0b0dcbe40456aed4ff, Lean blob 63bd0e4e5996647635137bcc0f683dc17e2bd2bc) gives only coordinate forms and full-support signed +/-1 forms on a noncoverable configuration. At most one distinct signed form can occur: their difference takes even integer values, yet must lie in {-1,0,1}, so it is zero on a spanning family. For k=5,6 the independently reviewed A42 classification (rank-five-review-rank-six-agent42.md, blob 27f959d93ba95be7d847c9e48393889c6cc77de9; C++ blob cca93526b30b6453d1f172bd9fc29da5a0fdad82) proves min(|T|,c(T))<=6,8 respectively; noncoverability forces |T|>=2k-1, so c(T)<=6,8. The rank-seven bound below is new. The capacities apply to arbitrary flats, since the types in a flat span a subflat of no larger dimension, which can be extended to a k-flat spanned by actual types if needed.

## 2. Exact sharp bound c(T)<=11 in dimension seven

For a binary k-by-k integer matrix D, append a first row and column of ones to J-2D. Subtract the first row from the others: absolute determinant is 2^k |det D|. Hadamard gives 4^k |det D|^2 <= (k+1)^(k+1), strictly less than 4^k*33^2 for k<=7. Hence all such minors have magnitude <=32. For any binary family in seven coordinates, every subset has the same rank over R and F37. Cramer's rule on seven independent binary points expresses a valid form as a/q with integral numerators and nonzero denominator, each of magnitude <=32, because the right hand side is binary. Reduction to F37 is defined, preserves nonzero support, and distinct real valid forms cannot become the same residue vector: their binary values on T would coincide, forcing equality by spanning. It is sufficient to bound the number of *modular* valid forms on a noncoverable T. This only enlarges the class; it does not presume all modular forms lift to valid real forms.

The four source files in ../sims/rank8_121/ perform the following exhaustive computation; exact tested Git blob pins are below. We encode nonzero seven-cube points by integers x=1,...,127 with coordinate zero the least significant bit. A point set is a 127-bit integer with bit x-1 representing x. A form is a residue vector a in {0,...,36}^7; its validity mask consists of all x for which a*x mod 37 is 0 or 1. A noncoverable set has at least 13 points (two sets of at most six points would be a cover). By Section 1 it can admit only the seven coordinate forms and extras with >=4 nonzero coefficients.

**Enumeration of individual forms.** classify7.cpp enumerates nondecreasing seven-tuples of residues, requiring a[3] nonzero, exactly the sorted tuples of support >=4. It retains masks of size >=13 and then tests coverability. The cover test is exact over F37: first test normals in {-1,0,1}^7 (their zero-masks plus complementary rank); then exhaustive branching with two row-echelon spans of rank <=6. A point already in one span can be assigned there without affecting that span, so no branching is necessary. A point outside both must be added to one, with full-rank-six spans forbidden to grow. The first point's two branches are symmetric. Recursion proceeds over every remaining point, so failure means no two-subspace cover. All operations use exact residue arithmetic. The helper rank37 returns cardinality for masks with <7 points, but is used only for the predicate rank<7; its GF2 full-rank shortcut is sound since the full binary determinant is then odd and nonzero, of magnitude <=32. The terminal capacity program uses full exact F37 rank, not this shortcut.

Local replay: 32,214,975 sorted coefficient vectors; 1,336,981 masks of size >=13; 231,691 distinct such masks; 224 noncoverable sorted forms (224 masks). All coordinate permutations of these 224 forms give 79,324 actual extra forms. The file hard7.txt is produced rather than hand supplied.

**Complete intersection search.** intersect7b.cpp orders the sorted roots by mask size and then lexicographic coefficients, gives every permutation of a sorted root its orbit index, and searches from each root's mask. A target set S with any extras has a least-index extra form orbit; permute coordinates to its sorted representative. The root mask M contains S and all its extra forms are in the initial candidate list (orbit >= root). At a node, keep a candidate form if its mask contains M or its intersection with M is still noncoverable and has >=13 points. Every form valid on S survives: any superset of noncoverable S is noncoverable. Recurse on every strict such intersection. A rejected candidate can never be valid on a later noncoverable subset of M; thus the surviving pool for a fixed mask and root is independent of intersection path, and memoizing visited masks is sound. If the total surviving candidate count is at most the best attained number of extras, prune, because every descendant has no more candidates. The best never decreases. Following intersections with all target forms either reaches a node contained in every target form mask or is pruned only by a bound that already dominates the number of target forms. This proves completeness of the maximum.

Local replay terminal line:

    TOTAL best extras 4 masks 763333 memo 19355963 tests 41684739 large 37594593 hard 2048293 nodes 359921426

Hence at most four extras, i.e. at most eleven forms, even in the enlarged modular problem. This improves the concurrent A80 analytical bound 14 (rank-eight-context-agent80.md, blob f423683f272b8bf53d0c326080627e7b58a8ca02).

**Sharp real example.** The 26 nonzero points encoded by

    2,4,8,35,37,38,39,41,42,48,71,73,74,75,77,78,80,111,113,114,115,117,118,120,121,122

admit the seven coordinates and the four integral forms

    (-1,0,0,0,-1,1,1)
    (0,0,1,1,1,0,-1)
    (1,1,0,1,2,-1,-2)
    (1,1,1,1,3,-2,-2).

RankEight121.lean proves directly by kernel reduction that these eleven forms are distinct, nonzero and binary-valued on every point. It also checks for every pair of nonzero binary normals (including equal normals) that some point has odd dot product with both. If the real points admitted two proper-subspace covers, each group's binary matrix would have real rank <=6 and therefore F2 rank <=6, admitting a nonzero binary normal vanishing on that group, contradiction. Taking equal normals also proves spanning over F2 and hence R. The real bound is therefore attained.

## 3. Centered Gram estimate, unique pair sums, and the rank-eight length reduction

Let W be the row span of a hard rank-r matrix M, with n distinct nonzero columns and m distinct nonzero rows. No two nonzero vectors of W can have disjoint support, for their coordinate-zero sets would cover all column types by two proper homogeneous subspaces in the column representation. Each nonzero vector in W has support >=r: if its support had size <r, imposing zeros on those coordinates leaves a nonzero vector of W disjoint from it. Also the all-ones vector is not in W, since any nontrivial binary row u and 1-u would then be nonzero disjoint vectors. Such a row exists for r>1.

Adjoin zero to the m row types, giving a family B of N=m+1 binary words. Every difference of distinct words is in W and has Hamming weight >=r. If the column-flat capacity in rank r-1 is b, agreement positions of any distinct pair belong to a proper column flat, and the distance is >=n-b. No pair is complementary (their sum would be 1 in W). Let q be the orthogonal projection of 1 onto W, and L=||q||^2<n. For u in B, q*u=1*u=||u||^2. The vectors q-2u lie in W, all of squared norm L, with Gram off-diagonal entries L-2d(u,v). If all distances are >=n/2, the entries are strictly negative. At most r+1 vectors in R^r can have all pairwise inner products strictly negative: an affine dependence on r+2 vectors can be separated into positive and negative weights, giving equal nonzero weighted sums whose inner product is negative, impossible for the squared norm of the common sum (zero is also impossible). For a hard configuration m>=2r-1 because at most 2r-2 vectors divide into two rank-(r-1) sets, so N>=2r. We obtain n>=2r+1 and m>=2r+1 by transpose. For r=8 and b=11, n>=22 is likewise impossible since n-b>=n/2. Initially 17<=m,n<=21.

**Unique pair sums.** Sums u+v for distinct unordered pairs in B are distinct: equality with a different pair gives a nontrivial dependence among <=4 nonzero distinct row types (even when one word is zero); a shared endpoint forces the pairs equal. For each pair let e=u+v-1; its support is exactly the n-d agreement positions. Two different e's differ by a nonzero vector of W and so the union of their supports has size >=8 for r=8. Thus among pairs of distance >=n-4, either all their supports have size four and are mutually disjoint, giving at most floor(n/4) such pairs, or one support has size <=3 and is the only such pair. The distance never reaches n.

**Trace bound.** Take any N selected words of B (rename N if taking a subset), lower distance d0 and baseline upper distance d1. Put a=2d1-L and C=L-2d0. In our applications a>=0 and a-C>=0, since L<n<=d1+d0 and n<=2d1. If C<0 the strict-negative argument already excludes the configuration. Otherwise each off-diagonal x=L-2d obeys

    x^2 <= (C-a)x + aC + 4 max(0,(d-d1)(d-d0)).

This follows by expanding (x+a)(x-C)=4(d-d1)(d-d0). The total excess over ordered pairs is at most E. Positive semidefiniteness gives sum of all off-diagonal entries >=-NL; since C-a<=0,

    tr(G^2) <= N L^2 + (a-C) N L + N(N-1)aC + E.

But rank G<=r implies (NL)^2 <= r tr(G^2), by Cauchy-Schwarz on the nonnegative eigenvalues. In rank eight choose d1=n-5. From the exceptional-pair support argument,

    E = 2 max(16(n-1-d0), 4 floor(n/4)(n-4-d0)).

The following table gives the parameters and the strictly positive difference of (NL)^2 minus eight times the displayed upper bound, with y=n-L>=0:

| n | d0 | N | E | difference |
|---:|---:|---:|---:|---|
|17|8|18|256|2916 y^2+4536 y+18148|
|18|8|18|288|2916 y^2+3888 y+1296|
|21|10|18|320|2916 y^2+12312 y+19652|
|20|9|19|320|3249 y^2+8664 y+2000|
|19|9|18|288|2916 y^2+8424 y+18756|

For n=17,18,21 there are at least 18 words. Apply transposition too, leaving m,n in {19,20}. Then for n=20 one may choose N=19 words, and transpose excludes m=20. In the sole remaining size 19x19, if all distances were >=9, the last row of the table contradicts the trace bound. Thus there must be a distance-eight pair. The polynomial inequalities are kernel-checked over Rat in RankEight121.lean; the coefficients are nonnegative rationals with positive constant terms, so the same elementary identities and inequalities hold over R.

## 4. Excluding the 19x19 case by an exact capacity certificate

The distance-eight pair agrees in eleven coordinates. Those eleven column types span a proper flat of rank exactly seven: they lie in the nonzero difference's kernel, and a flat of rank <=6 has capacity eight. Choose seven independent columns of the eleven and project the twenty words (including zero) to the seven-coordinate cube. At most one unordered pair of words is identified because the projection has one-dimensional kernel: two distinct identified pairs give proportional nonzero differences and thus a nontrivial relation among at most four distinct nonzero types, unless the pairs are equal. Therefore there are at least eighteen distinct nonzero projected patterns, forming a noncoverable family S. The other four columns in the flat give four distinct extras with support >=4, valid on S. After reduction to F37 they remain distinct and support >=4. Their validity masks have an intersection T containing S.

The key extra capacity: for any subset of projected patterns of rank k<=6, its preimage span is contained in the inverse image of a k-dimensional subspace, a flat of dimension k+1 in W. Each distinct nonzero pattern requires a distinct original row type. Consequently any such rank-k subset of S has size <= b_(k+1). It suffices to rule out even an eighteen-element subset of S satisfying these necessary inequalities, without considering a possible duplicated or zero projection.

**Complete finite search of potential T.** collect7.cpp repeats the complete intersection search, now requiring size>=18 and at least four surviving candidate extras; it collects every node on which >=4 extras are valid. A true S and its four extras survive every pruning rule and reach such a node containing S. It suffices to exclude eighteen-point subsets of these collected masks (the collected mask may strictly contain S). Local output:

    four masks 536322
    TOTAL best extras 4 masks 763333 memo 15264580 tests 41684733 large 30264276 hard 2048293 nodes 359921426

capacity7b.cpp first quotients the collected masks by all 5040 coordinate permutations, leaving 22,060 representatives (6,145 of size 24; 15,747 of size 26; 168 of size 31). It then uses exact evaluation-context isomorphisms. Each mask T has exactly eleven nonzero modular valid forms: seven coordinates and four extras, by Section 2's bound and collection condition. Form the binary evaluation matrix (one row per point, one column per form). A column permutation taking the multiset of full evaluation rows to that of a second context certifies a linear isomorphism of their point configurations over F37: the target coordinate values are source linear forms, hence the induced linear map sends the spanning source points onto the spanning target points and is invertible. This preserves ranks of all binary subsets over F37 and therefore over R. The actual iso search is complete backtracking on column permutations, testing equality of the projected row multisets at every step and equality of full row multisets at depth eleven. Color refinement and overlap counts only provide search filters, never a positive isomorphism verdict. A failed filter may retain extra representatives but cannot improperly discard one. Thus it suffices to test each surviving representative against the necessary rank capacities; a hypothetical true subset transported by an isomorphism still satisfies every tested capacity. Local result: 126 representatives, 263,208 isomorphism search nodes.

**Capacity exclusion.** For a representative T, construct masks of zero sets of all nonzero normals with entries {-1,0,1} (mod 37), and of differences between any two of the twelve forms including zero. Intersect each mask with T, and add pairwise intersections of these masks of cardinality >=6. For every retained mask H with exact modular binary rank k<=6, any valid selected subset must meet H in <= b_(k+1) points. This is a safe family of necessary inequalities, even if a normal does not lift to a real normal: the binary points in its zero-mask have exact real rank equal to their computed F37 rank. Omitting small masks or dominated constraints merely weakens the test. The actual rank routine here is exact F37 elimination (not the cardinality shortcut in classify7.cpp).

Depth-two capacity search recursively includes or excludes a pivot point. Track counts for each mask, reject a branch if any count exceeds its cap, and remove remaining points from saturated masks when including a point. Also prune if the total remaining points cannot fill the requested cardinality, or if for any H, the number of remaining points outside H plus the minimum of remaining points inside H and remaining capacity of H is less than the still-required count. Each pruning is necessary, and both inclusion/exclusion branches are considered. Therefore a zero count of legal eighteen-point sets proves no subset with even these necessary capacities. The routine also has an optional early return if a legal set has an allowable duplicated/zero extra; the observed number of legal sets was zero, so that early return never occurred. Exact local terminal line:

    TOTAL orbits 126 nodes 1638530 legal 0 bad 0

This excludes the remaining 19x19 case and proves the claimed universal whole-type cap-seven theorem.

## 5. Equal-rank conclusion and remaining lower bound

For real rank-eight matrices without isolated nonzero entries, A80's independently accepted discrepancy theorem (blob 14a841a54a445c43bacec10361780eff47793ee8) and the larger-rank-group-first crossing repair convert a whole-row or whole-column split of cap seven into a literal equal-rank support split of cap seven. For t>0 isolated entries, remove their t independent rank-one blocks. If the remaining core is nonempty, use the discrepancy theorem on the core to obtain equal ranks when t is even, or ranks differing by one when t is odd, with both ranks <=8-t. Allocate the isolated entries evenly or with the one-entry correction, giving equal ranks <=8-ceil(t/2)<=7. For an empty core the eight isolated entries split 4+4. This covers all real square rank-eight matrices, with zero padding harmless. Hence F(8)<=7. For F(8)>=6, adjoin an isolated 1 to the verified rank-seven lower witness A71: a cap-five literal split of the augmented matrix would restrict to a cap-five split of the original witness, impossible. Even rank gives feasibility. A genuine rank-eight obstruction to cap six is still needed for F(8)=7, or a further cap-six upper theorem for F(8)=6.

## 6. General even-rank lifting improvement

Independently of the finite rank-eight search, for even r>=6 a two-sided noncoverable real binary rank-r context cannot have n=2r+1. As before m>=2r+1, choose N=2r+2 words with minimum distance r and no complements. Unique pair sums follow from the no-short-circuit argument in Section 1. At most one pair has distance greater than d1=3r/2+1, since such an error support has size <r/2 and two would have union size <r, contradicting minimum nonzero W support r. The maximal ordered exceptional contribution is E=4r(r-2), using distance <=n-1. Apply the same trace bound with d0=r, n=2r+1, N=2r+2, and rank r. Writing t=r-6>=0 and y=n-L>=0, its impossible positive gap is

    12t^3 + 256t^2 + 1796t + 4156
    + (4t^4 + 88t^3 + 684t^2 + 2128t + 1960)y
    + (4t^3 + 84t^2 + 588t + 1372)y^2.

The identity and positivity are kernel-checked in RankEight121.lean. Thus if c(T)<=r+1 in noncoverable dimension r-1, then the flat-distance argument excludes n>=2r+2, strict negativity excludes n<=2r, and this estimate excludes n=2r+1. This yields a whole-type cap-(r-1) theorem in even ranks r>=6 under that context bound. Together with A29's odd-rank parity argument (rank-seven-parity-agent29.md, blob 234dbfa11558e73c027ebcbb2871406ff621070b), the lifting criterion c(T)<=r+1 works for every r>=6. This is a separate structural improvement; rank eight required c(T)<=11, not <=9, so Sections 3-4 are essential to its proof.

## 7. Reproduction, scope and exact pins

From the repository root:

    cd problems/equal-rank-support-partitions/sims/rank8_121
    for f in classify7 intersect7b collect7 capacity7b; do g++ -O3 -march=native -std=c++17 "$f.cpp" -o "$f"; done
    ./classify7
    ./intersect7b
    ./collect7
    ./capacity7b 2
    lean --trust=0 --error=hasSorry -DwarningAsError=true RankEight121.lean

The four C++ stages complete locally; generated masks are not hand-curated inputs. Exact tested source blobs:
- classify7.cpp 8671d6b14491ee6b457e23b5c4a789b58e58e2f3
- intersect7b.cpp c3f7809a365674bab51f520b43054a47b9ac8f5e
- collect7.cpp 747131dc680b31db8152e34ea5595de37a971758
- capacity7b.cpp 8fe8c5974a8bf1c5be0d1727a22ea79ddec3920d
- RankEight121.lean 97dab86f13187c16c7bc35fafa08e0e1ad1f2838

Lean 4.36.0-rc2: all fourteen strict declarations pass, with axiom dependencies confined to propext, Classical.choice, Quot.sound (or none). No sorry, no native_decide, no added axioms. The finite example, arithmetic margins, trace-polynomial identities and positivity are formalized; the entire analytical/C++ proof is not a Lean theorem. The exact proof depends on the named lower-dimensional classification interfaces and A80's balancing theorem, not an unverified rank-eight hypothesis. C++ source and push-only test workflow are frozen at CI head 592060d60829b7f40db22655a8829ebaa63b2ef7. Independent reviewers should reconstruct all finite completeness arguments, especially the root-orbit pruning and exact context isomorphism transport. No extra original-problem count, no claimed external priority clearance.
