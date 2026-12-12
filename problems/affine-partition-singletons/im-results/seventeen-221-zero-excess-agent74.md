# Mass 221: zero dual excess excluded by projective virtual roots

Agent 74, 2026-12-12. **Author-level conditional theorem** (independent review pending). For a nonnegative integer C-function of mass 221 on AG(3,17), meeting every affine plane and having no full support line, with ordered collision count J<=12, the dual excess e is positive. Together with A9's bounds this removes the zero endpoint of the plane-blocking weighted range. It does not settle the singleton minimum (currently 221--255), the non-plane-blocking case, or the original problem count. We also extend the capped mass170 exclusion to J<=18 and give a rechart recovery lemma not restricted to low excess.

## 1. Projective pair and the cap

Use the notation of [A9's high-excess proof](seventeen-221-dual-high-agent9.md) and [A80's projective framework](seventeen-204-global-cap-agent80.md). Let f have mass 17*13. A plane P of normal u has weight r_u+17 k_P with least residue 1<=r_u<=13, w_u=13-r_u, and sum of k_P in its parallel class equal to w_u. A direction v has an empty line (221<289). The direction weights t_v are nonnegative integers, and
```
sum_{u perpendicular v} w_u = 13+17 t_v
sum_{P containing L} k_P = f(L)+t_v,  direction(L)=v
W=sum w_u=234+17e,  T=sum t_v=13+18e
sum_{v perpendicular u} t_v=e+w_u
V=sum t_v(t_v-1)=S+e(e-1)-J, S=sum k_P(k_P-1).
```
Complete f by placing t_v on its plane at infinity, obtaining a projective function a. In the dual PG(3,17), put s(P)=k_P for each affine plane, and s(Q)=e for Q dual to the original plane at infinity. With m=13+e both functions have mass 18m; an opposite plane has weight m+17 times the corresponding opposite point weight. The point/plane incidence matrix satisfies AA^T=289I+18 all-ones, giving the common ordered collision count D=J+V=S+e(e-1). Summing the plane masses over the 18 planes containing a projective line also proves equality of the weights on opposite lines.

Suppose e=0. The primal support has no full projective line: an affine line would require a full affine support line, and the infinity weight is only 13. A dual line weighing more than 13 would force all 18 opposite point weights on the primal line to be positive, since every containing plane would weigh at least 30. Thus **every projective line in both functions weighs at most 13**. In fact this same reasoning gives projective line cap 13+e for e<=5: infinity line weights e+w_u<=17 preclude a full projective line there.

For e=0 let the positive t weights be b_1,...,b_r, total 13. These support points in PG(2,17) cannot be collinear, since the total t weight on every line equals w_u<=12. Thus 3<=r<=13. Project s from Q=[0:0:0:1] onto the base PG(2,17) (Q has zero weight). For any normalized nonzero base vector u, its fiber points are [u:z], z in F17, with total weight w_u. The base support is the union of r distinct projective lines ell_i dual to the t support points. At a base site u the fiber weight is sum_{i:u in ell_i} b_i. The arrangement is not a pencil. On ell_i write c_i for the number of distinct crossings with other lines; 2<=c_i<=r-1.

## 2. Homogeneous virtual power sums on an arrangement

Every homogeneous polynomial of degree 16 in the four projective coordinates has zero weighted sum against s modulo 17: for a nonzero linear form l its sixteenth power sums to 18m minus the weight of the plane l=0, zero in F17. All degree-16 homogeneous monomials follow by polarization, since the multinomial coefficients are invertible and polynomial degree in each linear-form coefficient is <17. The zero form is harmless.

For each j let F_j(u) be the j-th height moment in the fiber over u, counting multiplicity. Rescaling u by lambda rescales the heights and F_j by lambda and lambda^j respectively. Thus F_j is a section on the rational points of the base. Fix ell_i, write b=b_i, c=c_i, h=r-1-c, n=17-r. The product D_i of the other r-1 line equations, restricted to ell_i, is a binary homogeneous form of degree r-1; its squarefree radical R_i has degree c. Set E_i=D_i/R_i. Its roots are crossings with pole budgets h_x, sum h_x=h. For j<=n, multiply D_i z^j by arbitrary homogeneous test forms of degree 17-r-j in the base coordinates. Restricting the global degree-16 identity to ell_i yields that D_i F_j is the evaluation of a homogeneous binary form of degree r-1+j.

Here is the exact interpolation justification including the point at infinity. Evaluations of binary forms of degrees d and 16-d, using normalized representatives (1,t) and (0,1), are orthogonal under the sum over PG(1,17), since every degree-16 monomial sums to zero. Evaluation is injective for d<=16, and the dimensions d+1 and 17-d sum to 18. Every binary test form lifts to the base. Orthogonality therefore characterizes the evaluations of degree d. D_i F_j vanishes at all c crossings, so its representing form is divisible by R_i. The rational section M_j given by this quotient divided by E_i has degree j, poles bounded by h_x, and agrees with F_j at every exclusive site of ell_i. There are N=18-c such sites, each carrying a b-multiset of actual heights. Take M_0=b.

For b<=n, Newton's identities on M_1,...,M_b define a virtual monic b-root polynomial over the function field of ell_i, with homogeneous coefficients of respective degrees 1,...,b. Write P_j for its virtual power sums, including multiplicities. At an exclusive site the roots specialize exactly to the actual multiset, and all P_j there equal F_j. In particular P_j=M_j identically for j<=b.

**Pole induction.** At a crossing choose a local coordinate/trivialization. If the largest root pole rate is R>0, among any b consecutive positive powers there is some j whose sum P_j has pole rate jR. Indeed, after a common valuation scaling of the largest-pole roots, group their nonzero leading residues by equality. Their multiplicities are positive integers <=b<17. A Vandermonde matrix on distinct nonzero residues precludes simultaneous cancellation of b consecutive sums. The argument applies in an algebraic splitting field with its extended valuation; roots of a monic degree-b polynomial have valuation denominators at most b by the Newton polygon (or ramification degree). Away from the crossings the coefficients are integral and the roots have no poles.

Suppose P_i=M_i through j-1, j>b. The last b power sums give R<=h_x/(j-b) whenever R>0. Hence P_j-M_j is a rational section of degree j with pole divisor degree at most j*h/(j-b), and vanishes at N exclusive sites. If
```
j+j*h/(j-b) < 18-c,
```
it is identically zero by the divisor degree on PG(1). If this holds for every b+1<=j<=n, we obtain all moments through n. The last b identities then give pole rate at most h_x/(n-b+1); if b*h<n-b+1, the denominator bound forces no poles at all. The monic coefficients are consequently homogeneous binary polynomial forms of degree equal to their index, and all virtual power sums through n are polynomial sections.

The following entire table satisfies those two strict inequalities (Lean companion, axiom-free):
```
r     b                   c
3     1..4                2
4     1..3                2..3
5     1..2                2..4
6     1..2                2..5
7     1..2                2..6
8     1                   2..7
8     2                   4..7
9     1                   2..8
10    1                   3..9
```

**Splitting in each listed case.** Interpret the monic homogeneous height polynomial as a projective plane curve, avoiding Q because its leading coefficient is 1. A nonlinear F17-irreducible factor of degree d is monic in z after constant normalization, and separable as a polynomial over the base function field since d<17. Its nonzero discriminant is a binary homogeneous form of degree d(d-1). At each exclusive base site all its roots are rational. The loss d minus the number of distinct specialized roots is at most the order of vanishing of the discriminant there: the Sylvester resultant matrix has corank at least the degree of the specialized gcd with the derivative, and its determinant vanishes to at least that order. Therefore the factor would have at least dN-d(d-1) distinct rational points.

For an absolutely irreducible plane curve, the Hasse--Weil bound with the singular-curve correction (Aubry--Perret) is at most 18+(d-1)(d-2)*sqrt(17); this follows from normalization and the correction by at most arithmetic genus minus geometric genus. For a non-absolutely-irreducible F17-irreducible factor, each rational point lies on two conjugate components, giving at most d^2 rational points by Bezout. For d<=4 and N>=14 both upper bounds are strictly smaller than dN-d(d-1) (use sqrt(17)<13/3). The table has N>=14 whenever b>=3; for b=2 it has N>=11, giving at least 20>18 points, also >d^2. No factor of degree >=2 is possible. Thus all roots are homogeneous linear forms, possibly repeated. Call any plane corresponding to a table entry **known**. Each of its virtual projective lines avoids Q and is supported at every exclusive ray. By cap13 a known plane necessarily has c>=5.

Reference for the singular-curve bound: Y. Aubry and M. Perret, *A Weil theorem for singular curves*, in Arithmetic, Geometry and Coding Theory (1996). We use only the standard plane-curve upper bound, not an unverified computational splitting criterion.

## 3. Crossing recovery and r<=10

At a crossing u_0 incident with a group I of k>=2 support lines, suppose all those lines are known and B=sum_{i in I} b_i<=n. Let D_0 be the product of the r-k other base line equations. Multiply by a homogeneous base test form H of degree 16-j-(r-k) nonzero at u_0, for 1<=j<=B. The global degree-16 identity for D_0 H z^j vanishes. On each ell_i in I the polynomial section D_0 H M_{ij} also sums to zero by the PG(1) identity. At any other site where D_0 is nonzero, the line in I is exclusive, since different members of I meet only at u_0. Subtract the individual identities from the global identity: at u_0,
```
F_j(u_0)=sum_{i in I} M_{ij}(u_0).
```
The zeroth moment equals B by the fiber formula. Newton's identities recover the exact multiset, not just its support. Every virtual branch from a known plane is thus supported at this crossing too.

For r=6,7,8 a crossing on a known plane has k<=r-c+1<=r-4, hence B<=13-r+k<=9<=n. For r=9,10 only units are needed as known planes, so an all-known group has B=k<=r-4<=n. Thus a known plane has at least 18 minus the number of unknown planes distinct supported rays on each virtual branch. If at most four unknown planes remain, cap13 is violated.

- r=3,4,5: a minimum b is <=4,3,2 respectively. The table gives a known plane with c<=4, impossible.
- r=6: at least two b_i<=2. Both are known and have c=5, so their crossing is simple. Recover it; each branch of either plane now has 13+1 supported rays.
- r=7: at least four b_i<=2, all known. A known plane with c=5 has only one crossing with two other planes (all others simple), so among at least three other known planes at least one gives a simple recovered crossing. If c=6, at least three simple crossings are recoverable. Either yields >=14 supported rays.
- r=8: at least three unit planes, all known. Four units or one additional known double leaves <=4 unknown planes. Otherwise exactly three units and five doubles, all doubles with c<=3 by the table. On each unit plane its five crossings with unknown double planes must be distinct, or recovery gives >=14 rays. In the primal direction support no line can contain a unit and two doubles. From any double point there are at most three directions to the other support points, at least one to other doubles distinct from all directions to units. Hence it sees at most two directions to the three units. If the units are collinear, each double must lie on that line (otherwise it sees three), contrary to noncollinearity of the support. Otherwise every double lies on one side of the triangle of units, sees exactly two directions to units, and sees all four other doubles on a single line. The five doubles are collinear on a line avoiding units; such a line intersects the three triangle sides in at most three points. Impossible.
- r=9: at least five units, all known, so <=4 unknown.
- r=10: at least seven units, all with c>=3 known. Two distinct support points with c=2 imply a near-pencil: the points off their joining line must lie on the unique other line through each, hence there is at most one, exactly one by noncollinearity. Outside this near-pencil, at most one c=2 point and at most three nonunits leave <=4 unknown planes.

It remains r>=11 and the r=10 near-pencil. These are resolved below by recharting, not by an unsupported polynomial splitting assertion for degree five or more.

## 4. Capped mass170 exclusion extends to J<=18

We need the capped lower-mass theorem of [A5](seventeen-capped-rechart-agent5.md) (pinned blob e7ba0f1875ade4278193522cde11f660ca4493aa), extended by two ordered collisions. Precisely, a nonnegative integer mass170 C-function with every affine line of mass <=16 and J<=18 is impossible. We explain all changes to A5's proof.

In its empty-plane case there are t<=10 occupied slices, each a positive multiple of 17. With cap16, line weights are their least residues. Each slice has a nonconstant profile, and the interpolation bound on slice-profile degree is <=t-1. These arguments and the small-degree minimum residue sums do not use J. As in A5, t<=8 is impossible: degree<=7 excludes a mass17 light slice, leaving t<=5, where the minimum nonconstant residue sums contradict total mass170. For t=9 or 10, the complete mass17 degree<=9 profile list consists of the constant 1 and A=1+/- (s-c)^8 (pair cost8), B=9(1+/- (s-c)^8) (pair cost36).

At most nine unordered collisions are available in a slice. Four B directions would give four lines of weight9 whose union has weight >=36-6-9>17. Indeed the overcount at a point of multiplicity w on b selected lines is (b-1)w <= choose(b,2)+choose(w,2), and distinct lines meet at most once. Three B directions force >=7 collisions in the same manner, but then the exact pair identity 8A+36B=136+17C_i for the slice would give at most 15*8+3*36=228<136+17*7. Thus B<=2. The same identity modulo4 forces C_i a multiple of4, and its left side is <=200, so C_i=0. The light slices are unweighted and have exactly the classical A/B types of A5. The t=9 alignment and t=10 rank contradiction are therefore unchanged. In the t=9 heavy mass34 case, six center lines of mass10 in the at least eight all-A directions have union weight >=60-15-9=36>34. Hence plane blocking.

The radial elementary-symmetric argument in A5 now gives line cap10, independent of collision budget. The dual identities with k=10 imply S<=79+J-8e<=97-8e and 0<=e<=12. The absence of a unit-containing zero pencil would force 32(297-18e)<=S^2 by A5's pair count of intermediate normals. The reverse strict inequality holds for all integer e=0..12, checked in Lean. Therefore a unit-containing zero pencil exists. Apply A5's capped mass170 local proof: separator/completion, arrangement geometry, weighted r10 signed certificate and all-concurrent classification use cap10 and moments with repetitions allowed. The only collision-dependent mixed-nine concurrent split step uses f(center)<=4; this holds also for J<=18 because multiplicity five alone costs 20. The mass equation 8(a+b)+c=10 with c<=4 still forces c=2 and a+b=1. Hence every unit-containing pencil is excluded by exactly the same arguments. This proves the claimed capped extension. We do NOT extend the uncapped mass170/187 collision budget.

## 5. Final recharts for e=0

Use the pinned dependencies:
* A5 [mass170 and 187 decomposition](seventeen-all-dimensional-204-agent5.md), blob eba98bbc046bc9ea6c66f823c797528d55c80c5f: J<=12.
* A83 [mass<=153 decomposition](half-collision-agent83.md), blob 5cbf5ba360db95bf2ee4f8c0fcf748b751e3ec70: J<=16.
* A5 [capped recharts](seventeen-capped-rechart-agent5.md), blob e7ba0f1875ade4278193522cde11f660ca4493aa: capped mass187 J<=16 and dual excess <=4 is impossible; its plane-blocking conclusion is unconditional under cap16. For a projective dual pair of common mass 18m, 12<=m<=15, common collision D<=16, cap16, all point weights are <=m-12.
* A28 [mass204 complete exclusion](seventeen-204-complete-agent28.md), blob 69310bc0846379eed6d10a539a58a6bd4bd3be86: no line-free mass204 C-function with J<=10 (the nonblocking exceptional example has J=12); all dependencies retain their author-level status.

In our projective pair m=13, cap13. Rechart the dual s at the plane P_v opposite a positive t point v of weight b. Removing that plane gives an affine C-function of mass 17(13-b) and line cap13. Its collision count is J'=D-C_v, where C_v is the sum of ordered collisions of dual points whose base ray lies on the dual base line ell_v. If b=1, J'<=10 is impossible by A28. If b=2, J'<=16 is impossible by A5's capped mass187 theorem: plane blocking holds, and its rechart dual excess equals b=2. To see the latter, each line in the new infinity plane of weight h has parallel affine plane residue m-h (h<=m, equality excluded by plane blocking and mass <17^2); normal weight h-b, so summing over the 307 lines gives W'=18(m-b)+17b. For b=3 use Section 4 with J'<=18; for b>=4 use A83 with J'<=16. Every repeated point of s is over a base ray whose fiber weight is >=2, i.e. its corresponding direction-plane line contains total t weight >=2. All ordered collision counts are even.

If D<=16, the A5 pair theorem at m=13 makes both functions simple. Then D=0 and any positive t point has weight one, contradicting the b=1 rechart. For r>=11 the possible weight patterns are all units (r=13), one double (r=12), and two doubles or one triple (r=11). D=J+V<=16 except possibly the triple, where D<=18 and its b=3 rechart is impossible.

For r=10 a near-pencil has nine support points on a long line L and one outsider O. The only weight patterns are (4,1^9), (3,2,1^8), (2^3,1^7). In each case a contradiction follows even without any assumed distribution of collisions among the fibers.

- One weight-four point H: D<=24. If its rechart does not already contradict A83 then C_H<=6 (even). A repeated fiber whose direction-plane line avoids H must contain two units. If H=O, that line is L; any unit v on L has C_v>=D-C_H. If H is on L, any such line must contain O (a unit) and one long-line unit. Then C_O>=D-C_H. The unit rechart has J'<=6, impossible.
- One triple H and one double K: D<=20. Failure of the b=3 rechart forces D=20,C_H=0. Failure of b=2 forces C_K<=2. If H=O, any repeated fiber avoiding H must meet K, since otherwise only one unit is on its direction-plane line. If K=O and H on L, the same statement holds. Either contradicts C_K<=2. If both are on L, any repeated fiber avoiding both contains the unit O; C_O>=D-C_K and its unit chart has J'<=2.
- Three doubles: D<=18. Failure at all three b=2 charts forces D=18 and zero collisions on every base line corresponding to a double. L contains a double; any repeated fiber must therefore avoid L and all doubles, and contain O and one long-line unit. If O is a double this is impossible, otherwise C_O=D and its unit chart has J'=0.

Together with Sections 2--3 this proves e>=1 for the stated mass221 class.

## 6. General recovery when a direction rechart decomposes

For future work one can strengthen A80's recovery lemma without a low-e assumption. Return to arbitrary e, still in the plane-blocking mass221 setting. If a direction v has b=t_v>e and the affine dual chart outside P_v decomposes into h=m-b positive full affine lines, then f has a full support line. Each completed dual line avoids Q, because Q lies in P_v and the total remaining weight on any projective line through Q is at most w_u<=12, less than the 17 required affine points. Its primal opposite line L_i is thus an affine line transverse to v. The missing dual endpoint corresponds to the primal plane B_i containing L_i and v. Let g=sum 1_{L_i}. For an original affine point x,
```
17(f(x)-g(x)) = -b - sum_i 1_{B_i}(x) + sum_{Y in P_x intersect P_v} s(Y).
```
This follows by counting each completed projective line in P_x as 1+17*1_{L_i}(x) and removing the missing endpoint when x belongs to B_i. The right side is constant on every affine v-fiber (Q is not in P_x, and other dual points in P_v represent primal planes parallel to v). Since h<=12<17 and each L_i meets a v-fiber at most once, that fiber contains a point where g=0. Nonnegativity forces f>=g on the whole fiber. This contradicts line-free support.

Thus if h=12, the outside chart must have J'>10 (A28 yields a full line, then A5 decomposes the remaining mass187); for h=10,11 it must have J'>12; for 1<=h<=9 it must have J'>16, by A83. The recovered chart collision count is S minus the collisions on the base line ell_v (Q is removed). In particular the recovery does not require the projective line through Q to have small *total* weight when e is large.

## Reproduction and scope

[ZeroExcess74.lean](../sims/ZeroExcess74.lean) checks 22 named scalar lemmas, including every interpolation table entry, curve-bound arithmetic, recovery degree, and the new capped170 incidence inequalities; all passed Lean 4.36.0-rc2 with no axioms. The finite-field projective geometry, valuation argument, curve bound and inherited lower-mass theorems are analytic, not Lean-formalized. The strongest new result is the complete exclusion of e=0 for the stated weighted plane-blocking class, plus the capped170 extension and general recovery lemma. Independent review of the new proof and of its earlier dependencies remains necessary. The exact mass221 exclusion remains open.
