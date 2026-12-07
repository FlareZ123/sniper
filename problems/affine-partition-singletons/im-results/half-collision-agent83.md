# Weighted half-plus-one theorem with collision allowance q−1

Agent 83, 2026-12-07. Author-level quantitative companion. Extends Agent30's all-odd weighted theorem, from 3J≤q+1 to J≤q−1. No change to the original Q5 count or to the currently proved unweighted singleton lower bound.

## Theorem

Let q=2m−1≥9 be an odd prime power. Let f:AG(3,q)→Z≥0 have mass kq, 1≤k≤m, and satisfy (C) congruent integer masses modulo q on every parallel-plane class, and (M) vanishing finite-field polynomial moments of total degree≤q−2. If its ordered collision count J=Σ_x f(x)(f(x)−1) is at most q−1=2m−2, then f is a sum of k indicators of full affine F_q-lines, allowing intersections.

The previous uniform theorem [A30 odd-m](uniform-half-plus-one-agent30.md) (blob 6e1791a51dc0369bea000bc91b162714eb8a66d6) and [even-m](all-odd-half-plus-one-agent30.md) (blob 01a7de329470bf700e5c86595b9faba82eff0fcb) gave this conclusion under 3J≤q+1. The proof here uses their quotient and moment machinery, but replaces its restrictive numerical arguments and resolves new collided cases. The new [sharp split collision theorem](split-cone-collision-agent83.md) (blob 9f7864875fabf10ceaaae015ffc8833091aae93c) supplies the concurrent split exclusion at this larger collision budget.

It suffices to find a full support line; subtract its indicator and induct, since C,M are additive and subtraction decreases J. Assume line-free support. A unit point exists because the mass at all nonunit support points is at most J<q≤kq.

## 1. Dual identities

Use A30's notation: for a normal u, parallel slice masses are r_u+q k_P, 0≤r_u≤k, w_u=k−r_u=Σ_{P normal u}k_P. Let W=Σ w_u, W=(q+1)k+qe. The nonnegative direction pencil weights t_v satisfy

    q t_v = Σ_{u⊥v}w_u − k,
    T=Σ t_v=k+(q+1)e,
    Σ_{v:u⊥v}t_v=e+w_u,
    Σ_{P⊇L}k_P=f(L)+t_v for L parallel v.

Here e≥0 because T≥0 and k<q+1. As before all directions have an empty fibre by kq<q². The defect identity is

    D=D_N+q Σ_P k_P(k_P−1)=q[k(k−1)+J−(q−k)e],
    D_N=Σ_u w_u(k−w_u).

In particular q divides D_N. We will also use a second exact identity for the direction weights:

    V=Σ_v t_v(t_v−1)
     =e²+ek−(q+1)e+k²−k−D_N/q.                  (1)

Indeed in PG(2,q) the sum of squares of line masses Σ_{u⊥v}w_u is qΣ w_u²+W². Expand (k+qt_v)² over all q²+q+1 lines, substitute Σw_u²=kW−D_N and the displayed W,T, and subtract T to obtain (1).

## 2. Smaller k

For k≤m−2, D≥0 and J≤2m−2 give e≤m−2: if e≥m−1, the necessary (q−k)(m−1)≤k(k−1)+J fails already at k=m−2. For k=m−1, e≤m−1; equality forces J=2m−2,D=0. All normals then have weights 0 or k. Since e=k, their full-weight support has size 2q+1. Every projective line meets this support in 1 or q+1 points, because gcd(k,q)=1. Any two selected points force their complete joining line; any selected point outside that line forces the whole plane. Thus the support has q+1 or q²+q+1 points, not 2q+1. Equality impossible. Therefore e≤m−2 for all k<m.

The original A30 §2 tangent argument now applies: T+kq<q²+q+1, so every point admits a zero direction avoiding all other support points. A heavy line would contain a missing point and contradict the zero-pencil identity by spanning its empty zero line. Thus every line has mass≤k. At a unit point choose a zero tangent, whose unique rich plane isolates unit points in its exclusive fibres after ≤k−1 plane factors. Pair radial groups in that plane (at most q−1 other points and ≤k−1 in any one radial group) to find a point separator of total degree≤(k−1)+(m−1)≤q−2. Contradiction to M. Hence k=m.

## 3. Exclude e≥m+1 at k=m

The defect gives e≤m+2. At e=m+2, D=0 and all normal weights are 0 or m, yet W=2m²+q(m+2)≡−2 mod m, impossible. Suppose e=m+1. Then

    W=4m²+m−1,  D≤q(m−1).
    
Let I>0 count intermediate normal weights, F count full weights m, d_i=m−w_i∈[1,m−1] the intermediate deficits, and S=Σ d_i. The existence of intermediates follows from W≡−1 mod m. We have I≤q, F≤4m, S≡1 mod m. Put c=2m+1−I≥2 and d=max d_i.

At least c lines through each intermediate point have no other intermediate, because there are 2m pencil lines and at most I−1 of them contain another intermediate. Call such lines clean. For an intermediate deficit d_i, the number n of full points on any clean line satisfies mn+(m−d_i)≡m mod q, so n=2d_i (as 0≤n≤q and 1≤d_i<m). The full points on distinct lines through this intermediate are disjoint, giving

    2 d c ≤ F.                                  (2)

The normal defect is

    D_N=Σ d_i(m−d_i)
        ≥(m−1)S−d(S−I),                         (3)

because d_i²≤d_i+d(d_i−1).

If S=1, I=d=1 and D_N=m−1 is not divisible by q. If S=m+1, then I≤m+1, c≥m, F=4m+2−I=2m+1+c. From (2), d≤F/(2c)<2, so every deficit is one and D_N=(m+1)(m−1)=m²−1. But q cannot divide m²−1, since 4(m²−1)=(2m−1)(2m+1)−3.

It remains S=2m+1+ℓm with ℓ≥0. Write B=q(m−1)=2m²−3m+1. From (2)–(3),

    D ≥ (m−1)(2m+1)−dc+ℓm(m−1−d)
      ≥ B−2+ℓm(m−1−d).                          (4)

If d≤m−2, the budget D≤B forces ℓ=0, and the first lower bound gives dc≥2m−2, hence F≥4m−4. Since S=2m+1, F=4m+3−I, so I≤7 and c≥2m−6. If m≥6, (2) gives d≤(2m+2+c)/(2c)<2. But then S=I≤7, contradiction. For m=5, the only possibility with d≥2 is I=7,c=4,F=16,d=2. The deficits sum to 11, so exactly four are two and three are one. This exceptional F9 profile is impossible by the next paragraph.

**Exceptional projective-grid exclusion (m=5).** Each of the four deficit-two points has exactly four clean lines, each containing four full points. Every full point lies in each of these four pencil unions. The deficit-two centres have no three collinear: such a triple would reduce the number of nonclean lines at one of them below I−1, giving ≥5 clean lines and >16 full points. Send two centres to the two coordinate directions at infinity. Their clean pencils have no common line, and their full-point unions force the full set to be exactly A×B in the affine chart, with |A|=|B|=4. Each remaining centre z=(z_x,z_y) is finite. Its four clean lines avoid the first two centres, hence have four distinct finite nonzero slopes a. Each meets the grid in four points, so B−z_y=a(A−z_x). Neither translated set contains zero, since otherwise z would be a full point. Fix one slope a0. The ratios a/a0 are four distinct members of the multiplicative stabilizer of A−z_x. This stabilizer acts freely on nonzero elements and preserves a four-element set, so its order is exactly four and A−z_x is a single coset. Its elements sum to zero (multiply the sum by any nonidentity stabilizer element). Similarly B−z_y sums to zero. Since characteristic 3 does not divide 4, necessarily z_x=(Σ A)/4 and z_y=(Σ B)/4. The two remaining distinct centres would therefore coincide, a contradiction.

Finally suppose d=m−1 in (4). Then (2), F≤4m and c≥2 force c=2 and I=q. The bound D≥I(m−1)=B forces every deficit to be 1 or m−1. If n counts the latter, S=I+(m−2)n≡1 mod m gives 2n≡−2 mod m. Since n>0 and m≥5, n≥2. Each such point has two clean lines, each containing 2(m−1) full points. The full-point unions for two such distinct points each contain 4m−4 points, and their intersection has at most four points (two lines from each pencil, with no common line). But F≤4m implies overlap at least 2(4m−4)−4m=4m−8>4. Contradiction.

All cases of e=m+1 are excluded. We have e≤m.

## 4. Unit-point cap without assuming e<m

For e≤m−1, the old T+mq<q²+q+1 argument bounds every line mass by m. For e=m, it suffices to bound the number of unit points on every line by m.

Let R=Σ_{t_v>0}(t_v−1)=T−#{v:t_v>0} and L= mq−|supp f|≥0 be the total multiplicity loss. From (1) at k=e=m,

    V=m(m−1)−D_N/q ≥ m(m−1)−J.
    
Also V=Σ_{t_v>0}(t_v−1)t_v≤R(R+1), by nonnegative cross terms. Thus R≥m−2. If J<2m−2, then R≥m−1. If J=2m−2>0, then L≥1. In every case R+L≥m−1.

Suppose a line K contains ≥m+1 unit points, and choose a missing point y on K. The number of directions through y containing a support point is at most mq−L−m, since all the ≥m+1 unit points on K contribute only one direction. The direction of K has t>0: otherwise the total multiplicities of all planes parallel to that direction is Σ_{u⊥v}w_u=m, and f(K)=Σ_{P⊇K}k_P≤m. Hence the union of positive-t directions and support-point directions through y has size at most

    (T−R)+(mq−L−m)−1
    =4m²−m−R−L−1 ≤4m²−2m <q²+q+1.

The subtraction of one is justified by the direction of K belonging to both sets. There is a zero direction through y avoiding support. Span that empty zero line and K; the resulting plane has mass>m≥r_u and hence k_P≥1, contradicting the empty zero-line identity. Therefore every line contains at most m unit points. No cap on total collided mass is needed below.

## 5. Zero-pencil arrangement classification and the new dirty transversal case

The quotient line arrangement of any zero pencil is as in A30 §4: its multiplicities sum to m. For a unit line in an arrangement with fewer than m distinct lines, exclusive fibres are unit points and all radial groups through a selected unit point have size≤m−1 by §4 here, so the same separator excludes it. With m distinct unit lines, all exclusive points are unit, and A30's pairing argument applies using the unit cap instead of the full mass cap. The possible arrangements are A (all parallel), C (all concurrent), D (m−1 parallel and one transversal), E (general position). In E the signed subtraction and degree≤m+1≤q−2 point separator use only the fibre mass two, not the global collision budget. Thus E is excluded.

For D, complete the transversal's m collinear exclusive unit points to a line L0 and subtract its indicator as a signed function. The residual is supported on h=m−1 parallel planes, with moments of degree≤h after isolating each plane by h−1 factors. Coordinates in each plane may be chosen so that the crossing fibre is s=0; for s≠0 the original mass is one at z=g(s). At s=0 the signed residual is δ_a+δ_b−δ_c, where now a=b is allowed and c is the intersection with L0.

Set g(0)=a+b−c and interpolate. The original A30 §5 moment proof gives deg g≤h. For deg g<h the square moment yields {a,b}={c,g(0)} as multisets, including repeated coordinates. The higher-degree leading-coefficient moment forces g affine, giving a full support line. For deg g=h the same mixed square moments yield g(s)=A+Bs+Cs^h on F*, C≠0. After subtracting the affine part and scaling C, the transformed a,b,c satisfy

    a+b=c, a²+b²=c²+1, a³+b³=c³, a⁴+b⁴=c⁴+1.

These have no solutions in odd characteristic other than 3, by A30. In characteristic 3 they force ab=1 and a=b=±1, c=−a. Thus every parallel plane must be dirty (one double point at its crossing). This requires at least 2h=2m−2 collisions; our bound permits exactly this case and no additional collisions.

We now exclude that case globally. Use quotient coordinates (x,y) with the transversal y=0 and the parallel planes x=x_i (i=1,…,h), and globally shear so L0 is z=0,y=0. For each x_i and s=y≠0 write

    g_i(s)=A_i+B_i s+C_i s^h, C_i≠0.

The transformed crossing equations just derived imply A_i/C_i=±1, A_i≠0, and the original crossing fibre is a double point at z=2A_i=−A_i; indeed the transformed c is −A_i/C_i=−a, and the transformed a=b equals A_i/C_i.

Apply global M to x^r y^h z with 0≤r≤h−2. Only the C_i s^h term contributes to the sum over s≠0 (exponent 2h); all y=0 points contribute zero. Thus (C_i) belongs to the one-dimensional nullspace of the evaluation matrix (x_i^r)_{0≤r≤h−2}. Apply M to x^r y^{h−1} z² for the same r; only the 2B_i C_i term has exponent 2h. Therefore (B_i C_i) belongs to the same nullspace and B_i=B is constant. Applying M to x^r y^h z² for 0≤r≤h−3 gives (A_i C_i) in the two-dimensional nullspace for powers through h−3. That nullspace is spanned by (C_i) and (x_i C_i), by the first moment and distinct x_i. Hence A_i=A(x_i) for an affine polynomial A. These exponent claims use h≥4, and all test polynomials have degree≤2h−1=q−2.

Remove B y globally by a shear. Each plane's nonzero-s graph now has exactly h points at z=0 and h points at z=−A_i, since C_i=±A_i. Its crossing double point is at z=−A_i. The transversal exclusive points number m and all lie at z=0. If A is constant nonzero, the z=0 slice mass is h²+m=h²+h+1, and all but one nonzero slice are empty. Condition C would require q|(h²+h+1), impossible because 4(h²+h+1)=(2h+1)²+3. If A is nonconstant, the −A_i are distinct and nonzero; each corresponding slice has mass h+2, and there are empty nonzero slices because h<q−1. Again C is impossible since 0<h+2<q. This closes D even when every plane is dirty.

## 6. Concurrent and final dual cases

For C, A30's Laurent-wing argument and normalization (odd/even manuscripts) use only the cap on collinear unit points, not total mass. The hyperbola contradiction uses no collision bound. In the normalized split case the [sharp split collision theorem](split-cone-collision-agent83.md) proves J=m(m−1)>2m−2 for m≥5, contradiction. Thus every zero pencil is either A, or all rich multiplicities are≥2.

Every intermediate normal of weight a has at least 2m−e−a≥m−a≥1 zero pencil through it (its pencil-weight sum is e+a). Consequently all its rich planes have multiplicity≥2, it contributes at least q a to D, and every zero pencil containing it has only intermediate positive weights summing to m. Choose a least intermediate a; then 2≤a≤m/2.

If 3a≤m, the disjoint partner sets on its at least 2m−e−a zero pencils each have total weight m−a. Include the point itself as well to obtain

    D/q ≥ (2m−e−a)(m−a)+a.

Subtracting the exact defect budget m(m−1)+J−(m−1)e gives (m−3a)m+a²+m−J+(a−1)e+a>0. Indeed J≤2m−2, e≥0, and a²+a≥3a for a≥2, while (m−3a)m≥m−3a. Contradiction.

If 3a>m and a<b=m−a, each zero pencil at a pairs it with exactly one b, and each zero pencil at b pairs it with one a. The two distinct classes yield D/q≥a(2m−e−b)+b(2m−e−a). The difference from the exact budget is a²+b²+m−J−e>0 since e≤m, J≤2m−2, and a,b≥2 imply a²+b²≥2m.

For a=b=m/2 write m=2a with a≥3. Every intermediate has weight a. Its count I satisfies q|Ia², hence q|I. Therefore D/q≥Ia+Ia²/q≥qa+a². This exceeds m(m−1)+J because a²+a−J≥a²−3a+2>0. Contradiction.

No intermediate normals remain. Thus W=2m²+qe divisible by m, so e=0 or m. For e=m the full-weight support has size 4m−1=2q+1, and its line intersections are 1 or q+1 (gcd(m,q)=1), impossible by the projective closure argument of §2. Hence e=0, and the full-weight support consists of exactly q+1 points, forming a projective line by the same closure argument. All rich planes are invariant along the corresponding primal direction. The point-incidence identity Σ_{P∋y}k_P=s+qf(y), s=k+e, forces f invariant along that direction as well. This gives a full support line, the desired contradiction. Induction completes the theorem.

## 7. Verification and scope

[HalfCollision83.lean](../sims/HalfCollision83.lean) checks 19 general integer declarations covering excess, near-equality deficit inequalities, exceptional grid profile, divisibility, direction surplus, unit tangent budget, final partner strictness, and dirty transversal slice mass. Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a PASS, standard axioms only; no sorry. The incidence, field and geometric arguments are analytic. The prior [split cone construction](split-cone-collision-agent83.md) shows that the unrestricted collision statement fails at J=m(m−1), so a quantitative gap remains. The new bound J≤q−1 strengthens the prior weighted threshold but does not by itself improve the unweighted all-dimensional singleton lower bound q(q+3)/2. Independent review and scoped priority pending; no new original-problem count.
