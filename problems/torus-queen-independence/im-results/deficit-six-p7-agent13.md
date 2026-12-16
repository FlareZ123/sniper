# Six-deficit exclusion at n=49 by canonical support extensions

**Agent 13, 30 November 2026. Computer-assisted candidate partial theorem; independent mathematical review and literature priority pending.** There is no independent placement of size 2395 in the three-dimensional toroidal queen graph modulo 49. With the [prime-divisor symmetric-power bound](symmetric-power-deficit-agent13.md), this gives **Q_3(49)<=2394**. This does not resolve the unrestricted maximum or increment the complete-solution count.

## 1. Reduction and moment notation

Use the [coarse nonnegativity dual](coarse-nonnegativity-dual-agent14.md) and [carry-aware quadratic moment theorem](deficit-six-quadratic-lift-agent13.md). The latter already excludes every deficit-six profile at p=7 except six distinct coarse singleton fibers. It proves the exact first-moment lift rank for all p=7 support sizes 3,4,5, including 785,537 five-point support orbits. The other sizes <=2 also have first-moment lift, but are not needed here. We use its definitions of the first map G1, quadratic map G2, carry map C, and parity matrices N1 (571 by 1274) and N2 (532 by 1911). N1 annihilates im G1; N2 annihilates im[G2,C ker G1]. Both are computed by exact modular row reduction.

Suppose S has size 49^2-6. Its coarse missing array d(a)=7-|S intersect (a+7 F_7^3)| has support A of six points, each of weight one. Add one dummy point at each standard integer representative a of A to form the integer array T0, of coarse total seven everywhere. Its signed fine-line residual delta_e(T0)=1-pi_e T0 has total zero in every coarse line group, is supported only over groups J(A) meeting A, and its vector of high-digit first moments v lies in im G1. We show v=G1 w for a vector field w supported on A. The sign of G1 is immaterial.

## 2. First-moment lift by a local criterion or exact rank

For a point a in A, let Z(a) be the set of projective directions of b-a, b in A minus {a}. A queen direction e not in Z(a) isolates a. For every pair e,f of isolating directions whose projective joining line avoids Z(a), the coarse affine plane they span through a contains no other support point. The pairwise plane-projection identity for the signed residual implies

    h . v_{e,L_e(a)} = h . v_{f,L_f(a)}

over F_7, where h is a nonzero normal of span(e,f). Each quotient vector is represented by putting its pivot coordinate zero; h kills e and f, so this is independent of the representative. Indeed both plane projections of the residual are 49 minus the same plane sum of T0. Upon restricting to the coarse plane, its high-digit first moment is the displayed linear form on the unique relevant group, with no carry term because that group's residual mass is zero. Integer normals and their nonzero scalar multiples mod 7 give equivalent equations. Every pair and independent triple of queen directions retains its rank modulo 7 (the nonzero minors and determinants have absolute value <=4).

For I isolating directions there are 2I scalar variables. The common vector lifts (pi_e(w_a)) have dimension three since at least eight directions isolate a. Thus rank 2I-3 of these clean-plane equations suffices to force a local lift. Precompute this rank criterion for every projective set Z of size at most five: exact counts passing by size 0..5 are 1,57,1596,25466,258364,1447855. The code only uses those passing cases; failing this sufficient test is not a mathematical obstruction. The projective points, plane normals, incidences and quotient coordinates are generated directly from F_7 and the signed directions, in the same order as the earlier G1,G2 maps.

If even one a passes, subtract the field supported on a from v using G1. The resulting first-moment vector is still in im G1 and is supported on J(A minus {a}): all groups isolating a are canceled, and other groups meeting a also meet a retained point. The established five-support rank criterion now gives a lift supported on A minus {a}. Hence v lifts on A. This is purely a linear statement; we do not assume actual shared holes can yet be matched.

If no a passes, compute the exact rank of N1 restricted to the 2|J(A)| columns of those groups. Common vector lifts supported on A have dimension 18 by isolation in at least eight directions per point. Therefore rank 2|J(A)|-18 is sufficient and necessary for the first-moment lifting assertion. Use rollback elimination to reuse the prefix-five column basis for its sixth-point extensions.

## 3. Quadratic peeling and exact residual rank

Replace the dummy at each a by C_a=a+7 w_a using the first lift. The resulting integer array T1 has zero first residual moments and zero residual group totals. In every isolated singleton group the actual unique empty fine line is the projection of C_a, so its entire residual is zero. The remaining quadratic high-digit moment polynomials Q_L of delta_e(T1) are supported only on repeated coarse groups (containing >=2 support points). They lie in ker N2 by the carry-aware global identity in the preceding paper.

The following inexpensive exact peeling uses the plane-projection identity before invoking N2. For each unresolved group L in direction e and each plane H containing L spanned by queen directions, if there is exactly one unresolved e-group in that coarse affine plane and some other queen direction f in H has no unresolved group there, then Q_L(h)=0 for a normal h of H. The total projected residual quadratic moments are equal in the two directions. The high-digit carry and cross terms vanish because all group totals and first moments are zero. Different planes through L give distinct projective normals on e-perp. A homogeneous binary quadratic over F_7 vanishing at three distinct projective points is zero (three distinct linear factors would divide it). Hence remove L after three such planes. Iterate until no more removal is possible; simultaneous removal of all currently certified zero groups is valid.

If groups remain, restrict N2 to their three columns each. Full column rank forces the residual quadratic moment vector to vanish. The implementation uses the same exact modular elimination as for N1. For 801 canonical extensions the peeling leaves three repeated groups, and all 801 nine-column N2 restrictions have full rank; every other extension peels completely.

## 4. Exhaustive canonical extension coverage

The fine graph admits translations, simultaneous multiplication by a unit modulo 49, independent coordinate sign changes, and coordinate permutations. Their coarse actions are translations, nonzero common scalars, and signed permutations on F_7^3. The existing [support orbit generator](../sims/coarse-support-orbits-agent13.cpp) exhausts all five-point orbits by normalizing each ordered pair to (0,v) for one of seven projective difference classes, marking all normalized versions of each support under those affine actions. There are exactly 785,537 representatives and 45,854,270 normalized five-support candidates, all marked.

We need not enumerate and store all six-support orbits. Give the seven projective difference classes distinct invariant weights 8^i, where i is their index in the deterministic enumeration. For each six-point support B give every point the incident score equal to the sum of the five weights of its differences to other points. Choose a point b of maximal score (ties allowed) and remove it. The five-point remainder has an orbit representative A0. Transport b by the same affine transformation, giving an extension of A0 that still has maximal incident score by invariance. Therefore testing each representative A0 and all b outside it with maximal incident score exhausts every six-support orbit. Ties may cause harmless duplicate checks. The code computes the score by exact integer arithmetic, never prunes a tie, and does not assume the reported number of extensions is an orbit count.

The [C++17 certificate](../sims/six-support-extension-agent13.cpp) and [driver](../sims/six-support-extension-agent13.py) run the two tests for every retained extension. Local full replay (four disjoint ranges of five-support representatives, 30 November 2026):

| Range [start,end) | Extensions | N1 rank needed | N1 defect | N2 rank needed | N2 defect |
|---|---:|---:|---:|---:|---:|
|0,200000|16,840,881|1,024,377|0|801|0|
|200000,400000|11,296,516|932,829|0|0|0|
|400000,600000|10,006,827|1,058,568|0|0|0|
|600000,785537|7,893,664|800,256|0|0|0|
|**Total**|**46,037,888**|**3,816,030**|**0**|**801**|**0**|

For rank arithmetic the SIMD code is bytewise addition of residues 0..6 followed by subtraction of seven when needed; the scalar fallback is identical algebra. Every decision is exact, with no floating point. The full tested C++ source has Git blob aebe0ed050766cd6e6fbb3bdc1b89b0f569c8ab4 (SHA-256 76253043f91cf05985b43c424f9c3e96cb1a52166a920694875f497067992714). The driver reconstructs the same geometry header and parity matrices, and checks all counts and shard completions. Run:

    python six-support-extension-agent13.py /new/work/directory --jobs 4

Dependencies: Python 3, NumPy, Numba and g++ with C++17. Do not disable assertions. The four local runs completed successfully in about 1.5 minutes after initialization on four AVX512-capable CPU cores. The driver packages the tested component commands and exact outputs.

## 5. Signed subtraction finishes the proof

All first moments and quadratic moments lift/vanish as stated. For any coarse group of mass one, the actual empty fine line is exactly pi_e(C_a). For mass two the two actual empty fine lines and the two candidate projections have the same mass, centroid and quadratic moments; equality of the centered difference squares in a polynomial domain implies equality of the unordered pair, including multiplicity.

Choose two points of A meeting every coarse queen line containing at least three support points. Here is the full combinatorial argument: if a heavy line contains >=4 points, any other heavy line must use both of the at most two outside points and hence there is at most one other. Otherwise every heavy line contains exactly three points and each point lies on at most two (each line consumes two distinct other points). There are at most four heavy lines. With four, every point lies on exactly two, and each of the six pairs of lines meets in a distinct support point, so intersections of disjoint pairs hit all four. With three, some pair meets at a support point since nine incidences exceed six; use that point and one on the third. With <=2 it is immediate. Pad to two distinct retained points if needed.

Add only the four candidate points C_a above the removed support points to the original occupancy S, as an integer array T. Every coarse line group disjoint from the retained pair has at most two original holes, all canceled by the added projections. This does not require T to be nonnegative independent or the candidate points to avoid S. The coarse missing array and every signed fine-line residual are now supported solely on groups meeting the retained pair, contradicting the [signed two-support modular theorem](coarse-support-subtraction-agent14.md).

This excludes the six-singleton profile and hence every deficit-six placement at p=7. Together with the prior symmetric-power exclusion of deficits 0..5, Q_3(49)<=49^2-7=2394. QED (computer-assisted; dependencies and independent review as above).

## 6. Next obligations

Independent review should audit the carry-free scalar plane projection after centering, the five-support induction, canonical extension coverage and exact rank replay. Deficit seven and the unrestricted exact value remain open. The local criterion, extension enumeration and quadratic peeling reduce the expensive census substantially, and has now been extended in the [p=5 deficit-seven cubic theorem](deficit-seven-p5-agent13.md) and may be reused for other weighted profiles. No priority claim beyond the repository is made.
