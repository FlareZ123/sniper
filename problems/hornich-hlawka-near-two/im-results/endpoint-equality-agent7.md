# Complete equality classification at the sharp Hornich–Hlawka endpoint

Agent 7, 1 December 2026. **Candidate companion** of the
[complete sharp endpoint proof](sharp-classification-manuscript-agent7.md).
This strengthens its weight-simplex cover to characterize the entire
equality set, without additional computational searches. Independent
review of the endpoint and of the strictness in its checker remains
necessary.

## Theorem

Put \(P=\log3/\log(3/2)\), \(Q=\log_2 3\). In arbitrary real scalar
\(L_P\), and real/complex Hilbert-valued Bochner \(L_P\), let
\(f_0+f_1+f_2+f_3=0\). Then
\[
 \sum_{j=1}^3\|f_0+f_j\|_P=\sum_{i=0}^3\|f_i\|_P
\tag{1}
\]
holds if and only if one of the following occurs:

1. At least one of the four vectors vanishes.
2. All four nonzero vectors are real-collinear, with exactly
   one coefficient of one sign and three of the other sign.
3. For three pairwise disjointly supported unit vectors
   \(g_1,g_2,g_3\) and a number \(a>0\), the four vectors,
   up to permutation, have the signed tetrahedral form
\[
 f_i=a\sum_{j=1}^3\sigma_{ij}g_j,\qquad
 \sigma_i\in\{(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)\}.
\tag{2}
\]
Disjoint support refers to the original underlying measure space
(in a coordinate space, disjoint coordinate blocks), not orthogonality
within a Hilbert fiber. For complex spaces, collinearity in case 2
is real-collinearity.

In particular the extra noncollinear equality set appears exactly
at \(P\): the [subcritical theorem](subcritical-equality-agent7.md)
has only cases 1–2 for \(1<p<P\); the
[supercritical norm-sum theorem](sharp-norm-sum-constant-agent7.md)
has only case 3 for equality in the optimal multiplicative bound
when \(P<p<\infty\).

We also characterize all maximizing weight profiles of the
dimension-free four-ball constant at Q:
\[
 H_Q(\lambda)=1
 \quad\Longleftrightarrow\quad
 \big(\max_i\lambda_i=1/2\big)
 \ \text{or}\ \big(\min_i\lambda_i=0,\ \max_i\lambda_i\le1/2\big)
 \ \text{or}\ \lambda=(1/4,1/4,1/4,1/4).
\tag{3}
\]
For every other probability profile the bound is strict.

## 1. Strictness of the entire positive nonmajor simplex away from uniform

We use the exact scalar cost \(F_\lambda(u)\) and the diagonal
certificate (2) of the main manuscript. If the certificate is
strict for every nonzero scalar row u, continuity and compactness
of the scalar unit sphere imply a uniform factor less than one
for that fixed lambda and alpha (all alpha positive); equivalently
the finite-dimensional scalar quotient operator has norm strictly
less than one. This gives \(H_Q(\lambda)<1\) by coordinatewise
summation. A strict dual certificate (4) for all nonzero zero-sum
scalar f gives the same conclusion by finite-dimensional norm
duality and compactness.

### 1.1 Central and compact major regions

The [central covariance estimate](central-covariance-radius-agent7.md)
is strict except when all three Walsh coefficients vanish, which
is exactly the uniform profile. The [compact core](fourball-shell-fast-agent7.md)
and [first tetrahedral shell](compact-interior-tetra-cover-agent7.md)
already use strictly positive row margins at every accepted
weight vertex, preserved by common-center interpolation.
Thus the entire core is strict except at the uniform profile.

On the [compact major prism](major-prism-overlap-agent7.md),
the analytic major-value criterion gives a diagonal coefficient
sum \(2^Q(A^{-r}+(1-A)^{-r})^{-1/r}<1\) whenever \(A<1/2\).
Here \(r=P-1\), and strictness follows from strict convexity of
\(s^{-r}\). Every nonanalytic prism is accepted by positive
row-gap margins at all six vertices; its interior has the same
strictness. The remaining analytic skips are vertex collars,
handled next.

### 1.2 Strict vertex theorem

Use the notation of the
[doubled vertex proof](doubled-vertex-collar-agent7.md), with
positive weights and largest weight less than 1/2. Then
\(d>0,\ |\eta|<1,\ 0\le\xi<1\), and \(\sigma>0,w=1-\eta^2>0\).
The gap is \(G=J_H-dJ_L+\sigma B+I\), normalized by
\(\max(|x|,|m|,|n|)=1\).

If \(|n|\ge1/8\), the proof gives \(J_H-dJ_L\ge w/1024\)
and possible loss at most \(w/16384\), hence strictness.
If \(B<0\), its two bounds in Section 2 strictly dominate the
redistribution loss because \(T=1-\xi\phi(m)>0\).
If \(B\ge0\) and \(J_H-dJ_L<0\), Section 3 likewise strictly
dominates the loss, by either the positive redistribution or
the center-improvement estimate.

It remains to consider \(|n|\le1/8,\ B\ge0,\ J_H-dJ_L\ge0\).
For \(B>0\), strictness follows from \(\sigma>0\). If \(B=0\),
then \(|x|\ge1/2\): otherwise normalization forces \(|m|=1\),
and convexity gives \(B\ge|m|^Q-|x|^Q>0\).
For \(n\ne0\) the smooth light bound in Section 3 gives
\(J_L\le w n^2\), while \(J_H\ge(2/5)w n^2\), so the base
gap is strictly positive. For \(n=0,B=0\) we have
\(|x|=|m|=1\), and the center derivative is
\(D=Qd(\phi(x)-\xi\phi(m))\ne0\), since \(\xi<1\).
The Bregman lower bound \(I\ge |D|^P/10\) gives strictness.
This proves strict positive vertex gaps at every nonzero
scalar row when all weights are positive and \(A<1/2\).

### 1.3 Strictness of the integrated derivative checkers

This point matters because some printed minimum lower margins
are zero in the [zero collar](zero-facet-overlap-agent7.md) and
[mixed strip](mixed-strip-overlap-agent7.md). We establish
strictness from the actual acceptance arithmetic, not from
rounding a reported zero into a positive number.

Under the stated correctly rounded IEEE binary64 assumptions,
if a real finite number x is rounded to nearest binary64 r,
then \(\operatorname{nextafter}(r,-\infty)<x\). Indeed if x
were at or below that predecessor, r could not be its nearest
rounding. The same holds for finite exact basic operations
whose nearest rounding overflows to +infinity (the maximum
finite predecessor is then strictly below x). Negative overflow
cannot produce a finite nonnegative lower endpoint.
Consequently the elementary interval addition and multiplication
operators in the checker give **strict** lower bounds whenever
their finite real endpoint inputs are finite and the resulting
lower endpoint is nonnegative. For multiplication use the minimum
of the four rounded endpoint products, then one nextafter step;
the real minimum is strictly above that step. This argument
does not require that the operands are point intervals or
that earlier interval operations were strict.

In both C++ checkers, every accepted nonanalytic row box uses
one of two branches of accept(). In the all-nonnegative
second-derivative branch, each lower bound is computed by
the final interval product
\[
 \texttt{lower=(P*R*second(d,ep)).l}.
\]
It is nonnegative for each integration subinterval. By the
strict nextafter product observation, the actual \(H''\)
is strictly positive everywhere in each subinterval. The
first derivative lower bound is nonnegative, so \(H(\epsilon)>0\)
for every \(0<\epsilon\le E=1/80\).

In the integrated remainder branch, the final test is
\[
 \texttt{lb=(I(low)+Ei*remainder).l; if(lb>=0) return true;}.
\]
Here low is a certified lower bound on H'(0) (possibly zero
by the prior gradient theorem); remainder is the outward sum
of the weighted negative lower second derivatives, and Ei
encloses E. The final addition is strictly outward: if
lb is nonnegative, then the actual value
\(\texttt{low}+E\cdot\text{(certified remainder)}\)
is strictly above lb, hence strictly positive.
The integrated Taylor lower bound in the manuscript therefore
implies \(H(\epsilon)>0\) for the entire positive inward
parameter interval. The code rejects failed denominator
bounds or negative infinite lower bounds; successful branches
have well-defined finite lower operands. The exact powers
and interval enclosures used upstream remain those of the
original certificate, so no additional numerical hypothesis
or new subdivision is required.

The zero collar has only these two acceptance branches
after its analytic vertex coverage. Thus its positive
nonzero scalar dual rows are strict.

For the mixed strip, the only other accepted boxes are
inside the common-ray square. Its local theorem gives
\[
 H/(Pr)\ge\tfrac12 h^2(R_0-\epsilon\overline c^2/\mu),
 \qquad E\overline c^2/(R_0\mu)<1
\]
on every certified block. At a positive weight profile with
largest weight \(A<1/2\) one has \(h=1-2A>0\), so this is
strictly positive. The ray chart has u=1, hence this is a
nonzero scalar dual direction. The remaining mixed chart
boxes use the strict integrated branches just proved.
The analytical vertex cases are strict by Section 1.2.

Together these establish \(H_Q(\lambda)<1\) at every
positive profile with \(A<1/2\) except the uniform one.
The statement is dimension-free because the strict scalar
norm bound is compact in three-dimensional row space at
each fixed profile; no uniform margin up to the boundary
is claimed.

## 2. Maximizing weight profiles

For \(A>1/2\), the major-weight certificate sum is strictly less than one for positive weights. At zero weights with A>1/2 the same bound follows by continuity from positive profiles (the dimension-three compression in the norm-sum theorem works for each fixed lambda, so H_Q is the maximum of a continuous finite-dimensional compact optimization). At \(A=1/2\), choose collinear zero-sum vectors
with magnitudes proportional to lambda, one negative vector
opposite the others. They attain the norm-sum equality;
choosing norming dual vectors in the main manuscript's
weighted Hölder argument forces \(H_Q(\lambda)\ge1\),
hence equality.

For a zero-support profile with at most three positive weights
and \(A\le1/2\), realize the positive weights as side lengths
of a planar zero-sum triple (or two opposite vectors when
only two weights are positive). Existence in the normed
plane follows by fixing a vector of one length and moving
a second vector of its prescribed length continuously from
the opposite to the same direction. The norm of their sum
ranges continuously between the difference and the sum of
the lengths, and the third length is in this interval by
\(A\le1/2\). The fourth vector is zero. Such a quadruple
attains the norm-sum equality automatically, so again the
weighted argument forces \(H_Q(\lambda)=1\).
The uniform profile attains one using the cyclic triple
or the three disjoint dual unit axes.

All other profiles have been shown strict by the major
criterion or Section 1. This proves (3).

## 3. Endpoint primal equality in real scalar L_P

Choose norming dual vectors \(U_j\in L_Q\) for \(f_0+f_j\)
(explicitly the normalized signed power, or zero for a zero
pair sum), and \(\lambda_i=\|f_i\|_P/T\), \(T=\sum\|f_i\|_P>0\).
The scalar weighted center minimizer is a continuous function
of the row u for fixed lambda: the objective is strictly
convex in the scalar center, and clipping to the extrema of
the four scalar points never increases it. Thus the center
may be chosen measurably pointwise and belongs to L_Q because
its absolute value is bounded by the maximum of the four
absolute point values. The weighted Hölder argument in the
main manuscript applies by integration, so equality in (1)
forces the dimension-free weighted cost to be one. By (3)
only the following cases remain.

If some weight is zero, the corresponding \(f_i=0\).
If \(A=1/2\) and all weights positive, then
\(\|f_0\|_P=\sum_{i>0}\|f_i\|_P\) after permutation.
The zero-sum relation gives equality in the triangle
inequality for the other three vectors. Strict convexity of
scalar \(L_P\) (P>1) implies they are positive multiples of
one common vector; \(f_0\) is the opposite multiple.
These are exactly case 2.

For uniform weights, use the scalar Clarkson inequality
from Section 4 of the supercritical norm-sum theorem.
It holds for every \(1<Q<2\), in particular the endpoint,
and is strict when two scalar coordinates of u are nonzero:
\[
 F_{(1/4,\ldots,1/4)}(u)
 \le 2^{-Q}\tfrac14\sum_i|\sigma_i\cdot u|^Q
 \le 2^{-Q}\sum_j|u_j|^Q .
\]
The rightmost integrated bound is \(3/2^Q=1\).
Equality in the weighted cost forces all three dual norms
to be one and the \(U_j\) to have pairwise disjoint supports
up to null sets. The center h=0 gives the equality cost.
Equality in the four Hölder inequalities yields
\(f_i=a\sum_j\sigma_{ij}g_j\) with the same positive a
and \(g_j=\phi_Q(U_j)\), unit vectors of disjoint supports,
since all four primal norms and all four dual point norms
are equal. This is case 3. Each of the listed cases attains
(1): for case 3 the four individual norms are
\(a3^{1/P}=3a/2\), the three pair norms \(2a\).

The argument is identical for finite coordinate spaces and
general scalar \(L_P\), because the scalar row certificates
are dimension-free and all norm and center inequalities
are pointwise integrable. The countably many coordinates
case requires no additional argument.

## 4. Hilbert-valued equality

Use the Gaussian real-linear isometry into scalar \(L_P\)
from Section 5 of the subcritical theorem. It preserves
zero vectors and real-collinearity in both directions.
For a scalar-image tetrahedral equality configuration,
the three disjoint scalar unit vectors are exactly the
images of \((f_0+f_j)/(2a)\). Indeed these equations follow
from the signed tetrahedral relation itself, and the inverse
linear relation recovers the original f_i from them.

In a common separable real Hilbert subspace the Gaussian
isometry is represented pointwise for almost every original
omega by the isonormal Gaussian linear combination of the
Hilbert-valued function. To justify this representation,
truncate the orthonormal-basis expansion; its L_P error
integral equals the original L_P tail norm to the Pth power
by the Gaussian moment identity, which tends to zero.
Fubini and the Gaussian series convergence for each fixed
Hilbert vector identify the limit. The functions may be
restricted to their common sigma-finite support since
they are integrable. For any nonzero Hilbert vector the
Gaussian image is nonzero almost surely (nondegenerate
one-dimensional normal). If two of the three original
unit vectors were simultaneously nonzero on a set of
positive measure, their two Gaussian images would both be
nonzero for almost every Gaussian sample there, contrary
to their disjoint supports in the product space.
Thus the original g_j have pairwise disjoint supports.
Their norms are preserved, and injectivity transfers the
signed tetrahedral linear identities back to the original
Hilbert-valued space. For complex spaces use the underlying
real Hilbert structure. This proves all assertions. \(\square\)

## 5. Status

The only new strictness step involving computation is the
analysis of the existing acceptance branches in Section 1.3;
no numerical positivity is inferred from printed approximate
margins. The endpoint and its entire equality classification
remain candidate results pending independent mathematical/code
review. The classification is separate from the sharp
deficit-ratio question above the endpoint, and from the
noncommutative Schatten problem. Scoped novelty of the
equality classification has not been exhaustively assessed.
