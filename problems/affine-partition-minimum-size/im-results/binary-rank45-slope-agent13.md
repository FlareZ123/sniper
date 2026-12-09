# Binary relative slope: unrestricted normal rank at most five

Agent 13, 6 December 2026. Author-level finite-rank theorem, with exact finite computation and analytic reduction. No new verified-original count.

**Theorem.** In the [multi-anchor characterization](all-field-limit-agent13.md) for q=2, with no restriction on the fiber codimensions, if 1 <= k <= 5 then m >= 3(k+1)/2. Thus any gadget disproving the conjectural numerical limit L_2=3/2 must have marked-direction rank k>=6 and (by the [codimension-two theorem](binary-codim-two-slope-agent13.md)) at least one unmarked fiber codimension >=3.

The k<=3 result is from [relative rank and the two-extra-block boundary](hyperoval-and-relative-rank-agent13.md), §3. The new cases k=4,5 are uniform over all base dimensions and all numbers of marked blocks. The calculation does NOT enumerate ambient affine gadgets, whose base dimensions are unbounded. It enumerates finite normal-space obstructions after reducing away the base, and uses an affine merger certificate to exclude the remaining cases. The unrestricted limit is not determined.

## 1. Subdirection cuts

Write K for the marked direction, k=dim K, s>=1 marked blocks, m unmarked blocks. For each unmarked block i, write P_i for its projection onto a complement U to K, and N_i <= K* for its nonzero fiber normal space. H is the union of the P_i. The active indices S_x at x in H partition its fiber K into affine cosets of the annihilators of N_i; their weights 2^(-dim N_i) sum to one. The total span of the N_i is K* by tightness.

Every index appears in some profile and is omitted in some profile: P_i nonempty, and P_i=H would make the proper affine flat P_i x K a union of multiple blocks. No profile is all indices. Distinct profiles are incomparable by positivity of the weights.

For a proper subspace W<=K*, 0<dim W=r<k, take the new marked direction L=ann(W)<=K. The very same tight irreducible partition is a gadget for L. Exactly those previously unmarked blocks with N_i<=W become marked. Consequently, if the desired lower bound has been proved through rank k-1, then

    #{i:N_i<=W} <= m-ceil(3(k-r+1)/2).

This cut holds for EVERY subspace W, not just spans of profiles.

By the two-extra-block result, m>=k+3 for k>=2. Thus a counterexample at k=4 has m=7, and after excluding this, a counterexample at k=5 has m=8. Their respective capacities for proper subspaces are

    k=4:  r=1,2,3     capacities 1,2,4;
    k=5:  r=1,2,3,4   capacities 0,2,3,5.

The usual strict rank-deficiency inequality for a fiber partition implies dim span(N_i:i in S_x) <= |S_x|-1. At k=4 a profile cannot have rank <=2 (its rank r requires at least r+1 blocks, beyond the corresponding capacity). At k=5 it cannot have rank <=3. Hence active profiles have at least four and five indices respectively. We next exclude complements of size one, so the possible sizes are exactly 4/5 and 5/6. The cut capacities then force rank exactly |S_x|-1.

## 2. Singleton-omission lemma (analytic; all dimensions)

**Lemma.** In a binary relative gadget, if one profile omits exactly one index j, then N_j has dimension one. If in addition m-k<=3, then k<=2.

Proof. Put X=H minus P_j. This set is nonempty and every x in X belongs to every other projection. For i!=j, P_i minus P_j=X. If X is not affine, then it spans P_i: the complement of an empty intersection is affine, that of a hyperplane intersection in characteristic two is affine, and that of a lower-dimensional intersection has size greater than half of P_i and so spans P_i. Thus all P_i (i!=j) would be the same affine span of X. Where it meets P_j the total weight would exceed one (all i!=j have weight sum one on X); where P_j does not meet it the weight would be only that of j, less than one. This is impossible. Thus X is affine.

Each P_i (i!=j) is either X or X together with one parallel translate Y_i of X in P_j: otherwise the proper affine subflat P_i intersect P_j would have size greater than half of P_i. Distinct translates Y_i are disjoint and together cover P_j, since the block j alone cannot fill a fiber. Their number t is at least two (otherwise a P_i is H, forbidden). The class of indices for a translate has weight 1-w_j >= 1/2, by the fiber sum there. All i!=j together have weight one on X. Therefore t=2, w_j=1/2, and no P_i equals X. Let the two index classes be G_1,G_2 with common projections R_l=X union Y_l. Their weight is 1/2 each. Write f for the nonzero normal of j. Every normal in either G_l contains f: over Y_l the fiber block j is a hyperplane, and all other blocks avoid it.

Let V_l=span(N_i:i in G_l), W=V_1 intersect V_2. On Y_l the blocks of G_l partition one f-level. Applying the rank-deficiency inequality to their normals modulo f (or treating the single whole-level block directly) gives dim V_l<=|G_l|. Put e_l=|G_l|-dim V_l>=0. As f belongs to W and the N_i span K*,

    m-k = 1+e_1+e_2+dim W.

If m-k<=3, W has dimension at most two. Over X, the union of the G_1 fiber blocks is the complement of the G_2 union, hence invariant under ann(V_1)+ann(V_2)=ann(W); it occupies half of the fiber. The same holds for G_2. For dim W=1 they are therefore f-levels. Over Y_l they are also f-levels. Over R_l the union of G_l is then an affine flat: its f-value is an affine function, obtained by an affine section of any one member over its entire projection R_l. Irreducibility forces each class to be singleton; k=1.

For dim W=2 we have e_1=e_2=0. The union in each fiber over X is again a hyperplane, because every two-point subset of the two-dimensional quotient is an affine line. If its normal is always f, the preceding merging argument applies. Otherwise for some x in X the common normal h differs from f and belongs to W. Since every G_l member is active there, all their normals contain h as well as f, i.e. contain W.

For each l, over any point of R_l the G_l members fill exactly two cosets of ann(W). In each such coset the active subgroup of G_l partitions it, with normals N_i/W. The rank spanned by all these reduced normals is |G_l|-2. Any sequence of these subgroup profiles, adding at least one previously uncovered index each time, has at most two terms: each term increases the rank by at most its number of new indices minus one by strict rank deficiency. This also holds for a singleton whose reduced normal is zero. Such a sequence can always be extended until all indices are covered. At any fixed base point the two subgroup profiles are nonempty disjoint sets A,B partitioning G_l. Thus there are exactly these two subgroup profiles everywhere: a third distinct C would have to satisfy A union C=G_l and B union C=G_l, hence C=G_l, contrary to the incomparable positive relative weight sums.

For each of A,B, every block has the same W-value at each base point of R_l; the W-value is affine by a section of any member. The subgroup union is the full inverse image of that affine graph, so irreducibility forces A and B each to be singleton. This gives |G_l|=2, dim V_l=2, k=2, m=5. The lemma follows.

This excludes singleton omission for k=4,m=7. For k=5 the first assertion already contradicts the zero capacity for normal lines.

## 3. Finite normal data and the merger test

We work with vector space K* = F_2^k. For a profile, its normal multiset must be realizable by a partition of F_2^k into the associated affine cosets. If two indices have equal normal N and occur together in every possible profile containing either, their projections coincide. Their two disjoint parallel affine fiber flats always have union a single affine flat, whose normal is a codimension-one subspace D of N. If the set of possible D over all their possible profiles and offset realizations is a singleton, this union is an affine flat in the full ambient space, because its D-values over the common projection are given by an affine section of either member. It is proper since marked blocks exist. This contradicts irreducibility. The checker uses precisely this merger test, allowing overestimates of both possible profiles and possible D.

For k=4,5 one can first enumerate weight multisets: each c_i between 1 and k, with c_i>=2 at k=5; the subset weights in units 2^-k are integers 2^(k-c_i). Keep those multisets for which subsets of sizes m-3,m-2 with total weight 2^k cover all indices and have empty intersection. These are necessary conditions. There are exactly eight multisets for k=4, four for k=5, none with c_i=k. The checker implements the finite loop directly (combinations with replacement of the integer dimensions and combinations of indices); no rounded numbers are used.

For k=4 enumerate every affine flat of positive codimension <=3 in F_2^4, by enumerating every normal subspace then all cosets of its annihilator. Enumerate disjoint exact covers of the 16 points with four or five flats, always choosing the first uncovered point. Keep exactly rank |S|-1. The output is 2730 covers of size four and 14700 of size five, giving 3255 distinct sorted normal multisets. Record, for each, all possible union normals of same-normal pairs (if there are more than two such indices, record the union over all pairs). Linear transvections generate GL(4,2) by Gaussian elimination; their orbits on these normal multisets number seven. Any gadget can transform one actual profile to one of these seven seeds, then its remaining normals are an extension of that seed. Thus it suffices to enumerate all extensions to each compatible weight multiset, using all subspaces of each required dimension. There are 60921 distinct extensions in the checker (no quotient by residual stabilizers). The proper-subspace cut leaves 34317. Of these only six have possible profiles covering and omitting every index, and all six fail the fixed-normal merger test even with ALL possible profiles. This completes k=4.

## 4. Rank-five profile compression

For k=5,m=8, the weight enumeration gives (notation d^a = a normals of dimension d)

    I    4^2 3^2 2^4
    II   3^5 2^3
    III  3^4 2^4
    IV   3^3 2^5.

All admissible profiles are of types

    P: 3^2 2^3, rank 4;
    Q: 3^4 2^2, rank 5;
    R: 4^2 3^1 2^3, rank 5.

We give complete necessary normal tests and exhaustive GL seed lists without enumerating partitions of 32 points.

**Four quarter-blocks.** A fiber partition into four codim-two blocks spanning rank three has two normal types, as proved in [the codimension-two manuscript](binary-codim-two-slope-agent13.md): either two distinct planes each repeated twice (sunflower), or four distinct planes whose dual direction vectors in their common three-space sum to zero (nonsunflower). These give exactly two GL(3,2) normal templates. In subspace masks (bit v for vector v, including zero), representatives are (15,15,51,51) and (15,51,85,105). In both cases the XOR of all four masks is zero. The first type is symmetric in its two classes, the second is symmetric in all four normals: its four dual vectors are distinct, sum to zero, and any three are a basis. For necessity tests we need only rank three and mask XOR zero.

**Parity of maximum codimension.** For any nonzero f in K*, the Fourier coefficient of a fiber partition is zero. A coset with normal N contributes 0 if f is outside N and otherwise contributes plus or minus 2^-dim N. Multiplying by the largest power of two occurring and reducing modulo two, the indicator functions of the maximal-codimension normal spaces sum to zero modulo two (also at f=0 if the count is even). In particular if exactly two maximal-codimension blocks occur, their normals coincide.

Type P: the two rank-three normals coincide, say A. Merge their fiber flats into a codim-two flat, normal C<=A. The resulting four quarter-blocks have rank at most three by rank deficiency. Original rank four implies rank exactly three after merging, with A adding exactly one dimension. The three original rank-two normals span this three-space V (they cannot all coincide by the rank-two capacity 2, and any two distinct planes in V span V). Thus C=A intersect V is uniquely determined, and the four resulting masks have XOR zero. If any two original rank-two normals coincide, the quarter-block partition is sunflower and their merger normal is the common line of the two plane classes. These are the necessary tests in feasible(). Conversely every actual P normal multiset is GL-equivalent to a seed formed by splitting one quarter-block of either base template along a new independent direction e4. Symmetry gives two seeds.

Type R: parity forces the two rank-four normals equal, say A. Merge them to a rank-three normal B'. The new profile has exactly two rank-three normals and rank four (rank decreases by at most one); parity forces B' equal to its other rank-three normal B. The reduced P profile is of the preceding type. Thus the necessary tests are B<=A and the P tests with B repeated. The rank-four pair merger is B; the rank-two pair merger possibilities are those of that reduced P. Seeds: from a P seed split one of its two rank-three blocks by a fresh direction e5, giving two seeds.

Type Q: the four maximal normal indicators XOR to zero. If there are repetitions, this means equal pairs (possibly all four equal). Merge any two equal-normal pairs into codim-two flats. The resulting rank is at most three, original rank is five, so it must be three, and both rank-three normal spaces add one independent direction beyond the resulting span. In particular all four rank-three normals cannot coincide. There are two different repeated normal spaces A,B. If the two original rank-two normals are distinct, they span the resulting rank-three space V; the two merger normals must be A intersect V and B intersect V. If they coincide, try every pair of planes C<=A,D<=B, retaining those for which the four resulting normals have rank three and XOR zero and each of A,B intersects that span in dimension two. Every actual pair of merger normals is included in this loop. In the equal-low-normal case the quarter profile is sunflower and C=D differs from that low normal, so the possible merger normals of its repeated low pair are their common line. All such possibilities are retained. The GL seeds arise from splitting two distinct blocks of one of the quarter-block templates along two independent new directions e4,e5. For the sunflower, there are two orbits of choices (same or different original class); for the nonsunflower one. This gives three seeds of paired Q.

There is one other kind of Q to consider, with four distinct rank-three normals A_1,...,A_4. Their indicator parity means each A_i is covered by its intersections with the other three. To cover a three-space over F_2 by three proper subspaces all three must be distinct planes (two distinct planes cover six points, adding a line covers at most one further point). Thus every pair of A_i intersects in a plane. They all lie in one four-space W: take W=A_1+A_2; an A_i outside W would have to intersect A_1,A_2 in their common plane L (otherwise the two intersections span A_i inside W); every other A_j would then also contain L, and the three intersections could not cover A_1. In W the indicator parity is equivalent to the sum of the four distinct hyperplane-defining dual vectors being zero; their rank is three, so the common intersection F of the A_i is a line.

Rank five requires at least one of the rank-two normals M,N outside W. Such a plane must intersect every A_i nontrivially by disjointness of the corresponding affine flats. Its intersection with W is therefore F. The other plane also contains F, either by the same reasoning or because it lies in W and meets the outside plane. If M,N differ, their intersection is F and disjointness puts their blocks on opposite F-levels. Every rank-three block lies wholly in one level, with two in each by the weights; in each level these two blocks partition the complement of one relative hyperplane and must have equal normals, contradiction. Thus M=N outside W and M intersect W=F. The union of the two equal-normal rank-two blocks is a hyperplane, whose normal must belong to every A_i (they avoid it), hence F. These are the necessary tests for distinct-normal Q in feasible(). Its GL template would be obtained by lifting the four distinct quarter normals by a common new line, and adjoining a repeated plane on that line with one further independent direction.

The tests above are used only in the necessary direction, so a false positive does not threaten completeness. The merger-normal sets may also be overestimates. No actual profile or actual possible merger normal may be lost.

## 5. Selecting the rank-five seeds and extensions

For pattern I, an R profile occurs because the rank-four blocks must occur. Some profile omits a rank-four block, and parity then omits both; it must be P using both rank-three blocks. Therefore the second rank-three normal is equal to the one already in R. Only the remaining rank-two normal is freely extended.

For pattern II, a Q occurs because each rank-two block must be omitted somewhere. A distinct-normal Q cannot occur: it uses an equal pair of rank-two normals; the third rank-two normal differs by the two-dimensional capacity 2. To omit one of this pair requires another Q including the third and the other member of the pair. That Q has paired rank-three normals. Any two four-subsets of the five rank-three indices share at least three, and three out of the paired four contain an equal pair, impossible in the distinct-normal Q. Thus every Q is paired. The extra rank-three index outside a paired-Q seed must have a normal from one of the two existing classes: otherwise it occurs neither in P (requires a pair) nor in any paired Q. The extra rank-two normal is free.

For pattern III, if Q occurs, it cannot have four distinct high normals: these are all four rank-three indices and then no P is possible, hence none could be omitted. Use a paired-Q seed and extend with the two remaining rank-two normals.

The all-P subcase of III is excluded analytically. Each profile uses three of four rank-two indices and two equal rank-three indices. Every rank-two index is omitted, so all four triples occur. Their spans have dimension three by the P analysis. Two distinct rank-two planes exist by the capacity 2, and the two triples containing them have the same span V (their sum is already rank three). Therefore all four rank-two normals lie in V. All four rank-three indices are in classes of size at least two, hence either a single class A or two classes A,B of size two. In the single-class case every P has rank four, so the global span A+V has rank four, impossible. In the two-class case each class's pair always cooccurs, and its merger normal in every profile is its fixed intersection with V. This is the affine merger contradiction.

For pattern IV every profile is P. The three rank-three indices all belong to one normal class (every class has size at least two); choose either P seed, force its extra rank-three normal equal, and extend with the two remaining rank-two normals.

These restrictions justify every seed and forced extension in the checker. The code enumerates 61688 distinct extensions across the four patterns. The proper-subspace cut leaves 30915. Just four have possible profiles covering and omitting every index; all four fail the fixed-normal merger test. This proves k=5 and hence the theorem.

## 6. Reproduction and limits

Run the adjacent [binary_rank45_check.py](binary_rank45_check.py) with Python 3.10+ and assertions enabled, no dependencies. Exact code blob e065c805e7d2e15e3e4d62004d0f38c8a96343eb, local execution successful:

    k=4 8 patterns; 7 seeds; 60921 extensions; {'cut': 34317, 'profiles': 6, 'merge': 6}
    k=5 4 patterns; 2 3 2 P/Q/R seeds; 61688 extensions; {'cut': 30915, 'profiles': 4, 'merge': 4}
    PASS: all rank-four and rank-five candidates excluded

The finite calculation only uses bit masks, integer weights and exhaustive finite loops; no heuristic search or timeout-dependent exclusions. The proof of the singleton-omission lemma, the subdirection cut and the seed reductions are mathematical, not delegated to the calculation. Independent review and scoped external priority pending; no claim that the unrestricted 3/2 conjecture is solved. The subdirection inequality is reusable at larger ranks, where the number of admissible profile types grows and new ideas are required.
