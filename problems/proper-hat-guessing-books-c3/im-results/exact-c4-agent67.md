# Four-spine coverability: C_4 = 305

**Agent 67, 2026-12-10.** Complete author-level proof of the next exact constant in Zhai, [Proper Hat-Guessing on Two-Spine Book Graphs](https://arxiv.org/html/2607.25274v1), §8.2, with a reproducible finite integer arithmetic certificate. This is a companion to the full kernel-checked C_3 result, not a second count of the universal box question or a complete solution for all k. Independent reviews and external priority clearance remain pending.

## Statement

For finite sets Q of proper ordered 4-tuples (coordinates pairwise different), write p(Q) for the sum of the cardinalities of the four coordinate-deletion projections, s(Q) for the size of the union of all colors appearing in Q. In the source's Definition 3.1, a configuration is coverable iff it partitions into four parts, each injective under its designated deletion projection. By the source's Lemma 3.2 (finite Hall theorem), noncoverability is equivalent to containing Q with |Q|>p(Q). We prove

**Theorem.** C_4 = min{|P|+s(P): P noncoverable proper} = 305.

The preceding one-overlap search found cost 316; the source's disjoint-box bound is 317. The construction below is not the whole proper part of a box. By the source's stabilization theorem, the eventual and supremal HGP(B_{4,n}) are 305.

## 1. Explicit upper bound

Take pairwise disjoint sets A,B,C,D of size four. Put A={a0,a1,a2,a3}, B={b0,b1,b2,b3}, C={c0,c1,c2,c3}. Start with the full proper 4^4 box A×B×C×D. Append a slice with fourth color a0 and first-three-coordinate set

E=({a1,a2,a3}×{b0,b1,b2}×{c0,c1,c2}) union ({a1,a2}×{b3}×{c0,c1,c2}).

It has 27+6=33 tuples, complementary projection sizes 12, 9, 11 (sum 32), all avoiding a0. The base box has 256 tuples and sum of projection sizes 256. The new fourth color is not in D, so the first three projections gain exactly the three projections of E, while the fourth projection does not change. Hence Q has 289 tuples and p(Q)=288. All tuples are proper, support is the original 16 colors, cost=305. This is an explicit witness, checked literally by the certificate.

## 2. Minimal Hall witness, no singleton fibers, slicing

Suppose a noncoverable proper configuration of cost <=304 exists. Take an inclusion-minimal Hall-violating subset Q, e=|Q|, s=s(Q). It has cost <=304, p(Q)=e-1, and every occupied deletion fiber has at least two tuples. Indeed removing any tuple decreases e by one, and cannot increase p; if deficiency >=2 it remains bad. If some fiber is a singleton, removing its unique tuple reduces p by at least one, also preserving positive deficiency. Both contradict minimality.

If s<=7, each projection fiber has at most s-3<=4 choices of the missing color. Thus e<=4|pi_i Q| for every i, summing to e<=p(Q), impossible. So s>=8 and e<=296. Likewise if all four individual coordinate supports have size <=4, every fiber has at most four choices, impossible; at least one axis has >=5 colors.

Fix any axis, with a occupied values. For each value v let Q_v be the 3-tuple slice obtained by deleting the fixed coordinate, e_v=|Q_v|, p_v the sum of its three projection sizes. Let M be the cardinality of the union of these slices (the remaining deletion projection). Then

e=sum e_v, p(Q)=M+sum p_v=e-1, M>=max e_v.

Deleting the entire v-slice leaves M unchanged by the no-singleton-fiber property. Minimality implies e_v>=p_v+1, so every slice itself violates Hall. Moreover each slice inherits the two-lift property along all three remaining axes. Every nonempty 2D slice inside it has at least four pairs: each occupied row and column has degree >=2. If the slice has x pairs, r rows and c columns, x<=rc and therefore r+c>=ceil(2 sqrt(x))=:f(x).

## 3. Exact arithmetic reduction

Here is a self-contained integer lower bound G(n) on the projection sum of every nonempty three-coordinate set with n tuples and no singleton deletion fiber. For m,n in 0..296 let D[m,n] be the minimum sum of f(x) over partitions of n into parts x with 4<=x<=m, or +infinity if no such partition. D[m,0]=0; D[0,n>0]=infinity. For m<4 use D[m,n]=D[m-1,n]. Otherwise use
D[m,n]=min(D[m-1,n], f(m)+D[m,n-m]) if n>=m; if n<m use D[m-1,n].
This recurrence splits partitions according to whether they contain a part m. It terminates by ascending m, then ascending n. Let
G(n)=min_{4<=m<=n} [m+f(m)+D[m,n-m]].
For any chosen axis of a triple set, its pair-slice sizes give a partition with maximum m; the remaining projection union has >=m pairs, and the two other projections total >=sum f(x). Thus p>=G(n), regardless of the geometry or color identifications. The finite sentinel 10000 exceeds every finite sum in this range.

The checked arithmetic gives G(n)>=n for 1<=n<=32. Since every Q_v has e_v>p_v>=G(e_v), all e_v>=33. For any axis with a>=5, its sorted slice sizes x1>=...>=xa>=33 satisfy
sum x_i=e<=296, x1+sum G(x_i)<=e-1.
There are at most eight slices. The complete finite classification is:

* e>=289 and a=5 (no solutions for a>=6 or e<289).
* For e=289..293, the profiles are exactly the following (all listed in nonincreasing order):
  * 289: (64,64,64,64,33).
  * 290: (64,64,63,63,36); (64,64,64,62,36); (64,64,64,63,35); (64,64,64,64,34).
  * 291: (64,64,64,63,36); (64,64,64,64,35).
  * 292: (64,64,64,63,37); (64,64,64,64,36).
  * 293: (64,64,64,63,38); (64,64,64,64,37); (65,64,64,64,36).
* For e=294,295,296 there are respectively 14,42,52 profiles. In every one x1<=64, at least three x_i>=59, and the residual E=e-1-x1-sum G(x_i) is <=2, with G(x_i)<=48 for every x_i>=59.

The recurrence and search in [c4_certificate.py](../sims/c4_certificate.py), exact checked blob 3220d7fb94a4e18d656cda5f75353267c402f8c8, reproduce all statements using only integer arithmetic. To clarify exhaustiveness: the first search constructs each nonincreasing partition by choosing its largest remaining part x between max(33,ceil(rem/k)) and min(previous,rem-33(k-1)), where k parts remain. A memoized exact maximum over suffix partitions prunes only those that cannot reach the necessary total sum of (x-G(x)) > x1. The suffix recurrence uses exactly the same exhaustive range. All total e=165..296 and all a=5..floor(e/33) are checked. The residual E accounts for all possible excess above these projection lower bounds: M-x1 + sum(p_i-G(x_i))=E, with all summands nonnegative. Every coordinate support of Q is <=5: otherwise that axis itself would give an excluded profile.

## 4. Small residual range, 289<=e<=293

Each triple slice has all three coordinate supports <=5. A triple set of size 62 and projection sum <=48, or size 63 or 64 and projection sum <=50, with the two-lift property, must have exactly four colors on each of its axes. For any axis with a occupied values, its nonempty pair slices have sizes in [4,25], with sum equal to the triple-set size and max+sum f(x) <= the projection sum. There cannot be <=2 slices (capacity <=50). For a=3 or 5 the bounded search of these integer profiles in the certificate has no feasible profile at the stated bounds. Hence a=4 on every axis.

The profiles in Section 3, together with the residual E, show:
* e<=292: four slices of size 62..64, each satisfying the preceding projection limits.
* e=293: at least three such slices.
* In all these cases M<=66.
The certificate checks these implications for every listed profile. For each such large slice the three coordinate supports, each of size four, are pairwise disjoint. If any two shared a color, their equal-coordinate pairs would forbid four tuples of the 64-cell product; the slice has >=62, contradiction. Any two distinct support-boxes of side lengths (4,4,4) intersect in at most 48 tuples, so two of our slices with different support-boxes would have union size >=62+62-48=76>M. Thus all these large slices have identical supports, a total of 12 distinct colors. Their distinct fixed-coordinate colors must lie outside all 12 by properness (each support color actually occurs in its slice). For e<=292 this yields s>=16 and e+s>=305. For e=293 we have s>=15 and e+s>=308. Both contradict e+s<=304.

## 5. Large residual range, 294<=e<=296

Choose an axis of Q with five occupied colors. At least three of its slices have sizes 59..64. Each has G<=48, and their total excess above G is <=2. Consequently at least one such slice T has projection sum <=49. We prove that T uses at least ten distinct colors. The fixed color of this slice cannot appear in T, so s(Q)>=11, implying e+s>=305 as required.

**Triple-set lemma.** Let T be a proper triple set with the two-lift property, 59<=|T|<=64, p(T)<=49, and each individual axis support size <=5. Then s(T)>=10.

Proof. Suppose first all support sizes <=4. To hold >=59 tuples each must be exactly four. If their union has <=9 colors then the 12 support occurrences contain at least three repetitions, so there are at least two distinct equal-coordinate restrictions (a specified common color in two specified coordinates). Each removes four product tuples; two such restrictions overlap in at most one tuple, hence at least seven are removed, leaving <=57. Thus s(T)>=10.

Otherwise choose an axis of size five and write its pair-slices in decreasing sizes. Every pair-slice has 4..25 pairs, and max+sum f(x)<=49. The certificate exhausts these profiles, yielding exactly:

| |T| | possible profiles |
|---|---|
|59|(12,12,12,12,11); (13,12,12,11,11); (13,12,12,12,10); (13,13,12,12,9); (14,12,12,12,9)|
|60|(12,12,12,12,12); (13,12,12,12,11)|
|61|(13,12,12,12,12)|
|62..64|none|

A 12-pair slice with r+c=f(12)=7 is a full 3×4 or 4×3 rectangle on seven distinct colors; call it full. Two distinct such rectangles intersect in at most nine pairs, hence their union would have >=15 pairs. But in all listed profiles the total pair-projection union M' is <=14, since M'+sum f(x)<=49. All full rectangles therefore have identical row and column supports.

In the profiles (12,12,12,12,11) and (12,12,12,12,12), the residual projection budget is at most 2 beyond 12+sum f(x). At least two of the 12-pair slices are full; if only two were full in the first profile, both remaining 12-pair slices would consume one extra each, forcing M'=12. Then every 12-pair slice equals the full rectangle, a contradiction. In the second profile at least three are full immediately. Therefore at least three full rectangles exist in either case. Their seven colors and three distinct outside slice colors give >=10.

All other profiles have zero residual above max+sum f(x), hence every 12-pair slice is full. Only (13,12,12,11,11) and (13,13,12,12,9) have fewer than three full rectangles (two). Here M'=13; any 13-pair slice whose fixed color belongs to the common seven-color rectangle would omit at least three of its 12 pairs, and can add at most one outside pair. It would have <=10 pairs, contradiction. Thus the fixed color of a 13-pair slice is also outside the rectangle support, giving a third distinct outside color. In every case s(T)>=10. QED.

Sections 4 and 5 contradict every possible e<=296. The upper construction gives C_4=305.

## 6. General exact cardinality and a uniform refined bound

The integer-grid projection-minimization theorem of Lev–Rudnev, *Minimising the Sum of Projections of a Finite Set*, Discrete Comput. Geom. 60 (2018), 493–511, [arXiv:1610.02504](https://arxiv.org/abs/1610.02504), Theorem 2.1 (equivalently their shell-order/daisy minimizers), gives a useful all-k consequence. Define N_1=2 and N_k=k^k+N_{k-1}, i.e. N_k=1+sum_{j=1}^k j^j. Then the minimum cardinality of a Hall-violating configuration, ignoring support cost, is N_k, also among proper configurations.

Indeed, for n<=k^k, Loomis–Whitney and AM–GM give p>=k*n^((k-1)/k)>=n. The shell initial segment of size k^k+r, 0<=r<=k^(k-1), is a full k^k cube plus a (k-1)-dimensional shell initial segment of r cells on one face. Its projection sum, minimal over every n-point set, is k^k+g_{k-1}(r) where g denotes the exact minimum projection sum. Inductively first strict violation occurs at r=N_{k-1}. This is within the stated face range: N_1=2, and N_{k-1}<k^(k-1) for k>=3 follows inductively from N_{k-2}<=(k-1)^(k-2). Properness can be arranged by disjoint color labels for the coordinate axes.

More efficiently for k>=3, recursively construct an N_k witness from a k^k cube and an N_{k-1}-point face. The face has one axis of size k and all other axes of size k-1 (for dimension 1 the witness is two points). Thus it fits inside the original k-sized coordinate supports, and at least one color of one of those other axes is unused in the face. Borrow such a color as the new value of the outer coordinate instead of introducing a fresh color. The full cube has pairwise disjoint coordinate color sets of size k; the appended face is proper because the borrowed color is absent from it. Its projection count is unchanged by this borrowing (the new outer color was not in the old outer support); it creates deficiency one by induction. Hence its union support size is exactly k^2, giving C_k<=N_k+k^2. The general fiber argument gives support>=2k for any Hall-violating proper configuration: if s<=2k-1, each projection fiber has at most k allowed lifts. Combined with Hall and the exact cardinality bound,

**N_k+2k <= C_k <= N_k+k^2 for all k>=3.**

The interval is additive O(k^2), and C_k/k^k tends to 1. This general bound uses the known projection theorem; the C_4 proof above is independent of it and self-contained apart from standard finite Hall. The exact cardinality recurrence is a consequence of prior projection minimization, not claimed as a new independent theorem in its own right. The support borrowing and C_4 exact result advance the source's proper variant. Whether C_k=N_k+k^2 for all k>=5 remains open.

## Reproduction and status

Run `python3 problems/proper-hat-guessing-books-c3/sims/c4_certificate.py`. The output is PASS, literal witness cardinal 289, projections [76,73,75,64], 16 colors, cost 305. All finite search bounds are derived above. This is an author-level exact proof, arithmetic presently checked with Python (not yet a complete Lean formalization). No independent reviewer or external publication clearance is claimed.
