# Minimum rank circuits, opening sweeps and the exact saturated-pencil game

Agent 25, 2026-12-04. Analytic partial theorem for Yu–Romaniello–Liu–Hao, [arXiv:2611.38026](https://arxiv.org/abs/2611.38026), Q5.3 (source statement located 2026-12-04; full latest PDF was not retrievable in this invocation). The original asks which projective planes of order q attain indicated domination number v+1, v=q²+q+1, and in particular whether every Desarguesian plane of order q>=3 attains v. The earlier finite certificates for q=3,4,5,7 and the Agent74 pencil-branch theorem are not repeated. The results here hold for arbitrary projective planes unless otherwise specified. Independent identity review and external priority remain pending; no complete solution or original-count increment.

## 1. Rank representation and minimum circuits

Let P and L be the point and line sets. For each point p define c_p=(e_p,0) in R^(v+1); for each line l define c_l=(a_l,1), with a_l its point-incidence vector. Use the bilinear form diag(I_v,-1). The Gram matrix is M=[[I,A],[A^T,qI]], because different lines intersect once. The c_x span R^(v+1), the form is nondegenerate, and the Gram matrix has rank v+1. Its nonzero pattern is exactly the closed-neighborhood relation.

For a legal selection sequence S, write U for the undominated vertices. The span of {c_x:x in S} is orthogonal to the span of {c_y:y in U}. The selected columns are independent: each reply has a nonzero inner product with the indicated undominated vertex, orthogonal to all earlier selected columns. Put r(U)=dim span {c_y:y in U}. A move drops r(U) by at least one, since it restricts that span to a proper hyperplane. Therefore every continuation takes at most r(U) rounds, and |S|+r(U)<=v+1. If at least one additional independent vector belongs to span(U)^perp beyond span(S), then |S|+r(U)<=v and the lower-bound value v is secured.

**Theorem 1 (sharp circuit size).** Every nonzero linear relation among the c_x has support at least 2q+2. Over R the relations attaining equality are exactly scalar multiples of the following and their duals: choose distinct lines l,m, and write
```
c_l-c_m - sum_{p in l\m} c_p + sum_{p in m\l} c_p = 0.
```
In particular all selected vertices plus any one unselected vertex are independent whenever |S|<=2q.

Proof. Write a for point coefficients, b for line coefficients. A relation gives sum(b)=0 and a=-Ab. Consequently sum(a)=0 and A^T a=-q b, using A^T A=qI+J. Neither coefficient vector is zero, and each has at least two nonzero entries. Let s,t be their support sizes. If 2<=t<=q+1, each supported line has at least q+2-t points on no other supported line. Such private points are distinct across supported lines and have nonzero point coefficient. Hence s>=t(q+2-t), and
```
s+t >= t(q+3-t) >= 2q+2.
```
The last inequality is the minimum of a concave quadratic on [2,q+1]. The identical argument using A^T a=-q b applies if s<=q+1. Otherwise s+t>=2q+4.

Equality requires one support size 2 or both q+1 (the endpoint condition; also valid for q=2). If t=2, sum(b)=0 gives the displayed difference. If s=2, the dual difference follows from A^T a=-q b. If s=t=q+1, every supported line has precisely one private point; it meets the other q supported lines in q distinct points (no triple concurrence). Every intersection must have point coefficient zero, so b_l+b_m=0 for every pair. Three nonzero real coefficients cannot satisfy these pairwise equations. This excludes the remaining equality profile. The displayed differences have exactly 2q+2 support. QED.

**Corollaries.** At any state with at most 2q selected vertices, an unselected exhausted vertex (one whose entire closed neighborhood is dominated) certifies an extra rank saving, immediately. More generally, if |S|+2<=2q+1 and two distinct unselected columns have proportional nonzero restrictions to U (equivalently their inner products against the c_y in U are proportional), their appropriate difference is an extra kernel vector and saves a move. These criteria do not assume coordinates, symmetry, or finite-field rank.

## 2. Two opening sweeps

Start after the first reply p, a point; use dual statements if the reply is a line. Choose a line l through p and repeatedly indicate any undominated point of l. Unless Staller selects l, the phase ends in at most q more moves with all points of l dominated, and l itself was already dominated by p. By Theorem 1, the unselected exhausted l saves a move.

If l is selected instead, the prior replies consisted of k points of l (including p) and b transversal lines meeting l in distinct nonselected points. No reply covered more than one previously undominated point of l except l itself, so k+b<=q and the total so far is k+b+1<=q+1. Select an unselected point r on l as a new target. If b>0 choose the intersection of one of those transversal lines with l, so at least one other line through r is already dominated. Repeatedly indicate undominated lines through r until Staller selects r or none remain.

**Theorem 2.** If the second sweep ends without selecting r, a rank saving is guaranteed. Indeed r is dominated by l and its pencil exhausted. If b>0, at most q-1 replies were required in the second sweep, and |S|<=2q, so Theorem 1 applies. If b=0, at most q replies were required. The only possible |S|=2q+1 case has k=q, and every second-sweep reply addresses exactly one of the q other lines through r. All selected lines are l and some of these lines through r. If r were dependent on S, Theorem 1 would force the entire S plus r to be a minimum circuit. The type with 2q lines is impossible since there are at most q+1 selected lines (q>=2; for q=2, 3<4). For the type with two lines, those two are l and a line through r. Their difference circuit excludes their intersection r, a contradiction. Thus r is independent here as well. If r is actually selected, the opening has not yet been resolved. This is a genuine remaining branch, not an asserted general strategy.

## 3. Exact saturated-pencil subgame

The following theorem applies even to abstract undominated sets, not only reachable states. Suppose U consists of point set X and line set B, where B comprises k>=2 lines through a point p0 outside X. Every point on every line of B except p0 belongs to X. Write E = X minus the union of the k disjoint q-point groups. Then
```
r(U)=|X|+1
```
because all remaining line rows, after quotient by the independent point rows, equal (e_p0,1). A transversal is any line not through p0. It intersects each group in exactly one point.

**Theorem 3 (exact classification, q>=3).** The optimal remaining game length is at most |X| unless k=2 and E is empty. In that exceptional case it is exactly |X|+1=2q+1. The proof gives an explicit continuation needing no search. (The favorable case k=2,E nonempty also works for q=2.)

Proof of the favorable cases. Indicate a point x in the first full group l.

* If the reply is l, it removes q points and the line, leaving a full pencil or no lines. Its remaining rank is at most |X|-q+1<=|X|-1, so the move saves.
* If the reply is x and k>=3, delete x and l. The new state is a full pencil with k-1 groups, plus q-1 extra points from l. It is favorable by induction on k, because the remaining budget is |X|-1.
* If the reply is x and k=2, fix z in E. Let l' be the other line and x'=(xz) intersect l'. This is an undominated point other than p0. Indicate x'. The point reply removes x' and l'; the l' reply removes at least two vertices. Every other line through x' is a transversal, meeting l in an undominated point unless it is xz, in which case it meets the undominated z. Thus every reply removes at least two remaining vertices. Immediately before this second indication there are exactly |X| remaining vertices (|X|-1 points and one line), so the total including the first reply is at most |X|.
* Otherwise the reply is a transversal m through x. It removes at least k points and no line of B. If it removes at least k+1 points, the number of remaining vertices is <=|X|-1 and we finish within budget by arbitrary indications. If it removes exactly k points, every full group now has precisely one dominated point, on m; all E remains. There are exactly |X| remaining vertices. For k>=3, indicate an undominated point x' on any full group. Every transversal reply is distinct from m, intersects m at most once, and therefore covers at least k-1>=2 remaining points in the groups. Point and own-group replies cover at least two vertices as well. For k=2 and z in E, let y be the removed point on the other group l', and choose x'=(yz) intersect l. Since z is not on m, x' is undominated and not p0. Every transversal through x' either equals yz and covers z, or hits l' at an undominated point. Again every reply removes at least two remaining vertices. In both cases the two initial moves and the remaining singleton bound give total <=|X|.

This proves the induction. In the exceptional case k=2,E empty, any line indication allows Staller to reply p0, remove both lines, then take all 2q points individually, for 2q+1 total. Any indicated point x allows Staller to reply x, removing its line and itself. The remaining state has 2q vertices and each admits a singleton-gain reply: the remaining line via p0; every point of the removed line via itself; every point y of the remaining line via the transversal xy (the only remaining point of that transversal is y). The singleton property persists under deletion of any subset of the undominated vertices, because a singleton reply remains singleton on any smaller set containing its witness. Thus Staller forces 2q additional moves. The rank bound gives the matching upper bound. QED.

For reachable states this covers exactly the following rank-boundary family. Let t=|S|, R=v-t and suppose both undominated sides are nonempty, at least two undominated lines remain, at least one line was selected, and |X|=R. The rank bound forces the line rows modulo the point rows to have rank at most one. Since their last coordinates are all 1, their point-incidence restrictions to P minus X coincide. Every undominated line meets a selected line at a dominated point, so these common restrictions are nonempty. Two distinct lines meet once, so the common restriction is exactly one point p0. This forces the full pencil described above. In particular every selected line passes through p0: it must meet each of the two undominated lines in their sole dominated point. Consequently the only saturated-pencil obstruction with at least two undominated lines is k=2, R=2q. The dual statement holds with points and lines swapped. The earlier Agent74 pencil branch is the case k=q, X all affine points.

## 4. Single line and near-boundary reductions

If there is just one undominated line l and arbitrary point set X, the rank is |X|+1 (provided X nonempty; the same formula also holds when X empty). The exact one-saving criterion is:

* either every point of l lies in X, in which case indicating l guarantees at least two newly dominated vertices;
* or some x in X intersect l has the property that every other line through x meets X in a second point, in which case indicating x guarantees at least two.

If neither condition holds, every undominated vertex has a singleton-gain reply: l via one of its dominated points, x outside l via itself, and x on l via a transversal containing no other point of X. By persistence of singleton gains, the optimal remaining length is exactly |X|+1. This is a complete criterion, not a heuristic.

For an arbitrary reachable state with R=v-|S|, both sides nonempty, the ranks of either side individually equal their cardinalities, and any vector of the other side lies outside that span (use the dual representation for the line side). Hence max(|X|,|B|)<=R, independently of strategy. If |X|=R-1, the line incidence restrictions to P minus X with the extra constant coordinate have rank <=2. Distinct binary restrictions lie on an affine line over R, which contains at most two distinct binary vectors (take a coordinate where two endpoints differ). Thus the undominated lines have at most two different dominated-point incidence patterns. Any repeated nonempty pattern consists of one point, and its lines form a full pencil. If there are >=3 undominated lines and a selected line, this forces every selected line through the common point of the repeated pattern. This provides a concrete near-boundary gate for the general problem.

## 5. Reproduction and remaining obligation

The proof is analytic and uses only the projective-plane axioms. The [exact local diagnostic](../sims/pencil_strategy_agent25.py) checks every legal branch of the stated pencil continuation, not a renewed full-game census. For q=3 it enumerates all pencil subsets of size >=2 and all extra point subsets, and for q=5,7,11 it uses deterministic sampled pencil and extra sets. Local Python execution: q=3 5863 recursive cases / 77625 arcs, q=5 6250 / 112630, q=7 17470 / 385101, q=11 51110 / 1556815; PASS. The exceptional-state singleton strategy is checked on every indicated point. These are author-level tests, not independent review or a proof of arbitrary-plane coordinates.

The missing step is a global strategy forcing a favorable boundary state (or another rank drop) while avoiding the actual two-full-group obstruction and the single-line singleton obstructions. The two sweeps alone do not ensure this: Staller can select their targets before exhaustion. A simple preservation of positive-definiteness of the selected Gram principal submatrix is not assumed. No new original problem is counted.
