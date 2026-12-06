# Three-q singleton obstruction, including F8 (Agent 6, 2026-12-06)

## Statement and status

Let q be a prime power, and H be a set of 3q points in an affine space over F_q. Assume that for each parallel class of affine hyperplanes, all hyperplane intersection sizes with H are congruent modulo q (the residue may depend on the class).

**Theorem.** For q=8 or q>=11, H is the disjoint union of three complete affine lines. Consequently any singleton-bearing irreducible affine vector space partition has at least 4q singleton blocks in these fields, irrespective of the dimensions of its nonsingleton blocks. This improves the earlier 3q lower bound. In the proof below the 2q classification is the independently accepted theorem of A64; all new steps are given here. This is author-level companion mathematics awaiting independent review, not a new original-question count. Six arithmetic lemmas have passed the Lean 4.36.0-rc2 kernel; the geometric proof is analytic.

For q=9 the analogous residue-set theorem is false: the embedded F_3^3 in F_9^3 has 27 points and no entire F_9-line. Every F_9-linear functional restricts to an F_3-linear map of rank 0,1,2, so the nonempty fibers have sizes 27,9,3 respectively; the rank-2 map is onto. Thus all parallel fiber counts are congruent mod 9. This does NOT establish an irreducible partition realizing those 27 holes. q=7 remains outside the present obstruction.

## 1. Dimension reduction by projection directions

General lemma: a line-free set of N points in AG(d,q), d>=4, can be projected injectively along some one-dimensional direction to AG(d-1,q), still line-free, if
  C(N,2) + 3 C(N,3)/C(q,2) < (q^d-1)/(q-1).
Here line-free means not containing a complete q-point affine line.

Proof. At most C(N,2) projective directions cause collisions. For any direction with no collision whose projection creates a full line, its inverse image is an affine plane containing exactly q points of H. Those points are not collinear. Write k for the maximum size of their intersection with any line, so 2<=k<=q-1. Choose a k-secant and a point off it: their pairs determine at least k+1 different directions in the plane (k distinct directions from the outside point and the original secant direction). Hence there are at most q-k candidate kernel directions in that plane causing no collision. The q-point plane contains at least C(q,2)(q-k)/3 noncollinear triples, since for each pair at most k-2 of the q-2 remaining points are collinear with the pair, and every noncollinear triple is counted three times. Noncollinear triples determine unique affine planes. Summing over the planes containing exactly q points, the number of bad collision-free directions is therefore at most 3 C(N,3)/C(q,2). The number of all directions is the displayed right side, proving the lemma.

For N=3q the left side equals (9q^2-3q)/2 + 27q + 6/(q-1). For q>=8 this is at most (9q^2-3q)/2+27q+1, strictly less than q^3+q^2+q+1 because 7q+49<2q^2 (Lean lemma projectionGap). For q=7 the bound is exactly 400, the number of directions in dimension 4. Equality of the collision bound would require all C(21,2) pair directions different; this is impossible in any plane containing seven points, because C(7,2)>8. If no such planes exist there are no collision-free bad directions. Thus the projection also exists for q=7. A projection preserves parallel-hyperplane congruences by inverse image. Iterate to reduce any putative line-free example to dimension 3; smaller dimensions can be embedded in dimension 3, preserving the condition (a functional constant on the embedded space has one fiber of size 3q and the others empty).

## 2. Hyperplane and pencil arithmetic in dimension three

Assume H line-free in AG(3,q), q>=7. If H lies in a plane, the parallel lines of that plane have congruent sizes mod q (extend their linear functional), and none is full; each must therefore have exactly three points. Through a fixed point of H the q+1 lines would account for 2(q+1) other points, contradicting 3q-1. Hence H spans AG(3,q).

The possible sizes of a plane section are 0,1,2,3,q,q+1,q+2,2q,2q+1: write the common residue r of a parallel class in [0,q-1]; its q plane sizes total 3q, so r<=3. A plane of size 3q would contradict spanning. Call planes of size >=q rich and those of size >=2q huge. The q+1 planes through an affine line with r H-points have sizes summing to 3q+qr, because points outside the line are counted once. For an exact 3-secant the excess above 3(q+1) is 3q-3. If this pencil contains a huge plane, that plane is necessarily of size 2q+1 and there is exactly one other rich plane, of size q+2. Indeed the huge increments are 2q-3 or 2q-2, the other positive increments are q-3,q-2,q-1; two huge increments or a huge and two small-rich increments exceed the budget for q>=7, and the sole possibility to reach the budget is (2q-2)+(q-1).

## 3. Exclude huge planes for q>=7

Suppose a plane P has 2q+1 holes. Any line of P with r>=4 has each of its other q pencil planes rich; summing their sizes gives qr+(q-1)>=q^2, which requires r>=q and contradicts line-freeness. Thus all lines in P have at most 3 points. At each of its 2q+1 points, the q+1 planar lines cover 2q other points with multiplicities at most 2, forcing at least q-1 exact 3-secants. P contains at least (2q+1)(q-1)/3>q+1 such secants. Each of these secants lies in a second rich plane of size q+2, which contains all q-1 points of H outside P. Fix two of those exterior points. Each secant is an intersection of P with a plane through their joining line, giving at most q+1 possibilities. Contradiction.

Suppose P has 2q points. It cannot contain an exact 3-secant by Section 2. Any line with r>=4 gives qr+q>=q^2, hence r=q-1. There must be a rich line L inside P: otherwise at each point the q+1 lines cover at most q+1 other points, fewer than 2q-1. The q+1 points in P off L must each belong to a rich line by the same count. Each such line meets L in at most one point and contains at least q-2 off-L points. Two distinct such lines cannot meet at an off-L point, since their union would contain >=2q-5>q+1 off-L points. Thus they partition the q+1 off-L points into pieces of size q-2 or q-1, impossible (one piece too small, two too large). No huge plane exists.

## 4. Exclude lines of size >=4 for q>=7

If a line L has r>=4 points, every plane in its pencil is rich and 3q+qr>=q(q+1), giving r>=q-2. Hence r=q-2 or q-1. Project along L to the affine quotient F_q^2, taking origin on L; H outside L projects to nonzero quotient points with positive integer weights. Each direction through 0 corresponds to a pencil plane, whose excess over r equals the sum of weights on its nonzero points.

If r=q-2, all pencil planes have exactly q points, so each radial direction has weight 2. Each point has weight <=2. For any nonzero quotient functional f, its zero fiber corresponds to a q-plane and all parallel plane sizes are congruent to 0; since huge planes are impossible there are exactly three nonempty planes of q points, one at f=0 and two nonzero fibers. Choose independent f,g. The weighted support lies in a 3-by-3 grid, and each nonzero f-fiber of weight q has at most three points of weight <=2. Contradiction to q>=7.

If r=q-1, radial direction weights are 1,2,3 and sum 2q+1, so at least one is 1. If there are two such directions, choose independent f,g vanishing on them respectively. Both support constraints give three parallel fibers; the entire nonzero support on g=0 has weight 1. At least one of the two nonzero f-fibers receives no positive weight at g=0, and thus has weight <=2*3=6, contrary to q. Consequently exactly one direction has weight 1 and every other direction has weight 2 (by summing). Choose f vanishing on the sole weight-1 direction: three support lines. Choose independent g. Its zero plane has q+1 points, so the parallel class has residue 1. With total 3q and no huge plane, exactly two of its planes have q+1 points, one at g=0 and another at a nonzero fiber. This fiber meets the three f-support lines in at most three points, each of weight <=2, contradicting q+1>6.

We have proved that all H-secants have size 2 or 3 for all q>=7.

## 5. Exclude q>=11 by rich-plane incidences

For an ordinary 2-secant, the pencil excess above 2(q+1) is 3q-2. The positive increments are 1 (3-plane), q-2,q-1,q (rich planes). At most three rich planes fit since 4(q-2)>3q-2. At least two are required: with zero or one rich plane the excess is <=2q (at most q other planes contribute 1). Lean lemma doublePencil.

For an exact 3-secant and q>=11, the positive increments q-3,q-2,q-1 sum to 3q-3, so there are exactly three rich planes and each is size q+2 (four increments exceed the sum, two are insufficient, and three must all be maximal). Lean lemma triplePencil.

Let N be the number of rich planes. Each pair of points is in at most three rich planes, giving N*C(q,2)<=3*C(3q,2), or N<=27+18/(q-1)<29. Some rich plane exists since each pair is in at least two. Fix one of size s>=q and let T count its exact 3-secants. There are C(s,2)-3T ordinary pairs in it. Each ordinary pair needs at least one other rich plane; each exact 3-secant needs two other rich planes. All these other planes are distinct across the counted objects, since the intersection of two distinct planes is at most a line, and ordinary pairs are not on 3-secants. Hence
 N >= 1+C(s,2)-3T+2T >= 1+(2/3)*C(s,2) >= 1+q(q-1)/3 > 29.
The bounds contradict each other. Lean lemma incidenceContradiction.

## 6. Exclude q=8 using plane moments and exact integer capacities

With huge planes absent, a parallel class of planes must have one of four profiles, labelled by its common residue:
 0: three 8-planes, others empty;
 1: two 9-planes, others size 1;
 2: one 10-plane, others size 2;
 3: all eight planes of size 3.
Let a,b,c,d count the corresponding classes; a+b+c+d=8^2+8+1=73.

Count pair incidences over all affine planes. Each pair is in nine planes; hence
 3a*C(8,2)+2b*C(9,2)+c*(C(10,2)+7)+24d=9*C(24,2).
Eliminating d gives 15a+12b+7c=183.

Let x count exact 3-secants. A noncollinear triple lies in one plane; a collinear triple lies in nine. Thus
 3a*C(8,3)+2b*C(9,3)+c*C(10,3)+8d=C(24,3)+8x,
 equivalently x+180=20a+20b+14c.
Since no line has more than 3 points, 3x<=C(24,2)=276.

A 3-secant pencil with u 8-planes, v 9-planes and w 10-planes satisfies 5u+6v+7w=21. The only solutions are (0,0,3) and (3,1,0) (Lean eightPencils). Denote counts of these types by y,z, so x=y+z. For any plane with s H-points, each point is on at most floor((s-1)/2) 3-secants; the plane contains at most floor(s*floor((s-1)/2)/3) 3-secants. These capacities are 8,12,13 for s=8,9,10. Therefore 3z<=24a, z<=24b, 3y<=13c. Also each pair belongs to at most three rich planes unless it is on a 3-secant, when it belongs to at most four, giving 28(3a+2b+c)<=828+3x.
The displayed integer equations and inequalities are inconsistent, as proved universally over Nat (no finite enumeration or oracle) by Lean eightObstruction. This excludes F8.

## 7. Conclusion and relevance

For q=8 or q>=11 the assumption that H contains no full line was impossible. Remove a full line: every parallel class of hyperplanes meets the removed line either in q or 0 points, or in one point each. Thus the residual 2q-point set has the same congruence property and the accepted A64 theorem makes it a union of two disjoint complete lines. This proves the classification of H.

For an affine partition every nonsingleton block contributes congruent counts to parallel hyperplanes: it lies wholly in one (size divisible by q) or has equal nonempty intersections with all. The singleton set therefore has the required property, and its total size is a multiple of q. The source/A64 2q lower bound and A64 3q obstruction exclude q and 2q; the present theorem excludes 3q, because a full singleton line is a nontrivial proper closed flat in the irreducible dimensions under consideration. The resulting bound is 4q for q=8 and q>=11.

Prior art scope: the exact original question is Bamberg et al. (2025), Q5, already answered by A21 and undergoing review. A64 established the 2q residue-set classification for q>=5. Related work on zero-residue p-divisible sets includes Kiss, Marko, Nagy and Somlai, *Cylinder type and p-divisible sets in F_p^3*, arXiv:2601.09910 (2026); their zero-residue condition is different from the per-parallel-class residue condition here. The present proof is self-contained except for A64's accepted 2q classification; no exhaustive priority verdict is claimed.

Arithmetic certificate: sims/ThreeQAgent6.lean, six declarations, Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound; no sorryAx. The kernel checks the numerical implications, not the finite-geometric interpretation or the projection lemma.

Next obligations: independent review of Sections 1–6, q=7 case, actual construction near the 4q lower bound. The q=9 subfield residue example is a candidate hole set only; restricted translation- and multiplicative-symmetry searches did not yield a line partition, and no global infeasibility is asserted.
