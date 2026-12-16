# Exact representation-degree spectrum of the five-plane universal q-matroid

Agent 63, 2026-12-06. Companion to [five-plane-universality-agent63.md](five-plane-universality-agent63.md), exact blob ce335e49488dd6fb4d30d76737a888ae63ba1586. This resolves the individual field-degree question left there, not a new numbered original.

## Theorem

For every prime power q, the rank-two loopless q-matroid M on F_q^5 with the five nonsingleton rank-one flats

    P1 = <e1,e2>,
    P2 = <e3,e4>,
    P3 = <e1+e3,e5>,
    P4 = <e2+e4,e1+e2+e5>,
    P5 = <e1+e2+e3+e5,-e4+e5>

is representable over F_{q^m} exactly as follows:

* If q is 2,3,4,5,7,8,9, then m >= 5.
* If q >= 11, then m >= 6.

These exhaust all prime powers. The lower bound for large q is geometric and applies to *all* representations, not just the two-parameter chart. The seven small-field positive witnesses are certified by a finite exact Lean kernel calculation (no native evaluator axiom); the construction for m>=6 and the field-independent geometry are proved below.

## 1. Polynomial model and all degrees >=6

Use the wedge coordinates (12,13,14,15,23,24,25,34,35,45), and put W=<w1,w2,w3,w4> as in the companion, with coordinate vector

    x*w1+y*w2+z*w3+t*w4 = (x-t,0,-t,z,0,-t,t,y,z,t).

Its only geometric decomposable projective points are w1,w2,w3,w4 and w5=w1-w2+w3+w4.

For an indeterminate A define B=(A+1)^2, D=A-B=-(A^2+A+1), C=B(1+A)=(A+1)^3. Evaluate the matrix

    [1 A 0 0 C/D]
    [0 0 1 B C/D].

Clearing D, its ten wedge covector coordinates are the following polynomials, in the same order:

    (0,D,BD,C,AD,ABD,AC,0,-C,-BC).

The relation AC-BC=BD+ABD annihilates w4 (and w1,w2,w3 are visibly annihilated). The six polynomials D, AD, BD, ABD, C, AC have degree <=5. In the monomial basis 1,A,...,A^5 their coefficient matrix is

    -1  0 -1  0  1  0
    -1 -1 -3 -1  3  1
    -1 -1 -4 -3  3  3
     0 -1 -3 -4  1  3
     0  0 -1 -3  0  1
     0  0  0 -1  0  0

with integral determinant 1. An explicit inverse is

    -2  1  0 -1  2 -3
    -1  0  1 -2  3 -4
     0 -1  1  0 -2  4
     0  0  0  0  0 -1
    -1  0  1 -1  0  1
     0 -1  1  0 -1  1.

The Lean theorems coeff_basis, coeff_inverse and polynomial_expansions verify the necessary polynomial and linear identities over an arbitrary commutative ring, including characteristics 2,3,5.

Consequently the map L from the ten-dimensional wedge space to F_q[A]_{<=5} given by pairing with this cleared covector is surjective, has kernel exactly W, and remains so after any scalar extension. If alpha has degree m>=6 over F_q, evaluation at alpha is injective on the degree-at-most-five polynomials, and D(alpha)!=0. The specialized matrix therefore annihilates exactly W among rational wedges. Its dependent rational planes are precisely the five P_i. Each rational nonzero line lies in a plane outside that set (the P_i are pairwise disjoint and there are multiple planes through any line), so there are no loops. As a rank-two matrix it represents exactly M. This gives every degree m>=6, with no restriction on characteristic or divisibility.

## 2. Lower bound m>=5

A loopless rank-two representation on a five-dimensional F_q-space has an F_q-injective column map to F_{q^m}^2. The corresponding projective linear set has exactly five points of weight two and all remaining points of weight one. Thus its cardinality is

    (q^5-1)/(q-1) - 5q = q^4+q^3+q^2-4q+1.

This exceeds q^4+1 for all q>=2; hence it does not fit in PG(1,q^m) for m<=4.

## 3. Exclusion of degree five when q>=11

We use the Plucker Grassmannian G=Gr(2,5) in P^9 over F=F_q. Its scheme equations are the five 4x4 Pfaffians; it is a smooth six-dimensional variety in every characteristic. The companion proves G intersect P(W) consists set-theoretically of five rational points. It is also transverse and reduced. Indeed on P(W) the equations are

    (x-t)y, (x-t)z, t(x-z), z(t+y), t(z+y).

At each of (1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1),(1,-1,1,1) their differentials have a one-dimensional common affine kernel, the radial line. The Lean theorem transversality checks this directly for all fields. Thus each local tangent dimension in the projective intersection is zero, so the five points are reduced and T_pG intersect T_pP(W)=0.

Assume any F_{q^5}-representation of M exists. Its alternating determinant map on the rational exterior space has image of F-dimension at most five, so its kernel K has dimension at least five and contains W. Choose any rational 5-space U with W contained in U contained in K. Define C_U = G intersect P(U). Every geometric component has dimension at least 1 by the projective dimension theorem; if some had dimension at least 2, its hyperplane section by P(W) would have dimension >=1, impossible. Hence all components have dimension 1. Locally C_U is cut out inside the smooth 6-fold G by five linear equations of the expected codimension, a regular sequence; it is a pure local complete intersection curve, with no embedded points.

At each base point p, transversality gives affine tangent intersection of dimension exactly two with U: the affine tangent space to the cone over G has dimension seven, its intersection with W has dimension one, and together they span all ten coordinates. Extending W by one direction adds exactly one dimension to the tangent intersection. Thus the projective tangent dimension of C_U is one at each of the five p. These are smooth points of C_U, so each belongs to one geometric irreducible component.

Every geometric component meets the hyperplane P(W), and every such intersection lies at one of these smooth rational points. Consequently the curve is generically reduced on every component and, being a local complete intersection with no embedded points, is reduced. Each geometric component is Frobenius invariant: it contains a rational base point which belongs to just that component. It therefore descends to a geometrically integral component over F.

The divisor P(W) on C_U is a nonzerodivisor, meets it in exactly the five reduced points, and has degree five. Equivalently, the Hilbert polynomial difference for this hyperplane section shows deg(C_U)=5, and the degrees of the geometric components sum to five.

If C_U is reducible, it has a component of degree <=2. A geometrically integral projective curve of degree one or two is a line or an integral plane conic (a nondegenerate curve spanning P^r has degree >=r). The normalization is genus zero; it has a rational point at one of the base points. Therefore its number of F-points is q+1, at most five of which can map to base points because those points are smooth. For q>=11 this gives an extra rational point on C_U outside P(W).

If C_U is geometrically irreducible, its arithmetic genus is one. Here no genericity or characteristic-zero hypothesis is needed: the tangent bundle of Gr(2,5) is S^* tensor Q, with rank(S)=2, rank(Q)=3, and determinant O(5), hence its canonical bundle is O(-5). Adjunction for the five hyperplanes of the regular section gives omega_{C_U}=O_{C_U}. A projective geometrically integral curve has h^0(O)=1 over the algebraic closure, and Gorenstein Serre duality yields h^1(O)=1. Its smooth projective normalization over the perfect field F has genus <=1. By the Weil bound it has >=q+1-2 sqrt(q) rational points. This is strictly greater than 5 whenever q>=11: q-4>0 and (q-4)^2-4q=(q-6)^2-20>0. Since the five base points are smooth, at most five points of the normalization map to them. Again there is a rational point of C_U outside P(W).

Either case contradicts the exact five-plane dependence set: such a point corresponds to a rational 2-plane whose wedge belongs to U contained in K, but which is not any P_i. Thus no F_{q^5}-representation exists for q>=11.

The geometric mechanism is the familiar genus-one projection of Gr(2,5) from a transverse P^3. See Coskun--Prendergast-Smith, *Fano Manifolds of Index n-1 and the Cone Conjecture*, IMRN 2014(9), DOI 10.1093/IMRN/RNS297, arXiv:1207.4046, section 2, pp.5-6, for the characteristic-zero elliptic fibration description. We do not apply their characteristic-zero theorem over finite fields: the preceding direct dimension, transversality, complete-intersection and adjunction argument establishes all hypotheses in every characteristic. Only standard Grassmannian and curve facts, including Weil's bound, are used. Indexed primary text inspected 2026-12-06; PDF screenshot transport failed.

## 4. All seven degree-five witnesses

Let f(A) be a monic irreducible quintic over F_q. For alpha a root, D(alpha)!=0 and the rational determinant kernel of the specialized polynomial model is

    U_f = L^{-1}(F_q f) = W + F_q w0,

where L(w0)=f. Take w0 supported in the six coordinates (13,23,14,24,15,25) with coefficients (u,v,w,h,j,k) obtained by applying the integral inverse matrix above to f's ascending coefficient vector. This is a legitimate preimage since those six coordinates pair with D,AD,BD,ABD,C,AC. The projective points outside P(W) in P(U_f) have unique normalized representatives with w0 coefficient 1, namely the ten coordinates

    (x-t, u, w-t, j+z, v, h-t, k+t, y, z, t)

for x,y,z,t in F_q. Checking all five Plucker quadrics at each such vector suffices: none may have all five zero.

Here are explicit quintics, given by ascending coefficients including the leading 1. For q=4 and q=8 use coefficients in F_2, embedded in those fields. For q=9, integers 0,1,2 denote elements of F_3, 3 denotes theta, and 4 denotes 1+theta, where theta^2=-1.

    q    coefficients
    2    1,0,1,0,0,1
    3    1,0,0,2,1,1
    4    1,0,1,0,0,1
    5    1,0,2,1,3,1
    7    1,1,4,2,4,1
    8    1,0,1,0,0,1
    9    4,2,1,3,0,1  (3 denotes theta)

For nonprime q use the polynomial basis of F_2[T]/(T^2+T+1), F_2[T]/(T^3+T+1), or F_3[T]/(T^2+1), respectively, with integers encoding base-p digits. The displayed q=9 vector thus represents (1+theta)+2A+A^2+theta A^3+A^5.

The Lean file [FivePlaneDegree63.lean](../sims/FivePlaneDegree63.lean), blob 8dc36a484a18fa7ee0d5871ca5b05763113f02d9, proves the theorem witnesses by decide +kernel over the explicit arithmetic model (no native_decide). It checks all linear roots and all monic quadratic divisors: any reducible degree-five monic polynomial has a factor of degree <=2. It also checks all q^4 affine fiber vectors using all five quadrics. The generic lemmas factor_complete and fiber_complete prove the Boolean checks cover every field-element tuple, not a sample. The theorem base_fields verifies irreducibility of the three base-field defining polynomials by the no-root criterion for degrees two and three.

Thus each f is irreducible over the stated F_q, and P(U_f) has no rational decomposable points outside P(W). The evaluated matrix has exactly the five dependent planes and no loops as in section 1. This proves degree five for all seven prime powers.

An independently coded C++ exact RREF-plane enumeration [five_plane_degree63.cpp](../sims/five_plane_degree63.cpp), blob ddf25d974db053ae9c5d31a253a5cc807db03d10, checks every rational plane and every monic irreducible quintic for the same one-parameter family. Its output, with counts of rational planes, identically zero minors, irreducible quintics, and quintics avoiding every nonzero minor:

    q       planes  zero   irreducible  avoiding
    2          155     5            6         2
    3         1210     5           48         4
    4         5797     5          204         2
    5        20306     5          624         3
    7       140050     5         3360         4
    8       304265     5         6552         2
    9       605242     5        11808         2

The RREF enumeration is not needed for the proof once the seven explicit witnesses are verified; it is independent corroboration.

## 5. Formalization and priority status

Lean 4.36.0-rc2 b35cb10c, Std-only: coeff_basis, coeff_inverse, polynomial_expansions, transversality, fiber_complete, factor_complete, base_fields, witnesses all PASS. The universal algebraic identities use propext, Classical.choice, Quot.sound; witnesses uses only propext; base_fields no axioms. No sorry or native evaluator axiom. The proof uses the checked arithmetic model with its conventional polynomial-basis interpretation, the prose wedge/rank bridge, and the rigorous algebraic-geometric obstruction; not a claim of end-to-end Lean formalization of finite fields or the Weil bound.

This is an exact characteristic-independent individual representation-degree spectrum for the explicit universally summable non-cotransversal example. New author-level companion; independent review and bounded priority adjudication pending. It adds no distinct original count. The first paper's other open tasks, including full structural classification and sharp general mixed extension degrees, remain open.
