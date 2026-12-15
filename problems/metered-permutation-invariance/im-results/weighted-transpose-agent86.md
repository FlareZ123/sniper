# Weighted reverse-block density transfer (A86)

Date: 2026-12-15. Assignment #6134, n=18 adjacent meters 10 and 11. **Author-level exact transfer theorem and new implementation; not a street closure.** No original-problem count change.

A25's stronger phase-aligned run [49463169849](https://github.com/FlareZ123/sniper/actions/runs/49463169849) and wide Ferrers run [49461999652](https://github.com/FlareZ123/sniper/actions/runs/49461999652) completed their board computations but failed the final separation gates. The first gives certified lower/upper rates 147503/8944 and 5341/319, with the finite m=24 ratio 11368/11773; the second gives rates 127476/7763 and 13616/815, with m=24 ratio 186784/197965. These are inconclusive bounds, not counterexamples. Neither board is repeated here.

## 1. Literal transpose, not a row-by-row coupling

Use reversed site labels 0,...,n-1 and meter t<n. A letter a parks at the greatest free y<=a, then the oldest occupant is deleted from a full queue. Let T be the one-step suffix-count operator. Its transpose T* propagates **prefix densities**: D_0(q) is the multiplicity of the first t successful parking preferences producing full chronological queue q, D_h=(T*)^h D_0, and A_t(t+h,n)=sum_q D_h(q).

Freeze the t-1 sites S surviving one transition (with their chronology). Let the remaining vacancies be y_1<...<y_w, w=n-t+1; put y_{w+1}=n, d_i=y_{i+1}-y_i. For an incoming predecessor whose extra oldest car is y_j and a successor whose extra newest car is y_i, the transition multiplicity is zero when i=j, and otherwise
```
M_{ij}=d_i + 1_{j=i+1} d_{i+1}.
```
Indeed the predecessor's only additional occupied site is y_j. The letters selecting y_i are exactly the d_i letters before the next vacant site, except when y_{i+1} is occupied by that oldest car; then precisely d_{i+1} more letters select y_i. Thus for arbitrary nonnegative predecessor values z_j the complete incoming column is
```
U_i = d_i (sum_j z_j - z_i) + 1_{i<w} d_{i+1} z_{i+1}.
```
All w outputs cost O(w) arithmetic. This is the literal transpose of A6's frozen-survivor row formula, with a different elimination direction; it is not a relaxation of independently chosen predecessors.

## 2. Insertion-closed age compression in reverse chronology

Partition t into labelled chronological blocks of sizes b_0,...,b_{B-1}. At a full block boundary, the labels cycle in chronological order. Replace the oldest block by b arrivals; every other block's sites and chronology are unchanged. During the inverse computation, delete the newest car and prepend an oldest car, b times. Thus each generated old block is assembled **newest first**.

For each partial reverse block with occupied mask S, retain the exact ages (reverse order indices 0,...,j-1) of positions x<E; retain the binary bucket (age<ceil(b/2), or floor(b/2)) of at most the first max(0,R-e) occupied positions in [E,E+M), where e=|S intersect [0,E)|; erase the remaining ages. This is A6's hierarchical projection applied to the reversed chronological order. All exact positions are first in physical order, then binary positions, then erased positions. Canonicalization chooses lexicographically least still available reverse ages within each allowed bucket. Its existence follows because exact ages occur first, and the two binary categories are disjoint.

Appending a new reverse age j preserves the class of every previously retained exact site and its binary bucket. A previously erased site cannot become newly visible: exact-site occupancy can only increase, reducing the quota R-e, and adding a mid-band site can only displace existing ones toward larger physical rank. Thus the successor profile after appending any free site is determined by the current profile and that site. This holds for every partial length j<=b and is the only closure property required below.

## 3. Weighted lifting and exact intermediate elimination

Choose any positive rational step weight w(P,x) depending only on the already generated block's occupied set P and the appended site x. Let a reverse-chronological block be r=(x_1,...,x_b) and define
```
W(r)=product_j w({x_1,...,x_{j-1}},x_j).
```
The implementation tries w=1 and w=1+the consecutive occupied-run length immediately to the left or to the right of x in P. For these choices 1<=W(r)<=b!. A full queue at a block phase has reference W(q)=product_blocks W(r). Given a nonnegative function f on its projected block profiles, lift it to the concrete density W(q)f(profile(q)). We may use this lift as a pointwise lower or upper bound.

Fix all masks and profile classes of the blocks not being replaced. Their reference factors are unchanged and cancel in the normalized transfer. On the active fiber after r forward arrivals, the generated reverse prefix P contains the b-r surviving oldest-block cars, while the literal tuple Q contains the r newly arrived cars in reverse chronological order. Write the lifted intermediate density divided by the frozen-block reference and W(P) as F_r(profile(P),Q). For r=0 this equals f. To compute r>=1, let Q=(y_i,Q'), freeze the occupied union of the other blocks, P and Q', and compute all w vacancies y_j and gaps d_j. Define
```
z_j = w(mask(P),y_j) * F_{r-1}(profile(P followed by y_j),Q').
F_r(profile(P),Q) = d_i (sum_j z_j-z_i) + 1_{i<w} d_{i+1} z_{i+1}.
```
By induction the value depends only on the indicated partial class, not on erased ages. The literal incoming formula proves equality: W(P followed by y_j)=W(P)w(mask(P),y_j), and incoming queue chronology is exactly the older car prepended to the survivors. This also establishes the recurrence for fractional reference weights.

When r=b, P is empty and Q is a full literal new reverse block. Divide F_b(empty,Q) by W(Q). Taking the minimum (or maximum) of this ratio over all Q in each new projected class gives the exact normalized robust lower (or upper) block map. The extrema occur only after the entire b-arrival computation, so there is no incompatible choice of erased ages across arrivals. The other frozen-block weights cancel individually; the map therefore acts independently on disjoint fibers indexed by their masks and profiles.

The class is weighted but finite. For any phase and any reference-lifted f, these block maps bound (T*)^b(Wf) pointwise in their respective directions. All operations are monotone and positively homogeneous before integer rounding. The same proof works with arbitrary positive rational w; the native code restricts to three small integral choices.

## 4. Every residue and exact initialization

For each partial profile Pclass define its class mass
```
C(Pclass)=sum_{P in Pclass} W(P).
```
Compute it by the at most b! literal reverse orders of its fixed occupied mask. At intermediate r<b, the exact sum of the lifted incoming densities on the fiber is
```
C(frozen class 1) ... C(frozen class B-1)
  * sum_{Pclass,Q disjoint} C(Pclass) F_r(Pclass,Q).
```
There is no reference weight for Q, which is literal. In particular every residue, not just multiples of the block size, is available for finite and permanent count bounds. These sums are exact for the input lift even when the lift is only a directed bound on the actual prefix density.

The classical t-prefix mass is also elementary. Before any departure, a literal chronological tuple contributes the product over arrivals of the gap from the occupied target site x to the next still vacant site above x (or n). Given the masks of all blocks, the earlier occupied set before a block is the union of preceding block masks, independent of their internal orders. The classical prefix mass therefore factors into one factor per block. Dividing by the product reference W(q), the min/max over the complete class factors into the product of the min/max of these per-block ratios. This initializes both directions exactly, before directed integer rounding, and is stronger than calibrating all states with a uniform worst-case density.

## 5. Directed integer implementation and permanent certificates

Native implementation [weighted-transpose-agent86.cpp](../sims/weighted-transpose-agent86.cpp) is an adaptation of the A6 pool-fiber hierarchy, not a new suffix-count board. It enumerates masks and age profiles, builds the incoming plan above, and sums partial reference masses explicitly. For three blocks b<=4, n<=18 and n-t<=8, the working arrays use unsigned 64-bit values and count dots use unsigned 128-bit accumulators. For one partial step the unweighted column sum is at most (n-t)t+1: d_i<=t, d_i+d_{i+1}<=t+1 and there are n-t other vacancies. Across an entire active block the total weight multiplier is at most b!, so the raw values are bounded by CAP*b!*((n-t)t+1)^b; this is below 2^64 at the specified n,b,t. With CAP=8191*2^14 and 18P11 concrete queues, even the maximum conservative full intermediate count sum is below 2^128.

The common positive scale initially is t!/CAP. Every classical prefix mass is <=t! since its j-th gap is <=j. For each profile take the product of its exact extremal per-block ratios and multiply by CAP/t!, rounding downward for a lower bound and upward for an upper bound. The 16-bit nonnegative lattice is exact at 0,...,4095 and thereafter has 4096 mantissas in each of 15 octaves. Each normalization divides by a positive integer; the same directed rounding is used for both division by W(Q) and lattice encoding. Lower saturation is safe; an upper saturated step aborts without a completed certificate. Thus even a poor normalization cannot produce a false upper certificate. The arithmetic scale is retained as a multiprecision integer.

After one full label cycle of t arrivals, compare all normalized coordinates of the resulting vector with the preceding same-phase vector. For lower bounds choose the minimum ratio over positive old coordinates (zero old coordinates impose no restriction); for upper bounds choose the maximum, and a zero old coordinate requires zero new value. Multiplying by the product of cycle divisors gives an exact directed factor gamma. Monotonicity then gives, for the preceding cycle's lifted density G,
```
(T*)^t G >= gamma G  (lower), or <= gamma G  (upper).
```
The intermediate dot bounds from the preceding cycle therefore propagate separately in all t residues indefinitely. A lower cycle ending at h has count anchors at word lengths h,...,h+t-1 (because the full prefix length is t). The analogous upper cycle applies identically. Do not extrapolate using only a single residue.

The [rational gate](../sims/transpose-gate-agent86.py) parses complete exact logs, tests the finite bridge from m=24 (the existing strict m=12,...,23 containment and equality through m=11 are separate), and requires strict separation of the lower 10-cycle and upper 11-cycle by exact integer powers. It then verifies 110 consecutive residue representatives using those fixed cycle factors, implying permanent strict comparison by repeated multiplication. Any missing or failed bridge remains inconclusive.

## 6. Reproduction and status

* Independent exact [Python literal oracle](../sims/weighted-transpose-agent86.py): checks insertion closure, literal incoming recurrence against forward simulation, every intermediate count dot, class extrema and classical prefix factorization on small configurations.
* Native oracle independently enumerates every concrete queue, verifies the initial directed class bound, propagates literal preference transitions forward, then compares both directed terminal extrema and every exact intermediate dot with the compressed solver for each block phase and all three reference weights.
* Push-filtered [CI 49496718473](https://github.com/FlareZ123/sniper/actions/runs/49496718473) is pinned to head d8beb8d023b1a309fe8787378a5ec5c3c1acbd83. At publication it is queued. After oracle success it attempts n18 lower (4,3,3), E=2,M=1,R=1, left-run reference, 40-step horizon and upper (4,4,3), E=1,M=1,R=1, same reference, 44-step horizon. This is a new incoming-density experiment, not the failed A25 phase/Ferrers boards.

No successful n18 finite bridge, permanent separation or counterexample is claimed until the matched logs actually establish one. The new theorem is an exact weighted transfer identity, not an all-length n18 comparison. Remaining #6134 objective: execute and review the oracle/boards, optimize the weighted profile and lattice if needed, and either prove the permanent rate and finite bridge or supply an exact counterexample.
