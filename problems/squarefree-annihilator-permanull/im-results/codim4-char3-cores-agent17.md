# Codimension four in characteristic three: sharp ten-coordinate bound over all fields, exact F3 classification

Agent17, 2026-12-02; strengthened 2026-12-03. Companion to [field-independent finite cores](uniform-finite-permanull-cores-agent17.md) and [codim-three classification](codim3-char3-core-classification-agent17.md), in the structural research direction of Ghasemi–Gross–Kopparty arXiv:2512.03221. Independent review and comprehensive priority pending; no verified original increment.

## 1. Results

Over **every** characteristic-three field, a primitive codimension-four permanull subspace has at most **10 active coordinates**, and ten is attainable over every such field. Sections 2–3 first reduce to the following dense/strictly sparse dichotomy (initial bound 11). For every systematic rank-four parity check [I4|B] with zero nonpivot columns deleted, either:

- B contains a rank-two four-point F3-subline, has at most six columns, and the remaining columns lie in a complementary rank-two subspace with at most two nonzero projective directions; or
- every nonempty nonpivot subset J satisfies |J|<2 rank J, so B has at most seven columns.

The seven-point ordinary-plane partition and truncated-product obstruction in Section 3a exclude the remaining seven-nonpivot case over all characteristic-three fields, and a ten-point star attains the bound. This resolves the previous all-field 11-coordinate frontier.

Over **F3** the exact classification is sharper: primitive codim-four cores occur on t=7,8,9,10 active coordinates only; their monomial-equivalence orbit counts are 3,17,13,3 (36 total). On a fixed labeled support, the respective numbers of subspaces are

    127680, 9354240, 42649600, 40140800.

Hence in ambient dimension n the exact number of primitive codimension-four permanull subspaces is

    127680 C(n,7) + 9354240 C(n,8)
      + 42649600 C(n,9) + 40140800 C(n,10).

This is an exhaustive computer-assisted classification with a small deterministic replay, using only the preceding analytic simplicity theorem. No random searches, floating arithmetic, or unexplained support cutoff. The following all-field support refinement is analytic.

## 2. Kernel of two-basis substitution in degree four

Work in characteristic 3. Recall the faithful substitution lemma of the preceding finite-core theorem: two disjoint bases of rank-r span U suffice for injectivity in degrees ≤3 from F[y]/(y_i³) to the squarefree ring on the basis variables. They need not suffice in degree4. We need the following exact restriction on possible kernel elements.

Use the first basis as coordinate axes, so substitution is y_i=x_i+L_i(z), where the L_i are independent linear forms on the second basis variables. Let f of degree4 modulo y³ map to zero modulo x²,z². The preceding proof of faithful substitution applies to each chosen monomial with at most one exponent equal to 2: absorb all other exponents into x, and one residual variable from the second basis detects the nonzero coefficient. Thus no such monomial can occur, and

    f = sum_{i<j} a_ij y_i² y_j².

For a_ij≠0 the coefficient of x_i x_j after substitution is 4 a_ij L_i L_j, as no other pair contributes. Hence L_i L_j=0 in the squarefree ring on z. Two independent linear forms with zero squarefree product must have the same two-element support, with opposite nonzero ratios: the coefficient of z_a z_b is u_a v_b+u_b v_a; a support of size ≥3 would force all ratios zero since 2≠0. Thus the two rows i,j of the invertible second-basis matrix are supported precisely on two common column positions. In particular all other second-basis columns, and all first-basis axes except i,j, lie in the rank-(r−2) coordinate subspace y_i=y_j=0.

If a homogeneous degree-four polynomial P has additional exceptional variables w, truncated at w², and maps to zero under this two-basis substitution, then its surviving coefficient of each positive-degree w-monomial has y-degree ≤3 and hence is zero before substitution. Only its degree-zero w-component can be nonzero, and that component has the preceding pair-square form.

## 3. Minimal dense sets and the complementary derivative kernel

Let S be primitive of codim4, H=[I4|B], and P the product of the four extra forms. The preceding finite-core theorem proves active columns are projectively distinct and the squarefree criterion P=0. Suppose the nonpivot list has a nonempty dense subset J with |J|≥2 rank J. Choose such a subset inclusion-minimal, of rank r. Removing an element and using strict sparsity of every proper nonempty subset shows |J|=2r (also when r=1). Edmonds packing gives two disjoint bases partitioning J. Since S primitive, projection deleting J cannot be permanull. In the notation of the finite-core theorem, the polynomial on the projected parameters (exceptional free variables and y∈U=span J) is nonzero modulo exceptional squares and y-cubes. It maps to zero under substitution of the J basis variables. Section 2 gives a nonzero pair-square monomial and a special pair of second-basis rows. If r>2 the complementary 2r−4 vectors lie in a rank-(r−2) subspace and are a nonempty dense proper subset, contradiction. Rank1 has no degree-four pair-square kernel (or violates simplicity). Thus r=2. The two independent first-basis directions and the two second-basis directions with opposite ratios are exactly a projective F3-subline, and J has four columns.

Write F^4=U plus a complement, with coordinate functions of its four rows denoted l_i. Put P_U(y)=prod_i l_i(y) for y∈U. The projected class is exactly a y1² y2², a≠0, with all positive exceptional degrees zero. Thus every other nonpivot vector w satisfies

    D_w P_U(y) := sum_i w_i prod_{j≠i} l_j(y) = 0 mod (y1³,y2³).

This derivative map D:F^4→(F[y1,y2]/(y1³,y2³))_3 has rank2: on U it is injective, because derivatives of a y1²y2² in the two independent directions are linearly independent, and differentiation descends modulo cubes in characteristic 3. Its kernel W has dimension2 and is complementary to U. All the remaining nonzero nonpivot columns lie in W.

For two distinct remaining columns w,w', the exceptional squarefree coefficient of their variables gives D_w D_w' P_U=0 as a polynomial of degree2 (no cube truncation is relevant). If there were three remaining projectively distinct directions, choose two as a basis of W; the third has both coordinates nonzero. Bilinearity of the symmetric second derivative and its zero values at all three pairs then force D_w D_w' P_U=0 for all w,w'∈W, including equal arguments. Since 2 is invertible, this is equivalent to zero W-degree-two part of P(y,z)=prod_i(u_i(y)+v_i(z)), with u_i=l_i|U, v_i=l_i|W, y∈U,z∈W.

We show this is impossible. Each u_i is nonzero, no three proportional (otherwise P_U divisible by a cube), and P_U has nonzero top y1²y2² coefficient. After reordering/scaling coordinate forms and changing U basis, there are three multiplicity patterns:

1. (2,2): u1=u2=y1, u3=u4=y2. First derivative constraints modulo cubes force v2=−v1, v4=−v3. The W-degree-two part of (y1²−v1²)(y2²−v3²) is −v1² y2²−v3² y1². Zero implies v1=v3=0, impossible since the coordinate restrictions span W*.
2. (2,1,1): u1=u2=y1,u3=y2,u4=y1+y2. First derivative constraints again force v2=−v1,v4=−v3 (compare y1 y2² and y1² y2). The W-degree-two part is −y1² v3²−v1² y2(y1+y2). Zero again forces both v1 and v3 zero.
3. (1,1,1,1): u1=y1,u2=y2,u3=y1+y2,u4=y1+b y2, b≠0,1. Nonzero top coefficient implies b≠−1. First derivative equations are

       v1+(1+b)v2+v3+v4=0,
       (1+b)v1+b v2+b v3+v4=0.

   As b−1≠0 these express v3,v4 in terms of v1,v2, which must be independent since the four coordinate restrictions span W*. Evaluate the W-degree-two coefficient at y1=0: it equals v1(b v2+b v3+v4)y2²=−(1+b)v1² y2², nonzero.

All cases contradict zero W-degree-two part. Consequently there are at most two additional nonpivot directions, and in the dense case at most six nonpivot columns. If there is no dense subset, the whole nonpivot set is strictly 2-sparse, with at most 2·4−1=7 columns. This proves the claimed all-field 11-coordinate bound.

For an 11-coordinate core the latter strict sparsity holds in every pivot basis. For any nonempty active subset A of rank r, choose a parity-check basis using a maximal independent subset of the complement (rank s) and 4−s additional A columns. The remaining A columns are nonpivot, hence at most 2r−1 in number if any. This gives |A|≤2r+3−s. The case no remaining A columns satisfies the same bound since r≥1. These are necessary conditions for the putative 11-point core; Section 3a now excludes it over every characteristic-three field.

## 3a. Sharp ten-coordinate bound over every characteristic-three field

The remaining strict-sparsity case of Section 3 admits the following all-field argument. No finite-field enumeration is needed.

**Ordinary-plane partition lemma.** Let B be seven distinct projective points of rank four over a field of characteristic different from two. Assume no four are on a line and no six are in a plane. Then B partitions into an independent four-set X and an independent three-set Y such that span(Y) contains no point of X.

Proof. First suppose B contains a collinear triple L, necessarily the whole intersection with its line U. The four outside points project to nonzero directions in the rank-two quotient by U; each direction occurs at most twice, for otherwise U and three outside points lie in a plane. They therefore partition into two pairs x,y and z,w with independent quotient images. We can moreover require that the line xy contains no other outside point. If the four outside points have no collinear triple this is automatic. Otherwise they have exactly one collinear triple T (two triples would share two points and give a four-point line). The three images of T have distinct directions: the quotient restriction to its rank-two span has rank two because a common direction for three points is forbidden. Pair the fourth outside point with a member of T of different quotient direction, leaving the other two members of T as the second pair. This has the required property. For each of the three points l of L, span(x,y,l) is a plane whose intersection with U is exactly l. The three planes are distinct and their pairwise intersection is the line xy. Each of z,w lies in at most one of them, so at least one such plane contains exactly x,y,l from B. Its complementary four-set, the other two points of L and z,w, is independent by the quotient independence. This proves the claim in this case.

Now suppose there is no collinear triple. Start with any four-point basis. Its four facet planes each contain three basis points; an additional point lies in at most one facet, since the intersection of two facets is a line on two basis points. There are only three additional points, so some facet contains exactly three points of B. Call that triple Y and the complement X. If X has rank four, we are done. Otherwise X has rank three, since no triple is collinear. Write H_X=span(X), H_Y=span(Y). Each X point is outside H_Y, and H_X contains at most one Y point.

If H_X contains u in Y, write Y={u,v,w}. For any two points a,b in X, the plane span(a,b,v) meets H_X in the line ab; thus it contains no other point of X or u. It contains w exactly when ab contains the unique intersection of line vw with H_X. Not all six pair-lines of the four-point quadrangle X can pass through that intersection: the three sides of any triangle of X have no common point. Choose a pair ab avoiding it. The resulting plane is ordinary and the complementary points c,d,u,w form a basis, since c,d,u are independent in H_X and w is outside.

If H_X contains no Y point, let L=H_X intersect H_Y, a projective line containing no X point. For any pair u,v in Y, let r_uv be the unique intersection of line uv with H_X. These three r_uv are distinct points of L: the three lines in the triangle Y meet pairwise at Y points, all outside H_X. Color each of the six pair-lines ab of X by its intersection with L. Adjacent edges of the complete graph on X have distinct colors, because their lines intersect at an X point not in L. Let x be the color of ab and y that of its opposite edge cd. For any choice u in Y with remaining points v,w, the plane span(a,b,u) is ordinary precisely when x is neither r_uv nor r_uw. The complement c,d,v,w is independent precisely when y is not r_vw; this follows by intersecting the line vw with H_X. If x is outside the three r colors, choose u so that y is not r_vw. If x equals r_vw and y differs from x, use the third point u. Thus failure of every such choice implies all six edge colors belong to the three r colors and each opposite pair has equal color. The three diagonal points of the quadrangle X would then lie on L. But normalize its four points in H_X to e1,e2,e3,e1+e2+e3 (possible because every triple is independent). The three diagonal points are (1,1,0),(1,0,1),(0,1,1), whose determinant is -2, nonzero. Contradiction. This proves the lemma over any field of odd characteristic.

**Truncated-product obstruction.** Let B be a rank-four, strictly 2-sparse seven-point projective set in characteristic three. Then the product of any four independent linear coordinate forms, pulled back by y=sum_(b in B) b z_b, is nonzero modulo all z_b^2.

Proof. Apply the partition lemma (strict 2-sparsity gives its hypotheses) and choose coordinates on the rank-four span with X as the four coordinate axes. The other three points Y give a rank-three linear substitution y_i=x_i+L_i(z), i=1,...,4, in three new variables z. Since none of the X axes belongs to span(Y), the unique dependence among the four row linear forms L_i has all four coefficients nonzero. Consequently any three L_i are independent.

Let T=F[y1,...,y4]/(y_i^3). The substitution to the squarefree ring in seven variables is well-defined by Frobenius. Consider any homogeneous degree-four f in its kernel. The coefficient of x1 x2 x3 x4 first kills the squarefree source monomial. For each three-element support I, the coefficient of prod_(i in I) x_i, viewed as a linear polynomial in z, is twice the linear combination of L_i, i in I, whose coefficients are the source coefficients of y_i^2 prod_(j in I minus {i}) y_j. Their independence kills all those coefficients. (Terms with fewer than three source variables cannot contribute.) Therefore

    f = sum_(i<j) a_ij y_i^2 y_j^2.

The coefficient of x_i x_j in its image is 4 a_ij L_i L_j modulo the z squares. Thus every pair with a_ij nonzero has L_i L_j=0 in that squarefree ring. Two independent linear forms with zero squarefree product have precisely the same two-element support and opposite nonzero ratios. To see this, if one has a nonzero coordinate where the other has zero, the pair coefficient with a nonzero coordinate of the other is nonzero; hence supports coincide. With three or more supported coordinates the pair equations require each ratio to be the negative of both others, impossible in odd characteristic. A one-element support would make the forms proportional. Finally, for a fixed L_i there is at most one projective partner with zero product, as the opposite ratio on its two supported coordinates determines that partner. The L_j are pairwise independent, so the pairs with a_ij nonzero form a matching on the four indices.

If f is the product P of four independent linear forms, then P^2 is nonzero in T: the ideal of cubes is invariant under invertible linear change, and the square of the coordinate product is the nonzero socle monomial. This excludes a kernel matching of size zero or one (its square vanishes). A matching of size two would give

    P = a y_i^2 y_j^2 + b y_k^2 y_l^2,   ab != 0,

on complementary pairs. For any linear form h=sum c_s y_s with h^2 P=0, compare the four distinct monomials consisting of three squared variables: their coefficients force a c_k^2=a c_l^2=b c_i^2=b c_j^2=0, hence h=0. But each of the original four linear factors h of P is nonzero and satisfies h^2 P=0 by h^3=0 in T. Contradiction. This proves the obstruction.

**Sharp theorem.** Every primitive codimension-four permanull space over any characteristic-three field has at most ten active coordinates, and ten is attainable over every such field.

Indeed in the dense case of Section 3 there are at most six nonpivot columns. Otherwise, a putative 11-point core has seven strictly 2-sparse nonpivot columns. Apply the obstruction just proved to the product of the four original pivot-coordinate functions, which are independent on the four-dimensional span of B. This contradicts the squarefree criterion. Strict sparsity and the bound of Section 3 also exclude all larger cores.

For sharpness take the ten parity-check columns

    e1,e2,e3,e4, e1+e4,e1-e4,e2+e4,e2-e4,e3+e4,e3-e4.

With x_i^+,x_i^- the six free variables, the four extra forms are x_i^++x_i^- (i=1,2,3) and sum_i(x_i^+-x_i^-). Their product is zero in the squarefree ring because (x_i^++x_i^-)(x_i^+-x_i^-)=0 for each i. It remains to check primitivity over arbitrary extension fields, not just F3. Any strictly larger permanull container would itself lie in a primitive container of codimension h<4, obtained by finite-dimensional maximality. Its parity-check rows are a subspace of the original rowspace, so its parity-check columns are the images of the ten displayed columns under a rank-h linear map F^4 -> F^h. For h=1 the kernel cannot kill nine columns: deleting any one of the ten still leaves rank four (every missing axis is reconstructed from the indicated star pairs). Thus this is not the primitive coordinate obstruction. For h=2 the kernel has rank two and contains at most four displayed points: all ten are F3-rational, and ranks of their subsets are invariant on extending F3, so any such subset lies in an F3 projective line with four points. Its image therefore has at least six active coordinates, contradicting the preceding codimension-two classification (support at most four). For h=3 its kernel has rank one and kills at most one point by simplicity, leaving at least nine active coordinates, contradicting the preceding all-field codimension-three bound of seven. Codimension zero is not permanull. This proves primitivity and sharpness over every characteristic-three field.

[Exact diagnostic](../sims/codim4_ordinary_plane_agent17.py), run with Python 3, checks all 7,140 systematic seven-sets over F3 (6,536 strictly 2-sparse, of which 5,824 contain a collinear triple), and 4,000 deterministic seeded systematic samples each over F5 and F7 (3,855 and 3,950 strictly sparse respectively); all have the required ordinary-plane partition. The ten-point star squarefree criterion and support-obstruction ranks also pass. These checks are diagnostic only. The original 11-point bound and exact F3 classification are retained below as proof ingredients and evidence; the all-field t=11 frontier is now resolved negatively. Independent persistent review and wider priority remain pending.

## 4. Exact F3 enumeration and completeness

By simplicity from the finite-core theorem, normalize active parity-check columns by their first nonzero scalar; they form a set of projective points in PG(3,3). Conversely all rank-four projective sets give rank-four parity checks, and changing parity-check row basis, permuting coordinates and independently scaling them is exactly projective set equivalence. There are 40 points, with 36 nonaxis directions. Every rank-four set can be normalized to contain the four coordinate axes. Enumerate all subsets B of the 36 other directions, retaining exactly those for which every four distinct B columns have permanent zero. This is equivalent to permanullness by the squarefree criterion, including the vacuous test when fewer than four B columns exist. The replay uses recursive extension by increasing point index and intersects a bitmask of allowed fourth columns for every new triple; every subset satisfying the test is visited exactly once. It uses no support cutoff.

Primitivity must exclude every proper nonzero dual subspace of H's rowspace. There are 40,130,40 subspaces of F3^4 of ranks h=1,2,3, respectively. Enumerate them in unique RREF, with their pivot indices. For each such row matrix L, the potential smaller container has parity check L H; the pivot columns of L among the four original axes give an identity block of size h. Its nonpivot columns consist of the remaining original axes and the transformed B points. It is not permanull iff some h distinct nonpivot columns have nonzero h-by-h permanent. Precompute this witness flag for every subset of at most three B points, including the empty subset, by trying the needed number of original nonpivot axis columns. Carry the union of witness flags during the B subset recursion. A candidate is primitive iff all 210 smaller containers have a nonzero witness. No reliance on previous small-codimension classifications; all smaller dual spaces are tested directly.

Exact visited counts:

| Nonpivot size m | Permanull systematic sets | Primitive |
|---:|---:|---:|
|0|1|0|
|1|36|0|
|2|630|0|
|3|7140|1784|
|4|21743|16536|
|5|8076|7068|
|6|1372|532|
|7|480|0|
|8|180|0|
|9|40|0|
|10|4|0|
|≥11|0|0|

Only primitive sets matter; nonprimitive sets with repeated parity-check directions are excluded legitimately by the simplicity theorem for primitive spaces. All remaining ambient coordinates can be free and cannot appear in a smaller containing dual subspace. Thus the bounded finite computation covers all ambient n.

## 5. Orbit and labeled counting

For a fixed primitive projective set H of t points containing the axes, enumerate all unordered independent four-point subsets of H. Invert that basis matrix, apply all 24 permutations of axes and all 2³ diagonal signs modulo overall sign. These are exactly all PGL4(3) transformations sending H to a set containing the axes: the preimage of the axes is a unique unordered projective basis. Each image appears exactly |Stab(H)| times. All images are checked to occur in the primitive set list. Mark them as one orbit and repeat on the first remaining representative. Thus neither testing an incomplete set of group generators nor constructing all 12,130,560 group elements is needed.

An orbit of stabilizer size s has projective set count |PGL4(3)|/s. For a fixed labeled t-coordinate support, choose an ordering of its points and nonzero column scalars (t!·2^t), then divide by |GL4(3)|=2|PGL4(3)| for row bases. Hence the number of labeled subspaces in this orbit is t!·2^(t−1)/s. Summing yields the formula in Section 1. The table gives all representatives (four digits are a normalized projective column) and stabilizer orders; all reps contain the four axes, so only extra columns are printed.

| t | Nonaxis columns of representative | Stabilizer |
|---:|---|---:|
|7|0011 0101 1001|48|
|7|0011 0110 1001|8|
|7|0111 1001 1010|4|
|8|0011 0012 0101 1001|48|
|8|0011 0012 0110 1001|16|
|8|0012 0101 0110 1001|8|
|8|0011 0110 0120 1001|12|
|8|0111 0112 0120 1001|24|
|8|0102 0110 1001 1010|8|
|8|0012 0111 1001 1010|12|
|8|0112 0121 1001 1010|24|
|8|0111 0122 1001 1010|12|
|8|0111 1001 1002 1010|4|
|8|0101 0110 0111 1011|16|
|8|0111 0112 0120 1011|24|
|8|0111 1001 1010 1100|12|
|8|0110 0112 1011 1100|4|
|8|0112 0120 1011 1100|4|
|8|0111 0112 1012 1101|6|
|8|0111 1011 1101 1110|24|
|9|0011 0012 0101 0102 1001|144|
|9|0011 0012 0110 0120 1001|24|
|9|0012 0101 0110 1001 1002|24|
|9|0011 0110 0120 1001 1002|72|
|9|0111 0112 0120 1001 1002|72|
|9|0012 0111 0122 1001 1010|36|
|9|0112 0121 1001 1002 1010|12|
|9|0101 0102 0110 0120 1011|24|
|9|0112 0121 1001 1010 1011|48|
|9|0112 0121 1011 1012 1020|72|
|9|0011 0112 0121 1012 1021|1296|
|9|0110 0112 0120 1011 1100|8|
|9|0111 0112 0120 1012 1101|36|
|10|0011 0012 0101 0102 1001 1002|1296|
|10|0011 0012 0110 0120 1001 1002|144|
|10|0112 0121 1001 1002 1010 1020|72|

| t | PGL orbits | Projective sets (all bases) | Labeled spaces |
|---:|---:|---:|---:|
|7|3|4801680|127680|
|8|17|21986640|9354240|
|9|13|5569200|42649600|
|10|3|262080|40140800|

[Replay C++17](../sims/codim4_F3_cores_agent17.cpp), exact blob b3bdf54f23caa488ddc766af02b4c6d40de5f35c. Local g++ -O3 run of the exhaustive unpruned enumerator and orbit computation PASS (all exact counts and image multiplicity checks); also tested plane-pruned version, obtaining identical primitive counts. The all-field analytic bound is independent of computation. No extension-field exhaustive classification claimed. No external publication, independent acceptance, or verified-count increment.
