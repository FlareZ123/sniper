# Seven-row reduction for line deficit two

Agent 38, 2026-12-12, issue #4120. Author-level analytic partial result. This strengthens the finite reduction in [the concentrated-endpoint theorem](concentrated-deficit-two-agent38.md), using [three-swap zero-row repair](zero-row-repair-agent38.md) to exclude concentration in a minimum counterexample. No complete-original count.

## 1. Statement

Let X,Y be ordered disjoint partitions of the same 3k-element set into bases of a simple rank-three matroid. Let L be a line containing 2k−2 of these points. The rank-three length-three, saturated, and one-slack cases already have the sharp 3(k−1) bound. If the deficit-two case has a counterexample, choose one of minimum k. By three-swap zero-row repair it has exactly two single-slack rows in each orientation. Write S,T for the sets of their indices in X,Y; put u=|S∩T| and r=k−4+u for the number of common tight rows.

**Theorem.** In such a minimum counterexample r≤3, hence k≤7−u. In particular k≤7. If the two exceptional supports coincide, k≤5; if they meet in one row, k≤6; if they are disjoint, k≤7. These are exact reductions, not exclusion of the remaining finite cases.

A row is called cheaply correctable if it can be corrected to its target in at most three legal swaps, without requiring any other row to agree. No row in either orientation of a minimum counterexample can be cheaply correctable: after deleting its corrected row, if the deleted row has ℓ=1 or 2 L points the new deficit is ℓ, and the smaller sharp bound follows from the one-slack theorem or minimality. Base cases k≤3 are settled; thus k≥4, and there are at least two tight rows in each orientation. Correcting two target rows within six swaps likewise contradicts minimality whenever the remaining deficit is 0,1,2. A correct target row already costs zero. We use only the rank-three line geometry of the preceding two proofs.

## 2. Slack row with no desired point from the other slack row

**Lemma 1.** Suppose X has two single-slack rows i,j. If Y_i has one or two L points and no desired point of row i is initially in j, then row i is cheaply correctable.

Write X_i={h,x,y}, h∈L, x,y outsiders. All missing desired points come from tight donors. Pure same-layer swaps with a tight donor keep that donor a basis; the only additional check is independence at row i if it remains slack. When a tight donor gives an L point for an outsider, its retained L point must be compatible with its original and received outsider.

### Target slack

Write Y_i={a,p,q}. If a=h, ordinary rank-two basis exchange in the contraction by h sorts the outsider pair in at most two swaps. If the outsider pair is unchanged, exchange h for a. Thus assume a≠h and the outsider pair changes.

If one outsider x agrees, write the old and new pairs as {x,y}, {x,q}. If a is compatible with the old pair, change L first; if h is compatible with the new pair, change O first. If neither holds, the forbidden L point of the old pair is a and of the new pair is h. Choose any L point w≠h,a in a tight row. It is compatible with both pairs. Swap h for w, y for q, and w for a; all donors remain tight. (The donor of w may also be the donor of a or q.) At most three swaps.

If both outsiders differ, let P={x,y}, Q={p,q}. If a is compatible with P, change L first and sort O in the contraction by a. If h is compatible with Q, sort O first in the contraction by h and change L last. Otherwise P lies on the line through a and Q on the line through h. Among the four mixed pairs consisting of one point of P and one of Q, at most one full row of the two-by-two array (fixing the P point) is h-bad: an h-bad mixed pair implies its P point lies on the line through h and Q, and at most one P point lies there since {h,x,y} is a basis. Similarly a-bad mixed pairs occupy at most one column, fixing the Q point. Thus some mixed pair is compatible with both h and a. Reach that pair by one outsider swap, change L, then complete Q. This uses exactly three swaps. This argument also proves the following useful scheduling fact: if old/new L points differ and both outsider labels change, one can place the L exchange before, between, or after the two outsider swaps so that both L choices are compatible at the moment of exchange.

### Target tight, with some agreement

Write Y_i={a,b,z}. First suppose z agrees (z=x or y), say z=x, so y is the departing outsider.

* If one desired L is h, exchange y for the missing L point from its tight donor. If that donor rejects y, replace its retained L by any point in another tight row first; the unique forbidden L point was its old retained point. This uses at most two swaps.
* If neither desired L is h and their donors differ, cross y for one desired L whose donor accepts it, then replace h by the other desired L through a pure tight-row swap. If both donors reject y, first swap their retained L points with each other. The first donor now accepts y, and the desired L points have not moved. At most three swaps.
* If both desired L points a,b are in a single tight donor H={a,b,w}, cross y for one of a,b so that the retained point is compatible with {w,y}. Such a choice exists. If {h,w,y} is a basis, replace h by the remaining desired point in H and finish. Otherwise prepare instead by swapping b for a line point c of another tight row J. Now H={a,c,w}, and c≠h is compatible with {w,y} since h was its unique forbidden point. Cross y for a, then swap h for b in the tight row J. Three swaps.

Next suppose the target outsider z is new but one desired L is h. Let a be the other desired L, from H. If z is in a separate tight donor, cross a for x or y accepted by H; if H rejects both, replace its retained L point from another tight row first. The retained L was the unique forbidden point for both outsider pairs, so either old outsider is then accepted. After the cross, the source is tight and can exchange its remaining old outsider for z from its tight donor. At most three swaps.

If z is also in H={a,g,z}, the intended donor triple is {g,x,y}. If it is dependent, first replace g by a point of another tight row, making this final donor triple independent. Now at least one of x,y is accepted for the first cross a↔x or a↔y: otherwise g,z,x,y would be collinear, contrary to independence of {g,x,y}. Correct the remaining outsider from H, which ends at that independent triple. At most three swaps.

### Target tight, no agreement

Here h,a,b are distinct and x,y,z distinct. Consider the four donor patterns.

If the two desired L donors H1,H2 differ and the z donor is separate, at least one of H1,H2 accepts one of x,y: they cannot both reject the pair x,y since their retained L points differ. Cross that desired L for an accepted outsider, making i tight. Then replace h by the other desired L and correct z by pure swaps with the remaining tight donors.

If the L donors differ and z is in H1, first try crossing the desired L from H2 for x or y. If successful, the remaining two corrections are pure swaps with H1, still tight. If H2 rejects both x,y, H1 has a different retained L point, which is not on their line, so its final triple with x,y is independent and it accepts at least one of them for its first cross. Cross the desired L from H1, swap z for the remaining old outsider (H1 now has its certified independent triple), then replace h by the desired L from H2. Three swaps.

If both desired Ls are in H={a,b,w}, exchange h for a or b so that the resulting slack row is a basis (at least one choice). H is still tight, retaining h when supplying its remaining desired L. Now cross that desired L for an accepted x or y: if H rejected both, h,w,x,y would be collinear, contradicting the original source basis. Row i becomes tight. If z is in a separate tight donor, correct it by a pure outsider swap; if z=w is in H, correct it by an outsider swap with H, whose final triple is the original source basis {h,x,y}. Three swaps.

This completes Lemma 1. All constructions have kept the other slack row j unchanged; any preparatory tight row can be chosen among the at least two tight rows. A zero target is not needed because the minimum-counterexample reduction already excludes concentration in both orientations.

## 3. Count the hard common tight rows

Each source slack row must receive at least one desired point from the other source slack row, by Lemma 1. These two cross labels are distinct and consumed by the two targets at indices in S, not by common tight targets.

Recall the good-common-tight-row lemma from the previous proof: if its desired outsider agrees or comes from a tight donor, and at most one of its desired L points comes from a slack donor, it can be corrected within three swaps. Thus every common tight row in a minimum counterexample consumes a source slack outsider, or both source slack L points. The two source slack rows together hold four outsiders and two L points. After the required cross labels, at most four labels remain, so r≤4. Moreover r=4 can hold only if the two cross labels are exactly the two L points: if one outsider and one L were used there would be three outsiders and one L left, allowing at most three hard common tight rows; if two outsiders were used there would be two outsiders and two L left, again allowing at most three. Hence equality r=4 implies the two source slack rows exchange their L points in their targets, and all four source slack outsiders are desired at four distinct common tight rows. In particular every missing desired outsider of either source slack row is from a tight row; in fact neither source slack row has an outsider agreement, because all four old outsiders are destined for common tight rows.

We now exclude r=4 in each possible overlap u.

## 4. A tight target receiving only the other slack L

We isolate the geometric test needed in the equality case. Let the two source slack rows be {h,x,y} and {g,p,q}. Suppose the first has target {g,a,z}, with a,z supplied by tight rows, all labels wrong at the first row. Let H={a,w,v} be the tight donor of a, with retained L point w and outsider v (v may equal z). If this row is hard, then

1. the four outsiders x,y,p,q are collinear on a line F, and
2. w lies on F.

Indeed, if either x or y can be exchanged for g in the other slack row, that donor becomes an independent zero row, while i becomes tight. Then replace h by a and its remaining outsider by z via pure tight-donor swaps. This gives a cheap repair. Otherwise both {x,p,q},{y,p,q} are dependent, so all four outsiders lie on F. Since the two source slack triples are bases, h,g lie outside F. Thus the pure L swap h↔g between the slack rows is legal. If w∉F, H cannot reject both x,y for its subsequent cross (otherwise its line through w,v is F). Cross a for an accepted x or y. If z is in a separate tight donor, its correction is legal. If z=v is in H, H's final triple {w,x,y} is independent because w∉F. Again the source is cheaply corrected. This proves both necessary conditions. In particular F meets L in exactly the unique point w, distinct from h,g.

## 5. Exclude equality r=4

If u=0, both source slack rows have tight targets. Under the equality characterization in §3, they have targets {g,a,z} and {h,b,t}, where a,b are distinct L points supplied by tight donors and z,t are outsiders supplied by tight donors. Both are hard. The test in §4 applied twice forces their four outsiders to lie on the same line F (the line is uniquely determined by the two outsiders of either slack row). It also forces the retained L point in the donor of a and that in the donor of b to equal the unique point of F∩L. This is impossible: distinct tight donors contain disjoint labels; if the donor is the same, then its distinct desired points a,b leave distinct retained points b,a. Thus at least one source slack row is cheaply correctable.

If u=1, name the source slack rows i={h,x,y}, j={g,p,q} so i has a slack target and j a tight target. In equality, i's target L is g, its two target outsiders from tight rows, and j's target includes h plus another L point from a tight row and an outsider from a tight row. If h is compatible with {p,q}, the scheduling fact in §2 corrects i using two outsider swaps from tight donors and the L swap h↔g at a time when the i pair is compatible with both L points. The other slack row j accepts h throughout that exchange by assumption, so i is cheaply corrected. Thus a hard i requires h to lie on the line through p,q. But the hard j, by §4, requires all four outsiders x,y,p,q to lie on that line, contradicting the original basis {h,x,y}. Therefore equality is impossible here too.

If u=2, both source slack rows have slack targets with exchanged L points and two completely new outsiders each. All four desired outsiders are in distinct tight donors (each tight row has one outsider). The scheduling fact in §2 allows each slack row to perform its two outsider swaps before/between/after the L swap as needed, with a pair compatible with both old and new L points at the chosen exchange instant. Perform the necessary preparatory outsider swaps independently for both slack rows, swap h↔g between them, then finish the remaining outsider swaps. Each donor stays tight, and the four outsider donor labels are distinct, so there is no interference. This corrects both slack targets within five swaps. Delete them; the remaining line has exactly 2(k−2) points in tight rows, so the saturated theorem finishes in 3(k−3) swaps. The total is at most 3k−4, contradicting minimality.

All overlap cases exclude r=4. Thus r≤3 and k=4−u+r≤7−u, proving the theorem.

## 6. Status

The argument is analytic and uses only elementary matroid exchange and rank-two-flat geometry. No enumeration or computational hypothesis is used. It is not an exclusion of k=4,...,7, nor a proof of the unrestricted Bai–Zhang question; independent review remains open. The next obligation is to analyze r≤3 with the two required cross labels, or to obtain a finite exact coverage proof for the residual row patterns. The previous mixed-profile finite core is no longer needed for a first counterexample.
