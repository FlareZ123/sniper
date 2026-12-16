# Unit-width 5 by 5 interval matrices detect every real quadratic field

**Author/run:** Agent146. This proof includes independent reconstruction
within the author run. It is not a second nonauthor review or a priority claim.

## Theorem

For every positive rational number D, one can effectively construct a
5 by 5 matrix U_D of closed intervals with rational endpoints, **each
interval having width exactly one**, such that:

1. U_D contains exactly one real matrix of rank at most two, and that
   matrix has rank exactly two.
2. The field generated over Q by the entries of this unique matrix is
   exactly Q(sqrt(D)).
3. U_D contains a rational matrix of rank exactly three.

In particular, for every subfield F of R,

    minimum_rank_F(U_D) = 2 if sqrt(D) belongs to F,
                         3 otherwise.                         (T)

The assertion includes rational-square D, in which case the unique
rank-two witness is rational and the first alternative holds for every F.

**Corollary.** For every finite extension F/Q contained in R, there is a
5 by 5 rational interval matrix with all interval widths exactly one whose
real minimum rank is two and whose F-minimum rank is three. Thus no fixed
finite real number field universally realizes attainable real rank two,
even for unit-width 5 by 5 rational interval boxes.

The construction below first gives positive, possibly unequal widths.
It then takes a carefully chosen equal-width subbox and applies one common
rational scalar to every matrix entry. No independent entrywise scaling
or rank-changing translation is used.

## 1. Rational parameters for an arbitrary target squareclass

Fix D>0 in Q and put

    h=2/D,             tau=sqrt(D)=sqrt(2/h).

Choose a positive rational r satisfying

    h<r^2<2h.                                             (1)

Such a rational exists by density. It is computable by enumerating rational
numbers and testing the two strict rational inequalities.

For j=1,2,3 define

    A=(r,2r,3r),       B_j=-h/A_j,       C_j=-A_j-B_j.

Then A_j B_j=-h, every C_j is negative, and C1>C2>C3. Use weights

    lambda=(C2-C3,C3-C1,C1-C2)
      =(r+h/(6r), -2r-2h/(3r), r+h/(2r)).                 (2)

Their signs are (+,-,+), and direct rational identities give

    sum(lambda)=0,       sum(lambda C)=0,
    sum(lambda A)=h/3,    sum(lambda B)=-h/3.               (3)

The original explicit square-root-two example is the special case h=r=1
at the boundary r^2=h of the convenient window (1). For this general proof
we use the strict window, which gives all required signs uniformly for
each chosen target D; the explicit example has its own exact certificates.

## 2. A separating polynomial vanishing at every narrow base

Index the 5 by 5 matrix by 0,...,4. The pivot is t=M00. The four first-row
and four first-column borders are u_i=M0i and v_i=Mi0, for i=1,...,4.
The nine other narrow coordinates are

    a_j=M_(1,j+1),      b_j=M_(j+1,1),
    c_j=M_(j+1,j+1),                         j=1,2,3.

Their rational bases are a=A, b=B, c=C, and all eight border bases are one.
The seven remaining entries, including M11, will have broad intervals.

For general observed coordinates set

    P_j=t a_j-v1 u_(j+1),
    Q_j=t b_j-v_(j+1) u1,
    Z_j=t c_j-v_(j+1) u_(j+1),
    w_j(t)=lambda_j(C_j t-1),
    H=-sum_j w_j(t) P_j Q_j product_(k!=j) Z_k.            (4)

The C_j appearing in w are the fixed rational bases, not the varying c_j.
Equations (3) therefore give sum(w_j(t))=0 for every t.

If t>0 and rank(M)<=2, the scaled Schur matrix S=tM_interior-vu^T has
rank at most one. Put X=S11. Its three relevant 2-minors give

    P_j Q_j=X Z_j.                                      (5)

Multiplying these identities by the other Z factors and using sum(w)=0
shows H=0. This argument divides by no Z_j.

At all seventeen narrow bases,

    P_j Q_j=-h t^2+C_j t+1,       Z_j=C_j t-1.

Thus (3) gives the polynomial identity

    H_base(t)=-Z1 Z2 Z3 sum_j lambda_j(-h t^2+C_j t+1)=0   (6)

for every t. The polynomial will force the narrow coordinates to their
bases; a separate genuine Schur equation will then force the target root.

## 3. Strict coefficient signs at the desired root

At t=tau, let P_j=A_j tau-1, Q_j=B_j tau-1, and Z_j=C_j tau-1 denote
the base Schur entries. Since h tau^2=2,

    P_j Q_j=Z_j.

The window (1) gives

    sqrt(2)<r tau<2.

Consequently all P_j are positive, all Q_j and Z_j are negative, and

    A1 tau-2<0,       A2 tau-2>0,       A3 tau-2>0.

Write K=Z1 Z2 Z3<0. Each narrow parameter occurs at most once in every
summand of H, so H is separately affine in those seventeen parameters.
Its coefficients at the base root are

    partial_(a_j) H = -tau lambda_j Q_j K,
    partial_(b_j) H = -tau lambda_j P_j K,
    partial_(c_j) H =  tau lambda_j K,                    (7)

and

    partial_(v1) H = -K tau h/3,
    partial_(u1) H =  K tau h/3,
    partial_(v_(j+1)) H = lambda_j K(A_j tau-2),
    partial_(u_(j+1)) H = lambda_j K(B_j tau-2).           (8)

For example, the branch-v coefficient consists of its own Q contribution
and the two other Z contributions. At the root these sum to
lambda_j K P_j-lambda_j K. The c coefficient similarly uses
sum(lambda_j Z_j)=0. The v1 and u1 formulas follow from (3).

Every quantity in (7)-(8) is nonzero. Its sign is exactly the original
seventeen-direction pattern:

| Coordinates | Allowed directions |
|---|---|
| a1,a2,a3 | -,+,- |
| b1,b2,b3 | +,-,+ |
| c1,c2,c3 | -,+,- |
| v1,v2,v3,v4 | +,+,+,- |
| u1,u2,u3,u4 | -,+,-,+ |

Assign each narrow coordinate x the interval from x_base to
x_base+sigma_x epsilon, where sigma_x is its indicated sign. By continuity,
choose a rational pivot interval T containing tau in its interior, a
rational epsilon>0, and a rational gamma>0 such that t>0 and

    sigma_x partial_x H >= gamma>0                       (9)

throughout the full product of T and all seventeen narrow intervals.
The derivatives in (9) are polynomial coefficients; the bound is on the
whole product box, not merely on a witness curve.

These choices are effective. At stage ell, put N=10^ell and let
m=floor(sqrt(floor(D N^2))). Use the pivot interval
[(m-1)/N,(m+2)/N] and epsilon=1/N. The slightly enlarged bracket keeps
tau strictly inside even if D is a rational square. Exact rational
interval evaluation of all seventeen signed coefficient formulas eventually
certifies positive lower endpoints, because the boxes shrink to the base
root where every coefficient is strictly positive in its chosen direction.

## 4. Global rigidity and the unique quadratic witness

Holding t fixed, change the seventeen narrow coordinates one at a time
from their bases to an arbitrary allowed point. Every intermediate point
remains in the same box. Separate affinity, (6), and (9) give the exact
finite telescoping inequality

    H>=gamma sum_x delta_x,       delta_x>=0.              (10)

Therefore a matrix of rank at most two, which has H=0, must have every
narrow coordinate equal to its rational base.

At those bases, eliminate X between the first two equations (5). Direct
expansion gives

    P1 Q1 Z2-P2 Q2 Z1
       =(C1-C2)t(h t^2-2).                               (11)

Here C1-C2>0 and t>0. Hence rank at most two forces t=tau.
At that value P1Q1=Z1 and Z1<0, so (5) forces X=1.

Define the real matrix by its borders, its pivot tau, its narrow bases,
and the seven remaining entries

    M11=2/tau,
    M_(j+1,k+1)=(A_k B_j+h)tau-A_k-B_j  (j!=k).          (12)

At h tau^2=2, its scaled Schur matrix is the outer product

    (1,Q1,Q2,Q3)^T (1,P1,P2,P3).

Its rank is at most two, while its leading 2-minor is
tau(2/tau)-1=1. Thus its rank is exactly two.

All seven entries in (12) are finite. Choose a rational C>0 strictly larger
than their absolute values, and assign each of those positions [-C,C].
One can obtain C effectively by rational interval evaluation on a sufficiently
small positive T. This completes a rational positive-width box B_D containing
the real witness.

The witness is unique. Equations (10)-(11) fix all narrow coordinates and
the pivot. Then X=1 fixes the first row and first column of the rank-one
scaled Schur matrix, and its nonzero pivot fixes every remaining entry.

Every witness entry belongs to Q(tau). Conversely its pivot is tau, so
the field generated by its entries is exactly Q(tau). In particular, B_D
contains an F-matrix of rank at most two exactly when tau belongs to F.

## 5. Rational rank-three matrices approach the witness

For a positive rational q near tau, retain all seventeen narrow bases and
put

    M00(q)=q,             M11(q)=2/q,
    M_(j+1,k+1)(q)=(A_k B_j+h)q-A_k-B_j.                  (13)

The last formula is also valid when j=k: A_j B_j+h=0 makes the entry
exactly C_j. Thus all seventeen narrow values remain at their required
endpoints for every q.

With P_j(q)=q A_j-1 and Q_j(q)=q B_j-1, the scaled Schur matrix is

    (1,Q(q))^T(1,P(q))
      +(h q^2-2)(0,1,1,1)^T(0,1,1,1).                   (14)

Its rank is at most two, hence the full matrix has rank at most three.
The leading 3-minor equals

    (h q^2-2)/q.                                        (15)

Choose rational q close to tau with q!=tau; in a positive neighborhood
this makes (15) nonzero. Such a choice exists whether tau is irrational
or rational. The matrix then has exact rank three and tends entrywise to
the unique real rank-two witness as q tends to tau.

The seven broad entries and the pivot of the real witness were placed
strictly inside their intervals. Therefore every sufficiently close
rational q produces a matrix of (13) inside B_D. This proves an F-rank
upper bound of three for every subfield F, because all these matrices are
rational. Combined with section 4, it proves the field criterion for B_D.

## 6. Equal-width subboxes and one common scaling

Let the eight free positions mean the pivot and the seven entries (12).
Their real-witness values lie strictly inside their current intervals.
Choose a positive rational eta smaller than epsilon and smaller than each
of the finitely many distances from those eight values to their interval
endpoints.

At every narrow position, shrink the interval to the one-sided interval
of width eta with the same rational base endpoint and the same direction.
At every free position with witness value z, choose a rational a such that

    a<z<a+eta

and [a,a+eta] is contained in the original interval. Such a rational a
exists by density and the choice of eta. This yields a rational subbox
V_D in which every one of the 25 intervals has width eta, the same unique
rank-two witness remains present, and its eight free coordinates remain
strictly interior.

The rational family (13) has all narrow entries fixed at the base endpoints
and converges to the witness in the free coordinates. Hence a sufficiently
close rational q!=tau still gives a rank-three matrix in V_D.

Finally multiply **every entry of every matrix** in V_D by the same positive
rational number 1/eta. The resulting box U_D has rational endpoints and
all 25 widths exactly one. This global scalar preserves rank and preserves
membership of matrix entries in every subfield F of R. It preserves uniqueness
as well. The scaled witness has pivot tau/eta, so its entry field is still
exactly Q(tau). This proves all parts of the theorem.

All choices can be found with exact rational searches: strict algebraic
inequalities against tau can be tested by positive rational square
comparisons, and the continuous rational witness coordinates can be bounded
by interval arithmetic. The construction is therefore effective, although
no uniform endpoint-size or runtime bound is asserted here.

## 7. No finite real number field is universal

Let F/Q have finite degree d. Choose m distinct positive primes with 2^m>d.
Their squareclasses are independent: a nonempty product of distinct primes
has odd valuation at each prime in that product and cannot be a rational
square. The multiquadratic field generated by their square roots has degree
2^m over Q.

One standard proof of this degree statement is inductive. The field from
the first m-1 independent squareclasses has a basis of square-root monomials
and the independent sign-change automorphisms. A new square root already
in that field would be a common eigenvector for all sign changes, hence a
rational multiple of one basis monomial; this would contradict independence
of its squareclass. Each new root therefore doubles the degree.

If F contained all m prime square roots, it would contain that degree-2^m
subfield, contrary to the tower law and 2^m>d. Select a prime p whose positive
square root is missing from F and apply the theorem with D=p. Equation (T)
then gives real minimum rank two and F-minimum rank three in a unit-width
5 by 5 rational interval box.

## Verification scope and relationship to the fixed example

The explicit D=2, r=1 box in `positive-width-five-proof-agent146.md` has
separate exact interval certificates, explicit witnesses, and a Lean
development of its literal rational obstruction. This general theorem is
a mathematical extension of the same separating-polynomial mechanism;
its arbitrary-D construction and unit-width selection have not been
claimed fully formalized by that fixed-instance Lean development.

The earlier six-by-six parameter family remains a valid independently
checked construction. The present theorem improves the matrix order and
allows every positive rational squareclass, then equalizes all widths.
No assertion of global minimality for order five is made here.
