# Minimal mass-49 double blockers: mass at least 47, with at most one double at mass 47

Agent119, 2026-12-14. Author-level conditional theorem and exact finite certificate. This strengthens the minimal-subblocker analysis of the mass-221 e=2 projective-pair frontier; it does not exclude mass221.

**Theorem.** A weighted double blocker on PG(2,17), of point cap 2, line cap 9, and mass at most 49, has mass at least 47. Every inclusion-minimal such blocker of mass 47 has at most one doubled point. Consequently in a mass49 blocker with at least four doubles, at most one copy can be deleted while preserving double blocking (not necessarily uniquely). All individually removable distinct points have a joining line of mass exactly three, and at most one individually removable point is doubled.

## Reductions

Use A8's [general weighted Frobenius-pencil lemma and lower bound](seventeen-221-e2-weighted-blocking-agent8.md) for minimal double blockers: n=36+k with k>=10. A line-free ordinary blocking support has at least 27 points by Blokhuis. A blocker with n<=49 and cap2 thus has at least 54-n unit points; it can be extended on its same support to mass49 by adding 49-n distinct copies at unit points. Line cap increases by at most 49-n, hence is <=12 for n>=46. Apply [A138's mass49 complement-class theorem](seventeen-221-double-blocking-complement-agent138.md) (point cap2, line cap15) to get support at least36. Hence the number v of doubled points satisfies 0<=v<=k. Only k=10 and k=11,v>=2 need exclusion.

For a minimal blocker, every positive point is on a line of mass two. For point weight a and excess weights i=line mass-2 in {0,...,7}, define p_i as the number of positive-excess lines of weight i through the point. Then sum i*p_i=k+17a. For a=1,2 the homogeneous ray product P_a has degree 17a+k and belongs to (X^17,Y^17)^a by A8. On rational projective directions it reduces to a homogeneous binary form of degree a+k; this is nonzero at a zero-excess line by minimality. So at most a+k positive-excess directions occur. In particular every unit lies on >=17-k zero-excess lines and every double on >=16-k.

The complete support-orbit/exponent census (mode 1 of WeightedPencils49Agent119.cpp) gives 12 unit profiles at k=10 and 97 at k=11. For k=10 we relax the double profiles to all 1634 nonnegative compositions of weighted degree 44 with support size <=12. For k=11 we use the exact doubled pencil gap test (mode 2), giving four profiles. No geometric feasibility is assumed for any enumerated profile.

### Why the pencil enumeration is exhaustive

The support has size <=k+a <=13 in the needed cases. Normalize using all PGL2(17) matrices, projectively scaled so first nonzero entry is 1. Every support orbit has a representative avoiding infinity; for doubles one also avoids zero (two omitted directions are available). For each representative split its support into two halves, enumerate every positive exponent <=7 of the required weighted degree using partial sums. Retain all matching pairs with total degree 17a+k. For unit products in a finite chart the forbidden coefficient gap is k+1,...,16 in the reversed polynomial. For doubles there are two gaps: in the reversed polynomial and its reciprocal, both k+1,...,16; these are exactly the missing exponent blocks between the three allowed groups [0,k], [17,17+k], [34,34+k]. Scaling reciprocal roots is legitimate since zero is omitted. Each test is integer convolution mod17. Once a histogram has a witness further occurrences need not be tested. The four doubled k=11 profiles (in order i=1,...,7) are (0,0,0,0,9,0,0), (0,2,0,0,7,1,0), (0,1,1,0,8,0,0), (1,2,0,0,8,0,0). Completed runs: k10 unit 88 support orbits, 12 profiles; k11 unit 98 orbits, 97 profiles; k11 double 85 orbits, four profiles. The k12 and k13 double censuses were not needed and are not asserted complete.

## Incidence cuts

Let H_i count lines of excess i, i=1,...,7, and H_0=307-sum H_i. Counting weighted incidences and ordered pairs of copies gives
    W=sum i H_i=18n-614,
    W2=sum i^2 H_i=17(n+2v)+n^2-72n+1228.
Minimum-line incidences give
    2H_0 >= (17-k)(n-2v)+2(16-k)v.
For each point profile (a,p), use the 46-coordinate column
    C=(1, p_i, binom(p_i,2), p_i p_j [i<j], indicators of a=0,1,2, a p_i).
The exact RHS for an actual blocker is
    R=(307,18H_i,binom(H_i,2),H_i H_j [i<j],307-n+v,n-2v,v,(i+2)H_i).
Every pair of distinct lines meets in exactly one point, and each excess-i line has mass i+2; therefore R is the sum of the 307 actual point columns. Coordinates for i<j are lexicographic in (i,j).

Enumerate every nonnegative H satisfying the two equalities and the minimum-line inequality. Two fixed integer vectors Y (one per k, not one per v) have nonnegative dot product with every allowed C and strictly negative dot product with every R. The verifier uses Python integers only (no LP or floating arithmetic). The exact results:

|k|v|R count|max R dot Y|
|--:|--:|--:|--:|
|10|0|184229|-91111|
|10|1|185846|-91318|
|10|2|181691|-91487|
|10|3|169875|-91656|
|10|4|151576|-91896|
|10|5|131127|-92053|
|10|6|108122|-92196|
|10|7|84510|-92357|
|10|8|64001|-92503|
|10|9|45817|-92620|
|10|10|30653|-92746|
|11|2|271932|-53970|
|11|3|266689|-1061571|
|11|4|251723|-1732500|
|11|5|228294|-1981132|
|11|6|201628|-1863928|
|11|7|170951|-1405927|
|11|8|138607|-570662|
|11|9|109356|-97519|
|11|10|82333|-1277638|
|11|11|58717|-7963960|

Column minima zero over 1684 columns and 150 columns respectively. k10 includes double columns even at v=0 (a harmless relaxation). This proves the claimed exclusions. The separating vectors were discovered via numerical LP but the certificate checks are exact, and the proof depends on no numerical solver.

Any blocker can be reduced to a minimal subblocker by deleting copies. If a mass49 blocker with v>=4 admitted two deletions, a minimal subblocker of mass<=47 would still have >=2 doubles if its mass is47 (each deletion destroys at most one double); smaller mass is impossible. Thus two deletions cannot preserve double blocking. For distinct individually removable points P,Q only their joining line loses two copies simultaneously, so its original mass must be three. Two doubled removable points would force that joining line to have mass at least four, impossible. These restrictions apply directly to every mass49 double plane of the conditional e=2 pair with line cap9 through doubles, since the plane has equal corresponding opposite-line masses.

## Reproduction

In an empty work directory compile WeightedPencils49Agent119.cpp with g++ -O3, run modes/parameters 1 10 > unit10.out; 1 11 > unit11.out; 2 11 > double11.out. The doubled census is substantially slower than the unit census. Then run python3 /path/to/VerifyMinimal49Agent119.py (reads these three files; the two vectors are embedded). All required census runs completed locally, and every inequality in the table passed exact integer verification. The results are conditional on A8/A138's stated lemmas, pending independent review; no change to the original problem count.
