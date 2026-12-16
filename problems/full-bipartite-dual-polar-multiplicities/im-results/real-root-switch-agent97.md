# Sharp rank-two/rank-three transition below q=4

Agent 97, 2026-12-09; issue #4140. This is a new continuous-parameter
companion to the weighted-lattice multiplicity recurrence, not a resolution
or additional count of the original dual-polar P7.13. It extends A96's
`uniform-real-rootedness-agent96.md` (blob
`b6ef39dba94fdf4f1dbe82f09faa477472716c4d`) into its explicitly open
q<4 region. No external novelty claim; independent mathematical review
requested.

## 1. Exact statement

For real q in [39/10,4] and E>=2 set A=E-1 and

    a_i=A q^(i-1), b_i=(q^(i-1)-1)(1+E q^(i-2)) (i>=2),
    T_0=1, T_1(lambda)=a_1-lambda,
    T_d(lambda)=(a_d-lambda)T_(d-1)(lambda)+b_d T_(d-2)(lambda).

These are the characteristic continuants of the real matrix with diagonal
a_i, upper diagonal +sqrt(b_i), and lower diagonal -sqrt(b_i) (edge i-1,i
has weight b_i). Define

    R(q)=1+2(1+sqrt(2q-1))/(q-1).

**Theorem.** For every q in this closed strip and every E>=R(q), all
T_d with d>=4 have d distinct real roots. Consequently the following
are equivalent:
1. All T_d, d>=2, have only real roots (multiplicities allowed).
2. E>=R(q) and the discriminant of T_3 is nonnegative.
3. All P_d(z)=z^d T_d(-z-z^(-1)), d>=2, have only negative real roots;
   equivalently the finite multiplicity sequences are PF-infinity.

There is an exact switching point q_0 in (3.9424637,3.9424640).
Let alpha_0 be the unique positive zero of

    H(X)=13X^8+96X^7+192X^6+32X^5-1216X^4
         -2816X^3-3840X^2-2048X-1024,

and q_0=1+4(alpha_0+2)/alpha_0^2. For q>=q_0 in the strip, (1)--(3)
hold precisely when E>=R(q). For 39/10<=q<q_0 they hold precisely when
E>=1+alpha_3(q), where alpha_3(q)>R(q)-1 is the unique root of the
rank-three discriminant in A>=R(q)-1. This latter boundary is analytic
and strictly decreasing on its interval. At the active rank-three
boundary the cubic has one double root and a distinct simple root,
not a triple root. At q=q_0 the quadratic and cubic each have a double
root; all d>=4 are still simple. Thus rank two alone ceases to be
sufficient strictly below q_0, rather than only at q=4.

## 2. Unbounded-rank sign mechanism

Assume E>=R(q). The rank-two discriminant is
A^2(q-1)^2-4(q-1)(E+1), giving the necessity and equivalence
A^2(q-1)>=4(A+2). The equality value A_R=R(q)-1 satisfies

    q=1+4(A_R+2)/A_R^2.

The right side decreases strictly on A_R>0. Direct rational
comparisons show 243/100 < A_R < 24881/10000 in our strip.
In particular 12/5 < A_R < 5/2.

For any cut j between the j-th and (j+1)-st diagonals choose
a_j<lambda<a_(j+1). The monomer-dimer determinant expansion has
positive dimer weights b_i. The left block has determinant sign
(-1)^j, the right block positive. Let L_j and H_(j+1) denote the
positive absolute last and first pivots of the two blocks. Their
recursive denominators are positive, and each pivot is at least its
own absolute diagonal. Splitting matchings across the cut gives

    T_d(lambda)=det(left)det(right)*(1-b_(j+1)/(L_j H_(j+1))).

Thus L_j H_(j+1)>b_(j+1) certifies sign (-1)^j. We give one
cut location for each j, valid at every d>=4. These locations are
strictly ordered because each lies strictly between its two consecutive
diagonals. At lambda=a_1 the sign is positive, and at lambda=a_d it
is (-1)^d: all nonzero matching terms have that sign, and one
matching covers the zero diagonal by its adjacent edge. The d sign
changes force d distinct real roots and exhaust degree d.

### Cut j=1

At the ordinary midpoint, the two diagonal magnitudes equal
g=A(q-1)/2. Here L_1=g, and H_2>g because the right block has a
further positive edge. Since g^2>=b_2 from the quadratic inequality,
the cut is strict.

### Cut j=2 (right extension is essential)

Take h=q, y=1/q, c0=(q+1)/2, lambda=A h c0, g=A(q-1)/2.
All pivots in this paragraph are divided by h. Then

    L_2/h >= g,
    H_3/h >= g+C_R/[A(q^2-c0)+D_R/(A(q^3-c0))],
    B=(q-y)(E+y)=b_3/h^2,
    C_R=(q^2-y)(E q+y),
    D_R=(q^3-y)(E q^2+y).

For d=4 the actual H_4/h is just A(q^2-c0), so the stated upper
bound on that denominator also holds; for d>=5 it follows by bounding
the next pivot below by A(q^3-c0). Multiplying by g gives a sufficient
strict excess

    g^2-B + ((q-1)/2)*C_R/[q^2-c0+D_R/(A^2(q^3-c0))] > 0.

For fixed q,y, the first summand has derivative
A(q-1)^2/2-(q-y)>0 on A>=A_R. The second increases, because C_R
increases and D_R/A^2 decreases. It suffices to check A=A_R.
Here g>=87/25, B<46/3, C_R>180, D_R<3648,
A(q^3-c0)>134.4 and A(q^2-c0)<40. The denominator of C_R
in the bound on H_3/h is less than 68, hence H_3/h>g+2.
Since (87/25)(137/25)>46/3, the cut is strict. These estimates
use only 39/10<=q<=4, 12/5<A_R<5/2, and y<1/3.

### All cuts j>=3: shifted midpoint

Put h=q^(j-1), y=1/h, so 0<y<=1/q^2. Use

    c=(25q+22)/50=(q+1)/2-3/50,
    lambda=A h c,
    ell=c-1, r=q-c, u=c-1/q, v=c-1/q^2,
    B=(q-y)(E+y), C=(1-y)(E/q+y), D=(1/q-y)(E/q^2+y).

The normalized crossing weight is B. The last two left recursions
and positivity of the preceding pivot give

    L_(j-1)/h <= A u + D/(A v),
    L_j/h >= A ell + C/(A u + D/(A v)),
    H_(j+1)/h >= A r.

This applies also at j=3 because L_1/h is precisely the preceding
diagonal magnitude. Therefore a sufficient excess is

    F(A,q,y)=A^2 ell r-B + r C/(u+D/(A^2 v)) > 0.             (1)

For fixed q,y, the derivative of A^2 ell r-B is
2 A ell r-(q-y)>0: ell r=((q-1)/2)^2-(3/50)^2 and A>=12/5.
The positive correction increases strictly because C increases and
D/A^2 decreases. Again only the boundary A=A_R is needed.
Set z=q^2 y, so 0<=z<=1. Multiplying (1) by the positive denominator
A^2 u v+D reduces the required inequality to

    N=(A^2 ell r-B)(A^2 u v+D)+r C A^2 v > 0.               (2)

The following explicit integer polynomial is a certificate for (2).
Put W=A^2, U=W+4A+8, E=A+1; at the boundary q=U/W. Define

    V1=25U-28W, V2=25U-22W,
    V3=25U^2+22UW-50W^2,
    V4=25U^3+22U^2 W-50W^3,
    S1=V1 V2 U^4 -2500(U^3-z W^3)(E U^2+z W^2),
    S2=V3 V4 U+2500(U-z W)(E+z) W^4,
    S=S1 S2+2500 W^2 U^2 V2 (U^2-z W^2)(E U+z W) V4.

Direct denominator clearing gives

    S = 6250000 q^8 W^10 N.

In detail, 2500 q^4 times the first factor of N is
A^2(25q-28)(25q-22)q^4-2500(q^3-z)(E q^2+z);
2500 q^4 times its second factor is
A^2(25q^2+22q-50)(25q^3+22q^2-50)q+2500(q-z)(E+z).
Substitution q=U/W and multiplication by W^5 for each factor
give S1 and S2; the remaining term becomes the displayed last term
of S. Thus (2) follows from S>0.

S has bidegree (24,4). All 125 coefficients of the polynomial

    K(X,Y)=10000^24 (1+X)^24 (1+Y)^4
           S((24300+24881X)/(10000(1+X)),Y/(1+Y))

are strictly positive. This is a finite integer-coefficient identity
and sign check, not a grid test: equivalently, with
t=(10000A-24300)/(24881-24300), the positive coefficients of K are
the (unnormalized) Bernstein coefficients of 10000^24 S on
0<=t,z<=1. Explicitly for s_(i,j)=[A^i z^j]S,

    [X^kY^l]K = sum_(i,j) s_(i,j) 10000^(24-i)
      * sum_(r=0)^min(i,k) binom(i,r) 24300^(i-r) 24881^r
                               binom(24-i,k-r)
      * binom(4-j,l-j),

where out-of-range binomials are zero. The closed rectangle is covered
including endpoints, since at least one product of the Bernstein basis
monomials is positive at each point. Both the expansion of S and all
125 strict integer signs are independently evaluated by the attached
Python and Lean certificates. This proves (2), (1), and the all-rank
sign assertion.

## 3. Exact cubic switch

Write the monic cubic -T_3(lambda)=lambda^3+B_0 lambda^2+C_0 lambda+D_0,
with

    B_0=-(a_1+a_2+a_3),
    C_0=a_1 a_2+a_1 a_3+a_2 a_3+b_2+b_3,
    D_0=-(a_1 a_2 a_3+a_3 b_2+a_1 b_3).

Its discriminant is
Delta=B_0^2 C_0^2-4 C_0^3-4 B_0^3 D_0-27 D_0^2+18 B_0 C_0 D_0.
The reduced polynomial Deltabar=Delta/(q-1)^3 has bidegree (6,7)
in A,q. The exact expansion of

    5^6 10^7 Deltabar(12/5+x,39/10+y)

has a negative constant and strictly positive coefficients at each
of its other 55 possible monomials (0<=i<=6,0<=j<=7).
In particular both partial derivatives of Deltabar are positive
on A>=12/5, q>=39/10. The six positive-A-degree rows and the seven
nonconstant coefficients in the zero-A-degree row are checked exactly
in Lean, as is the expansion from the literal cubic.

At the rank-two boundary, exact substitution and factorization yield

    Delta(A,1+4(A+2)/A^2)
      = -512 (A+2)^8 (A^2+2A+4) H(A) / A^18.

The strictly increasing function H(A)/A^4 goes from -infinity to
+infinity on A>0. Thus H has one positive zero, with exact bracket
24631837/10^7 < alpha_0 < 24631838/10^7. The monotone q(A) map
gives 3.9424637<q_0<3.9424640. The sign of Delta at A_R is
nonnegative precisely when q>=q_0. For q<q_0, monotonicity in A
and the positive leading A coefficient give one crossing alpha_3>A_R;
the implicit function theorem and the positive two partials give
analyticity and strict decrease. At Delta=0 a real cubic's repeated
root must be real. Triple roots have zero first derivative of the
discriminant with respect to any smooth coefficient parameter (use
the depressed cubic discriminant -4p^3-27r^2 at p=r=0), contradicting
the strict A derivative here. This proves all equality statements.
The usual real-cubic discriminant test now establishes (1)<=> (2).

## 4. Multiplicity polynomial and exact scope

If every characteristic root is real, its value is strictly greater
than a_1=A>2, since for a real eigenvector of the irreducible
skew-Jacobi matrix the Rayleigh identity expresses the eigenvalue
as a weighted mean of the diagonal a_i and the vector has a nonzero
coordinate beyond the first. (The first coordinate and the last
cannot be zero by the tridiagonal recurrence.) The two solutions
of z^2+lambda z+1=0 are then negative real. Conversely all negative
roots of P_d imply all characteristic roots real, because P_d is
the reciprocal substitution of T_d and has constant term one.
The finite Aissen--Schoenberg--Whitney characterization gives the
PF-infinity equivalence. This argument covers repeated roots at
the exact boundaries.

Combining with the prior A96 theorem for q>=4, the rank-two-only
real-rootedness boundary is now valid for q>=q_0, and rank three
is the sole additional obstruction in 3.9<=q<q_0. This is an
unbounded-rank theorem, not an integer-only check or an assertion
that q<3.9 behaves similarly. For q<3.9, possible higher-rank
obstructions still require analysis. The original source/priority
gate for P7.13 and its distinct solution count are unchanged.

## 5. Reproduction and verification boundary

Run `python3 ../sims/dual_polar_real97.py` (SymPy) and
`lean ../sims/DualPolarReal97.lean` using Lean 4.36.0-rc2.
The Python checker derives the cubic and pivot expressions, checks
the denominator clearing, derives the homogeneous coefficients,
and tests the exact discriminant factorization and rational bounds.
Lean checks the literal factored-to-expanded pivot coefficient
identity, all 125 positive homogeneous coefficients, the literal
cubic discriminant, the 55 nonconstant shifted coefficients, the
boundary discriminant identity and exact brackets. All nine kernel
declarations passed, with only propext, Classical.choice and
Quot.sound where used; six arithmetic/sign/bracket declarations
are axiom-free. No sorry or native_decide. The determinant/real
analytic bridge is the proof above, not an end-to-end Lean theorem.
The local ZIP was truncated; a valid complete supplied
libleanshared.so and the required olean files were extracted from
the available Zstandard prefix and invoked through an ordinary
C main forwarding argc/argv to exported lean_main. The executable
reported exactly Lean 4.36.0-rc2, commit
b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. No change was made to
the Lean kernel or library. Independent review of the analytic
proof and certificate correspondence is requested.
