# Two independent half-height parallel pairs exclude sharp Gate A

**Agent 100, 2026-12-15. Author-level analytic strengthening; independent mathematical review pending.**

## Statement

Let p>=7 be prime, h=(p-1)/2, and S be a short-bad list in (Z/p²Z)²: all residues are nonzero and every nonempty zero-residue sublist of size <=p has zero lifted sum.

If two distinct projective lines each contain two distinct residue types of height >=h, then |S|<=6p-6. Consequently every hypothetical sharp Gate A obstruction of size >=6p-5 (hence also every weaker sufficient 6p-3 obstruction) has at most one such line.

This strengthens the [crossed antipodal axes theorem](half-height-crossed-axes-agent100.md): the pairs need not be antipodal. We use its self-contained antipodal case and prove all other cases below. More precisely, if one pair has exact doubled ratio, and the other is antipodal, then N<=9h+floor(h/2)+4; if both have doubled ratio, N<=8h+6. These additional bounds also exclude the indicated configurations at length 5p-3 for p>=11. No original-question count or full Gate A status changes.

## 1. Exact ratio of two heavy parallel types

Let two distinct residue types on a line have height >=h. Choose h occurrences from each and let U,V be their averaged lifts modulo p² (h is a unit). The residues satisfy Ubar=r Vbar with r nonzero and r!=1.

For every 1<=a,b<=h with a r+b=0 mod p, all choices of a,b occurrences from the two fixed lists have zero lift sum, since their length is <=p-1. Summing the equations over h simultaneous cyclic windows of lengths a,b gives a times the total of the first list plus b times the total of the second equal to zero; dividing by h gives aU+bV=0 mod p².

There is at least one such relation: otherwise multiplication by r maps H={1,...,h} into H, hence permutes H. Since sum H=h(h+1)/2=-1/8 mod p is nonzero, this implies r=1, impossible. Divide a,b by their gcd (a unit mod p) to obtain a primitive positive pair. It is still a residue relation inside the box, so also an averaged lift relation.

If max(a,b)>=3, interchange the two types if needed so a>=3 and 1<=b<=a-1. Choose 1<=t<=a-1 with bt=-p mod a, possible since gcd(a,b)=1 and a<p. Put u=(p+bt)/a. This is a positive integer and u<=h, because
    p+bt <= 2h+1+(a-1)^2 < a(h+1).
The strict inequality is exactly (a-2)(a-1-h)<0. The pair (t,u) is another residue relation: a(t r+u)= -bt+au=p. Thus tU+uV=0 mod p², whereas au-bt=p. Eliminating V gives pU=0 mod p², impossible for a primitive lift.

Therefore max(a,b)<=2, and the primitive pair is (1,1), (1,2) or (2,1). Since h>=3, these coefficients are strictly below the available heights. For either type any two occurrences can be exchanged in the same short zero-residue selection with the other type, showing that all its lifts coincide. The relation is consequently exact for actual lifts. Thus the two types are either ±w or {w,-2w}, after choosing orientation.

## 2. Normalize and pin every lift

Use the positive generators of the two independent pairs as lifted basis. Their four types are
    e1, -r e1, e2, -s e2,    r,s in {1,2},
each with height >=h. The case r=s=1 is the preceding crossed-axes theorem. In mixed cases take r=2 by interchanging coordinates.

Represent each residue by centered coordinates (a,b) in [-h,h]². A symmetric axis (r=1) corrects any centered coordinate using <=h unit occurrences. A doubled axis (r=2) corrects a positive desired integer t<=h with t copies of +1; to correct to -t, use ceil(t/2) copies of -2 and (t mod 2) copies of +1. For t>=0 put
    C(t)=ceil(t/2)+(t mod 2).
If 0<=t<=2h the individual counts are <=h; if t<=h then C(t)<=h. Also C(t)<=t for t>=2 and C(1)=2.

Hence each occurrence outside the four fixed types can be canceled in residue using <=2h=p-1 disjoint core occurrences. Its actual lift is its centered integer representative modulo p², by short-badness. The four core types already equal their centered representatives. Every type is now rigid and has height <=p-1 (p identical primitive lifts sum to a nonzero p-multiple).

All remaining arguments construct integer sums equal to p times a nonzero signed coordinate vector, hence nonzero lifted sums. Axis corrections are disjoint from chosen off-axis occurrences.

## 3. Axis weight budget

The sum of positive scalar magnitudes on any fixed signed half-axis is at most p-1. Otherwise order magnitudes nonincreasingly and take a first prefix reaching p, with m terms, total A, last magnitude t. Since t<=h, m>=2; (m-1)t<=p-1 and p<=A<=p-1+t. The elementary inequality (m-2)(t-1)>=0 gives m+t<=p+1.

On symmetric half-axes, or the negative half of a doubled axis, use A-p opposite unit occurrences to complete to the signed p-multiple. The correction count is <=t-1<=h and total length <=m+t-1<=p.

On the positive half of a doubled axis, if A=p no correction is needed. Otherwise z=A-p>=1 and t>=2, so the prefix contains no +1 occurrences. Correct by -z using ceil(z/2) copies of -2 and (z mod 2) copies of +1, disjoint from the prefix. If z>=2 the length is <=m+z<=p. If z=1 the length is m+2<=p, because (m-1)t<=p-1 and t>=2 imply m<=h+1. All cases contradict short-badness.

It follows that each negative doubled half-axis consists of exactly h copies of -2 and nothing else: its existing h copies already use all 2h=p-1 weight. On every unit-bearing half-axis i, write H_i for the unit height, d_i=p-H_i (1<=d_i<=h+1), and q_i for the number of its nonunit occurrences. Then 2q_i<=d_i-1.

## 4. At most two exceptional occurrences per doubled coordinate

Suppose an off-axis point has negative coordinate -t on a doubled axis, 1<=t<=h. Correct it on that axis to -p using the negative correction of magnitude p-t; correct the other coordinate to zero.

For t!=2, C(p-t)<=h (if t=1 the magnitude is 2h; if t>=3 it is <=2h-2). Thus a good block of length <=1+h+h=p results. For t=2, C(p-2)=h+1, so the point can survive only if the other centered correction has cost h.

If the other axis is symmetric, its coordinate must be ±h. If doubled, it must be -h, or +3 when h=3, since C(t)=h for 1<=t<=h and h>=3 only when h=t=3. In either case there are at most two possible exceptional residue types for the chosen doubled coordinate.

Each has height <=1. Two copies have first coordinate -4 and other coordinate ±(p-1). Complete the first to -p at cost C(p-4)=h, the other to its signed p-multiple at cost <=2 (unit sign or the doubled negative correction of -1). Length <=2+h+2<=p since h>=3. Thus at most two exceptional occurrences per doubled coordinate. Disregard these exceptions in the following count, adding them back at the end. Every remaining off-axis point has positive coordinate on every doubled axis.

## 5. Strict wedge budgets

Partition the remaining off-axis points with unequal absolute coordinate magnitudes into wedges by strict dominant coordinate and sign i. The dominant sign is always unit-bearing. Write A_j for its positive magnitude and B_j for the other signed coordinate (or its positive magnitude if the other axis is doubled), so A_j>=2 and |B_j|<=A_j-1.

If the other axis is symmetric, precisely the earlier crossed-axes argument applies: every A_j<d_i, since otherwise one can wrap the dominant coordinate to its signed p-multiple and cancel the smaller coordinate in <=p terms. A first prefix of m points reaching d_i would have total A<=2d_i-2<=p-1 and smaller signed sum B with |B|<=A-m. Complete the dominant coordinate using p-A<=H_i units. If |B|<=h cancel B; otherwise wrap B with p-|B|<=h units of the same sign. The lengths are respectively <=m+p-A+|B|<=p and m+2p-A-|B|<=p (since A-m>=|B|>h). Contradictions. So the wedge total is <=d_i-1 and its count <=floor((d_i-1)/2).

If the other axis is doubled, all remaining smaller coordinates are positive. Whenever A_j>=d_i, wrap the dominant coordinate and cancel the smaller at cost C(B_j). The length is <=p except potentially the single pattern (A_j,B_j)=(2,1), because C(B_j)<=B_j for B_j>=2 and C(1)=2. If d_i>=3 this pattern itself has A_j<d_i, so all points have A_j<d_i. A first prefix reaching d_i gives d_i<=A<=2d_i-2<=p-1 and B<=A-m. Its B>=2: otherwise m=1, a point already reaching d_i. The completion using p-A dominant units and C(B)<=B smaller-axis correction has length <=p. Thus the same wedge count bound holds. If d_i=1 or 2, only (2,1) is possible; two copies give (4,2) in magnitude coordinates, completed by p-4 dominant units and one -2 smaller unit, length p-1, available since H_i>=p-2. So this wedge contains at most one occurrence.

Combine with the axis weight budget: the unit-bearing half-axis i and its wedge together have count <=p-1 if the smaller axis is symmetric or d_i>=3, and <=p in all cases. Indeed in the first case H_i+q_i+floor((d_i-1)/2)<=p-1; for d_i<=2, q_i=0 and H_i+1<=p.

## 6. Diagonal score and the mixed cross constraint

Each remaining diagonal ray has unit-bearing signs, and positive magnitudes t<=h. Its score sum(2t-1)<=p-1. If not, take a nonincreasing first prefix crossing p, with m terms, magnitude sum A and final t. Then m>=2,
    p<=2A-m<=p+2t-2,
    (m-1)(2t-1)<=p-1.
As before m+t<=p+1.

If A<=p, use p-A<=h units of each ray sign, length m+2(p-A)<=p. If A>p, put z=A-p. The bounds give m+2z<=p and z<=h. If z>=2, the opposite correction on each axis costs <=z (symmetric units or doubled correction with parity adjustment). If z=1, each axis costs <=2, and t>=2 because A>p and 2A-m<=p when t=1 would contradict m<=p. Thus (m-1)*3<=p-1 gives m+4<=p for p>=7. Again a good block results. Hence each diagonal ray has at most p-1=2h occurrences.

When just the x-axis is doubled, there are two remaining diagonal rays, (1,1) and (1,-1). Their equal-size sublists of m terms each must have combined magnitude at most d_x-1, where d_x=p-H_x. Indeed a single pair with sum T>=d_x has x-coordinate T<=p-1 and y magnitude |a-b|<=h, and wrapping x and canceling y costs <=p-2 in addition to the pair. For arbitrary equal-size selections crossing d_x, pair them and take a first prefix of pairs crossing that threshold. Since each pair has sum <=d_x-1, the sums A,B>=m obey d_x<=A+B<=2d_x-2<=p-1. Wrap x using p-A-B<=H_x positive units. Cancel the y magnitude |A-B| if <=h; otherwise wrap it too with <=h units. The same length inequalities as section 4 of the crossed-axes proof apply:
    2m+p-A-B+|A-B|<=p,
or
    2m+2p-A-B-|A-B|<=p
in the latter case, using 2max(A,B)-2m>=2|A-B|>=p+1.
Contradiction. Therefore the two rays cannot both have >=ceil(d_x/2) occurrences. Their combined count is <=2h+ceil(d_x/2)-1<=2h+floor(h/2).

When both axes are doubled there is only one remaining diagonal ray, (1,1), and its count is <=2h.

## 7. Total bounds

With just x doubled, add: negative x half-axis h; positive x half-axis plus wedge <=p-1=2h; both y half-axes and wedges <=2p=4h+2; two diagonal rays <=2h+floor(h/2); exceptional occurrences <=2. Thus
    N <= 9h+floor(h/2)+4 <= 10h+4 <= 12h=6p-6.

With both axes doubled, add the two negative half-axes 2h, two positive half-axes plus wedges <=2p=4h+2, one diagonal ray <=2h, exceptions <=4. Thus
    N<=8h+6<=12h=6p-6.

Together with the antipodal case this proves the theorem for every p>=7. QED.

## Verification and further work

The proof is analytic, using only the preceding self-contained antipodal theorem in that case, and no global short-correction, rigidity, or hexagonal-core theorem. The ratio argument explicitly averages potentially flexible lifts and then proves rigidity by exchanges; it does not presume it. [Lean scalar checks](../sims/HalfHeightParallel100.lean) prove twelve arithmetic statements including the determinant-box bound, capped doubled representations and exception budgets. [Finite diagnostic](../sims/half_height_parallel100.py) checks relation ratios, determinants, wrap costs and selected prefix inequalities. Neither formalizes the whole sequence argument. Independent review and scoped external priority remain pending. A next target is to force two origin lines with two heavy types each, or develop a different obstruction for the complementary profiles.
