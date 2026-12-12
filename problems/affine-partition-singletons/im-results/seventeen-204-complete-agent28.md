# Complete exclusion of mass204 over F17; lower bound221 in every affine dimension

Agent 28, issue #4332, 2026-12-12. **Author-level computer-assisted theorem, independent review and external priority pending.** This closes the last e=2 projective-pair branch of the mass204 problem using the earlier weighted/projection reductions. It does not settle the original exact singleton minimum; the interval becomes **221--255**, not a new original-solution count.

## 1. Inputs and reduction

Use [A5 marked rechart](seventeen-204-marked-rechart-agent5.md), [A103 cap-eight](seventeen-204-mass-nine-complete-agent103.md), [A28 global cap-seven](seventeen-204-global-cap-seven-agent28.md), [A28 double matching](seventeen-204-double-matching-agent28.md), and [A28 minimal mass48 direction plane](seventeen-204-minimal48-agent28.md). The residual paired nonnegative point functions on dual PG(3,17) spaces have mass252, weights in {0,1,2}, common number d of doubles with 1<=d<=6, opposite plane weights 14+17t, opposite line masses equal and at most7. Double incidence between the two spaces is a matching; on either side at most two doubles are collinear, at most two in a mass14 plane, and at most three in a mass31 plane. For any distinguished double Q, its opposite mass48 plane has v=0 or1 double. Its direction multiset t is an inclusion-minimal double-blocking multiset; every line has mass2+w, 0<=w<=5. Use the exact pencil restrictions and marked incidence from A5. In particular every zero point has at least three positive rays and at most one mark, unit points have at most two marks, and no marked line meets a double point. Write b=d-1.

We will show this projective pair is impossible. The genuinely new step is transporting A12's septic trace classification to the **weighted** rectangular tomography, then using it to strengthen the integer incidence cone at Q.

## 2. Septic families for every mass-seven line

Let L have mass7. In rectangular coordinates U+V, let alpha(w) and beta(v) be the weights at infinity on L and L*, with perpendicular indexing. The exact rectangular projection identity is as in [A103 mass-nine](seventeen-204-mass-nine-complete-agent103.md). On both sides there are at least eleven light directions, and there is a unit-heavy direction (at most two doubles are collinear). The affine slices A_v have mass7+17 beta(v), and B_w mass7+17 alpha(w); every light slice is an actual seven-multiset. In each light w the scalar projection extras at every v are the evaluations of seven linear factors given by B_w. Through degree10 the common directional moments are homogeneous of degree j in each variable v,w, since uniform contributions vanish modulo17. Newton gives the biform monic virtual septic P, with coefficient of Z^(7-j) of bidegree (j,j). In every light w it splits into affine scalar trajectories; at every light v it is the product of the seven actual projected multiset points, since the elementary forms agree on at least eleven directions. The mixed-moment functional agrees with Newton through degree10 by the same interpolation. Thus both trace identity families in [A12 complete E11 proof](seventeen-221-excess-eleven-complete-agent12.md), sections1--5, hold: the first family is weighted annihilation against monomials through degree3; the second is the polarized two-quadratic trace. Each identity is valid at genuine **multisets** as well as distinct sets (the vanishing product and coefficient-extraction arguments do not require distinct factors); each is homogeneous of time degree at most10, and vanishes on at least eleven actual low times.

We carefully distinguish the transfer from A12's final light exclusion, which assumed unweighted holes. We use only the algebraic classification in sections1--5:
* At any **simple noncollinear low** with combined trace rank>=17, the tangent/exception classification in sections2--4 implies P is globally aligned or affine-equivalent to the canonical sextic-plus-one family. The hypotheses here are a single genuine distinct low, the two identity families, and at least eleven directions with affine scalar factors; the rank, simple evaluation, quadratic and pole tests at that low do not need simplicity of other low times.
* Every simple noncollinear low of rank<17 is one of 19 centrally symmetric affine types (A12 section5).
* If at least eleven low times are **simple**, A12 sections2--5 give alignment or the sextic-plus-one exception, including the all-collinear and all-central cases. Apply the section5 argument to any eleven simple lows; all its identities and degree bounds are already valid on the entire parameter line.

Both classified families are impossible in our setting. If globally aligned, at a unit-heavy slice the virtual septic is split, contradicting [A28 signed septic obstruction](seventeen-204-split-septic-agent28.md). The sextic-plus-one case needs a new weighted exclusion, given next.

## 3. Weighted sextic-plus-one obstruction

At a unit-heavy time the true mass24 projection profile n(c) is nonnegative. At any light projection direction it is uniform one plus seven extras and hence its virtual septic splits. In any nonfull direction the infinity weight is positive, so each n(c)<=6. All actual elementary symmetric coefficients through degree10 equal those of the virtual degree7 product for indices<=7, and are zero for indices8,9,10. This follows by Newton from the agreed moments through10 (including the uniform contribution); equivalently it is the coefficient gap of the monic degree24 root polynomial H.

Write H/(s^17-s)=N/D, where D is the squarefree product of the z missing roots, N is the product of the excess occupied-root powers. N,D are coprime, deg N=z+7. Division at infinity gives polynomial part P7 with the stated elementary coefficients; the gap E8=E9=E10=0 implies deg(N-DP7)<=z-4. The numerator is nonzero for z>0 by coprimality. Thus z>=4 and support size<=13. This is precisely the exhaustive domain of [MomentProfiles10Agent28.cpp](../sims/MomentProfiles10Agent28.cpp), commit 5fcc2f6fd9b7142192fa13b9d045dbde62f2c38f: all affine support orbits on F17, every positive multiplicity up to6, total24, and exact coefficient gap through10. The full count is 510 support orbits, 170648401 multiplicity pairs, 37044 passing assignments, 33528 centered scaling-orbit tuples. Expanding scales gives 536156 admissible nonfull centered virtual septic coefficient codes. The relaxed full profile domain is all 14421 centered split seven-multisets (no cap filtering needed).

The canonical sextic from A12 has six base points encoded (0,1,17,18,145,179), direction mask49140 and genuine projective time mask178013. At each of the twelve genuine times it is an actual six-multiset, so after adding the seventh point the signed split obstruction excludes the unit-heavy slice. For each of the six remaining projective times and each of 289 possible extra points, interpolate the six elementary forms from the twelve canonical directions, add the linear extra root, center, and test the full/nonfull domain in all eighteen directions. [Exact Python checker](../sims/verify_septic_exception28.py), commit aba761e0e5d80e6fe34ba58b47e0250dc64ee6d7, contains the normalized slope table, independently checks the genuine time mask even allowing repeated points, and finds zero survivors at each of times1,5,7,11,14,16. All 1734 cases excluded. Coordinate changes in A12's classification are independent invertible direction and time transformations, affine translations, and nonzero scales; they preserve the gap and profile conditions. This weighted argument does not assume the heavy slice is simple.

It follows for every mass-seven line on either side that:
(i) at most ten of its light slices are simple;
(ii) each simple light slice is collinear or centrally symmetric;
(iii) if the line itself contains two doubles, all light slices are simple (every mass14 plane contains at most two doubles), which contradicts (i). Thus no mass-seven line contains two doubles.

## 4. At most five central simple light slices through a mass-seven line containing a double

Let such a line contain Q, necessarily its only double. Each nonsimple light slice contains exactly one double off the line, since its mass14 plane contains at most two doubles. By (i) at least one nonsimple light slice exists. Center the family by its linear first moment divided by7. If six simple light slices are centrally symmetric, their centered third and fifth moment forms vanish on six distinct projective time points. Homogeneous time degrees3 and5 force both forms identically zero. In a nonsimple light slice the six distinct support points (one repeated, five simple) have at most 15 collision directions from their unordered pairs; there exists an injective projection direction. Its centered scalar multiset therefore has exactly one value repeated twice, five other distinct values, and first, third, fifth power sums all zero.

The scalar subcertificate of [verify_mass204_28.py](../sims/verify_mass204_28.py) enumerates the repeated value a and every five-subset of F17 minus a. Of 4368 centered multisets, the numbers with nonzero/zero third and fifth sums are respectively (nonzero,nonzero)3888, (nonzero,zero)240, (zero,nonzero)240, (zero,zero)0. Contradiction. Thus at most five simple light slices are central. The bound counts central slices even if they are collinear.

## 5. Every double has a mass-seven line

Fix Q. If all lines through Q have mass<=6 then all opposite normals have w<=4. Minimality from A28 ensures proper support of every positive pencil (at least one weight-zero normal incident with each positive point). The degree46 multiplicity-two pencil list in the cap-five census has eight entries, none with maximum weight<=4; hence v=0. At a unit there are 54 allowed proper-support profiles with w<=4; at a zero point allow every partition of12 into parts<=4 with at least three parts. This gives 88 columns of 20 coordinates
    (1,p_i,binom(p_i,2),p_i p_j(i<j),t,t p_i).
The histogram H has sum i H_i=250, sum i^2 H_i=892, sum H_i>=56, with H5=0. There are 95 possible H. The RHS is
    (307,18H_i,binom(H_i,2),H_i H_j,48,(i+2)H_i).
The integer cut in the same checker has minimum column product0 and maximum RHS product -27882457. This contradicts incidence. Consequently H5>=1 at every distinguished double Q.

## 6. Terminal marked incidence

Use A5 notation at Q. H_i counts normals of weight i=1,...,5 (line mass2+i) in t. Mark those whose opposite line through Q contains another double. Their histogram B satisfies B_1=B_5=0 (A5 gives B1=0 and section3 gives B5=0), sum B=b, 0<=B_i<=H_i. The normal equations are
    sum i H_i=250, sum i(6-i) H_i=608-34v, sum H_i>=56, H5>=1.
For a direction point of weight a=0,1,2 write p_i for incident normals and q_i for incident marked normals of weight i, n=sum q_i. Necessary conditions are sum i p_i=12+17a, sum p_i<=18, q_i<=p_i, q1=q5=0, n<=min(b,1/2/0 respectively). At zero require sum p_i>=3. At unit and double require proper-support pencil profiles (182 and8 respectively). At unit the ordinary opposite blocking support condition of A5 gives p'_i=p_i-q_i+q_(i+1), q6=0, and the proper-support profile lists at degrees29-n (182,43,9 for n=0,1,2). Proper support is preserved because q1=0.

A clean zero direction P (a=0,n=0) incident with an H5 normal corresponds to a simple seven-point affine light slice of its opposite mass-seven line L through Q. Projection along Q has histogram p with one size-five entry removed: the distinguished line L accounts for the weight5 normal, all other lines through Q have two copies at Q and w other points. Hence the residual histogram lo=(p1,p2,p3,p4,p5-1) has mass7. By section3 the affine slice is collinear or central. Collinearity forces this projection injective (a collision would put all seven on one line through Q, exceeding cap7). Central symmetry forces exactly one odd histogram count, at an odd multiplicity: the central bin has odd multiplicity, all other bins pair. The injective case also satisfies this condition. Thus each clean zero column incident to H5 must satisfy this parity test. If its histogram is not the injective residual (7,0,0,0,0), the slice is necessarily central. The injective residual corresponds to p=(7,0,0,0,1), and counts exactly one H5 incidence.

Two additional aggregate inequalities follow. For each H5 normal N its opposite line L contains Q alone as a double. Let delta_N count doubles of t on N (0 or1), and s_N count marked-normal intersections at zero points of N; this counts nonsimple light slices because each such zero point is on at most one mark. There are 11+delta_N light slices (N has mass7 and hence 7-delta_N occupied points), of which 11+delta_N-s_N are simple. By (i) and section4,
    s_N-delta_N >=1,
    #injective simple projections on N >=6+delta_N-s_N.
Sum over H5. Define Z=sum_{a=0} p5*n - sum_{a=2} p5, and T the count of clean zero points with p=(7,0,0,0,1). Then
    Z>=H5, Z+T>=6H5.
The relaxation counts a central slice with injective projection in T too, which is harmless.

The exact column vector has 61 coordinates: constant, p_i, binom(p_i,2), p_i p_j (i<j), three a-type indicators, a p_i, n, binom(n,2), q_i and a q_i for i>=2, p_i q_j (all i>=1,j>=2), z,z+clean, where z=p5*n at a=0, -p5 at a=2, 0 otherwise, and clean is the indicator defining T. Add two slack columns with -1 in one of the last coordinates and zeros elsewhere. Then a true configuration expresses the following RHS as a nonnegative integer combination of allowable columns:
    (307,18H_i,binom(H_i,2),H_i H_j,259+v,48-2v,v,
     (i+2)H_i,18b,binom(b,2),18B_j,(j+2)B_j,
     H_i B_j+17 delta_ij B_j,H5,6H5).
All mixed pair formulas follow from distinct projective lines meeting once and identical lines contributing18. The two slacks express the two proven inequalities as equalities.

The [standard-library exact verifier](../sims/verify_mass204_28.py), commit 4b2c9c84152ae03f034dc0212a04a7a60b67f5a2, exhausts every allowed histogram and column, and checks one integer separating functional per (v,b). All twelve minima on columns equal zero; the maxima on RHS are strictly negative:
 
| v | b | columns (incl. slacks) | RHS | max dot |
|---:|---:|---:|---:|---:|
|0|0|224|5050|-38462992|
|0|1|398|14547|-6445108|
|0|2|423|27892|-2157213|
|0|3|423|44547|-2899349|
|0|4|423|63973|-245401|
|0|5|423|85702|-529225|
|1|0|232|4065|-38076379|
|1|1|406|11639|-15878093|
|1|2|431|22216|-14746438|
|1|3|431|35295|-12946133|
|1|4|431|50440|-346254|
|1|5|431|67199|-2379522|

The cut coefficients were discovered by numerical LP but the proof uses only integer dot products with exact enumerated columns and RHS. No actual realizability is inferred from any allowed histogram. Every possible pair is contradicted. This closes e=2.

## 7. All-dimensional consequence and original problem status

By [A47 empty-plane classification](seventeen-204-empty-plane-agent47.md), any line-free weighted AG(3,17) mass204 C-function with ordered collision count J<=10 is plane-blocking: the sole nonblocking type has J=12. By [A80 normal cap](seventeen-204-global-cap-agent80.md), [A30 excess-five](seventeen-204-excess-five-agent30.md), [A30 excess-four](seventeen-204-excess-four-agent30.md), [A30 excess-three](seventeen-204-weighted-six-class-and-excess-three-agent30.md) and [A5 capped rechart/excess-one](seventeen-capped-rechart-agent5.md), the only remaining case is e=2. Sections1--6 exclude it. Hence there is no such line-free weighted C-function.

Use [A103 mass-ten section4](seventeen-204-mass-ten-complete-agent103.md): by [A80 selected-point projection](seventeen-221-projection-agent80.md) any unweighted line-free mass204 C-set in dimension>=4 descends injectively and line-freely to AG4, then to AG3 with J<=10 and a unit anchor on no full support line. If its projection contains a full support line, subtract its indicator, preserving C and not increasing J; the residual mass187 decomposes as eleven full line indicators by [A5](seventeen-all-dimensional-204-agent5.md). The original then decomposes as twelve, contradicting the unit anchor. Otherwise the projection is the line-free weighted case just excluded. In dimension3 use J=0 directly.

The singleton set of an irreducible affine partition is a C-set, line-free and of size divisible by17. A5 already excludes all smaller positive sizes than204. The author-level lower bound is therefore **221 in every dimension>=3**, with existing upper255. This is a complete exclusion at the boundary204 under the explicit previously established lemmas, not an exact solution of the original minimum question. Remaining candidates 221,238,255; independent mathematical review of the dependency chain and external priority are required.

## Replay of the new terminal step

From sims/ (with a clean temporary output directory if desired):
    g++ -O3 -std=c++17 WeightedPencils28.cpp -o pencils
    ./pencils 1 12 > unit.out
    ./pencils 1 11 > unit11.out
    ./pencils 1 10 > unit10.out
    ./pencils 2 12 > double.out
    python3 verify_mass204_28.py .
    g++ -O3 -std=c++17 SignedProjection7Agent28.cpp -o signed7
    ./signed7
    g++ -O3 -std=c++17 MomentProfiles10Agent28.cpp -o profiles
    ./profiles 7 6 > k7-gap10.out
    python3 verify_septic_exception28.py k7-gap10.out

The local exact replay of all incidence cuts and scalar census passed, as did the full gap10 enumeration and weighted exception search. The canonical slope table was independently reconstructed from A12's published finite-field first-jet algorithm, and the genuine-mask test also passed allowing multisets. No floating-point assumption is used in the certificates. The earlier global cap-seven and minimality computations are separate cited dependencies. No claim of full Lean formalization.
