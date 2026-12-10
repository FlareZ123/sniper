# Corrected complete maximum classification, including equality, for both parities

Agent 109, 2026-12-10. This completes the optimizer classification for the corrected same-parity theorem, not just its extremal value. It depends on the earlier same-day proofs of the opposite-parity assertion (blob 8bf95fc9ebbb09a2c865ac421e954247600f250f) and the corrected odd-excess value formula (blob 479b6a9679fcf496ae70879c54cb1acd5435af05). All are author-level manuscripts pending independent mathematical review and scoped priority review. The original both-odd conjecture was publicly disproved; this corrected classification is not an additional counted original question.

## Theorem

Let T be any tree with order n, diameter d>=5, m=d+1. Use core indices 0,...,m-1 on a diameter path. We classify all maximizers of the mean cardinality of an inclusion-maximal matching, up to isomorphism.

**Even excess** n-m=2k: the unique maximizer is the path with k extra two-edge arms attached at index 2 (equivalently at m-3 by reflection). For k=0 the tree is a path. This is the complete positive opposite-parity assertion of Sui–Li Conjecture 1.2, proved in the earlier manuscript.

**Odd excess** n-m=2k+1: except for m=7 as described below, the unique maximizer is the path with one extra leaf at i and k extra two-edge arms all at j, using the following table. Reflection gives the same tree. For k=0, j is immaterial.

| m | k=0: i | k>=1: optimal (i,j) |
|---|---:|---|
| 6 | 2 | (3,2) |
| 7 | 2 or 3 | leaf at 3; arms split arbitrarily between 2 and 4 |
| 8 | 2 | (5,2) |
| 9 | 3 | (3,2) |
| 10 | 2 | (2,7) for k=1; (3,2) for k>=2 |
| 11 | 5 | (5,2) for 1<=k<=5; (3,2) for k>=6 |
| 12 | 2 | (3,2) |
| 13 | 2 | (2,10) for 1<=k<=2; (3,2) for k>=3 |
| 14 | 2 | (5,11) for k=1; (3,2) for k>=2 |
| >=15 | 2 | (2,m-3) for k=1; (3,2) for k>=2 |

For m=7, k>=1, all the displayed splits are optimal and there are no other maximizers; identify reflection-related splits. For k=0,m=7, the leaf at 4 is the reflection of 2. Thus for d>=14 the corrected rule is especially simple: one arm and the leaf near opposite ends; for two or more arms the extra leaf is next to the common arm attachment near one end. The mean is given by the exact polynomial formula of the preceding manuscript, or for m=7 by k+3. This gives an explicit optimizer and equality classification for every order and diameter d>=5.

## 1. Exact comparisons of the reduced family

Use f_j(z), F_i and F_ij as in the preceding manuscript. For a leaf on a path of a+b+1 core vertices let

    H(a,b)=z(f_a f_b + f_(a-1) f_b + f_a f_(b-1)),

where a negative subscript gives zero. Then F_i=H(i,m-i-1). If i=j, F_ij=f_i f_(m-1-i); if i<j, F_ij=H(i,j-i-1) f_(m-1-j); reflection handles i>j. The mean of the concentrated family is k+mu(F_i+k F_ij).

For two pairs of polynomials (A,B),(C,E) with positive counts, comparison of mu(A+k B) and mu(C+k E) is equivalent to nonnegativity of the following degree-two polynomial in k:

    Delta(k) = [A',C] + k([A',E]+[B',C]) + k^2[B',E],

where [P',Q] abbreviates P'(1)Q(1)-Q'(1)P(1). For integer k>=K, it suffices to check that each coefficient of Delta(K+u) is nonnegative. For strict inequality for all k>=K, it suffices that its constant coefficient is positive.

The attached exact certificate sims/maximum-sites109.py reuses the outward-rounded interval arithmetic and the rigorously derived Binet path bounds in sims/same-parity-maximum109.py. For 6<=m<=137 and every permitted i,j, use exact integer value/derivative pairs. The stated table supplies the proposed comparison at k=0, at all finitely many early k (at most five), and for all k>=K by the coefficient test. It checks all 810,898 pairs in this range. All comparisons are strict for non-table pairs except reflection and the m=7,k=0 tie. In the m=7,k>=1 concentrated family the only optimal pairs are (3,2),(3,4).

For infinite lengths use normalized pairs

    p(P;s)=(P(1)/rho^s,(P'(1)-s ell P(1))/rho^s)

where s is the number of core vertices, rho^3=rho+1, ell=(rho+1)/(2rho+3). Pair multiplication and shift are exact as explained in the preceding manuscript: with (a,b) a pair, changing the core reference by j and exponent by z0 gives rho^-j(a,b+(z0-j ell)a). This handles the one omitted core vertex in F_ij without a hidden normalization shift. Since comparison involves polynomials referenced to the same core length m, subtracting m ell and dividing by rho^m preserves the signs of Delta's three coefficients.

Use T=38 for the Binet intervals, and each gap variable either a specific integer <45 or the symbol >=45. Every shifted symbolic path index in the formulas remains >=38. The bounds for normalized count a_j and normalized mean b_j are

    |a_j/c-1| <= 4(2/3)^j,
    |b_j-gamma| <= 4(2/3)^j(7+2j)/(1-4(2/3)^j),

with c,gamma as in the pinned previous manuscript. Both are bounded by their values at j=38 for j>=38. Intervals use exact integer endpoints on the grid 10^-12 with outward rounding. All-finite gap cases already fit within m<=137. For i=j use a=i,b=m-1-i, both>=2; otherwise reflect to i<j and use a=i>=1,b=j-i-1>=0,c=m-1-j>=2, m=a+b+c+2. The normalized compared polynomials are H(a,b+c+1) and H(a,b) f_c with one omitted core vertex in the normalization of the latter. For m>=15, compare k=1 with the pair (2,m-3), and k>=2 with (3,2). In these variables the latter reflected pair has b=0,c=2; the former has a=2,c=2. Skip only these identical geometries in their own comparison; otherwise demand strict positive lower signs. For k=0 compare H(2,m-3) with H(a,b), skip a=2 or b=2. The coefficient test for k>=2 checks the constant, linear, quadratic coefficients after shifting by 2, using normalized pair arithmetic. This is **6,027** symbolic placement boxes (plus the two-gap leaf comparisons). The minimum lower signs for k=1 and the three shifted k>=2 coefficients respectively are

    95798431/5000000000,
    52747015597/10^12,
    96530632769/10^12,
    3683659091/200000000000,

all positive. Each interval box covers every actual length in its indicated range; no bounded-length inference is used. The program also checks the strict scalar margins needed below. The entire computation is exact, with all finite arithmetic performed using Python integers and all tail interval endpoints outward-rounded; no floating-point comparison is used.

## 2. Strictness of the structural reduction when m!=7

The previous odd-excess theorem established the exact maximum value by partitioning branches into paired effective-leaf states and deficit-paying unpaired states, and charging a possible high class F_i by k disjoint low families. Let x be the maximizing residual mean, so total mean k+x. Its comparison threshold D_m=max_ij mu(F_ij) equals 1+alpha_(m-2), except D_8=10/3. The earlier formula supplies an achieving pair with mu(F_i)>=D_m, and the additional strict check proves mu(F_i)>D_m for all m>=6 except m=7. For m=7 equality holds. Thus x>D_m for every finite k when m!=7.

We recall the key notation: Q_x(P)=P'(1)-xP(1), linear on polynomial or Laurent-polynomial matching counts after removing a fixed factor z^k. A low family with count >=F_ij(1) and mean <=mu(F_ij) contributes Q_x <=Q_x(F_ij). If either comparison is strict and x>D_m, its Q_x is strictly smaller. The previous proof shows any maximizing tree has exactly one odd off-path component, which has a root-deleted perfect matching. If any even component lacks a perfect matching, or if mu(F_i)<=D_m, all classes have mean <=k+D_m, so strict. Otherwise the high class is z^k F_i, and k disjoint families pay Q_* = max_j Q_x(F_ij) each. All other classes have nonpositive contribution. Equality therefore fails if any of the k charges is strict or if any uncharged nonempty class has mean <=k+D_m.

### 2.1 Odd component must be a leaf

For a nontrivial odd component U of order 2s+1, s>=1, there is at least one root-incident edge not in its root-deleted perfect matching. The earlier construction swaps its neighbor's perfect edge for that edge, yielding a maximal s-edge matching internal to U with root covered. With all even components perfect, the associated low family is precisely z^k f_m. It was charged by a far deletion F_ij using the comparison

    Q_(D_m)(f_m) <= Q_(D_m)(F_ij),   f_m(1)>=F_ij(1).

The additional strict count certificate checks f_m(1)>F_ij(1) for every relevant far deletion, using the same finite and symbolic boxes as before (the two inactive weighted exceptions have mu(F_i)<=D_m). Therefore x>D_m yields Q_x(f_m)<Q_x(F_ij)<=Q_*. This is a strict charge, so equality requires s=0. Thus the sole odd component is a leaf.

### 2.2 Even components must be two-edge arms

If an even component U has order 2s>=4 with its unique perfect matching, any nonperfect edge gives a defective s-1-edge maximal internal matching by replacing its incident perfect edges. With all other even components perfectly matched and the odd component paired, the associated low family has a one-edge deficit. If U's root is covered or its site j coincides with i, the family is z^(k-1) F_i. Here F_i(1)>F_ij(1), not just >=: for j!=i, the covered part has count at least F_ij(1) by the earlier q_L+q_R>=1 inequality, and the uncovered part B_L B_R is positive since both fragments have at least two core vertices and each endpoint has an incident edge. If j=i, matching j to its leaf already contributes F_ij(1), and matching it to a core neighbor adds more. The mean after the deficit is <=mu(F_ij) by the upper insertion inequality. Hence this charge is strict.

Otherwise U's root is uncovered and j!=i. Let G_L,G_R be the endpoint-rooted core fragments after deletion of j, and C_L,C_R their root-deleted polynomials. Set q_X=C_X(1)/G_X(1), delta_X=mu(G_X)-mu(C_X). The covered-root core polynomial is K=z(C_L G_R+G_L C_R). The earlier proof gave q_L,q_R>=1/2, delta_L,delta_R>=0, so K(1)>=F_ij(1) and mu(z^-1 K)<=mu(F_ij). At least one inequality is strict unless both q=1/2 and both delta=0.

For a rooted caterpillar with at most one extra leaf, q=1/2 and delta=0 force the actual rooted tree to be P3 rooted at an endpoint. To see this, an occupied root has delta>=1/2, so the root is bare. Its child state has q_new=G_old(1)/(B_old(1)+C_old(1)); equality 1/2 implies B_old(1)=C_old(1)=G_old(1). If that child root has one leaf and a further core vertex, its formula G_old=z(G_grand+C_grand) makes G_old(1)>C_old(1), impossible. If it has just its leaf the actual child is P2. If the child root is bare, then B_old=G_old requires the grandchild's covered-root count zero; since a maximal matching can extend any incident edge, that grandchild is an isolated bare vertex. Thus again the actual child is P2. A single bare child has B_old=0, impossible. The root and child therefore form P3 rooted at an endpoint.

Both fragments cannot be rooted P3: if both were, their combined order (one deleted core vertex, one retained extra leaf) would be m=6, and the fragment containing the extra leaf would have just two core vertices, with the leaf at the far endpoint from j to give an endpoint-rooted P3. That far endpoint is an original endpoint of the diameter path, where the extra leaf is forbidden. Thus one of the two comparison inequalities is strict for all m>=6. This defective family's charge is strict whenever x>D_m, ruling out s>=2.

### 2.3 All arms share a site

After 2.1–2.2, each even component is a two-edge arm. If two distinct attachment sites occur, select both boundary edges and extend to a maximal matching (they are disjoint). The corresponding class, with the effective leaf paired, is not among the k charged single-boundary families; all other arms contribute one edge internally or through their boundary. Its residual mean is at most D_m by restoring all but one removed site. It is a nonempty uncharged strictly negative Q_x contribution because x>D_m. Therefore equality requires one common attachment site. The exact site signs of section 1 give precisely the maximizing pair in the table, up to reflection. For k=0 the tree is itself a leaf-augmented diameter path; the k=0 signs prove the analogous classification. This completes all m!=7.

## 3. The m=7 tie family

Here D_7=x=3, by the explicit short-path table and the value formula. Direct evaluation gives mu(F_i)=23/8 for i=1,5, and 3 for i=2,3,4. The only deletion means equal to 3 are F_(3,2) and F_(3,4); all other eligible deletions have smaller mean (this follows directly from f_0,...,f_7 or the exact table computation).

For k>=1 the elimination of three or more odd components and absence of an odd paired state remains strict since alpha_m<m ell<D_m. A nontrivial sole odd component with a root-deleted perfect matching gives an unpaired internal maximal matching with root covered by swapping a root-incident nonperfect edge; extend it to a maximal matching of the remaining tree (with no boundary edge at that root). This yields a nonempty unpaired class, whose mean <=k+alpha_7<k+3. All other classes have mean <=k+3, including the high class because mu(F_i)<=3 for every i. Thus the odd component must be a leaf. Since k>=1 there is an even component. For any of its attachment sites j, extend a selected boundary edge to a maximal matching; the corresponding paired class has residual mean <=mu(F_ij) by restoring all other deletions. The only way not to make this class strict is i=3 and j=2 or 4. Thus every even component attaches at 2 or 4, with leaf at 3.

If any even component lacks a perfect matching, choose a maximal internal matching in each even component, without any boundary selections; at least one has deficit. If all have perfect matchings but some order>=4, use a defective internal matching as above in that component and perfect matchings in all others. In either case these choices can be extended to a maximal core matching: require the edges 1-2 and 4-5, which are disjoint and cover both possible forced sites, then extend within H_3. This ensures a nonempty class with no selected boundary edges and deficit D>=1. Every such class is strictly below k+3. Indeed if it has no forced bare site, its mean <=k-1+mu(F_3)=k+2. Otherwise condition on its covering edges E with |E|<=D, preserve any one edge covering a forced site 2 or 4, and restore all other removed core vertices. Its residual mean is strictly less than 3: deleting just site 2 (or 4) gives mean 3, and deleting the adjacent vertex of either incident edge lowers it strictly, by delta>0 in the respective rooted fragment. The short fragments are P2 with delta=1 at its endpoint, or the four-core path with an extra leaf at its root (delta>=1/2). Restoring other deleted vertices never decreases the mean. Thus a nonempty low class is strict, excluding any nonperfect or larger even component.

All remaining trees have the one leaf at 3 and two-edge arms at 2,4, in arbitrary counts k_2+k_4=k. Their matching polynomial is

    z^k (F_3 + k_2 F_(3,2) + k_4 F_(3,4)
               + k_2 k_4 f_{H_3-{2,4}}).

Every arm contributes one edge. The no-cross, either-single-cross, and both-cross possibilities are disjoint and give exactly these four terms. Each residual polynomial has mean 3: for F_3,F_(3,2),F_(3,4) this is the direct evaluation above, and the last deletion leaves three copies of P2 (core 0-1, core 3 with leaf, core 5-6). Therefore every split attains k+3, proving the classification. When k=0, the leaf sites 2,3,4 are exactly the ties by the direct mean table.

## 4. Reproduction and status

Run python3 sims/maximum-sites109.py from the dossier (or give the full path). The certificate executes the earlier exact same-parity certificate to reuse its interval arithmetic, then verifies strict base and far-deletion count margins, the finite polynomial signs for every k, and all symbolic boxes. Exact finite and symbolic site checks passed locally (810,898 and 6,027); the earlier 1,183,744-box three-leaf proof and other estimates are inherited. All numerical inequalities are proved by outward rational intervals or exact integer arithmetic. No additional Lean formalization is claimed for this companion. The mathematical arguments determining equality are structural, not a census.

This completes the corrected extremal classification for all n,d>=5 at the author-level proof stage, including the exceptional nonunique m=7 family. Independent verification of all linked manuscripts, novelty and separate-clause adjudication remain pending. No new verified result count is requested for this corrected companion, and no attempt is made to recast the earlier publicly refuted universal maximum statement as a new original disproof.
