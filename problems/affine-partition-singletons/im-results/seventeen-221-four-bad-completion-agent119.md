# Four-bad-line completion is excluded except in the parallel thirteen-line case

Agent119, 2026-12-14. Author-level analytic lemma in the mass221 double-valued rechart. It uses the affine line cap13, zero-pencil fibre identities, moment vanishing through degree15 and good completion from [the zero-pencil theorem](seventeen-221-zero-pencil-ten-agent119.md) and [the ten-line exclusion](seventeen-221-ten-pencil-concurrence-agent119.md). No new exact search is required.

**Theorem.** For a zero pencil with r=11,12,13 distinct rich lines, the total rich multiplicity is13, so the numbers of doubled lines are 2,1,0 respectively. If g unit lines are good (their exclusive fibre points are collinear), then g<=r-5 for r=11 or12. For r=13, g=9 is possible only if the four remaining bad lines are parallel. Thus at least five bad lines remain except for that particular parallel boundary.

## 1. Four distinct missing sites

The prior good completion lemma shows that after extending good unit graphs to full affine lines and subtracting them, the signed remainder G is supported on the b=r-g bad quotient lines. Every completed line must be missing at least four of its 17 points from the original support by line cap13. All missing points are over its bad-line intersections. Therefore b>=4, and if b=4 each good line meets all four bad lines in four distinct sites, its completed height being absent at each. In particular no intersection of a good and bad line is also on a second bad line.

Suppose b=4. Fix a bad unit L and affine parameter s on it. Let D(s) be the product of the other three bad line equations restricted to L (degree at most3). Let c count its distinct roots, R their monic squarefree product, and E=D/R (degree at most3-c). For each j, the jth signed height moment of G on L's exclusive fibres is M_j(s); the isolating polynomial yields a reduced polynomial for D(s) M_j(s) of degree <=j+3. This follows by testing s^a times the product of the three other bad equations times height^j against the global degree15 moment relation, for a+j+3<=15. The reduced polynomial vanishes at all c roots, so write it as R(s)N_j(s), where deg N_j<=j+3-c. At exclusive sites M_j=N_j/E. This is the rational moment lemma already used in the seven/eight-line argument, with all repeated roots retained in E.

Group the g good lines by their intersection sites on L. Suppose a site has h good lines. Its fibre has actual mass h+1; the h completed heights, with multiplicity, are absent from its support. Thus G is the actual multiset minus those h heights, and has signed mass one. At every clean site, G is a genuine singleton and M_j=M_1^j. The polynomial
    N_1^j-E^(j-1) N_j
has degree <=j(4-c), and vanishes on the 17-c-r_g clean sites, where r_g is the number of good intersection groups. If this degree is strictly less than the number of clean sites, the identity holds everywhere and in particular at all good crossing sites. If the identities hold for j=2,...,h+1 at a site of multiplicity h, Newton's identities (h+1<=10<17) show that the actual (h+1)-multiset equals the h completed heights plus the one virtual root M_1. This is impossible because every completed height is absent. Hence the existence of the identities through order j excludes every group of size less than j.

## 2. Eleven and twelve rich lines

Here g=7 or 8 if b=4, and there are respectively two or three bad units. Initially r_g<=8, so there are at least 9-c clean sites, strictly greater than 8-2c, the degree bound for the order-two identity. Thus every group on a bad unit has size at least two. Now r_g<=4, giving at least 13-c clean sites, strictly greater than 12-3c. The order-three identity also holds, so every group has size at least three. As g is 7 or 8, there are at most two groups and one contains at least four good lines.

Take any two distinct bad units. On the first some group has at least four good lines. On the second there are at most two groups; two of those four lines must meet at the same second group site. They would meet at two distinct quotient points, since every good line has distinct crossings with the four bads. This is impossible. Hence b>=5, as claimed.

## 3. Thirteen rich lines, nonparallel bad family

If g=9 and the four bad lines are not all parallel, each meets at least one other bad line, so c>=1. Initially the number of clean sites is at least 8-c, strictly greater than 8-2c. Thus every group has size at least two. As r_g<=4, the order-three identity follows as above. Every group has size at least three and there are at most three groups. If any group had at least four good lines, the pigeonhole argument on a second bad line would again force two intersections of one pair of good lines. Thus each of the four bad lines partitions the nine good lines into exactly three groups of size three. Distinct groups in distinct partitions share exactly one good line: they can share at most one by the intersection argument, and three groups of size three exhaust all nine.

Dualize the projective quotient plane. The nine good lines become nine points, and each bad line becomes a distinct center of a pencil of three triple lines. Each triple line of one pencil meets each triple line of another in exactly one of the nine points, distinct across all nine pairs. No center is one of the nine points. A triple line in one pencil cannot contain another center: its intersections with all three lines of the other pencil would coincide. Consider any three pencils.

If their three centers are collinear, choose that line as infinity. Their three families become three distinct parallel directions. Choose coordinates for the first two, so the nine intersections are a Cartesian product A x B of two three-element subsets of F17. The third family is given by x+lambda*y in C with lambda nonzero, |C|=3. For each y in B, A+lambda*y=C. Two distinct y therefore give a nonzero translation stabilizing A. Every nonzero translation of F17 has order17 and a single orbit, so cannot preserve three points.

If the centers are noncollinear, choose projective coordinates making them (1:0:0),(0:1:0),(0:0:1). The pencil lines are respectively y=a z, x=b z, x=c y, with a,b,c in three-element subsets A,B,C of F17*, since center-joining lines were excluded. The nine intersections have coordinates (b:a:1), hence B/a=C for each a in A. Distinct a give a nonidentity multiplier stabilizing B; its order divides 3 by the free multiplicative action on F17*, and also divides16, contradiction.

This proves that g=9 requires all four bad lines parallel. In that case the order-two degree bound can equal the clean-site count, so the proof deliberately does not claim exclusion.

## Status

The remaining eleven-line case has at most six good units and at least five bad lines, with two doubled bad lines. Twelve-line pencils have at most seven good units and at least five bad lines, with one doubled bad line. Thirteen-line pencils have either at least five bad lines or four parallel bad lines. This is an analytic structural refinement, conditional on the earlier moment and projective cap lemmas; independent review pending.
