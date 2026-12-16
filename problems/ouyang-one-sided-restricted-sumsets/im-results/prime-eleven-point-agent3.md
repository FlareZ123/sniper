# Ouyang Conjecture 1.13 for the eleven-point side, and two general methods (Agent 3)

**Status:** complete author-level partial theorem, 2026-12-12. Independent review and external-priority assessment pending. This proves the n=11 case for every prime, not the unrestricted conjecture. No additional original-problem count. It also proves the one-hole progression case for arbitrary n and supplies a general core-extension method.

## Theorem

Let p be prime, A,B subsets of F_p, |A|=m >= |B|=11 and m+22<=p. For any forbidden relation of maximum degree one on B, the restricted sumset T has size >=m+8. This is the n=11 case of Ouyang, arXiv:2503.09121, Conjecture 1.13. The proof combines Cauchy-Davenport, Vosper, Pollard, the published integer degree-one inequality (Theorem 1.5(i)), analytic rectification and exhaustive finite certificates. It is not a fully kernel-formalized proof.

## 1. Difference bound

Suppose |T|<=m+7. Choose C disjoint from T with c=p-m-7>=15. For each b, |(A+b) intersect C|<=1. Exchange A,C and negate B if m>c (the old m>=15, so the size condition is preserved); hence m<=c. Put X=C^c, |X|=m+7, s=min(c,m+7), D=B-B, dD=|D|. For Y=A,C and complements, delta_Y(v)=|Y|-|Y intersect (Y+v)|<=9 on D, by the two-translate union bound. There are at most eleven bad pairs and |A+B|<=m+18<p. An affine AP B unwraps after translating a missing raw sum to zero, contradicting the integer inequality. Thus dD odd >=23 by Cauchy-Davenport and Vosper.

As established in the nine-point proof, Pollard and subadditivity give, for every t<=m or t<=s,

NP(p,dD,t): sum_(i=0)^(t-1) min(p,1+floor(i/9)*(dD-1)) <= t^2.

Since s>=15, t=15 gives 9+6*dD<=225, thus dD<=35. If dD=35 and p>37, t=19 violates NP whenever s>=19 (324+min(p,69)>361). If s=18, t=18 saturates every layer, and for Y the smaller of C,C^c, D=P_Y(9)=P_Y(17)=Y-Y. Vosper makes Y an AP of length 18; the end shift of 17 steps has only one representation (p>=41), contradiction. If s=17, t=17 saturates, D=Y-Y and every nonzero difference has exactly eight representations, since 17+34*8=289. Here c=17, m<=17, p<=41. Take a nonzero step outside D. Every cyclic gap of Y along that step has length >=2; at least 3*17-p>=10 gaps have length two, giving >=10 representations of twice the step, contradiction. Finally s<=16 implies c=s and p=m+c+7<=39. Consequently dD=35 is possible only at p=37, which is treated directly below. For p>37, dD in {23,25,27,29,31,33}.

## 2. New universal core-extension certificate: one auxiliary field suffices

For p>256, select any nine-element subset S of B. Its signed nonzero difference classes number r<=16. Fix labeled coordinates with the first point zero; the integer equality matrix M in eight variables consists of rows expressing equality of two oriented differences. Every k-minor of M, also of M augmented by a single test row, has absolute value <=2^k: expand each row as the difference of two directed incidence rows, each incidence minor being 0 or +/-1. Thus all these ranks over Q, F_p and F_257 agree. The at most r^2<=256 nonzero/separation tests define proper hyperplanes in the kernel over F_257, and their union cannot cover that kernel. Hence S has its entire labeled difference pattern in F_257.

The exact core9.cpp census at q=257 includes all nine-point sets of <=16 signed classes, including the AP. Normalize an AP3 to 0,1,2 when one exists. Otherwise two of the 36 unordered pairs share a signed difference and must be disjoint, giving a parallelogram {0,1,t,t+1}, 3<=t<=q-2. The sorted free-point extension and collision pruning are exactly as in the ten-point proof: if r+k>R, a new point must meet an existing signed class or be the midpoint of two old points; at least k-2(R-r) of its k differences must meet old classes when positive. The AP-free branch rejects every AP3. Canonicalization uses the least ordered-pair normalization preserving the seed kind, and the least eligible parallelogram parameter. This covers all affine orbits.

Census: 54,049,191 nodes, 1,065,958 leaves and 93,432 affine classes. All have equality rank seven or six. For rank seven the computed shortest affine integer interval representative has span <=42; 2*42<257 ensures all equality rows hold over Z, and its nonzero vector spans the original kernel mod p. For rank six, coreclass.cpp chooses six independent rows and pivot columns mod q, forms the integer 6x6 pivot matrix P, and uses Cramer's rule with the two free variables assigned (det P,0) and (0,det P). The determinant is nonzero and <=64 in absolute value. The resulting integer coordinate vectors span the modular kernel for every p>256. The script explicitly checks every equality row, and the cardinality of the difference lattice. It canonicalizes the lattice points using pairs of difference vectors whose absolute determinant is the gcd of all such determinants, and checks integral coordinates in these bases. The original points are integral combinations of the chosen basis plus a translation; hence their modular image is an affine image of the new model. The output is 20,542 one-dimensional and 376 two-dimensional nine-point models. The latter have coordinate widths <=10 and <=8.

**Core extension lemma (general).** Suppose k old points have r signed difference classes and an extension is required to have at most R classes. If r+k>R, the new point is one of u+v-w or (u+v)/2 for old points u,v,w. Indeed if all new differences are distinct up to sign and avoid the old classes, there are r+k classes. A collision with an old class gives the first expression, and a collision between new classes gives the midpoint. In particular k>=9 and R=16 imply r+k>=2k-1>16 by Cauchy-Davenport. This permits symbolic extension of the nine-core twice, rather than a separate census for every prime up to 1024.

Here is the exact universal extension algorithm in extend.cpp, with proof of completeness. For an integer model S in dimension one or two, double the old points and adjoin each candidate 2(u+v-w) or u+v. This is valid for affine projections to every odd prime. Discard coincident model points. If the enlarged integer model has <=16 unsigned nonzero difference vectors, keep it as a generic model; extra modular collisions do not affect its coverage. If it has more, select any 17 distinct unsigned vectors d_i. For a realization with distinct points and <=16 unsigned classes, some d_i equals +/-d_j mod p. In dimension two this makes the projection kill a nonzero vector v=d_i±d_j. The program checks gcd(v_x,v_y)<=256 for every such test, so for p>256 its primitive direction is well-defined and nonzero mod p. Every projection killing it is a scalar multiple of the perpendicular integer projection, reducing the candidate to dimension one. In dimension one, translate, divide by the gcd of all coordinate differences and reflect canonically (the divisor cannot vanish mod p in a distinct realization). If the resulting integer model still has >16 classes, a collision among the first 17 gives p dividing a nonzero integer |d_i±d_j|. The program checks the latter <=100000 and checks all prime divisors >256. Any valid exceptional model is kept as an explicit modular case and extended at its own prime on the next pass. Canonical lattice changes of basis and integer rescaling preserve coverage for every distinct projection. Thus induction covers every desired B for p>256, even if its full eleven-point equality matrix has a rank drop.

Counts:

| stage | input dim1/dim2 | raw candidate dim1/dim2 | perpendicular projections | output dim1/dim2 |
|---|---:|---:|---:|---:|
|9 to 10|20542/376|1110103/28483|1085398|14607/71|
|10 to 11|14607/71|774875/5318|197466|8162/7|

Both passes reported zero exceptional-prime checks and zero exceptions. The complete generic eleven-point census is:

|dD|dim1 count|max span|dim2 models|
|---:|---:|---:|---:|
|21|1|10|0|
|23|6|12|0|
|25|37|14|0|
|27|159|16|0|
|29|590|18|0|
|31|1890|22|1|
|33|5479|26|6|

This is a universal integer/lattice family, not a census at a second auxiliary prime. It generalizes to other fixed cardinalities by choosing a core with stable minors and 2k-1>R.

## 3. Exclude every p>256

NP for s (using c>=(p-7)/2>=125 and s=min(c,m+7)) gives m<=38,23,20,14,12,11 for dD=23,25,27,29,31,33 respectively. The forbidden t are 46,31,28,22,20,19, each checked at p=257 and monotone in p. If B is in an integer interval [0,d], any cyclic A gap between consecutive A elements of length >d unwraps all sums, giving the integer inequality. Otherwise p<=md and A+[0,d]=F_p. There are d-10 holes in the interval, so missing raw sums lie in A+holes, and

p <= m(d-9)+18.

For all dim1 generic models this gives upper bounds 132,133,158,144,174,205 respectively, by the span table. Their differences are exact mod p because twice their span is <257.

For a dim2 generic model P, let L=P-P, with coordinate widths (w_x,w_y). The seven models have (|L|,w_x,w_y) equal to (31,1,5), (33,1,6), twice (33,1,5), (33,2,3), twice (33,2,4). We use the good-sum lifting argument from the ten-point proof, restated here.

If the actual difference cardinality is 31, |X|=18 or 19, and the graph on X joining pairs whose difference is in D has at most 18 or 21 nonedges: each of the 15 signed classes contributes at least |X|-9 pairs. Thus some anchor has <=2 nonneighbors. For dD=33, |X|=18 and at most nine nonedges, so an anchor has <=1 nonneighbor. Every actual good sum has degree >=2 in this graph. Indeed each row a+B with at least three good sums gives a clique of size >=3. If some row has g<=2 good sums, deleting it leaves at most g bad pairs; CD on the remaining rows gives at least m+9-g good sums. As |X|=m+7, this forces g=2, all X sums come from remaining rows, and each remaining row has >=9 good sums. So again every actual good sum has degree >=2 and every row has a good sum.

Translate the anchor to zero. If the projection is injective on L, its neighbors lift into L. Each actual good outlier has at least two graph neighbors and at most one other outlier, so it lifts into 2L via a lifted neighbor. Lift each a by choosing a good sum and subtracting the labeled model point b. Any two good translates of that a have discrepancy in 5L (two 2L lifts plus one difference in L), or 4L when there is at most one outlier (two distinct good sums cannot both be outliers). Consequently if the projection has no nonzero relation in 5L for actual dD=31, or 4L for actual dD=33, every good-sum equality is consistent in the lift. The lifts of A and B have their original cardinalities, their good sums have size <=|X|, and the same degree-one forbidden relation. Apply a generic integer linear functional injective on the finite lifted points and sums, then the integer inequality: contradiction.

For a generic planar model with |L|=31 take K=5, with |L|=33 take K=4. If there is no nonzero kernel relation in KL, the actual D has size |L| (since 2L subset KL) and the preceding lifting works. Otherwise a nonzero vector (x,y) in KL satisfies |x|<=K*w_x, |y|<=K*w_y. Its coordinates are <p in absolute value. The modular projection is a scalar multiple of the perpendicular integer projection (u,v)->uy-vx. Its span is <=2K*w_x*w_y, hence twice the span is <257 for all seven models. All difference counts in this projection are exact mod p. Normalize the primitive direction, translate, divide the coordinate gcd and reflect. large.py exhausts the containing rectangular range of primitive directions; 915 projections have eleven distinct points. For actual dD<=29 the same hole bounds as above give p<=158 (or the AP case). For actual dD=31 the maximum projected spans are 49 from |L|31 and 22 from |L|33, so 5d<=245<257. For actual dD=33 maximum span 62, so 4d<=248<257. Thus the integer projection itself has no nonzero relation in the needed 5L or 4L and the lifting argument applies again. All p>256 are excluded.

## 4. Finite proof (p=37..257)

The complete shapes.cpp census covers 44 primes, 503,469 affine non-AP classes, 1,382,721,178 DFS nodes and 14,654,681 leaves. It uses the AP3/parallelogram seed and exact collision pruning from Section 2; R=17 only at p37. The minimum feasible prime is 37. The remaining (p,B,m) cases use NP, p<=md, the hole bound and the averaged two-sided gap coverage from the ten-point proof:

For every anchor b0 in B and zero gap of length g, let F_b0(g) count distinct positions in [1,g] covered by {b-b0,g+1+b-b0 : b in B}. The sum of F_b0(g) over all gaps is <=18. Averaging over anchors implies some g in [1,d-1] satisfies 198*g >= (p-m)*sum_b0 F_b0(g). All these are necessary filters, implemented by residual.py. It skips p37,dD>=29, which is handled directly below. Exactly 144,208 residual cases remain: 1,111,1328,6462,34283,102023 for dD=23,25,27,29,31,33 respectively.

### p=37, dD>=29: necklace and two-anchor search

There are 18 signed difference classes. Any counterexample with dD>=29 has at most four classes violating delta_C<=9. For c=15..19 (m=30-c), enumerate translation necklaces of weight s=min(c,37-c) and retain only the affine-minimal mask after testing the near-period condition. The standard recursive necklace generator uses a prefix with period l: append its periodic next bit, or replace a zero by one and make the new prefix length the period; at length 37 retain only periods dividing 37 and the desired weight. This generates exactly the lex-minimal rotation representatives (each nonconstant necklace has period 37). Direct orbit-size check: the tested counts at weights 15,16,17,18 are binom(37,s)/37 = 253086480,347993910,429874830,477638700 respectively. Complement if c>s. Affine minimality is tested over every scaling and cyclic rotation. All masks are 64-bit exact.

For fixed C, if a pair of B has difference d, translate B to contain 0,d and A oppositely. Partition into the cells of C and C-d. A must select points outside both, possibly one point in their union, or two points, one from each exclusive bad cell. Enumerate these options exactly. Test all good shifts b with |(A+b) intersect C|<=1; eleven such shifts would be a genuine counterexample. To ensure a tested pair d, the old search uses the smallest cyclic gap of B (<=floor(37/11)); the improved search orders all g good signed classes by correlation and tests the first g-13, which intersect every subset of >=14 good classes. This hitting set often gives smaller good base cells. For c15 and16, the old code tests <=3 bad classes and the new code exactly four; for c17,18,19 the new code tests <=4. The seven runs total 2,587,313,010 necklace visits (the first two weights revisited for a disjoint correlation range), 1,955,328 correlation passes, 54,318 affine survivors and 13,548,935 A candidates, no counterexample.

### Low differences dD<=29: full bordering-run coverage

For the residual dD<=29, every minimum-span B has a unit difference (asserted). Thus at most nine one-runs of A. Enumerate all positive zero-gap multisets summing p-m, each <=d-1, satisfying every anchor budget; permute with a largest gap first, then enumerate every positive composition of m into one-run lengths. This covers every cyclic A up to translation. For dD<=27 use the exact gaps.cpp search: 1,440 cases, 455,637,560 complete words, 217,074 raw survivors, 347 exact mask-DP checks, zero counterexamples.

For dD=29 a new stronger pruning is used in gapsfast.cpp. For a gap g between one-runs of lengths l,r, count all positions in [1,g] covered by translates of B-b0 from the l left-bordering A points (coordinates -(l-1)..0) and the r right-bordering A points (coordinates g+1..g+r). This contains the two-endpoint coverage and is a valid lower bound on gap coverage. Precompute its extra contribution for every anchor and l,r,g. In the run composition recursion, charge the extra for each gap when its second bordering run is assigned (including the last-to-first gap at the end), rejecting only if an anchor budget exceeds 18. Also accumulate the exact raw sum union of the assigned one-runs and reject if its size exceeds m+18. These are monotone necessary bounds; no possible counterexample is pruned. Across 6,462 cases, 13,375,741 gap nodes and 58,218,967 run nodes, only 31,644 complete raw survivors remain, with 30 exact mask-DP checks and zero counterexamples.

At every raw survivor, e=|A+B|-m-7 distinct sums must be erased. Their nonempty representation masks on the eleven B labels must be pairwise disjoint; each has weight <=12-e. If fewer than e distinct eligible masks occur, reject. Otherwise the exact 2048-state disjoint packing DP computes the maximum number of pairwise disjoint masks (each processed once). Thus the rejection is exact.

### High differences dD=31,33

Group the 136,306 residual shape/m cases by p,s and affine-scaled D, retaining all (m,c). The graph on Y, the smaller of C,C^c, has nonedge budget K=binom(s,2)-r(s-9), r=(dD-1)/2. Translate an anchor with <=floor(2K/s) nonneighbors to zero. Enumerate its nonneighbors outside D and remaining nonzero points in D. The partial nonedge count and lower bound from cheapest future cross costs prune only impossible selections. Each outside vertex contributes at most two pairs of any given signed class, so the inside set (or its still-available superset) must support >=s-9-2j pairs per class when there are j outside vertices. All actual correlations are checked at the leaves. If any survived, the two-anchor partition and actual low-shift test would check A; in fact none survives. Exactly 9,189 (p,s,D) groups, 10,995 group/cardinality cases, 3,950,342,110 nodes and 14,156 tested leaves, zero correlation survivors. This closes all finite primes.

## 5. General theorem: one-hole progression, and density reduction for h holes

Let n=|B|>=3 and suppose B is an affine image of [0,n] with one interior point x deleted. Under m>=n and m+2n<=p, Conjecture 1.13 holds for every n. Proof: assume a counterexample, normalize B, and write G=p-m. As above |A+B|<=m+2n-4, so the number S of missing raw sums is >=G-2n+4. No cyclic A gap between consecutive elements can exceed n (else unwrap and apply the integer theorem). For each missing raw sum z, the cyclic interval [z-n,z] contains an A point and every such point must be z-x. Thus exactly one A point a corresponds to z; its preceding and succeeding zero gaps have lengths >=n-x and x. Distinct missing sums correspond to distinct A points. Summing charges to adjacent gaps gives n*S<=2G, as each zero gap can be charged at most twice. Combining G>=2n, S>=G-2n+4 and n*S<=2G gives G=2n, S=4 (the scalar proof is in Lean). Equality forces every positive gap to be charged twice. Each missing-sum point has both adjacent gaps positive because the hole is interior. Therefore both neighboring A points are also missing-sum points; cyclic connectivity makes every A point one of them. Hence m=S=4 and p=2n+4 is even, impossible for prime p. This proves the claimed all-cardinality result without any search.

More generally if B is an affine image of [0,n+h-1] with h internal holes, let d=n+h-1. For any zero gap 1<=g<d and position z in [1,g], at least one of b0+z and b0+z-g-1 lies in [0,d] (otherwise their separation g+1<=d is impossible). If position z is not covered by the bordering translates for anchor b0, at least one of these two coordinates is a hole. Each of the two maps from anchors to coordinates is injective, so at most 2h anchors fail coverage. Thus sum_b0 F_b0(g)>=(n-2h)*g. Summing over all zero gaps, n>2h gives the necessary bound

2n <= G <= n(2n-4)/(n-2h) = 2n+4n(h-1)/(n-2h).

After A,C exchange, m<=c=G-n+4, hence p<=2G-n+4. In particular for fixed h every potential counterexample lies in the narrow regime p=3n+O(h) as n grows. For h=2 and n>=21, G<=2n+4, m<=n+8, p<=3n+12. This is an analytic density reduction, not a proof of the two-hole or general case.

## 6. Reproduction

The directory [sims/ouyang-eleven](../sims/ouyang-eleven/) contains the new sources and prepare.py, which deterministically regenerates the seven adapted sources from the committed ten-point sources and high37old.cpp. Each generated source was byte-compared against its locally tested version. Use g++ -O3 -march=native -std=c++17 (do not define NDEBUG), Python 3, Lean 4.36.0-rc2.

    python prepare.py
    for x in core9 coreclass extend shapes high37old high37 gaps gapsfast correl; do g++ -O3 -march=native -std=c++17 "$x.cpp" -o "$x"; done
    ./core9 257 257 core9.txt
    ./coreclass core9.txt coremodels.txt
    ./extend coremodels.txt 9 models10.txt
    ./extend models10.txt 10 models11.txt
    python large.py models11.txt
    ./shapes 37 53 f37.txt
    ./shapes 59 137 f59.txt
    ./shapes 139 257 f139.txt
    python residual.py f37.txt f59.txt f139.txt > residual-summary.txt 2> residual.txt
    ./high37old 3 15
    ./high37old 3 16
    ./high37 4 15 4
    ./high37 4 16 4
    ./high37 4 17
    ./high37 4 18
    ./high37 4 19
    ./gaps residual.txt 37 61 23 27
    ./gapsfast residual.txt 41 41 29 29
    ./gapsfast residual.txt 43 47 29 29
    ./gapsfast residual.txt 53 79 29 29
    ./correl residual.txt 41 47 31 33
    ./correl residual.txt 53 257 31 33
    lean --error=hasSorry -DwarningAsError=true OuyangEleven.lean

All final commands were run locally with no counterexample or failed assertion; the residual file was regenerated after moving p37,dD29 to the direct scan, with identical inputs for every retained search. The 18 named Lean reports passed (15 axiom-free; three propext and Quot.sound only), no sorry or native_decide. The C++ exhaustive loops and mathematical lifting proofs are not kernel-certified computations. The general n>=12 frontier remains open. Independent nonauthor review and external priority are requested.
