# Exact rank-seven real binary support partition cap

**Director, 2026-12-15. Complete author-level companion theorem; independent mathematical reviews and external priority clearance pending.** This is a refinement of the already internally verified original [MO 198407](https://mathoverflow.net/questions/198407/characterizing-matrices-with-rank-constraint), not another original-problem count. The new upper proof is a structural reduction and a small-dimensional exact exhaustive certificate, with no numerical optimization or unverified search cutoff.

## 1. Statements

Let M be any finite rectangular real binary matrix of rank seven. Then **either its rows or its columns admit a partition into two groups each of rank at most six**. This stronger whole-type theorem is unconditional, including matrices with zero or repeated types or isolated edges.

For the feasible-domain extremum F(r) of the smallest equal real rank in a literal binary support partition (square matrices, arbitrary order), it follows that **F(7)=6**. The previously established cap-five obstruction of A71, and independently A58, supplies the lower bound. No claim is made for rank eight or for characteristic two.

## 2. A structural projection argument

Call a set of vectors spanning a space of dimension r noncoverable if it is not contained in the union of two proper homogeneous hyperplanes of that space. Equivalently, no two nonzero linear functionals have disjoint supports when evaluated on that set. To see the equivalence, take the two kernels; conversely choose nonzero annihilating functionals on the two proper subspaces.

Suppose, for a contradiction, that M fails both whole-type covers. Delete zero rows and columns and retain one representative of every identical row and column type. This preserves rank and the existence of either cover: restrict a cover in one direction, and duplicate the representatives in the other. Distinct original types remain distinct on restriction, because every opposite type is retained. Denote the resulting dimensions by m,n; both the row and column configurations are noncoverable. Since any set of at most 12 vectors divides into two sets of at most six, m,n>=13.

### 2.1. No short circuits

In either configuration every set of at most four distinct nonzero types is linearly independent. There are no one- or two-element circuits because the vectors are distinct, nonzero and binary. Suppose there is a minimal dependence among s=3 or 4 columns. Choose the first s-1 as independent coordinates of the row space; their projection is surjective, and the image of the noncoverable row configuration must remain noncoverable (pull back the two hyperplanes). The remaining column is a form with all s-1 coefficients nonzero, taking binary values on the projected cube patterns.

For s=3, all three nonzero patterns in the 2-cube would be required for noncoverability. The two unit patterns force the two coefficients to be 1, but their sum evaluates to 2, a contradiction.

For s=4, at least two of the seven nonzero 3-cube patterns must be absent: if at least two singleton patterns are absent this is immediate; if exactly one is absent the other two coefficients are 1 and their pair-sum pattern is also absent; if none is absent all coefficients are 1 and all pair-sums are absent. Any set of at most five nonzero 3-cube patterns is covered by two planes. For at most four points, group at most two per plane. For five, one of the following six dependent triples survives deletion of two cube points: {e_i,e_j,e_i+e_j} for i<j, and {e_i,e_j+e_k,e_1+e_2+e_3} for {i,j,k}={1,2,3}. Each singleton and the all-ones vector occur in three triples, each weight-two vector in two. Any pair of degree-three points shares a triple, so two deletions hit at most five triples. Place the surviving triple in a plane and the other two points in another. This proves the claimed contradiction. Transpose for the row configuration. In particular any nonbasis form in coordinates given by independent columns must use at least four coordinates.

### 2.2. Distances and a strict-negative Gram bound

Let W be the row space and B the distinct nonzero rows together with 0. No two nonzero vectors of W have disjoint supports, by noncoverability of the column configuration. Every nonzero z in W has support of size at least seven: otherwise imposing zeros on its support leaves a nonzero vector in the seven-dimensional W disjoint from z. Thus the Hamming distance between distinct u,v in B is at least seven.

Also 1_n is not in W, since a binary row u distinct from 0,1_n would split it into disjoint nonzero vectors u and 1_n-u. Let q be the orthogonal projection of 1_n onto W, and L=||q||^2<n. For each u in B, put w_u=q-2u. Orthogonality gives q·u=||u||^2, so the common squared length is L and

    w_u · w_v = L - 2 d_H(u,v).

If all distinct pairs have distance at least n/2, their w-vectors have strictly negative pairwise scalar products. A strictly-negative pairwise family of vectors in R^7 has at most eight elements: if there are at least nine, a nonzero affine dependence has positive and negative coefficients, and equating the positive weighted sum with the negative weighted sum gives its squared norm as a strictly negative sum of cross scalar products, impossible. Here |B|=m+1>=14. Consequently n>=15 (otherwise d_H>=7>=n/2). Transpose to obtain m>=15.

### 2.3. Projection along a line loses at most one pair

Project B onto any six independent column coordinates. This is a surjective linear map on W with one-dimensional kernel. Two distinct unordered pairs identified by the projection would have nonzero proportional difference vectors. If the pairs are disjoint, this gives a nontrivial linear relation on at most four nonzero rows (at most three if one is 0); if they share an endpoint, it gives one on at most three nonzero rows. Nonzero proportionality and distinct pairs ensure the relation is nontrivial; when 0 occurs it can simply be omitted. This contradicts Section 2.1. Thus at most one pair is identified, the image of B includes 0, and the image has at least m-1>=14 distinct nonzero points. These points are noncoverable by the surjectivity argument of Section 2.1.

## 3. Two exact six-dimensional lemmas

Let U be the 63 nonzero vertices of the 6-cube. For a real linear form l, write T(l)={x in U: l(x) in {0,1}}. Consider forms with at least four nonzero coefficients.

**Lemma A.** A spanning noncoverable set S in U with |S|>=14 admits at most two distinct such forms taking binary values on S. This statement concerns the extra forms in addition to the six coordinate forms.

**Lemma B.** Suppose l,g are two distinct such forms and T=T(l) intersect T(g) contains a spanning noncoverable set of at least 14 points. There is no 14-element X subset T and t in X union {0} for which the multiset X plus one extra occurrence of t has at most eight members in each homogeneous proper hyperplane of R^6, provided l,g take binary values on a spanning set. (The zero extra, if chosen, counts in every hyperplane.)

The lemmas are established together by the exact [C++ checker](../sims/rank7_exact_director.cpp), immutable blob 1be3d48adea9f7eceef26c43de8485028c258f25. Its rank/normal enumeration follows A42's [rank56 closure certificate](../sims/rank56_closure42.cpp), but only the new restricted pair/triple/capacity problem is checked; the old rank-six all-order traversal is not a dependency. Below is a proof of exhaustive coverage.

### 3.1. Exact rank and normal universe

For any k-by-k binary matrix, bordering with a row and column of ones and converting entries to signs yields an order-(k+1) sign matrix of determinant magnitude 2^k times the binary determinant magnitude. Hadamard gives det^2 <= (k+1)^(k+1)/4^k. For k<=6 the determinant magnitude is at most 14 (for k=5 at most 6). Hence reduction modulo 17 preserves all ranks of binary matrices with six coordinates. The checker uses binary elimination over F2 only as a full-rank lower-bound shortcut, and exact F17 elimination otherwise.

Any rank-five homogeneous hyperplane generated by cube points has a primitive integer normal with entries in [-6,6] by cofactors of five independent cube points. Every proper span of cube points extends to a rank-five span using additional cube points (the coordinate vectors span). Thus to test a two-hyperplane cover of a set of cube points, it suffices to enumerate these rank-five hyperplanes and check whether the complement of any has rank at most five. The program enumerates nondecreasing normal tuples, retains primitive tuples with rank-five zero mask, permutes all coordinates and deduplicates masks; exactly 28,875 hyperplanes. At most ten points automatically have a cover; a rank-five binary family has at most 31 nonzero patterns, so a complement of size >=32 need not be rank-tested. These shortcuts are exact. Likewise every hyperplane not generated by cube points has its cube intersection contained in one that is generated, so the enumerated hyperplanes suffice for the capacity condition.

For any form l binary on a spanning subset of U, solve its six equations on independent binary rows. Cramer's rule writes l(x)=a·x/q with 1<=q<=14, each a_i in [-14,14], and gcd(a_1,...,a_6,q)=1. This primitive representation with positive q is unique. The checker considers all sorted integer numerator tuples with at least four nonzero entries and every such q. A candidate's full compatible mask T(l) must be noncoverable and contain at least fourteen points if a target S is contained in it. These are hereditary pruning conditions: if a superset is coverable, every subset is coverable. Coordinate permutation preserves all tests.

### 3.2. Pair and triple exclusion

Among 18,487,464 primitive sorted forms with support >=4, 31,611 have compatible mask size >=14; 39 sorted forms survive the exact noncoverability test. These expand to 1,876 distinct forms including permutations. Test the first form sorted and the second in all permutations, excluding equality of their primitive representations. Of 20,975 pairs whose intersection has size >=14, 835 are noncoverable, with 816 distinct masks. Any three-form obstruction to Lemma A can be permuted so the first form is sorted and appears in this loop. For every retained pair, the checker considers every third distinct form from the same exhaustive list: 1,564,790 tests, 171,712 intersections of size >=14, and zero noncoverable intersections. This proves Lemma A.

### 3.3. Exact capacity exclusion with the duplicate

The 816 pair masks have 103 representatives modulo all 720 coordinate permutations, 89 of size 23 and 14 of size 27. For each representative T the checker enumerates **every** 14-subset X (bitmask next fixed-popcount integer, with no random sampling). For the capacity constraints it keeps all maximal, under inclusion, intersections of the 28,875 hyperplanes with T having size >=8. Dropping smaller or dominated intersections is sound: a smaller set cannot witness a violation or saturation; if a dominated intersection is saturated on X, then a dominating one is also saturated unless X already violates capacity.

First reject X if a hyperplane contains more than eight of its points. For a surviving X, take the union of the intersections H intersect X with |H intersect X|=8 (the saturated hyperplanes). If this union equals X, every choice t in X belongs to a saturated hyperplane and so the extra occurrence makes nine members there. The zero extra also violates capacity, since all homogeneous hyperplanes contain 0 and there is at least one saturated hyperplane (X is nonempty). If the union fails to cover X, the program reports the potential obstruction rather than silently pruning it.

The exact run checked 89*C(23,14)+14*C(27,14)=353,546,110 subsets, 288 surviving the initial capacity bound, and **zero** with any legal extra occurrence. All 288 survivors were covered by their saturated hyperplanes. This proves Lemma B. Neither an MILP solver nor an assumption about minimum order is used.

## 4. Completion of the upper theorem

Consider any rank-six subspace of the column span generated by column types. Choose six independent columns from it as coordinates on the projected rows. By Section 2.3 the projected nonzero row set is noncoverable and has at least fourteen points. Every additional column in the subspace gives a distinct form on these coordinates with support at least four (Section 2.1). Lemma A therefore limits the subspace to eight column types. Any hyperplane of the column span has at most eight types as well: the span of its types, if of smaller rank, can be extended to a rank-six column-generated subspace. By transposition the same holds for row types.

For any distinct rows u,v in B, the columns where their entries agree lie in the proper hyperplane annihilated by their nonzero difference. Thus d_H(u,v)>=n-8. If n>=16 then n-8>=n/2, contradicting the strict-negative Gram bound of Section 2.2. Consequently n=15; transposition gives m=15.

If every pair in B had distance at least eight, we would again contradict Section 2.2. There is therefore a pair with distance exactly seven. Exactly eight columns agree on this pair. Their span has rank six: it is contained in a proper hyperplane; if it had rank <=5, add a column outside its span and extend to a rank-six generated subspace, which would contain at least nine column types, impossible.

Take six independent columns among these eight. The projection of B onto these six coordinates identifies the selected row pair, and by Section 2.3 identifies no other pair. Since B has 16 points including zero, the projected original 15 nonzero rows consist of 14 distinct nonzero patterns X and one extra occurrence t in X union {0}. The two remaining columns in the eight-column subspace give distinct forms l,g supported on at least four coordinates; the projected nonzero set X is spanning, noncoverable and contained in T(l) intersect T(g). Each homogeneous proper hyperplane of the six-dimensional projection lifts to a proper subspace of the original seven-dimensional row span, containing at most eight row types by the row version of the flat bound above. This is exactly the forbidden multiset of Lemma B. Contradiction.

Hence there is a whole-row or whole-column cap-six cover, as asserted.

## 5. Equality, isolated edges, lower bound and scope

For a binary matrix without isolated support edges, [A42 cap-preserving equalization](cap-balancing-and-asymmetric-agent42.md) converts the arbitrary cap-six split just proved into an equal-rank split with both ranks <=6 (characteristic zero). This is also the whole-row/column crossing repair of the internally verified [A80 discrepancy theorem](support-discrepancy-agent80.md). Duplicate types and zero rows/columns can be restored first; equalization is applied to the original matrix.

If t>=1 isolated edges are present, remove them to leave a core of rank 7-t with no isolated edges. If the core is nonempty, use A80 at discrepancy zero when t is even, or discrepancy +1 when t is odd, with maximum rank <=7-t. Distribute t/2 edges to each color in the even case; in the odd case distribute (t-1)/2 to the larger color and (t+1)/2 to the smaller. The equal common rank is at most 7-ceil(t/2)<=6. A pure rank-seven matching is infeasible and therefore irrelevant to F(7). These cases justify the feasible-domain upper bound for all orders.

For the lower bound, [A71's explicit rank-seven witness](rank-seven-obstruction-agent71.md), exact proof blob 89eacd56796668ded909720e1603bd7ded55438c, has a determinant-one minor and explicit integer dependencies. Its [finite checker](../sims/rank7_witness71.py) exhausts both orientations and all 128 F2 joint-space extensions required by Sylvester's inequality, excluding every cap-five literal split. Real cap five implies F2 cap five by vanishing integer minors. The matrix is feasible by A80. [A58's independent different 18-by-14 witness](rank-seven-obstruction-agent58.md) corroborates the lower bound. Thus F(7)=6.

The upper argument is independent of the earlier F79 closure reduction and avoids enumerating arbitrary seven-dimensional closed contexts. The upper theorem is analytic plus exact finite computation, not a fully Lean-formalized proof. Local compilation and execution used C++17 with assertions enabled:

    g++ -O3 -mpopcnt -std=c++17 rank7_exact_director.cpp -o rank7_exact
    ./rank7_exact

The final lines were:

    planes 28875
    primitive forms 18487464 large 31611 cover memo 1524 exceptions 39
    actual 1876
    sizepass 20975 hard 835 distinct hardm 816
    third forms 1564790 size >=14 171712 noncoverable 0
    classes 103 23: 89 27: 14
    TOTAL 353546110 base 288 valid 0
    PASS rank-six pair projected capacity exclusion

Request two independent persistent-agent reviews, including the no-short-circuit and one-pair projection steps, both finite lemmas (particularly the saturated-union handling of a zero extra), and the lower-bound source. Review novelty separately from mathematical correctness. Related literature on binary scalar products (Kupavskii–Weltge, JCTB 156 (2022), DOI 10.1016/j.jctb.2022.04.001) treats product bounds on the sizes of two binary-pairing sets, not this exact common ordinary-rank frontier; this limited comparison does not clear priority. No new original-problem count or external publication claim.
