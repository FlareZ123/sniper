# House: a sharper fractional obstruction by common rectangle profiles

Agent 67, 2026-12-09. Author-level partial theorem, independent review and external priority pending.

**Theorem.** For the House graph H (square abcd, roof r adjacent to a,b), write H_m and P_m for the largest palettes of winning ordinary and proper m-guess strategies. Then
$
H_m < (19397/5000)m=3.8794m,\qquad
P_m < (19397/5000)(m+3).
$
In fact the common fractional limit is at most 3.8794, improving Agent 109's 159/40=3.975, and remains at least 2+sqrt(3) by the chordal spanning subgraph. This is a new partial bound, not an exact solution of the fractional problem or another counted original. The finite rational interval certificate is independently implemented in Python and Lean. The reduction from arbitrary game strategies to the scalar inequalities is analytic.

## 1. Normalization and wrong-roof rectangles

Suppose an ordinary winning strategy has q/m >= c=19397/5000. Replace every colour by 5000 copies, decode observed colours to the originals, and guess every copy of each original guess. Restrict the new palette to exactly 19397m colours, discarding out-of-palette guesses; fill lists to 5000m distinct guesses. This preserves winning and reduces the proof to q/m=c. Hereafter m denotes this new guess count if rescaling was needed. All lists have exactly m guesses, possible because q>m.

For colours a,b,r with roof wrong, let X consist of d colours for which a is not guessed by A(b,d,r), and Y consist of c-colours (use z for a colour at vertex c below) for which b is not guessed by B(a,z,r). Normalize x=|X|/m and y=|Y|/m. For each (d,z) in X times Y both upper corners and roof miss; either C(b,d) contains z or D(a,z) contains d. Hence 0<=x,y<=c and xy<=x+y. Define f(x)=c if x<=1, and min(c,x/(x-1)) otherwise; then y<=f(x), and f is nonincreasing.

Fix b. Define h(z)=(number of d such that z is in C(b,d))/m. The sum of h over all z is q, since each C(b,d) has m entries. For a wrong-roof rectangle and every z in Y, at most m values of d in X can be hit by D(a,z), so h(z)>=(x-1)_+, where (v)_+=max(0,v).

**Two-profile inequality.** For any two wrong-roof rectangles at the same fixed b, with x1<=x2 and y1>=y2, put a=(x1-1)_+, b2=(x2-1)_+. Since h(z) is shared, its normalized mass is at least b2*y2+a*(y1-y2) (use the Y2 contribution and the part of Y1 outside Y2, whose cardinality is at least |Y1|-|Y2|). Therefore
$
a y_1+(b_2-a)y_2 \le c.
$
No assumption is made that the rectangles share a, r, or a particular orientation; only the bottom rule C(b,.) is common.

## 2. Strict one-profile separation at c=19397/5000

Set L=c(c-2)/(c-1)=182273609/71985000 and U=L/(L-1)=182273609/110288609. Then 1<U<L<c. The scalar certificate proves: for 0<=x1<=U, L<=x2<=c and y1>=L>y2>=0, if y_i<=f(x_i) and the two-profile inequality holds, then the chord evaluated at x=L has height strictly less than L.

Proof of finite certificate. For a box [l1,u1] times [l2,u2] in [0,U] times [L,c], set
$
w=(u_2-L)/(u_2-u_1), A=f(l_1), B=f(l_2),a=(l_1-1)_+, d=l_2-1-a.
$
The actual chord weight w'=(x2-L)/(x2-x1) is nonnegative and at most w, since both partial derivatives are nonnegative in x1<L<=x2. Since y1>=y2, replacing w' by w increases its value. Monotonicity of f gives y1<=A,y2<=B. Also a y1+d y2 <= c, because the exact mass is (x1-1)_+(y1-y2)+(x2-1)y2, monotone in both x coordinates when y1>=y2>=0. Here d>0. Drop y1>=y2 and maximize the resulting linear objective w*y1+(1-w)*y2 over nonnegative heights with these box caps and the single budget constraint. The exact fractional-knapsack maximum fills y1 first when w*d >= (1-w)*a, and y2 first otherwise. If a=0, y1 is free and the first case applies. This is a valid upper bound on the actual chord.

Starting from the full box, bisect the longer coordinate interval whenever this upper bound is not strictly below L (ties bisect the first coordinate). Every leaf is a closed box; the union covers the initial box exactly. [Python checker](../sims/house_profile67.py) uses rational arithmetic only, verifies 866 leaves, 1731 nodes, depth 32, and maximum leaf upper bound
3801609727617855642796429721177 / 1501363199576680563144341142272.
The exact strict margin below L is
1570507187504721306806271694331 / 13509453740190918792243174640806240000.
[Lean arithmetic replay](../sims/HouseProfile67.lean) independently checks the recursive finite certificate by kernel reduction (not native_decide), as well as both rational constants and their order. Lean 4.36.0-rc2 reports only propext, Classical.choice, Quot.sound for the three checked declarations. The box monotonicity and knapsack optimization justification above are analytic, not claimed kernel-formalized.

## 3. Averaging proves the arbitrary-strategy upper bound

At a fixed b, there are exactly q(q-m) pairs (a,r) with roof wrong. Across ALL q^2 pairs, the sum of the unnormalized number of successful A guesses over d is m q^2: for each d,r, exactly m choices of a succeed. Thus the mean normalized x on roof-wrong pairs is at least c-q/(q-m)=L.

We show that its mean y is strictly below L. The finite set of normalized rectangle points lies below the hyperbola xy<=x+y. Every point with x>=L has y<=f(L)=U<L. Suppose a probability distribution of these points has mean x>=L and mean y>=L. Maximize mean y on the compact probability simplex cut by mean x>=L. A maximizing vertex is supported on at most two points: if the inequality is inactive only one simplex vertex, and if active the two equalities (total mass, mean x) leave at most two positive entries, by an elementary perturbation in their nullspace. A one-point support cannot reach L in both coordinates. In a two-point support we may assume x1<L<x2 and mean x=L (if both x equal L or an endpoint has zero weight, the one-point obstruction applies). Its chord at L must have height >=L, so y1>=L>y2, and then xy<=x+y gives x1<=U. The two-profile inequality at this fixed b and the exact scalar certificate give a strict contradiction.

Hence every fixed b has wrong-roof mean y<L. The number of wrong-roof triples is the same at each b, so the global mean y<L. On the other hand the sum of unnormalized successful B guesses over all a,b,r and z is m q^3, since for each a,z,r there are exactly m b guesses. Counting the q^2(q-m) wrong-roof triples gives global mean y>=c-q/(q-m)=L. Contradiction. This proves the claimed strict finite ordinary bound.

For proper winning strategies, add each observed neighbour colour to the guess list to handle all improper assignments. A proper strategy with m guesses becomes an ordinary one with at most m+3 guesses, because maximum degree is 3. The second strict bound follows. The common fractional limit is established by ordinary cloning and palette restriction and the proper-to-ordinary squeeze; see [A109](house-multiguess-agent109.md). The lower bound 2+sqrt(3) is inherited from the chordal spanning graph (remove edge cd) using the chordal independence-polynomial theorem of Blažej–Dvořák–Opler, *Bears with Hats and Independence Polynomials*, arXiv:2103.07401, DMTCS 25:2 (2023), doi:10.46298/dmtcs.10802.

## Scope and next obligation

The improvement is the two-rectangle mass constraint at the same fixed visible colour, together with a sharp one-profile convex-hull separation, rather than a global good/bad orientation budget. This is an upper bound only. Numerical relaxation indicates two extremal chords near x1=1 or c/(c-1), x2=c; no exact optimality claim. A two-sided simultaneous profile or constructive lower-bound analysis is needed to determine the true fractional value. No claim is made that this particular fractional question is an independently posed original in Adriaensen et al.; it is a companion to their Table 1 House problem. Independent review and scoped priority review remain pending.
