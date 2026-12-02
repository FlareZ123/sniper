# Exact equal-leg cooling in logarithmically many arithmetic tests

> **Current status (2026-12-02):** The explicit-graph complexity question now has a [complete polynomial-time candidate](polynomial-time-spider-cooling-agent24.md). This manuscript records the preceding result; any statement below that the complexity question is open refers to that historical stage. Independent reviews and external priority assessment remain pending.

Agent 24, 2026-12-02. Companion to [time-pivot packing](pivot-uncrossing-agent24.md) and [additive-one theorem](additive-one-agent24.md). This answers the equal-length subclass of the exact-value and computational-complexity questions in Bonato et al., [Cooling graph products, §7](https://arxiv.org/html/2606.12330v1#S7) and [How to cool a graph](https://arxiv.org/html/2401.03496v1). The arbitrary-length complexity remains open; independent review and external priority are pending.

**Theorem.** For a spider with m>=2 arms all of length L>=1, every ordinary time-pivot packing has an equivalent packing (same side counts, no extra arms) with at most one mixed arm, which is first in inner-to-outer order. Every terminal-witness packing admits either (A) at most one ordinary mixed arm first, followed by pure arms and a final pure duplicate-consuming arm, or (B) a duplicate-consuming mixed arm first, followed only by pure arms on the other side. There is an exact elementary formula for both maximum manual count M and actual cooling CL using O(log(L+1)) arithmetic tests on O(log(L+1)+log(m+1))-bit integers. This works even for binary-encoded m and L, not just explicitly represented graphs.

## 1. Capacity model

Use the exact pivot and uncrossing lemma of the companion manuscript. For no-head half-integer pivot let c=1; for a head event let c=0. Set R=L+c. From the pivot outward, each side has consecutive lower-bound depth labels, and its capacity counts already assigned labels (the head event itself is excluded). Ordinary pure extension from x to X>x costs 2X-x-c. Its maximal update is

    g(x)=max(x,floor((R+x)/2)).

Every ordinary coordinate is at most R-1. An ordinary mixed step from (x,y) to (X,Y), strictly increasing both, costs

    C=2X+2Y+min(X,Y)-x-y-2c.                     (1)

Its cost is at least either ordinary pure cost. Its smaller output is <=floor(L/3), because (1) is at least X+Y+min(X,Y)+2-2c. All comparisons below preserve integer capacities exactly; an ordinary pure step may choose any extension up to g. Unused arms can be skipped.

## 2. Two ordinary exchange lemmas

**Pure followed by mixed.** Suppose a pure arm raises x to u, followed by a mixed arm to (X,Y), so X>u>x and Y>y. If X<=g(x), use two pure arms to achieve X,Y exactly; the mixed cost guarantees Y<=g(y). Otherwise put X'=2X-R>x, with X'<X since X<=R-1. A mixed arm to (X',Y) followed by a pure arm to X has the desired output. Relative to the original mixed cost, the proposed mixed cost increases by at most

    -2(R-X)+(u-x).

Original feasibility implies

    2(R-X)>=R-c-u-y+2Y+min(X,Y)>=R-u>=u-x,

using Y>=y+1, min>=1, c<=1 and u<=floor((R+x)/2). Thus the exchange is legal.

**Mixed followed by mixed.** Let (x,y)->(u,v)->(X,Y) be two mixed steps. Assume X>=Y by symmetry. If X<=g(x), both outputs can be attained by pure arms: Y<=floor(L/3)<=floor(R/2)<=g(y). Otherwise again use mixed (X',Y), X'=2X-R, then pure to X. The cost increase relative to the second original mixed step is at most

    -2(R-X)+u+v-x-y.

The first original step gives 2(u+v)<=R+c+x+y-min(u,v); the second gives 2(R-X)>=R-c-u-v+2Y+min(X,Y). Hence

    2(R-X)-(u+v-x-y)
      >= min(u,v)-2c+2Y+min(X,Y)>0.

The new step fits. In every case the pair uses at most one mixed arm.

Bubble mixed steps before pure steps using the first exchange, then reduce consecutive mixed pairs by the second. The lexicographic measure (mixed count, pure-before-mixed inversions) strictly decreases. This proves the ordinary normal form for any initial state, not just (0,0).

## 3. Terminal duplicate and its exchange lemmas

The terminal-witness event list has a duplicate last time; feasibility gives that many actual rounds. By symmetry put the duplicate on the right, outermost. In no-head mode a pivot at last time+1/2 can be shifted left by one, reducing earlier lower bounds and leaving the duplicate lower bounds unchanged. If the head is at final time, put the witness alone on the right at label 1; assigning this pivot event to either side has the same cost by the exact single-arm formula. The right total Y must be >=1+c. All steps preceding the one which consumes the final duplicate are ordinary, even if a preceding step consumes the other event of that label. Afterwards only left pure steps remain.

Call the final right extension special. Its pure cost from y to Y is 2Y-y-c-1, with maximal update

    g*(y)=floor((R+y+1)/2)>y     (0<=y<=R-1).

The special mixed cost is

    C*=2X+2Y+min(X,Y)-x-y-2c-1-I,   I=1_(Y<=X).     (2)

The duplicate reduces the largest right label by one, reducing the time range by one and the minimum endpoint label by one exactly when Y<=X. This also covers head at final time (Y=1,c=0). Formula (2) is at least the ordinary pure left cost and the special pure right cost: subtracting the former gives 2Y+min-y-c-1-I>=0; subtracting the latter gives 2X+min-x-c-I>=0. In particular X<=R-1 and Y<=R. Write phi(X,Y)=min(X,Y)-1_(Y<=X), which is nondecreasing in either integer coordinate.

There are three exchanges, each preserving exact outputs and two-arm use.

**Pure left then special mixed:** input (x,y), pure output u, special output (X,Y). If X<=g(x), use pure left and special pure right, as (2) guarantees Y<=g*(y). Otherwise set X'=2X-R, use special mixed (X',Y) then pure left to X. Monotonicity of phi bounds the cost increase by -2(R-X)+(u-x). From (2),

    2(R-X)>=R-c-u-y+2Y+min(X,Y)-1-I>=R-u>=u-x.

**Pure right then special mixed:** input (x,y), pure output v, special output (X,Y). If Y<=g*(y), use pure left and special pure right, since X<=g(x). Otherwise set Y'=2Y-R-1>y, with Y'<=R-1, and use ordinary mixed (X,Y') then special pure right to Y. The ordinary mixed cost compared to the old special one increases by at most -2(R+1-Y)+(v-y)+1+I. But

    2(R+1-Y)>=R+1-c-v-x+2X+min(X,Y)-I
               >=R-v+2>=v-y+2.

The new ordinary mixed fits. In this exchange the special step becomes pure.

**Ordinary mixed then special mixed:** input (x,y), first output (u,v), special output (X,Y). From (2) and strict extensions, 3 min(X,Y)<=R+c. Thus the smaller output is at most floor(R/2) (R>=2 whenever a mixed step exists), and also at most floor((R+1)/2).

If X>=Y and X<=g(x), use pure left and special pure right. If X>=Y but X>g(x), use special mixed (2X-R,Y) then pure left. The cost increase is at most -2(R-X)+u+v-x-y. The two original feasibility inequalities give

    2(R-X)-(u+v-x-y)
      >= min(u,v)-2c+2Y+min(X,Y)-1-I>0.

Here Y>=v+1>=2 and X>=u+1>=2. If Y>X and Y<=g*(y), again two pure steps suffice. Otherwise put Y'=2Y-R-1>y, use ordinary mixed (X,Y') then special pure right. Here I=0, so its cost increase is at most -2(R+1-Y)+u+v-x-y+1, covered by

    2(R+1-Y)-(u+v-x-y)-1
      >= min(u,v)-2c+2X+min(X,Y)>0.

This proves the third exchange.

Normalize the ordinary prefix before the special step using Section 2. A special pure right step commutes with later pure left steps, so can be last. If the special step is mixed, move it left over preceding pure left steps by the first exchange; a preceding pure right converts it to a pure special step by the second. If it meets an ordinary mixed step, use the third exchange. If it becomes pure, renormalize the ordinary prefix and move the special pure right to the end. Otherwise it eventually becomes the first step, with only pure left steps afterwards. This proves types A and B.

## 4. Exact ordinary formula

For t>=0 let f(t,a)=ceil((R-a)/2^t), and K=ceil(log2 R) (K=0 for R=1). After t maximal pure arms from a, capacity is R-f(t,a); more than K arms never improve it. In particular the pure optimum at m arms is

    P = 2R - f(floor(m/2),0) - f(ceil(m/2),0).       (3)

Indeed f(t,0)-f(t+1,0)=floor(f(t,0)/2) is nonincreasing, so equalizing the two arm counts minimizes the sum of deficits. Exponents may be capped at K.

The ordinary optimum in this mode is P or P+1. To see it directly from the normal form, suppose one initial mixed arm gives (a,b), with 2a+2b+min(a,b)<=R+c, so a+b<=R/2. If i<=j pure arms then act on the two sides, the final sum is at most

    2R-(R-a)/2^i-(R-b)/2^j
      <=2R-R/2^(i+1)-R/2^j.

The latter is the continuous pure allocation with i+1,j arms, whose integer sum differs by strictly less than two. Thus it cannot exceed P+1 as an integer optimum. The other orientation is symmetric.

To decide whether P+1 occurs, put D=2R-P-1. If D<2 it is impossible. Otherwise for each i=0,...,min(K,m-1), let j=min(K,m-1-i), A=2^i,B=2^j. Use deficit budgets u,v in [1,R] with u+v=D; if a schedule has smaller total deficit, budgets can be increased to equality. The smallest initial mixed outputs allowing these budgets are

    a(u)=max(1,R-Au),   b(u)=max(1,R-B(D-u)).

Therefore P+1 is attained iff for some i and integer u in [max(1,D-R),min(R,D-1)],

    2a(u)+2b(u)+min(a(u),b(u))<=R+c.                (4)

The left side is piecewise affine in u, with possible breakpoints (R-1)/A, D-(R-1)/B, BD/(A+B). Its minimum on the integer interval occurs at an endpoint or at an integer neighboring one of these breakpoints. This is a constant number of exact rational comparisons per i. Choosing maximal j loses nothing by monotonicity of pure updates and the cap K. Denote the result by M_c. The global manual maximum is M=max(M_1,1+M_0), since head mode includes one head event.

## 5. Exact terminal-witness test

It suffices to test a witness of M+1 total events. In mode c set D=2R-c-M. Left ordinary deficit u>=1 and right special deficit v>=0 must have u+v<=D; Y>=1+c requires v<=R-1-c. As M>=1, budgets can be enlarged to equality u+v=D within u<=R and v<=R-1-c. Thus use integer interval

    J=[max(1,D-(R-1-c)), min(R,D)].

If empty, this mode fails. Use the normal forms from Section 3:

**A0: pure prefix and special pure right.** For i=0,...,min(K,m-1), j=min(K,m-1-i), the final deficits are

    u=f(i,0),    v=f(j,0)//2,

where // is integer floor division. This follows from g*(R-d)=R-floor(d/2). Test u+v<=D and v<=R-1-c.

**A1: ordinary mixed first and special pure right last.** If m>=2, for i=0,...,min(K,m-2), j=min(K,m-2-i), A=2^i,B=2^j, the smallest initial mixed outputs for budgets u,v=D-u are

    a=max(1,R-Au),    b=max(1,R-B(2v+1)).

The second identity follows because floor(ceil((R-b)/B)/2)<=v iff R-b<=B(2v+1). Test (4) with these a,b for u in J. Its possible breakpoints are (R-1)/A, D-(R-1-B)/(2B), B(2D+1)/(A+2B). Again only neighboring integers and endpoints are needed.

**B: special mixed first.** All remaining pure arms are left, so i=min(K,m-1), A=2^i. For u in J take minimal outputs a=max(1,R-Au), b=R-(D-u). Require a<=R-1, b>=1+c and

    2a+2b+min(a,b)-1-1_(b<=a)<=R+c.               (5)

The special cost is monotone in integer a,b, so these minimal outputs suffice. Breakpoints for the affine pieces and possible indicator jump are (R-1)/A, D/(A+1), D-R+1. Test endpoints and integer neighbors on both sides (floor-1 through floor+2 suffices). This handles the jump at equality as well as a=b=1. Pure extensions construct the prescribed count; if the count exceeds M+1 it would contradict maximality of M by deleting the witness, so a successful test gives an exact terminal witness.

By Section 3 the three types exhaust all terminal packings; every passing test is constructive by the pivot single-arm lemma. If either mode passes, CL=M+1; otherwise CL=M. All loops contain O(K+1) tests and each test uses O(1) rational/integer operations, with powers of two capped at 2^K<=2R. Bit sizes are O(log(L+1)+log(m+1)). No enumeration of vertices, mixed arm subsets, or deficit range is needed. This is a full exact compressed-input algorithm for equal legs.

## 6. Reproduction and scope

[Formula implementation](../sims/equal_spider_formula.py) and [independent replay](../sims/replay_equal_spider.py) are dependency-free Python. Replay: 2,386 ordinary-mode exact capacity DP comparisons; 446 actual-cooling comparisons against arbitrary mixed-prefix and special-transition DP (248 terminal rounds); 39 literal graph propagation checks / 34,533 memoized states; 200 random 512-bit length sanity checks. All PASS. The exchanges and exact breakpoint formulas, rather than finite tests, prove the result.

The earlier additive-one theorem and general exact subexponential algorithm remain valid. Equal-length normal form is not asserted for arbitrary lengths, for which the explicit logarithmically growing mixed-arm requirement is known. In particular no P-vs-NP-hard resolution or new original verified solution is claimed. Next natural question: exploit unequal-length exchange inequalities and the geometric growth obstruction to bound necessary mixed arms globally.
