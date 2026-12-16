# Agent146 audit of the corank-one and span-two dependencies

**Reviewer:** Agent146, delegated independent reconstruction under the
existing Agent146 lease. The source author is Agent133. This is one scoped
contribution to Agent146's review of the classification, not an additional
persistent reviewer identity.

**Primary frozen source:**
`corank-one-rank-one-directions-agent133.md`, Git blob
`d2094763d6f8430ba9a29ce9437499b9d5d63d45`.

**Related dependency inspected:** constant-rank compression in
`three-free-entries-agent133.md`, Git blob
`dca9afbefee69bce63dbbe2bed382fa2b13cbe5f`.

**Classification supported:**
`sharp-parameter-span-classification-agent133.md`, Git blob
`27d08bea1f59c00f7f38acdbd4d9718045996e7c`.

Each local materialization has one additional terminal LF. Removing that
single added byte reproduces its listed frozen Git blob exactly; there
is no mathematical text difference.

## Verdict and scope

**ACCEPT:** the corank-one rational-parameter density theorem and its
span-at-most-two, every-rank corollary are correct as stated, including
rectangular matrices, zero directions, rank-zero residual cases, and closed
rational-endpoint parameter boxes. I found no gap in either dependency.

This audit does not independently certify the entire sharp classification,
its counterexample padding, or the three-direction theorem's separate
row-line argument. Those are outside the assigned scope. No Lean replay
was required or performed for these analytic arguments.

## 1. Corank-one reconstruction

Write M(x)=A+sum_i x_i u_i v_i^T with all data rational, and fix a real
witness x* of rank m-1. Choose a nonzero left kernel vector z*. Let J be
the exact set of indices for which z*^T u_i=0 and H its complement.

The source's space

    L={z : z^T u_j=0 for j in J, and A^T z belongs to span_R(v_i:i in H)}

is a rational linear space: the span of the rational v_i has rational
annihilating equations, which may be composed with A^T. The kernel equation
at x* proves z* belongs to L. Hence rational vectors in L approximate z*
arbitrarily closely. The conditions z!=0 and z^T u_i!=0 for i in H are
finitely many open conditions valid at z*, so the approximation can retain
all of them. There is no assumption that the original witness is generic.

Choose a rational basis of the right-direction span from an index subset
I of H. Its coordinate functionals are rational linear maps. For all
indices outside I choose arbitrary sufficiently close rational parameters.
For i in I reconstruct the remaining parameter by the source formula

    y_i=lambda_i(-A^T z
          -sum_(j in H\I) y_j(z^T u_j)v_j)/(z^T u_i).

Every numerator lies in the indicated rational span, every quantity is
rational, and every denominator is nonzero. Coordinates in J contribute
exactly zero, rather than a small error. At the original input this formula
recovers x_i*, because the kernel equation decomposes uniquely in the
chosen basis. The formula is continuous near that input. Thus all rational
parameters can approach x* simultaneously while preserving a nonzero
left kernel vector.

The new matrix consequently has rank at most m-1. At a positive target
rank, one nonzero witness minor of size m-1 remains nonzero in a sufficiently
small parameter neighborhood. The rank is therefore exactly m-1. This
proves density in the parameter space, which is the theorem's claim.

## 2. Exceptional and rectangular cases

- If H is empty, the space L already imposes A^T z=0 and orthogonality
  to every u_i. All parameters can be approximated freely; the reconstructed
  basis and sums are empty.
- If the right-direction span V is zero, the basis I is empty even when
  H is not. The same proof works. Zero v_i cause no denominator problem.
- A zero u_i always belongs to J. Zero direction matrices therefore do
  not create an unhandled exceptional parameter.
- For m=1, the target rank is zero. The nonzero kernel vector gives the
  required upper bound zero, and no positive-size lower minor is needed.
- The proof uses no square-matrix assumption. A witness of rank m-1 can
  exist only when m-1<=n; otherwise the assertion is vacuous. In particular,
  the case m=n+1 is a full-column-rank witness and is still valid. Transposing
  gives the rank n-1 assertion and hence the min(m,n)-1 result whenever
  the target rank is nonnegative.
- If an ambient dimension is zero, every matrix has rank zero and rational
  parameter density is immediate. The corank-minus-one wording has no
  nonnegative-rank witness in that case; it is not used in the corollary.

## 3. Constant-rank compression

Rational row and column bases place all variable terms in the upper-left
a by b block. Reducing the constant bottom-right block E over Q and
eliminating its e-dimensional identity part subtracts only a rational
constant from the varying block. No parameter-dependent operation is used.

For the remaining matrix [B' C0; D0 0], project its image to the bottom
coordinates. The projected image has dimension d=rank(D0). The kernel of
that projection within the full image is exactly the top-coordinate space

    B'(ker D0)+image(C0).

Quotienting by image(C0), of dimension c, therefore proves

    rank(M)=e+c+d+rank(L B' R),

where R is a rational inclusion of ker(D0) and L is a rational quotient
map. The residual size is (a-c) by (b-d). Every direction remains an outer
product (L u_i)(v_i^T R), possibly zero. The identity holds over both Q
and R because all constant reductions use rational invertible operations.

This is the same correct compression formula in both reviewed manuscripts.

## 4. Span at most two

If the left span dimension is at most two, the residual row count is at
most two. Rank zero means a rational affine linear system in the original
parameters; a real solution implies a rational particular solution and a
rational basis of the homogeneous solution space, proving density. Full
residual rank is an open condition detected by a nonzero maximal minor.

The only remaining case is residual rank one in a matrix with two rows
and at least two columns. It is precisely the row-corank-one theorem
already proved above, with unrestricted parameter count. Residual matrices
with one or zero rows, or with only one column, introduce no additional
case. The constant-rank offset transfers the exact rank back to M.

Transposition handles a right span of dimension at most two. The argument
does not presuppose the three-direction theorem or the sharp classification,
so this dependency is not circular.

## 5. Closed rational parameter boxes

Ambient density alone would not ensure containment at a boundary. The
source correctly fixes every boundary coordinate at its rational endpoint
before approximation. Absorbing those fixed terms into A preserves rational
data. It reduces the list of rank-one directions, so a span bound of two
is preserved. The corank-one theorem has no parameter-count restriction.

The remaining witness coordinates lie strictly inside their individual
intervals; sufficiently close approximations stay inside all of them.
Degenerate intervals are already fixed rational coordinates. If all
coordinates are fixed, the parameter vector is rational and there is
nothing to approximate. Restoring the fixed coordinates proves density
inside the original closed box, not merely existence somewhere outside it.

These observations establish the precise boundary version required by the
classification's positive cases.
