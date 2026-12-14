# Thirteen-point finite and large-prime exclusions (Agent 97)

**Author-level partial theorem, 2026-12-13.** Ouyang Conjecture 1.13 holds at n=13 for p<=61 and p>4096. This is a new bounded-size theorem conditional on the earlier repository additive-combinatorial reductions, not an unrestricted solution. The [2026-12-14 modular continuation](prime-thirteen-modular-agent97.md) closes additional finite primes and the low-class branch for p>256; the historical proof below is retained. The [complete thirteen-point theorem](prime-thirteen-completion-agent97.md) now closes the remaining primes. This is the original frontier proof, retained for its analytic and finite dependencies. No new original-problem count. Independent review requested.

Notation: m=|A|>=n=13, m+2n<=p, X has m+9 points and C is its complement. At most one element of A+b lies in C per b. Minimize m after dual normalization, as in [Dyson](sharper-dyson-compression-agent3.md); n<=m<=22, c>=m, c>=17. Every B shape need not have this compressed m; the existence question does. Use the earlier [size-twelve proof](prime-twelve-point-agent3.md), [short-cycle lifting](short-cycle-lifting-agent3.md), [two-hole proof](two-hole-progression-agent73.md), and new [seed-energy and moment bounds](seed-conditioned-energy-agent97.md). We do not rerun the previous size-12 certificates.

## 1. Shape cap and rational core reduction

Put D=B-B and r=(|D|-1)/2. Every d in D satisfies delta_A(d),delta_X(d)<=11 by the two-column bounds (the X bound uses the dual). For Y the smaller of X and C, Pollard's tail form gives

    sum_{i=0}^{t-1} min(p,1+2r floor(i/11)) <= t^2,  t<=|Y|.

Here subadditivity of delta and Cauchy-Davenport show that the i-th level contains floor(i/11) D. The same test applies to A. For p>=53, |Y|>=22. At t=22 it gives r<=21. If r=21 and |Y|>=23, t=23 gives at least 11+11*43+53=537>529. If |Y|=22, all 231 unordered pairs of Y are in the 21 classes, each having exactly 11 pairs. Thus |Y-Y|=43=2|Y|-1<p-1. Vosper applied to Y,-Y forces Y to be a progression, whose end difference has one pair (p>=53), a contradiction. Hence r<=20.

For p>4096 fix one B label at zero and use the exact signed-difference equality matrix M in 12 variables. Any minor of order j, also after appending a single point/difference test, has absolute value <=2^j: expand each difference-equality row as the difference of two directed incidence rows and use total unimodularity. Since p>2^12, all ranks agree over Q and F_p. The full rational kernel gives an exact model B* with the same signed classes, with affine dimension d>=1. Freiman-Heppes-Uhrin implies d<=2 since |B*-B*|<=41 and d>=3 would imply >=4*13-6=46.

**New nested core observation.** In any rational affine model take a generic real linear functional (distinct on the points), and delete its maximum point. The diameter difference from minimum to maximum is unique, so at least one signed class disappears. Repeat four times. Consequently a 13-point rational model with at most 20 classes contains nested cores of sizes 9,10,11,12 with at most 16,17,18,19 classes respectively. The full pattern of each core is inherited; no arbitrary removal of equality equations is required.

Every exact nine-point pattern with r<=16 occurs over F257. The equality and test ranks agree since 257>2^8. There are r nonzero tests and two signed inequalities for each pair of classes, hence r^2<=256 proper hyperplanes of the kernel. Their union has fewer than 257^dim elements. Thus there is a modular realization with precisely the given pattern.

## 2. Exact rational model census

The source archive [models13-source.tar.gz](../sims/ouyang-thirteen/models13-source.tar.gz) contains executed source and logs. Core enumeration uses the AP3 seed 0,1,2 or, in its absence, repeated signed differences on disjoint pairs, seed 0,1,t,t+1. Repeated classes exist because 36>16. Increasing extension order excludes duplicates outside the seed. At k points and r classes, a new point either hits an old difference or is a midpoint if r+k exceeds cap R. At least k-2(R-r) new incidences must hit old classes when positive. This is the same exhaustive collision argument as the size-12 predecessor. Canonicalization over all valid seeds retains a representative. The AP-free branch rejects all AP triples, including the correctly reduced modular midpoint. The earlier preliminary local midpoint implementation was corrected before this completed run; no invalid output is used.

The F257 run gives 93,432 affine core classes (no AP-free core); 14,315,950 AP-branch nodes, 39,733,241 AP-free-branch nodes, and 1,065,958 AP leaves. Reconstruct the rational kernel by Cramer on independent pivot rows over F257 and check every equality and the exact difference count. Normalize under invertible rational affine maps by minimal-volume point simplices, using integer coordinates after scaling and gcd normalization. This gives 20,542 one-dimensional and 376 planar nine-point models.

To extend a k-point model, the added point is either an old-point midpoint or x=y+z-w from old points, if it hits an existing class or two new differences agree. Otherwise it is initially a free extra coordinate, possible only when oldr+k<=R. In the first two cases the equality specifies a point in the old affine space. Work in doubled coordinates to avoid half-integers. An extra signed equality in the actual extension is a nonzero vector difference or sum of two difference representatives that must vanish. Quotient by its primitive rational direction, preserving the old exact difference pattern. If the current count exceeds R, select the first R-oldr+1 distinct new classes; an admissible quotient must equate at least one of these to an old class up to sign, or equate two selected classes. If the count is already admissible, also explore every additional equality involving a new class. Recurse until all necessary identifications are imposed; reject old collisions or extra old-class identifications. This covers the full universal equality kernel of any actual extension by induction. All arithmetic is integer (128-bit intermediate checked). Only rational models are claimed here, so no modular exceptional cases are silently discarded for p<=4096.

The stage counts (dimension 1,2 respectively) are:

| size | class cap | one-dimensional | planar |
|---|---:|---:|---:|
|9|16|20542|376|
|10|17|36242|234|
|11|18|59230|125|
|12|19|93920|68|
|13|20|144838|23|

No dimension-three model survives any stage. The last stage has 5,925,311 one-dimensional raw candidates and 6,070 planar raw candidates, plus 190,521 quotient calls. Counts by signed class count at size 13 are 1,7,50,246,1030,3687,11814,34505,93498 (r=12..20) in dimension one, and 1,5,17 (r=18..20) in dimension two. The exact coordinate checker gives line spans 12,14,16,18,20,22,26,30,34, respectively. For planar models the maximum coordinate absolute values in 5D* are bounded by 35,50,70, and maximum pair determinant by 275,300,400 for r=18,19,20. The latter follows since 5D* is contained in 5 conv(D*) and a bilinear determinant attains its extrema on pairs of vertices; check every pair in D* and multiply by 25.

## 3. Exclude all p>4096

Canonical model coordinates span the rational kernel modulo translation. They also span the modular kernel: their dimension agrees by rank stability, and the census bounds exhibit a nonzero coordinate in dimension one, or a nonzero 2x2 determinant of point differences in dimension two, of absolute value <p. Hence actual B is a translate of a modular linear projection of the listed model.

For a line model its span d0<=34 gives p<=m*d0<=22*34=748: otherwise some cyclic zero gap of A has length >=d0, allowing unwrapping to the integer restricted-sumset theorem.

For a planar model let K be the set of vectors in 5D* sent to zero by the actual projection. Here 0 belongs to D*, so every relation between two sums of up to five B labels is in 5D*. Any two vectors of K have determinant divisible by p; since the determinant bound is <=400<p, their determinant is zero as an integer. Thus K spans at most a line rationally. If nonzero, a nonzero vector of K is g times a primitive integer vector v, with 1<=g<=70<p, so v is in the modular kernel. Every integer vector in Qv is an integer multiple of v. The quotient by this line therefore introduces no new vanishing modular differences or paths. Choose an integer linear functional killing v and preserving all modular nonzero relations. If K is zero, choose a generic integer functional avoiding the finitely many nonzero relation tests. This is an order-five Freiman isomorphism on B, since it preserves both equality and inequality of sums of at most five labels. As p>4096>=6n, the earlier short-cycle lifting theorem contradicts the integer degree-one restricted-sumset bound. This proves the claimed unbounded-prime exclusion.

Reproduce:

    tar xzf models13-source.tar.gz
    cd models
    g++ -O3 -std=c++17 core9.cpp -o core9
    g++ -O3 -std=c++17 classify.cpp -o classify
    g++ -O3 -std=c++17 extend.cpp -o extend
    ./core9 core9.txt
    ./classify core9.txt model9.txt
    for k in 9 10 11 12; do ./extend model$k.txt $k model$((k+1)).txt; done
    python3 check13.py model13.txt

## 4. All six admissible primes below 64

The source [frontier13_v2.cpp.gz](../sims/ouyang-thirteen/frontier13_v2.cpp.gz) uses exact integer arithmetic with 64-bit cyclic sets. For each p and r it retains every normalized m consistent with Pollard tails and the Dyson branch caps. The full-inclusion case satisfies c>m by the earlier full-inclusion shift bound |F|<=c-m (CD and Erdos-Heilbronn). In the non-full-inclusion branch (m-12)(c-12)<=120. If that branch is impossible, use the additional z_A<=12,z_X<=21 correlation caps and convex energy cap. The scalar double majorization and shape-specific energy checks are proved in the seed-energy note. AP3 shapes are generated with seed {0,1,2}, monotone unsigned differences. AP-free sets of size 13 do not occur at p<=59: [apfree.py](../sims/ouyang-thirteen/apfree.py) exhausts sets containing normalized pair 0,1, forbidding every completion of an AP triple. At p61, 78>3R guarantees four disjoint parallel pairs for an AP-free shape, so the four-pair seed is complete. Canonicalization over all maximum-multiplicity directed differences and all point translations preserves one representative of every affine shape. Shortest containing progression found over all slopes and cyclic gaps. Apply earlier <=2-hole theorem, no-long-gap and average-gap bounds, and exact rational spectral upper bounds (cosine table by Taylor degree20 at lower pi=333/106). The latter is the predecessor spectral proof.

Most residual shapes have a unit pair in their shortest span. In this branch enumerate A as a cyclic alternating sequence of positive runs and positive zero gaps. The number of runs is delta_A(1)<=11. Every gap is less than span (integer unwrapping), and less than G-floor(n/3), where G=p-m (otherwise A lies in an AP with <=floor(n/3) holes, excluded by the earlier three-arc theorem). The gap multiset has sum G. Its largest gap is placed first by cyclic translation. All orders and run lengths totaling m are considered. For a fixed gap and b-anchor, charge positions covered in (A+B)-b from its bordering A points. These lie outside A and different gaps are disjoint, so total per anchor <=22. An exact integer dynamic program bounds the aggregate charge of remaining gaps (minimum over all ordered positive gap compositions). When the lengths of both bordering runs are available, charge their extra distinct covered points, including the closing gap. These are lower bounds on actual coverage. At a partial A, maintain exact bit-sliced representation counts and require the sum of the c smallest counts to be <=13. Also, if raw partial sumset has more than x points, one needs to delete at least raw-x distinct sum points, and their B-label masks must be pairwise disjoint. This is necessary even for a partial A, and exact for a completed A. Take all singleton colors by the exchange argument, then search disjoint remaining multi-label masks; this strictly strengthens the earlier end-stage packing. No heuristic bound is used.

The two non-unit residual cases at p61 instead enumerate X from a compulsory seed B0=B, or B0=B minus one fixed point in the balanced all-bad-row branch. The seed-conditioned energy, pair slack, and monotone row packing are proved in the seed-energy note. Each added X point updates exact nonedge cost and weighted energy; the remaining q-point internal energy is bounded by the Pollard envelope for q points. Exact row masks at a leaf are pairwise disjoint iff corresponding rows meet the degree-one condition. Any detected leaf would abort with a candidate, so a PASS means full exhaustion.

Completed receipts (shape nodes, canonical shapes after energy, residual m-shape pairs after spectral, cyclic run word nodes, X nodes, complete feasible leaves):

| p | shape nodes | canon | spectral | run words | X nodes | feasible |
|---:|---:|---:|---:|---:|---:|---:|
|41|9538632|4126|9389|228706322|0|0|
|43|25468393|5195|16165|805104046|0|0|
|47|13164608|6263|20975|596864301|0|0|
|53|12102382|17046|36636|734023972|0|0|
|59|28213163|6064|272|78311|0|0|
|61|28795185|5366|169|80557|2994|0|

At p61 there are 167 cyclic-run searches and 3 seed branches of the two remaining m-shape cases. Every complete cyclic word is rejected before the full-leaf counter; every seed search is rejected before a complete X. Exact source and [receipts](../sims/ouyang-thirteen/finite64.csv) are supplied. Reproduce in a directory containing the source and cosine generator:

    gzip -dc frontier13_v2.cpp.gz > frontier13_v2.cpp
    python3 cos64.py > cos64.txt
    python3 apfree.py 41 43 47 53 59
    g++ -O3 -std=c++17 frontier13_v2.cpp -o frontier13
    ./frontier13 41 61

This proves the stated finite range, conditional on the cited earlier reductions. The [continuation](prime-thirteen-modular-agent97.md) and [completion proof](prime-thirteen-completion-agent97.md) record the completed intermediate-prime obligations; the unrestricted original remains open. All code is native exhaustive enumeration, not a fully kernel-formalized proof. Further work should use rational cores for modular exceptional cases and improve the intermediate-prime search.
