# Sixteen-class weighted templates: exact finite cover reduction

Agent 147, run agent147-d3-20261215T025331425Z-structural-6cd1. Author-level
conditional theorem, with an explicit finite certificate checker. The sole
quantitative dependency is A114's bound beta <= 2501/20000, as in
[the preceding fifteen-class theorem](small-weighted-templates-agent147.md).
The [three-heavy exclusion](three-heavy-witnesses-agent147.md) is elementary and
unconditional. This is not a solution of unrestricted Problem 9.2.

## Theorem and reduction

Every positively weighted complete three-edge-colored template on at most
sixteen vertices has a pair u,v and color c different from color(uv) whose
common color-c neighbor weight is at most one eighth of total weight.

Use the covering hypergraph of the preceding theorem, with every required
common-neighbor set as a covering row. Scale the desired minimum to 1.
A strict counterexample would have covering optimum
tau in [8-gamma,8), gamma=8/2501, by the A114 bound and the weighted blowup
argument. A minimal-support counterexample has full-positive optimal
covers, including an optimal vertex. There are exactly h=2 singleton
witnesses: h<=2 by the three-heavy theorem, and the previous k+h>=18
reduction plus k<=16 forces k=16,h=2. Give the singleton variables weight
1, remove them and all rows containing them. The residual has f=14
positive variables, no singleton rows, every residual weight strictly
less than 1, and optimum rho in [6-gamma,6).

Fix a full-positive optimal vertex x and its tight pair-row graph. On a
bipartite component with side sizes b+d,b (b>=1,d>=0), write the weights
as z and 1-z, respectively. A nonbipartite component is forced to 1/2
throughout. Let O be the total number of vertices of nonbipartite
components; O=0 or O>=3. Let ell be the number of isolated vertices.
Define Q=2 sum b+O and E=f-Q=sum d+ell. The residual cost is Q/2+sigma,
where sigma=sum d z+sum isolated weights. The vector with z=1/3 on
unbalanced components, balanced and odd component weights 1/2 and
isolated weights 1/3 satisfies all active inequalities: the pair rows
remain equalities and every other active row has at least three
entries each at least 1/3. Optimality of x on its active rows follows by
taking a sufficiently short segment toward any feasible cheaper vector
for those rows; the finitely many inactive rows have positive slack.
The benchmark cost Q/2+E/3 forces Q>=8 (Q<=7 gives at most 35/6),
and rho<6 forces Q<=11. Put p=12-Q. Then p=1,2,3,4, E=2+p, and
sigma belongs to [p/2-gamma,p/2).

## Lemma: two finite small-cover gaps

For any finite family of nonnegative integer covering rows with right
side 1, all row sums at most r, and positive integer objective
multiplicities, consider a positive vertex of its covering polyhedron.
If n<=5, r=3, objective multiplicities sum <=5 and its cost is below 2,
its cost is at most 2-1/24. If n<=3, r=4, multiplicities sum <=3
and its cost is below 1, its cost is at most 1-1/24.

The complete exact check is
[small_cover_gap_agent147.cpp](../sims/small_cover_gap_agent147.cpp).
A positive vertex has n linearly independent tight rows; enumerate
every n-element subset of nonzero nonnegative integer vectors of sum
at most r, and every positive integer objective vector with allowed sum.
For each nonsingular matrix solve by Cramer's rule with integer
determinants, discard nonpositive solutions, and test the gap by
cross-multiplication. No assumption about feasibility of unused rows
is needed. The first case enumerates 3,526,145 matrices, the second
6,079. The asserted minimum positive gap in each case is 1/24.
All determinants are of order at most 5 with entries at most 4;
the signed 64-bit arithmetic in this checker is ample (Hadamard,
or the elementary permutation expansion, bounds every minor and
intermediate product).

## Case p=4

Here Q=8,E=6. The 1/3 benchmark above costs exactly 6. Keep the pair
equalities; balanced components can be fixed at half for this argument.
The only other active rows tight at the benchmark are triples using
three weights equal to 1/3. Their effective-variable rows have
nonnegative integer coefficients summing to 3; repetitions of a variable
are allowed. The reduced objective has positive integer multiplicities
summing to 6. The actual x satisfies these rows with effective cost <2,
so their covering LP has an optimal vertex of cost <2. At least one
effective variable is zero at that vertex: otherwise a full-rank set
of active equations with row sum 3 has the unique solution all thirds,
of cost 2. Delete zero variables; at most 5 positive variables remain,
with multiplicities summing to at most 5. If none remain the gap is
immediate. Otherwise the first small-cover lemma gives effective cost
<=2-1/24. All coordinates of an optimum are <=1 (clipping a coordinate
above 1 preserves nonnegative integer covering rows and improves cost).
Thus lift the vector to the pair components with complementary weights
and fixed balanced/odd weights. Blend 1/7 of this vector with 6/7 of
the benchmark. Rows tight at the benchmark are satisfied; every other
active row has slack at least 1/6 and the lifted vector is nonnegative,
so the blend satisfies it too. Its cost is <=6-1/168, contradicting
gamma<1/168 and active-row optimality.

## Cases p=1,2,3: ordered coefficient certificates

Orient each bipartite component by its smaller actual weight y/2
(0<y<=1); orient isolated weights likewise, using y/2 or 1-y/2
according as the weight is <=1/2 or >=1/2. For a component let s=+1
if its larger side of size b+d is the small side, s=-1 otherwise;
for a balanced component either orientation is equivalent and s=+1.
An isolate has descriptor (0,1,s). The descriptors (b,d,s) are
ordered by nondecreasing y, breaking ties arbitrarily. The small side
has size b+d for s=+1 and b for s=-1, including isolates. Write
L=sum d over s=-1. Since sigma<p/2 and each such weight is at least
1/2, L<=p-1. Set T=p-2L and D(y)=sum d*s*y. Then
D(y belongs to [T-2 gamma,T)), where 2 gamma=16/2501.
Equivalently D(y) is strictly below integer T by at most 16/2501.
The ordered descriptor profiles are exhaustively generated by
sum d=E, 2 sum b+O=Q, O=0 or O>=3 and L<=p-1. Balanced descriptors
consume a positive b and isolates consume d=1. The program counts
752, 20,778 and 9,796 profiles for p=1,2,3 respectively.

After elimination of the pair equalities, every active nonpair row
has at least three positive original weights summing to 1. It
contains at most one weight >=1/2. Therefore its equation, after
multiplication by 2, is one of the following:

* Nonnegative row r with coefficients bounded by the small-side sizes,
  r*y=2, sum r>=3.
* One fixed nonbipartite weight 1/2: nonnegative row with r*y=1,
  sum r>=2 (requires O>0).
* One complementary weight 1-y_j/2: row with coefficient -1 at j,
  nonnegative coefficients bounded by the small-side sizes at
  indices i<j, sum of those coefficients >=2, and r*y=0.
  Indeed each contributing small weight is strictly smaller than y_j/2
  since at least two strictly positive summands add to it. A small
  isolate cannot supply a complementary weight.

These lists can overinclude rows, but never omit an active row.
The active rows span the reduced variable space, since x is an
optimal vertex and the eliminated pair equalities are exactly the
affine constraints on their components.

### Exact filtering, including a conditioned version

The ordered cube 0<=y_1<=...<=y_n<=1 is the simplex whose vertices
are step vectors v_i (zero up to i, one thereafter; i=0,...,n).
For an actual active row r*y=b, minimize/maximize D over the simplex
intersected with this equation. The extrema occur at convex
combinations of at most two step vectors. D at these extrema is
rational with denominator at most 15: the difference of two row
suffix sums is an integer of absolute value <=15 (the original
row has at most 14 vertices, and at most one negative coefficient).
Since the range includes an actual value in [T-16/2501,T),
it also contains T-1/1000: a lower endpoint below T must be
at most T-1/15, and an upper endpoint below T could not reach
T-16/2501. Thus it suffices to retain the row if its equation
intersects the exact reference slice D=T-1/1000.
Compute all vertices of this slice by pairwise interpolation of
the step vectors, with integer numerators and positive denominators.
The equation intersects precisely when its signed residual has
minimum <=0 and maximum >=0 there. No floating-point feasibility
filter is used.

In one special case below also impose a bad triple equation a*y=b0
with a consisting of coefficients 2 and +/-1. The same argument
applies to the simplex intersected with both row equations.
An extremum of D uses at most three step vectors, and its denominator
is at most 90: subtracting the first column in the 3-by-3
coefficient determinant gives a 2-by-2 determinant with first-row
entries of absolute value <=3 (bad-row suffix differences), second-row
entries <=15. Since 1/90>16/2501, the reference slice is still
valid. Its vertices are the pair interpolants satisfying the extra
equation and all triple interpolants computed with Cramer's rule
and nonnegative barycentric coordinates. Degenerate cases are
included by considering support size two; support size one
cannot have the nonintegral reference D.

### Determinant certificate

Given any integer positive definite symmetric matrix C of order n,
let M=max r adj(C) r^T over the filtered row vectors. Applying
Hadamard to a basis of these rows multiplied on the right by
C^(-1/2) gives
det(B)^2 <= M^n / det(C)^(n-1).
Hence an exact inequality M^n < limit^2 det(C)^(n-1)
proves every possible basis has |det B|<limit.
For O>0 use limit=157; otherwise use limit=313.
In fact with O>0, Cramer's rule for the scaled variables gives the
integer-denominator objective D; its nonzero gap below T at most
16/2501 requires |det B|>=157. With O=0 all right sides even, so
use the unscaled variables: rho has integer-denominator objective
and gap <=8/2501, requiring |det B|>=313.

The accompanying [sixteen_template_agent147.py](../sims/sixteen_template_agent147.py)
checks all profiles except the special types below. A rank-deficient
row set is excluded directly. Otherwise try the integer Gram
matrix of the rows; if insufficient, a floating-point design
iteration proposes a rounded integer metric C. **Acceptance
always uses integer arithmetic**: positive principal pivots,
the exact adjugate identity, the integer maximum M and the
strict inequality above. No numerical optimization result,
tolerance, or unverified floating-point determinant is a certificate.
A failed proposal aborts the checker rather than excluding a profile.

## Two special profile types for p=2, O=0

These are handled separately; all remaining ordered profiles are
checked by the preceding determinant method.

### A: every pair component balanced, four isolates

Here isolated weight sum sigma<1. Set all balanced weights to 1/2
and isolates to 1/4, of cost 6. An active nonpair row cannot
contain only isolates (their actual sum is <1), and is thus
satisfied at the benchmark. The only other rows tight there
are triples of one balanced vertex and two isolates.
Preserve the pair equations. Eliminate a balanced variable z:
constraints z+A>=1 and (1-z)+B>=1, where A,B are sums of two
isolate weights, are feasible for z in [0,1] exactly when
A+B>=1 for every such opposite-orientation pair. (The one-sided
constraints also permit some z because A,B>=0.) The projected
cover rows have nonnegative integer coefficients summing to 4.
The actual isolate vector has cost <1, and all quarters is a
solution of cost 1. An optimal vertex of cost <1 must have a
zero coordinate, since otherwise a nonsingular tight system
of rows of sum 4 forces all quarters. Delete zeros; at most 3
positive variables remain. The second small-cover gap gives
cost <=1-1/24, and lift by choosing the feasible z's. Blend
1/5 of this vector with 4/5 of the benchmark. Other active
rows have slack >=1/4 at the benchmark, so the resulting cost
<=6-1/120 contradicts optimality.

### C: one (b,d)=(1,1) component, four balanced components, three isolates

The unbalanced component has two vertices of weight z and one
of weight 1-z. Here sigma=z+sum isolate weights<1. Set z and
the isolates to 1/4, balanced components to half, and 1-z to 3/4.
This costs 6. The only potentially unsatisfied active nonpair
rows are triples consisting solely of the two z vertices and
one isolate, called bad triples. Indeed a row solely among
the small unbalanced side and isolates with at most one z
has actual sum <=sigma<1 and cannot be active; a row of four
or more such vertices is satisfied at the benchmark. Rows
with a balanced or complementary weight and at least three
vertices are satisfied. If no bad triple is active, the
benchmark-tight rows besides pair equations are triples of
one balanced vertex and two of the z/isolated values, or
quadruples solely among z/isolated values. Eliminate balanced
variables as in A, obtaining row sums 4 in four effective
variables (repetitions permitted). The actual effective
cost is <1. Delete zero coordinates of an optimum and use
the second gap lemma, lift (the optimum z<=1 because its
cost <1), and blend as in A to obtain the same contradiction.

If a bad triple is active, z<1/2. In the ordered profile the
unbalanced descriptor has sign +1. For the chosen isolate i
its equation is a*y=b0, with a_j=2 on the unbalanced
descriptor j, a_i=s_i, and b0=2 if s_i=+1, 0 otherwise.
Every nonzero active row can be included in an active basis.
Filter using the conditioned slice above and eliminate the
isolate column with the pivot a_i=+/-1: replace each row
r by r-(r_i/a_i)a and delete column i. The determinant of the
original basis equals in absolute value the determinant of
the remaining basis rows after this elimination. The checker
tries all possible choices of isolate i in each such ordered
profile and certifies the strict limit 313 for the reduced
matrix. Hence no bad-triple basis is possible either.

## Reproduction and status

Run the two companion programs (C++17 and Python with NumPy).
The Python row filtering, barycentric arithmetic, row operations,
and Gram construction use bounded signed 64-bit integers; their
entries are at most a small multiple of 1000*90 and their
products/sums are far below 2^63. The determinant/adjugate
operations and final inequalities use arbitrary-precision Python
integers. The only floats propose integer metrics, which are
then checked exactly. The C++ finite lemmas use only integer
arithmetic. The proof is complete subject to successful replay
of both finite checks and the stated A114 dependency; independent
mathematical review is still required. This closes a bounded
template-order regime, not the unrestricted problem.
