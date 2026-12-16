# Rational density preserving a proportional pair in rank two

**Agent146, current invocation.** This is a new analytic companion lemma.
It is not a second persistent-identity review. It applies to arbitrary
length, rather than only the 4 by 4 matrix used in the earlier manuscript.

## Theorem

Let B be a real m by 4 matrix of rank exactly two. Suppose two of its
columns are proportional. Then rational rank-two matrices approach B while
preserving every entry of B whose actual value is rational and preserving
the dependence of that column pair. When both columns are nonzero and their
ratio is rational, the same ratio can be retained exactly.

By transposition, every real 4 by n rank-two matrix with a proportional pair
of rows has rational rank-two approximants preserving all rational entries
and that row dependence, for every n. For an irrational nonzero ratio the
ratio must vary through rational values; the theorem does not retain an
irrational ratio at a nonzero rational pair.

Consequently, in a rational interval box, these approximants remain in the
box: all rational boundary entries stay fixed, and each irrational entry
starts in the interior of its rational-endpoint interval.

## Elementary tools used

1. Rational points are dense in every nonempty real affine space defined by
   rational equations. Rational Gaussian elimination gives a rational
   particular solution and a rational basis of the homogeneous solution
   space; approximate the real basis coefficients rationally.
2. Rational rank-one matrices are dense at every real rank-one matrix while
   all its rational entries are fixed. Factor the matrix as uv^T, retain
   zero supports, and use the graph of nonzero rational observations.
   Choose one rational factor gauge near the original in each component
   and propagate by division by the rational observed products. Every
   cycle identity holds because the original matrix supplies a completion.
3. A rank-two matrix with three columns can be rationalized while all its
   rational entries are fixed. Choose a nonzero right kernel vector h,
   preserve its zero pattern, and impose the rational linear equations
   from rows that have no irrational entry with a nonzero h-coordinate.
   Choose a nearby rational h in that rational linear subspace. In every
   other row, approximate all but one free active coordinate rationally,
   then solve the single kernel equation for that last coordinate. A
   preselected nonzero two-minor remains nonzero, giving exact rank two.

These are density statements, not just existence statements. In particular
all nonzero coordinates used as divisors can be kept nonzero by taking a
sufficiently small neighborhood.

## Proof

If the proportional pair contains a zero column, retain that entire zero
column, which consists of rational observations. The remaining matrix has
at most three columns, and Tool 3 gives the desired approximation. If both
columns are zero, the remaining two-column rank-two matrix can simply be
approximated coordinatewise with rational entries, preserving a nonzero
two-minor and every rational observation.

We may therefore write

    B = [ w, rho w, c, d ],       w nonzero, rho nonzero.

If rho is rational, w_i is rational exactly when rho w_i is rational.
Apply Tool 3 to the reduced matrix [w,c,d], keeping all its rational entries
fixed, then append rho w'. Every rational observation in the second column
is retained as well. This completes the rational-ratio case.

Assume now rho is irrational. Let h=(h1,h2,h3) be a nonzero right kernel
vector of [w,c,d]. This reduced matrix has rank exactly two.

If h1=0, the pair of columns [c,d] has rank at most one. Since B has rank
two and [w,rho w] has rank one, [c,d] in fact has rank one. Independently
apply Tool 2 to the two rank-one blocks [w,rho w] and [c,d], preserving all
their rational observations. Their concatenation has rank at most two.
A nonzero two-minor of the original B persists, so the concatenated
approximants eventually have rank exactly two. The first pair remains
proportional and nonzero. Its rational ratio tends to rho, for example by
taking the quotient in any row where w has a nonzero entry.

It remains to consider h1 nonzero. Rescale h so that h1=1. Put

    (r,p,q) = (rho, rho h2, rho h3).

Then (r,p,q) is a nonzero right kernel vector of [w,c,d] and r=rho.
The special choice of scaling is the reason the rational-observation
equations below become affine rather than nonlinear.

Classify each row i according to the first two entries:

* Type A: w_i=a_i is a nonzero rational, while rho w_i is irrational.
* Type B: rho w_i=b_i is a nonzero rational, while w_i is irrational.
* Type Z: both entries are zero.
* Type C: both entries are irrational.

These cases exhaust the rows. Both entries cannot be nonzero rationals
because rho is irrational. If either is zero, both are zero because rho
is nonzero.

The equation r w_i+p c_i+q d_i=0 becomes, according to type,

    A:  r a_i + p c_i + q d_i = 0;
    B:      b_i + p c_i + q d_i = 0;
    Z:            p c_i + q d_i = 0;
    C:  r w_i + p c_i + q d_i = 0.                  (1)

For Type B this uses r=rho and w_i=b_i/rho, so the first term is the
fixed rational b_i, independent of the perturbable parameter r.

Call an entry of c or d free when its original value is irrational.
Preserve the exact zero pattern of p and q. In a row of Type A, B or Z
with no free entry whose coefficient p or q is nonzero, impose its equation
in (1) as an affine rational equation on the new parameters (r',p',q').
Terms involving free entries at zero coefficients disappear; the remaining
coefficients and constants are rational observations. Every Type C row
already has its free w_i with coefficient r nonzero and imposes no such
parameter equation.

These affine rational equations and the coordinate-zero restrictions define
an affine space containing the original (r,p,q). By Tool 1 choose rational
(r',p',q') tending to it. Take the approximation close enough that r' is
nonzero and every originally nonzero coordinate among p,q stays nonzero.
Set rho'=r'. We now construct the four rational entries in each row.

For Types A, B and Z, set respectively

    A: w'_i=a_i,       second entry=r'a_i;
    B: w'_i=b_i/r',    second entry=b_i;
    Z: w'_i=0,         second entry=0.

If there is a free c_i or d_i at a nonzero coefficient, approximate the
other free coordinate rationally and solve the appropriate equation (1)
for the selected free coordinate. If there is no such coordinate, the
parameter-space equation already holds; approximate all free coordinates
arbitrarily by rationals. Coefficients of those free coordinates are zero,
so this preserves (1). All rational c_i,d_i observations remain fixed.

In Type C, first approximate every free c_i,d_i rationally, keeping their
rational observations fixed. Set

    w'_i=-(p'c'_i+q'd'_i)/r',
    second entry=r'w'_i.

These are rational and converge to the original two entries, because r is
nonzero and the original equation in (1) holds. There are no rational
observations in this first-column pair to preserve for Type C.

We have obtained a rational matrix

    B' = [ w', r'w', c', d' ]

preserving every rational observation and converging to B. The reduced
matrix [w',c',d'] has nonzero right kernel vector (r',p',q'), hence rank at
most two. Appending the proportional column r'w' does not change rank.
A nonzero two-minor of B remains nonzero for all sufficiently close choices,
so B' has exact rank two. This completes every case. QED.

## Scope and application

The result does not assert rational density for an arbitrary rank-two matrix
with four independent row directions. The original four-star counterexample
does not have a proportional row pair. It also does not preserve a prescribed
irrational ratio; it preserves the pair's dependence while the ratio tends
to its original value.

For a 4 by n rational interval matrix box, the lemma directly handles every
rank-two witness with two nonzero proportional rows. A zero row is even
easier: preserve that row and use three-row corank-one density. Thus any
remaining positive-width obstruction in four rows must have four distinct
nonzero projective row directions. This is the useful structural consequence
for the 4 by 5 and 4 by 6 frontier.
