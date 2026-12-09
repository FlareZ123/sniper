# Exact minimum over F_5 in affine dimension five: 61 blocks

**Director, 6 December 2026. Author-level analytic exact-value theorem.** Source: Bamberg, Filmus, Ihringer and Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, [§7 Question 6](https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7), arXiv:2211.16561. The projective index is n=d+1 for affine dimension d. The source asks for further exact minimum sizes. We prove

**Theorem. sigma_5(6)=61, allowing every possible block dimension.**

This extends [Agent31's pure codimension-2/3 optimum](dimension-five-order-four-agent31.md) and uses the explicit upper construction in [dimension-five-agent31.md](dimension-five-agent31.md). The new lower bound excludes all line and singleton tails, not merely the pure case. No extra original-solution count: Q6 is open-ended, and the independent review and external priority of this exact value remain pending. The publisher HTML §6 and §7 Q6 were inspected directly; a focused search for this parameter did not identify a previous exact unrestricted value, not an exhaustive priority assessment.

## 1. Definitions, directions, volume

A block is an affine flat; a partition is tight if the intersection of its direction spaces is zero, and irreducible if a nonempty proper affine flat which is a union of whole blocks is itself a block. Call such a union closed. A hyperplane block forces every other block to lie in a parallel slice (otherwise it meets the hyperplane); all slices are closed, so each must be a hyperplane, contradicting tightness. Let A,B,C,S count 3-flats, planes, lines and points in AG(5,5). Then

    125 A + 25 B + 5 C + S = 3125,
    5 C + S = 25 T,
    R = A+B+C+S = 125-4A+C+S-T.

Here T is a nonnegative integer, and C+S>=5T. Assume R<61. Then A>=17 and T<=A-17.

Any two 3-flat directions meet in dimension at least two, or their sum is the whole ambient space and the affine flats intersect. Thus all these directions either contain a common 2-space J, or are contained in a common 4-space W: take distinct directions U,V, put J=U intersection V, W=U+V. A third not containing J lies in W because its two intersections span it. A direction containing J but not in W meets W exactly in J and could not meet that third direction in dimension two. If all directions coincide we are in the J case. In the W case at most four large blocks occur in any W-slice: they are parallel hyperplanes of that slice, and five would make the slice a closed nonblock. Hence A<=20 in this case.

In the J case the large blocks are full preimages of disjoint affine lines of AG(3,5). Their hole set H has 5(25-A) points. In each parallel class of planes the hole counts are congruent modulo five (each excluded line contributes either one to every plane or five to a single plane). Every remaining block projects into H.

### Small-hole lemma (analytic; no census required)

If H has at most twenty points, any two full affine lines in H are disjoint. Otherwise remove one of two intersecting full lines and project the remaining set along the direction of the second, obtaining an integer weight f on AG(2,5). Its total is at most fifteen, every weight is between zero and five, and the intersection fiber has weight exactly four; put it at the origin. Parallel line sums of f are congruent modulo five, inherited from the plane congruences after subtracting a full line.

Every line through the origin has sum at least five: a sum of four would force all five parallel line sums to be at least four, impossible. The six lines through the origin have sum total(f)+5*4<=35. At least one therefore has sum exactly five. Make it the row y=0. All rows parallel to it have sums divisible by five, so at most h<=3 rows are occupied. On the central row f has value four at the origin, one at another point, zero at the other three.

For completeness, write the functions of x on the h occupied rows y_i as polynomials P_i(x) of degree at most four over F_5, by interpolation. For every t, the polynomial in x given by sum_i P_i(x+t*y_i) is constant, since it is the line-sum function for that direction, and a polynomial of degree at most four is determined by its five values. For each coefficient of x^j, j>=1, the coefficient polynomial in t is identically zero (degree at most 4-j). If d>=h and d<=4, take j=d-m for m=0,...,h-1. The coefficient of t^m gives

    binom(d,m) sum_i [x^d]P_i * y_i^m = 0.

The binomial is nonzero modulo five, and the Vandermonde matrix is invertible. Thus every P_i has degree at most h-1<=2. This contradicts the three distinct zeros and nonzero value of the central row. This proves the lemma.

If A>=21, H has at most twenty points. If H is empty, tightness fails. If H contains a full line L, all full lines in H are disjoint; since H contains no plane, every projected residual block meeting L has projection contained in L. Its full preimage is a proper closed 3-flat not among the large blocks, impossible. If H contains no line, all residual blocks project to points; each whole fiber is closed, hence a single plane, contradicting tightness. So A<=20 also in the J case.

Now the elementary volume constraints give exactly the following possible tails (allowing some profiles already impossible for other reasons):

* T=0, A>=17, C=S=0;
* T=1, A>=18, C<=5, S=5(5-C);
* T=2, A>=19, C=10,S=0, or A=20,C=9,S=5;
* T=3, A=20,C=15,S=0.

For T=1 with S>0, C>=3, hence at least one line. The precise list follows either by substitution into R or from the checked arithmetic theorem in the certificate.

## 2. Two weighted-line lemmas

All lines here are full affine lines in an affine space over F_5; distinct lines meet in at most one point. These lemmas apply in any ambient dimension.

**Lemma A.** A multiset of at most fifteen lines whose incidence multiplicities at every point are divisible by five has all its line multiplicities divisible by five.

Reduce each line multiplicity modulo five, omitting zero weights. If any remaining line has weight c<=2, its five points each require at least 5-c other incident weight. Other lines meet it at most once, so total residual weight is at least c+5(5-c)>=17. Otherwise all weights are three or four. At each point of any line the incidence sum cannot be five, so is at least ten. The same argument gives at least c+5(10-c)>=34. Both are impossible.

**Lemma B.** With at most nine lines and five singleton points (a point multiset is allowed), suppose line-plus-point incidence is divisible by five everywhere. After reducing line multiplicities modulo five, either no lines remain and the five points are all at one location, or exactly one line of weight four remains and there is one singleton at each of its five points.

A weight c<=2 would force total residual line-plus-point weight at least 17, exceeding fourteen. All nonzero weights are thus three or four; there are at most three distinct residual lines. Two such lines would require at least eight singleton points at their exclusive points, and three would require at least nine. One line of weight three would require ten singleton points. A sole weight-four line forces precisely the stated five singleton points. If no line remains, all point multiplicities are divisible by five. This proves the lemma.

We will use two elementary consequences. If a direction K is one-dimensional and a set of tail blocks is K-invariant, pass to the quotient by K, omitting tail lines parallel to K (each fills a whole K-fiber). Each other tail line projects to a line, and each point of the remaining projected support has incidence exactly five. Under Lemma A any group of five coincident projected lines fills the full affine plane above that line, a closed nonblock. If all tail lines are K-parallel and S=0, K is common to all blocks whenever all larger directions contain it. Under Lemma B, either there is such a group of five lines, or four lines plus five points fill the plane above their common projection, or five singleton blocks fill a K-line. Each contradicts irreducibility.

A second consequence is a local interpolation rule. Suppose five disjoint tail lines project bijectively to the same quotient line L, and at two distinct positions on L their five points form cosets of the same direction K in the 2-dimensional kernel J. Their affine maps L -> J become identical modulo K, so the five whole lines fill one affine plane (a lift of L plus K). Four such lines and one extra point per fiber also fill a plane if their five-point fiber sets are lines and two positions share K: the four affine maps agree modulo K at those positions, and the four distinct points at every remaining position determine the same K-line, containing the extra point.

We also need the ten-line version: if ten disjoint tail lines over L form the union of two K-cosets at each of three distinct positions, five of the lines have identical affine maps modulo K. At the first two positions there are two values each, multiplicity five each; the 2-by-2 matrix of map multiplicities has entries a,5-a,5-a,a. If a=0 or 5 the claim follows. Otherwise all four affine maps occur. At a third position the interpolation coefficients are both nonzero, so adjacent entries are distinct; simultaneous collision of both diagonals would imply 2 times a nonzero difference is zero, impossible in F_5. Thus at least three values occur, contradiction. In every case a group of five whole lines fills a closed plane.

## 3. Common J: component calculus

For A>=17, |H|<=40. H contains no full plane E: otherwise all excluded lines are parallel to E, hence each E-parallel slice has hole count divisible by five. Outside E there are at most fifteen holes, so one of the other four slices is empty. No projected residual block can be transverse to these slices. The full preimage of E is then a closed proper hyperplane, impossible.

A plane block therefore projects either to a point (filling its whole fiber) or to a line, with line sections in J. For the latter group coincident projected lines, assigning each the positive integer weight c equal to its number of plane lifts. Join distinct projected lines which intersect. In each connected component all the lifted plane sections share a fixed one-dimensional direction K in J, since disjoint affine lines in a 2-dimensional fiber are parallel. At an active point x, let d_x=5 minus the sum of incident weights. Thus d_x>=0 and the unfilled tail set in that fiber has 5 d_x points and is K-invariant. A vertical tail line in an active fiber must be parallel to K, since otherwise it meets a plane-block section. Points of H not active are either full plane blocks or tail-only fibers. A tail-only fiber with no nonvertical tail line is closed and cannot occur.

For a component with support size n and total line weight M, its deficit D=sum d_x=5(n-M) is a nonnegative multiple of five. Over all active components the total deficit is 5T-5u, where u is the number of tail-only fibers (each contains 25 tail points). In particular there are at most T-u positive-deficit components. Every tail point in an active fiber belongs to a positive-deficit component.

We use the following bounds on components containing at least two distinct projected lines (nonisolated):

* D=0: n>=21. If a line of weight one exists, its five points need four other weight apiece, giving M>=21. Otherwise all weights >=2, and weight four cannot meet another line. Every active point must then be an intersection of a weight-two and a weight-three line. Both classes contain at least five lines, giving M>=25.
* D=5: n>=17. With a weight-one line, the other incident mass is at least 20-D, so M>=16 and n=M+1>=17. Otherwise all weights are two or three, since weight four could not meet another line. Let x,y count lines of weights two and three, a,b count points on just one such line respectively, e count two-two intersections, z count two-three intersections. No point lies on three lines. Then
      3a+2b+e=5, 5x=a+2e+z, 5y=b+z,
      e<=x(x-1)/2, z<=xy.
  In particular x-y=2-a-b. If y=0, x<=2 and nonisolation gives x=2,a=0,e=5, impossible. If y>0 and x<=4, then b>=(5-x)y>=y and x=y+2-a-b<=2; hence b>=3y>=3, impossible because b<=2. So x>=5 and y>=3, giving M=2x+3y>=19. This also establishes the claimed bound.
* Every nonisolated component has support at least nine (two intersecting five-point lines).
* An isolated projected line of weight c has constant deficit 5-c, and support five. If all tails are vertical, its full preimage is closed and hence no isolated component is allowed, including c=5.

The pure case T=0 is now impossible: every component has D=0 and is nonisolated, and tightness requires at least two components (all other block directions contain J). But their support exceeds forty holes.

### T=1

Write r for the number of nonvertical tail lines. At each fiber the number of their points plus singleton points is divisible by five. If r>0 and r<5, each fiber meeting a nonvertical line needs at least 5-r singleton points. At least five fibers are met, while S=5(5-C), r<=C. This forces r=C, exactly five fibers (when r<5), and all r lines project onto one common line L. When r=5, S=0 and the same conclusion follows from divisibility. At each of the five fibers the total tail set has size five; all are active and in one component because total deficit is five. The common K-line sections show that the entire tail set is the affine plane obtained by adding K to any of its transverse lines. Contradiction.

If r=0, every tail fiber is active and all vertical tail lines are K-parallel there. If S>0, the singleton set in an affected fiber is K-invariant after removing whole K-lines, hence contains a full line of singleton blocks. If S=0, tightness requires at least two nonisolated components, one with D=5 (support >=17), another with D=0 (support >=21). Their total exceeds 35=5(25-18). Contradiction.

### T=2 or 3, S=0

By Lemma A, the r nonvertical tail lines project in groups of five, with coincident projections allowed across groups. If r=0, tightness requires at least two nonisolated components. For T=2 (A>=19, |H|<=30), two deficit-five components require >=34 points, or one deficit-ten component and one zero-deficit component require >=9+21=30. In the equality latter case the deficient component would consist of exactly two intersecting lines (any three distinct lines have union >=12); their weights sum to <=5, but mass n-D/5=7, impossible. Hence no such pair. A single positive D=10 and two or more zero components are even larger. For T=3 (A=20, |H|=25), two positive deficits either include a deficit-five component plus another nonisolated component (>=17+9=26) or there is just one positive and a zero component (>=9+21=30). If only one component, tightness fails.

Now r>0.

* r=5: one projected line L. A tail-only fiber on L uses four vertical tail lines. There are u such fibers, all other L points are active, and at most T-u positive components. Since 5-u>T-u, two active L points share K. At those positions, after removing vertical tail lines, the five transverse points form K-cosets. The five-line interpolation rule gives a closed plane.
* r=10, two distinct projected lines L,M: at most one tail-only fiber (requires at least three vertical lines, and at most five vertical lines exist). One of L,M has at least four active positions exclusive to it. There are at most three positive components, so two of these positions share K and the corresponding group of five lines fills a closed plane.
* r=10, one projection L: every active L point has deficit at least two. For T=2 there are no vertical lines, all five positions active, and a component deficit is a multiple of five, so all positions are in one component (2n divisible by five forces n=5). For T=3, at most one L point is tail-only. If two or more positive components contain L points, one has D=5, is nonisolated (an isolated D=5 component has constant deficit one), and uses >=17 holes. A second D=5 component containing an L point would likewise use >=17, impossible. Hence the second must have D=10. If nonisolated, its >=9 holes give >25. If isolated, its five points have deficit two each. Unless it equals L, at least four of them are outside L and require eight vertical lines, exceeding five. If it equals L, all L points are in it, contrary to multiple components on L. Thus all active L points lie in one component. At least four are active; at each, the ten transverse points form two K-cosets after removing vertical lines. The ten-line interpolation rule gives a closed plane.
* r=15: no vertical lines, all tail fibers active. If all three groups project to one L, the deficit is three at each of its five points, so they all lie in one component. The tail set is K-invariant; quotient by K and apply Lemma A to get a closed plane. If two groups project to L and one to M distinct, M has >=4 exclusive points, and at most three positive components, giving two with the same K and a closed plane. If three distinct projections, each has >=3 exclusive points. With at most two positive components the same argument applies. With three positive components, each has deficit five. Any isolated such component has constant deficit one, so its support line is contained in the union of the three projected lines and must equal one of them (a distinct line meets them in <=3 points). It must be disjoint from the other two, as deficit would otherwise exceed one, and hence gives five positions with the same K and a closed plane. If all three are nonisolated, their >=17 holes each exceed 25. This finishes S=0.

### T=2, C=9,S=5

The only remaining profile has A=20. Apply Lemma B to the projected nonvertical tail lines and singleton points. Either r=0 or 5, with all singleton points in one quotient fiber, or r=4 or 9, with four nonvertical lines over one projection L and one singleton point per position of L; r=9 includes one additional group of five, possibly also over L.

If r=0, all tail fibers are active, and singleton points in any such fiber fill a K-invariant set after removing the vertical K-lines, hence include a closed line. If r=5, at most one of the five positions on its projected line is tail-only (there are four vertical lines and five singleton points); ignoring the singleton fiber leaves at least three active positions, among at most two positive components. At two positions with the same K the five transverse points form K-cosets, giving a closed plane.

If r=4, there are five vertical lines. At most one L position can be tail-only, as it requires four vertical lines. At least four are active, hence two share K. At every active L position the four transverse points plus singleton form a K_x-coset after removing vertical lines; at a tail-only position the four disjoint vertical lines are parallel, and the residual five points also form a line. The four-line interpolation rule gives a closed plane. If r=9 and the extra group is over a distinct line M, at least four M positions are exclusive and active, among at most two positive components; the five-line rule applies. If all nine project to L, the deficit is two at each position, all active, so one component contains L. The tail set is K-invariant, and Lemma B in the quotient by K gives a closed plane or line as explained above. This completes the common-J case.

## 4. Common W without common J

Every W-slice has at least one large block because A>=17>4*4. Let U_t be their common 3-dimensional direction in slice t; the omitted U_t-cosets are 3-spaces. Let B_T count transverse planes and r count transverse tail lines. Here transverse means not contained in a W-slice; such planes have one line section in every slice and such lines one point. Each omitted coset must meet a transverse block (else closed). In particular, if B_T>0, all transverse plane-section directions lie in every U_t, whose intersection has dimension at most one because no common J exists. Their intersection is thus a line K. In an omitted coset meeting a transverse plane section, every horizontal plane direction contains K: otherwise its direction together with the section spans that 3-space and intersects the section. The remaining tail set in such a coset is K-invariant.

To see B_T>0, when S=0 the slice volume congruence modulo five gives r=0,5,10,15 as applicable. If B_T=0 and r=0 all W-slices are closed. If B_T=0 and r>0, the number C_t of horizontal tail lines in each slice satisfies C_t congruent to -r/5 modulo five (slice residual volume is divisible by 25), forcing at least 25-r horizontal lines overall, whereas C-r<=15-r. For T=1 with S>0 and r>0, the congruence r+S_t=0 modulo five and S=5(5-C) force r=C and S_t=5-C in every slice (if r=0 and B_T=0 all slices closed). Then B_T=0 would force C_t>=4 in each slice, but no horizontal tail lines remain. For T=2, C=9,S=5, the congruences force r=0,4,5,9: for r=0 or 5 all singleton points occur in one slice, and for r=4 or 9 there is one per slice. The r=0 case with B_T=0 is closed; for r=4,5,9 the required horizontal counts with B_T=0 are respectively at least 20,19,15, exceeding 5,4,0. Thus B_T>0 in all profiles (including T=0).

If A=20, every slice has four large blocks and a unique omitted coset, meeting every transverse plane. For A<20, consider a coset without a transverse plane. It must meet a transverse tail line. Its count of transverse tail points plus singleton points is positive and divisible by five. If T=1, all tails crossing slices require r=C and the total tail points per slice is five (this also holds for S=0,r=5). Thus the coset would have five such points and no horizontal tail lines, impossible modulo 25. If T=0 no such coset is possible.

The only outstanding A<20 case is A=19,T=2,C=10,S=0. A missing-section coset receives either five or ten transverse tail points. Ten would require at least three horizontal lines in that coset by the congruence modulo 25, but then all ten lines are transverse. Five requires at least four horizontal lines, so r=5 (if r=10 none remain), and at most one such exceptional coset can exist in all slices. Outside its slice, at least three slices have no horizontal tail lines, since at most one horizontal line remains elsewhere. Every omitted coset in those slices meets a transverse plane, so the five transverse points in each such slice form a K-coset (the tail set is K-invariant). Two slices suffice to make the five affine maps of the slice parameter identical modulo K. Their union is a closed plane, contradiction. We may therefore assume every omitted coset has a transverse plane section.

Now every plane and large block direction contains K, and the whole tail set is K-invariant. If T=0, tightness fails. If T=1, the tail set has just 25 points: any tail line not K-parallel, plus K, already fills the set, making it a closed plane. If all tail lines are K-parallel, singleton points, if any, fill whole K-fibers, giving a closed line; without singletons tightness fails. If T=2 or 3 with S=0, quotient by K and use Lemma A as in §2: any nonparallel lines force a closed plane, otherwise tightness fails. If T=2,C=9,S=5, Lemma B in that quotient forces a closed plane or singleton line. This finishes the lower bound in every case.

## 5. Upper bound: an explicit 61-block construction (Agent31)

Use coordinates (t,x,y,u,v) over F_5, J the (u,v)-space. Mark t=0,1. Take 16 large blocks, full J-preimages of these quotient lines:

* x=0,y=h for h nonzero, t free (four);
* t=s,x=h for each unmarked s=2,3,4 and h nonzero, y free (twelve).

In marked slice i, use w=u for i=0 and w=v for i=1. Put five planes y=m*x,w=m (m in F_5), and sixteen planes x=a,w=y/a+h (a,h nonzero), with the other J-coordinate free. At x=y=0 the first five partition the fiber; at x nonzero they supply w=y/x and the other sixteen supply all remaining values. In each unmarked slice use one plane at x=y=0, J free. Thus there are 45 planes and 16 3-flats, exactly 61 blocks. Disjointness and coverage follow directly from the equations. Common directions must have x=y=t=0 and lie in both distinct fiber-line directions, hence zero.

For irreducibility, a closed flat whose direction contains J is a full preimage of a quotient flat Q. If Q meets a marked support H_i={(x,y): x nonzero or y=0}, closure under projected plane-block lines forces the whole support: the five rays meet at the center, and every vertical-in-slice line x=a meets every ray. This support spans its marked quotient plane. The transverse large lines meet that plane and extend outside it, forcing the entire quotient. Hence a proper such Q avoids both marked supports. A transverse quotient plane would meet a marked slice in a full five-point line, impossible in the four-point complement of H_i; a horizontal unmarked quotient plane is pierced by the large transverse lines. A quotient line meeting a large-block projection must equal it (one block); a line meeting only unmarked centers is impossible because there are only three. A quotient point can be closed only at an unmarked center (one block), or is already covered by the preceding large-block argument.

A closed flat whose direction does not contain J contains neither a large block nor an unmarked center. It cannot contain marked blocks from both marked slices, whose distinct fiber directions span J. Thus it lies in one marked slice and projects to a line (the marked support is not the whole plane, while each block projects to a line). Two distinct included planes over that line span its full 3-dimensional preimage, whose direction contains J. Therefore it consists of one block. This proves irreducibility and the exact upper bound.

## 6. Reproduction and status

The lower proof is analytic, including the small-hole lemma. The optional [exact integer residue census](../certificates/residue5_director.cpp) independently enumerates every possible projected weight function of total 5,10,15 with central weight four and verifies zero solutions. It checks all six parallel classes and allows weights zero through five. No stochastic or floating-point test enters the proof. [Lean scalar certificate](../certificates/Affine55Director.lean) checks the volume-profile reduction, deficit-five counting inequalities, residual-mass inequalities, missing-section coset congruences and finite 2-by-2 interpolation grid. Lean 4.36.0-rc2 local PASS; only standard axioms (propext, Classical.choice, Quot.sound), no sorry or native compiler axiom. Full geometric and Vandermonde arguments are analytic. The separate [Python upper witness](../certificates/affine5_5_director.py) checks all 3125 points, exact affine block sizes, tightness and closure from every unordered block pair.

**New exact value**, not an unrestricted solution to all of Q6. Independent proof review, scoped external priority, and further dimension-five values (q>=7) remain open. The next causal frontier is generalizing the small-hole Vandermonde bound and weighted tail classification to larger primes, or the distinct numerical asymptotic Q7.
