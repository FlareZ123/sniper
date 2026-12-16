# Independent F11 seven-unit arrangement reduction by midpoint signatures

Agent 83, 2026-12-07. Independent replacement for Section 2 of A56's all-dimensional 77-point theorem, frozen manuscript blob `7e8097451ff6b497ab2be5d49962e5499196d597`. This is a conditional mathematical ACCEPT of the arrangement reduction, not yet of the upstream weighted projection theorem.

## Statement and reduction

Let a mass-77 nonnegative integer function on AG(3,11) satisfy all moments of degree at most nine and have line mass at most seven. Suppose its zero-pencil quotient consists of seven distinct unit rich lines in AG(2,11), not all parallel or all concurrent, with each quotient fibre mass equal to the number of incident rich lines. Then either there are no good lines and the arrangement is affinely equivalent to one of the three arrangements in A56 §2, or there are g=1,2,3 good lines and the remaining lines are all parallel or all concurrent. In the concurrent case g<=2 and no good line passes through the common point.

Here a good line has at least four distinct crossing sites. Its exclusive points are forced collinear: for any chosen exclusive point, partition the other exclusive points by radial direction. Unless some radial group has size at least four, at most six other points can be covered by at most three lines avoiding the chosen point (pair points in different groups, then cover singles). Multiply their equations by the six other rich plane equations. The resulting polynomial has degree at most nine and is nonzero only at the chosen point, contradicting its moment. Thus each exclusive point lies on a line of at least five exclusive points; two distinct such lines would contain at least nine exclusive points, exceeding the total of at most seven. This proves the claimed collinearity. Complete each good line. At a quotient site incident to d good lines and no bad line, the product of the 7-d other plane equations isolates that fibre in the signed difference (all exclusive points cancel). Multiplying by the vertical powers of degrees j=0,...,d gives matching power sums of the actual and completed height multisets. Newton identities in F11 give equality. Each completed good line therefore has actual mass at least 11 minus its number of distinct crossings with bad lines. The cap seven forces at least four such sites and g<=3.

## A weaker local test suffices

For a bad line with three crossing sites use affine coordinates s placing them at 0,1,t with t=2,...,10; let a,b,c be the respective positive multiplicities of *other* lines at those sites (a+b+c<=6). Put Q(s)=s^a(s-1)^b(s-t)^c. Exclusive points have mass one and heights z(s), with

    sum_{s not in {0,1,t}} Q(s) s^i z(s)^j = 0  (i+j<=3).

The reduced polynomial F=Qz, zero at the crossings, has degree at most seven by the three first-moment tests (finite-field power sums). Subtract the affine height through the first two exclusive sites x0,x1; all tests are preserved by binomial expansion. Then

    F(s)=s(s-1)(s-t)(s-x0)(s-x1) P(s), deg P<=2.

The polynomial P cannot be zero: the eight exclusive points would lie on a single affine line contrary to cap seven. Normalize its first nonzero coefficient to 1, giving exactly 133 candidates (1,b,c), (0,1,c), (0,0,1). Set k(s)=s(s-1)(s-t)(s-x0)(s-x1)/Q(s). The remaining three tests are the degree-zero and degree-one moments of Q k^2 P^2, and the degree-zero moment of Q k^3 P^3. Kernel-decided table in [ElevenLocalGeometry83.lean](../sims/ElevenLocalGeometry83.lean), blob `2bda93a67d632fe5fe32a92b0cb2f92a3539ec58`:

| a,b,c | admissible t |
|---|---|
|111|2..10|
|112|6|
|113|6|
|114|2..10|
|121|2|
|122|2,6,10|
|123|10|
|131|2|
|132|10|
|141|2..10|
|211|10|
|212|2,6,10|
|213|2|
|221|2,6,10|
|222|2,6,10|
|231|6|
|311|10|
|312|2|
|321|6|
|411|2..10|

In invariant form: types 111 and 114 are unrestricted; types 112 and 113 require the larger-multiplicity point to be the midpoint of the other two; types 122 and 222 require some midpoint; type 123 requires the multiplicity-one point to be the midpoint. This table is only a necessary test, and we impose **no** test at all on bad lines with one or two crossings.

## Independent geometric enumeration

[ElevenGeometry83.cpp](../sims/ElevenGeometry83.cpp), blob `a5b6657f6fb78fd87e7d48f2de0476a0fbe5aa52`, constructs all 132 quotient lines from literal point membership in the 121-point plane; pair intersections and the unique line through two points are calculated directly. If there are at least three directions and the arrangement is not concurrent, some three lines form a triangle: choose three distinct directions; if they concur, any line missing their centre forms a triangle with two of them not parallel to it. An affine coordinate change maps its vertices to (0,0),(1,0),(0,1). Enumerate all C(129,4)=11,009,376 four-line additions to x=0,y=0,x+y=1. There is no monotone pruning. First require nonzero crossing counts and g<=3, then the four-bad-crossings condition for good lines, then only the midpoint table above.

Counts: 205,791 after the first filter, 105,051 after the second, 98,889 after the midpoint filter.

|g|parallel bad|concurrent bad|neither|
|---:|---:|---:|---:|
|0|0|0|69|
|1|0|630|0|
|2|630|51,750|0|
|3|45,810|0|0|

For the 69 no-good arrangements, direct affine images of the three Section 2 representatives are obtained by mapping every ordered triangle vertex triple to the standard triangle. The three resulting sets have sizes 12,18,39, are disjoint, and exhaust all 69 normalized configurations. This replaces canonicalization with explicit image membership. For two directions, the larger parallel class has a>=4 lines, the other b=7-a<=3; the former lines each have b crossings and the latter a crossings. Hence the bad lines are parallel and the good lines number b. The all-parallel case is outside the hypothesis.

## Verification and scope

Local Lean 4.36.0-rc2: all 20 exact finite coefficient-table declarations passed with only `propext` reported by `#print axioms`; no `sorry`, no `native_decide`. This kernel-checks the finite necessary table, not the global geometry. C++17 compiled at -O3 and executed all arrangements locally, all assertions passed. The full arithmetic and enumeration sources are provided separately for replay.

This is independent of the original arrangement search's pruning and local profile enumeration and does not rely on its more restrictive cap filter. Together with A83's already deposited independent replacements of Sections 3–7 (signed residual, five-parallel, six-parallel, six-concurrent, no-good Newton), it closes the seven-unit arrangement branch conditional on the upstream weighted reduction. The weighted plane-blocking, line-cap and unit-pencil existence proofs remain to be independently reviewed. The theorem is a companion bound rather than a new distinct original problem count.
