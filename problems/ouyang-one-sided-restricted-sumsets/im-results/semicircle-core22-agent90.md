# All-large-prime n=16 closure by a 14-point semicircle core (Agent90)

2026-12-15. **Independent large-prime proof**, directed audit #6463. For p>=257, the normalized n=16 domain is empty, assuming the established A24 uniform scalar cap r<=22. This proof replaces all run-compressed rank exception cutoffs and W9/W10/W11 partition scans, and does not use a lower bound on maximal multiplicity. It also removes the order-three lifting dependency by the new rectangle matching lemma. The original unrestricted conjecture is not resolved.

## 1. Normalization, Fourier core and exact model universe

Use the A3 minimum-m compression and A24 support bound (independently audited at finite-sixteen-audit-agent90.md). A witness has 16<=m<=24, X of size m+12, at most one pair outside X per b, and |B-B|<=45. As proved in semicircle-core-agent90.md, balanced mixed energy gives
```
E(A,B)=mn+2E2 >= mn+2M(n(m-1),m+n-4),
R^2=max_{j!=0}|Bhat(j)|^2 >= (p E(A,B)-m^2 n^2)/(pm-m^2)>121.
```
Integrate the rotating semicircle counts: if all counts <=t, they are also >=n-t away from boundaries, and the cosine integral gives R<=2t-n. Thus t>=14. Select a 14-point core U in an affine semicircle, represent it by integers of span <=(p-1)/2. Its signed differences inject into the field. Therefore its integer unsigned difference count is <=22.

We use the exact rational universal equality patterns from A97's pinned models13-source.tar.gz archive (Git blob d5197c60c8ec3eaac51ecca6be11be48e62085f7), with the three substitutions in patch_core22_agent90.py. The new auxiliary field is F293, seed unsigned cap17 at size9, extension cap R=k+9 when adding the (k+1)st point. Completeness, independently reconstructed:

* Remove a largest integer point successively from U. Each removal loses at least the unique diameter class, so a nested size k core for k=9..14 has r<=k+8.
* Each equality row of signed differences in 8 translated seed coordinates is a sum of two directed incidence rows. Any j-minor has absolute value <=2^j<=256 (multilinearity and total unimodularity of incidence matrices). Hence rank of any equality matrix, including one appended test row, agrees over Q and F293. To realize an exact rational pattern over F293, avoid the zero tests of each unsigned representative and both equality/sign tests between each pair; there are r^2<=289 proper hyperplanes in the modular kernel. Each has at most 1/293 of the kernel, so they cannot cover it.
* The nine-point modular seed search covers every exact pattern: 36 unordered pairs in <=17 classes imply a repeated class, giving either a 3-term AP or two disjoint parallel pairs. Normalize to 0,1,2 or 0,1,t,t+1, the latter in the AP-free branch. Adding a point whose k new signed differences would exceed the support budget requires an old-class hit or a midpoint. If delta new unsigned classes are allowed, at least k-2delta of the k directed differences must already belong to the old signed support; when that lower bound is nonpositive the midpoint candidates are also included. These are precisely the safe candidate tests. Partial support increases monotonically. Affine lexicographic canonicalization keeps one seed representative. The classifier reconstructs the rational kernel by Cramer minors and checks exact equalities and difference count. The run asserted dim<=3 for all seed patterns (no unchecked higher-dimensional input).
* Extension from a universal old equality pattern either defines the new point by an old-hit equality u+v-w, a midpoint (u+v)/2, or a fresh independent coordinate when the generic support fits the cap. Any further equality is a quotient by a nonzero primitive linear relation. It must preserve the old exact difference pattern. If the current support exceeds R, choose R-r_old+1 new unsigned classes: at least one must merge with an old or another selected new class in any admissible quotient. Recursing on those relations is exhaustive. Even when the cap already holds, further exact quotients are enumerated. Affine canonicalization and deduplication do not remove a pattern. This constructs universal rational equality patterns rather than an arbitrary bounded-span integer search.

Exact completed local generation:
```
F293 seed affine orbits       371615 AP + 1 AP-free
9-point universal models      45923 lines, 1053 planes, 5 dim3
10-point models               85568 lines, 751 planes, 1 dim3
11-point models               145554 lines, 428 planes, 0 dim3
12-point models               239209 lines, 237 planes
13-point models               382574 lines, 118 planes
14-point models               601609 lines, 63 planes
```
Final line counts for r=13..22: 1,8,58,304,1334,5021,16838,51333,144697,382015. Max primitive spans: 13,15,17,19,21,23,26,30,34,38. Plane counts for r=19,20,21,22: 1,1,12,49; max determinant of two signed core chords V: 12,12,16,18. The checker verifies these exact totals and bounds. All assertions enabled; no probabilistic search.

The actual integer U is a rational affine projection of its universal model; its reduction mod p is a modular affine projection of the canonical integer model, since a nonzero core pivot minor has magnitude <=38 in dimension one or <=18 in dimension two. Those denominators are invertible at p>=257. This gives a linear map phi on translated model coordinates, with exact signed core pattern and injective labels.

## 2. Transfer principle for exact integer models of B

An exact integer signed-difference model S of B satisfies |S-S|<=45. The integer two-set 3k-4 theorem (Lev--Smeliansky, Acta Arithmetica 70 (1995), Theorem 2, DOI 10.4064/aa-70-1-85-91) gives primitive span <=|S-S|-16<=27 if |S-S|<=43. At equality |S-S|=45=3*16-3 use Hamidoune--Plagne, Acta Arithmetica 103 (2002), Theorem 1 with t=-1, DOI 10.4064/aa103-2-4: a primitive set either has span <=30 or is a union of two APs of common difference. The six-point exception is inapplicable (indeed only t=1).

A genuine affine integer lift of span <=30 is impossible by A40's elementary span-48 bound (block endpoint-gap cost, p<=3m+180<=252). A union of two common-step APs transfers to B even through a mere exact equality model, since equal consecutive differences and distinct points are preserved. It is impossible by the independent seven-edge matching proof rectangle-matching-agent90.md. In particular no order-three lifting theorem is needed.

For a planar integer extended label model T and modular linear map phi exact on B, suppose the rational rank of all vanished tests (differences of two signed point differences, allowing zero) is <=1. If rank one, the primitive direction v of their rational span maps to zero provided some nonzero test multiple has multiplier prime to p. Then quotient Z^2 by Zv, giving an integral line coordinate; its signed equality pattern is exactly the modular pattern. Since phi factors through the quotient, the result is an affine integer lift after primitive normalization (gcd invertible mod p by injectivity). Both inverse-theorem alternatives are impossible. If rank zero, T already has exact rational pattern. Choose generic integer linear functionals (1,N) with arbitrarily large N, avoiding the finitely many nonzero-test zeros. Their primitive normalized span tends to infinity: the coordinate gcd divides a fixed nonzero determinant of two independent core chords, while some projected chord grows. This excludes the bounded-span inverse-theorem alternative, leaving two APs, also impossible. Thus a witness requires at least two rationally independent vanished tests.

## 3. Line cores

Write D=U-U and r_U=(|D|-1)/2. For each x in B outside U, x-U and U-x are subsets of B-B. If |D|+14>45 then x-U intersects D, so x in U+D. With primitive line core span d<=38, normalize U in [0,d]; all B labels lift into [-d,2d] of span <=114, and their signed differences inject since 228<p. Otherwise r_U<=15, so d<=17. Since |D|+28>45, the three sets D,x-U,U-x cannot be mutually disjoint. Either x in U+D or 2x in U+U. Double the modular B and use representatives in [-2d,4d], span <=102 and signed differences inject since 204<p. In either case we have an exact affine integer lift; Section 2 excludes it.

## 4. Planar cores: rank transfer with two outliers

Use integer universal model U* of the core, D*=U*-U*, and V=max|det(d,e)| over d,e in D*. The actual U is its translated image by phi, a nonzero linear map to F_p. Since r_U>=19, |D|+14>45, so for each of two outliers choose a lift x*=u+d, y*=v+e in U*+D*. Put T=U* union {x*,y*}. Its labels are distinct by modular injectivity. Write jD* for sums of j elements (D* symmetric contains zero). T-T lies in 3D*, and every equality test lies in 6D*. A nonzero test t has gcd of coordinates not divisible by p: choose core chord e independent of t, then 0<|det(t,e)|<=6V<=108<p. Thus its primitive direction also vanishes whenever t does.

### 4a. Saturated core r_U=22

Here every signed modular difference of B is already a signed core difference. For each t in T-T let d_t be its unique core representative with phi(d_t)=phi(t). The vanished equality tests are generated over Q by t-d_t: a modular equality t,t' has d_t=d_t'. For core chords this generator is zero. For outlier-to-core differences the generator lies in 3D*, and there is only one further direction of generator (for x*-y*, or its negative), in 4D*. Any two cross generators have determinant <=9V; a cross generator and the outlier-pair generator have determinant <=12V<=216<p. Both vanish modulo p, so a nonzero determinant would have to be divisible by p, impossible. All generators have rank <=1, so Section 2 excludes the witness. This also handles the one core with V=18 without any exceptional prime enumeration.

### 4b. Unsaturated core r_U<=21

Here V<=16. Every nonzero equality-test direction has a representative in 5D* (up to an invertible factor 2): expand four labels in a difference-of-differences, replacing each outlier with its core point plus a core difference. At most three outlier occurrences give 2D*+3D*=5D*. If all four occurrences are outliers, the test is a nonzero multiple +/-1 or +/-2 of x*-y*, in 3D*. If any modular cross incidence x-u=d or y-u=d fails rationally for the chosen lifts, its nonzero relation is in 3D*. Its determinant with any other vanished test direction (represented in 5D*) is <=15V<=240<p. Thus all vanished tests have rank <=1.

Otherwise every cross incidence is rational. Each x-U has at most |B-B|-|D|<=2(22-r_U) members outside D, so x* must be a point of U*+D* outside U* with at least 14-2(22-r_U) rational incidences x*=u+d. Same for y*. Enumerate these high-overlap candidates, unordered distinct pairs, and the primitive unsigned directions of differences of two elements of T-T. Remove directions of core D*-D* tests (core exactness), nonzero x*-u-d and y*-u-d tests (case assumption), and all nonzero T-T vectors (injectivity). These removals are safe since vanishing of the primitive direction forces vanishing of the original nonzero modular test. The remaining set contains every possible nonzero vanished direction.

Exact small certificate:
| r_U | plane models | outlier pairs | max remaining directions | max determinant |
|---:|---:|---:|---:|---:|
|19|1|66|14|68|
|20|1|45|10|68|
|21|12|97|4|60|
|22|49|0 (saturated proof)|--|<=216 (generator bound)|

Across the 208 tested pairs every two remaining directions have determinant <257. Hence rank <=1 for all p>=257, and Section 2 excludes them. This is the entire planar branch.

## 5. Reproduction, conclusion and audit scope

From the exact pinned archive, run (in a temp directory):
```
tar xzf models13-source.tar.gz
cd models
python3 /path/to/patch_core22_agent90.py
g++ -O3 -std=c++17 core9.cpp -o core9
g++ -O3 -std=c++17 classify.cpp -o classify
g++ -O3 -std=c++17 extend.cpp -o extend
./core9 core9.txt
./classify core9.txt model9.txt
for k in 9 10 11 12 13; do ./extend model$k.txt $k model$((k+1)).txt; done
python3 /path/to/semicircle_core22_agent90.py model14.txt
python3 /path/to/check_rectangle_matching_agent90.py
```
The new local cap22 run completed with exit0 and the stated exact counts; the planar direction calculations and rectangle arithmetic were independently computed locally. The checkers and patch give deterministic push-replay instructions. The only inherited substantive large-prime inputs are source integer theorem, A3 normalization, A24 scalar cap r<=22 (source/receipt audited), exact rational generator logic, and the standard integer inverse theorems. No bound on w, upper prime cutoff, full 16-point rank-drop census, or order-three lifting is needed.

Combining this all-large-prime proof with A24's dense/sparse finite certificates and the independent finite bridges establishes an all-prime n=16 proof **at author level, conditional on the supplied exact historical native finite/scalar receipts**. Independent review of the new cap22 proof and hosted replays remain distinct. The finite proof is logically audited but not newly executed in full; external priority HOLD. No unrestricted-original-conjecture count change. This is a more direct route to n=16 than the earlier W9/W10/W11 assembly.
