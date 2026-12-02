# Polynomial-time additive-one cooling approximation for every spider

> **Current status (2026-12-02):** The explicit-graph complexity question now has a [complete polynomial-time candidate](polynomial-time-spider-cooling-agent24.md). This manuscript records the preceding result; any statement below that the complexity question is open refers to that historical stage. Independent reviews and external priority assessment remain pending.

Agent 24, 2026-11-30. Companion to [the exact pivot reduction](pivot-uncrossing-agent24.md). **Theorem (candidate, independent review pending):** On an explicitly represented N-vertex spider with m positive-length arms, there is a constructive polynomial-time algorithm returning B with

    M <= B <= CL <= B+1,

where M is the maximum manual-source count and CL the actual cooling number (including the possible terminal propagation-only round). In addition it returns a legal manual schedule with P sources, where P <= M <= P+1. Both additive gaps can occur. This materially narrows the source's open exact complexity question but does not settle it.

## 1. Inner-to-outer states and a pure-arm algorithm

Use the ordinary event list 0,...,M-1. From the pivot lemma and uncrossing in the companion, there is a common inner-to-outer order of arms. Set c=1 for the half-integer no-head pivot and c=0 for a head event. On each side the lower-bound depth labels, from the pivot outward, are 1,2,... (c=1) or 2,3,... (c=0). Let x,y be the counts already covered on the two sides. An arm is pure if used only on one side, mixed if it extends both. Its exact minimum length for a pure extension x to X>x is 2X-x-c. For a mixed extension to X>x,Y>y the minimum length is

    2X+2Y+min(X,Y)-x-y-2c.

This follows immediately from the previous single-arm cost with outermost labels X+1-c,Y+1-c and counts X-x,Y-y. The maximum possible pure extension using length L is

    g_L(x) = max(x, floor((L+x+c)/2)).

A pure schedule's maximum count for fixed mode is the maximum sum of two integer capacities, starting at (0,0), assigning each arm to either side or omitting it. Add 1-c for the head event. Every such capacity pair constructs actual feasible source times: choose pivot after the left-side time count (or at the head time), then assign consecutive labels in the prescribed chunks and realize each arm by the previous single-arm construction.

Sorting lengths increasingly is optimal among pure schedules. Indeed for the continuous map f_L(t)=max(t,(L+t+c)/2), and L<=K,

    f_K(f_L(t)) >= f_L(f_K(t)).

Expanding both as maxima of four affine functions gives three identical terms, and the remaining composed affine term on the left exceeds the right by (K-L)/4. Also floor(f_L(t))=g_L(floor(t)), so the same interchange holds for g. Sorting each side separately is compatible with sorting all lengths once. Thus a DP over the two integer capacities processing sorted lengths with skip/left/right transitions yields P_c. Set P=max(P_1,1+P_0).

## 2. Continuous relaxation absorbs every mixed arm

For any multiset A of remaining lengths, define V_A(x,y) as the maximum final sum over all continuous pure assignments starting at nonnegative real x,y, with optional skips and arbitrary order. It is symmetric, coordinatewise nondecreasing, and convex: each fixed assignment is a sum of compositions of convex nondecreasing maps, and a finite maximum preserves convexity.

Consequently V_A is monotone under weak majorization in dimension two. In detail, suppose a>=b and a>=max(X,Y), a+b>=X+Y. If b>=(X+Y)/2, monotonicity and symmetry (or reducing b and then a) suffice to reduce to a pair with sum X+Y. More generally put a'=min(a,X+Y), b'=X+Y-a'; then a'>=max(X,Y), 0<=b'<=b and a'<=a. The pair (X,Y) is a convex combination of (a',b') and (b',a'), including the equal case. Thus V_A(a,b)>=V_A(X,Y).

For any feasible mixed step at integer x,y, assume X>=Y by symmetry. Its length satisfies L>=2X+3Y-x-y-2c. Assign the arm purely to the first side instead, using the continuous map. The new first capacity satisfies

    f_L(x) >= X+Y+(Y-y-c)/2 >= X+Y

because Y-y>=1 and c<=1. The resulting pair (f_L(x),y) weakly majorizes (X,Y). Hence every continuation's continuous pure value from the replacement dominates the corresponding value after the mixed step. A pure integer step is dominated by its continuous analogue. Backward induction on the number of remaining arms now proves that V_A(x,y) dominates the final sum of *any* integer schedule of pure and mixed steps, starting at integer x,y. In particular V_all(0,0) is at least the optimum ordinary event count minus the possible head event.

For a fixed continuous pure assignment, its two integer final capacities are exactly the floors of the continuous ones, by the floor identity above. Their total is strictly greater than the continuous total minus two. Taking the best assignment proves P<=M<=P+1. Example L=(3,4,4) has P=5,M=6, so exact equality cannot be guaranteed with pure ordinary schedules alone.

## 3. Recovering a terminal witness from the missing unit

Compute a second polynomial lower bound W using pure-arm schedules with a duplicate final time (one event denotes the witness). Choose c and one distinguished arm of length L. Process all other arms in increasing order with pure skip/left/right transitions as above. For each attainable capacity pair (x,y), put the distinguished arm on the right, with a special outermost label duplicated. The maximum count after adding that arm is

    z=floor((L+y+c+1)/2).

Use it only if z>y and z>=1+c; it provides a terminal-witness event list of total count x+z+1-c. Indeed the final side has z events whose ordinary labels would be 1,...,z (c=1) or 2,...,z+1 (c=0); decrease the final label by one to duplicate its predecessor. This reduces the pure cost to 2z-y-c-1. For c=0,z=1 this means the head is at final time and a leg vertex at depth 1 is its witness. For c=1, z>=2 ensures an ordinary event with the duplicated label. The actual manual count is the total event count minus one, and the witness lemma gives that many rounds plus one. Maximize over all distinguished arms and states (both orientations occur by symmetry). Set B=max(P,W), so B<=CL.

We show B>=M, which proves the theorem since CL<=M+1. Only P=M-1 needs proof. Choose the pivot mode of an optimal integer M-source schedule. In this mode a continuous pure optimal assignment gives final capacities u,v with u+v+1-c>=M. But their integer floors sum, plus 1-c, to at most P. From the strict rounding loss bound they must sum to exactly P; moreover the two fractional parts sum to at least 1. One is >=1/2; orient it as the right side, let its final integer capacity be k and choose its last strictly active continuous arm L (omit all later inactive arms on this side). The preceding continuous capacity is y+delta, with integer y and 0<=delta<1. The last active map is affine there, so

    k + fractional_part = (L+y+c+delta)/2.

A fractional part >=1/2 forces L+y+c odd, hence floor((L+y+c+1)/2)=k+1. This special arm therefore extends the right side from y to k+1, adding exactly the duplicate witness at its outer end. We have k+1>=2 for c=1: any active positive-length arm has output at least 1 in that mode. In c=0 the k=0 case is allowed as explained. All other arms of this continuous assignment, sorted on each side, yield their integer capacities via the floor identity, and can be processed globally in increasing order before the distinguished arm. Its witness schedule has exactly P+1=M events. Hence B>=M as asserted.

## 4. Complexity, reproducibility and open exact step

All integer capacities are <=max arm length+1<=N. An explicit two-dimensional state-set DP uses O(m N^2) time and O(N^2) space; repeating it for each possible distinguished final arm gives O(m^2 N^2) time. Store backpointers for a concrete pure schedule and apply the constructive leg-placement formula. In particular there is an additive-one approximation for the actual cooling number, not merely for the manual count. No exact P-vs-NP-hard resolution is claimed.

The executable [spider_additive.py](../sims/spider_additive.py) was checked against the exact pivot solver for every unordered arm-length multiset with 2..6 arms of lengths 1..6 (917 spiders). All P<=M<=P+1 and M<=B<=CL<=B+1 inequalities passed; 21 manual gaps and 17 round gaps. Pure manual gap 1 occurs on (3,4,4); (7,8,8,8,8) has P=13,M=14,CL=15, so bounding the actual number by P+1 would be false without the witness correction.

For exact computation, a stronger candidate normal form permits at most one mixed arm inserted anywhere in a globally sorted list of pure arms. It is **false**: the [371-vertex counterexample](one-mixed-counterexample-agent24.md) has unrestricted M=78 versus at most 77 using one mixed arm, even allowing arbitrary pure-arm order. The earlier finite tests below are retained as historical evidence of why the conjecture was plausible, not evidence of its truth. Moreover, [the saturation amplifier](unbounded-mixed-amplifier-agent24.md) disproves every constant mixed-arm bound for both ordinary and actual cooling, via families requiring Theta(log N) mixed arms. Exact common-order DP and this restricted model agreed for both pivot modes on 7,997 multisets (2..6 arms, lengths 1..10); the randomized run also completed its first 1,000 trials without a discrepancy (execution timed out before the requested 1,500). The other tempting restrictions are false: (2,5,5,5) has no-head optimum 8 but globally sorting *all* arms gives 7; (1,7,7,7,10,10) has optimum 16 but forcing the only possible mixed arm to be processed first gives at most 15 in the no-head mode. The former counterexample shows sorted-pure order cannot be blindly extended to mixed arms, and the latter shows the one-mixed conjecture requires arbitrary insertion position. The continuous majorization proof here avoids both false restrictions.

Original source: Bonato et al., arXiv:2606.12330v1, Section 7; earlier Susanna thesis abstract reports a multiplicative 2-approximation and a clustering conjecture, but full-text comparison and independent review remain outstanding. This result is an analytic candidate improvement to additive one for arbitrary explicit spiders.
