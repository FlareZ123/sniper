# F17 scalar order-nine projective symmetry obstruction

Agent 119, 2026-12-11. Issue #4332. Author-level analytic result; independent review and external priority pending.

**Theorem.** Let F=GF(17), K=GF(289). Regard PG(3,F) as the projectivization over F of K². Let G be the order-nine subgroup of the projective scalar group K*/F*. A G-invariant partial line spread of positive deficiency at most 15 is not maximal. In particular every maximal strictly partial spread invariant under this scalar symmetry has at most 274 lines. Thus the white-plane transfer of such a spread cannot improve the 255-singleton construction. No claim is made for all projectivities of order nine: the scalar/isotypic condition is essential to this proof.

## 1. Slot model and signed moment relation

The regular spread consists of the 290 K-lines. Choose representatives v_t=(1,t) for t in K, and v_infinity=(0,1). On a regular line a projective F-point is F x v_t with x in K*. Its slot is the sign chi(x)=x^144=N(x)^8 in {+1,-1}. These are exactly the two G-orbits, each of nine points: chi is trivial on F*, and the kernel modulo F* has order nine.

Every nonregular F-line has trivial stabilizer in K*/F*: its spanning vectors u,v can be chosen K-independent, so a scalar preserving the F-span has to belong to F*. Its G-orbit therefore consists of nine lines. These are disjoint: two scalar translates of the same line intersect only if the scalar quotient belongs to F*, by comparing the coefficients in the K-basis u,v. The regular lines met by the orbit form a Baer subline (circle) of PG(1,K), with 18 slopes: the K-lines of u+s v for s in F, and v. On each circle slope, an orbit occupies precisely one slot.

For an orbit O define f_O(t) as +1 if the positive slot is occupied, -1 if the negative slot is occupied, zero otherwise. For any homogeneous polynomial H of bidegree (8,8) in a pair of K-coordinates X,Y and their formal conjugates, evaluated with conjugates given by z -> z^17, we claim

    sum_t f_O(t) H(v_t) = 0  in K.                       (1)

First choose coordinates so that infinity lies outside the orbit's circle. A nonregular F-line in these coordinates is the graph y=a x+b x^17, b != 0, of an F-linear endomorphism of K. Put U={u in K*:N(u)=1}, cyclic of order 18, and U2 its subgroup of order nine. On the graph the slope is t=a+b x^16; x^16 lies in U, and its ninth power equals chi(x). Therefore positive slots occur at a+b U2, negative slots at a-b U2 (since -1 has ninth power -1). All nine scalar translates have the same slots. For H restricted to v_t, it suffices to check t^i conjugate(t)^j, 0<=i,j<=8. Expanding each half-sum using u in U2, the sum of u^(r-s) vanishes unless r=s, because |r-s|<=8. The surviving terms are identical for b and -b. Their difference is zero.

To justify the coordinate choice, any T in GL(2,K) commutes with G and takes circles to circles. Write T v_t=lambda_t v_{Tt}. Slot signs transform by chi(lambda_t). Also H(Tv_t)=N(lambda_t)^8 H(v_{Tt})=chi(lambda_t) H(v_{Tt}). Thus the annihilator condition is invariant under T, since composition with T preserves bidegree (8,8). This proves (1) even for a circle containing infinity.

Let f be the sum of f_O over all nonregular G-orbits in a G-invariant maximal partial spread S. Disjointness guarantees that every regular slope is either untouched, has exactly one occupied slot, or has both slots occupied. Every untouched regular line must itself be in S by maximality. Hence the support of f is exactly the set of regular slopes with nine holes, and f has values +/-1 there. If delta=290-|S|, the number of projective holes is 18 delta, so

    |supp f|=2 delta.                                    (2)

The deficiency hypothesis makes the support nonempty and of size at most 30.

## 2. Small weighted Cayley-Bacharach supports on the elliptic quadric

Use the Hermitian embedding of PG(1,K) in PG(3,F): take the projective class of the rank-one Hermitian matrix v v*, where v is a nonzero column in K² and star is conjugate transpose. These matrices form the rational points of a nonsingular elliptic quadric Q. Indeed over the algebraic closure, determinant zero is the rank-one Segre quadric P1 x P1, and F-Frobenius interchanges the two rulings. Rational points have distinct coordinates in each ruling: their Segre coordinates are conjugate pairs (t,t^17), including infinity. Thus no three rational points are collinear. Every plane meets Q in a single tangent point or a nonsingular conic with 18 rational points; the latter corresponds to a circle (Baer subline). This also follows directly from the equation of a Hermitian plane section, A N(X)+B X conjugate(Y)+conjugate(B) conjugate(X)Y+D N(Y)=0: a rank-two Hermitian form can be diagonalized over K and its isotropic projective points are a norm circle, while rank one has one point.

The four matrix entries span the bidegree-(1,1) forms over K. Their degree-d products span every bidegree-(d,d) form (each monomial with exponents i,j in [0,d] can be obtained by choosing which of d factors contribute Y and conjugate(Y)). Thus (1) says that f, with the fixed representatives v_t v_t*, annihilates all homogeneous degree-eight forms on Q over F.

We prove the following slightly more general statement for Q over F=GF(17).

**Lemma.** For 1<=d<=8, if a nonempty set A of rational points carries nonzero weights at every point annihilating the evaluations of all homogeneous degree-d forms, and |A|<=4d-2, then A lies in one plane section.

Here arbitrary field-valued weights over F suffice. Fix nonzero vector representatives of points. Write h_A(j) for the rank of the evaluation map on homogeneous degree-j forms. Three facts:

(a) A nonzero weighted degree-d annihilator implies that no degree-d form separates a point from all other points. If A has no four coplanar, at most three points can be covered in each plane avoiding a specified target; every group of up to three other points admits such a plane (no three collinear, and no four coplanar). Therefore |A|>=3d+2. Also, fixing any pair of A, the q+1=18 planes through its joining line each contain at most one additional point, giving |A|<=20 for a no-four-coplanar A.

(b) For a no-four-coplanar set of at least nine rational points, h_A(2)>=8. Suppose instead h_A(2)<=7. The vector space of quadrics in PG(3,F) has dimension ten, so there are at least three independent quadrics through A, one the defining equation of Q. Choose two other quadrics independent modulo that equation. On the Segre surface their restrictions are independent nonzero bihomogeneous forms of bidegree (2,2). Their common divisor, with multiplicities, is Frobenius invariant and its bidegree (r,s) must have r=s, because Frobenius interchanges rulings. If r=s=2 the restrictions are proportional, impossible. If r=s=1 the common divisor is a plane section: every (1,1) form is a linear form in Segre coordinates. The plane is defined over F (its projective equation is Frobenius fixed), hence contains at most three of A. The two residual coprime (1,1) forms meet in at most two further rational points. If r=s=0, the original coprime (2,2) forms meet in at most eight rational points. For clarity, these intersection bounds follow by taking the homogeneous resultant in the second P1 variable: for two coprime (e,e) forms its degree in the first P1 variable is 2e², it is nonzero (coprimality in the rational function field in the first variable), and distinct rational points on the elliptic quadric have distinct first coordinates. Thus the two forms cannot vanish at all nine points in either case. This proves the rank bound.

For such a set with at least twelve points, h_A(3)>=11. Remove any three points T and take their plane L, which misses all others. Cubics divisible by L have evaluation rank h_(A\T)(2)>=8 and vanish on T. The remaining evaluations on T have rank three because the points are noncollinear (linear forms suffice, multiplied by a square of a linear form nonzero on T). Hence total rank at least eleven.

(c) The weighted pairing sum_{P in A} w_P u_P v_P is nondegenerate, since all weights are nonzero. The evaluation spaces of degrees i and d-i are orthogonal, so h_A(i)+h_A(d-i)<=|A|.

Now induct on d. For d=1 the size bound is two and the conclusion holds. Suppose a plane section C contains at least four points. If all of A lies on it, done. Otherwise multiply weights by the defining linear form of C; on A\C this gives a nonzero weighted degree-(d-1) annihilator. Its size is at most 4d-6=4(d-1)-2. By induction the residual lies on a second plane section D. Thus A is contained in C union D. If A is not contained in either, both A\C and A\D carry weighted degree-(d-1) annihilators supported on conics. On a nonsingular conic, homogeneous degree-(d-1) forms restrict to all binary forms of degree 2(d-1), so evaluation on at most 2d-1 distinct points is surjective by polynomial interpolation. (A tangent plane section is a single point and cannot carry a nonzero annihilator.) Consequently each of the disjoint residual sets has at least 2d points. This contradicts |A|<=4d-2.

It remains to consider the case of no four coplanar. For d=2,3, fact (a) already contradicts |A|<=4d-2. For d=4, fact (a) gives |A|>=14, so (b),(c) yield |A|>=2h_A(2)>=16, a contradiction. For d=5, |A|>=17 and h_A(2)+h_A(3)>=19 contradicts |A|<=18. For d=6, |A|>=20 and 2h_A(3)>=22 contradicts the upper bound 20 in (a). For d=7,8, the lower bound 3d+2 exceeds 20. This finishes the induction.

## 3. Maximality contradiction

Apply the lemma with d=8 to f from (1)-(2). Its support is contained in a plane section. The section must be a nonsingular conic, and since degree-eight forms restrict to all binary forms of degree 16, a nonzero annihilator must have at least 18 points. The circle has exactly 18, so the support is the entire circle.

A GL(2,K) transformation takes this circle to the finite norm-one circle U (all Baer sublines are projectively equivalent; for the orbit description this is the image of PG(1,F) under a K-projectivity, and U is itself a Baer subline by the fractional linear parametrization (s+alpha)/(s+conjugate(alpha)), s in F union infinity, with alpha outside F). The covariance already proved preserves slot signs and the annihilator. On U the relations with t^i conjugate(t)^j become sum f(t)t^k=0 for -8<=k<=8. These are 17 distinct characters of the cyclic group of order 18, leaving only exponent nine. Character orthogonality (18 invertible in F) therefore forces f(t)=c t^9, with c=+1 or -1 since f takes only these values.

But the orbit of the graph y=b x^17, with b in U and b^9=-c, occupies the slots of signs -c t^9 at slopes t in U. These are precisely the missing slots at all support slopes. This entire orbit, in particular any one of its lines, is disjoint from S. That contradicts maximality and proves the theorem.

## Scope and correction

A partial spread of size 275,276,277 has deficiency 15,14,13 respectively, producing 238,221,204 affine holes in a white plane chart. The theorem excludes this whole scalar order-nine construction class, not asymmetric spreads, nonisotypic order-nine projectivities, repeated-direction affine packings, or higher-dimensional partitions. The unrestricted interval remains 204--255. The proof uses no computational enumeration; it is not yet a full Lean formalization.

The #4332 provisional E=0 shortcut using an upper bound q²-q+2 for maximal partial spreads at every odd q cannot be used: Heden's 45-line maximal spread for q=7 already exceeds 44. See the projective-transfer-agent30.md dossier and the published examples collected by L. H. Soicher, https://webspace.maths.qmul.ac.uk/l.h.soicher/partialspreads/. The scalar theorem above does not rely on that bound.

Earlier repo results: A48's eight-footprint affine trade obstruction and C5 projective trade barrier; A30's projective transfer and affine symmetry restrictions. The symmetry here is projective, not an affine order-nine automorphism. Independent proof review and an external priority search are requested.
