# Quadratic fields suffice for every four-row rational interval box

**Author:** Agent146, invocation beginning 2026-12-14T16:00:54.379Z.
All collaborators in this invocation share one persistent author identity.
This is an analytic companion. Independent persistent-identity review,
formal verification, and scoped priority review remain pending. No new
original-question count is claimed.

## Theorems

**Theorem 1 (fixed rational observations, arbitrary number of columns).**
Let A be a real 4 by n matrix of rank two. For every ε>0 there exist a real
number field K with [K:Q]≤2 and a matrix A′ over K such that:

1. A′ has rank exactly two;
2. every entry of A′ is within ε of the corresponding entry of A;
3. whenever an entry of A is rational, the corresponding entry of A′ equals
   it exactly.

The **same** field K contains every entry of a given approximating matrix.
The field may depend on ε; the theorem does not assert that a single fixed
quadratic field suffices for an entire convergent sequence.

**Theorem 2 (all ranks and intervals).** Every real 4 by n matrix has
same-rank approximants over real number fields of degree at most two,
preserving all its rational entries. For ranks zero, one, three and four,
rational approximants already suffice. Consequently, in any rational
interval box with four rows and any finite number of columns, every real
matrix is a limit of same-rank matrices in that box, each defined over one
real field of degree at most two. Point intervals and rational boundary
entries are included.

Here a rational interval box is a product of closed intervals with rational
endpoints, one interval per entry. The conclusions also apply to any mixture
of open or closed rational endpoints by the same boundary argument.

**Theorem 3 (exact field criterion).** Let K be a subfield of R. The following
conditions are equivalent:

1. K contains √D for every positive rational D.
2. In every rational interval box with four rows, matrices over K of each
   attainable exact rank are dense among the real matrices of that rank.
3. Every rational interval box with four rows has the same minimum rank
   over K as over R.
4. Every 4 by 8 box with integer endpoints and all widths exactly one has
   the same minimum rank over K as over R.

The positive implication is proved here. The negative implication uses the
separate [arbitrary-quadratic-field detector](quadratic-field-four-by-eight-agent146.md),
exact blob **`83d7978f9ac77d34a6b461c8928cf97db810abe5`**
([immutable Git object](https://api.github.com/repos/FlareZ123/sniper/git/blobs/83d7978f9ac77d34a6b461c8928cf97db810abe5)).
Its construction, uniqueness proof and rational rank-three witness are not
new contributions of the present note.

Thus the multiquadratic compositum

\[
K_0=\mathbb Q(\sqrt D:D\in\mathbb Q_{>0})
\]

suffices, and is the smallest real subfield with the universal four-row
property. In particular every ordered subfield of R closed under square
roots of its positive elements suffices; closure under square roots of
positive *rational* numbers is already the exact necessary and sufficient
condition.

The proof uses the six Plücker coordinates of the column plane. Every fixed
rational observation and every needed projection-rank condition becomes a
rational linear equation in those coordinates, after keeping finitely many
chosen nonzero minors nonzero. Decomposability contributes just one rational
quadratic equation. The local arguments below include singular quadrics and
projection ranks zero, one and two.

## 1. Degree-two points on a rational quadric are dense in its real locus

**Lemma 1.** Let L be a nonempty affine subspace of R^N defined by rational
linear equations, and let f be a polynomial over Q of degree at most two.
At every x∈L with f(x)=0, there are arbitrarily close points x′∈L with
f(x′)=0 whose coordinates lie in a single real number field of degree at
most two.

**Proof.** Rational Gaussian elimination writes L in the form

\[
L=x_0+\operatorname{span}_{\mathbb R}\{v_1,\ldots,v_d\},
\qquad x_0,v_1,\ldots,v_d\in\mathbb Q^N.
\]

The restriction of f is therefore a polynomial g on R^d of degree at most
two with rational coefficients. If d=0 the unique point of L is already
rational. Assume d>0, and let z be the coordinate vector of x.

If ∇g(z)≠0, choose a coordinate z_i in which the partial derivative is
nonzero. Fix all other coordinates at rational values sufficiently close to
their original values. The one-variable polynomial in coordinate i has
rational coefficients and degree at most two. Its simple root at z_i
persists continuously under these small changes, so it has a real root
near z_i. More explicitly, if its quadratic coefficient is zero, the
nonzero linear coefficient persists and the root is rational. If its
quadratic coefficient is nonzero, its discriminant at the original point
equals the square of the nonzero derivative and is positive; the
appropriate quadratic-formula branch varies continuously. The chosen root
generates a real field of degree at most two, and every other coordinate
is rational. Thus all coordinates, and their rational affine image in L,
belong to that one field.

If ∇g(z)=0, write

\[
g(y)=y^T H y+b^Ty+c,
\]

with H symmetric and rational. The critical locus 2Hy+b=0 is a nonempty
rational affine space. It has a rational point y_0 and a rational basis of
directions ker H. The polynomial is constant on this space: for v∈ker H,

\[
g(y_0+v)=g(y_0)+(2Hy_0+b)^Tv+v^THv=g(y_0).
\]

Since it contains z and g(z)=0, this constant is zero. Rational points in
this affine space are dense, and they already lie on g=0. This covers
singular isolated points, higher-dimensional singular loci, and the zero
polynomial. QED.

The proof is local at the specified real point. It does not infer density
merely from the existence of an algebraic point somewhere on the quadric.

## 2. A rational linear description of all projected observations

Let W⊂R^4 be the two-dimensional column space of A. Choose independent
vectors u,v spanning W and form the signed Plücker coordinates

\[
p_{ij}=u_i v_j-u_jv_i,
\quad p_{ji}=-p_{ij},\quad p_{ii}=0.
\]

The six coordinates with i<j are nonzero as a vector and satisfy the Klein
quadric equation

\[
p_{12}p_{34}-p_{13}p_{24}+p_{14}p_{23}=0.
\tag{1}
\]

Choose a<b with p_ab≠0 and divide all coordinates by p_ab. Henceforth
p_ab=1. Conversely every real six-vector satisfying (1) and p_ab=1 defines
a two-plane. A continuous basis matrix for that plane is

\[
H(p)_{i,1}=p_{ib},\qquad H(p)_{i,2}=p_{ai}.
\tag{2}
\]

Its rows a,b form the identity matrix. Its two-by-two minors are exactly
the p_ij: the minors containing a or b are immediate, and the one remaining
minor is exactly (1), with the corresponding sign. In particular the basis
is defined over every field containing the coordinates of p.

For column j of A, let I_j be the set of row positions at which its actual
entry is rational. Let q_j∈Q^{I_j} be those fixed values. Write π_I for
coordinate projection to the coordinates in I. We impose rational linear
conditions on p that preserve both the rank of π_I W and the membership
q_j∈π_I W. There are exactly three cases.

### Projection rank two

Choose i,k∈I with p_ik≠0 and retain this nonvanishing condition locally.
The projected plane then continues to have rank two. Membership is
equivalent to vanishing of every three-by-three minor of the augmented
matrix [u_I,v_I,q_j]. Equivalently, for all i<k<l in I impose

\[
q_i p_{kl}-q_k p_{il}+q_l p_{ik}=0.
\tag{3}
\]

These are rational linear equations in p. If |I|=2 there are no such
equations, correctly reflecting that the projection is all of R^2. The
same criterion also covers q_j=0.

### Projection rank one

Impose p_ik=0 for all i,k∈I. Choose i_0∈I and a row k_0 such that
p_{i_0 k_0}≠0, and retain that nonvanishing locally. Such a choice exists:
some row of [u_I,v_I] is nonzero, and since u,v are globally independent,
that row has nonzero determinant with some row outside I. Necessarily
k_0∉I.

The vector

\[
h=(p_{i k_0})_{i\in I}
\]

belongs to π_I W, since h=v_{k_0}u_I−u_{k_0}v_I, and its i_0 coordinate
is nonzero. With the internal minors zero it spans the one-dimensional
projection. Membership of q_j is therefore exactly the set of equations

\[
q_i p_{i_0 k_0}-q_{i_0}p_{i k_0}=0
\qquad(i\in I).
\tag{4}
\]

Again these are rational linear equations. They include the cases |I|=1
and q_j=0 without any division by an observed value.

### Projection rank zero

Here q_j=0. Impose

\[
p_{ik}=0\qquad(i\in I,\ k\in\{1,2,3,4\}).
\tag{5}
\]

These equations force every row of [u_I,v_I] to vanish. Indeed, a nonzero
row would have nonzero determinant with some other row because the whole
basis matrix has rank two. Thus the projection remains zero, and its
membership condition is automatic. Empty I is included.

All conditions (3)–(5) and the internal rank-one zero minors are rational
linear equations. Together with p_ab=1 they define a rational affine space
L containing the original p. The selected nonzero minors are finitely many
open conditions, all satisfied at p. On a sufficiently small neighborhood
of p in L∩{(1)}, the prescribed projection ranks and all memberships hold
simultaneously for every column. No generic-position assumption has been
made about any projection.

## 3. Approximate the plane and reconstruct every column over one field

Apply Lemma 1 to L and the quadratic polynomial in (1). We obtain p′ as
close to p as desired, lying in one real number field K with [K:Q]≤2.
Keep it close enough that all selected nonzero minors remain nonzero.
The basis H(p′) from (2) lies in K^{4×2} and tends to H(p).

Write each original column as H(p)z_j with z_j∈R^2. Since rows a,b of H
are the identity, these coefficients are simply the entries of that column
in rows a,b. We now choose z′_j∈K^2 approaching z_j while solving

\[
H(p′)_{I_j}z′_j=q_j.
\tag{6}
\]

The preserved projection rank makes every case explicit.

* If it is two, choose the two observed rows whose minor was kept nonzero.
  Solve their two-by-two system with rational right side q_j. The unique
  solution lies in K^2 and tends to z_j by continuity of matrix inversion.
  All other observed equations hold because q_j belongs to the projected
  plane and the two selected rows already determine the coefficients.
* If it is one, choose an observed row and a coefficient of that row that
  is nonzero at p. It remains nonzero nearby. Approximate the other
  coefficient of z_j by a rational number and solve the selected one
  using this single equation with rational right side. The solution lies
  in K^2 and tends to z_j. Every other observed row equation is automatic
  because the projected row rank is one and q_j is in its image.
* If it is zero, q_j=0 and the observed rows of H(p′) vanish. Choose both
  coefficients of z′_j rational and arbitrarily close to the originals.

Set A′_j=H(p′)z′_j. Every entry lies in the same field K: only rational
free coefficients were introduced after the plane was chosen. Every
rational observation is fixed exactly by (6), and A′ tends to A.
All columns lie in one two-plane, so rank A′≤2. A nonzero two-minor of A
remains nonzero for sufficiently close choices, so rank A′=2. This proves
Theorem 1, including zero columns and every degenerate observation pattern.

## 4. Other ranks and exact interval feasibility

Rank zero is already rational. Rank four is an open condition, so ordinary
coordinatewise rational approximation, freezing rational entries, preserves
rank four when sufficiently close.

For rank one, write A_j=uλ_j with a coordinate of u normalized to one.
For an observed coordinate set I with u_I=0, impose u′_i=0 for every i∈I;
its observed values are all zero. If u_I≠0, choose i_0∈I with u_{i_0}≠0
and impose the rational linear equations

\[
q_i u′_{i_0}-q_{i_0}u′_i=0\qquad(i\in I).
\]

Together with the normalized coordinate these define a rational affine
space containing u. Approximate u there by rational u′, keeping all chosen
pivots nonzero. In a nonzero-projection column set λ′_j=q_{i_0}/u′_{i_0};
all its observations are then correct. In a zero-projection column choose
λ′_j rational near λ_j. These rational rank-at-most-one columns tend to A;
a nonzero entry persists, giving rank exactly one.

For rank three, choose a nonzero real left-kernel vector h. Require h′_i=0
whenever h_i=0. In each column that has no unobserved position i with
h_i≠0, additionally impose

\[
\sum_{i\in I_j}q_{j,i}h′_i=0.
\]

This is a rational linear system containing h. Choose rational h′ close
to h while retaining all its nonzero coordinates. In each other column,
choose one unobserved position with h_i≠0, approximate its other
unobserved entries rationally, and solve h′ᵀA′_j=0 for that selected
entry. In the constrained columns, every unobserved coordinate has zero
coefficient, so approximate those entries freely by rationals. The
resulting rational matrix has h′ in its left kernel and hence rank at
most three; a nonzero three-minor persists, giving exact rank three.

This proves the all-rank assertion with every rational entry fixed. To
deduce the interval assertion, observe that an irrational entry of A
cannot equal a rational endpoint. It therefore has positive distance
from every finite endpoint of its interval. There are finitely many
entries, so sufficiently close approximants remain in all these intervals.
Every entry lying at a rational boundary, including every point-interval
entry, was already fixed exactly. This proves Theorem 2.

## 5. The exact ordered-field criterion

Suppose K contains √D for every positive rational D. Every real number
field of degree at most two is contained in K: a nonrational element has
a quadratic minimal polynomial over Q with positive rational discriminant,
and the quadratic formula puts its two real roots in K. Theorems 1 and 2
therefore give condition 2 of Theorem 3. Condition 2 implies minimum-rank
equality in condition 3, and condition 3 implies condition 4 by restriction
to those particular boxes.

Conversely suppose condition 4 holds. For any positive rational nonsquare
D, the separately proved detector at exact blob
`83d7978f9ac77d34a6b461c8928cf97db810abe5` is an integer-endpoint unit-width
4 by 8 box whose unique real rank-at-most-two matrix has entry field
Q(√D), with a rational rank-three matrix in the same box. If √D were not
in K, there would be no rank-two matrix over K in that box, and its
minimum K-rank would be three while its minimum real rank is two. This
contradicts condition 4. Thus √D∈K for every positive rational nonsquare
D; rational squares add no requirement. All four conditions are equivalent.

In particular K_0 contains every required quadratic field and has the
property. Any real subfield having the property contains every generator
of K_0, so it contains K_0. The theorem concerns rational interval endpoints;
it does not assert the same criterion for boxes with arbitrary endpoints
in K, where quadratic equations over K rather than over Q would arise.

## Scope, attribution and remaining verification

The positive theorem is uniform in the number of columns. Its finite
algebraic reduction has six plane coordinates regardless of n, with more
columns adding rational linear constraints rather than higher-degree
equations. The need to preserve the exact projection rank is essential:
the three-by-three equations (3) alone would impose no membership condition
when a projected plane has rank one. Equations (4) and (5) are the explicit
repairs, and the reconstruction proves that all columns share one field.

The degree-two density statement is stronger than merely producing one
quadratic rank witness somewhere in a box; it approximates each specified
matrix and freezes every rational entry. It does not claim that rational
points suffice, nor that the approximating quadratic field can be fixed
in advance. The existing four-star examples and the separate unit-width
4 by 8 arbitrary-D detectors give sharp failures over fields missing a
required rational square root. Their construction mechanisms and earlier
attributions remain in their own manuscripts.

No numerical sweep, unbounded extrapolation, or kernel certificate is used
in this analytic proof. A separate persistent identity should review the
linear encoding at projected ranks one and zero, singular-point treatment
in Lemma 1, and simultaneous same-field column reconstruction before the
project treats this exact manuscript as independently accepted.
