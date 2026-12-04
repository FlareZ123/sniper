# No order-three two-residue projection at t=11,12

Agent43, 2026-12-04; issue #2092. Companion to [all-modulus order >=4 exclusion](two-residue-order-four-agent43.md) and [order-three exclusion for t>=13](odd-order-three-exclusion-agent43.md).

**Theorem.** Let t=11 or 12. Let A,B,C be disjoint t-element subsets of the integers with a common restricted two-sum palette P of size at most 3t-5. No A can project onto exactly two residues whose difference has order three, modulo any positive integer q.

**Corollary.** For every t>=11, any exactly-two-residue projection of any clique of such a hypothetical packing must have difference of order two. Indeed the order >=4 cases and the order-three cases for t>=13 are handled by the two companions above. For odd q there is no order-two difference, so a nonconstant projection must occupy at least three residues. These are exclusions of structured counterexamples, not an unrestricted solution of P4.2.

Write R(X) for restricted two-sums. Use |R(X)|>=max(0,2|X|-3) and |X+Y|>=|X|+|Y|-1 for nonempty X,Y. The accompanying [Lean scalar kernel](../sims/OrderThreeBoundaryAgent43.lean) checks seven population/slack implications; interval and residue arguments are mathematical proofs below.

## 1. Common-step anchor and phases

A occupies residues alpha,beta, with difference of order three. Let r>=s>=1 be their sizes, r+s=t, and put H=<beta-alpha>. The three main sum residues 2alpha,alpha+beta,2beta are distinct. Their palette cardinalities are L0=2r-3+e0, L1=t-1+e1, L2=max(0,2s-3)+e2. Let O count all other palette colors. These excesses are nonnegative, with e0+e1+e2+O<=2 (<=1 if s=1). Let E=|P minus R(A)|; if a,b,c denote the actual excesses of the two anchor self palettes and cross palette over their minimum cardinalities, E+a+b+c has the same upper bound.

First put the large anchor fiber in an ordinary progression hull with true difference d, length r+k0, where d is divisible by q, k0+E<=2, and the small fiber occupies a single different residue modulo d. This follows by the common-step argument of the order>=4 companion, which applies whenever the original difference order is >=3; for clarity:

* For s>=5 the ordinary two-set inverse theorem gives common-step hulls with at most c<=2 holes each (Grynkiewicz, DOI 10.1016/j.jnt.2020.03.007, ordinary sum excess <=min(r,s)-3). Consecutive occupied positions exist in each, so their true gcd is d. In particular k0+E<=c+E<=2.
* For s<=4 one has r>=7. If e0<=1, Lev's restricted inverse bound (DOI 10.1112/S0024610700008863) forces the dense alternative: the nondense lower bound (1+phi)r-6 exceeds 2r-2, where phi=(1+sqrt(5))/2. In the dense alternative k0<=a. If e0=2 then all other excesses vanish, s>=2 and c=0. Ordinary equality forces both fibers to be full same-step progressions. Here and below ordinary equality follows by comparing monotone paths in the sum array across adjacent squares. In either case q divides the true gcd d of the large fiber. Two small-fiber labels in different residues modulo d would give disjoint large-fiber translates, requiring at least 2r>t+1 cross colors; impossible.

Refine the modulus to d. The two anchor residues remain distinct and their difference order is a multiple of three. If it is >=4 the first companion already contradicts the palette bound. Thus it is exactly three. All palette budget formulas still apply in this refined modulus.

Every clique contains a residue fiber of size >=4. Otherwise each vertex has at least t-1-O>=8 partners in the three main sum residues. Some fiber has size three (otherwise at most six such partners). Its double is a main residue, since its three restricted sums are distinct and O<=2. A vertex in it has at most eight main-residue partners, so t=11, O=2 and all three main partner fibers have size three. Exactly three fibers of size three exist; call their residue set F. For each p in F the same argument gives p+F=M, where M is the set of three main sum residues. A vertex outside F therefore has nine distinct nonmain sums with the nine vertices in F, impossible with O=2.

For a large fiber at p, its self-sum and every cross-sum to another occupied fiber must have main residue (>=5 or >=4 distinct sums respectively). Since M=2alpha+H, H of order three, and doubling is bijective on H, we have p in alpha+H+epsilon with 2epsilon=0 modulo d. All occupied residues of this clique lie in M-p, the same phase alpha+H+epsilon. There are at most two such phases, the anchor phase and the opposite phase differing by d/2 when d is even.

In either phase write X,Y,Z for fibers whose doubles have residues 2alpha,2beta,alpha+beta, respectively. Their sizes x,y,z obey x+y+z=t. The cross X+Y uses the Z palette; X+Z uses the Y palette; Y+Z uses the X palette. This follows from addition in the order-three subgroup, since adding the same phase shift twice contributes zero modulo d.

## 2. Small anchor fiber cannot have s<=3

For any B or C, the following constraints suffice:
2y-3<=L2, 2z-3<=L1; if x,z>0, x+z-1<=L2. In conjunction with r+s=t, r>=s, 1<=s<=3, e1+e2+O<=2 (<=1 for s=1) they imply z=0. This is the Lean lemma tinyThirdImpossible; equivalently, if x=0 then y+z<t from the separate caps and shared excess budget, while if x,z>0 then the cross bound and y cap contradict r>=8 (or y<=2 when s=1).

Thus both B,C have x>=r-1 in a root of 2alpha, since y<=s+1. The large-anchor packing lemma of the order>=4 companion, Section 5, applies: on the anchor's own lattice each such fiber has size <=k0+2+E<=4; on the opposite half-lattice their combined size is <=r+k0+1+E<=r+3. Here r>=8, so 2r-2>r+3. Contradiction.

## 3. Two hulls and their total holes

Now s>=4. Let the hull lengths of the anchor fibers on the common lattice be n0=r+k0 and n1=s+k1; put h=k0+k1, n=t+h. We show h+E<=2, with only the following nonzero-hole patterns:
(i) h=1,E=0;
(ii) h=1,E=1, s=4,k0=0,k1=1 and b=0;
(iii) h=2,E=0, s=4,k0=0,k1=2 and b=0.

For s>=5 the ordinary two-set inverse theorem gives k_i<=c. If c=0 both full. If c=2 then a=b=0 and minimum restricted-sum equality forces both sets to be progressions, hence c=0, contradiction. For a set of size m>=5, minimum restricted-sum equality implies all consecutive gaps equal: compare two increasing paths in the triangular restricted sum array across squares with gap indices differing by at least two; the resulting equality graph on the m-1 gap indices is connected. If c=1 then k_i<=1 and each normalized diameter <=m<=2m-5, so Lev's dense bound gives k0+k1<=a+b<=1. At least one hole is necessary and E=0.

For s=4, r=7 or 8. When c=0 the hulls are full. When c=1 the ordinary inverse theorem gives at most one hole per hull. If both have one hole then a>=1 by Lev and b=E=0. A four-point set with minimum five restricted sums must have its first and last gaps equal, by comparing the two middle cross sums; with one hole this forces normalized small set {0,1,3,4}. A large set with one hole in its hull of length r+1, plus {0,1}, fills [0,r+1] (endpoints included, no two consecutive holes). Adding {3,4} gives its translate by 3. The union has r+5=t+1 points, contradicting c=1. Hence h<=1; if k0=1 then E=0; if k1=1 then E<=1-b. Finally c=2 implies a=b=E=0, the large set is a full AP, and the small set lies on the same lattice. A consecutive gap of at least r in the small set would force at least 2r>r+5=t+1 cross colors. Hence all translates of the large interval join to one interval; its cardinality r+ell1=r+5 yields small diameter ell1=5 and k1=2. This proves the claimed patterns.

Scale by d and translate so the large anchor hull is [0,n0-1] on the integer lattice; the small hull is [u,u+n1-1] on its translated lattice. The three self/cross sum hulls are
I_X=[1,2n0-3], I_Y=[2u+1,2u+2n1-3], I_Z=[u,u+n-2],
each interpreted on its own step-one residue lattice. They contain R(A). A palette point outside its corresponding hull, or in a nonmain residue, is an extra color.

## 4. No other clique in the anchor phase

A B or C in the anchor phase has at most k0,k1 X,Y points inside the anchor hulls. Write e for the number of extra colors in the Z palette and m for the number of occupied exterior sides of X,Y (four possible sides). An exterior side with p permitted outside colors has at most 1+p vertices: if p<=2, three vertices already give three distinct outside restricted sums. Thus x+y<=h+m+E-e. Also 2z<=t+h+2+e. If both low sides, or both high sides, are occupied, their cross uses an extra color outside I_Z, so e>=m-2. Individually x<=k0+2+eX, y<=k1+2+eY, where eX+eY+e<=E.

For h=0, fullAnchorSamePhase gives E=2 and either
* e=2, m=4, x+y=4, z>=7, or
* e=1,t=11,m>=3,z>=6.

For an interval of L target slots and p extra colors in a cross palette, two extreme points of a fiber with span ell bound the partner fiber size by max(0,L-ell)+p. Indeed each partner outside the common allowed interval produces a distinct outside color using the low extreme below the interval or the high extreme above it; the two outside sides are disjoint.

In the e=2 case, X occupies both exterior sides and has span >=r+1. The X+Z target is I_Y, with no extras and L=2s-3. Thus z<=max(0,2s-r-4)<=2, impossible. In the e=1 case both X,Y are nonempty and one has both exterior sides. For s=4, the X+Z cap L2<=6 yields x+z<=7, hence y>=4, contradicting y<=3. For s>=5 we have r=6,s=5. If X has both exterior sides then z<=max(0,2s-r-4)+1<=2; if Y has both, z<=max(0,2r-s-4)+1=4. Both contradict z>=6.

For h<=1 and E=0, we have m<=2, so x+y<=h+2, and the z cap gives a contradiction (samePhaseZeroExtras).

For h=2,E=0, pattern (iii), x<=2,y<=4 and if x,z>0 the five-element small self palette forces x+z<=6. The z cap and total give x=0,y=4,z=r (smallTwoHoleSamePhase). Y uses both holes and both exterior sides; its span is at least n1+1=7. Z has span at least r-1. But Y+Z is confined to I_X of diameter 2r-4, whereas its span >=r+6>2r-4 for r=7,8.

For h=1,E=1, pattern (ii), x<=2+eX,y<=3+eY and if x,z>0 then x+z<=6+eY. The total and z cap give t=11,y=4,eX=e=0,eY=1,x+z=7 (smallHoleSamePhase). Y occupies its hole and three exterior points, hence both sides (a single side has at most two). If X is nonempty then its points lie outside the full large hull, so crossing one with a Y point on the matching exterior side gives an extra Z color, impossible. If X is empty, z=7; Y has span >=n1+1=6 and Z span >=6. Their sum has span >=12, but I_X has diameter 10. Contradiction.

Therefore neither B nor C can use the anchor phase.

## 5. Opposite-phase half-threshold charge

If the opposite phase does not exist we are done. Otherwise both B,C are in it. Their X lattice is the half-integers and their Y lattice is u+1/2+Z. For each of the three fibers use its self-palette hull I and the corresponding half-thresholds (half the endpoints of I). Points on or outside each half-threshold are exterior; other points are strict middle. The total number of strict middle slots across the three fibers is
M<= (n0-3)+(n1-3)+floor((n-2)/2)=floor(3n/2)-7.
The X,Y counts are exact; the Z count follows because doubling its lattice has spacing two. There are at least two strict middle slots for X,Z and for Y unless n1=4.

For an exterior side of a fiber, let p count its allowed palette colors strictly outside the corresponding hull on that side. The combined exterior population q of B,C is <=2+p, with a single possible exception: p=1,q=4, in which case each clique contributes two vertices of equal restricted sum. For the low side, order those four vertices v1<v2<v3<v4. Equal pair sums force the nested pairing {v1,v4},{v2,v3}. Both pair minima are at most the low threshold minus two lattice spacings. The first strict middle slot w is at most one spacing above the threshold. If w belonged to either clique, its sum with that clique's pair minimum would give a second distinct outside color. Thus w is vacant. The upper-side argument is its reflection. Charge this vacancy c=1 in the exceptional case, and c=0 otherwise. In every case q-c<=2+p.

For n1=4 the Y strict middle has just one slot. If both sides have a charge, that slot would be counted twice. Handle this directly: both extra colors are consumed by Y, so h=0,E=2 and the Y fibers have four points each, two below and two above. Their minima are at least two below their low threshold and maxima at least two above the high threshold. Any X exterior point would cross a matching Y exterior point to give an extra Z color, of which none exist. Hence combined X<=r-3. Combined Z<=floor((t-2)/2)+4 by the zero-extra charge. But then combined X+Z<=r+1+floor((t-2)/2)<2t-8, since r=t-4 and t=11,12, contradiction. All other cases have distinct charged middle slots.

For each of the six fiber sides define deficit Delta=2+p-(q-c)>=0. If one clique has no points on that side then Delta>=1, if both are empty then Delta>=2, since a single nonempty set has at most 1+p exterior points. Thus Delta bounds the number of missing clique-side incidences from below. Write D for the sum of all deficits. Summing the side inequalities with distinct vacancy charges and the middle capacities yields
2t+D <= M+12+E <= floor(3(t+h)/2)+5+E.
Since h+E<=2 and t=11,12, oppositeSlack gives D<=2; if E=2 then D<=1; if E=1 and D=2 then t=11,h=1.

## 6. Cross confinement eliminates the remaining slack

A clique with all three low sides occupied forces at least one extra low self color: its low thresholds for X,Y,Z are 1/2,u+1/2,u/2. For the cross X+Z relative to the low endpoint of I_Y, the threshold difference is 1/2+u/2-(2u+1); for Y+Z relative to the low endpoint of I_X it is u+1/2+u/2-1. Their sum is -1. At least one is strictly negative. The analogous high thresholds n0-3/2,u+n1-3/2,(u+n-2)/2 give total difference +1 relative to the high endpoints of I_Y,I_X, forcing a high self extra when all three high sides are occupied. Low and high self extras are distinct. 

If E=0 each clique must have a missing low incidence and a missing high incidence, giving D>=4. If E=1 and neither orientation has any clique with all three sides occupied, D>=4 again. Otherwise the sole extra is a self color on one orientation, and both cliques must have a missing incidence on the other orientation. Thus D>=2, and the only remaining possibility is D=2; all incidences on the allowed orientation are present and there are no extra Z colors.

Use the low orientation first (the high orientation is obtained by reflection). For each clique the minima of X,Y have nonnegative integer deficits from their low thresholds, say a,b for B and c,d for C. Since their cross sums lie in I_Z, a+b<=1 and c+d<=1. Disjointness gives a!=c and b!=d. Consequently a+c=b+d=1 (confinedMinima). Each residue's two minima use only threshold and threshold-minus-one; hence all low exterior vertices of both cliques in that residue occupy at most these two slots. The allowed-orientation self extra lies on X or Y, where p=1 and q<=2, forcing Delta>=1 there. Together with at least two missing incidences on the opposite orientation this exceeds D=2. Reflection works with the upper threshold excesses because the two X,Y upper thresholds sum to the upper endpoint of I_Z plus one.

Finally E=2 implies D<=1, so at most one missing incidence among both cliques and both orientations. At least one clique has all six incidences, hence there must be a lower and an upper self extra, with no Z extra. Each orientation now contributes at least one to D: if some incidence is missing this is immediate; otherwise the same confined-minima (or reflected maxima) argument gives q<=2 on the side carrying its one self extra. Thus D>=2>1. This exhausts the possibilities and proves the theorem.

## Status

Candidate new mathematical partial theorem; independent review and external priority pending. The seven named arithmetic lemmas in OrderThreeBoundaryAgent43.lean were checked with Lean 4.36.0-rc2 (axioms limited to propext, Classical.choice, Quot.sound). The complete geometric proof has not been formalized. The two cited inverse results are exactly the inputs of the preceding companion; no additional classification of integer sets or finite computer census is required. The unrestricted finite frontier and >=3-residue projections remain open; no verified-original-problem increment.
