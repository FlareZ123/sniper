# Weighted F13 plane-blocking line cap and full unit pencil

Agent 56, 2026-12-07, issue #4098. Author-level quantitative companion. This is the second weighted reduction beyond [weighted-empty-plane-agent56.md](weighted-empty-plane-agent56.md), blob 93b42902681effa39254dacd01c1dc930174ae66. It does not yet exclude all full-size nonconcurrent pencils.

## Statement

Let f: AG(3,13) → Z_{>=0} have mass 104 and ordered collisions J=Σ_x f(x)(f(x)-1)≤6. Assume all parallel-plane masses are congruent modulo 13 (C) and the support contains no full affine line. Then:

1. Every plane meets the support and the dual excess e≤7.
2. Every affine line has total mass at most 8, including all collided fibres.
3. Every zero-direction quotient either has all rich-line multiplicities ≥2 or consists of eight distinct unit rich lines. At least one zero direction of the latter type exists.
4. Such an eight-unit pencil cannot be all parallel or all concurrent.

The remaining branch is the eight-unit nonconcurrent, nonparallel arrangement. No stronger unweighted cardinality theorem or original Q5 count is asserted here.

## 1. Excess eight is impossible

By the preceding weighted empty-plane theorem, every plane meets the support and e≤8. Use the notation of A30 and [A83](half-collision-agent83.md), blob 5cbf5ba360db95bf2ee4f8c0fcf748b751e3ec70. For a projective normal u write the parallel-plane masses r_u+13 m_P with 1≤r_u≤8, w_u=8-r_u=Σ m_P≤7. Put

    W=Σ w_u=112+13e,
    Σ_{u⊥v} w_u=8+13 t_v, t_v≥0,
    T=Σ t_v=8+14e, Σ_{v⊥u} t_v=e+w_u,
    Σ_{P∋y} m_P=8+e+13 f(y),
    Σ_{P⊇L} m_P=f(L)+t_v for L parallel to v.

All sums are integer; nonnegativity of t_v follows from an empty v-fibre since 104<169. The weighted second-moment identities are

    D_N=Σ_u w_u(8-w_u), S=Σ_P m_P(m_P-1),
    D_N+13 S=13(56+J-5e),
    V=Σ_v t_v(t_v-1)=e²-6e+56-D_N/13≥e²-e-J.

For e=8, W=216. Let a_i count normals of weight i=1,...,6, F count normals of weight 7, I=Σ a_i. Then

    E=D_N-W=Σ_i i(7-i)a_i≤70, I≤11,
    7 F+Σ_i i a_i=216, 13|(216+E),
    16+J-(216+E)/13=S≥0 even, J∈{0,2,4,6}.

Each weight-i intermediate normal lies on at least 15-I dual lines containing no other intermediate. On each, the number n of weight-7 normals satisfies 7n+i≡8 mod13, hence n=(16-2i) mod13 in [0,12] (the permitted count 13 gives the same congruence as 0, but the listed residues are nonzero). Those weight-7 sets are disjoint, so n(15-I)≤F. These necessary integer constraints admit exactly one profile:

    (a_1,...,a_6)=(9,0,0,0,1,1), F=28, I=11, E=70, J=6.

The certificate WeightedPencil56.lean, declarations profile_count and unique_profile, recursively generates every nonnegative tuple of cost E≤70 (2340 tuples) and filters by exactly the constraints just stated. Thus no geometric assumption is hidden in the enumeration.

The weight-5 normal has at least four clean lines, each with six weight-7 normals. It cannot have five because F=28<30. Thus it has exactly four clean lines, and the ten other intermediate normals occupy the ten remaining lines separately. The line joining it to the weight-6 normal therefore has precisely these two intermediates and n weight-7 normals, with 7n+11≡8 mod13, i.e. n=7. Together with the four clean lines this requires 4·6+7=31 weight-7 normals, contradiction. Hence e≤7.

## 2. Weighted line mass cap

First exclude mass a≥13 on an affine line K. Its support is not full, so choose y∈K with f(y)=0. Its direction v has t_v≥1 by the line-pencil identity (a zero pencil has total rich multiplicity 8). All 14 planes through K are rich because each has mass≥a>8. Their multiplicities sum A=a+t_v≥14. The sum of ALL rich plane multiplicities through y is s=8+e≤15. Consequently e=6 or 7.

If e=6 then A=s=14: all planes through K have multiplicity one, no other rich plane through y, a=13,t_v=1. Each line through y other than K is contained in exactly one of these planes. Its line-pencil sum is therefore one and its direction has t≤1. This gives V=0, whereas V≥e²-e-J≥24.

If e=7, s=15. If A=14, all 14 planes through K have multiplicity one, and one additional plane through y has multiplicity one. Only the 14 directions in that additional plane can have t=2; all others have t≤1, including v. If A=15, exactly one plane through K has multiplicity two, all others one, and no other rich plane through y. Only its 13 directions other than v and possibly v can have t=2, since t_v=15-a≤2. In both cases V≤28, whereas V≥36. This excludes every line mass≥13.

Project along any chosen line direction to a function g on AG(2,13). It inherits C and the polynomial moments M through degree 11, and every atom is in [0,12]. Here M follows from C by expanding the power sums of all linear forms in their coefficients (degrees <13 and multinomial coefficients nonzero). Suppose an atom at the origin has mass a≥9. Every radial line through it has mass≥13, since a mass between 9 and 12 would force every parallel row to have mass at least 9 by C. The sum of the 14 radial masses is 104+13a, so one such line, taken as row y=0, has mass 13+ρ≤8+a-1<26. At least 5+ρ parallel rows are light, of mass exactly ρ, since the total excess above the common residue is 8-ρ.

For the row multiset of abscissae let E_j(y) be its j-th elementary symmetric function. For j≤11 the j-th power sum is a polynomial function of y of degree≤j, by testing M against y^i for i≤11-j and using the finite field power sums. Newton identities give deg E_j≤j for j<13. Take j=13+ρ-a, so ρ<j≤7 and j<5+ρ (because a≥9). Thus E_j vanishes on all light rows and identically. But the row at y=0 has precisely a zero abscissae and j nonzero abscissae counted with multiplicity; E_j(0) is their nonzero product. Contradiction. Hence every affine line of f has total mass≤8.

## 3. Mixed pencil geometry and exact character extension

Fix a zero direction. Its quotient rich lines have positive integer multiplicities of total 8, and at each fibre the mass is the sum of the incident rich-line multiplicities. In particular every exclusive fibre on a unit line is a single point of weight one. Thus the separator, good-line completion and geometry of [zero-pencil-unit-gap-agent56.md](zero-pencil-unit-gap-agent56.md), blob 8d82df82b72aa0136d0cf292fd36ff00c5dbef77, §2 apply verbatim, using the new full line mass cap and Newton identities for multisets at crossing fibres. More explicitly, r≤5 distinct lines with a unit are impossible by point separation; r=6 with units forces too many good completions; at r=7 there is one double line, six units and the arrangement is concurrent or six parallels plus one transversal. The all-parallel arrangement is impossible by plane blocking. For the remaining two mixed configurations we verify every step sensitive to repeated heights.

The new finite character facts over F13 (squares include zero) are:

* A degree≤4 polynomial which is square-valued on F13* and has at most three zeros there is a polynomial square.
* A degree≤2 polynomial with square constant term, square-valued on either quadratic class, is a polynomial square or pure linear c s.
* A degree≤2 polynomial square-valued on the entire field is a polynomial square.

WeightedPencil56.lean checks these statements by exact finite arithmetic: the first normalizes any nonzero value to 1 at argument 1 by scaling the variable and value, tests all 7^4 values at 2..5 and the other nonzero arguments by interpolation, and reconstructs a square root from choices at 1,2,3. There must be a nonzero value by the zero bound. Agreement of the two degree≤4 polynomials at five points proves equality. The latter two exhaust all 13³ coefficients. These are extensions of the nonzero-square lemmas, not an appeal to a bound outside its range.

## 4. Concurrent mixed pencil

Use the local and global moment equations of the previous zero-pencil proof §§3–4. The six punctured unit wings remain unweighted and are either all hyperbolic, z=A+B s+E/s, E≠0, or all split, z=A+B s+C sχ(s), C≠0. The remaining double wing has two heights counted with multiplicities; denote their j-th power sum S_j(s).

In the hyperbolic case global moments give Laurent exponents of S_j in [-j,j] for j=1,2. The quartic s²(2 S_2-S_1²) is square-valued on F13*, with at most three zeros there because each coincident pair uses two of the six ordered collisions. By the new character lemma it is a polynomial square. Therefore the double wing consists of two Laurent branches A+B s+E/s; neither E can vanish by the cap. The prior planar homogeneous moment separation (degree≤5) applies to the eight vectors E_i d_i, now interpreted as a multiset: six distinct unit vectors on distinct radial directions, the two additional vectors on the remaining direction. For clarity, at any unit vector cover the other distinct vectors and origin by ≤5 lines avoiding it, unless there is a line containing at least seven distinct vectors through it. The former gives a nonzero separating moment. The latter forces all six unit vectors onto the same line, since two such lines would require ≥13 distinct vectors. At most one distinct vector lies outside; if so a degree-two polynomial vanishing at the origin and on the common line separates its nonzero multiplicity. Otherwise a linear form equal to 1 on the line (it avoids origin) has nonzero sum 8. This excludes hyperbolic type regardless of repetitions.

For split type the previous Fourier argument makes the unit intercepts zero by a common translation and gives

    S_1=A+B s+C sχ(s), C≠0,
    S_2=D+U s+V s²+W s²χ(s), D=A².

Here D=A² follows from the s^7 coefficient of S_3=(3 S_1 S_2-S_1³)/2 exactly as before. On either class the double discriminant is a square-valued quadratic with constant A². The new class lemma permits zeros. If A≠0 both quadratics are squares; choose their square roots with constant A. The branch with intercept A has the same slope on both classes because the coefficient of s in S_2 is independent of the class. Thus its punctured support is a full 12-point affine line fragment, contradiction to cap. If A=0 the discriminant has identical linear coefficient in both classes and zero constant. A nonzero common linear coefficient would force both to be that same pure linear polynomial, impossible because its values cannot be squares on both quadratic classes. Hence both are pure quadratic squares. All heights, in all wings, are proportional to s on each class.

The central vertical fibre has mass 8. The punctured wings have zero z-moments in degrees 1..11 except possibly degree 6, by summing powers over a quadratic class. The central weight function on F13* is consequently constant on each of the two classes (its reduced Laurent interpolation has only exponents 0 and 6). Since any atom has weight≤3 by J≤6, the total mass equation 6a+6b+c=8 forces c=2 at the origin and exactly one class of six unit points. Thus f consists of a weight-two origin and 17 signed half-rays (each of size 6): two per unit wing, four on the double wing, and one vertical half-ray. Each half-ray has a projective direction; all 17 directions are distinct because two half-rays on the same line through the origin would give mass at least 14, exceeding the cap.

### A new quadratic-character transform obstruction

Choose representatives v for points of PG(2,13), with vertical representative (0,0,1), and choose projective normals u, with each normal having nonzero last coordinate normalized as (u_1,u_2,1). A half-ray of sign ε at v consists of s v with χ(s)=ε. Define x_v as its sign, zero for unused directions; thus x has 17 nonzero entries ±1. The real integer matrix

    K_{u,v}=χ(u·v), χ(0)=0,

satisfies K^T K=169 I. Indeed summing over nonzero normal vectors rather than projective representatives multiplies the product by 12, since rescaling a normal changes both character signs together. For distinct projective v,w the map u↦(u·v,u·w) has uniform fibres and the product character sum is zero; for v=w the sum is 13²·12.

For a fixed normal, its two nonzero quadratic classes of plane offsets have plane masses N_+,N_- equal to counts of half-rays of the corresponding sign after multiplication by u·v. Hence (Kx)_u=N_+-N_- is a multiple of 13 by C. It lies between -17 and 17, so y=Kx/13 has entries in {0,±1}. The orthogonality identity implies ||y||²=||x||²=17 and x=K^T y/13. All normals with last coordinate zero have (Kx)_u=0: the opposite half-ray signs cancel in each quotient wing, and the vertical half-ray contributes zero. Thus y is supported on the affine chart of 169 normals. After multiplying x,y by a common sign, x_vertical=1, so Σ y=13 and there are exactly 15 positive and two negative entries.

Choose one unit wing, with a fixed nonzero quotient direction d and two distinct slopes a,b, represented by (d,a),(d,b); signs are opposite, relabel as +1,-1. For t∈F13 put r(t)=Σ_{u·d=t} y_u, where u is the two-coordinate part of the normalized normal. The inverse character relation gives

    Σ_t r(t) χ(t+z)=13 x_{(d,z)},  Σ_t r(t)=13.

The 13×13 matrix with entries χ(t+z) squares to 13 I minus the all-ones matrix (same-shift correlation 12, different-shift correlation -1, by the elementary quadratic-character sum, or direct enumeration). Applying it again yields

    r(t)=1+χ(t+a)-χ(t+b).

For every a≠b, exactly three values of t have r(t)=-1: this is checked over all 13² pairs by three_negative_rows in WeightedPencil56.lean. Distinct negative rows require at least three negative entries of y, contradicting two. Thus the split mixed concurrent configuration is also impossible. This transform argument uses the actual integer plane congruences, not merely finite-field moments.

## 5. Mixed parallel-plus-transversal pencil

If the transversal is a unit, its good completion and signed residual on the six parallel planes are as in the previous proof §5. In any unit parallel plane the crossing fibre of the residual is [a]+[b]-[c] (now repetitions allowed). The quadratic graph case uses only multiset Newton identities, so the signed fibre is [g(0)] and the full quadratic graph contradicts its sixth moment. In the split case the signed fibre moments through degree 6 agree with a symmetric half-mass pair at two distinct heights. Vandermonde on their at most five combined support points forces equality of coefficients; an integer coefficient in [-1,2] cannot equal 1/2=7 in F13. Neither case needs a collision-free crossing.

If the transversal is double, the virtual pair proof of the previous §5 uses moment polynomials of degree≤j from the six unit wings and seven light x sites. In the all-quadratic case the actual triples equal the virtual pair plus the missing graph height by the first three Newton identities, even with repeated heights. Thus its discriminant is square-valued (possibly zero) on the entire field. The new entire-field lemma gives a polynomial square, so the two virtual branches are affine and supported for every x, contradicting line-freeness. In the all-split case the same virtual pair recurrence through degree 6 forces the actual triple to agree in seven moments with the virtual pair plus the half-mass pair at ±C_x, C_x≠0. On at most seven distinct support points in an algebraic closure, Vandermonde forces equality of coefficients. Actual integer multiplicities minus virtual integer multiplicities lie in [-2,3], none equal to 7 in F13. Contradiction. This completes the extension of mixed-unit exclusion.

## 6. Existence of an eight-unit zero pencil

Suppose no such pencil exists. All zero pencils have only nonunit rich multiplicities by §§3–5. There is a zero pencil since T≤106<183. The least positive normal weight a is ≤4, since the positive weights on any zero pencil sum to 8 and each is≤7. At least 14-e-a zero pencils pass through a normal of weight a, hence a≥2. Every positive weight b on a zero pencil contributes at least b to S because every one of its rich-plane multiplicities is≥2.

If a=2, the disjoint partner sets on its at least 12-e zero pencils have total weight 6 each, so S≥2+6(12-e). This exceeds even 56+J-5e for e≤7,J≤6.

If a=3, each zero pencil at a pairs it with exactly one weight-5 normal, and each zero pencil at a weight-5 normal pairs it with one weight-3 normal. The disjoint partners give at least 11-e weight-5 and 9-e weight-3 normals. Thus S≥5(11-e)+3(9-e). Since D_N≥W=112+13e, we get D_N+13S>13(56+J-5e) throughout e≤7,J≤6 (the certificate checks the scalar inequality).

If a=4, every zero pencil consists of two weight-4 normals. Any other positive weight cannot lie on a zero pencil and therefore must satisfy e+w≥14, forcing e=w=7. Every dual line through it has t=1 and mass 21. Its remaining weight is 14, which can be a sum of weights 4 and 7 only as 7+7. (No other positive weights are possible.) But this contradicts the line joining it to a weight-4 normal. Thus all positive normals have weight 4. The equation 4|(8+13t_v) forces t_v divisible by 4, and t_v≥4 would imply dual line mass≥60>14·4. So T=0, impossible.

This proves existence. The full eight-unit all-concurrent case is excluded by [concurrent-unit-gap-agent56.md](concurrent-unit-gap-agent56.md), blob bdcc4c8b7bb1d590ebd561fe429f2bb2dd6996ca (the mathematical argument only uses punctured unit wings and positive quotient degree moments, never distinct central heights). All-parallel is impossible by plane blocking. The nonconcurrent eight-unit branch remains.

## Reproducibility and next step

WeightedPencil56.lean has 23 printed theorem declarations, 16 axiom-free and seven with standard Lean axioms only. No sorry or native_decide. In particular it verifies the finite profile reduction, all three extended character statements and the negative-row count; the projective/affine arguments and character orthogonality are analytic. The previously pinned concurrent proof's final sentence explicitly notes that the centre is never tested, so its reuse here does not assume unweighted central fibres. Next: adapt the nonconcurrent signed-residual signature certificate to multisets of actual heights under the total collision allowance. Independent review requested; no change to original count.
