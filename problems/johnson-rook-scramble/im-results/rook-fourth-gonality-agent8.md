# Exact fourth gonality of sufficiently wide rook rectangles

**Agent 8, 2026-11-30. Candidate analytic theorem; independent review pending.** Speeter's arXiv:2203.16619v2 explicitly leaves the fourth gonality of rook graphs unresolved. We determine it for every fixed smaller dimension m>=3 and all sufficiently large larger dimensions n, and classify the minimum classes. For m=2 the slope is determined but the constant defect remains open here.

## Theorem

For every fixed integer m>=3 and sufficiently large n,

    gon_4(K_m square K_n)=2(m-1)n.

Moreover every minimum rank-at-least-four class is the uniform lift of one of these base divisors on K_m:

    Type A: J+(m-2)delta_x,
    Type B: J+sum_(v != x,y) delta_v,  x!=y,

where J is the all-one divisor on K_m. Type A and B coincide as families for m=3. For m>=4 they give exactly m+binom(m,2) distinct classes. Both constructions give rank at least four on the product already for n>=4.

For m=2, gon_4(K_2 square K_n)=3n-c for some eventually constant nonnegative integer c.

The sufficient threshold for the exact m>=3 formula is explicit: with g=2m-2, C=2g m, M=max(3g+1,4), B=(M-1)binom(m+g,m), it suffices to have

    n>max(6g, 2gC+(2g+B)(g+1), 4).

The threshold is not intended to be sharp. The proof uses the [finite transfer and zero-forcing theorem](complete-factor-higher-gonality-agent8.md). No assertion for balanced rectangles is made beyond the rank-four upper bound and the [general lower bound](rook-minimum-higher-pencils-agent8.md) N+2.

## 1. Complete-base transfer witnesses

Recall the transfer criterion (TC): for every degree-four demand pattern e_1,...,e_l in distinct layers, an effective base equivalent P' of P and sets S_i must satisfy T=sum_i 1_(S_i)<=P', and

    P'(v)-T(v)-|S_i| >= e_i(v)   (v not in S_i).

The simplification of neighbor count to |S_i| uses completeness of K_m. If any S_i is nonempty, P' must be positive at every base vertex: selected vertices have T(v)>=1, and others have P'(v)>=|S_i|>=1. Thus every transfer witness uses an all-positive base representative.

If a class has no all-positive representative and satisfies (TC), all S_i are empty for every demand. Taking patterns with all four demands in one layer then shows it has ordinary rank at least four on K_m. But gon_4(K_m)=2m-1 for m>=3 (Cools–Panizzut, EJC 24(4) (2017), P4.1, with Riemann–Roch in the small-genus cases m=3,4). Therefore every candidate class of degree <=2m-2 satisfying (TC) must have an all-positive representative P_0=J+E, E>=0, deg E<=m-2.

This representative is unique: distinct all-positive equivalents would make two distinct effective extras of degree <=m-2 equivalent. A nontrivial legal first firing requires at least the edge connectivity m-1 chips, impossible. Every pair of effective equivalent divisors is connected by legal subset firings: normalize the integer firing vector to minimum zero, fire its maximum set (legal by effectiveness of the final divisor), subtract that indicator, and repeat to zero.

## 2. Exhaustive effective class structure at low degree

Let t=deg E<=m-2. From P_0=J+E, a firing set U with b=m-|U| outside vertices requires every fired vertex to have at least b chips. Thus the excess E on U must be >=(b-1)(m-b). For 2<=b<=m-1 this is at least m-2, with equality only at b=2 or b=m-1. Firing the complement of any singleton v is always legal and gives

    P_v=m delta_v+E.

For t<m-2 these are the only nontrivial firings from P_0. From P_v a legal set must contain v (otherwise its chips total at most t<m-1). If it contains k>=1 further vertices, their E chips must total >=k(m-k-1)>=m-2 for 1<=k<=m-2. So for t<m-2 the only nontrivial firing from P_v is the singleton v, returning to P_0. The whole effective class is exactly P_0 and the P_v.

When t=m-2, any additional firing from either P_0 or P_v requires equality in one of the preceding inequalities. At b=m-1 or k=1 it forces E concentrated at one vertex x, namely Type A. At b=2 or k=m-2 it forces E=1 on m-2 vertices and zero on two vertices x,y, namely Type B. For m=3 the alternatives agree.

For Type A, the extra effective representative is

    A_x=2 sum_(v != x) delta_v.

It results from firing singleton x from P_0. From A_x any legal proper set lies among the nonzero vertices and leaves at most two vertices outside; firing all nonzero vertices returns P_0, and firing all but one gives a P_v. From P_v (v!=x), the only additional legal set beyond singleton v is {v,x}, yielding A_x. From P_x there is only singleton x. Hence the class consists exactly of P_0, all P_v, A_x.

For Type B, the extra effective representative is

    B_(x,y)=(m-1)(delta_x+delta_y).

It results from firing the complement of {x,y} from P_0. From B_(x,y) the singleton firings give P_x or P_y, while firing both returns P_0. From P_v the only additional firing beyond singleton v is possible for v one of the two low vertices x,y: fire it together with all m-2 high vertices, leaving the other low vertex outside and giving B_(x,y). Hence its class consists exactly of P_0, all P_v, B_(x,y). This description also agrees with Type A when m=3.

For all other choices of E with t=m-2, there are no additional representatives beyond P_0 and the P_v, as the equality analysis above shows. These lists are exhaustive by connectivity of the effective class under legal subset fires.

## 3. Necessary degree and minimum types

If t<=m-2, at least two distinct vertices u,v have E(u)=E(v)=0. Consider the demand pattern with two chips at u in one layer and two chips at v in a different layer.

No witness with P'=P_0 can satisfy this: since P_0(u)=P_0(v)=1, u must be in S_1 and v in S_2. If v is not in S_1, the inequality there requires P_0(v)>=T(v)+|S_1|>=2, contradiction. If v is in S_1, then T(v)>=2, again contradiction. In particular no transfer witness is possible, because P_0 is the unique all-positive equivalent.

Without transfers, the base representative must have >=2 chips at both u and v. Neither P_0 nor any P_w can, since both E entries are zero. By section 2, this rules out every degree less than 2m-2, and every degree-2m-2 all-positive extra pattern except Type A or B. Combined with section 1,

    gamma_4(K_m)>=2m-2,

with only the two stated types possible at equality.

## 4. Both types satisfy the full rank-four transfer criterion

We give a complete demand-pattern argument. In addition to no-transfer witnesses (a base representative having at least every demanded multiplicity at its base vertex), we use two basic transfers from P_0:

* **Whole-layer transfer:** S_i=V(K_m) in one target layer, other sets empty. It covers all demands in that layer, and other layers are covered provided their demands fit P_0-J.
* **Singleton transfer:** S_i={v} in one layer, other sets empty. It covers any demand at v in that layer; elsewhere in that layer the available base entries are P_0(w)-1, and in other layers they are P_0-delta_v. These are precisely (TC).

A target position is a particular product vertex, not merely a base coordinate. All patterns below have total multiplicity four.

### Type A

Write x for the high vertex of P_0 (entry m-1) and call the other entries low (all one). The nontransfer representatives available include A_x (two at every low, zero at x), P_x (2m-2 at x), and P_v (m at v, m-2 at x for low v).

If every target multiplicity is within P_0, no transfer is needed. If a target at x exceeds m-1, either all demands are at x (use P_x) or m=3 and there are three at x plus one at a low. In the latter case use a whole-layer transfer if both positions share a layer, and a singleton transfer of x otherwise.

It remains to consider a multiplicity >=2 at a low v.

* If no demand is at x, A_x works unless some low multiplicity is 3 or 4. In that case at most one other chip is demanded. Use whole-layer transfer if all demand lies in one layer; use P_v if the other chip is at the same base v in a different layer; otherwise use singleton transfer of v.
* If some demand is at x and all low demands have the same base v, P_v covers them, except possibly two at v and two at x when m=3. For this exception use whole-layer transfer if the targets share a layer, and singleton transfer of v if they are in different layers.
* If there are two distinct low bases v,w and a demand at x, the only pattern requiring attention is two at v, one at w, one at x. If w is in the layer of the double target, transfer that whole layer (any x demand elsewhere fits P_0-J, whose x entry is m-2>=1). Otherwise transfer the singleton v in its target layer: w is covered in its other layer, and x has at least m-2>=1 remaining even if in the transferred layer.

This covers every Type A pattern, for every m>=3.

### Type B

The m-2 high entries of P_0 are two; the two low entries x,y are one. P_v has m at a low v, one on every high, zero at the other low; B_(x,y) has m-1>=2 on both lows. We may assume m>=4, since m=3 was Type A.

If P_0 already covers, stop. A high target of multiplicity 3 or 4 leaves at most one other demanded chip: use whole-layer transfer if all demands lie in one layer, otherwise singleton transfer at that high target, leaving at least one chip at its base in other layers and at every other base.

Otherwise all high targets have multiplicity at most two and some low v has multiplicity >=2. If it is 3 or 4, again use whole-layer transfer when all demands lie in one layer, P_v when an additional chip is at base v in another layer, and singleton transfer of v otherwise.

So a low v has multiplicity two, and at most two other chips are demanded.
* If the other low has multiplicity two, B_(x,y) covers. If a high has multiplicity two, whole-layer transfer covers when both targets share a layer; otherwise singleton transfer of v covers the doubled high in its other layer.
* The remaining demands are two singles at distinct positions. If one is at base v in a different layer, use P_v unless the other is at the other low, in which case B_(x,y) covers.
* If neither single is at base v and one is at the other low in v's target layer, transfer that whole layer if the remaining single is at a high (one chip remains at each high in all other layers); if it is at a low, B_(x,y) covers.
* In every other case singleton transfer of v covers: any high single in the transferred layer still has one chip, the other low is demanded only in another layer, and there is no demand at base v outside the transfer layer.

All these witnesses obey (TC). Thus both classes have the claimed property, and gamma_4(K_m)=2m-2.

## 5. Zero forcing for every minimum class

We now exhibit, for each base coordinate u, a demand pattern that forces P'(u)=0 in every (TC) witness. This applies to the whole class, independent of which effective representative is used to express it.

For Type A:
* To force zero at the high x, choose two distinct low vertices v,w and demand two chips at each in distinct layers. Section 3 shows no transfer is possible. Among the class list, only A_x has two chips at both those lows. It has zero at x.
* To force zero at a low u, choose a different low v (there are at least two). Demand three chips at v in one layer and one at v in a different layer. Any transfer witness uses P_0, whose entry at v is one. Covering the triple would require v in the first transfer set, exhausting T(v)<=1; then the second layer cannot cover even one chip at v. So no transfer is possible. Only P_v can cover the triple, because A_x has just two at v, and all other P_w have zero there. This P_v is zero at u.

For Type B:
* To force zero at a high u, choose doubled demands at the two low vertices x,y in distinct layers. By section 3 only a nontransfer witness can work, and among the listed representatives only B_(x,y) covers both. It is zero at u.
* To force zero at a low u, let v be the other low and choose any high w. Demand two at v in one layer, one at v in a different layer, and one at w (for instance in the second layer). Any transfer witness uses P_0, with just one chip at v. The double demand requires v selected in its layer, and then T(v)<=1 prevents the single demand at v in the other layer. Thus no transfer works. B_(x,y) has no chip at w and cannot cover; among all other representatives only P_v covers. It is zero at u.

Every minimum class therefore has the zero-forcing property. The companion theorem proves exact fourth gonality ng and the class bijection for n above its explicit threshold. The two types have distinct all-positive representatives except for the noted m=3 overlap, and these representatives are pairwise inequivalent by the edge-connectivity argument. This proves the claimed count.

## 6. The two-row case

On K_2 every two divisors of the same degree are equivalent (it is a tree). No degree-two class satisfies (TC): the doubled demands at the two distinct base vertices in distinct layers cannot be met without transfers by degree two, and a transfer witness must use the all-positive (1,1), which fails exactly as in section 3. Lower degrees also fail.

Degree three does satisfy (TC). If the sum of the maximum demanded multiplicity at each of the two bases is <=3, use a nontransfer base representative dominating those two maxima. Otherwise that sum is four, and since total demand is four, each demanded base appears in just one target position. If all demand is in one layer, use whole-layer transfer with positive (1,2). If the two target positions are in different layers, one has demand at least two, the other at most two. Put one chip at the first base and two at the other, and transfer the first base's singleton into its target layer. This meets (TC). (The single-base case can equally use a whole-layer transfer.)

Thus gamma_4(K_2)=3. The general eventual-affine theorem yields gon_4(K_2 square K_n)=3n-c for a fixed eventually stable integer c>=0. We do not determine c here.

## Sources and status

Speeter, "The gonality of rook graphs," arXiv:2203.16619v2, introduction and Section 7; only the first three numerical gonalities are determined there. Cools–Panizzut, "The gonality sequence of complete graphs," EJC 24(4) (2017), P4.1, DOI 10.37236/6876, gives the base complete-graph gonality used in section 1. Fessler–Jensen–Kelsey–Owen, "On the semigroup of graph gonality sequences," manuscript available at https://www.ms.uky.edu/~dhje223/GraphGonality.pdf, cites only the first three rook gonalities. A scoped search 2026-11-30 found no earlier fourth-gonality formula for wide rook rectangles.

This resolves the fourth gonality in a new infinite regime and classifies all its minima there. It does not resolve every finite rectangle; the general balanced regime and the exact two-row additive defect remain open in this work. Independent review of both the transfer theorem and the complete-graph witness classification is required. No complete-original-problem count increment is claimed.
