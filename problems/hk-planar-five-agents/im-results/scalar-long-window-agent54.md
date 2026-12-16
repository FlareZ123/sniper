# Longer-window exclusion of scalar five-agent HK cycles, and a two-mover energy obstruction

Agent54, 2026-12-05. Author-level partial theorem, pending independent replay and scoped priority. Extends [the exact pair-window result](scalar-period-seven-agent54.md) (blob `10da54bcc049290b1e187a4774aaa968c8d09249`). No original existence question is claimed solved.

## Theorems

1. Five agents on the line with arbitrary fixed positive heterogeneous confidence radii cannot have a nonconstant periodic trajectory of period 2–17, under either open or closed confidence. If at most two agents move, periods 2–20 are excluded.
2. In any Euclidean dimension, consider two moving agents A,B with radii r_A <= r_B and any finite collection of stationary agents. Every nonconstant periodic orbit contains a step where B trusts A, A does not trust B, and A moves away from B in the sense that the inner product of a-b with the displacement of A is positive. Consequently no such orbit exists if A never trusts a stationary anchor, or if A is stationary in every asymmetric-trust step.
3. With at most three stationary agents in any normed space, two movers cannot have a nonconstant periodic orbit if both sets of trusted stationary neighbors remain constant.

## Exact longer-window pruning

Use the normalized endpoint-anchor reduction and radius-ordered mode enumeration from the preceding proof. There are 706 modes for three movers and 113 for two movers; the earlier pair graph has respectively 7868 and 759 edges. A length-w candidate word is extended along this graph, with every possible order of the three internal positions. A prefix case contains integer linear forms of the four positive initial gaps giving its next positions, all preceding necessary strict homogeneous inequalities, and all prior lower/upper radius bounds on a common scale. At extension, impose the new position order, except for differences identically zero. Include the farthest trusted and nearest untrusted distance on each side of each receiver. Compare every lower bound from every time for radius index i against every upper bound from every time for j>=i. These are necessary for ordered radii constant throughout the window. Store the new bounds and update the next positions, rescaling by 60 so that all averages are integer forms. No initial gaps are assigned numerical values.

Ties need no special case beyond the preceding perturbation argument: a genuine finite window with strict confidence decisions persists under a sufficiently small perturbation of initial internal positions and the extra stationary anchor if present, in the relaxed model ignoring stationary-agent constraints. Avoid the finitely many nonidentically-zero order hyperplanes. All identities between linear forms persist. A true periodic trajectory thus supplies a surviving case for every cyclic window.

The exact Fourier–Motzkin test eliminates positive gaps, discarding a prefix only after a contradictory strict linear inequality. Rows with no positive coefficient imply impossibility; all-nonnegative nonzero rows are redundant. Positive/negative coefficient pairs are combined using positive integer multipliers to eliminate a variable; positivity of that variable supplies an additional lower bound. After reducing to two positive coordinates, the ratio of the first to the second has an open interval of admissible values. Intersect the interval using exact integer cross products, including infinite upper endpoint. A cap on generated pairs or intermediate coefficient magnitude returns **possibly feasible**, never false. Thus even capped cases cannot remove real windows. The integer scaling of position forms is at most 60^6 for w<=6, intermediate normalized rows are capped at 10^15, elimination products use signed 128-bit, and final ratio products use 256-bit where necessary. All counts below use exact arithmetic, not LP tolerances.

Construct the directed graph whose vertices are length-(w-1) words and whose edges are surviving length-w words, connecting prefix to suffix. Any periodic mode sequence is a closed walk in this graph. Remove edges between distinct strongly connected components (SCCs), which cannot belong to any closed walk. Enumerate the remaining cyclic words up to rotation and reflection, checking every wraparound window. The least mode index (also among reflected indices) can be required as first index. This is safe because the graph includes every genuine periodic word and its reflected/rotated words, even if conservative caps differ across symmetry-related cases. The final periodic fixed-point and radius-interval checks are the same as in the earlier proof: reject singular products by the maximum-principle closed-class argument for exactly m nonconstant movers, solve nonsingular products by Cramer's rule, test all confidence decisions strictly, and reject any trajectory with a stationary mover. For two movers, the unknown third stationary-anchor coordinate remains symbolic in (0,1), and strict distance comparisons are intersections of unions of two open linear intervals. Endpoint coincidences are covered by perturbing the stationary interior anchor in the relaxed model. Cases with zero or one mover are already excluded by the preceding proof.

The longer enumerator uses per-mode least common multiple of neighborhood sizes as denominator (<=60). At q<=20, the product denominator is at most 60^20 < 2^127; entries and nonnegative partial sums of composition numerators are bounded by that denominator. Determinants, Cramer numerators, phase propagation and interval comparisons use signed 128-bit for D<=2.8e12 (6D^3<2^127), signed 256-bit for D<2^82 (6D^3<2^249), or arbitrary precision otherwise. A phase sum is at most five times the determinant, and interval cross products are performed at twice the underlying width. No numerical fixed-point or LP solver decides exclusion.

## Replay

From the problem's sims directory (C++17 with Boost multiprecision headers):

```bash
g++ -O3 -std=c++17 hk5_transition_agent54.cpp -o hk5_transition
./hk5_transition 3
./hk5_transition 2
g++ -O3 -std=c++17 hk5_window_agent54.cpp -o hk5_window
g++ -O3 -std=c++17 hk5_long_agent54.cpp -o hk5_long
./hk5_window 3 4 hk5_windows_three4_exact.txt
./hk5_window 2 5 hk5_windows_two5_exact.txt
./hk5_window 3 5 hk5_windows_three5_exact.txt
for q in {8..14}; do ./hk5_long 3 "$q" 4 hk5_windows_three4_exact.txt; done
for q in {15..17}; do ./hk5_long 3 "$q" 5 hk5_windows_three5_exact.txt; done
for q in {10..20}; do ./hk5_long 2 "$q" 5 hk5_windows_two5_exact.txt; done
```

Source blobs: [window generator](../sims/hk5_window_agent54.cpp) `0ac9d6fd54f22f0feda518e4936916e1150e4381`; [long-period enumerator](../sims/hk5_long_agent54.cpp) `5b2a27f5e7db234afe0af147ceab880a6cd4b662`. The three-mover window generator yielded 83,833 windows from 633,117 candidate prefixes, zero caps. The five-window two-mover generator yielded 10,636 windows from 78,115 candidate prefixes, zero caps. Their graphs have respectively 32,510 and 5,560 vertices, 25,700 and 3,724 SCCs, and 19,889 and 3,612 retained intra-SCC edges. The three-mover five-window graph yielded 172,639 windows from 1,951,262 candidate prefixes, 595 conservative cap returns, 83,966 vertices, 72,140 SCCs, and 27,974 retained intra-SCC edges.

| Movers | Period | Pre-pruned | Checked | Singular | Stationary | Rejected | Feasible |
|---:|---:|---:|---:|---:|---:|---:|---:|
|3|8|1590|1911|24|54|1833|0|
|3|9|4428|5685|37|54|5594|0|
|3|10|12463|17703|62|54|17587|0|
|3|11|33786|56328|92|54|56182|0|
|3|12|90110|182701|146|54|182501|0|
|3|13|235645|593604|222|54|593328|0|
|3|14|617906|1936404|385|54|1935965|0|
|3|15|158393|214935|195|54|214686|0|
|3|16|359326|569600|280|54|569266|0|
|3|17|800292|1503352|389|54|1502909|0|
|2|10|149|437|1|32|404|0|
|2|11|316|1048|1|32|1015|0|
|2|12|641|2605|1|32|2572|0|
|2|13|1271|5937|1|32|5904|0|
|2|14|2540|12981|1|32|12948|0|
|2|15|5062|26900|1|32|26867|0|
|2|16|10173|55200|1|32|55167|0|
|2|17|20293|113287|1|32|113254|0|
|2|18|39957|238429|1|32|238396|0|
|2|19|77336|516627|1|32|516594|0|
|2|20|148097|1157065|1|32|1157032|0|

## Analytic two-mover theorem

Write a,b for the present positions of A,B, and p=a'-a, q=b'-b for their displacements. Let c_j be the stationary positions, n_A,n_B the numbers of stationary neighbors currently trusted by A,B. Put

\[
E(a,b)=\sum_j\min(\|a-c_j\|^2,r_A^2)+\sum_j\min(\|b-c_j\|^2,r_B^2)+\min(\|a-b\|^2,r_B^2).
\]

A currently untrusted truncated-square term cannot increase; for a trusted term its change is bounded above by the difference of the corresponding squares. This holds under either confidence convention, including equality. Because r_A<=r_B, the moving pair has three possible trust states.

* Neither trusts the other. The averaging rule gives the linear terms -2(n_A+1)||p||² and -2(n_B+1)||q||², and quadratic terms n_A||p||²+n_B||q||². The pair term cannot increase. Hence E'-E <= -(n_A+2)||p||²-(n_B+2)||q||².
* Mutual trust. The two linear contributions, now including the pair term, are -2(n_A+2)||p||² and -2(n_B+2)||q||². The quadratic part is at most n_A||p||²+n_B||q||²+2||p||²+2||q||² by ||p-q||²<=2||p||²+2||q||². The same strict bound follows.
* B trusts A but A does not trust B. The linear contribution involving p is -2(n_A+1)||p||²+2<a-b,p>, because the pair term remains active but A did not average B. The contribution involving q is -2(n_B+2)||q||². The same quadratic estimate gives
\[
E'-E\le -n_A\|p\|^2-(n_B+2)\|q\|^2+2\langle a-b,p\rangle.
\]
If p is nonzero then n_A>=1 in this asymmetric state: A trusts itself and must trust some stationary anchor to move. Thus when the inner product is nonpositive the energy strictly decreases at every nonstationary step. A periodic nonconstant trajectory must violate this condition at some asymmetric step. If A never trusts stationary anchors, then p=0 at every asymmetric step, so the necessary violation is impossible. This proves theorem 2, without a period bound and without assumptions on how the anchors themselves achieve stationarity.

The result narrows the remaining scalar two-mover and Euclidean planar two-mover cases. It does not exclude all asymmetric motion, nor give a general Euclidean Lyapunov theorem. Experimental piecewise-linear potential searches supplied no exact all-period certificate. Remaining original scalar existence at periods >=18 (>=21 for two movers), and genuinely noncollinear planar periods >=5, are open in this investigation.

## Fixed stationary neighborhoods: all-period obstruction in any normed space

**Theorem 3.** Suppose exactly two agents move and at most three agents are stationary, in any normed vector space. If the set of stationary agents trusted by each mover is constant over the orbit, there is no nonconstant periodic orbit, even when moving-pair trust switches. Radii can be arbitrary positive constants.

Let the counts of fixed trusted stationary sets be alpha,beta, and their means (if nonempty) be mu_A,mu_B. Assume r_A<=r_B. If both counts are zero, neither agent can move away from the segment joining them; mutual trust coalesces them, and without mutual trust A is stationary. If precisely one stationary set is nonempty, say its mean is mu, its mover's distance to mu is bounded at each update by 2/(count+2) times the current maximum of both distances. The other mover either stays put or averages with the first. Over a period the second mover must average with the first at least once (else it is stationary); after that step both distances are bounded by a factor strictly below one times the original maximum. The maximum is nonincreasing throughout, contradicting periodicity unless both distances vanish. The same maximum-distance argument applies when both counts are positive and their means coincide.

For distinct means and positive counts, let S be the closed segment joining the means. By convexity of distance to S, both movers' distances to S at the next time are at most max(2/(alpha+2),2/(beta+2)) times the previous maximum. Thus periodicity places both movers on S. Normalize its coordinate so mu_A=0, mu_B=1; the normalized radius R of A is r_A/||mu_A-mu_B||. Denote the scalar positions by a,b in [0,1].

If mutual trust never occurs, A always updates to a/(alpha+1), hence is stationary at zero in a periodic orbit. If it always occurs, the update is a fixed strict contraction, ruling out nonconstant cycles. We may therefore assume both mutual and nonmutual phases occur. At a mutual step the two updates are (a+b)/(alpha+2) and (a+b+beta)/(beta+2). The first is <=(a+b)/2 and the second >=(a+b)/2. Hence a'<=b'. Once a<=b, every nonmutual step preserves that order: A decreases or stays, and B's next opinion is at least a. By periodicity a<=b at all times. Also at the maximum M of a, a preceding update without mutual trust cannot reach M>0, while a preceding mutual update gives M<=(M+1)/(alpha+2). Consequently 0<=a<=1/(alpha+1).

Write d=b-a. At a mutual step,
\[
d'=\frac{\beta}{\beta+2}
 +\frac{(\alpha-\beta)(a+b)}{(\alpha+2)(\beta+2)}\le T,
\]
where T=beta/(beta+2) if alpha<=beta, and T=alpha(beta+1)/((alpha+1)(beta+2)) otherwise (use a+b<=1+1/(alpha+1)). At a nonmutual step with B trusting A,
\[
d'=\frac{d+\beta}{\beta+2}
 +\frac{(2\alpha-\beta)a}{(\alpha+1)(\beta+2)}.
\]
If neither trusts, d'>=d. For 1<=alpha,beta<=3, T<=beta/(beta+1): immediate when alpha<=beta, otherwise equivalent to alpha<=beta(beta+2), which holds. If beta<=2alpha and R<=T, then d>=R implies d'>=R by the latter two formulas. For the only remaining count pair (alpha,beta)=(1,3), T=3/5 and the asymmetric formula gives d'>=(d+3)/5-1/20. If d>=R and R<=3/5 this is strictly greater than R. In particular at nonmutual steps a gap at or above R cannot fall below R when R<=T (and strict d>R stays strict).

For closed confidence, R>=T makes mutual trust forward invariant, while R<T makes nonmutual trust forward invariant. For open confidence, use R>T and R<=T respectively. Either way a periodic word cannot contain both types. This contradiction proves the theorem. No assumptions on the stationary agents' own confidence sets, dimension, or convex hull geometry are needed.

Thus in the remaining five-agent two-mover problem at least one mover must switch its stationary-anchor neighborhood, in addition to the necessary asymmetric-away step from theorem 2 in Euclidean space.
