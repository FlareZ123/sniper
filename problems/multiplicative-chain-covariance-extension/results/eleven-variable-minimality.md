# Exact minimum obstruction size: eleven indices

For c(1)=1, c(4)=c(6)=1/2, and c(n)=0 otherwise, EVERY covariance
instance on at most ten positive-integer indices admits a positive-
semidefinite completion. The explicit eleven-variable certificate fails.

Therefore
  THE MINIMUM NUMBER OF INDICES IN A COVARIANCE OBSTRUCTION IS ELEVEN.

This note proves the lower bound by a complete classification of the
small layer multiplicity patterns. The last case uses the arithmetic of
the two supported quotients, not an unrestricted binary-matrix assertion.

## 1. Standing reductions and notation

Repeated integer indices can be identified, so all indices may be assumed distinct.
A level means a fixed value of Omega(n), with consecutive relevant levels
differing by two. Support edges occur only between consecutive levels.
Each such entry is either prescribed 1/2, prescribed zero, or unspecified;
fill the unspecified adjacent entries with zero.
Every off-diagonal entry between nonconsecutive levels is prescribed zero
or unspecified; we seek completions setting ALL of them to zero.
Within a level, distinct integers are incomparable, so all off-diagonal
entries there are free.

Different parity classes and gaps in the level path are independent.
### Five-level completion, including arbitrary multiplicities

Here is a direct proof of the five-level fact used below.
Let V take values exp(i*pi/3),exp(-i*pi/3) equally likely. Set the base
prime coordinates z_2=V,z_3=1 and take all other prime coordinates
independently Haar. Let h=-i/sqrt(3) for the positive phase of V and
h=+i/sqrt(3) for the negative phase.

On the finitely many distinct Omega ranks, use a Hermitian matrix with
diagonal 1, entry h when the column rank minus row rank is two,
conjugate(h) for the reverse difference, and zero otherwise.
Its support is a union of paths. A path with q<=5 vertices has minimum
eigenvalue
  1-(2/sqrt(3))cos(pi/(q+1))>=0.
Repeated ranks are handled by repeating rows/columns.
Let D_z be the diagonal matrix with entries chi_z(n_i). Use D_z^* M D_z;
explicitly its (i,j) entry is
  conjugate(chi_z(n_i)) M_(i,j) chi_z(n_j).
Average this matrix in z and take its real part.
For a comparable pair with rank difference two, the integrand is
h(z)chi_z(n_j/n_i), whose average is 1/2 for quotients 4 and 6,
zero for 9, and zero for monomials involving other primes.
All other positive rank differences have covariance zero.
This gives the required finite completion on any component with at most
five distinct levels.

### Scalar arms and one- or two-block completion

For scalar arms define
  a_l=l/[2(l+1)], d_l=1-a_l=(l+2)/[2(l+1)].
The scalar path matrix P_l=I+(1/2)A_path has
  det(P_l)=(l+1)/2^l,
  (P_l^(-1))_(1,1)=2l/(l+1),
  (P_l^(-1))_(1,l)=(-1)^(l+1)*2/(l+1).
The determinant follows from its two-term cofactor recurrence; the
inverse entries follow from cofactors. Missing support edges split it
into shorter paths and reduce the relevant endpoint correction.

For one nonsingleton block, eliminate the scalar arms. Each residual
diagonal is at least 1-a_l-a_r>0. Choose all free within-block entries
to cancel their off-diagonal Schur corrections. This completes the block.

For two nonsingleton blocks separated by L>=1 scalar levels, elimination
creates a cross block epsilon c_L u v^T, where u,v are binary attachment
vectors and c_L=1/[2(L+1)]. Every attached residual diagonal is at least
c_L, since the middle correction is a_L and the outside-arm correction
is less than 1/2. Choosing within-block residuals c_L u u^T and
c_L v v^T, and adding nonnegative diagonal excess, completes this as a
rank-one Gram matrix. A broken middle path decouples the blocks.

For the remaining adjacent two-block case, assume the component has at least
six distinct levels; components with at most five were completed above.
With at most ten indices, the two block sizes are therefore 2 and at most 4,
or 3 and 3. For outer arm lengths l,r, residual
diagonals are at least d_l,d_r. A normalized cross entry is at most
(1/2)/sqrt(d_l d_r). For l+r<=6 their product is at least 25/64; for
l+r<=4 it is at least 4/9. These minima occur at balanced arm lengths.

A nonnegative matrix with two columns and entries at most sqrt(3)/2
has a unit Gram completion: choose the two column unit vectors with
inner product 1/2; the squared minimum norm of a row (x,y) is
(4/3)(x^2-xy+y^2)<=1. Thus any adjacent two-block pattern on at most
ten vertices with one block of size two completes.

The only other adjacent two-block pattern on at most ten vertices is
three by three, with at most four scalar levels outside.
Normalized entries are at most 3/4 and each row has at most two nonzero
entries, because its integer has only the supported successors 4n,6n.
Choose three column unit vectors with pairwise inner product 1/4.
Their Gram inverse is (4/3)I-(2/9)J. A row with entries x,y in [0,3/4]
has minimum norm
  (10/9)(x^2+y^2)-(4/9)xy<=1.
This handles that final two-block pattern.

Accordingly every component on at most ten vertices with at most two
nonsingleton levels has a completion. All these constructions respect
every prescribed zero; only within-level entries and explicitly
unspecified adjacent entries are chosen.

## 2. Universal two-coordinate Gram lemma

Let
  G=[[1,1/2],[1/2,1]].
For x,y in {0,1/2},
  (x,y) G^(-1) (x,y)^T <=1/3.                           (1)
The same holds for any x,y in [0,1/2].
Indeed G^(-1)=(4/3)[[1,-1/2],[-1/2,1]], and
x^2-xy+y^2<=1/4 on that square.

This has two useful forms.

(A) If an endpoint block has two coordinates with residual variances
at least d>0, choose its residual Gram as
  dG+diag(nonnegative excess).
Every adjacent variable can then realize its two prescribed endpoint
inner products using a projection of squared norm at most 1/(3d).

(B) If the middle block has two coordinates, an endpoint block of ANY
size can be coupled to middle projection vectors of squared norm exactly
1/(3d), provided its own residual variances are at least d.
Choose the two middle projection vectors to have Gram (1/(3d))G.
Each endpoint row has two inner products in {0,1/2}; its minimum squared
norm is at most d by the inverse-Gram calculation. Add independent
orthogonal directions to attain the endpoint's actual residual variance.

Form (B) does not assume the endpoint vectors span the two projection
vectors. Unused directions simply make the variance bound conservative.

## 3. Absorbing an isolated nonsingleton level into a scalar arm

Suppose a nonsingleton block U has l singleton levels to its outer side
and is separated from the next remaining nonsingleton block V by L>=1
singleton levels. Assume the scalar arms contain their full support paths;
if a scalar edge is zero, the relevant paths split and the bounds improve.

Eliminate the outer scalar arm and the L middle scalar levels.
Let b_i in {0,1} record the 1/2 attachments of U to its outer arm, let
u_i in {0,1} record its attachments to the middle chain, and let v_j in
{0,1} record the middle chain's attachments to V.

The residual U diagonals are
  d_i=1-a_l b_i^2-a_L u_i^2.
The middle chain subtracts a_L v_j^2 from the V diagonals and creates
the rank-one cross block
  epsilon c_L u v^T,
where epsilon is a sign and c_L=1/[2(L+1)].

Put gamma=1-a_l-a_L>0. For every i,
  d_i>=gamma u_i^2.
Choose the free residual Gram of U to include gamma u u^T, with the
remaining diagonal supplied by independent directions.
Couple V to the same rank-one direction with coefficient
epsilon c_L/sqrt(gamma). This realizes the required cross block and
consumes only
  c_L^2/gamma
of V's diagonal at each attached vertex.

The TOTAL correction on V is bounded by
  a_L+c_L^2/(1-a_l-a_L)=a_(l+L+1).                      (2)
The identity follows by substituting the displayed fractions.
All choices of the two attachment vectors b,u are covered, because the
worst bound gamma was used only when u_i=1.
Within-level Schur corrections are free and can be restored afterwards.

This is a constructive Gram proof; it does not invert a potentially
singular residual U block.
If a middle scalar edge vanishes, there is no cross correction between
U and V, so (2) remains an upper bound.

Thus an isolated nonsingleton level can be absorbed as ONE additional
scalar level when estimating the residual variances at the next block.
Its multiplicity does not increase that cost. It can be applied
iteratively from an outer end toward a contiguous nonsingleton run.

## 4. Three consecutive nonsingleton levels

Suppose three consecutive nonsingleton blocks have outer scalar arms
of lengths l,r. Suppose either:
* all three blocks have size two; or
* exactly one has size three and the other two have size two.

After eliminating the arms, the endpoint residual variances are at least
d_l,d_r. The middle variances remain one.

If an endpoint has size two, use Gram lemma (A).
If an endpoint has size three, the middle has size two, so use (B).
Choose the left and right endpoint spaces orthogonal, as required by
the zero covariance between nonconsecutive levels.
Every middle coordinate then needs squared norm at most
  1/(3d_l)+1/(3d_r).                                    (3)
If this is at most one, fill its remaining variance by an independent
direction; the middle within-level covariances are free.

Condition (3)<=1 is equivalent to
  1/(l+2)+1/(r+2)>=1/2.
It holds for every pair of nonnegative integers l,r with l+r<=4.
Indeed the left side is minimized by balancing l,r, and at l=r=2
it equals 1/2.

This completion accommodates arbitrary literal adjacent zero/half
patterns. No triangular-block orientation is assumed.

## 5. All nine-variable instances complete

Consider a component with at least six distinct levels; otherwise use
the five-level theorem.
With at most nine variables, an unhandled component must have exactly
six levels and exactly three nonsingleton blocks, all of size two.
All cases with fewer nonsingleton blocks were completed previously.

If the three doubled blocks are consecutive, their outer scalar-arm
lengths sum to three, so Section 4 applies.

If they are not consecutive, either there is a contiguous pair and one
isolated block, or all three blocks are isolated. Apply Section 3 from an
outer isolated block, and iterate if necessary. This reduces the problem
to at most two nonsingleton levels, with the same physical level count
used in the scalar-arm bounds. The previously proved two-block
completion applies.

Other level components are independent. Hence every instance on at most
nine indices has a completion.

## 6. Every ten-variable instance with three nonsingleton levels completes

A component with at least six levels and exactly three nonsingleton
levels has one of the following multiplicity patterns:
* three doubled blocks, with at most seven physical levels;
* one triple block and two doubled blocks, with six physical levels.

If contiguous, the scalar-arm length sum is at most four, and Section 4
applies.
If not contiguous, absorb outer isolated blocks using Section 3 until
at most two nonsingleton blocks remain.

In the resulting adjacent two-block case, at least one block has size
two. There are at most five scalar levels outside the two-block core.
Thus the product of endpoint residual variance lower bounds is at least
5/12, and every normalized cross entry is at most sqrt(3/5), which is
less than sqrt(3)/2. The two-column Gram completion applies.
Separated blocks are already covered by the rank-one completion lemma.

This proves the claim without requiring a classification of the actual
integers within any level.

## 7. Ten-variable instances with four doubled levels: split runs

The only remaining ten-variable multiplicity pattern is four doubled
levels and two singleton levels, arranged in one component of six
consecutive levels.

If the doubled levels split as runs 3+1 or 2+1+1, absorb each outer
isolated doubled block using Section 3. This leaves a contiguous run of
three or two doubled blocks, with scalar-arm bounds as in Sections 4
and 6. These cases complete.

The remaining split pattern is two runs of length two, separated by
L=1 or L=2 singleton levels.

### A two-doubled-block branch attached to a singleton

Suppose a two-block doubled run has l singleton levels on its outer side
and is attached on its other side to a singleton interface.
Eliminate the outer arm.
Use d_l G for the outer doubled block as in Section 2(A).
The inner doubled variables then have residual variances at least
  s_l=1-1/(3d_l).
The interface attachments are each zero or 1/2.
Choose its shared direction with the inner doubled block to have squared
norm
  b_l=1/(4s_l).
Every nonzero attachment then consumes only s_l of the corresponding
inner variable's residual norm. Add independent residual directions.
The interface is orthogonal to the outer doubled block, as required.

In particular
  b_0=3/8, b_1=9/20.

If L=1, there is one singleton interface and the two outer arm lengths
sum to one. The total norm used at that interface is at most
  3/8+9/20=33/40<1.
So the two branches can be placed in orthogonal spaces and the remaining
interface variance added independently.

If L=2, both outer arms have length zero. Each singleton interface has
residual variance at least 1-3/8=5/8.
Their prescribed adjacent covariance is zero or 1/2, and the residual
two-by-two matrix is positive semidefinite because
  (1/2)^2 <= (5/8)^2.
This completes every split-run arrangement.

## 8. Four consecutive doubled levels with outer arms 0,2 or 2,0

Eliminate the outer scalar arms and apply Section 2(A) to both endpoint
doubled blocks, using independent endpoint spaces.
The two inner doubled blocks have residual variances at least
  s_l=1-1/(3d_l), s_r=1-1/(3d_r).
For (l,r)=(0,2), these are 2/3 and 1/2.
Thus the normalized inner cross entries are at most
  (1/2)/sqrt((2/3)(1/2))=sqrt(3)/2.
The universal two-column Gram completion applies.
The reflected case (2,0) is identical.

## 9. Arithmetic classification of a three-edge adjacent block

Consider two adjacent doubled levels. Sort each pair by its actual
integer size, writing x_1<x_2 and y_1<y_2.
A supported half entry means y_j/x_i is 4 or 6.

Four supported entries are impossible: both rows would have the same
two children {4x_i,6x_i}, forcing x_1=x_2.
If there are three supported entries, one child has both parents and one
parent has both children. The shared child forces x_2=(3/2)x_1, and
the shared parent forces y_2=(3/2)y_1.

There are exactly two possible forms:
  H=(1/2)[[1,0],[1,1]],
  H^T=(1/2)[[1,1],[0,1]].

In the H form, the child pair is (6x_1,9x_1). The upper-right quotient
is 9, so its zero is genuinely prescribed.
Call this the HARD form.

In the H^T form, the child pair is (4x_1,6x_1).
The missing lower-left ratio is 8/3, whose reciprocal is also
nonintegral. That pair is incomparable, so its covariance is free.
Fill it by 1/2, turning this block into (1/2)J.

Thus every adjacent doubled block is either hard, or it can be treated
as a matrix with at most two half entries or as (1/2)J.
This arithmetic distinction is essential in the remaining case.

## 10. Endpoint projection lemmas for the last ten-index family

The remaining layout is
  singleton / double / double / double / double / singleton.
Eliminate the two singleton endpoints. They are orthogonal to each
other and to all nonadjacent doubled levels.
Each coordinate of an endpoint doubled block then has residual
variance at least 3/4. The two inner doubled blocks still have diagonal1.
All nonadjacent blocks remain zero.

Use independent spaces for the left and right endpoint blocks.

### Easy endpoint blocks

If an endpoint-to-inner block has at most two half entries, its endpoint
residual vectors can be chosen so that each inner projection has squared
norm at most 1/3.

For a matching pattern choose orthogonal endpoint vectors of squared
norm 3/4. For a star with its two edges at one endpoint, the corresponding
inner projections use that endpoint direction. For a star with its two
edges at one inner coordinate, make the two endpoint vectors identical.
Single-edge and zero patterns are special cases.
The norm cost of a half inner product in each construction is
  (1/2)^2/(3/4)=1/3.

The filled block (1/2)J is handled by making both endpoint vectors
identical and both inner projections identical, again with cost 1/3.
Actual endpoint variance exceeding 3/4 is supplied by independent noise,
which changes no prescribed cross entry.

After such an EASY endpoint is constructed, both adjacent inner
residual variances are at least 2/3.

### Hard endpoint blocks

For a hard endpoint use the baseline residual Gram
  E=(1/4)[[3,1],[1,3]],
with diagonal 3/4 and inverse (1/2)[[3,-1],[-1,3]].
Add independent excess variance if required.

At the left endpoint the inner projection Gram is
  H^T E^(-1) H=(1/8)[[4,2],[2,3]],
leaving inner residual variances (1/2,5/8).
At the right endpoint it is
  H E^(-1) H^T=(1/8)[[3,2],[2,4]],
leaving residual variances (5/8,1/2).

All within-level covariances are free, so these choices introduce no
unprescribed assumption.

## 11. Completion of the last family

If at least one endpoint block is easy, the inner residual variances are
at least 2/3 on that side and at least 1/2 on the other side.
Every normalized middle cross entry is therefore at most
  (1/2)/sqrt((2/3)(1/2))=sqrt(3)/2.
Fill its unspecified entries with zero and apply the universal
two-column Gram completion. This settles every such case.

Suppose both endpoints are hard. The inner residual variances, in their
increasing-integer order, are
  (1/2,5/8) on the left,
  (5/8,1/2) on the right.

If the middle block has at most two supported half entries, normalize
the four vectors to unit variance.
Every specified nonzero cross entry is at most one.
Any 2-by-2 matrix with at most two nonzero entries of absolute value at
most one has a unit Gram completion: matching edges use orthogonal
directions, while star edges use one common direction and independent
residuals. The other cross entries are zero.

If the middle block has the fillable H^T form, fill its incomparable
entry by 1/2. All four residual variances are at least 1/2, so assign
every residual vector the same common component of squared norm 1/2
and supply its remaining variance independently. This gives cross block
(1/2)J exactly.

The only remaining case is three hard blocks H,H,H.
Use the following four central residual vectors, each divided by sqrt(8):
  left first  = (2,0),
  left second = (1,2),
  right first = (2,1),
  right second= (0,2).
Their squared norms are exactly
  1/2,5/8,5/8,1/2,
and their left-right cross Gram is H.
Their within-side Grams are free and hence allowed.

Place this central residual space orthogonally to both endpoint
projection spaces. Restoring those projections and the two eliminated
singleton components gives a positive-semidefinite covariance completion
of the original ten-index instance.

This exhausts every arithmetic pattern in the last family.

## 12. Exact minimum and explicit upper certificate

Sections 1--11 complete every instance on at most ten indices.
The following eleven literal indices do not admit a completion:
  3,18,72,108,432,648,2592,3888,15552,93312,559872.

With coefficient vectors
  A=(-185,370,-240,-315,500,0,-448,192,192,-128,64),
  B=(-80,160,180,-420,0,500,-336,-256,444,-296,148),
the prescribed entries and cancellation of all three unspecified pairs
give
  Var(A dot Y)+Var(B dot Y)=-3750.
The exact BigInt checker and Std-only Lean certificate are preserved
separately. The covariance identity itself is an elementary finite
expansion.

Therefore the minimum cardinality of a covariance obstruction for
c(4)=c(6)=1/2 is EXACTLY ELEVEN.

All lower-bound arguments here construct completions. No assumption of
stationarity, Gaussianity, or a special choice of the integer indices
was used. The lower bound therefore applies to every set of ten or fewer
positive integers, not merely to subsets of the displayed upper example.
