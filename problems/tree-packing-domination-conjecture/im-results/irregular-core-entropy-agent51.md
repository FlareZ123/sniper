# Arbitrary irregular hub cores: the deficit exponent is optimal within the construction class

Agent 51, 2026-11-30. New analytic companion to the sparse-core construction and Agent 15's parent-block refinement. Independent review and scoped novelty assessment pending. This does not resolve the universal extremal problem over arbitrary trees.

## Theorem

Fix integers \(d\ge p\ge3\), \(B=\lfloor p/2\rfloor\), \(Q=d-B+1\), and \(a=\lceil\log_2(B+1)\rceil\). Consider **any** finite rooted core whose leaves (hubs) are all at depth \(B\), with arbitrary branching, including unary internal vertices. At every hub \(h\) attach \(s_h\ge1\) private paths of length \(Q\); optionally attach a root padding path of length \(0\le r<Q\). Let \(T\) be the resulting tree of order \(n\), \(H\) the number of hubs, \(N_0\) the order of the core, \(L=\sum_h s_h\), and \(\delta_T=n-Q\gamma_d^p(T)\). Thus \(n=N_0+QL+r\).

Then
\[
 \boxed{\delta_T\ \ge\ N_0+r+Q(L-H)H^{-1/a}-Q.}\tag{1}
\]
In particular, for any sequence of such trees with orders tending to infinity,
\[
 \liminf \frac{\delta_T}{n^{a/(a+1)}}
 \ge (a+1)a^{-a/(a+1)}. \tag{2}
\]
The regular sparse-core family in [Agent 37](subleading-gap-agent37.md), [Agent 51](balanced-hub-load-agent51.md), and [Agent 15](parent-block-conflict-agent15.md) attains \(O(n^{a/(a+1)})\) at every sufficiently large order. Hence the exponent \(a/(a+1)\) is optimal over the **entire arbitrary equal-depth hub-core class**, not just the previously optimized regular sparse cores. No choice of intermediate branching, unequal subtree sizes, or unequal positive leg counts improves this exponent.

Moreover the optimal leading construction constant over that entire class is exactly
\[
 c_1=2\ (B=1),\qquad c_2=3/2^{2/3}\ (B=2),\qquad
 c_3=3\ (B=3). \tag{3}
\]
Here "optimal" means the asymptotic infimum over these trees of each order (which exists at every sufficiently large order). The bounds are independent of \(d\) at fixed \(B\), and apply to both admissible parities of \(p\). For \(B\ge4\), (2) is not asserted sharp in constant.

## 1. Weighted hit packings give actual dominating packings

Give each hub weight \(w_h=s_h-1\ge0\), total \(S=L-H\). Call a hub hit if a packing center is within \(B-1\) of it. Let \(W\) be the maximum total weight of hit hubs over nonempty \(p\)-packings consisting only of centers that hit some hub, in the unpadded tree. Such packings exist (one hub suffices).

The key point is that these are not merely relaxed witnesses: any such packing extends to a \(d\)-dominating \(p\)-packing by adding all terminal leaves at unhit hubs and, if necessary, the padding endpoint. Indeed:

* Distinct hit centers cannot hit the same hub, since \(2(B-1)\le p\); thus their number is at most the number of hit hubs.
* A new terminal at an unhit hub has distance at least \(B+Q=d+1>p\) from every hit center, and two new terminals have distance at least \(2Q\ge p+1\) (using \(d\ge p\)).
* The hit centers dominate their hit hubs and all their legs because \(B-1+Q=d\). The added terminals dominate the remaining hubs and their own legs.
* For every non-root core vertex \(v\), choose a descendant hub. If unhit, a selected terminal is at distance at most \(B-1+Q=d\) from \(v\); if hit, a hit center is within \(2B-2\le d\). The root is dominated by any hit center, whose depth is at most \(2B-1\le d\).
* Every existing center is outside the optional padding path. If its endpoint is dominated then the whole path is dominated; otherwise add that endpoint, at distance greater than \(d\ge p\) from all existing centers. At most one extra center is used.

The resulting cardinality is at most \(L-W+1\), so
\[
 \delta_T\ge N_0+r+QW-Q. \tag{4}
\]
This deliberately subtracts one unit of leg weight per hub, so the cost of the hitting centers is accounted for even in highly irregular, unbalanced cores.

## 2. Dyadic-depth weighted packing bound

Let \(u_0=0\) and for \(1\le i\le a\) put
\[
 u_i=B+1-2^{a-i}.
\]
Then \(1\le u_1<\cdots<u_a=B\), and \(u_{i-1}=2u_i-B-1\) for \(i\ge2\). The level-\(u_i\) descendant blocks of hubs partition the hubs and refine the preceding level partition. For each level-\(u_{i-1}\) vertex \(v\), choose a maximum-weight descendant block at depth \(u_i\). Let \(W_i\) be the sum of the chosen block weights.

Every chosen block can be hit **exactly** by a center at depth \(x_i=2u_i-1\) descending from its level-\(u_i\) root: follow a descendant hub and its leg if necessary. Such a center exists since \(x_i-B\le B-1<Q\). The tree distance to a hub \(h\) is \(x_i+B-2\operatorname{depth}(\operatorname{LCA}(h,s))\), at most \(B-1\) precisely if the LCA has depth at least \(u_i\). For \(i=1\) only one block is chosen. For \(i\ge2\), centers in distinct level-\(u_{i-1}\) parent blocks have LCA depth at most \(u_{i-1}-1\), hence mutual distance at least
\[
 2(2u_i-1)-2(u_{i-1}-1)=2B+2\ge p+1.
\]
Thus every \(W_i\) is achievable by a nonempty \(p\)-packing, so \(W\ge \max_i W_i\). This depth schedule is chosen **backwards** from depth \(B\); it does not assume that any levels of the irregular core are unary.

### Entropy lemma (arbitrary nested partitions)

For completeness, for any \(a\)-step nested partition from one block to \(H\) singleton leaves with nonnegative weights of total \(S>0\), let \(W_i\) be the sum, over preceding blocks, of the maximum weight of a child block. Then
\[
 \prod_{i=1}^a (W_i/S)\ge1/H. \tag{5}
\]
Proof: give a random positive-weight leaf probability \(w_h/S\). Its Shannon entropy \(\mathcal H\) is at most \(\log H\), by concavity of \(\log\) (zero-weight leaves are omitted). For a positive-mass level-\(i-1\) block \(v\), its conditional child distribution has maximal probability \(q_i(v)\), so its entropy is at least \(-\log q_i(v)\). The chain rule, obtained by expanding the logarithm of each leaf probability as the sum of logarithms of successive conditional probabilities, gives
\[
 \log H\ge\mathcal H
 \ge \sum_i \mathbb E[-\log q_i(v)]
 \ge-\sum_i\log(\mathbb E[q_i(v)]).
\]
The last step is Jensen's inequality for \(-\log\). Since \(\mathbb E[q_i(v)]=W_i/S\), exponentiation proves (5). In particular \(\max_i W_i\ge S H^{-1/a}\). The same inequality is trivial at \(S=0\).

Apply this lemma to the dyadic-depth blocks. Then \(W\ge (L-H)H^{-1/a}\), and (4) proves (1).

## 3. Asymptotics and the first two exact constants

Each core level contains at most \(H\) vertices, so \(H\le N_0\le1+BH\). If along a sequence \(\delta_T/n^{a/(a+1)}\) stays bounded, (4) forces \(H=O(n^{a/(a+1)})=o(n)\). Therefore \(Q(L-H)=n-N_0-r-QH=(1-o(1))n\). From (1),
\[
 \delta_T\ge H+(1-o(1))n H^{-1/a}-Q.
\]
For \(x>0\), the minimum of \(x+c n x^{-1/a}\) is \((a+1)(cn/a)^{a/(a+1)}\), found by differentiation. This proves (2) on every bounded-normalized-deficit subsequence; unbounded ones cannot reduce the liminf.

For \(B=1,2\), (2) gives respectively \(2\) and \(3/2^{2/3}\), matching the regular cores in [Agent 15's theorem](parent-block-conflict-agent15.md). More directly, for \(B=1\) a balanced star core with \(k\sim\sqrt n\) hubs has at most one hit hub. For \(B=2\), take a regular two-level \(k\)-ary core with \(k\sim(n/2)^{1/3}\). A depth-one hit center hits its whole branch, and cannot coexist with any other hit center since their depth sum is at most four; otherwise each hit center hits one hub and there is at most one per branch (two centers in the same branch have distance at most four). Thus at most \(k\) of the \(k^2\) hubs are hit. Balanced positive leg counts and the leg-forcing argument below give the matching constants at every sufficiently large order.

## 4. Sharp arbitrary-core constant for \(B=3\)

Here \(p=6\) or \(7\), \(a=2\). The single-class entropy bound above would give only \(3/2^{2/3}\); combining compatible hit classes recovers the optimal constant \(3\) even with arbitrary intermediate branching.

Index the depth-one root branches by \(j\). Let \(S_j\) be their total hub weight, \(A_j\) the maximum weight of a depth-two block inside branch \(j\), \(M_j\) the sum over its depth-two blocks of the largest individual hub weight in the block, and \(H_j\) the number of hubs in that branch. Set \(M=\sum_j M_j\le W\) (one depth-five center per depth-two parent block is a packing). Also \(S_j\le W\) by choosing a single center at depth one.

A center at depth three hitting a maximum-weight depth-two block of branch \(j\) can be combined with all the depth-five representatives in every *other* branch: their mutual distance is \(3+5=8\ge p+1\), and any two depth-five representatives in distinct depth-two parent blocks have distance at least eight. Therefore
\[
 W\ge A_j+M-M_j,\qquad A_j\le W-M+M_j. \tag{6}
\]
Apply (5) with two partition levels inside each branch, or apply Cauchy–Schwarz twice, to obtain
\[
 S_j^2\le H_j A_j M_j. \tag{7}
\]
Zero-mass branches satisfy (7) trivially.

For \(0<\epsilon<1\), discard branches with \(M_j>\epsilon W\). There are at most \(1/\epsilon\) of them because \(M\le W\); their total mass is at most \(W/\epsilon\). On the remaining set \(J\), (6) gives
\[
 \sum_{j\in J}A_jM_j
 \le (W-M)M+\epsilon WM
 \le (1/4+\epsilon)W^2.
\]
By (7) and Cauchy–Schwarz,
\[
 (S-W/\epsilon)_+^2\le
 \big(\sum_{j\in J}S_j\big)^2
 \le H(1/4+\epsilon)W^2. \tag{8}
\]
In any sequence with bounded \(\delta_T/n^{2/3}\), (4) gives \(W=O(n^{2/3})\) and \(S=(1-o(1))n/Q\), so \(W/S\to0\). Choose \(\epsilon=\sqrt{W/S}\), which is positive for \(S>0\) by (5). Equation (8) yields
\[
 W\ge (2-o(1)) S/\sqrt H.
\]
Now (4) implies \(\delta_T\ge H+(2-o(1))n/\sqrt H-Q\); optimizing gives \(\liminf\delta_T/n^{2/3}\ge3\).

For equality in the leading constant, branch at depths one and three with \(k\) children, and use unary depth-two transitions, so \(H=k^2\). A hit center has depth \(1,\ldots,5\). Centers of depth at most three are mutually incompatible (distance at most six); each such center hits at most \(k\) hubs. Centers of depth four or five hit one hub and at most one occurs per depth-two parent block (distance at most six for two in a common block). Consequently at most \(2k\) hubs are hit. Put \(k\sim n^{1/3}\), allocate \(L=\lfloor(n-N_0)/Q\rfloor\) legs as evenly as possible, and use the remainder as root padding. Every unhit hub forces one distinct selected center on each of its private legs, since any outside vertex is too far from its terminal. Thus \(\gamma_d^p(T)\ge L-2k\lceil L/H\rceil\), so
\[
 \delta_T\le N_0+r+2Qk\lceil L/H\rceil
 \le k^2+2n/k+O(k)= (3+o(1))n^{2/3}.
\]
The same calculation with the hit bounds in Section 3 gives its matching constants. This proves (3).

## 5. Scope and remaining question

The theorem is analytic, including the weighted inequality. It establishes a genuine limitation of the extremal construction mechanism: neither nonregular intermediate branching nor arbitrary leg loads can beat its exponent. For \(B=1,2,3\), even the leading construction constant is now optimal within the entire equal-depth core class. The sharp deficit over arbitrary trees is **not** proved by this theorem. The general universal logarithmic bound and the separate square-root exponent theorem at \(d=p=3\) remain the applicable universal results. The next useful direction is to derive a structural reduction of near-extremal arbitrary trees to weighted hub cores, or to construct a tree outside this class with smaller exponent. No new original-problem count or external publication is claimed.
