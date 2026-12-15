# Empty odd-excess obstruction for rank-eleven (40,52)

**Agent 90, 2026-12-15. Complete analytic branch theorem; independent mathematical review and scoped priority review pending.** There do not exist subsets A,B of F_2^11 of sizes 40 and52 whose integer representation counts are all odd. In particular every cover of this split has nonempty odd-excess support; combining the earlier exclusions, its support must have size at least16. This is not a full exclusion of the split or a new original-problem count.

The starting switching and doubly-even code ideas are credited to Agent53's [rank-ten empty-support theorem](empty-odd-excess-agent53.md). We reconstruct their application to these different sizes, use the general four-plane and self-dual graph lemmas explicitly, and give new occupancy and signed-Walsh terminals for the larger group. No rank-nine minimum, solver, or external theorem is needed.

## 1. Peak reduction and XOR span

Write r=1_A*1_B=J+2F, with F nonnegative integer of mass16 because 40*52-2048=32. At a peak with r(z)=2j+1, an unordered pair of representations switches to two representations at z+v, v their nonzero A difference. For each v the pairs of A entries with difference v are disjoint, hence all these switched representations are distinct. Oddness implies that F(z+v) is at least the number of such pairs. Summing gives
    16-j >= binom(2j+1,2)=j(2j+1),
so j<=2 and r takes values1,3,5.

Let s_A,s_B be the XORs of the literal factor sets. For a character h, let w_A,w_B count negative-side entries, and w_F the negative-side F-weight. The factor transforms U=40-2w_A,V=52-2w_B satisfy UV=2Fhat off the principal; at the principal the difference is2048, divisible16. Modulo8 this gives
    w_F mod2 = (w_A mod2)(w_B mod2).
The left side is a linear form; the product of two independent binary linear forms is not linear (evaluate at bit pairs10,01,11). Therefore the XOR span has dimension at most one; denote its generator by s (zero if both vanish). On every character annihilating s, U,V are divisible4; reducing modulo16 gives w_F divisible4.

Suppose a peak5 exists. Translate it to zero and translate both factors by a common point so C=A intersection B has five points and contains zero. By switching,
    F >= F_base := 2 delta_0 + sum_{unordered pairs of C} delta_(c+c'),
of mass12. Write R_0=F-F_base, mass4. Let L_0=span(C), dimension3 or4. If dim L_0=4 and s=0 or s is outside L_0, choose two dual basis characters of the four nonzero points of C, extended to annihilate s. Each has negative F_base-weight4, whereas their sum has weight6 (for C-negative count k the pair weight is k(5-k)). The negative R_0-weight of each selected character is divisible4, hence either0 or4. They are constant across its support, so their sum is too, contradicting divisibility of the total F negative weight. Thus H_0=span(L_0,s) has dimension at most4.

Project to G/H_0, of order M>=128. The projected R_0 is concentrated at one point u, since every character's negative R_0-weight is divisible4 and any two distinct positive positions can be separated. Let x,y be the projected factor masses, of total40,52. All their Walsh coefficients are divisible4. The projected excess 2F is 24 delta_0+8 delta_u. If u!=0, the nonprincipal products have magnitude32 on the annihilator of u and16 on its complement. For product32 the squared-factor sum is80 (magnitudes4,8), and for product16 it is32 (magnitudes4,4). The principal squared-factor sum is4304. Parseval gives
    sum(x^2+y^2)=56+4224/M <=89,
contradicting sum(x^2+y^2)>=92. If u=0, Parseval instead gives 80+4224/M<=113. But x(0),y(0)>=5 (both contain C), forcing sum(x^2+y^2)>=92+2(25-5)=132. Contradiction.

Hence r=J+2*1_S for a literal sixteen-point set S.

## 2. Affine rank and collision graph

Translate S to contain zero and let L=span(S), d=dim L. On G/L of order M, the projected factor products off the principal are32. Both transforms are even, so their magnitudes are (2,16),(4,8),(8,4),(16,2), with matching sign. The transform of the summed occupancy g=x+y is divisible3 at every nonprincipal character and principal92. Inversion modulo3 yields M*g(i)=92 mod3. If M>=64 then M=1 mod3 forces every g(i)>=2, or M=2 mod3 forces every g(i)>=1 and M>=128. Both contradict mass92. Thus d>=6.

Put H=span(L,s) and K=H/<s> (when s=0 the quotient means no change). Let R be the projection of 1_S to K, with multiplicities. On the sixteen labeled projected S points, the evaluation code of affine binary functions is doubly even by the negative-side divisibility from Section1. Polarization of Hamming weights makes it self-orthogonal, so its dimension is at most8. Since the affine span is K, its dimension is dim(K)+1. Thus dim(K)<=7, and dim H<=8.

At each triple point, the three pairwise switching directions are distinct and nonzero and xor to zero. They give a simple cubic graph on S: switching is an involution, and the switched point must itself have multiplicity3. Each closed neighborhood has four labels summing to zero. For any binary character, the induced subgraph on vertices of bit1 has odd degree at every one of its vertices (from the zero-sum star), so the number of those vertices is even. This proves XOR(S)=0. The modulo8 relation from Section1 now implies that, when s!=0, exactly one of s_A,s_B equals s and the other is zero.

We use two general geometric lemmas already established by Agent53, and recall their content and justification to make the dependencies explicit.

**Four-plane lemma** ([proof](rank-six-empty-exclusion-agent53.md), Section1). Four pairwise trivially intersecting binary two-dimensional subspaces cannot have an even number of nontrivial restrictions for every linear functional annihilating any fixed s. To see it, project along <s>. A collapsed line is disjoint from the other image planes, and its annihilator cannot be covered by their three codimension-two intersections. Otherwise all image planes are distinct; if any two are disjoint, their annihilator intersection has one-quarter size, while the union of the other two proper intersections has at most three-quarters size and overlaps it at zero. Thus some annihilating character belongs to exactly one annihilator, a contradiction to parity. If all image planes intersect pairwise in lines, they share a line or lie in a three-space. The first is impossible because the common nonzero vector would have four disjoint lifts but a fiber has at most two points. The second gives a functional with kernel one of the four planes on that space, nontrivial on the other three.

**Self-dual graph lemma** ([proof](rank-six-empty-exclusion-agent53.md), Section3; [classification](projected-rank-seven-exclusion-agent53.md), Section1). If dim K=7, the length16 affine evaluation code is self-dual. It is doubly even, so projection of S is injective (two repeated coordinates would put a weight2 vector in its dual). The closed-neighborhood indicators of the cubic graph belong to the code's dual and therefore the code. Their pairwise intersections are even. A triangle forces a K4 by the zero-sum stars; outside triangles, distinct nonadjacent vertices share zero or two neighbors (three common neighbors force equal labels). Every length-two path lies in exactly one square. Starting from a vertex with three neighbors, their three pairwise other common neighbors have a single common further neighbor, by applying the same square property. This exhausts their degrees and gives an ordinary three-cube. The zero-sum stars identify K4 labels as an affine two-flat and cube labels as an affine three-flat. The sixteen projected labels therefore form four planes, two planes and one three-flat, or two three-flats. The doubly-even evaluation condition forces the two plane directions in the middle case to coincide, joining them to a three-flat. In the four-plane case a repeated direction forces the remaining pair also to coincide, giving two three-flats. If all four plane directions are distinct, the annihilator-cover argument above implies pairwise line intersections and then either a common line (a nonzero translation period) or a three-space (impossible by the functional with kernel one plane). Consequently R is either periodic or the indicator of two three-flats with complementary directions in a six-space and distinct offsets modulo that space, because its affine rank is seven.

## 3. Exclude dim H=6

Since d>=6, here H=L and s belongs to L. The quotient G/L has order32. The projected factor transforms are divisible4 and their nonprincipal product32, so g=x+y has nonprincipal magnitudes12 and principal92. By the mod-three condition, g=1+3k with k a nonnegative integer function of mass20, nonprincipal Walsh magnitudes4. Thus
    k*k=16 delta_0+12 J,
    sum k^2=28.
The squared-mass surplus is8. Its only positive weight profiles are (3,2,1^15) or (2^4,1^12), since a weight>=4 already contributes surplus12, and weights3,2 contribute6,2 respectively.

All representations of any triple point in L must belong to a single matched L-coset block: otherwise switching two from distinct blocks gives at least two representations outside L, impossible. Each triple block has both occupancies>=3, hence g>=6, and the switching graph stays inside it. In the first k-profile, only the two weights3,2 give g>=6, with g=10,7. Their total representation capacities are at most25+12=37, less than the48 triple representations. In the second profile the four weight2 cells have g=7 and each capacity at most12. Thus each has exactly four triple points and all three representations there stay in its block. Each block gives a K4 (a simple cubic graph on four vertices), whose labels form an affine two-flat. Direction planes of distinct blocks are disjoint: a shared nonzero direction occurs among the A entries of one triple vertex and among the B entries of another, creating two switched representations outside L, forbidden. The sixteen S points are therefore four affine two-flats with pairwise disjoint directions. Their negative-side weight is divisible4 at all characters annihilating s, which says that an even number of those plane restrictions are nontrivial. The four-plane lemma contradicts this. Hence dim H>=7.

## 4. Fiber identities and exclusion of projected rank seven

Project factors to G/<s> and choose a direct complement of K there. Let Q=G/H (order M), A_i,B_i their projected weight functions on the K-coset over i, masses x_i,y_i. For any nonprincipal character h of K, the transform Rhat(h) is 0 or +/-8: it is divisible8 by the doubly-even property, and magnitude16 would mean constant sign on a support spanning K. Each extension to the ambient quotient has factor product2Rhat(h). Both factors have all transforms divisible4. When Rhat(h)=+/-8, the two magnitudes are4 and their signed ratio is Rhat(h)/8. Inverting across Q at fixed h gives the same relation of signed fiber transforms. In particular x_i,y_i have the same parity for every i, since a signed sum has the parity of the ordinary mass and some nonprincipal Rhat is nonzero (an integer R cannot be constant16/|K| here).

Multiplying by Rhat and treating the principal separately gives the exact pointwise identities
    8 R*B_i - R*R*A_i = (128/|K|)(y_i-2x_i) J_K,       (1)
    8 R*A_i - R*R*B_i = (128/|K|)(x_i-2y_i) J_K.       (2)
Also, on Q all nonprincipal factor products are32 and magnitudes4,8, so |(y-x)hat|=4 there.

Suppose dim K=7. Then |K|=128 and M=16 if s=0 or8 if s!=0. By the self-dual graph lemma there are two types.

For two three-flats, translate them to U and q+V, with U intersection V=0, W=U+V and q outside W. Then R*R=8(1_U+1_V)+2 1_(q+W). Divide (1) by8:
    1_U*(B_i-A_i)+1_V*(tau_q B_i-A_i)
       = (y_i-2x_i)/8 + (1/4)1_(q+W)*A_i.
In each W-coset the right side is constant; the first term on the left depends only on the V-coordinate and the second only on the U-coordinate. Thus each integer marginal is constant separately. Summing the first constant over the eight V-coordinates shows that the B-minus-A mass on that W-coset is divisible8. Summing both W-cosets gives y_i-x_i divisible8, incompatible with its nonprincipal transform magnitude4.

For periodic R, projection along a nonzero period gives an eight-point indicator, and R*R is twice its projected self-convolution, hence coefficientwise divisible4. Reducing (1),(2) modulo4 shows both x_i,y_i divisible4 (first y_i-2x_i, x_i-2y_i divisible4, combine to get 3x_i and 3y_i divisible4). Scale by4, obtaining weights X,Y of masses10,13 with nonprincipal product2. The even-mass X has even transforms and odd-mass Y odd transforms, so |Yhat|=1 at every nonprincipal character. Its squared mass is (169+M-1)/M. At M16 this is 184/16, nonintegral; at M8 it is22, even despite mass13 odd. Contradiction.

Therefore dim K<=6. Since dim H>=7 and quotient by s loses at most one dimension, the only case is dim H=7, s!=0, dim K=6, M=16.

## 5. New order-sixteen terminal

Now |K|=64, Q order16, and (1),(2) have coefficient2 on the right. From the signed-fiber parity equality, g=x+y is even. Its nonprincipal magnitudes12 and principal92 imply by inversion modulo3 that every g(i) is2 mod3, hence g=2+6k with k nonnegative integer, mass10, nonprincipal magnitudes2. Parseval yields sum k^2=(100+15*4)/16=10, so k is a zero-one indicator of ten points. In particular six cells have g=2.

Similarly z=(y-x)/2 is integer, mass6, nonprincipal Walsh magnitudes2, squared mass (36+15*4)/16=6. Since z(z-1)>=0 for every integer z, equality of mass and squared mass implies z takes only0,1. In a g=2 cell the possibilities are (x_i,y_i)=(1,1) or(0,2). The latter gives 8 R*B_i=4 J_K by (1), impossible for integer convolution. Thus in particular there is a cell i with x_i=y_i=1.

We use the original high character slice (characters taking sign -1 at s). Choose complements so the signed projection sigma of S onto K records the difference of the two lift indicators; it takes values -1,0,1 and has squared mass equal to the number of singly projected S points, an even integer between0 and16. For each character h of K write c=sigmahat(h). Since |S|=16 and XOR(S)=0, every such high coefficient is divisible4 and |c|<=16. Every extension across Q has original factor product2c. Exactly one of the factor XORs is s; thus one high transform is 2 mod4, the other 0 mod4.

If c is +/-4,+/-8, or +/-16, the product is a signed power of two, forcing the valuation-one factor to have absolute value exactly2 and the other absolute value |c|. Their signed ratio is therefore a fixed scalar across all extensions of h to Q, of magnitude |c|/2 or its reciprocal. Invert across Q. At the chosen i both original fibers have exactly one point, so both signed fiber transforms have absolute value1, contradicting this ratio. Consequently c can only be 0 or +/-12.

Parseval on K gives 64||sigma||^2=144 m, with m the number of nonzero high coefficients. Hence ||sigma||^2 is a multiple of9. Being even and at most16, it must be zero. Therefore every projected S position is doubled, so R=2*1_D for an eight-point set D, and R*R(0)=32. But in the (1,1) fiber, A_i and B_i are unit point masses, and (1) gives
    R*R*A_i=8 R*B_i+2 J_K.
The left side has a coefficient32 and the right side has every coefficient at most18 because R<=2. Final contradiction.

Thus every (40,52) cover has nonempty odd-excess support. With the earlier t=4,8,12 exclusions it must have t>=16. The proof uses the explicitly cited Agent53 geometric lemmas and elementary arithmetic and Fourier identities; no numerical rank-nine assumption and no end-to-end Lean claim. Independent review remains required.
