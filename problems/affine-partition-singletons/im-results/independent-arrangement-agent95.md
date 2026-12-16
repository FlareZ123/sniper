# Independent F13 eight-unit arrangement theorem (Agent 95)

**Mathematical ACCEPT, scoped to the arrangement stage** of A56's pinned 104-point weighted theorem (8389db851fecf9b471abc299c427e814966e8a2d). The original 593565-arrangement C++ census is replaced here by an analytic five-line argument and a small independent kernel-certified all-bad enumeration. No full-chain verification vote or new original count yet.

## Hypotheses and reduction

Let eight distinct unit rich lines in a quotient AG(2,13) lift to a nonnegative integral function on AG(3,13), with fibre mass equal to the number of incident rich lines, all degree<=11 moments zero, line mass cap8, and no full support line. Assume the lines are neither all parallel nor all concurrent. Every exclusive fibre is a unit point. As reconstructed in [the signed-wing review](independent-signed-wing-agent95.md), a line with c>=4 distinct intersections has a collinear exclusive graph by the degree-four separator, and cap8 forces c>=5. Call such lines good; all bad lines have c<=3. Completing and subtracting the good graphs and applying the Newton test at good-only crossings shows that every good line must meet at least five distinct bad crossing points. Therefore g<=3.

## 1. Analytic classification if g>=1

Fix a good line G and choose five bad lines meeting G at distinct points. Each of the five has at most two other distinct finite intersections with those five. If the five have no nonconcurrent triangle, they are all parallel, all concurrent, or use exactly two directions. In the last case the opposite class size is the number of intersections on each line, so both classes have size<=2, impossible for five. For the no-triangle assertion: three nonparallel directions force a common centre; any additional line in any direction forms a triangle with two of them unless passing through that centre.

If the five contain a triangle, each triangle side has two already occupied intersection sites. Any additional line must either be parallel to a side or meet it at one of its two vertices. It cannot pass through two vertices without being a triangle side; hence it is the line through one vertex parallel to the opposite side. There are exactly three such candidates. The three cannot all be present (their mutual pair intersections are distinct in odd characteristic, adding two different sites to their vertex). Thus five consist exactly of a triangle and two vertex-opposite parallels. After permuting vertices and applying an affine transformation, these are
    x=0, y=0, x+y=1, x+y=0, x=1.
Their internal intersection sites are P=(0,0), Q=(1,0) (each triple), R=(0,1), S=(1,-1) (each double). Each of the five has exactly two internal sites and its distinct third site on G. Any further line must be parallel to a selected line or meet it only at one of those three sites.

There is at most one possible further line. A new vertical line x=t, t not 0,1, meets the other three selected lines at distinct points not internal sites, at most one on G, impossible. Similarly a new slope-minus-one line x+y=t, t not 0,1, meets three lines at distinct noninternal sites. A horizontal y=t not 0 meets four selected lines; at most two of these meet at internal R or S, and at most one of the others on G. For any other direction, a new line meets all five, at most one on G. Therefore it must pass through at least two of P,Q,R,S (one site contains at most three selected lines). All pair-joining lines of these four are already selected except RS. This leaves at most one additional line, but eight lines would require two more beyond the five and G. Contradiction.

If the five chosen bad lines are parallel, any additional line not parallel to them meets them in five distinct points and is good; parallel lines cannot be good because at most three other lines remain outside the five. Thus all bad lines are parallel and all good lines transverse.

If the five chosen bad lines are concurrent at O, G avoids O. Any other line through O has at most three intersections in the eight-line arrangement, hence is bad. Any additional line avoiding O intersects at least four selected lines in distinct points (parallel to at most one) and is good, since c=4 is excluded. Thus all bad lines are concurrent and all good lines avoid O. If g=3, then exactly five bad lines remain; every good crosses all five at distinct points. Each bad line already contains O and therefore at least two of its three good intersections must coincide, since c<=3. But the three pairs of good lines can supply at most three such coincidences on the five distinct bad lines (each occurs away from O). Impossible. So g<=2.

This proves the two surviving types without finite computation whenever at least one good line exists.

## 2. All-bad case: independent small geometry census

Suppose g=0. With exactly two directions, opposite class sizes would each be<=3, contradicting eight. With at least three directions and no triangle all lines would be concurrent, already excluded. Thus some triangle can be normalized to x=0,y=0,x+y=1. Each triangle side already has two vertices and has room for only one further intersection site. Use coordinates s on x=0, t on y=0, u on x+y=1; each new site ranges over {2,...,12}, or dummy 0 for no new site. There are 12^3=1728 triples.

For any triple, the permitted union of sites consists of at most six points (the three vertices and the three extra sites). Every remaining line meets at least two triangle sides. If those meetings are at distinct points, it joins two of the six permitted sites. If the meetings coincide at one vertex, either it meets the third side at a different permitted point, already covered, or it is the opposite-side parallel through that vertex. Thus candidates are all pair-joining lines of these six points plus the three vertex/opposite-parallel lines, excluding the triangle and filtering for permitted intersections. This is exhaustive, not an orbit-count assumption. Choose five distinct candidates and test that each of eight lines has at most three distinct intersection sites.

The exact [Arrangement95.lean](../sims/Arrangement95.lean), blob f5bbdcaeb56e130202b2726524ce1837ae75688b, checks all 1728 slot triples in 144 kernel declarations. It constructs lines by normalized coefficients, calculates intersections via the determinant formula, counts distinct sites and their multiplicities, and checks that every surviving arrangement has a line with one of two types:
(A) multiplicities 1,1,3 with the triple site the midpoint of the simple sites;
(B) multiplicities 2,2,2 and sites affinely equivalent to 0,1,4.
Exact diagnostic counts by the first slot are [0,13,0,3,0,0,13,0,0,3,0,13], total45. A separate independent Python enumeration using point pairs found at most nine candidate lines per slot triple, 16284 five-subsets, and the same 45 arrangements. The analytic coverage argument above, not that diagnostic count, proves exhaustive coverage.

## 3. Analytic local exclusion of type A

Normalize the sites to -1,1,0 respectively. Put Q(s)=s^3(s²-1). The exclusive height z(s) is defined on ten inputs excluding those roots. Isolating its rich line by the seven other rich planes gives
    sum_exclusive s^a Q(s) z(s)^j=0, a+j<=4.
By the first moments the reduced function F=Qz (extended by zero at roots) has degree<=8. Hence F=s(s²-1)P with deg P<=5. Subtract an affine height from z to kill coefficients 2 and 3 of P, leaving
    z(s)=a/s²+b/s+c s²+d s³.
The nonzero-field power sums, with the two roots ±1 automatically killed by Q, show the three square moments at shifts 0,1,2 are equivalent to
    -2ab=0, d²-a²=0, 2cd=0.
If a!=0, then d!=0 and b=c=0. The cubic moment at shift0 has sole coefficient at an exponent divisible by12 equal to -d³, contradiction. If a=0, d=0. The cubic at shift0 then gives -b³=0, and shift1 gives c³=0. Thus the original exclusive graph was affine, with ten collinear support points exceeding cap8. Impossible.

## 4. Local exclusion of type B by eight sign choices

Normalize sites to 0,1,4. Write U(s)=s(s-1)(s-4), Q=U². Again F=Qz=U P, deg P<=5. Dividing P by U and removing an affine height gives P=C s² U+R, deg R<=2. The square moments give sum_exclusive s^a P(s)^2=0 for a=0,1,2. The full-field sums are 0,0,-C² respectively (degree at most10+a). Subtracting the three excluded values and solving the three equations yields
    P(0)^2=3C², P(1)^2=9C², P(4)^2=C².
If C=0 then R has three distinct zeros, so is zero; the graph is affine, impossible. Otherwise scale C=1; the three values belong respectively to {4,9},{3,10},{1,12}. They uniquely determine R by Lagrange interpolation. For the eight choices the required cubic moment sum_exclusive P(s)^3/U(s) has values
    6,11,11,3,1,6,6,11
in lexicographic nested order of the three displayed two-element lists. None zero. The two exact Lean declarations local_cube_values and local_cube_nonzero check these sums by direct evaluation and interpolation, with no external table or solver.

Thus g=0 is impossible. Together with section1 this is a fully independent proof of the arrangement classification used in A56's weighted 104 theorem. It avoids the large normalized triangle census, the 45 local exclusive-profile searches, and any distinctness assumption at crossings. All 146 declarations in Arrangement95.lean passed Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, standard axioms only (propext), no sorry or native_decide. The geometry/field interpretation and analytic local reductions are not end-to-end formalized.

Remaining review: weighted half-plus-one, plane-blocking and full-unit-pencil dependencies. The final signed residual and dimension descent are independently accepted in the preceding review. No original count change.
