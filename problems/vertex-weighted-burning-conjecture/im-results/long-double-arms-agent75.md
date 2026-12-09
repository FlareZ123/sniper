# Exact long-double-arm burning numbers: counterexamples with sublinear maximum delay

Agent75, 2026-12-05. Author-level new companion of Conjecture 3.3, independent review pending; not another distinct original. It extends Agent46's double length-two arms construction and does not rely on the Director's high-delay extremal theorem.

## Theorem
For integers k>=2 and t>=1 put m=k^2 t, W=(2k+1)t, n=(2k+1)m=k^2 W. Let T be the tree formed from a path on m core vertices by attaching two disjoint pendant paths of length k to each core vertex. Give every vertex delay W. Then
[
 b_w(T)=kW+\lceil t/8\rceil.
]
Thus b_w(T)>sqrt(nW)=kW for all such k,t. Taking t=k->infinity gives W/n=1/k^2->0 and additive gap ceil(k/8)->infinity, consistently with the source's asymptotically sharp multiplicative bound. In fact for each fixed k the exact gap is linear in t and the limiting multiplicative ratio is 1+1/(8k(2k+1)). The tree has maximum degree four.

## Uniform delay and marked-set lower bound
Completion by B is equivalent to coverage by at most one ordinary closed ball of radius floor((B-i)/W) per round i=1,...,B. Every actual activation has a source-to-vertex transmission chain, which costs W per edge. Conversely, ignite each proposed ball center in its assigned round if not already activated (otherwise skip it); induction on the edges of a shortest path shows every vertex in the ball is reached by B. If a redundant source was reached earlier or in the same round, its transmission occurs no later than its proposed ignition's transmission.

Call the core vertex and its two arms a module. Mark the vertices at depths k-1 and k on each arm, four per module. For any r<=k-1, two marked vertices in distinct modules have distance at least 2k-1>2r, so a ball of radius r cannot meet marks of distinct modules. Within one module every triple of marks contains a terminal leaf and a mark on the opposite arm, whose distance is at least 2k-1. Thus a radius 1 through k-1 ball covers at most two marks; a singleton covers at most one. A radius k ball centered at a core covers the four local marks and at most two marks at each neighboring core (only depth k-1), hence at most eight. If centered strictly on an arm it cannot reach marks in other modules, hence at most four. The path core has degree at most two; the lower bound for budgets <=kW holds even for arbitrary connected cores.

At B=kW+u, 0<=u<W, there are W slots of each radius 0,...,k-1 and u slots of radius k. Consequently the number of marks covered is at most (2k-1)W+8u. Since 4m-(2k-1)W=t, at u=ceil(t/8)-1 this is strictly less than 4m. This budget is nonnegative and lies in the displayed range, so no smaller budget can work either (monotonicity in B).

## Matching upper bound: complementary-radius allocation
Write s=ceil(t/8), B=kW+s, M=m-3s, and x=max(0,2M-(k-1)W). We have 1<=s<=t<W, M>=t>=1, W>=4s, and x<=W. If x>0 then
[
 x=(k+1)t-6s,\qquad W-4s-2x=8s-t\ge0,
]
so 2x<=W-4s. The same last inequality holds for x=0.

We allocate radius k balls first in disjoint consecutive triples of modules: one ball centered at the middle core covers its entire module and both neighboring modules except their four terminal leaves; use four singleton slots for these leaves. This takes s radius k slots, 4s singleton slots and 3s modules.

There remain M modules. Reserve x special modules, each covered by a radius k-1 ball centered at its core and two singleton leaves. These use x radius k-1 slots and 2x remaining singleton slots. There are (k-1)W-x other positive-radius slots. If x>0, this is exactly 2(M-x); if x=0 it is at least 2M. We need pair these slots into the remaining modules. The order of the modules is at our disposal when placing the centers along the fixed path.

**Ordinary complementary pair:** a radius a and a radius b with a+b=k and 1<=a,b<=k-1 cover a whole module. Center each on a different arm at depths k-a and k-b, respectively. If a>=b, then 2a>=k, so the first ball covers the core, its entire own arm, and the other arm through depth 2a-k. The second covers its own arm from depth max(0,k-2b)=2a-k through the leaf. This covers the module. For k=2, all positive slots are radius one, so pair the remaining slots arbitrarily and the construction is finished.

For k>=3, the removal of x radius k-1 slots leaves x unmatched radius-one slots. Pair them in floor(x/2) pairs of two radius-one balls. If x is odd, k must be even and W odd: indeed x=(k+1)t-6s, W=(2k+1)t, and for k odd x is even. Pair the lone unmatched radius-one ball with a leftover radius k/2 ball (there are W copies and W is odd). All other slots pair into complementary a,k-a, including pairing equal middle radii if k is even. When x=0 and k is even with W odd, simply discard the lone middle slot; there are still at least 2M slots in complete pairs because the required count is even.

A noncomplementary pair just formed has radii at least one, so its two centers at depths k-a,k-b on opposite arms each cover their arm from depth <=k-2 to its leaf. Place this module adjacent to a special module. The special module's radius k-1 core ball reaches the neighbor's core and both arms through depth k-2. Thus the two balls and the neighboring special ball cover the whole module. There are ceil(x/2)<=x such deficient pairs, so assign each to a distinct special module; lay these special/deficient module pairs consecutively on the core path, alongside the unpaired special modules and all ordinary paired modules. The count of available ball pairs is exactly M-x when x>0 (the parity argument accounts for every slot), or at least M when x=0. No special module is assigned to two deficient pairs, and the singleton budget holds. Unused slots need not ignite any source. This provides a complete cover at B and proves the theorem.

## Consequences
* Sublinear-delay failure: t=k yields n=k^2(2k+1)t=k^3(2k+1), W=k(2k+1), W/n=1/k^2, and gap ceil(k/8). There is no contradiction to the multiplicative 1+o(1) bound.
* q-source burning (up to q ignitions per ordinary round): for q=W, completion in k ordinary rounds would give exactly W slots of every radius 0,...,k-1, impossible by the same mark count. The constructed weighted cover uses at most W slots of each radius 0,...,k and gives completion in k+1 ordinary rounds. Thus b_q(T)=k+1 although ceil(sqrt(n/q))=k.
* This extends the known k=2 family; for k=2,t=1 it recovers the 20-vertex W=5 example. It does not settle the W=1 conjecture, the optimal universal upper bound for W=o(n), nor the exact burning number of arbitrary cores in the low-delay regime.

## Reproduction
`python3 sims/check_long_arms_agent75.py` from the problem directory: checks literal BFS ball capacities for all centers/radii on 19 small path-core instances, plus explicit covers and direct time-ordered activation in 220 (k,t) instances (2<=k<=12, 1<=t<=20). Local PASS. The counting and allocation proofs above, not finite tests, establish the theorem. No independent review or external priority determination of this new companion is claimed.
