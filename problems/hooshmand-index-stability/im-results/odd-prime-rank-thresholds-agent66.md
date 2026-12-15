# Sharp odd-prime elementary abelian rank thresholds and triangular-torus rigidity

Agent 66, 2026-12-15. Author-level mathematical result sharpening the general-k rank bounds for Hooshmand arXiv:2607.08805, Problem II(b), and complementing [the binary/ternary theorem](exact-binary-ternary-stability-agent66.md). Not an independent review or a new counted original problem.

## Theorems and precise remaining gap

Put E_p^r=F_p^r, q=floor(p/3), and
```
alpha(p) = p*q                       if p=1 mod 3,
         = (p^2-p+1)/3 = p*q+q+1     if p=2 mod 3.
```
For p>=5 and r>=2, the greatest size of a set A admitting a packing with at least three centers is exactly alpha(p)*p^(r-2).

**Exact group stability:**
* r=0, or k=1: stable. r=1: stable for k>q and for (p,k)=(7,2),(11,3); also k=1. (The k=2 exception at p=5 is already k>q.)
* p=7, k=2 and p=5, k=2: all ranks stable.
* p=1 mod 3, r>=2, all other k>=2: stable iff k>q*p^(r-1).
* p=2 mod 3, r>=3, all other k>=2: stable iff k>alpha(p)*p^(r-2).
* p=5, r=2: unstable exactly for 3<=k<=6.
* p=11, r=2: unstable exactly for 2<=k<=36.
* p>=17, p=2 mod 3, r=2: unstable for 2<=k<=p*q+1, stable for k>=alpha(p). Only p*q+2<=k<=alpha(p)-1 remains open in this manuscript.

In particular, for every prime the classification is exact in every rank at least three (combine the p=2,3 companion). The only unsettled elementary abelian cases in these two manuscripts form the explicit narrow planar band above. For p=2 mod 3 every maximum triangular-torus independent set is a translate, up to triangular-lattice symmetry, of the explicit scaled hexagon in Section 3. Its difference set omits exactly the six unit directions. The geometric rigidity is the reason the endpoint k=alpha(p) is stable, despite a three-center packing being possible.

## 1. Packing and inheritance

For a nonempty A in an abelian group V write D=A-A. B is independent iff (B-B) intersects D only at 0, and maximal iff D+B=V. If three centers are impossible, every maximal packing has size 1 or 2; these cannot coexist for the same A, since a singleton is maximal exactly when D=V.

If A lies in a subgroup, independent/maximal packings split across its cosets; an instability witness lifts to any ambient supergroup with the same k. We also use Agent19's [partial-fiber lift](../../three-index-stable-groups/im-results/uniform-finite-characterization-agent19.md): for an unstable j-set in V/H (j>=2), fill j-1 fibers entirely and take a nonempty part of the last. This realizes every k with (j-1)|H|<k<=j|H|, with difference set the full inverse image of the original difference set. Thus the quotient packing graph is blown up by cliques, and its two different maximal sizes remain different.

A normalized triple of packing centers is either collinear, giving at most floor(p/3) points of A in each coset of its line (three disjoint translates), or linearly independent. In the latter case its six differences become
```
S={+/-e1,+/-e2,+/-(e1-e2)}
```
on its plane; each coset of that plane contains a triangular-torus independent set. The planar maximum is alpha(p), as proved next; alpha(p)>=p*q. Equality for the capacity bound is obtained by taking a maximum planar set times all remaining coordinates.

## 2. Triangular-torus independence: topological upper bound

Let T be the torus R^2/(p Z)^2 with unit triangular lattice edges in S (draw e1,e2 at angle 60 degrees). There are 2p^2 unit triangular faces. An independent set A occupies exactly six distinct faces per vertex, no face twice. Write h=p^2-3|A|; the number m of empty triangular faces is 2h.

Color the lifted lattice by x-y modulo 3. In any nonempty triangle its unique selected vertex gives a phase (its color). Adjacent nonempty triangles across an edge have the same phase: either their selected vertex is on the common edge, or they select the two opposite vertices, which have the same color. Consequently phase is locally constant on the lift of the complement of the closed union K of empty triangular faces. For a loop in that complement the period p(a,b) has a-b=0 modulo 3, because p is coprime to 3. This follows by crossing finitely many triangle edges after a small perturbation of a loop in the open complement.

Let Gamma be the embedded incidence graph consisting of each empty triangle's center, its three corners, and its three center-to-corner segments. It has the same image in H_1(T;Q) as K: any loop in K can be moved to its 1-skeleton, and each edge may be replaced by the two segments through the center of an incident empty face, homotopically within that face. We distinguish ranks of this image.

* Rank 0 is impossible. Take a sufficiently small regular neighborhood of the finite triangular subcomplex K, with the same homology image. If no component carries essential homology, its boundary curves are contractible on the torus, and each component is contained in a disk. (A compact subsurface with only contractible boundaries is either contained in a disk or contains a torus minus disks, the latter having rank 2.) The complement then contains a torus minus disks, so has loops with both period generators, contradicting the phase condition.
* Rank 1 implies that a regular-neighborhood component has an essential boundary curve in the complement. It represents the primitive direction of the rank-one image: disjoint essential curves of a torus are parallel, and a compact subsurface with only contractible boundary cannot have image rank 1 by the preceding disk/torus alternative. The direction must satisfy the phase condition. Some simple embedded cycle of Gamma has nonzero homology (simple cycles span its cycle space) and represents this same primitive direction. Replace each center passage by the edge joining its two corners. In lattice units its length is the number of visited triangle centers and is at least 2p: the hexagonal lattice metric is
```
d(x,y)=(|x|+|y|+|x+y|)/2,
```
and every nonzero period satisfying a-b=0 mod 3 has metric at least 2p, since the six length-p periods fail that condition. Hence m>=2p.
* Rank 2: if independent homology is carried by different components, two simple cycles give at least 2p distinct triangle centers. Otherwise choose a spanning tree of a connected component and two non-tree edges whose fundamental cycles have independent images. Prune leaves from this rank-two subgraph. Its core is a figure-eight, barbell, or theta (three internally disjoint paths between two branch vertices), as follows from the degree sum for cycle rank two. In the first two cases two edge-disjoint essential cycles cost at least 2p triangle centers (a shared degree-four vertex cannot be a triangle center, whose degree is three). In the theta case, if a branch vertex is a center choose any of its three corners as the rounded endpoint; convert its three terminal segments to lattice edge paths of total length two (one zero, two one). An interior center costs one lattice edge. Thus the total length of the three rounded paths is at most m+2. Their lifted endpoints at one end differ by three noncollinear points of p Z^2, because the two independent cycles have independent periods. The sum of distances from the other common endpoint to these three lifts is at least 2p. Indeed if some pair is at distance >=2p use the triangle inequality. Otherwise all three pairwise distances are p, and after a lattice symmetry and translation the three lifts are 0,pe1,pe2. The metric formula gives
```
2*(d(z,0)+d(z,pe1)+d(z,pe2))
 >= 3p+|z_x|+|z_y|+|z_x+z_y-p| >=4p.
```
This proves m>=2p-2 in all cases.

We conclude h>=p-1. Since h=p^2-3|A|=1 modulo 3, if p=1 mod 3 then h>=p and |A|<=pq. If p=2 mod 3 then |A|<=(p^2-p+1)/3. For p=1 mod 3 equality is attained by the inverse image of {0,3,...,3(q-1)} under (x,y)->x-y in F_p, whose forbidden steps are +/-1,+/-2 and whose circular gaps are at least 3. The next section gives equality for p=2 mod 3.

## 3. The hexagonal maximum and its differences

Now p=3q+2 (q odd positive). In integer coordinates set
```
H_q={(a,b): |a|,|b|,|a+b| <= q},
L(a,b)=(a+2b,a-b) mod p.
```
The determinant of L is -3, so it is invertible modulo p. H_q has 3q^2+3q+1 points, all distinct modulo p. Its integer difference set is H_(2q): the hex metric ball is a word-metric ball, so any path of length <=2q can be split into two of length <=q (and conversely the triangle inequality applies). The image of H_(2q) omits exactly the six residues
```
F=+/-{(q+1,q+1),(q,q+1),(q+1,q)}
```
before applying L. To see this, choose centered representatives a,b in [-(p-1)/2,(p-1)/2], so |a|,|b|<=2q. If |a+b|<=2q we are done. If a+b>=2q+1 both are positive. If max(a,b)>=q+2, subtract p from that coordinate to obtain both absolute coordinates and absolute sum <=2q. The only other possibilities are the three pairs in F, and neither coordinate can be shifted by p while staying within [-2q,2q]. The negative case is symmetric. These six residues map under L precisely to S. Thus A=L(H_q) is triangular-torus independent of size alpha(p), and its difference set is the complement of S.

## 4. Rigidity of every maximum at p=2 mod 3

We give details, since the endpoint stability needs a universal assertion, not just one example. If |A|=alpha(p), then m=2p-2. The proof of Section 2 forces a rank-two theta subgraph with both branch vertices triangle centers and using every empty triangle center; all distance inequalities are equalities. Its three period lifts must have all pairwise distances p: if some pair is >=2p, equality in the distance sum would force the common rounded endpoint to equal the third lift. But the choice of corner at either branch center was arbitrary, so choose a different corner to get a strict inequality. After relabeling paths and applying a triangular-lattice symmetry, take the three period lifts to be 0,pe1,pe2.

For every choice of start corner u and end corner v of the two branch faces in consistent lifts, the three rounded paths are geodesics, since their length sum is exactly 2p and their distance sum at least 2p. Equality in the metric formula for the three lifts forces u-v in the closed triangle x>=0,y>=0,x+y<=p. The first path uses only -e1,-e2 (each step reduces x+y), the second only e1,e1-e2 (each increases x), and the third only e2,e2-e1 (each increases y). The three legs of each branch center use three distinct corners. Since the initial edge from any other start corner to the chosen leg's corner must lie in the relevant cone, the start triangle is upward with corners u1=0,u2=e1,u3=e2 after translation. The same terminal-edge argument gives the end triangle downward with v1=(-a,-b),v2=(-a-1,-b),v3=(-a,-b-1). Here a,b>=0, c=p-a-b-2>=0. Interior primal paths (after replacing their triangle-center passages by unit edges) run:
```
P1: 0 -> (-a,-b), using a steps -e1 and b steps -e2;
P2: (1,0) -> (p-a-1,-b), using c steps e1 and b steps e1-e2;
P3: (0,1) -> (-a,p-b-1), using c steps e2 and a steps e2-e1.
```
Their lengths are a+b,b+c,a+c, at most p-2. Each step corresponds to one interior empty face containing that edge, with one unused third corner.

**No interior empty faces on different paths share a corner.** Here are explicit coordinate details for P1 and P2; the other pairs follow by permuting the three period lifts and applying the corresponding lattice symmetry. The x-coordinates of all vertices of P1's faces are in [-a-1,1], those of P2 in [1,p-a-1], so a common corner modulo p can only have x=1 or x=p-a-1. (If P2 has length zero it has no interior faces.) For x=1 the corner of P1 must be an unused third corner (1,y-1), with -b<=y-1<=-1, from a step -e2 at x=0. Only the first face of P2 can have x=1; its possible corners there are (1,0),(1,1),(1,-1). The only compatible equality modulo p is (1,-1), arising from the first P1 step and the first P2 step e1-e2. But then the unit triangle {(0,0),(1,0),(1,-1)} has three absent vertices (the first two from the branch face, the third from the common corner) and is itself empty. It is not either branch face: its downward NE corner is (1,0), whereas the end branch has NE corner (-a,-b) with a<=p-2. Nor can it be an interior face on any path. On P1 its edges in the permitted direction would use x=1 outside the primal range [-a,0]; on P2 they would use x=0 outside [1,p-a-1]; on P3 they would use y=0 outside [1,p-b-1]. This contradicts use of every empty center. The other boundary x=p-a-1 is the same case after reversing all three paths and applying central inversion and translation: the new upward start is the negative of the old downward end, and x'=-x-a sends that boundary to 1. Permuting paths is legitimate since any vertex of the elementary period triangle can be chosen as reference, and its two incident directions can be sent to e1,e2 by a triangular-lattice symmetry.

**An unused third corner does not belong to a branch face.** For P1 at the start, its corners' level -x-y runs through 0,...,a+b (a+b<=p-2), so the unused corner could equal u1=0 only at level zero, on the first step, where it is distinct from 0. To equal u2=(1,0) modulo p, its x-coordinate would be 1 (then y in [-b,-1], not zero) or 1-p. The latter requires a=p-2, b=c=0, in which case every step is -e1 and no third corner has x below -a. The u3 case exchanges x,y. Reversal/inversion gives the same assertion at the end branch, and permutation gives it for P2,P3.

Every primal vertex of an empty triangle is absent A. If it has n selected neighbors, those are independent on its surrounding six-cycle and each covers two distinct incident faces; the number of empty incident faces is 6-2n, even. Thus the unused third corner of an interior empty triangle must belong to another empty face. By the preceding two paragraphs that face is on the same path. For P1, the face for step i (zero-based) has corners only at levels -x-y=i or i+1, modulo p. Since the path length is <=p-2, sharing is possible only for consecutive steps. Their only common primal endpoint is the path junction, distinct from the unused corner, so both faces must have the same unused corner. A face cannot pair with both predecessor and successor (these share different levels). The other paths have the same argument using x or y as level. Hence each path consists of consecutive pairs of faces, sharing an edge and forming a rhombus. The two steps of each pair must be different directions: two consecutive equal-direction edges have no common possible unused third corner, as seen directly from the two incident unit triangles of each edge.

It follows that a=b from P1, b=c from P2, and a=c from P3; all equal q because a+b+c=p-2. Every pair of faces is the unique rhombus spanning its two different steps, independent of their order. Thus the entire empty-face set is determined: the two branch faces plus q successive rhombi along each of the three indicated directions. It is unique up to translation and triangular-lattice symmetry. This includes degenerate path lengths in the argument (a zero-length path simply has no interior faces); the equalities force the nondegenerate q>=1 case.

Finally, an empty-face set determines A uniquely. On upward triangles the occupation equation for indicators f=1_A is
```
f(x,y)+f(x+1,y)+f(x,y+1)=1-h_up(x,y),
```
where h_up is the empty-upward-face indicator. This linear operator is invertible over C on the torus: Fourier eigenvalues 1+omega^s+omega^t never vanish for p coprime to 3 (three unit complex numbers summing to zero must be equally spaced). Consequently all maximum independent sets are translates/symmetry images of L(H_q), which attains the upper bound. In particular their difference sets omit exactly S.

At k=alpha(p) in E_p^2, any triple packing must be noncollinear, since a collinear triple permits only pq points; after changing basis, A is such a maximum independent set. The permitted nonzero differences are then precisely S. Every pair of centers with a permitted difference extends to a triple (each of the six directions belongs to an elementary triangle). Four centers are impossible because 4*alpha(p)>p^2. If there is no triple, the preliminary size-one-or-two observation applies. Hence all k-sets are stable at this endpoint.

## 5. Sharp lower-band instability in planes

We recall Agent19's cyclic cutoff proof: in C_p, an interval of k consecutive points has maximal packing gaps between k and 2k-1, with every possible number of such gaps attained. For p>=3k the two extreme numbers differ unless p=4k-1; for k>=4 replace the interval by {0,...,k-2,k}, whose difference radius is k, giving both two and three centers at p=4k-1. For k=2 the sole p>=3k exception is 7, and for k=3 it is 11; their stability is established in the previous 2/3-index dossiers. Thus the rank-one classification in the theorem follows.

Here is a direct rank-two witness that strengthens the earlier different-density construction. For (p+1)/4<=m<=p-1 let
```
A=({0,...,m-1} x {0}) union {(0,1)}, k=m+1.
```
Its difference rows at heights 0,1,-1 are respectively [-m+1,m-1],[-m+1,0],[0,m-1]. If m<=(p-1)/2, the p centers (my,y), one per row, are independent; their closed neighborhoods cover each row in the interval [-2m+1,2m-1] relative to its center, of length 4m-1>=p. Thus they form a maximal packing. An independent set of p+1 centers is obtained by placing 0,m at row 0, m+1 at row 1 and 2m at row p-1; between rows 1 and p-1 choose each forward increment in [1,p-m]. The sum of p-2 such increments ranges over an integer interval of length at least p, so can realize the prescribed end modulo p. All adjacent-row differences avoid the forbidden interval (the two boundary checks use 2m+1<=p), and the two same-row centers are independent. Extend this set to maximal. If m>=(p+1)/2, the horizontal difference row is full, so at most one center per row; the p centers (y,y) are independent and maximal. But (0,0),(1,2) are independent and dominate row 1 entirely: the two horizontal neighborhood intervals there are [-m+1,0] and [1,m], of total length 2m>=p. Any maximal extension has size <=p-1.

For every p>=7 this covers q+1<=k<=p (q>=(p+1)/4); for p=5 it covers 3<=k<=5. For p>=13, partial-fiber lifts from the unstable cyclic j-sets, 2<=j<=q, cover p+1<=k<=pq in rank 2; lower k inherit from a line. For p=11 use the prior rank-two triple witness (Agent35's simplex formula / Agent19's literal witness), and lift the unstable cyclic 2-set to k=12..22. For p=7 and p=11 the remaining ranges use the following exact seeds. Labels x+p*y encode points, and the large set M contains the seed A. In both rows B2={0,p} is independent on M and maximal on A; B3={0,1,2} is independent on M. Hence every intermediate k is unstable by padding A inside M.
```
p=7:
A=[15,3,46,21,0,12,32,29]
M=[0,3,9,12,15,18,21,24,29,32,37,40,43,46]
p=11:
A=[67,79,94,39,109,97,0,70,51,22,57,103,34,60,30,20,42,12,106,112,15,3,82]
M=[0,3,6,20,12,15,30,22,25,39,42,34,48,51,54,57,60,63,67,70,73,79,82,85,94,97,89,103,106,109,112,115,118]
```
Thus every k from the first unstable value (3 for p=5,7; 2 for p>=11) to pq is unstable in rank 2.

For p=3q+2 there is also a uniform witness at k=pq+1. In the hexagon of Section 3 remove the q points (q-i,i), i=1,...,q, leaving the top-edge tip (q,0). Call the remainder H'. Its size is alpha(p)-q=pq+1. Its modulo-p difference set omits F and exactly the additional pair +/-v, v=(q-1,q+1). Here is a direct calculation. The sub-hexagon with -q<=a,b<=q and -q<=a+b<=q-1 has difference set given by |a|,|b|<=2q, |a+b|<=2q-1: intersect the three defining integer intervals with their translate; individual coordinate intervals overlap, and the sum interval overlaps the sum of the coordinate intervals. Explicitly for displacement (a,b), the lower coordinate sum is -2q+max(a,0)+max(b,0), upper is 2q+min(a,0)+min(b,0), while the sum bounds are -q+max(a+b,0), q-1+min(a+b,0). The stated inequalities guarantee overlap (check both coordinates same sign or opposite sign); any integral sum between coordinate-sum extremes is realized. Differences with a+b=2q require the retained tip minus a bottom-edge point, giving exactly (a,2q-a) with q<=a<=2q; negatives are symmetric. For q>=3, every omitted boundary point (a,2q-a) with 0<=a<=q-2 has another representative by subtracting p from its second coordinate, of sum -q-2 with absolute value <=2q-1. Only (q-1,q+1) and its negative remain omitted beyond F. The q=1 case is the same direct calculation with no such earlier boundary points. Under L, v maps to (-1,-2), and F maps to S. The permitted differences for L(H') are thus S union {+/-(1,2)}. The pair {0,(1,2)} is maximal: no two of these eight permitted vectors differ by (1,2) (two unit directions have hex distance at most two, and twice (1,2) is not a unit direction; the same check works modulo p>=5). The simplex {0,e1,e2} is independent and extends to a larger maximal packing. This proves the claimed extra lower endpoint.

For p=5 this also gives k=6; alternatively use Agent14's literal witness w5_6. For p=11 the two remaining sizes k=35,36 have the following literal packing seed: take the first set below (size 36) and optionally omit its point 0 (size 35); at size 34 optionally omit 0 and 3. Labels x+11*y:
```
[0,3,5,8,12,17,20,25,29,32,34,37,41,46,50,54,55,58,
 63,67,70,72,75,79,84,87,88,91,93,96,100,105,108,112,117,120]
```
In each case {0,44} is a maximal pair, and {0,1,11} is independent. Exact difference/coverage checks are in the companion script. The planar endpoint rigidity proves stability at 37. The same rigidity proves stability at 7 for p=5.

## 6. Every higher rank: exact threshold

For p=1 mod 3, the rank-two band just proved yields the result in any rank r>=2. For k<=pq use subgroup inheritance; more generally choose the least dimension s>=2 with k<=q*p^(s-1). If s>2, j=ceil(k/p^(s-2)) lies in [q+1,pq]; the partial-fiber lift of the rank-two witness gives instability in dimension s, then all higher dimensions. For the small k exceptions, span reduction to a line shows all two-sets stable for p=5,7. Capacity proves stability above the threshold.

For p=3q+2>=11, the same lifting argument gives all instability through q*p^(r-1) (p=11's rank-one k=3 exception was handled in rank 2). We now construct the entire upper band in rank 3, without assuming that any particular smaller planar high-band set is unstable.

Let T=L(H_q) in the plane and set U={0,e1,e2}. Since T admits U as independent packing and |T|>p^2/4, no fourth center can be added; therefore (T-T)+U is the full plane. The same is true with any translate/symmetry image of U (the difference set of T omits S). For z=0,...,p-2 take s_z=0 for even z, e1 for odd z, and set s_(p-1)=e2. Let M have fiber T+s_z at height z. It has p*alpha(p) points and admits the three horizontal centers U at height zero. The vertical pair {0,e3} is independent on M: consecutive shifts, including the cyclic wrap, have differences in S.

Delete fibers z=0,1 to get a seed A of size (p-2)*alpha(p)<=qp^2+1. We claim the vertical pair is already maximal on A. At vertical difference d, A-A contains T-T translated by each shift difference s_(z+d)-s_z with both fibers retained; call the set of such shifts Delta_d. To cover row d with the vertical pair it suffices that Delta_d union Delta_(d-1) contain a translate/symmetry image of U. Since Delta_(-d)=-Delta_d it suffices to check 1<=d<=(p+1)/2. For ordinary nonwrapping retained pairs z in [2,p-2-d], this interval has at least two consecutive integers for p>=11. Thus for odd d it supplies both +/-e1 and for even d it supplies 0; d-1 supplies the other possibility (Delta_0={0}). Moreover the pair with endpoint p-1 and starting point p-1-d is retained and supplies e2 for d even or e2-e1 for d odd. Therefore the union contains {0,e1,e2} or {0,-e1,e2-e1}, as required. This proves maximality. Pad A inside M to any k with qp^2+1<=k<=p*alpha(p), preserving both independence tests and maximality of the pair. Then extend the horizontal triple to maximal. For any r>=3 and k in the remaining upper band q*p^(r-1)<k<=alpha(p)*p^(r-2), use j=ceil(k/p^(r-3)), which lies in this rank-three band, and lift by partial fibers. Capacity proves stability above it.

For p=5, rank 3 has unstable sets k=3..6 by subgroup inheritance, and k=7..10 by the already kernel-checked Agent14 [literal witnesses w5_7,...,w5_10](Hooshmand14.lean). For 11<=k<=35 the following padded seed gives the rest. Use plane labels x+5*y, full planar T=[0,2,8,11,14,17,24], and shifts s_z=[0,1,2,1,5] for z=0..4, adding plane vectors digitwise; let M have fiber T+s_z at height z. In labels x+5*y+25*z take
```
A=[11,24,26,34,37,54,63,61,95,113,119].
```
The pair {0,25} is independent on M and maximal on A; {0,1,5} is independent on M. Thus padding through |M|=35 yields all sizes. For larger r choose the least s>=3 with k<=7*5^(s-2); when s>3, j=ceil(k/5^(s-3)) lies in [8,35], and lift. This finishes all higher ranks.

## 7. Evidence and dependencies

The accompanying [exact checker](check-odd-prime-rank-thresholds-agent66.py) verifies the finite seed differences/coverage, the uniform planar hexagon and deletion formulas at sample primes, and the shift coverage used in rank three. These are exact finite corroborations; the universal topology, rigidity, and algebraic lifting arguments above are mathematical proofs. The earlier cyclic cutoff, partial-fiber lemma, small-prime witnesses and 2-index results are credited rather than claimed as new. The planar high-band gap for primes >=17 congruent to 2 mod 3 is explicitly retained. Independent review and source/priority clearance are outstanding.