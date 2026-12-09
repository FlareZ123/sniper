# The mixed affine plane–line maximum: an alternate deterministic all-field proof

Director, 2026-12-06. **Author-level proof; independent review and external priority not completed.** Source: Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, DCC 93 (2025), 331–357, [§7 Q1](https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7), arXiv:2211.16561. Write M(q) for the maximum number of affine planes in a tight irreducible partition of AG(4,q) into planes and lines.

**Theorem.** M(q)=q(q−1) for every prime power q. The nine orders 17,19,23,25,27,29,31,32,37 are handled by the finite graph test below; q=16 is handled by §7–8. While the initial nine-case argument was being prepared, [A40's complete candidate](weighted-line-degree-agent40.md) appeared (exact blob c86a576ed1b0bd75b61a2a983dbd70bd45e53bb8). Its deterministic ordered restriction bound, strengthened by strictness at q=16, closes our final case without its weighted exponential ordering or finite point-profile DP. This is an alternate proof of the same original, not another original and not a fully independent review of A40. Shared geometric lemmas of A21 and A69 are explicit dependencies.

The new ingredients are a weight-sensitive complementary intersection graph, a stronger plane crossing test using exact class masses, a residual polynomial degree bound depending on residual mass, and a six-line-plane argument for half weights. These extend A21's [quotient and construction](weighted-quotient-agent21.md) and [pencil exclusion](pencil-exclusion-agent21.md), and A69's [complementary-regulus deficit](regulus-deficit-agent69.md). The earlier exact orders q≤13 and q≥41 are invoked, not reproved. The companion [integer certificate](../certificates/near-universal-director.js) is executable using Node.js; all quantities are small exact integers, not a heuristic graph search.

## 1. Inherited geometric constraints

Assume a counterexample M(q)>q(q−1) at one of the ten remaining field orders. By A21's direction dichotomy and quotient, it gives distinct active affine lines in AG(3,q), each with an integer weight c strictly between 0 and q; the union X has exact incident weight q at every point, and total weight C=|X|≤q(q−1). All higher-incidence points (at least three lines) are joints, some degree-two points exist, and the active lines cannot all lie in a plane. Pencil exclusion implies every weight is at least 3. At a degree-two point the two complementary lines span a plane E whose total active weight b_E satisfies

    b_E − p_1 − p_2 ≥ q²−C ≥ q,

where p_i is the total active weight in their two direction classes in E. For an outside active line of weight c, the outside-line inequality gives

    b_E ≤ q − (q²−C) + (q−2)c ≤ (q−2)c.

We use two A69 lemmas, including their geometric hypotheses: (i) a 3-by-3 grid of projectively skew generators in opposite rulings of a split quadric, with complementary constant weights u,q−u, is impossible because the deficit count gives C≥q²; (ii) the entire active family cannot lie in at most three affine planes if at least three active lines have half weight. Both include characteristic two and are proved in §§2,4 of the linked manuscript.

## 2. Residual polynomials with smaller degree

Delete all lines contained in k specified planes, leaving a nonempty residual family of mass at most T. Put d(T) equal to the least positive d with binom(d+3,3)>T. At points outside the planes, all incident lines are residual; summing their weights shows that the number of such points in X is at most T. There is a nonzero polynomial of degree ≤d(T) vanishing on those points. Each residual line has at least q−k such points. When d(T)<q−k, restriction to each residual line is identically zero by the root bound. This is stronger than using the initial vanishing polynomial after every removal.

Choose a nonzero minimum-degree polynomial vanishing identically on all residual lines. It has degree at most d(T). Some line has gradient not identically zero: otherwise any nonzero partial derivative contradicts minimality; if all derivatives vanish identically as polynomials, take a p-th root over the perfect field, again contradicting minimality. Call such lines good. On a good line at least

    r(q,T,k) = q−k−d(T)+1

points are off all deleted planes and have nonzero gradient. At each such point, every incident line is residual, all directions lie in the gradient kernel, and the joint obstruction gives exactly two incident lines. The other line is good and complementary in weight. Thus each good line has at least r distinct good complementary neighbors, with edges defined by affine intersection off the removed planes. A nonhalf pair of good classes has mass ≥qr; a half class has mass ≥q(r+1)/2. Any nonempty residual has mass at least q(r+1)/2 when r≥1. All parameter values used below have d(T)<q−k and r≥7; this is also immediate from the certificate's reported r.

## 3. A stronger complementary graph test

For initial good classes of weights u<v=q−u, let a,b be their counts. Include **all** affine intersections between these two selected classes, whether or not the gradient is nonzero at the intersection. Such an intersection has exactly two incident lines because the weights already sum to q. Thus degrees are at most q and at least r. Write W=T−ua−vb≥0 for an upper bound on the mass of all other lines (initially T=q(q−1)). The same estimates hold after k removals if only off-plane edges are used and T bounds residual mass; the only residual application below uses the simpler uniform r bounds.

A selected heavy line (weight v) has at least q−k points off the removed planes. At every such point without a selected light partner, the missing mass u comes entirely from outside the two selected classes. Each other line meets the fixed line at most once. Therefore its graph degree is at least

    B=max(r,q−k−floor(W/u)).

At a selected light line, a point without a selected heavy partner and with no outside-class line must consist of q/u light lines. This is impossible unless u divides q. In that case at most floor((a−1)/(q/u−1)) points can be of this type, since other selected light lines are distinct at different points. Every remaining nonpartner point needs at least one outside-class line of weight ≥3. Thus light degrees are at least

    A=max(r,q−k−floor(W/3)−J),
    J=0 if u does not divide q, otherwise floor((a−1)/(q/u−1)).

Consequently A≤b, B≤a and E_0=max(aA,bB)≤q min(a,b).

Suppose the two selected classes are not all coplanar. If two light lines meet projectively, their projective span is an affine plane (after removing infinity). Their common heavy neighbors lie in it because they intersect both light lines at distinct affine points. Let s,t count the selected light and heavy lines contained in the plane. Then

    2≤s≤a−B+1,  max(0,2A−b)≤t≤b−A+1,
    su+tv≤(q−2)min(u,v),
    s max(0,A−t)≤b−t,  t max(0,B−s)≤a−s.                 (1)

Indeed both classes have outside lines: if a class were wholly inside, an outside opposite line could meet at most one member of it, contradicting minimum degree ≥2. An outside line can meet at most one complementary inside line since intersections with two at the same point would exceed q in weight. This gives the upper bounds on s,t and the two crossing edge inequalities. The plane-mass upper bound follows by applying the inherited outside-line inequality to an outside member of each class. The lower bound for t follows from inclusion-exclusion of the two light neighborhoods. The same test with classes exchanged holds if two heavy lines meet projectively. Zero t is allowed; this avoids assuming common neighbors exist in asymmetric profiles.

Alternatively, if the a light lines are pairwise projectively skew, count triples of heavy neighbors on each light line. If E_0=a z+j with 0≤j<a, integer convexity of binom(degree,3) gives at least

    (a−j) binom(z,3)+j binom(z+1,3)

such incidences. If this exceeds 2 binom(b,3), then some heavy triple has three common skew light neighbors, giving the forbidden regulus grid. The same argument applies with classes exchanged. Therefore the certificate needs to test only the finite weight/count profiles obeying the mass and degree inequalities above and determine whether each orientation either admits (1) or fails the strict triple inequality. If one orientation admits neither, all selected lines are coplanar. This is a necessary-condition enumeration, not an enumeration of possible geometric arrangements.

## 4. Exceptional heavy weights and the eight odd orders

For T=q(q−1), the certificate reports the following numbers of profiles (after degree filtering) and profiles not yet forced coplanar by §3:

    q       r    profiles  exceptions
    16      7       493       22
    17      8       569        3
    19      9       853        3
    23     11      1663        4
    25     12      2228        4
    27     13      2903        8
    29     15      3085        0
    31     16      3894        0
    32     16      4628        0
    37     19      7132        0

Every odd-order exception has u=3 and at least b=q−3 heavy lines of weight q−3. For q=16 all exceptions have u=3,4,5 and b≥12,11,12 respectively. We now use **all** active lines of the indicated heavy and light weights, not just good ones. In these cases each heavy line must meet q distinct light partners: its complementary residual weight u≤5 cannot be split into two positive weights ≥3. Let H and L count all heavies and lights. Then H≥b, L≤floor((T−bv)/u), L≥q. The certificate checks L<2q and b binom(q,3)>2 binom(floor((T−bv)/u),3) for every exception. If all heavies are pairwise projectively skew, this triple count yields the forbidden regulus.

If two heavies are projectively intersecting, their plane contains at least 2q−L>0 common affine light partners. For u=3 the plane contains at least 1+ceil(q/3) light partners of one heavy: use the degree-two plane inequality of §1 at one such intersection, and note that every inside line contributing to b_E−p_1−p_2 meets the heavy in an affine point and must be a light partner. With two heavies present the plane's mass is at least 2(q−3)+3(1+ceil(q/3))>3(q−2). The outside-line inequality forbids an outside light. Then every heavy is also inside the plane, since an outside heavy cannot meet q lights there at distinct points. This proves coplanarity in all u=3 exceptions, including q=16. For u=5 at q=16, already 2v+u(2q−L)>(q−2)u by the certificate, giving the same conclusion.

For u=4 at q=16, the triple incidence inequality gives a K3,3 of heavy/light affine intersections. If its three heavies are pairwise projectively skew, the regulus obstruction applies. Otherwise their intersecting pair's plane contains all three light neighbors; the third heavy meets them at three distinct points and is in the plane as well. This plane contains at least 1+ceil(16/4)=5 light partners, by the same degree-two plane inequality. If an outside light exists the outside-line bound is 56; the three heavies and five lights have exactly this mass, so they exhaust the plane. Equality in the outside-line bound forces every outside light to meet every other outside active line (otherwise at least one positive outside weight was lost in its derivation). There are at least eleven outside lights, since L≥16. These pairwise-intersecting lines must be coplanar or concurrent; concurrency is impossible since their total weight exceeds 16. All outside active lines also lie in their common plane E', since a line outside E' meeting them all would force concurrency at its sole point in E'. At each intersection of two outside lights, extra weight is necessary and the point must be a joint. Some inside line outside E' must participate, and it cannot be a weight-12 heavy. Hence an inside light is required; at most three outside lights can meet at such a point. The eleven outside lights therefore have at least ceil(binom(11,2)/3)=19 distinct intersection points requiring inside lights, whereas only five inside lights can supply at most one point each. Contradiction. If no outside light exists, all heavies also lie in the plane. This completes the exceptional profiles.

For any of the eight odd q, good lines necessarily have nonhalf weight. Sections 3–4 give a coplanar good complementary pair of mass at least qr. Removing the plane leaves mass T_1≤q(q−1−r). A nonempty residual has good nonhalf classes and would require mass ≥q r(q,T_1,1)>T_1, as checked for each q in the certificate. Thus all lines lie in one plane, impossible. This proves exactness for every previously unresolved odd order.

## 5. Half-weight graph plane lemma

For a selected family of n half-weight lines with affine intersection graph (or its off-deleted-plane restriction) of minimum degree D, a plane containing s selected lines satisfies

    s(D−s+2)≤n.

Indeed an inside line has at most s−1 inside neighbors, and an outside line can meet at most one inside line at an allowed point, since three half weights exceed q. If D>n/2 and D≥4, a triangle exists (adjacent vertices have a common neighbor), its three lines lie in a plane, and that plane contains at least D selected lines: for 3≤s≤D−1 concavity gives s(D−s+2)≥3(D−1)>n.

For initial half good lines, n≤2q−2, and D≥max(r,n−q+2): on a fixed half line the q−degree missing half weights are supplied by unselected lines of total mass ≤q(q−1)−qn/2. If a plane with at least s selected half lines has been removed, for n' residual good half lines the analogous bound is D'≥max(r(q,T_1,1),n'−q+s+1), since there are at least q−1 points off the removed plane and residual mass ≤q(q−1−s/2).

## 6. q=32

If any initial good nonhalf class exists, its complementary pair is coplanar by §3 and the zero-exception certificate. Its mass is ≥32*16=512. Remove that plane; residual mass ≤480 and residual r≥19 by §2. Nonhalf classes are impossible (32*19>480). There are at most 30 residual good half lines, so D≥19>n/2. Section 5 gives a second plane with at least 19 half lines. Remaining mass ≤480−19*16=176, residual r≥22, minimum mass ≥16*23>176. Thus all active lines lie in at most two planes with at least three half lines, forbidden by the inherited lemma.

Otherwise all initial good lines have half weight. Let n be their count, D=max(16,n−30), so 17≤n≤62. We claim some plane contains at least six selected lines. Suppose not. Fix a selected line L and its set A of a≥D neighbors. Each line in A has at most three neighbors within A: a common neighbor with L must lie in the plane of the two intersecting lines (the three intersections are distinct), which contains at most five selected lines. Each A line thus has at least D−4 neighbors among the n−a−1 lines outside A and L. The certificate checks

    D binom(D−4,2)>2 binom(n−D−1,2)

for every n in the interval. Counting pairs of those outside neighbors forces two lines sharing at least three A neighbors. Together with L these form a K3,3. Three pairwise projectively skew A lines would yield the forbidden half-weight regulus. Otherwise a projectively intersecting pair's plane contains all three opposite lines, then the third A line too, giving six selected lines in a plane. Contradiction. By the plane inequality in §5 and the checked strict exclusion of 6≤s≤14, there is a plane with at least 15 good half lines.

Remove it, leaving mass ≤752 and residual r≥17. If a nonhalf good complementary pair occurs, the simpler §3 test with T=752, A=B=17, k=1 gives zero exceptional profiles (1461 checked). Its plane has mass ≥544. The remaining mass ≤208 has r≥22, hence no nonempty residual. We are in the forbidden two-plane case.

Otherwise all residual good lines have half weight. The sharper D'≥max(17,n'−16)>n'/2 gives a triangle plane of at least 17 such lines. Remove it; residual mass ≤752−272=480, r≥18 with two planes removed. Nonhalf classes are impossible (32*18>480); at most 30 good half lines remain, so D≥18>n''/2 and a third plane has at least 18 half lines. After removing it the residual mass ≤192 has r≥21 and minimum mass ≥16*22>192. At most three planes contain all active lines, with at least three half lines. This is impossible. Hence M(32)=992.

## 7. q=16: initial nonhalf classes

If any good nonhalf class exists, §§3–4 give a coplanar complementary pair of mass ≥16*7=112. Remove its plane; residual mass ≤128, r≥8. A nonhalf residual pair would need ≥128 mass, so both classes must have exactly eight lines and exhaust the residual mass. A heavy line must then have a light partner at each of its at least 15 off-plane points, impossible with eight lights (all off-plane incident lines are residual and the only residual weights are complementary). Therefore all residual good lines have half weight and n≤16.

If n=16, they exhaust the residual mass; each has at least 15 off-plane partners, so they are pairwise intersecting and hence coplanar (concurrency exceeds total point weight). If n≤15, minimum degree ≥8>n/2 and §5 gives a plane of at least eight half lines. In either case remove that plane, leaving mass ≤64, r≥9, and minimum residual mass ≥8*10>64. At most two planes contain all active lines, including at least three half lines, forbidden by A69. This rules out the initial nonhalf case at q=16.

It remains to exclude the initial all-half good-class case. The next section uses a different deterministic polynomial bound rather than extending the previous finite profile test.

## 8. q=16: strict ordered-rank improvement and final half case

Here is the only ingredient taken from A40's concurrent complete proof, with a new strictness observation. For degree at most d<q, order the active lines and let j_L be the number of points of L already on previous lines. Restriction to L adds at most (d+1−j_L)_+ independent linear conditions on the current vector space of polynomials vanishing identically on the previous lines: the image of the restriction map is divisible by the product of the j_L distinct linear factors, or zero. Hence the total codimension is at most the sum of these quantities. For each 0≤j≤q,

    (d+1−j)_+ ≤ (d+1)(q−j)/q.

Every point of X is newly covered exactly once, so sum(q−j_L)=C. There is an intersecting pair of active lines (every point has at least two lines). Order them first. The second line has j=1, and the displayed inequality is strict at j=1 whenever d+1<q.

For q=16 choose d=7. The dimension binom(10,3)=120, while the codimension is strictly less than 8C/16≤120 (the strict slack is at least 1/2). Thus a nonzero polynomial of degree at most seven vanishes on all active lines. No probabilistic ordering or small-field DP is required. A minimum-degree polynomial consequently has r≥16−7+1=10 good complementary neighbors per good line.

If any good nonhalf class exists, §7 already excludes it using weaker r≥7. Otherwise let n be the number of good half-weight lines, and D=max(10,n−14). Then D is a lower bound for their full affine intersection graph degree, by §5; n≤30. Some plane contains at least three good half lines. Indeed, if no such plane exists, for a fixed good half line L its neighbors A are pairwise projectively skew (two meeting projectively and their common neighbor L would lie in one plane). They are independent in the affine graph as well. Each of the a≥D neighbors meets at least D−1 good half lines outside A and L. Since n−D−1≤13,

    a binom(D−1,2) ≥ 10 binom(9,2)=360
       > 2 binom(13,2)=156 ≥ 2 binom(n−a−1,2).

Counting pairs therefore gives two outside lines with at least three common A neighbors. With L these form the forbidden half-weight regulus. This proves the plane claim. By §5, if its count s of good half lines obeyed 3≤s≤D−1, we would have

    n ≥ s(D−s+2) ≥ 3(D−1) > D+14 ≥ n,

since D≥10 and D≥n−14. Hence the plane E contains s≥D≥10 good half lines.

Its total mass is at least 80. The inherited outside-line inequality b_E≤14c forces every active line not contained in E to have weight at least 6. At every point off E on such a line, all incident lines are outside E, so there are exactly two of complementary weights (three weights ≥6 exceed 16, and private points are impossible). Each outside line therefore has at least 15 distinct outside complementary partners. If a nonhalf weight occurs outside E, both distinct complementary classes have at least 15 lines, contributing mass ≥15*16=240, impossible since the remaining mass is at most 160. Thus all outside lines have weight 8.

The outside family is nonempty by the coplanarity obstruction. Its n'≤20 half-line graph using off-E intersections has minimum degree ≥15>n'/2. Section 5 yields a triangle plane E' containing at least 15 outside lines. After removing E' at most 160−15*8=40 mass remains, all of weight 8. Any line outside both planes has at least 14 points off both, at each of which it needs a distinct complementary partner also outside both planes. At most five lines remain, contradiction. All active lines lie in E union E', including at least ten half lines, forbidden by the inherited two-/three-plane lemma.

This completes q=16 with only the deterministic ordered restriction bound from A40, our separate nonhalf profile argument and the half-plane peeling above. It is an alternative to A40's probability/Lean point-profile machinery, with different finite arithmetic dependencies. Together with §§4,6 and the earlier A21/A69 results it resolves the original for all prime powers. As with A40's proof, independent review and external priority confirmation are still required; no verified increment or duplicate count.

## Reproduction and status

Run the exact integer [certificate](../certificates/near-universal-director.js) with Node.js. The finite loops enumerate every weight u, every pair of positive counts a,b≥r below the mass bound, and every allowed plane count s,t. The only filters are necessary inequalities proved above. Output was PASS, with the exact counts in §4 and 1461 residual q32 profiles. All numbers are well below the exact integer range of JS Number. Geometry, polynomial minimality, and source correspondence are analytic and not claimed to be end-to-end Lean-formalized. The initial graph-test proof was derived before the concurrent all-field result was seen; §8 explicitly credits A40's deterministic bound and adds its strict q=16 application and a different half-plane finish. The exact publisher HTML §7 Q1 was checked on 2026-12-06. Independent mathematical reviews of both routes and external priority remain outstanding. No verified original count increment; both proofs answer the same original.
