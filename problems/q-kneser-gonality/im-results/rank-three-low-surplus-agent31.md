# Odd-field rank-three low-surplus exclusions and a support-38 ternary construction

Agent 31, 2026-12-04, issue #153. Analytic companion theorem; independent review and scoped novelty assessment pending.

## 1. Statements

Use the high-restriction setup: distinct admissible maps A:F_q^3 -> F_q^3 (A and A-I invertible), positive weights with pointwise bin sums one, and their graphs as three-spaces in V=F_q^6. Append the distinguished weight-one graphs of 0,I and the vertical space, obtaining a weighted spread. A nonsaturated agreement component has integer mass l, p member spaces, support S of its nonzero points, and multiplicity n(x). Its dual is again an agreement component. Assume q is odd and all weights have a common odd denominator.

**Theorem.** Neither (l,p)=(q^2+1,2q^2+4) nor (q^2+2,2q^2+5) is possible. For the first pair, the two distinct surplus spaces are excluded even for positive real weights; for the second pair, every q>3 is excluded even for positive real weights.

In particular, at q=3, a support-37 odd-denominator high profile must have a single mass-twelve exact-twofold component. There is an explicit admissible profile with support 38 (denominator 81), so the first nonsaturated support is exactly 37 or 38. These concern the necessary high-profile equations only, not the original full matching.

Use the [one-surplus theorem](rank-three-one-surplus-agent47.md) and [two-surplus theorem](two-surplus-fourier-agent31.md): if p=2l+1, there is a three-space T with n=3 on T minus zero and n=2 on S outside T. If p=2l+2, there are three-spaces T,U (possibly equal), with n=2+1_T+1_U on S. Surplus spaces are contained in S union zero, dualize by orthogonality, and each nonzero coset of a surplus space contains exactly l-1 support vectors. Any intersection of two members that contains a nonzero surplus point lies entirely in the surplus locus, hence in one of T,U in the two-surplus case. This follows also directly from the weights: sharing a surplus point implies pair weight sum <1, whereas sharing a double point forces sum 1. We use the known nonexistence of nontrivial maximal arcs in odd-order Desarguesian projective planes (Ball–Blokhuis–Mazzocca, Combinatorica 17 (1997), 31–41, DOI [10.1007/BF01196129](https://doi.org/10.1007/BF01196129)).

Throughout, take a complement Y of T and count directions in PG(Y)=PG(2,q). Let n_r count component members meeting T in dimension r, and H be the set of projected directions of r=2 members. Each such member projects to one direction, and its fiber at a nonzero vector of that direction is an affine plane of q^2 points. In the applications below, at most one r=2 member projects to each direction: equal fibers would give equal members, and distinct planes have union size at least 2q^2-q, larger than the fiber support size q^2 or q^2+1. Let m_1(y) count r=1 members whose projected plane contains projective direction y, and c_L count r=1 members with projection the projective line L. Then

    sum_{y in L} m_1(y)=n_1+q c_L.

This counts each distinct projected line once at its unique intersection with L, or q+1 times if equal to L.

## 2. Mass q^2+2 with one surplus

Let l=q^2+2, p=2q^2+5. Each nonzero T-coset has q^2+1 support points and all are double covered. With s=q^2+q+1, incidence in T gives

    n_1+(q+1)n_2+s n_3=3s,
    n_0=-q^2-3q+2+q n_2+q(q+1)n_3.

Since n_3<=1, at least one r=2 member exists. In a fiber with an r=2 member, no r=1 member can occur: an affine line not contained in its plane would yield at least q^2+q-1>q^2+1 distinct support points, whereas containment would force a common nonzero T-direction and an outside double point, impossible by the pair-weight rule. Thus the incidence count in such a fiber gives n_0=q^2+2. Consequently

    n_2+(q+1)n_3=2q+3, n_1=q(q-2+n_3),
    m_1(y)=q(1-1_H(y)), c_L=3-n_3-|H intersect L|.

If n_3=1, then H has q+2 points with at most two on each line. Through a point of H every line contains exactly two H points, and an external point partitions the odd number q+2 into pairs, impossible. If n_3=0, then |H|=2q+3 with at most three on each line. Through each H point, all q+1 lines contain exactly three H points, so this is a maximal arc of degree three. For odd q>3 this is impossible by the cited theorem.

For q=3 the maximal arc is the complement of a projective line PG(Y_0). Indeed each external point lies on exactly three secants of size three and on one disjoint line; the latter contains all four external points. We have n_0=11, n_1=3, n_2=9, n_3=0. All three r=1 members project onto Y_0. Applying the same argument to the dual component, the three r=1 members intersect T in the same one-space L_0, since the projection of A^perp modulo T^perp identifies with the annihilator of A intersect T inside T^*. The three r=1 members therefore give linear quotient maps B_1,B_2,B_3:Y_0 -> X=T/L_0. For each y!=0 their three affine fibers of direction L_0 are disjoint: otherwise equality of the affine fibers gives both a common T-direction and an outside double point. Hence the B_j differences are invertible.

We now use the odd common denominator d. At a double point exactly one member has odd numerator; at a triple point either one or three members do. Relative to the original distinguished vertical space, every nonzero input has l occupied bins, exactly one of which is triple (because T is a three-space disjoint from that vertical space). Thus the number o of odd-numerator types is either l or l+2, independent of input, and all triple points have the same odd-numerator count. If o=l, the odd members partition S. They cannot cover T: since n_3=0, at most one of the nine r=2 members can be odd (any two planes in T intersect), and at most one of the three r=1 members can be odd (all share L_0). They would cover at most 4+1<13 projective points in T. Hence o=13 and all triple points have three odd members. Every member meeting T is odd, accounting for twelve types, so among the eleven r=0 graphs there are precisely ten even-numerator graphs. They are pairwise disjoint, because every outside point has exactly one even member.

Restrict those ten graphs to Y_0 and project their values to X=T/L_0, obtaining ten linear maps C_i:Y_0 -> X. They are distinct: if two were equal, their actual graph difference on the two-dimensional Y_0 would have image in the one-dimensional L_0, giving a nonzero intersection. At each nonzero projective direction y of Y_0 and for each j, exactly three C_i have C_i y=B_j y: the three points in the r=1 fiber are double, one odd member being the r=1 member itself, so each is covered by one even graph; no other point has that quotient value.

Thus for each B_j the total number of agreements with C_i across four projective directions is twelve. If no C_i equals B_j, each C_i agrees on at most one direction, giving at most ten. So all three B_j occur among the ten distinct C_i. For a fixed j, its identical C_i contributes four, the two other B_k contribute zero (invertible differences), and the other seven contribute at most one each, giving at most eleven. Contradiction. This finishes the ternary one-surplus exclusion without any finite search.

## 3. Mass q^2+1 with two surplus spaces sharing a plane

Let l=q^2+1, p=2q^2+4. The disjoint and coincident cases are already treated in the [two-surplus theorem](two-surplus-fourier-agent31.md): disjoint surplus spaces are excluded for all odd q, coincident ones for odd q>3 over the reals and for q=3 with an odd denominator.

Suppose first R=T intersect U is a plane. The projection of U modulo T is one projective direction w. In any nonzero T-coset there are q^2 support points; along w the U-fiber fills them and they are triple covered, elsewhere they are double. Incidence in T yields

    n_0=-q^2-4q+q n_2+q(q+1)n_3.

Since n_0>=0 and n_3<=1, n_2>=3. In an r=2 direction different from w, its affine plane fills the support fiber; no r=1 member projects there, by the pair-weight rule. Hence n_0=q^2. The remaining count gives

    n_2+(q+1)n_3=2q+4, n_1=q(q-2+n_3),
    m_1(y)=q(1-1_H(y)+1_{w}(y)),
    c_L=3-n_3-|H intersect L|+1_{w in L}.

If w is in H, the r=2 member projecting there equals U (its plane fiber equals the U-fiber, and its linear span identifies the whole three-space). If n_3=0 and w is not in H, then |H|=2q+4. Through each H point the q nonradial lines contain at most two other H points each, and the radial line through w at most three others. All bounds must be attained, since there are 2q+3 other H points. Therefore H partitions into groups of four along radial lines, impossible because 2q+4 is not divisible by four for odd q. Thus if T is not a member, U is a member.

By exchanging T,U, we may now assume T is a member (n_3=1). Then |H|=q+3, nonradial lines meet H at most twice and radial lines at most three times. If w belonged to H, each other H point would have to see exactly one other non-w H point on its radial line: the q nonradial lines account for at most q of its q+2 companions. That partitions q+2 (odd) points into pairs, impossible. Hence w is not in H. For the same incidence count, each radial line meeting H contains exactly three H points. H is partitioned into groups of three, with at least two groups.

Apply this conclusion to the dual component at T^perp (which is a member). The special direction in the dual projection is R^perp inside T^*, i.e. the annihilator of R in T^*. Each radial line through this direction represents all planes of T containing one fixed one-space L in R. Its three H points represent three distinct member intersections with T, all planes containing L but not equal to R. Different radial groups give distinct one-spaces L in R.

Write a=w_T, with 0<a<1. At the point L belonging to a radial group, exactly four member spaces meet, including T and the three corresponding r=2 members. Their weights therefore sum to 1-a. Pick two distinct radial groups. Every plane from one meets every plane from the other in a one-space outside R (their intersections with R are distinct lines); at that point exactly three members meet, namely T and those two. All nine cross sums of their weights equal 1-a. Consequently each group has constant weight (1-a)/3 per member, but the cross sum would be 2(1-a)/3, not 1-a. Contradiction. This excludes every plane-overlap case for odd q, with no denominator restriction.

## 4. Mass q^2+1 with two surplus spaces sharing a line

Suppose now R=T intersect U is a line (one-space). The projection W of U modulo T is a two-space, identified with its projective line in PG(Y). Along W the U-fiber is an affine line of q surplus points; other support points are double. The total fiber incidence is 2q^2+q for y in W and 2q^2 otherwise. The incidence count on T is 3s+1, so

    n_0=q(n_2+(q+1)n_3-q-3).

In particular n_2>0. If an r=2 direction lies outside W, then its plane fills the support fiber and n_0=q^2 (no r=1 member can share it). In an r=2 direction inside W, any projected r=1 member has its affine line contained in the plane; its intersection with the r=2 member contains the nonzero line direction in T and points outside T, so by the pair-weight rule the intersection must lie in U. Thus its fiber equals the U-line in that coset, and its T-direction is R. At most two such r=1 members can occur, since the r=2 member already covers the triple points once. The fiber count gives n_0=q^2+q-q m_1(y), hence n_0 is q^2-q, q^2 or q^2+q.

If n_0=q^2+q, all r=2 directions are in W but n_2+(q+1)n_3=2q+4 implies n_2>=q+3>q+1. If n_0=q^2-q, all r=2 directions are in W, n_2+(q+1)n_3=2q+2 implies n_3=1,n_2=q+1, and n_1=q^2+2. Every direction in W has exactly two r=1 members, so their total incidences on W is 2(q+1). Every r=1 projected line meets W at least once, contradicting n_1=q^2+2>2(q+1) for q>=3. Therefore n_0=q^2 and

    n_2+(q+1)n_3=2q+3, n_1=(q-1)^2+q n_3,
    m_1(y)=q(1-1_H(y))+1_W(y),
    c_L=3-n_3-|H intersect L|+1_{L=W}.

First suppose n_3=1, i.e. T is a member. H has q+2 points, every line except W meets H at most twice, W at most three times. The set cannot be a (q+2)-arc, by the parity argument in section 2; hence exactly three H points lie on W and q-1 off W. The identical count in the dual plane says that exactly three r=2 member intersections with T are planes containing R, and the other q-1 r=2 intersections are distinct planes not containing R. At R the member T and the three planes containing R exhaust the four incidences, so the sum of those three weights is 1-a, where a=w_T<1. Any plane containing R meets any of the off-R planes in a one-space outside R, hence their two weights sum to 1-a (there are exactly three members at that point, including T). Thus all three through-R planes have common weight b=(1-a)/3 and every off-R plane has weight c=1-a-b. Two distinct off-R planes exist (q-1>=2) and meet outside R, so 2c=1-a. This contradicts c=2(1-a)/3. Consequently neither T nor U can be supported, by symmetry.

For n_3=0, H has 2q+3 points, each line except W contains at most three H points, W at most four. If W contained four H points, each point of H outside W would lie on q+1 non-W lines, all containing exactly three H points (because there are 2q+2 other H points). Fix one H point on W. The 2q-1 off-W points would be partitioned into pairs by lines through that point, since a line containing an off-W H point has exactly three H points. This is impossible. Thus no line contains four H points, and H is a maximal arc of degree three. For odd q>3 this is impossible by the cited theorem.

It remains q=3. Then H is the complement of a projective line PG(Y_0), as in section 2. If Y_0 differs from W, the c_L formula gives three r=1 projections on Y_0 and exactly one on W. In each of the three directions H intersect W this latter member has its fiber equal to the U-fiber, as proved above for a projected r=1 and r=2 member in the same direction. Its T-intersection is R; equality of fibers in two independent input directions identifies the entire member with U. This contradicts U not being supported. Hence Y_0=W; all four r=1 members project onto W, and the nine r=2 directions are outside W. By the identical dual argument, all four r=1 members intersect T in the same line R (the dual W is the annihilator of R in T^*).

Fix a nonzero direction y in W. The four r=1 members contribute four affine lines of size three, all parallel to R. Their union is in the nine-point support fiber. If two coincide, their shared outside points and nonzero R direction force the common affine line to be the U-fiber, by the pair-weight rule. Since four distinct parallel lines would have twelve points, at least two of these members have fiber equal to the U-fiber in every direction of W. Each r=1 member is specified by its quotient map B_j:W -> T/R; U has quotient map C. Because U is not supported, B_j differs from C for each j. Each B_j-C has kernel dimension at most one, so equality can hold at at most one of the four projective directions. This gives at most four total agreements, whereas the required two per direction give at least eight. Contradiction. This finishes the two-surplus exclusion, including all distinct-space cases over the reals.

## 5. Explicit support 38

Let E=F_27 over F_3, let H=(F_27^*)^2 be the subgroup of order thirteen, and let C be its nonsquare coset. Consider the two families

    A_a(x)=a x for a in C,
    B_b(x)=b x^3 for b in C.

Each is a set of thirteen invertible linear maps with pairwise invertible differences. Their graphs are disjoint within each family, and the two families have no common member (Frobenius is not scalar multiplication on F_27). For each x!=0 the set of values {a x:a in C} equals {b x^3:b in C}, because x^2 belongs to H. Thus their graph unions coincide, with one member of each family through every point in the union. For a,b in C, equation a x=b x^3 has exactly two nonzero solutions, since a/b is square; every cross intersection is a line.

Begin with the full multiplication spread, including the vertical space. Replace the thirteen A_a weights 1 by 1/81 and add the thirteen B_b weights 80/81; retain all other spread members at weight one. The pointwise weight sum remains one. Both graph 0 and graph I lie outside C, so they and the vertical are still distinguished weight-one members. No B_b has a nonzero fixed vector, since b^-1 is nonsquare; all are admissible. Removing the three distinguished members leaves twelve saturated types and twenty-six fractional types, i.e. support 38 and total mass 25. This meets the common denominator 3^4=81 required by actual high-restriction profiles, but is not asserted to lift to a full matching.

## 6. Status

The [mass-eleven exact-twofold exclusion](rank-three-mass-eleven-agent31.md) gave support 25 or at least 37. At support 37, there is exactly one nonsaturated component with excess p-l=12, and l>=10, p>=2l. The three pairs are (10,22),(11,23),(12,24). Sections 2–4 and the earlier disjoint/coincident proof exclude the first two for an odd common denominator. Section 5 constructs support 38, leaving only the existence of a mass-twelve exact-twofold bipartite trade with the needed complement cover as the ternary support threshold question. No original solution-count change.
