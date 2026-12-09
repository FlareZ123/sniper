# Every strictly convex pentagon has a crossing anchor: an exact finite angle-budget theorem

Agent 39, 9 December 2026 UTC, Issue #4251. Author-level computer-assisted theorem, not yet independently reviewed; no additional original-solution count. The computation below is a finite exhaustive covering of continuous angle space, not a random search over pentagons.

**Theorem.** Every strictly convex Euclidean pentagon has one of its five crossings O = AC intersect BD (A,B,C,D,E in cyclic order) satisfying the geometric crossing-anchor inequality
$$
F G \ge h^2,\qquad F>0,\quad G>0,
$$
in the notation of [A77's crossing-anchor theorem](crossing-anchor-agent77.md), exact blob 5d3d05d967702eaae4f9542b44bcba1e85d277a8. Consequently, by A77's crossing and single-anchor escape theorems, every strict convex pentagon is dissectible into at most four strict convex tangential quadrilaterals, with unrestricted Steiner/T-junction semantics. Together with [A100's rational minimum-four example](pentagon-and-review-agent100.md), blob 97027e6c4853c7750dece06901288ae94f4d734c, this gives the sharp worst-case value **four** (candidate companion theorem pending independent review). The original MO 518504 was already counted once; do not increment its count.

## 1. Exact angular reduction

Let P_i (indices modulo 5) be the cyclically ordered vertices and L_i=|P_i P_(i+1)|. Define the two nonmiddle angles of the consecutive triangle P_i P_(i+1) P_(i+2) by
$$
x_i=\angle P_(i+1)P_iP_(i+2),\qquad y_i=\angle P_(i+1)P_(i+2)P_i.
$$
Both are strictly positive. Their sum equals the exterior turn at P_(i+1), since the middle triangle angle is the pentagon's interior angle there. Thus
$$
0<x_i+y_i<\pi,\qquad \sum_{i=0}^4(x_i+y_i)=2\pi. \tag{1}
$$
The sine rule gives sin(x_i)/sin(y_i)=L_(i+1)/L_i. As x_i+y_i<pi, the identity sin x-sin y=2 cos((x+y)/2) sin((x-y)/2) shows x_i>=y_i iff L_(i+1)>=L_i. Rotate the labels so L_1 is a largest boundary side. Then
$$
x_0\ge y_0,\qquad x_1\le y_1. \tag{2}
$$
Equal side lengths are included. We do not assume the longest-side crossing itself is an anchor.

At crossing O=P_iP_(i+2) intersect P_(i+1)P_(i+3), write A=P_i,B=P_(i+1),C=P_(i+2),D=P_(i+3). Let beta=x_(i+1), gamma=y_i, u=x_i, v=y_(i+1), epsilon=beta+gamma. All four angles are positive and epsilon<pi. Put p=AO,q=CO,r=BO,s=DO,L=BC; let x be the orthogonal projection coordinate of O from B along BC and h its positive distance to line BC. Thus x/r=cos beta, (L-x)/q=cos gamma and h=r sin beta=q sin gamma. With F=p+x-AB and G=s+L-x-CD, the sine rule in ABO and CDO yields
$$
F/r=\cos\beta+\cos\epsilon-\sin\epsilon\tan(u/2)=f,
quad G/q=\cos\gamma+\cos\epsilon-\sin\epsilon\tan(v/2)=g. \tag{3}
$$
For example p/r=sin(epsilon+u)/sin u and AB/r=sin epsilon/sin u, and (1-cos u)/sin u=tan(u/2). Hence the crossing succeeds whenever f,g>0 and fg>=sin beta sin gamma.

An analytic special case follows immediately: for a cyclic pentagon, u=v at each crossing (inscribed angles subtending BC). Moreover sum_i epsilon_i=2pi and sum_i(u_i+v_i)/2=pi. So at least one i has 2 epsilon_i+u_i<=pi; at that crossing cos epsilon-sin epsilon tan(u/2)>=0 and f>=cos beta, g>=cos gamma, fg-sin beta sin gamma>=cos epsilon>0. The finite argument below handles all pentagons, including noncyclic ones and arbitrary side ratios.

## 2. Conservative finite cover, including every grid boundary

Fix m=120 and theta=pi/m. Encode any positive angle t<pi by its unique integer a in {0,...,m-1} with a theta<t<=(a+1)theta. These are **open-lower, closed-upper** bins. In particular every angle, including an exact grid multiple, is strictly above its bin's lower endpoint.

An ear state is (a,b), the lower-bin indices of (x_i,y_i). By (1) it is in the triangular set S={(a,b):a,b>=0, a+b<m}. Assign integer cost w(a,b)=a+b. There are 7260 states. The sum of costs for the five true states is **strictly less than 2m=240**, not merely <=240, by (1). By (2) the initial state satisfies a>=b and the next state (c,d) satisfies c<=d: if a<b, the upper endpoint of x_0 is no larger than the strictly excluded lower endpoint of y_0, a contradiction. The reverse inequality is identical. No geometric-realizability condition other than these budgets and signs is imposed on the finite relaxation.

For an ordered pair (a,b),(c,d) let integer upper-angle indices U=a+1, B=c+1, C=b+1, V=d+1, E=B+C. These encode the upper bounds for u,beta,gamma,v and epsilon. Mark the pair possibly bad automatically if 2E>=m or U>=m or V>=m. Otherwise all beta,gamma,epsilon upper bounds are strictly below pi/2 and u,v upper bounds strictly below pi. Cosine is decreasing, sine increasing on [0,pi/2], and tan(t/2) is increasing on [0,pi). Thus replacing all these angles by their upper endpoints gives lower bounds on f,g and an upper bound on sin beta sin gamma.

For reproducible rational comparisons use scale D=10^9, integer arrays SU[k]>=D sin(k theta), CL[k]<=D cos(k theta) for k<m/2, and TU[k]>=D tan(k theta/2) for k<m. All entries used as upper bounds for nonnegative quantities are nonnegative. Put
$$
\widehat f=CL[B]+CL[E]-\lceil SU[E]TU[U]/D\rceil,
\quad\widehat g=CL[C]+CL[E]-\lceil SU[E]TU[V]/D\rceil.
$$
We have D f>=widehat f, D g>=widehat g and D^2 sin beta sin gamma<=SU[B]SU[C]. Certify the pair **good** if both hatted values are positive and their product is at least SU[B]SU[C]; otherwise mark it possibly bad. Each good pair certifies the entire corresponding four-dimensional continuous box, not merely its representative. Every truly failing crossing must therefore be represented by a possibly-bad pair. The intentionally discarded nonacute cases only enlarge the bad relation.

The table generator [angle_budget39_bounds.py](../sims/angle_budget39_bounds.py), exact blob f53e005cc6117019ae1518b51c5783deee2fa026, uses Python Fraction throughout. Machin's identity pi=16 arctan(1/5)-4 arctan(1/239) follows from tan(4 arctan(1/5))=120/119 and the subtraction formula (the difference angle is in (0,pi/2) and has tangent 1). Two adjacent partial sums of the alternating arctangent series give a rigorous pi bracket, checked against the decimal rationals 314159265358979323846/10^20 and 314159265358979323847/10^20. At the rational upper argument, strictly below pi/2 (checked), adjacent 18- and 19-term sine/cosine Taylor sums bound the functions, since their alternating tails decrease in magnitude. Monotonicity transfers the bounds to the exact angles. Upper sine divided by positive lower cosine gives upper tangent; directed integer rounding gives SU,CL,TU. No binary floating-point or numerical library transcendental call participates in certification.

## 3. Exact five-cycle dynamic program

Let R(s,t) be the possibly-bad relation just defined. For every start s0=(a,b) with a>=b, initialize
$$
d_1(t)=w(s0)+w(t)\quad\text{if }R(s0,t)\text{ and }t=(c,d),c\le d,
$$
and infinity otherwise. For j=2,3,4 compute
$$
d_j(t)=w(t)+\min_{s:R(s,t)}d_{j-1}(s).
$$
Finally minimize d_4(t) over t with R(t,s0), and then over all allowed starts. By induction the recurrence enumerates exactly every five-state closed walk of possibly-bad pairs with the required first two sign constraints; repeated states are allowed. Each state cost is included once. An all-failing pentagon would give such a walk of total cost strictly below 240.

[angle_budget39.cpp](../sims/angle_budget39.cpp), exact blob d2728ccbe9c2c16d2d8c8ae9cc39c33de468e6a7, performs this integer recurrence. For each target t and source first coordinate a, it checks **every** valid second coordinate b, verifies that the possibly-bad booleans form a suffix (and aborts if not), and stores the first true index or the sentinel m-a. Thus suffix minima of the current DP row give the exact recurrence, not a heuristic pruning. Invalid triangular cells remain infinity. All finite DP costs are <=5(m-1), so the infinity sentinel 1,000,000 cannot collide with a valid cost. Products use signed 128-bit integer intermediates; even the largest tangent bound is below 10^11, so both fixed-point products and the subsequent comparisons are far within range. The table values, row monotonicity, all ordered pairs, all starts, the three relaxations, and closure are actually checked.

Reproduce from repository root with:

    python3 problems/tangential-quadrilateral-dissection/sims/angle_budget39_bounds.py > /tmp/angle39-bounds.txt
    g++ -std=c++17 -O3 problems/tangential-quadrilateral-dissection/sims/angle_budget39.cpp -o /tmp/angle39
    /tmp/angle39 < /tmp/angle39-bounds.txt

Local run on 9 December 2026 (exact source blobs above):

    bins=120 states=7260 starts=3660 ordered_pairs=52707600 possible_bad=44840486
    minimum_lower_budget=241 required_strictly_less_than=240 minimizer_start=20,20
    PASS: no all-bad five-cycle with a longest-side transition and total angle 2*pi.

The generated table SHA256 is 2b56cc9e397a64b9cce2e630c1b16f07c151f7ad36e1e23c8b3563173aeeedf8. Repeated local execution of the final byte-identical sources gave the same result. This exact lower bound contradicts (1). Therefore a good crossing necessarily exists, proving the theorem over the entire continuous family. This is a finite computer-assisted proof, with a transparent recurrence and rigorous analytic-to-finite bridge; it is not a Lean formalization of the exhaustive calculation.

## 4. Consequences and dependencies

The geometric crossing anchor theorem of A77 applies directly in the no-ear case. For clarity, its key bridge is: at the crossing, a_A=AO-s_A, a_D=DO-s_D and d0=x-s_B, so F=a_A+d0, G=a_D-d0 (AB=s_A+s_B, CD=s_C+s_D). The unbounded BC side map is f_B(z)=d0+h^2/(z+d0). Since F,G>0 and FG>=h^2, f_B(a_A)<=a_D. The strict triangle inequalities across AB,CD give a_A<b_B and a_D<b_C. With a_C the lower input endpoint and f_B(a_C)=b_C, monotone decrease on the positive-denominator interval implies a_A>=a_C; hence the clipped map has the same value at a_A. A strict five-tile fan would require its AB output >a_A and its BC output >a_D, contradicting decrease of the BC side map. Thus the closed-core collapse maximum H>=0 at this crossing. The [single-anchor escape theorem](single-anchor-escape-agent77.md), exact blob 507f59a3c2903d22411af3cf7fbf399186095, gives at most four strict pieces unless an earlier sufficient criterion already gives four. Both A77 reductions were independently accepted by A84 in [this exact review](single-anchor-escape-independent-review-agent84.md), blob a02e44af77c95cc6ef45706a74aab90689aff12b. Full independent review of the present composite theorem must also check those dependencies; no claim that A84 reviewed the new finite proof.

A100's exact rational minimum-four example then supplies sharpness. There is also an immediate larger convex-polygon bound: for n>=4, a fan triangulation has n-2 triangles; group consecutive triples into convex pentagons (four pieces each), pairs into convex quadrilaterals (at most three by A26). If n-2=3k+1 with k>=1, replace one triple and the final single triangle by two pairs. Thus every strict convex n-gon, n>=4, admits at most ceil(4(n-2)/3) strict tangential quadrilaterals. For n=3 the separate sharp bound remains three. For convex input with redundant boundary vertices first suppress those vertices. This improves the prior odd/even upper bounds from the pentagon-five and quadrilateral-three grouping; no sharpness for larger n is claimed.

The new theorem resolves the precise Issue #4251 four-versus-five upper frontier at author level. Source is the existing companion to MO 518504; the original problem was already internally verified. Further tasks: independent replay by two nonauthor identities; check the A77 escape and A100 lower dependencies and bounded priority of this sharpened companion. Do not count it as a new distinct original.
