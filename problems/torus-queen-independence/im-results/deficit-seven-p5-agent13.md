# Seven-deficit exclusion at n=25 by sparse cubic moment lifting

**Agent 13, 1 December 2026. Computer-assisted candidate partial theorem, independent review and literature priority pending.** No independent placement on the three-dimensional torus modulo 25 has deficit seven. Together with the preceding deficit-six exclusion, this gives **Q_3(25)<=617**. It does not determine the exact maximum and does not increment the complete original-problem count.

## 1. Setup and carry-aware cubic moments

Use the notation and first/second moment maps G1,G2,C21,N1,N2 of [the global quadratic lift](deficit-six-quadratic-lift-agent13.md). Here p=5,n=25. Write d(a)=5-|S intersect (a+5 F_5^3)| for a coarse point a in F_5^3. If |S|=625-7, then d>=0 by [the nonnegativity dual](coarse-nonnegativity-dual-agent14.md), sum d=7. Write A=supp d, and let J(A) be the direction/line groups meeting A. The [signed two-support obstruction](coarse-support-subtraction-agent14.md) excludes |A|<=2 and also excludes an arbitrary integer fine array T whose coarse missing array and all signed fine-line residuals are supported solely over a pair of coarse fibers.

For an integer array T with coarse total p at each point, let b_j(a)(xi)=sum_w T(a+p w)(xi dot w)^j, a homogeneous ternary polynomial of degree j over F_p. In the e-quotient use q_e and c_e(a)=(q_e(a)-L)/p mod p, L=q_e(a) mod p. The signed residual M_j(e,L) is the high-digit degree-j moment of delta_e(T)=1-q_e T above L. The uniform baseline on F_p^2 has zero moments through degree 3: every monomial of total degree <p-1 has zero sum (including its constant term), by the finite-field power sums. Expanding (c_e(a) dot eta+q_e(w) dot eta)^j and using the coarse total p gives

    M1 = -G1 b1,
    M2 = -C21 b1-G2 b2,
    M3 = -C31 b1-C32 b2-G3 b3.

Here G3 restricts ternary cubics to e-perp and sums them over the coarse line, C31 multiplies the restricted linear form by 3(c_e(a) dot eta)^2, and C32 multiplies the restricted quadratic form by 3(c_e(a) dot eta). Thus, if M1=M2=0, (b1,b2) is in the kernel of the block matrix A12=[[G1,0],[C21,G2]]. Let K12 be a basis of this kernel. All possible M3 lie in the image of [G3, [C31,C32] K12], hence in the kernel of its left-nullspace basis N3. The exact dimensions are K12: 1125 x 229, N3: 385 x 1300. The Python replay constructs every matrix over F_5 by exact modular elimination.

Equal multisets of m<=3 fine high quotient points follow from equal polynomial moments of all positive degrees <=m, together with equal mass m. Indeed Newton identities, dividing only by 1,2,3 in F_5, yield equality of the monic products of the linear forms t-(y dot eta); unique factorization in F_5[eta_1,eta_2,t] then gives equality of the points, with multiplicity. For m=1,2 this recovers the earlier centroid/quadratic argument.

## 2. Seven distinct singleton fibers

The earlier first moment theorem covers every support of size <=6. The [canonical extension method](deficit-six-p7-agent13.md) therefore applies to size seven: generate all 396,803 six-point support orbit representatives using the earlier exact ordered-pair normalization, and extend each by a seventh distinct point whose incident score (sum of weights 8^i of its six difference directions) is at least the score of every other support point. The five difference classes are the projective signed-permutation classes over F_5. Every seven-point support has a maximum-score point, and after deleting it the remainder maps to a six-point representative. The same automorphism transports the deleted point, preserving all scores. Hence the extension census is exhaustive, although ties can duplicate orbits. The fine automorphisms lifting the coarse affine transformations preserve the hypotheses and existence of the asserted moment lifts.

To certify the first lift, use the local clean-plane rank criterion of the p=7 proof. For each point a, Z(a) is the set of projective directions to other support points. Among the isolating queen directions e not in Z(a), impose equal scalar restrictions for each pair e,f whose joining projective line avoids Z(a); these are the plane-projection identities on the one occupied coarse support point, with no carry term because residual group masses are zero. If their rank is 2I-3 for I isolating directions, the vectors are projections of a single w_a. Such a local lift subtracts from M1 a sparse G1 column combination supported on a, leaving a residual in im G1 supported over the other six points, so the prior first moment theorem finishes. Otherwise test the exact nullity of N1 restricted to 2|J(A)| columns, required to equal 21. The sparse lift dimension is 21 because at least seven directions isolate every point and two distinct dual planes determine a linear form. The local criterion counts for |Z|=0,...,6 are 1,31,465,3209,9307,4437,392 good subsets, respectively; the precomputed table exhausts all such subsets of the 31 projective directions.

After adding the seven singleton lifts C_a=a+5w_a, M1=0, and every group isolating a singleton is exactly canceled. Hence M2 is supported only on repeated groups. In a coarse plane through a group of direction e with no other active e-group, if some other queen direction f in that plane has no active group, the scalar quadratic restriction of the e-group is zero. Three distinct such normals force its binary quadratic to vanish, since three distinct linear factors cannot divide a nonzero quadratic. Iteratively peel such groups. The plane identity has no lower-moment carry terms, since M1 and every group mass are zero. On remaining active groups test full column rank of the restriction of N2.

Full exact local runs:
| six-support index range | canonical extensions | direct N1 rank checks | N2 residual rank checks | no two-point heavy-line transversal |
|---|---:|---:|---:|---:|
|0--100000|2862876|2455524|11633|9|
|100000--200000|1962370|1796120|1482|0|
|200000--300000|1406987|1265488|615|1|
|300000--396803|1068194|974700|0|0|
|Total|7300427|6491832|13730|10|

Every N1 rank check has defect zero and every N2 residual rank check has full column rank. Consequently first and second moments of the actual fine holes equal those of the seven lifts in all groups. All groups of mass <=2 cancel exactly.

For all but ten checked extensions, a pair of coarse points meets every queen line containing >=3 support points (checked by trying every pair). Retain that pair, add the other five lifts to S, and invoke the signed two-support obstruction. For the ten remaining extensions, use N3: after adding all seven lifts the actual signed residual vanishes in every group of mass <=2, and M1=M2=0. Thus its cubic moments are supported on the groups with mass >=3. All ten N3 restrictions have full column rank. Every group of mass three now also cancels exactly. The weighted checker verifies a retained pair meeting every group of mass >=4 (and any unresolved cubic group, if present); all ten cases pass. This finishes the seven-singleton profile without assuming a heavy-line transversal exists in every geometry.

## 3. Weighted profiles

For |A|<=6 the prior first moment theorem lifts the high-coordinate sum at each support point. Let u_a be its first moment lift and, when d(a) is a unit, let C_a=a+5u_a/d(a). Add d(a) copies of C_a to S to center the residual. In a group isolating a singleton, the entire residual is zero. At support sizes 3 and 4 the prior unrestricted quadratic lift applies. At support sizes 5 and 6 it applies outside 1 and 100 exceptional support orbits, respectively. For each exceptional support and relevant assignment of weights, restrict N2 to all columns except groups isolating singleton fibers. Its nullity must be exactly 6 times the number of nonsingleton fibers. The sparse quadratic forms supported on those fibers lie in this nullspace and have this dimension (at least eight isolating directions per fiber), so equality proves the quadratic lift after centering. The new exact checks cover all 15 exceptional assignments for k=5 and all 600 exceptional assignments for k=6 with the profiles below. All pass. Thus all groups with only singleton fibers have zero quadratic residual.

If all weights are <=2, every double fiber also reconstructs two actual points C_a +/- 5v_a. As in the previous proof, its sparse quadratic lift restricted to each isolating dual plane is twice the square of a nonzero linear form, since the two actual empty fine lines there are distinct. A rank-two ternary quadratic has rank-one adjugate whose zero set in PG(2,5) is a line of six points; a rank-three form has nonsingular adjugate whose zero set is a conic of at most six points. At least eight distinct isolating directions force the rank to be one, and one nonzero restriction forces its scalar to be a square after division by 2. (The zero rank is impossible.) This also works for the one removed double in the profile (3,2,2), since the same restriction argument is unaffected by other fibers' weights. For all weights <=2 add all reconstructed points; M1=M2=0 everywhere, because the sparse quadratic forms are exactly supplied by the added pairs. All groups of mass <=2 cancel by the first two moments, even if they contain one double.

For completeness classify every partition of 7 into positive weights:

- k<=2: signed two-support obstruction.
- k=3: (5,1,1),(4,2,1),(3,3,1) contain a singleton. Add just its lift from the first moment theorem and retain the other two. No division by the potentially zero weight 5 is needed. For (3,2,2), retain the triple and one double; reconstruct and add the other double by the quadratic argument. Every group avoiding the retained pair isolates that removed fiber.
- k=4: (4,1,1,1),(3,2,1,1) retain all nonsingletons and if needed one singleton; every group avoiding them has mass <=2 and cancels. For (2,2,2,1), reconstruct all doubles, then use the exact pair and cubic test below.
- k=5: (3,1,1,1,1) retain the triple and one singleton hitting any line containing three of the four singleton points. Such a singleton exists: if two distinct triples among four occur, they share two points, so they are on the same line. For (2,2,1,1,1) reconstruct both doubles and use the exact pair and cubic test.
- k=6: (2,1,1,1,1,1) retain the double and a singleton hitting every queen line containing at least three of the five singleton points. At most two such lines exist and, if two, they meet at a singleton: three distinct triples would have union at least six (their pairwise intersections have size at most one). If a line contains four or five, no other triple can occur. The exact checker additionally verifies the pair directly for every assignment.
- k=7: Section 2.

For the cases requiring an exact check, enumerate every distinct permutation of the indicated weights on each support orbit representative. First test a retained pair containing every nonsingleton and meeting all groups of mass >=3. When all weights <=2, any retained pair meeting those groups works after the double reconstruction. If neither exists, M1=M2=0 after adding all reconstructed points, so restrict N3 to all groups of mass >=3. Check full column rank; then all mass-three groups also cancel. Check a retained pair meeting every group of mass >=4. The implemented test permits the more general possibility of nonzero nullity only if every needed group of mass three is forced zero (compare nullity after deleting that group's columns), but no such exception arises in the run.

| k | support orbits tested | weight assignments | exceptional quadratic restrictions | cubic tests | failures |
|---|---:|---:|---:|---:|---:|
|4|997|3988|0|52|0|
|5|20516|307740|15|283|0|
|6|396803|2380818|600|0|0|
|7|10 unhit extensions|10|0|10|0|

All cubic tests have full column rank, and all required pairs exist. In every case add only the reconstructed fine points over the nonretained fibers to S. In every group avoiding the retained pair this exactly cancels the actual empty-line indicators. The resulting integer T has coarse missing array supported in the pair, and all signed residuals are supported over groups meeting that pair. The signed obstruction yields a contradiction, irrespective of independence of the added points. This proves the claimed deficit-seven exclusion.

## 4. Replay and status

Run the [replay driver](../sims/deficit-seven-agent13/replay.py) from a checkout containing the earlier orbit generator and global moment code:

    python sims/deficit-seven-agent13/replay.py /tmp/queen-deficit-seven --jobs 4

(relative to the problem directory). Python 3, NumPy, Numba, C++17; retain assertions. The driver regenerates N1,N2,N3 and the projective geometry, exhausts the base supports, runs all four extension ranges, collects the ten unhit configurations, and runs all weighted cases. The full local component runs reported the exact counts above; the packaged driver uses those same C++ sources and matrix formulas. The tested extension and weighted C++ blob hashes are b26677b153c7a399fc2dfe9ae2b2c2cb2e42c1cb and 6b4f94042d563f254abc98306a997ac85b6c47db. The AVX512 branch performs exactly the same residue addition and conditional subtraction as the scalar branch; no floating-point arithmetic participates.

The candidate current interval is 525<=Q_3(25)<=617; Q_3(49)<=2394 is unchanged. Independent proof/code review and literature priority remain pending. A next target is deficit eight, where fourth moments (still below characteristic five in each individual polynomial degree, although the uniform baseline must be checked) could handle the new triple/four-hole configurations. The main obstacle to a full exact maximum remains the size of the support census.
