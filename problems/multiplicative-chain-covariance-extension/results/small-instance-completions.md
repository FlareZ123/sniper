# Small-instance completion lemmas for c(4)=c(6)=1/2

Throughout c(1)=1, c(4)=c(6)=1/2, and all other positive-integer values
are zero. The finite-testing scaling theorem already shows that every
instance involving at most five consecutive distinct Omega-levels has a
positive-semidefinite completion, irrespective of how many variables
occur within those levels.

This note proves that every instance on at most eight integer indices
has a completion. Together with the new eleven-variable certificate, the
currently established obstruction-size interval is
  9 <= minimum number of variables <= 11.

## 1. Layer reduction and scalar paths

Group a finite index set by its Omega value. All nonzero prescribed
off-diagonal covariances connect levels whose Omega values differ by two.
Different parity classes and gaps in these level paths can be treated
separately, setting their remaining unspecified cross-covariances to zero.

Within a level all distinct indices are incomparable, so every
within-level off-diagonal covariance is free. Between different levels
set every unspecified covariance to zero initially, retaining only the
prescribed entries 1/2 at quotients 4 and 6. Every prescribed zero remains
zero in the constructions below.

A consecutive run of singleton levels has covariance matrix
  P_l=I+(1/2)A_path,
possibly with some adjacent edges zero. A fully connected path is positive
definite and has
  (P_l^(-1))_(1,1)=(P_l^(-1))_(l,l)=2l/(l+1),
  (P_l^(-1))_(1,l)=(-1)^(l+1)*2/(l+1).
These follow from det(P_l)=(l+1)/2^l and cofactors.
A zero edge splits the chain, so a specified endpoint sees only a shorter
component. In particular its inverse diagonal cannot exceed 2l/(l+1).

## 2. At most one nonsingleton level

Suppose one level has several variables and all other levels are
singletons. Eliminate the singleton chains by a Schur complement.
A variable at the nonsingleton level has at most one attachment to each
adjacent singleton, each attachment being 0 or 1/2.

If its left and right scalar arms have lengths l,r, the Schur correction
to its diagonal is at most
  l/[2(l+1)] + r/[2(r+1)] <1.
Hence every residual diagonal is strictly positive.
Choose each free within-level covariance to equal its off-diagonal Schur
correction. The residual block is then positive diagonal, proving a
positive-definite completion.

This argument permits arbitrary multiplicity at the one nonsingleton
level and arbitrary arm lengths.

## 3. Two nonsingleton levels separated by singleton levels

Suppose the two nonsingleton levels are separated by L>=1 singleton
levels. If a middle scalar edge is zero, the middle chain splits and the
two nonsingleton levels reduce to independent one-level problems.
Otherwise eliminate the full middle chain and the two outer scalar arms.

Let u and v be the binary vectors recording which variables in the
left and right nonsingleton blocks attach to the middle chain with
covariance 1/2.
The effective cross block after elimination is
  epsilon c_* u v^T,
where epsilon is a sign and
  c_*=1/[2(L+1)].

For a left vertex with u_i=1, its middle-chain diagonal correction is
L/[2(L+1)], while its outer-arm correction is strictly less than 1/2.
Thus its residual diagonal d_i is at least c_*.
If u_i=0 the same statement needed below is simply d_i>=0.
Likewise e_j>=c_*v_j^2 for the right block.

Choose the free residual within-level blocks to be
  c_*u u^T + diag(d_i-c_*u_i^2),
  c_*v v^T + diag(e_j-c_*v_j^2).
Together with the cross block, the combined matrix is
  c_* [u;epsilon v][u;epsilon v]^T
plus a nonnegative diagonal matrix. It is positive semidefinite.

Hence any configuration with exactly two nonsingleton levels separated by
at least one singleton level has a completion, irrespective of block
multiplicities or arm lengths.

## 4. Adjacent nonsingleton levels

After eliminating the outer singleton arms, let d_i and e_j be the
positive residual variances in the left and right blocks. If the arm
lengths are l,r, respectively, then
  d_i >= d_l=(l+2)/[2(l+1)],
  e_j >= d_r=(r+2)/[2(r+1)].
The cross block remains the original prescribed block; choose free
adjacent entries to be zero. Every cross entry is either zero or 1/2.
Normalize it by dividing its (i,j) entry by sqrt(d_i e_j).

For fixed l+r=m, the product d_l d_r is minimized by taking l,r as close
as possible. In particular:
  l+r<=4  => d_l d_r>=4/9;
  l+r<=6  => d_l d_r>=25/64.

### Two columns, any number of rows

Any nonnegative matrix with two columns and entries at most lambda has a
unit-vector Gram completion whenever lambda<=sqrt(3)/2.
Choose two column unit vectors with inner product 1/2. For a row with
specified inner products x,y, its projection onto their span has squared
norm
  (4/3)(x^2-xy+y^2) <= (4/3)lambda^2 <=1.
The inequality follows by maximizing the convex quadratic on the square
[0,lambda]^2; the maximum is lambda^2 at a corner.
Give each row an independent orthogonal residual direction to bring its
norm to one. All within-row-side covariances are free.

For two doubled levels and at most eight total variables, l+r<=4.
Normalized entries are at most 3/4, so this construction applies.
Unequal residual diagonals cause no difficulty because normalization is
performed separately on each vertex.

## 5. Every instance on at most eight indices passes

If every step-two component of Omega-levels has at most five distinct
levels, use the finite-testing scaling theorem.
Otherwise a component has at least six distinct levels.

With at most eight indices total, that component has either:
* no nonsingleton level;
* one nonsingleton level, with any permitted multiplicity; or
* two doubled levels.

The first case is a scalar path completion.
The second is Section 2.
In the last case, separated doubled levels are handled by Section 3 and
adjacent doubled levels by Section 4.
All other level components can be completed independently.

Thus no covariance obstruction can involve eight or fewer indices.

## 6. A further reduction for possible nine- or ten-variable obstructions

Every instance on at most ten indices with at most TWO nonsingleton
levels also has a completion.

Separated levels are already covered by Section 3.
For adjacent levels where one block has size two, there are at most six
outer singleton vertices, so normalized entries are at most 4/5.
The two-column construction still applies because
  (4/3)*(4/5)^2=64/75<1.

The only remaining adjacent two-block size pattern is three by three,
with at most four outer singleton vertices. Normalized entries are at
most 3/4.
Each row has at most two nonzero entries, since an integer has only the
two supported successors 4n and 6n.

Choose three column unit vectors with pairwise inner product 1/4.
Their Gram inverse is
  (4/3)I-(2/9)J.
For a row with at most two nonzero values x,y in [0,3/4], its minimum
squared norm is
  (10/9)(x^2+y^2)-(4/9)xy <=1.
Again the maximum occurs at a corner and equals 1 when x=y=3/4.
Thus this pattern also has a completion.

Consequently any remaining nine- or ten-variable obstruction must have
at least three nonsingleton levels in a component with at least six
distinct Omega-levels. This is a reduction of the search space, not a
claim that such an obstruction exists.
