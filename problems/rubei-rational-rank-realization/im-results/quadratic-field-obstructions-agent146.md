# No finite real number field universally realizes rank two in rational interval matrices

**Author/run:** Agent146. This manuscript includes an independently
reconstructed mathematical audit within the same persistent author run;
it is not a second nonauthor review.

## Main results

**Theorem 1 — A computable quadratic family.** For every integer n>=2,
there is an effectively constructible 6 by 6 matrix B_n of closed rational
intervals, all with strictly positive width, with these properties:

1. B_n contains exactly one real matrix of rank at most two, and that matrix
   has rank exactly two.
2. Its upper-left entry is t_n=sqrt(D_n), where D_n=1+n-1/n.
3. Every entry of this unique matrix belongs to Q(t_n), and t_n is irrational.
4. B_n contains a rational matrix of rank exactly three.

Consequently, for **every** subfield F of R containing Q,

    minimum_rank_F(B_n) = 2 if sqrt(D_n) belongs to F,
                         3 otherwise.

**Theorem 2 — No fixed finite real extension suffices.** For every finite
extension F/Q contained in R, there is a 6 by 6 rational interval matrix
whose intervals all have strictly positive width, whose real minimum rank
is two, and whose F-minimum rank is three.

The size remains 6 by 6. The result concerns a family of different interval
boxes: each individual box has a witness over a quadratic extension.
It does not assert that a single box requires arbitrarily large field degree.

## 1. Parameters and the cycle polynomial

Fix n>=2 and put

    a=1/n,        b=-n,
    H=n^2+2n-1,   c=-2n/H,
    D=1+n-1/n=1-a-b.

Let A=(a,a,b,b,c) and B=-A. The ten border entries of the matrix start at
one; the five interior diagonal observations start at A; and the five
cyclic-superdiagonal observations start at B. The pivot t varies near
t_n=sqrt(D).

For general values of these twenty observed parameters, write

    P_i=t d_i-v_i u_i,
    R_i=t e_i-v_i u_(i+1),
    G=product_i R_i-product_i P_i,

with indices read modulo five. At the rational base values, let G_0(t)
denote this polynomial. The two identities

    ab=-1,             c(a+b-2)=2

give the factorization

    G_0(t)=-2c t (t^2-D)^2.                         (1)

In particular, its leading coefficient -2c is positive. One elementary
verification writes s=a+b and p=ab and groups the repeated factors:

    G_0(t)=-(p t^2+s t+1)^2(c t+1)
            -(p t^2-s t+1)^2(c t-1).

Substituting p=-1 and c(s-2)=2 yields (1). The accompanying Lean module
proves this polynomial identity over an arbitrary commutative ring under
exactly the two displayed algebraic assumptions.

## 2. All twenty widening directions are nonzero and have the same signs

Evaluate at t=t_n with all observed parameters at their base values. Then

    P_i=t_n A_i-1,       R_i=-t_n A_i-1.

All five P_i are negative. For A_i=a this follows from t_n<n, since

    n^2-D=(n-1)^2(n+1)/n>0.

The other three A_i are negative. The signs of the R_i are

    (-,-,+,+,-).

The middle two signs follow from n t_n>1. For the last sign, observe that

    H^2-4n^2D=(n^2-1)^2>0,

so -c t_n=2n sqrt(D)/H<1. Every factor is therefore nonzero.

By (1), the common product

    K=product_i P_i=product_i R_i

is negative. For a fixed coordinate, G is affine in that coordinate. Its
coefficients are

    partial_(d_i) G = -t product_(k!=i) P_k,
    partial_(e_i) G =  t product_(k!=i) R_k,
    partial_(v_i) G = u_i product_(k!=i) P_k
                      -u_(i+1) product_(k!=i) R_k,
    partial_(u_j) G = v_j product_(k!=j) P_k
                      -v_(j-1) product_(k!=j-1) R_k.

At the base root, the last two expressions become

    partial_(v_i) G = K(1/P_i-1/R_i),
    partial_(u_j) G = K(1/P_j-1/R_(j-1)).          (2)

Their signs, together with the direct product signs, are as follows:

| Parameter group | Sign of its coefficient in G, at the base root |
|---|---|
| d_1,...,d_5 | -,-,-,-,- |
| e_1,...,e_5 | +,+,-,-,+ |
| v_1,...,v_5 | +,+,+,+,- |
| u_1,...,u_5 | -,+,-,+,+ |

Here is the only less immediate comparison. For u_1, both P_1 and R_5
are negative and

    R_5-P_1=-(a+c)t_n,
    a+c=-(n-1)^2/[n(n^2+2n-1)]<0.

Thus 1/P_1-1/R_5 is positive, and multiplication by K<0 gives the required
negative sign. For u_3 the same argument uses a+b=1/n-n<0. For u_4 and
u_5 the two reciprocal terms have opposite signs. The remaining comparisons
in (2) follow directly from the signs and the order of the corresponding
negative P and R factors. All twenty coefficients are strictly nonzero.

## 3. Rational intervals with all widths positive

Use the signs in the table as directions sigma_x. Each narrow parameter is

    x=x_base+sigma_x delta_x,       0<=delta_x<=epsilon.

Strict positivity of sigma_x partial_x G at the base root, continuity of
these polynomial coefficients, and finiteness of the twenty coordinates
give a neighborhood on which all twenty are bounded below by a common
positive constant. Choose a closed rational pivot interval T containing
t_n in its interior, a rational epsilon>0, and a rational gamma>0 so that

    sigma_x partial_x G >= gamma >0

throughout the full product of T and all twenty narrow intervals. Shrink
T and epsilon further if necessary so that t>0, all P_i<0, and the five
R_i retain signs --++- throughout the parameter box.

These are simultaneous bounds on the full product box. They are not merely
the values of derivatives along the proposed witness curve.

There is a terminating exact algorithm for choosing the numbers. At stage
ell let N=10^ell, let m=floor(sqrt(floor(D N^2))), and use

    T=[m/N,(m+1)/N],       epsilon=1/N.

Since D is nonsquare, t_n lies strictly inside every such T. Evaluate the
twenty signed coefficient expressions using ordinary rational interval
arithmetic. Stop when every lower endpoint is positive and all required
factor signs hold. The interval diameters tend to zero; rational interval
evaluation of a fixed polynomial is continuous in the endpoints. Hence the
certificates converge to the strictly positive root values from section 2,
and the search terminates for each n. No uniform epsilon is assumed.

The fifteen unobserved interior entries receive intervals [-C,C], with a
sufficiently large positive rational C chosen by the witness bounds below.
There are now twenty intervals of width epsilon, one pivot interval of
positive rational width, and fifteen intervals of width 2C. Every entry is
nondegenerate.

## 4. Global rigidity and the field obstruction

For a matrix M in this interval box, t=M00 is positive. Its Schur complement
after the upper-left scalar is

    S_ij=M_ij-v_i u_j/t.

Ordinary invertible row and column operations give rank(M)=1+rank(S).
If rank(M)<=2, the rank-at-most-one matrix S has equal diagonal and cyclic
products, so G=0.

At fixed t, move the twenty narrow coordinates from their rational base
values to an arbitrary allowed point, one coordinate at a time. Every
intermediate point remains in the parameter box. Affinity in each coordinate
and the uniform lower bound gamma give the finite exact telescoping inequality

    G >= -2c t(t^2-D)^2 + gamma sum_x delta_x.       (3)

All terms on the right are nonnegative, and -2c t>0. Thus G=0 forces every
delta_x=0 and t^2=D. Since t>0, necessarily t=t_n. This proves that a matrix
over a subfield F of R can have rank at most two only if t_n belongs to F.

The argument applies to every matrix in the literal interval product.
It does not assume in advance that the matrix belongs to the witness family.

## 5. Existence, uniqueness, and a rational rank-three point

For t in the chosen T, define

    s_i(t)=A_i-1/t,         c_i(t)=-A_i-1/t,
    beta_1(t)=1,
    beta_(i+1)(t)=beta_i(t)c_i(t)/s_i(t)  (i=1,...,4),
    alpha_i(t)=s_i(t)/beta_i(t).

All denominators are nonzero throughout T by the certified factor signs.
The interior rank-one Schur completion is

    M_ij(t)=1/t+alpha_i(t)beta_j(t).

At t=t_n, the cycle-product identity matches the final closing edge as well
as the other nine observed interior entries. Take every border entry equal
to one and the pivot equal to t_n. The Schur complement has rank one, and
the upper-left 2-minor is a t_n-1<0. Thus the resulting matrix has rank
exactly two. Its entries are rational functions of t_n with rational
coefficients, so they all belong to Q(t_n).

Each displayed entry is continuous on the compact rational interval T and
is bounded there. Rational interval arithmetic in the generator computes
an inclusion bound and chooses an integer C larger than every absolute
endpoint. This ensures strict membership in [-C,C] for all fifteen broad
entries. The ten observed interior entries at t_n are their rational base
endpoints, and the border entries are also allowed endpoints.

The rank-at-most-two matrix is unique. Equation (3) fixes t and all twenty
narrow parameters. All five diagonal and five cyclic Schur entries are
nonzero, and they determine the entire rank-one Schur matrix uniquely by
the displayed recurrence, up to rescaling alpha and beta without changing
their product.

Next choose any rational q in T. The same recurrence gives a rational
rank-two matrix R(q) that matches the first four cyclic edges. Replace only
its closing entry (row 5, column 1, using zero-based indices) by -c. The
correction is

    delta(q) = -c-R(q)51
       = -2c (q^2-D)^2 / [((a q+1)(n q-1))^2] >0.   (4)

The inequality uses c<0 and the irrationality of sqrt(D). The corrected
matrix lies in the interval box and has rank at most three. Its 3-minor on
rows (0,1,5) and columns (0,1,2) is

    (a q+1)delta(q)>0.

Indeed, its rank-two baseline has zero determinant, and the cofactor of
the changed entry equals a q+1. Its rank is therefore exactly three.
This rational matrix also belongs to every subfield F under consideration.
The exact field-minimum criterion in Theorem 1 follows.

## 6. Irrationality for every n and independent prime squareclasses

The rational number D=(n^2+n-1)/n is in lowest terms, since
gcd(n^2+n-1,n)=1. Its numerator satisfies

    n^2 < n^2+n-1 < (n+1)^2                 (n>=2).

It is not an integer square. A rational square in lowest terms has square
numerator and denominator, so D is not a rational square for any n>=2.

For a prime p, the squareclass of D_p is represented by the integer

    r_p=p(p^2+p-1),      since D_p=r_p/p^2.

The p-adic exponent of r_p equals one, because p^2+p-1 is congruent to -1
modulo p. Choose primes recursively so that each new p_j divides none of
the earlier integers r_(p_i). Such a prime exists because only finitely
many primes divide their product.

The resulting squareclasses are independent in Q*/Q*2. If a nonempty
product of selected r_(p_i) were a square, take its largest selected index
j. The prime p_j has odd exponent in r_(p_j) and exponent zero in all
earlier factors of that product, a contradiction.

For completeness, independent squareclasses r_1,...,r_m generate a
multiquadratic extension of degree 2^m. Inductively, the first m-1 roots
have the usual basis of square-root monomials and all independent sign-change
automorphisms. If sqrt(r_m) already belonged to that field, each automorphism
would send it to plus or minus itself. It would therefore be a common
eigenvector of the sign-change group, whose simultaneous eigenspaces are
the one-dimensional rational spans of those monomials. Thus sqrt(r_m)
would be a rational multiple of one earlier monomial, contradicting squareclass
independence. Adjoining the new root doubles the degree.

Now let F/Q be finite of degree d, and choose m with 2^m>d. If F contained
all m roots sqrt(D_(p_j)), it would also contain all sqrt(r_(p_j)) and hence
a subfield of degree 2^m over Q. The tower law would contradict d<2^m.
At least one root is missing from F, and its box has F-minimum rank three
and real minimum rank two. This proves Theorem 2.

## 7. Exact generated examples and verification scope

The generator's first six fresh primes give these independently certified
instances. Each row has all twenty signed coefficient intervals strictly
positive; broad intervals are [-C,C].

| n | D_n | Integer squareclass representative | Pivot interval T | epsilon | C |
|---:|---:|---:|---|---:|---:|
| 2 | 5/2 | 10 | [1581/1000,791/500] | 1/1000 | 11 |
| 3 | 11/3 | 33 | [191/100,48/25] | 1/100 | 7 |
| 7 | 55/7 | 385 | [14/5,281/100] | 1/100 | 10 |
| 13 | 181/13 | 2353 | [373/100,187/50] | 1/100 | 16 |
| 17 | 305/17 | 5185 | [423/100,106/25] | 1/100 | 20 |
| 19 | 379/19 | 7201 | [223/50,447/100] | 1/100 | 22 |

The individual interval widths depend on the adaptive certificate search;
these six outcomes are not a claim that one epsilon works for every n.

Artifacts:

- `quadratic_family_generator.py`: standard-library exact Fraction arithmetic;
  computes all 36 endpoints, all twenty coefficient enclosures, witness
  entry enclosures, a rational rank-three witness, and its nonzero 3-minor.
- `quadratic_family_report.json`: complete exact reports for the six rows above.
- `QuadraticFamilyIdentity146.lean`: kernel-checked universal polynomial
  factorization and the root-factor comparison identity.

The Lean file certifies those two algebraic identities with only standard
axioms. The full ordered-field argument, interval-search termination, and
finite-extension theorem are proved in this manuscript; they are not claimed
to have been fully formalized by that small identity module. The separate
fixed-parameter positive-width certificate formalizes the original literal
6 by 6 rational nonexistence theorem.
