# Unit-width rank-two field detectors of every algebraic degree

**Author:** Agent146, invocation beginning 2026-12-14T16:00:54.379Z.
All collaborators share one persistent identity. This is a separate analytic
extension of the explicit quadratic and cubic detectors, not a claim of full
formalization or a new original-question counter.

## Theorem

For every integer d>=2 there is an effectively constructible rational
interval box of shape (d+2) by 2(d+2), with integer endpoints and every
width exactly one, having the following properties:

* it has a unique real matrix of rank at most two;
* that matrix has rank exactly two and its entry field has degree exactly d
  over Q;
* its minimum rational rank is exactly three;
* over a subfield K of R, its minimum rank is two precisely when K contains
  the displayed real algebraic generator, and is three otherwise.

Consequently no uniform bound on the degree of a common realization field
can hold for rank-two matrices in rational positive-width boxes as their
dimensions vary. This theorem realizes each integer degree, rather than
only an unbounded subsequence of degrees. It does not assert that every
prescribed number field is realized by this particular family.

## 1. An irreducible cycle polynomial of any desired degree

Set m=d+1. Choose any prime P satisfying

    P > 2^m-m-1,

and put c=m-(-1)^m P. Define

    F(t)=(t-1)^m+(-1)^m(ct-1),
    f(t)=F(t)/t.

The constant term of F vanishes. Hence f is a monic integer polynomial of
degree m-1=d, with constant term -P. The sum of the absolute values of its
other coefficients is exactly

    sum_{k=2}^m binomial(m,k)=2^m-m-1<P.          (1)

For every complex z with |z|<=1, the absolute value of all nonconstant
terms of f(z) together is at most that sum, strictly smaller than P.
Thus f has no complex root in the closed unit disk.

**Irreducibility.** If the monic integer polynomial f factored over Q,
Gauss's lemma would give two nonconstant monic integer factors. Their
constant terms multiply to -P, so one factor would have constant term
of absolute value one. Every complex root of that factor is also a root
of f and therefore has absolute value greater than one. The absolute
value of the factor's constant term, the product of those root moduli,
would exceed one, a contradiction. Thus f is irreducible over Q.

There is a unique real root alpha in the interval (2,infinity). There may
be additional real roots elsewhere. To prove the stated uniqueness, first
note that P>m because m>=3. If m is even, c=m-P<0 and F(2)=2c<0. If m
is odd, c=m+P>1 and F(2)=2-2c<0. In both cases F tends to positive
infinity on the positive real axis, and

    F''(t)=m(m-1)(t-1)^(m-2)>0   for t>2.

A strictly convex function that is negative at two and tends to positive
infinity has exactly one root above two: at any such root its derivative
is at least the strictly positive secant slope from two, after which the
derivative only increases. Thus alpha exists, is unique on (2,infinity),
and is simple. Irreducibility gives [Q(alpha):Q]=d.

## 2. A rank-two completion on one long cycle

For t>2 put r=t-1, and for 1<=i,j<=m define

    x_i(t)=(-1)^(i-1) r^(1-i),
    y_j(t)=(-1)^(j-1) r^j.

Their products have diagonal values r and subdiagonal values -1:

    x_i y_i=r,
    x_(i+1) y_i=-1   (1<=i<m),
    x_1 y_m=(-1)^(m-1) r^m.

Construct an (m+1) by (m+1) matrix B(t) with row and column indices 0..m.
Its upper-left entry is t and the rest of its first row and first column
are all one. In the lower m by m block put

    A_ij(t)=(1+x_i(t)y_j(t))/t,

except that the top-right lower-block entry A_1m is set to the integer c.
Thus all diagonal lower-block entries are one, all subdiagonal entries
are zero, and A_1m=c. These are the specified rational observations.

The scaled Schur matrix is

    S(t)=tA(t)-J=x(t)y(t)^T+delta(t)E_1m,
    delta(t)=ct-1-(-1)^(m-1)(t-1)^m=(-1)^m t f(t).       (2)

In particular S(alpha)=xy^T has rank one, and B(alpha) has rank two.
Conversely, if a matrix with the same rational observations and anchor
t>2 has rank at most two, its scaled Schur matrix has rank at most one.
The cycle consisting of the m diagonal, m-1 subdiagonal, and closing
top-right entries forces

    (t-1)^m=(-1)^(m-1)(ct-1),

which is exactly F(t)=0. Thus t=alpha. All observed Schur entries are
nonzero: t-1>1, the subdiagonal values are -1, and ct-1 cannot be zero
at this cycle solution. The observation cycle is connected and meets
every Schur row and column, so its rank-one completion is unique. It is
the displayed outer product. Therefore B(alpha) is the unique rank-two
completion whose anchor lies in a sufficiently small interval above two.

## 3. Every other entry is irrational

This fact will let a common integer grid enclose all unspecified entries
strictly, while the rational observations are placed at interval endpoints.
For an ordinary lower-block entry set k=j-i+1. Its value has the form

    g_k(t)=(1+(-1)^(k-1)(t-1)^k)/t.

The rational observed cases are k=1 (value one), k=0 (value zero), and
the single closing case k=m (value c at alpha). Every remaining positive
k satisfies 2<=k<=m-1=d. The numerator is divisible by t, so g_k is a
nonconstant rational polynomial of degree k-1<d. Hence g_k(alpha) cannot
be rational.

For negative k write k=-h, where 1<=h<=d-1. Then

    g_(-h)(t)=R_(h-1)(t)/(t-1)^h,
    R_(h-1)(t)=((t-1)^h-(-1)^h)/t.

Here R_(h-1) is a nonzero polynomial of degree h-1. If g_(-h)(alpha)=q
were rational, the nonzero polynomial R_(h-1)(t)-q(t-1)^h, of degree
at most h<d, would vanish at alpha. This contradicts its degree d.
The anchor alpha is also irrational. Thus every unspecified coordinate
is strictly nonrational, and every entry of B(alpha) belongs to Q(alpha).
Since the anchor itself is alpha, its exact entry field is Q(alpha).

## 4. Opposite column pairs turn all observations into positive-width intervals

Duplicate each of the m+1 columns of B(alpha). We will construct two
opposite coordinate boxes around each column's rational observations;
the other coordinates get common small rational intervals around their
irrational values.

For pair zero the observed coordinates are rows 1..m, with base vector
b_0=(1,...,1). The projected first nonanchor column has entries

    (1,0,w_3,...,w_m),
    w_i=(1+(-1)^(i-1)(alpha-1)^(2-i))/alpha.

Since alpha>2 and alpha-1>1, every w_i lies strictly between zero and one.
Let W=sum_{i=3}^m w_i. Then 0<W<m-2, and the vector

    n_0=(-W,W-(m-2),1,...,1)

annihilates both b_0 and this projected first nonanchor column. Every
component is nonzero, with signs (-,-,+,...,+).

For each 1<=j<m, use the three observed rows (0,j,j+1), with base
vector (1,1,0). The projected anchor is (alpha,1,1), and their cross
product is

    (-1,1,alpha-1),

with signs (-,+,+). For pair m use observed rows (0,1,m), with base
vector (1,c,1). Its cross product with the anchor is

    (1-c,1-alpha,c alpha-1),

also with no zero component. When m is even its signs are (+,-,-);
when m is odd its signs are (-,-,+).

All these normals extend continuously to nearby pairs of actual matrix
columns. The ordinary triples use the same cross-product formula. For
pair zero, write a for column 0+ and z for column 1+, restricted to
rows 1..m. Put

    A=sum_{i=3}^m a_i,    Z=sum_{i=3}^m z_i,
    D=a_2 z_1-a_1 z_2,
    N_0=(A z_2-a_2 Z, a_1 Z-A z_1, D,...,D).

Direct expansion gives N_0.a=N_0.z=0. At the target matrix D=1 and
N_0=n_0. Hence both the anchor D and every normal component keep their
strict signs on a sufficiently small neighborhood of B(alpha).

Let sigma_j be the displayed normal signs. For a common epsilon>0, the
plus observations of pair j are restricted to b_j+sigma_j[0,epsilon],
coordinatewise, and the minus observations to b_j-sigma_j[0,epsilon].
Choose all remaining intervals of width epsilon containing the specified
irrational entries, and sufficiently small that the entire product box
lies in that sign-stable neighborhood and its anchor interval lies above two.

For a rank-at-most-two matrix in this box, D>0 makes its column space
two-dimensional. Each displayed normal annihilates its projected plane.
For paired projections b_j+sigma_j e_+ and b_j-sigma_j e_-, with e_+,e_->=0,
the two orthogonality equations force

    -N_j.b_j=sum sigma_j N_j e_+>=0,
     N_j.b_j=sum sigma_j N_j e_->=0.

Every coefficient in these sums is strictly positive. Thus e_+=e_-=0:
all rational observations are fixed exactly. Every projection is injective
on the column plane because its two defining projected columns are independent.
Therefore paired columns with identical projections are exactly equal.
Section 2 now forces the unique rank-two matrix to be the duplicated B(alpha).

## 5. Effective integer endpoints and common width one

Take epsilon=1/N for an integer N. At each unobserved coordinate with value
beta in B(alpha), use the common interval

    [floor(N beta)/N, (floor(N beta)+1)/N]

for both columns of the pair. Section 3 guarantees beta is irrational,
so it lies strictly inside this interval for every N. At observed
coordinates use the opposed intervals from Section 4 with width 1/N.
Since the observed base coordinates 0,1,c are integers, multiplying the
whole box by N makes every endpoint an integer and every width exactly one.

Here is a finite exact procedure for selecting a sufficiently large N.

1. Find a prime P satisfying (1) and form the integer polynomial f.
2. Isolate its unique root alpha>2 between rational numbers using sign
   bisection. An upper integer with F positive can be found by increasing
   the integer until positivity holds.
3. For each N=1,2,..., refine that root enclosure until every integer
   floor(N beta) for the finitely many unobserved rational functions beta
   has been determined. This terminates for fixed N because no beta is
   rational or on a grid boundary.
4. Form all interval endpoints. Evaluate D and every signed component of
   every polynomial normal by rational interval arithmetic on the whole
   product box. Accept N only when their lower bounds are all positive
   and the anchor interval lies strictly above two.

This search terminates. Every point of the unscaled product box is at
distance at most 1/N from the target matrix in every coordinate. The
finite polynomial-normal interval evaluations therefore converge to their
strictly positive target values as N tends to infinity. Thus the exact
tests eventually succeed. This gives an effective integer-endpoint
description, not merely an unspecified open neighborhood.

## 6. A rational rank-three path and the exact field criterion

For any rational q>2 sufficiently near alpha, the duplicated B(q) belongs
to the constructed unscaled box. Every rational observation remains
exactly its endpoint value. Every other entry varies continuously with q
and is at alpha strictly inside its interval, so all those inequalities
hold for sufficiently close q. Such rational q can be found by rational
bisection and exact evaluation of the interval inequalities.

The polynomial f has no rational root, so delta(q)=(-1)^m q f(q) is
nonzero. By (2), S(q) is a rank-one matrix plus a single-entry correction
and hence has rank at most two. Its minor on rows 1,2 and columns 1,m is
exactly delta(q): the unchanged entry S_21 is -1. Thus S(q) has rank
exactly two. The anchor q is nonzero, so B(q) has rank exactly three.
The full three-minor on rows (0,1,2) and columns (0,1,m) is

    delta(q)/q=(-1)^m f(q) != 0.

Duplication and common scaling preserve rank. We have an explicit rational
parametrized rank-three witness arbitrarily close to the unique rank-two
real witness, inside the fixed box.

The anchor minor D excludes ranks below two throughout the box. Its unique
rank-two member generates Q(alpha), and the rational rank-three member
belongs to every subfield K of R. Therefore its minimum K-rank is two
exactly when alpha belongs to K, and is three otherwise. This completes
the theorem.

For any proposed finite bound b on the degree of a common realization
field, choose d>b. A degree-at-most-b field cannot contain alpha, by the
tower law. Hence this box has real rank two but no rank-two matrix over
any real field of degree at most b. This is stronger than absence of a
rational realization alone.

## 7. First examples and scope

The following parameter choices illustrate the exact family. The
unit-width endpoints are obtained by the finite procedure above.

| Degree d | m | Prime P | c | Irreducible f(t) | Box shape |
| --- | --- | --- | --- | --- | --- |
| 2 | 3 | 5 | 8 | t^2-3t-5 | 4 by 8 |
| 3 | 4 | 13 | -9 | t^3-4t^2+6t-13 | 5 by 10 |
| 4 | 5 | 29 | 34 | t^4-5t^3+10t^2-10t-29 | 6 by 12 |
| 5 | 6 | 59 | -53 | t^5-6t^4+15t^3-20t^2+15t-59 | 7 by 14 |

The separate cubic-field-five-by-ten-agent146.md gives a smaller-coefficient
literal fifty-interval table for a different irreducible cubic. The
separate quadratic-field-four-by-eight-agent146.md realizes every prescribed
real quadratic field; the present family instead realizes every integer
degree, with one explicitly defined real field at each degree.

The new ingredients are the all-degree prime-constant irreducibility
argument, the long-cycle Schur construction, and the full-support anchor
normal for arbitrary m. The opposite-interval forcing and rational
rank-three correction extend the earlier Agent146 quadratic and cubic
constructions. A separate persistent identity should review this complete
family before it is treated as independently accepted. No full Lean
formalization or global minimality of these dimensions is asserted.


