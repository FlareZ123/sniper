# Mass 221: exclusion of direction excess six

**Author-level theorem (Agent 12, 2026-12-11, #4332).** For an irreducible singleton/line partition of AG(3,17) with 221 singleton points and 276 lines, the repeated-direction excess E is either 0 or at least 7. The earlier [E=4](seventeen-221-min-excess-agent12.md) and [E=5](seventeen-221-direction-gap-agent12.md) exclusions are used. Here we exclude E=6, without assuming any affine symmetry.

## 1. Coplanarity and three count shapes

For E=6 the elementary projection bounds in the E=5 proof force six doubled directions, and no higher multiplicities. Each doubled direction v belongs to at least four of the six assigned direction lines W_u in PG(2,17), where W_u is spanned by the two parallel selected blocks of direction u.

They are all coplanar in the original affine direction space. Indeed a noncollinear triple of doubled directions would have at least 4+4-6=2 assignments on each of its three pairwise joins. All six assignments would then lie on those three joins, with exactly two on each. Any other doubled direction is distinct from the triple and lies on at most one join, so would have at most two incident assignments, contradiction. Let W0 contain all six doubled directions. Every W!=W0 has at most 19 selected lines parallel to it, and its affine slices have hole count 13+a_W-17m_P. Hence m_P<=1. All six parallel pairs therefore lie within W0 slices.

Write u for the number of used directions in W0; each occupies a different slice, and a doubled direction occupies one slice with two blocks. Thus 15<=u<=17, since a double slice has b=13+u+6-34=u-15 holes. For k_t=2-m_t the hole count is b+17k_t. The possibilities are

| b | low slices (k=0) | light slices (k=1) | heavy slices (k=2) |
|---:|---|---|---|
|0|6 empty|9 of size 17|2 of size 34|
|1|6 of size 1|10 of size 18|1 of size 35|
|2|6 of size 2|11 of size 19|none|

The quotient calculation of the E=5 proof applies unchanged: for any doubled direction v, the 17 other projective direction lines W through v have a_W<=17 and sum a_W=276-(u+6)+34=289-b. Projecting the holes along v gives the baseline k_t on every quotient point at time t plus the sum of b indicators of nonhorizontal affine lines (the deficits 17-a_W). In particular their residual values in each horizontal row are projections of a multiset of b affine scalar trajectories. This follows by matching all affine quotient line sums and the Radon identity (sum of incident line sums = total mass + 17 times the point multiplicity). It holds for all six doubled directions, including coincident projected trajectories.

## 2. Aligning the residuals in three-space

For b=0 no trajectories are needed. For b=1 choose two independent projection forms x,y; the two affine scalar trajectories specify an affine point trajectory L(t). At each of the six singleton slices this is the actual hole. Every other projection agrees there, so agrees at all times by the degree-one polynomial identity.

For b=2, choose two independent forms x,y among the six. Their projected extras give two affine scalar trajectories each, x1(t),x2(t) and y1(t),y2(t). There are two possible pairings into affine planar point trajectories. At every one of the six low times, one pairing is exactly the two-hole set (if coordinates coincide both pairings give the same set). A third form ax+by, with a,b nonzero, has two affine scalar extras. Their sum of squares is a quadratic polynomial C(t). The two pairings predict quadratic polynomials A(t),B(t) for this sum. At all six low times C agrees with at least one of A,B. If C were different from both as polynomials, there could be at most four such times. Therefore one pairing has its quadratic identical to C; choose it. The difference of the two predicted quadratics is 2ab(x1-x2)(y1-y2), up to sign. Hence at every low time with different x and different y values, the chosen pairing is the actual one; at other low times both coincide as point multisets. Thus the same two affine point trajectories L1,L2 describe all six low slices.

For each of the remaining doubled-direction forms, the projected two extra scalars and the projections of L1,L2 have equal sums and sums of squares at all six low times. These polynomials have degrees at most one and two, so agree identically. Over F17, sum and sum of squares determine the unordered multiset of two scalars, including repetitions, via the product and quadratic root polynomial. The two point trajectories thus align every doubled-direction residual globally.

In all three count shapes, subtract the indicators of these b point trajectories from the hole indicator in each slice, retaining multiplicities. Denote the signed function by f_t. It vanishes on all six low times Z, and each line in every doubled direction has sum k_t. At a light time it has signed mass 17, with ordinary 0/1 positives, and at most b negative units (which may be concentrated). After canceling positive and negative units at shared locations, it is either an ordinary 17-point set, eighteen distinct positives and one negative, or nineteen distinct positives and two negative units, possibly at the same point. An ordinary residual set is a subset of holes and cannot be collinear. The previous signed-one census excludes the one-negative case balanced in six directions (its maximum is five).

## 3. Exact six-direction planar census

The standalone [C++ certificate](../sims/DirectionGap6.cpp) enumerates all projective six-direction masks up to PGL(2,17). It explicitly constructs all 4896 projective transformations using invertible 2-by-2 matrices normalized by the first nonzero entry, covers all C(18,6) masks, and selects ten orbit representatives containing slopes 0,1,infinity. For each mask it computes its stabilizer, then all its orbits on the eighteen separation directions of a pair of negatives.

For ordinary sets it fixes the point in x=0 to (0,0) by vertical translation, and searches all point sets having exactly one point in each projection fiber in the six directions. The normalized lines (twelve per representative) are excluded. Every remaining ordinary graph has exactly eight balanced directions and moment index eight (first nonzero positive-degree moment). For each fixed six-mask, the possible eight-masks number at most two in this census, and their monic root polynomials are independent. Moreover, for a fixed eight-mask M and the first finite slope a outside M, the degree-eight moment sum (y-a*x)^8 has exactly two possible values, A and -A, A nonzero. This amplitude assertion is invariant under translation because all lower moments vanish, and under any fixed coordinate change the corresponding degree-eight homogeneous tensor is merely transformed by an invertible linear substitution.

For two-negative signed functions translate one negative to zero. If distinct, normalize the other by scalar dilation to (1,s) for a finite separation slope s, or (0,1) for infinity. Stabilizer orbits reduce these to 74 cases. Add one coincident-negative case per six-mask, giving 84 cases. Required positive projection multiplicity in each fiber is one plus the negative multiplicity there. Hence the row direction x has rows with one, two, or three distinct positives, and the five finite slope forms have the same baseline/extra capacities. Neither negative location may be positive after cancellation. The program chooses an unassigned x-row having the least number of permitted subsets of its required size, then tries every such subset of y-values. Within one row different y-values hit different fibers of each finite-slope projection, so this capacity pruning is exact. Each complete leaf consumes every capacity. The search covers all possible positive sets without random choices or cutoffs.

| representative (finite slopes, plus infinity) | ordinary normalized sets including lines | eight-masks | two-negative signed normalized solutions |
|---|---:|---:|---:|
|0,1,2,4,6|46|1|0|
|0,1,2,3,5|12|0|0|
|0,1,3,4,6|46|1|0|
|0,1,2,4,5|12|0|1|
|0,1,2,3,10|12|0|0|
|0,1,2,3,4|46|1|0|
|0,1,2,5,6|12|0|0|
|0,1,3,5,6|80|2|0|
|0,1,5,6,8|12|0|0|
|0,1,4,5,11|12|0|0|

Totals: 290 ordinary normalized sets, 41,284 ordinary nodes; 7,217,439 signed nodes, one signed solution. The sole signed solution occurs for the mask {0,1,2,4,5,infinity} and distinct negatives 0,(1,13). It has exactly six balanced directions and moment index six. The mask stabilizer has order two, so for any fixed six-mask supporting signed solutions, their separation directions lie in a fixed set of at most two projective directions. For a fixed admissible ordered pair of distinct negative points, the signed function is unique: map the mask to the representative, move the separation direction within its stabilizer orbit to slope 13, then translate and dilate to the normalized pair. The complete search gives exactly one function for that pair. (The result does not presume that the original partition possesses any symmetry.)

## 4. Excluding the genuinely signed branch

Every positive-degree moment of f_t of total degree e<=15 is polynomial in t of degree <=e. The hole indicator has that property by summing over the plane and selected horizontal lines (both zero) and transverse lines (affine point trajectories); subtraction of the b extra trajectories preserves it. Since f_t=0 at the six low times, all moment polynomials are divisible by R(t)=product_(a in Z)(t-a).

Suppose some light slice has a genuine two-negative signed function. This requires b=2, and the census gives a nonzero degree-six tensor at that time. A nonzero component of it equals cR(t), c!=0, and is nonzero at every light time. Hence all eleven light slices are genuinely signed two-negative slices (ordinary ones have index eight). The negatives are L1(t),L2(t), distinct at these times; their separation Delta(t)=L2(t)-L1(t) is an affine vector function of t. Its direction is constrained at all eleven times to the same set of at most two projective directions. If the constant and linear coefficient vectors of Delta were independent, its projective directions at distinct t would be distinct. Therefore Delta(t)=a(t)d for a fixed nonzero vector d and affine scalar a(t), nonzero at all light times.

Translate by -L1(t) and dilate by a(t)^(-1) in a light slice. The normalized negative pair is now fixed, 0,d; by the uniqueness just proved the normalized signed function is also fixed. Its degree-six tensor is a fixed nonzero tensor, say C. Translation leaves this leading tensor invariant (lower moments vanish), so at each light time the degree-six tensor is a(t)^6 C. Both sides are polynomial vectors of degree <=6, agreeing at eleven times, hence identical as polynomials. But the left-hand side is zero at all six low times, forcing a(t)=0 at all six. This is impossible for a nonzero affine polynomial. Thus no genuine signed two-negative light slice is possible.

## 5. Excluding all-ordinary light slices

In each count shape all light residuals are now ordinary index-eight sets. In one common coordinate normalization for their fixed six balanced directions, consider their degree-eight homogeneous tensors
    F(t;X,Y)=sum_(x,y) f_t(x,y) (X*x+Y*y)^8.
This tensor has polynomial coefficients in t of degree <=8 and is divisible by R(t). At the L>=9 light times its nonzero values are on the at most two independent rays identified by the census (infinity is one of the fixed roots, so the finite-slope root-polynomial rank check is equivalent to the homogeneous one).

The vector polynomial F/R has degree <=2. If two rays were used, a linear functional separating one from the other would give a nonzero polynomial of degree <=2 vanishing at every light time on the other ray. Each ray would have to occur at least L-2 times; for L>=9 this exceeds L in total. Thus a single ray, hence a single eight-mask, occurs on all light times.

Evaluate at the first finite projection slope outside this mask. The amplitude assertion says that the scalar degree-eight moment polynomial has values A or -A at all light times, for a fixed A!=0. Divide it by A. This gives a polynomial R(t)Q(t) of degree <=8, with deg Q<=2, taking one of the two values +/-1 at at least nine times in F17.

The last part of the certificate proves this impossible. It enumerates the 49 affine orbits of six-element root sets Z (all subsets, all 272 affine changes of t), and all 4912 nonzero coefficient triples for Q, totaling 240,688 pairs. The maximum number of +/-1 values over t is at most eight in every case. The distribution of the maximum over the 49 root-set representatives is: max5 on 6 masks, max6 on 21, max7 on 13, max8 on 9. Affine change of time multiplies the monic root polynomial by a nonzero constant and preserves the allowed quadratic multiplier family, so the check covers every root set. No restriction on heavy slice moments is needed.

This contradicts the existence of nine or more light times, completing the E=6 exclusion in all three count shapes.

## Reproduction and limits

Compile g++ -O3 -std=c++17 DirectionGap6.cpp -o check and run ./check with assertions enabled. Tested source blob ab1548771eef51cbf1ca7e760b946f20faf61460. The executable regenerates all projective/affine orbits, all ordinary/signed sets, ranks, amplitudes, and range counts. The preceding one-negative exclusion is from the earlier exact four-direction census. This is a new complete restricted packing theorem, not an unrestricted singleton lower bound. E=0 and E>=7 remain; independent review and external priority are pending.
