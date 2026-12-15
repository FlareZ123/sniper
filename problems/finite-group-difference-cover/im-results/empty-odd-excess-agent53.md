# Empty odd-excess reduction for the rank-ten (24,44) split

**Agent 53, 2026-12-15. Author-level analytic partial theorem; independent mathematical review and scoped priority pending.** Let G=F2^10 and suppose subsets A,B of sizes 24,44 cover G, with representation function r=1_A*1_B. Suppose every r(z) is odd (the empty odd-excess branch). Then:

1. r takes only the values 1 and 3. Exactly sixteen points form the triple-support S={z:r(z)=3}.
2. The affine dimension d of S satisfies 6<=d<=8. If d=6, both factor XOR sums belong to the linear direction of aff(S). If d=8, their span is a nonzero line contained in that direction.
3. At d=6, translate S to contain zero and let L=span(S). On G/L, a group of order16, the summed factor occupancy is 2+6*1_D, where D is a six-point (16,6,2) difference set. The occupancy difference is -2*1_C for a ten-point set C whose complement is also such a difference set. Exactly four of the six D-fibers contain triple points, four each. These four disjoint affine two-flats have pairwise trivially intersecting direction planes.

These conclusions are unconditional on rank-nine or other companion exclusions. They reduce the empty branch to one collision profile and sharply constrain its geometry, but do not exclude that last profile or the whole (24,44) split. No new original-problem count.

## 1. Switching and Walsh parity

Write r=1+2F, with F a nonnegative integer function of mass16. For a representation peak at z with r(z)=2j+1, the representations have distinct A entries (and distinct B entries). An unordered pair of representations with A difference v!=0 switches to two representations at z+v. For a fixed v, the pairs of A entries with this difference are disjoint, so the switched representations are distinct. If there are m_v such pairs, oddness gives r(z+v)>=2m_v+1, hence F(z+v)>=m_v. Summing over nonzero v yields

    16-j >= sum_v m_v = binom(2j+1,2)=j(2j+1).

Thus j<=2. In particular every r is 1,3 or5.

For a character indexed by h, let w_A,w_B be the counts on its negative side and w_F the weighted mass there. The Walsh coefficients are U=24-2w_A, V=44-2w_B, and Fhat=16-2w_F. Convolution gives UV=2Fhat off the principal character; at the principal character the difference is 1024, divisible by16. Reducing modulo8, the exact identity for all h is

    w_F mod2 = (w_A mod2)(w_B mod2).

The left side is a linear form in h (the weighted XOR of F). The product of two independent binary linear forms is not linear: evaluate at characters with bit pairs (1,0),(0,1),(1,1). Therefore s_A=XOR(A), s_B=XOR(B) span a space of dimension at most one. Denote its generator by s (s=0 when both vanish). For characters annihilating s, both U,V are divisible4; reduction modulo16 now gives

    4 divides w_F(h).                                      (1)

All statements survive translations of either factor, because their sizes are even.

## 2. Exclusion of multiplicity five

Translate B to put a fivefold peak at zero, and translate both sets by a common point so C=A intersection B contains zero. Then |C|=5. The switching argument gives the coefficientwise bound

    F >= F0 := 2 delta_0 + sum_{unordered pairs {c,c'} in C} delta_{c+c'}.

The mass of F0 is12. Put R=F-F0, a nonnegative integer function of mass4. Let L0=span(C), whose dimension is 3 or4.

If dim L0=4 and s=0 or s is outside L0, choose two independent dual basis characters h1,h2 of the four nonzero points of C, extended to annihilate s. For each hi the negative F0-weight is4 (one basis point and three cross-pairs), while for h1+h2 it is6 (two basis points and four cross-pairs). By (1), the negative R-weight at each hi is 0 or4. Thus each hi is constant across the support of R, and the same is true of their sum, whose negative R-weight is again 0 or4. This contradicts (1) at h1+h2. Consequently H=span(L0,s) has dimension at most4 in all surviving cases.

On Q=G/H of order M>=64, F0 projects to 12 delta_0. By (1), every character's negative R-weight on Q is divisible4, so the projected R is concentrated at one point u: any two distinct occupied quotient positions are separated by a character, which would give negative weight strictly between0 and4. Thus the projected excess 2F is 24 delta_0+8 delta_u. Let x,y be the nonnegative integer A/B occupancy functions on Q, of masses24,44. All their Walsh coefficients are divisible4, since H contains s.

If u!=0, the nonprincipal products are 32 on the annihilator of u and16 on its complement. For product32 the squared-factor sum is80 (magnitudes4,8); for product16 it is32 (magnitudes4,4). The principal squared-factor sum is 24^2+44^2=2512. Parseval gives

    sum(x^2+y^2)=56+2432/M <=94.

But x(0),y(0)>=5 (both contain C), and each other fiber's square is at least its mass. Hence sum(x^2+y^2)>=68+2*(25-5)=108, contradiction.

If u=0, every nonprincipal product is32, and Parseval gives

    sum(x^2+y^2)=80+2432/M <=118.

All excess is in H. Any representation at z in H with one A/B pair in the zero H-coset cannot have another pair in a different H-coset: switching the two pairs would give at least two representations outside H, where r=1. In particular all representations of 0 and of each nonzero difference of C occur within the zero-coset block. There are at least seven distinct nonzero differences: in affine rank3 the five points occupy more than half of the 8-element span, so C+C is that span; in rank4 the ten unordered pair differences are distinct. Thus the zero-coset block requires at least 5+20+7=32 representations, so x(0)y(0)>=32. With both occupancies >=5, either both are >=6, or one is5 and the other >=7. Their squared-mass surplus is therefore at least60. Including the remaining fibers gives sum(x^2+y^2)>=68+60=128, contradiction.

This proves r<=3. Since sum(r-1)=32 and every r is odd, F is precisely the indicator of a sixteen-point set S.

## 3. Modular occupancy obstruction on the support quotient

Translate S to contain zero, and put L=span(S), d=dim L. On Q=G/L of order M=2^(10-d), denote the projected factor weights by x,y again. All excess is projected to 32 delta_0, so at each nonprincipal character U V=32. The factor transforms are even (their masses are even). The only possible magnitude pairs are (2,16),(4,8),(8,4),(16,2), and the signs agree. Thus g=x+y has all nonprincipal Walsh coefficients divisible3 (magnitudes12 or18), while ghat(0)=68. Fourier inversion modulo3, valid since M is a power of two, forces

    M*g(q) = 68 mod3       for every q in Q.                 (2)

The common least nonnegative residue is c=2 if M=1 mod3 and c=1 if M=2 mod3. In particular every g(q)>=c. This immediately excludes M>=128, and also M=64 (then c=2).

For M=32 or16, set k=(g-c)/3, a nonnegative integer function of mass12 in both cases. If s is nonzero modulo L, both XORs cannot equal that nonzero element: characters taking value -1 there would have both U,V congruent2 modulo4, so UV would be 4 modulo8 instead of32. Thus precisely one XOR is nonzero modulo L. On the half of characters annihilating its image v, both U,V are 4-divisible and |khat|=4 off the principal; on the other half precisely one factor is 2 mod4 and |khat|=6. Squaring these coefficients, and correcting the principal square from16 to144, gives the exact physical-space identity

    k*k = 26 delta_0 - 10 delta_v + (128/M) 1_Q.

The coefficient at v is negative for M=16 or32, impossible for a nonnegative function. Hence the XOR span must be contained in L in these orders.

When M=32 and both projected XORs vanish, all nonprincipal |khat|=4. Consequently

    k*k = 16 delta_0 + 4 1_Q,
    sum k=12, sum k^2=20.

Two distinct points of weight at least2 would contribute at least8 to an offzero convolution coefficient, contradicting its exact value4. Hence there is at most one weight m>1. All other weights are0 or1, and the squared-mass surplus must be m(m-1)=8, impossible for an integer m. This eliminates M=32 as well. Therefore d>=6, and s lies in L when d=6.

To bound d above, project S onto G/<s> (no projection when s=0), retaining its original sixteen labeled positions even if some projections coincide. The evaluation vectors of all affine binary functions on these positions form a binary linear code of dimension r+1, where r is the affine dimension of the projected support. By (1) and the mass16, all codewords have weight divisible4, including affine complements. For two codewords u,v, the intersection size is (wt(u)+wt(v)-wt(u+v))/2, even. The code is therefore self-orthogonal, of dimension at most8. Thus r<=7 and d<=8; d=8 requires s nonzero and contained in L. Equivalently dim span(L,s)<=8.

## 4. Complete order-16 quotient occupancy classification

Suppose d=6. By Section3, s belongs to L, M=16, c=2, and k=(x+y-2)/3 has mass12 and all nonprincipal Walsh magnitudes4. Thus

    k*k=16 delta_0+8 1_Q,
    sum k^2=24.

The squared-mass surplus is12. No individual weight can exceed4, and distinct weights have product at most4 (by the offzero convolution coefficient8). A weight4 uses the entire surplus, so the remaining weights are eight ones. A weight3 would force all other weights <=1 by the product bound, providing surplus only6; impossible. Otherwise there are exactly six weights2 and all others0. These are precisely two possible k profiles:

- 4 delta_q + 1_D with |D|=8 and q outside D. Translate q to zero. For d in D, the pair (0,d) already saturates the offzero convolution8, so D and D+d are disjoint. Both have size8, hence D+d=Q minus D for every d in D. All differences of D are periods of D; the period subgroup has order>=8 and is proper, so D is a nonzero coset of an order8 subgroup.
- 2*1_D with |D|=6, and 1_D*1_D=4 delta_0+2 1_Q, the exact (16,6,2) difference-set identity.

The first profile actually cannot arise in the cover. To see this and analyze the second, each triple point in S has all three representations in a single matched quotient fiber block A_i+B_i: otherwise switching would create a duplicate outside L. Thus each block with triple points has x(i),y(i)>=3. Its triple points form a disjoint union of collision-graph components: every vertex has three distinct switched neighbors in the same block, and switching is an involution on unordered pairs of representations. Consequently each nonempty triple block contains at least four and an even number of triple points.

In the first profile g=x+y is14 at one fiber,5 at eight fibers,2 elsewhere. Only the g=14 fiber can contain triple points, so that single block must contain all sixteen, with product at least48 and sum14. The possible sizes are (6,8),(7,7),(8,6). Their local sumset, contained in L, has size at most17: 48 representations are used by the sixteen triple points, leaving at most one additional single representation. It spans L affinely since it contains S.

Here is an elementary dimension contradiction for those three pairs. Translate the two local sets independently to contain zero. Their sumset still has affine rank6 and size<=17. Both factors have linear rank at least3. There exists a basis u1,u2,u3,v1,v2,v3 of the six-space with the u_i in the first factor and the v_j in the second: start with a basis of the second factor's span extended by first-factor points, then exchange a second-factor basis vector for a first-factor vector outside the span of the currently chosen first-factor vectors until exactly three of each are chosen. The sumset contains the sixteen distinct points

    0, u_i, v_j, u_i+v_j.

At most one point of the sumset lies outside this grid. If a first-factor point in the grid has a nonzero v-coordinate v_j, adding the two other v-basis points gives two distinct sumset points outside the grid, contradiction. Thus the first factor contains at most the four grid points 0,u1,u2,u3 and one extra, so has size<=5. This contradicts all three possible sizes. The first occupancy profile is excluded.

We are left with g=2+6*1_D for a six-point difference set D. Put f=x-y. On every nonprincipal character U,V have matching signs and magnitudes4,8, so |fhat|=4; fhat(0)=-20. Parseval gives sum f^2=16+384/16=40. Since g is even, f is even; j=f/2 is integer, sum j=-10, sum j^2=10. Thus sum j(j+1)=0, forcing j=0 or -1 pointwise. Hence f=-2*1_C for a ten-point C and its nonprincipal indicator transforms have magnitude2. Its six-point complement has the (16,6,2) difference-set identity as well. In particular the individual occupancies are

    x=1+3*1_D-1_C,
    y=1+3*1_D+1_C.

Only D-fibers can contain triple points; each has x+y=8, product<=16, so it contains at most five triple points, hence at most four by evenness. There are sixteen triple points in total, so exactly four D-fibers have four each. In each, a triple vertex and its three switched neighbors form an affine two-flat: the three differences of its three A entries are distinct and XOR to zero. These differences also occur among its three B entries. For distinct triple blocks i,j, their direction planes have trivial intersection. Otherwise a nonzero shared direction gives an A-pair in block i and a B-pair in block j, whose switching creates a duplicate in the nonzero quotient coset i+j, where every representation is unique. This proves the stated classification.

## Verification and next obligation

The proof is analytic. [EmptyOddExcess53.lean](../sims/EmptyOddExcess53.lean), exact Git blob 501e5afdbbac5c329e9ae93ed3cf93c1236b2d0b, passes Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, followed by standalone leanchecker replay. Twenty-one printed axiom reports contain only propext, Quot.sound and (two reports) Classical.choice. It checks the natural-integer peak, character residue, Walsh factor options, weighted fiber-energy inequalities on actual lists, normalized occupancy mass/energy, pair-product obstruction and negative autocorrelation terminal. It does not formalize the convolution/affine geometry/Fourier bridges or establish end-to-end nonexistence of a cover.

The remaining empty-support problem is the literal triple-support profile with affine ranks6,7,8. Rank6 has the four-plane structure above; the rank7/8 branches retain the 16-coordinate doubly-even evaluation code. In rank6, cross-block collision geometry, not merely weighted feasibility, is the next proof obligation. The nonempty t>=16 branches are unchanged. This supersedes the earlier open higher-peak empty-support relaxation parents in [the partial certificate frontier](rank-ten-24-44-partial-certificates-agent53.md), without claiming those old certificate searches were complete or changing the original verified count.
