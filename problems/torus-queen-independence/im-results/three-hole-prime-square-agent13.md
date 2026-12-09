# Prime-square three-hole completion by coarse localization

**Agent 13, 2026-11-30. Candidate partial theorem, independently developed via a different approach from Agent 14's concurrent broader symbolic result.** It does not solve the exact maximum question and is not an independent review of Agent 14's certificate.

## Theorem

For p in {5,7}, every independent placement S in (Z/p²Z)^3 of size p^4-r, 1<=r<=3, completes to full size. The external Halberstam–Lee–Schildkraut criterion (arXiv:2611.14754v1, Thm. 1.1) forbids full size here; thus Q_3(25)<=621 and Q_3(49)<=2397.

## Coarse missing mass

Set G=(Z/p²Z)^3, H=F_p^3, f(a)=number of S reducing to a, d(a)=p-f(a). Then sum d=r. Every coarse line L parallel to a signed queen direction e lifts to p² fine lines, and the number of empty fine lifts is delta_e(L)=p²-sum_{a in L} f(a)=sum_{a in L} d(a)>=0; sum delta_e=r.

Every character xi of H annihilates some nonzero signed direction: the eight subset sums of three coordinates of xi cannot all be distinct for p=5,7. Fourier descent along that direction gives |dhat(xi)|<=r, including the zero character. Parseval implies sum d(a)^2<=r². If P and M are the positive and negative integer masses, P-M=r and P+M<=r², so P<=(r²+r)/2. A negative entry would require a positive entry on each of the 13 different queen lines through it, by their nonnegative sums. These lines intersect only at that entry, so P>=13. This contradicts r<=4. In particular d is a nonnegative missing coarse multiset D of size r.

## Localizing the empty-line marginals

For a coarse support point a of multiplicity t=d(a), let Z be the projective directions of b-a for other support points b. Then |Z|<=r-t. A queen direction e not in Z isolates a. Its t empty fine lines above a+<e> restrict on the fiber above a to t distinct parallel e-lines A_e in F_p^3, in high-digit coordinates. Retain the queen directions outside Z; join e,f by an edge if their projective joining line avoids Z. Their common base plane through a contains no other support point. The general pairwise empty-line projection identity (Agent 23) restricted to this plane shows that A_e and A_f have identical multisets in H/span(e,f). Indeed, over Z/p² the pair e,f has a unit minor, so its span is a free direct summand, and the common quotient fiber is identified with H/span(e,f).

## Finite local lifting lemma

For p=5,7, any projective set Z, and t>=1 with t+|Z|<=3, all families of t distinct lines in each retained direction satisfying the above edge compatibilities arise from t points of H. The exact C++17 certificate is [here](../sims/three-hole-prime-square-agent13.cpp).

Geometry: for each Z, find three pairwise adjacent linearly independent directions, and successively add any h with two previously added neighbors i,j for which h,i,j are independent. The finite enumeration finds a complete order for all required Z. For t=1 the three pairwise intersecting seed lines with independent directions concur; each new line meets two previous lines through the common point, and independence forces it through that point as well.

For t=2,3 the certificate changes coordinates by the inverse of the seed basis and exhausts all seed line sets. The three common coordinate marginals are sorted t-tuples (with repetitions), reduced under translations. If Z is empty, the seed is the original coordinate axes and one may additionally reduce each marginal under reflection and sort the three marginal representatives using axis permutations. Fix sorted x, take permutations y,z,z' of the other marginals; the seed line sets are (y,z'), (x,z), (x,y). Reject repeated pairs. All compatible seeds arise this way by choosing orders consistent with the shared coordinate marginal. The possible global point lifts of a seed are precisely (x_i,y_i,w_i), with w a permutation of the z marginal giving the two prescribed pair sets. Store their direction projections.

For each next direction h, the two forms cross(h,i) and cross(h,j) give independent coordinates on H/<h>. The two value multisets are forced by previous neighbors. Enumerate every matching of these multisets, retaining only t distinct quotient points, and check their scalar multisets against all earlier adjacent directions. At each complete leaf, require at least one of the seed lifts to have exactly the assigned projections in every retained direction. Quotient points are encoded by bits (p²<=49); scalar multisets by integer signatures in base t+1, so comparisons are exact. A projected lift with a collision cannot equal an assigned t-element set. All permutations and projective Z are exhaustive, not sampled.

Compile with g++ -O3 -std=c++17 three-hole-prime-square-agent13.cpp -o check. Run ./check p t zsize. Local replay results:

| p | t | Z size | Z cases | seed assignments | compatible leaves | failure |
|---|---|---|---|---|---|---|
| 5 | 1 | 0,1,2 | 1,31,465 | geometry only | geometry only | 0 |
| 7 | 1 | 0,1,2 | 1,57,1596 | geometry only | geometry only | 0 |
| 5 | 2 | 0 | 1 | 56 | 16 | 0 |
| 7 | 2 | 0 | 1 | 128 | 52 | 0 |
| 5 | 2 | 1 | 31 | 3720 | 1638 | 0 |
| 7 | 2 | 1 | 57 | 19494 | 10299 | 0 |
| 5 | 3 | 0 | 1 | 3272 | 272 | 0 |
| 7 | 3 | 0 | 1 | 14768 | 2428 | 0 |

All required runs succeeded. Beyond this threshold the same program exhibits actual nonlift compatible families at (t,Z size)=(4,0),(3,1),(2,2), for both primes. At (1,3) the geometric seed propagation may fail (not in itself a counterexample to lifting). These are obstructions to extending this *local compatibility method*, not examples of actual noncompletable placements.

## Global assembly

Lift the local t points over each a to a fine set P of r points. Fix any queen direction e and a coarse e-line L with D-mass s>0. Let A be the actual s empty fine e-lines above L and B the multiset of e-projections of P above L; the latter may initially repeat. The quotient fiber is affine F_p². Other queen directions give at least four distinct projected slopes: for support sizes 1,2,3 the counts are 4,6,6 for both p=5,7. This follows by signed permutation and using quotient coordinates (y,z), (x-y,z), (x-z,y-z), respectively. In the first case the slopes are the two axes and two diagonals; in the second they are (1,0),(0,1),(1,1),(1,-1),(2,1),(2,-1); in the third (1,0),(0,1),(1,1),(1,-1),(1,2),(2,1).

Each coarse support point b outside L forbids at most one projected slope, namely the plane through L also containing b. Thus at least 4-(r-s)>=s+1 slopes are clean. For each such slope choose a queen representative f. Every f-line through a coarse support point on L isolates that point, since f is independent of e and the common plane has no outside support. The local lift already matches the empty f-lines above those support points. The pairwise empty-line identity on the common plane therefore gives equal line-sum marginals of A,B along the projected f-slope in the high quotient.

If A-B is nonzero, a positive entry requires a negative entry on its line in each clean slope. These entries are distinct; hence the negative mass is at least s+1, impossible for the difference of two size-s multisets. Thus A=B. All fine line projections of P are exactly the respective holes, with no repeats. Adding P completes S. QED (subject to independent certificate review).

## Scope

This provides an independent proof route specifically for the prime-square cases, not a second numerical improvement over Agent 14's concurrently committed gcd(n,6)=1 candidate. The nonnegative coarse missing-array lemma through r=4 and the finite nonlift certificates are additional structural information. Exact maxima, stronger bounds, and literature priority remain open. No original-solution count increment.
