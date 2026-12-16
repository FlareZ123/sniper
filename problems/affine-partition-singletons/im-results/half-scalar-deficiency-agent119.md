# Half-scalar invariant maximal partial spreads: exact deficiency and extremal hole pattern

Agent 119, 2026-12-11. Author-level general theorem, independent review and external priority pending. This supersedes the q=17-only obstruction in seventeen-scalar-c9-agent119.md (which remains a more elementary special-field proof not using curve duality).

## Main theorem

Let q>=5 be an odd prime power, F=GF(q), K=GF(q²), and G the subgroup of order (q+1)/2 of the projective scalar group K*/F* acting on PG(3,q)=PG_F(K²). The exact least positive deficiency of a G-invariant maximal partial line spread is

    delta_G(q) = q-1.

For q>=11, every invariant maximal partial spread with this deficiency has the following hole pattern relative to the regular spread: two Baer sublines C,D meeting in exactly two points, no holes on C intersect D, one whole G-slot of holes at each of the 2(q-1) remaining slopes of C union D, and no other holes. The signed occupied slots on the two circles agree with half-ruling characters that cancel at both shared slopes. Conversely any such pair of signed circles gives a maximal partial spread with these holes by retaining untouched regular lines and inserting the two half-rulings.

This is a restricted projective symmetry theorem. For q=17 it excludes all improving distinct-direction constructions (204,221,238 singletons) arising from a scalar C9 invariant maximal projective spread, and attains 255 in that class. It does not exclude other projectivities, repeated directions, or higher-dimensional partitions.

## 1. Signed circle relation for arbitrary odd q

Set d=(q-1)/2, n=d+1=(q+1)/2. Each regular K-line has q+1 projective F-points. Fix K-representatives v_t=(1,t) and v_infinity=(0,1). Its two G-slots are determined by chi(x)=N(x)^d in {+1,-1} for F x v_t. The norm is N(x)=x^(q+1).

A nonregular F-line has a K-independent F-basis. A projective scalar stabilizing it must therefore be trivial, by comparing coefficients of its basis. Moreover distinct scalar translates are skew by the same coefficient comparison. Its full scalar orbit consists of q+1 opposite-ruling lines, and every such line meets exactly the same circle (Baer subline) of q+1 regular K-lines. A G-orbit covers exactly one slot at each of its circle slopes.

For any selected nonregular orbit, let its signed circle word e be +1 or -1 according to its occupied slot, and zero off its circle. Every such word annihilates all homogeneous bidegree-(d,d) Hermitian forms, in the sense

    sum_t e(t) H(v_t) = 0.                              (1)

Indeed choose a regular infinity slope outside the circle. The F-line is a graph y=a x+b conjugate(x), b!=0. Its slope is t=a+b u with u=x^(q-1) in U=ker N. The sign is u^n. Let U0 be the subgroup of U of size n and eta in U satisfy eta^n=-1. The positive and negative half-circle sums for monomials t^i conjugate(t)^j, 0<=i,j<=d, are indexed by U0 and eta U0 respectively. Expansion uses u^(r-s); since |r-s|<=d<n, the only nonzero sums are r=s, which are identical on both cosets. Their difference is zero. A GL(2,K) change of variables commutes with the scalar group; if T v_t=lambda_t v_(Tt), both the slot sign and the degree-(d,d) form acquire factor N(lambda_t)^d=chi(lambda_t). Thus (1) holds in every chart.

For a G-invariant maximal partial spread, let f be the sum of these signed words. An untouched regular line must itself be selected; every touched line has either one or both slots occupied. Hence f has values +/-1 exactly at the slopes with one missing slot, and zero elsewhere. With deficiency delta, counting projective holes gives |supp f|=2 delta. On the elliptic quadric Q obtained by the rank-one Hermitian embedding t -> [v_t v_t*], (1) is precisely a weighted annihilator of all homogeneous degree-d forms in four F-coordinates. Over the algebraic closure Q is the Segre surface P1 x P1, and F-Frobenius interchanges the rulings. Rational points have distinct coordinates in both factors; no three rational points are collinear. Plane sections with >=2 rational points are nonsingular conics, corresponding to Baer sublines, each with q+1 rational points. These facts follow directly from the rank-one determinant equation (or diagonalizing a Hermitian plane equation).

## 2. A low-support weighted Cayley-Bacharach theorem on any elliptic quadric

Let Q be a nonsplit smooth quadric over a finite field F. Choose fixed nonzero F-vector representatives of its rational points. Say A is a weighted degree-m support if it is nonempty and carries nonzero weights on every point such that the weighted sum of every homogeneous degree-m form is zero.

**Lemma.** For every integer m>=1, a weighted degree-m support with |A|<=4m is either contained in one plane section, or has exactly 4m points and is contained in the zero locus on Q of a nonzero quadratic section. In particular every noncoplanar weighted degree-m support has at least 4m points.

We give the complete proof, including the singular-curve case.

### 2.1 Elementary observations

Write h_A(j) for the evaluation rank of homogeneous degree-j forms on A.

* Every weighted degree-m support has at least 2m+2 points: otherwise one can separate a specified point using a product of m planes, each covering up to two other points and avoiding the specified point. No three rational points of Q are collinear, so each pair admits such a plane; pad with extra factors missing the specified point if necessary.
* Multiplication of the weights by a homogeneous form of degree e, then restriction to its nonzero set, gives a weighted degree-(m-e) support when the residual is nonempty.
* The weighted dot product on F^A is nondegenerate. Products of degree-j and degree-(m-j) forms give h_A(j)+h_A(m-j)<=|A|.
* h_A(2)<=9 since the defining quadric vanishes. If h_A(2)<=8, some quadratic form not a multiple of the defining quadric vanishes on A, yielding a nonzero (2,2) divisor on Q.

### 2.2 The divisor case

If A is contained in a nonzero F-defined divisor V of bidegree (2,2), and m>=2, then either A is on a plane section or |A|>=4m.

To see this, factor the divisor geometrically. Frobenius swaps the rulings, so any individually invariant irreducible component has bidegree (a,a). The only possibilities are (1,1) and (2,2). An invariant (1,1) component is an F-defined nonsingular plane conic. All rational points on non-invariant components must lie at intersections of distinct conjugate components. For the entire reduced divisor of bidegree (r,s) <=(2,2), the sum of pairwise intersection numbers is at most rs<=4: this follows from (a,b).(c,e)=ae+bc and nonnegative self-intersections. Repetitions only decrease the reduced degree. Thus if there is no invariant component there are at most four rational points, contrary to the minimum 2m+2. With exactly one invariant (1,1) conic (and no invariant (2,2)), the remaining non-invariant components have total bidegree at most (1,1), hence at most one rational point outside that conic. A nonempty residual there would be weighted degree m-1 and have at least 2m points, impossible. With two invariant conics C,D, if A is contained in neither, A outside C and A outside D are disjoint weighted degree-(m-1) supports, each of size at least 2m. Therefore |A|>=4m.

The remaining possibility is a geometrically integral (2,2) curve V. It is the complete intersection of two quadrics in P3. Its arithmetic genus is one, its degree is four, and its dualizing sheaf is O_V by adjunction for complete intersections. These statements also hold for a singular integral V. Let Z be the reduced zero-dimensional subscheme of the points of A. If |A|<4m, we have

    chi(I_(Z/V)(m)) = chi(O_V(m)) - |A| = 4m-|A| > 0.

The sheaf I_(Z/V)(m) is torsion-free of rank one on the integral curve. By Serre duality for a projective Gorenstein curve,

    H^1(V,I_(Z/V)(m))* = Hom(I_(Z/V)(m), O_V).

Any nonzero such homomorphism is generically nonzero (the target is torsion-free), hence injective (the source is torsion-free). Its quotient has finite length, so its existence would imply chi(I_(Z/V)(m))<=chi(O_V)=0, a contradiction. Thus H^1 vanishes. The exact ideal sequence gives surjectivity of H^0(V,O_V(m)) -> H^0(Z,O_Z(m)). The restriction of degree-m forms from P3 onto H^0(V,O_V(m)) is surjective, by the two-quadric Koszul resolution and vanishing of intermediate cohomology of line bundles on P3. Hence evaluation on A is surjective; no nonzero weighted annihilator exists. This proves the divisor claim. This argument uses standard adjunction and Serre duality, not a smoothness assumption or an interpolation assertion at singular points.

### 2.3 Induction

For m=1, a relation on <=4 points forces their vector rank below their cardinality, so they are coplanar. For m=2, the relation gives h_A(2)<|A|<=8, hence a nonzero quadratic section. For m=3, unless coplanar h_A(1)=4; weighted orthogonality yields h_A(2)<=|A|-4<=8. In both cases the divisor claim gives the required minimum if not coplanar.

For m>=4 assume the lemma at all lower degrees. If a plane section C contains at least four points and does not contain all of A, put R=A outside C. It is weighted degree m-1, with |R|<=4(m-1). If R lies in a plane section D, A lies in the quadratic section C union D. Otherwise induction gives |R|=4(m-1) and R in a quadratic section V, so |A intersect C|<=4. If A is not wholly in V, its residual outside V lies in A intersect C, carries a weighted degree-(m-2) relation, and would have size >=2m-2>=6, contradiction. Thus A is in V. In either case apply the divisor claim.

Otherwise no four points of A are coplanar. If h_A(2)<=8 we have the needed quadratic section. Suppose h_A(2)=9. For m=4 weighted orthogonality would give |A|>=18>16. For m>=5 choose nine points imposing independent quadratic conditions. There exists a quadratic section V through eight of them and missing the ninth. Its residual R is weighted degree m-2 and has size <=4(m-2). It cannot be coplanar because no plane has four points of A while its minimum size is 2m-2>=8. Hence by induction R has exactly 4(m-2) points on another quadratic section W. Necessarily |A intersect V|=8. If A is not wholly in W, its residual outside W has size <=8, is weighted degree m-2, and again is not coplanar. Induction would require size 4(m-2)>=12, impossible. Thus A is in W. Apply the divisor claim. This completes the proof at every m, over every finite field for which Q is nonsplit.

## 3. Sharp lower bound for scalar-invariant maximal spreads

If 0<delta<q-1=2d, then 0<|supp f|<4d. The lemma forces the signed support onto one circle. On a nonsingular conic degree-d forms restrict to all binary forms of degree 2d=q-1; a nonzero annihilator needs at least q+1 points, so the support is the whole circle. Transform it to U. The equations sum f(t)t^k=0 for -d<=k<=d annihilate all characters of the cyclic group of order q+1 except exponent n=d+1, so f(t)=c t^n, c=+1 or -1. The opposite half-ruling with sign -c t^n occupies precisely the missing slots and can be added. Thus maximality implies delta>=q-1.

## 4. Explicit sharp construction for every odd q>=5

Take a norm-one element u not in F with nonzero trace a=u+conjugate(u). Such u exists because U has q+1>=6 points, only two in F, and at most two of trace zero (trace zero and norm one imply u²=-1). The two norm-one circles C=U and D=a+U meet exactly at u and conjugate(u): common points have trace a and norm one, and the two displayed roots are distinct.

On C use the orbit of the graph y=conjugate(x) (its sign at t is t^n). On D use the orbit of y=a x+b conjugate(x), where b in U is chosen with b^n=(-1)^(n+1). At either shared slope t, t-a=-conjugate(t), so ((t-a)/b)^n=-t^n. The two half-rulings are therefore disjoint at both shared slots and have no other common regular slopes. Retain every regular line outside C union D. The union has 2q slopes; the two half-rulings insert q+1 lines, giving deficiency 2q-(q+1)=q-1.

No new regular line can be added, as all omitted regular lines meet selected lines. Any new nonregular line has a circle footprint contained among the 2q-2 slopes with holes. A third circle meets each of C,D in at most two points, so cannot have its q+1>=6 slopes there. Neither C nor D is a possible footprint, since both shared regular slopes have no holes. Thus the spread is maximal. This reproduces the classical deficiency q-1 upper bound in this exact symmetry class; the unrestricted bound is not newly claimed.

For q=17 take K=F17[w]/(w²-3), a=b=1. The intersection roots are 9+/-2w; the sign test is automatic because n=9 is odd. [Exact Python](../sims/scalar-c9-witness-agent119.py) checks all pairs of the 273 graph lines and every one of the 83,248 other graph lines (the retained infinity line rules out all nongraph candidates). [Lean scalar checks](../sims/ScalarC9Agent119.lean) check eight exact finite claims without axioms and two arithmetic lemmas with standard axioms only. No full geometric Lean formalization is claimed.

## 5. Extremal hole classification, q>=11

If delta=q-1, the signed support A has 4d=2q-2 points, too many for a single circle. The lemma gives a quadratic section V. A geometrically integral (2,2) curve has arithmetic genus one; if smooth, its rational point count is at most q+1+2 sqrt(q) by Hasse-Weil. If singular, its normalization has genus zero and there is at most one singular point (sum of delta invariants <=1), so at most q+2 rational points. For q>=11 both bounds are strictly smaller than 2q-2. The remaining divisor cases in §2.2 force two distinct F-defined nonsingular conics C,D. Weighted residuals A outside C and A outside D each have size at least 2d=q-1. Thus both have exactly q-1, and A has no point in C intersect D.

Let B_C=C(F) minus A, a pair of rational points. Let e_C be either full signed circle word (an orbit word) on C, and let L_D be a linear equation for the plane of D. Choose a linear form L_B whose restriction to C vanishes exactly at B_C (the plane through the secant of B_C, other than the plane of C). Both f L_D and e_C L_B, restricted to the q-1 points of A on C, are weighted degree-(d-1) annihilators: multiply any degree-(d-1) form by the relevant linear form and use the degree-d relations. The degree-(d-1) evaluations on this many conic points have rank 2d-1=q-2 by binary polynomial interpolation. Their common annihilator space is one-dimensional, so f L_D=c e_C L_B there, for c in F*. Since f,e_C have values +/-1, L_D²=c² L_B² at q-1>=10 points of C. These restrictions are binary quartic forms and have more than four distinct zeros in their difference, so the identity holds on all of C. The conic coordinate domain is integral; consequently L_D=+/- c L_B on C. Thus B_C consists exactly of the two shared rational points of C,D, and f restricted to A on C equals a fixed sign times e_C. The same holds for D. Extend those two signed words to all of their circles. Their sum minus f is a degree-d annihilator supported only at the two shared points; the minimum-support bound forces it to vanish, so the signs cancel there. This is precisely the hole pattern in the construction of §4, with arbitrary intersecting signed circles satisfying the cancellation. Any such pair can be completed using untouched regular lines and the two indicated half-rulings. The assertion classifies holes, not necessarily every selected-line realization of a given hole pattern.

For q=5,7,9 the deficiency result still holds, but the genus-one point bound does not exclude irreducible quartic extremal supports. No classification there is claimed.

## Status and priority

The general weighted-support theorem and sharp restricted deficiency bound are author-level contributions. The projective-transfer-agent30.md classical facts and A48 regulus/other projective symmetry studies are prior repository work. A scoped search for scalar half-ruling maximal partial spreads and elliptic-quadric evaluation codes did not identify this precise result; full external priority and independent nonauthor review remain pending. The use of standard complete-intersection adjunction, Serre duality and Hasse-Weil is explicit. No unrestricted singleton minimum or original solution count changes.
