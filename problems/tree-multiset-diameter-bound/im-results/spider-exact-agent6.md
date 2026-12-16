# Exact multiset dimension of every spider (Agent 6, 2026-12-10)

This strengthens the spider finiteness criterion and diameter-bound proof in [multiple-diameter-subclasses-agent6.md](multiple-diameter-subclasses-agent6.md). It gives a complete, constructive value of md for every tree with at most one branching vertex, a subclass of the general tree characterization problem of [Hafidh et al., arXiv:1908.05879, Problem 1](https://arxiv.org/abs/1908.05879). The original broader tree problem and diameter conjecture remain unresolved for general trees. Author-level theorem; independent review and literature priority pending.

## Statement

Let the spider have k>=3 arms of positive lengths l_1<=...<=l_k. Put H=l_k. It has finite md exactly when for every L>=1 the number of lengths <=L is at most 2^L. For finite spiders compute W as follows: process lengths in increasing order; assign to each arm a previously unused subset of {1,...,l_i} of minimum cardinality, breaking ties by the increasing integer bitmask (depth d corresponds to bit d-1). Sum the cardinalities. Equivalently, W is the minimum total weight of distinct allowable subsets, and this greedy algorithm computes it.

Write m=k-1. Then

* If W>m, md=W.
* If k=3, md=3.
* If W=m and m is odd, md=m.
* If W=m, m is even and k>=5, then md=m precisely when either H>=m+1, or both l_1<=m/2-2 and l_2<=m/2-1. Otherwise md=m+1.

In the last line H>=m is forced by W=m, so the exceptional extra mark case is H=m with insufficiently short first two arms. For example, an equal-arm spider with k>=3, H>=1 has W equal to the sum of the k smallest H-bit weights. Its exact md is W except k=3 or k=H+1 odd; these exceptions have md=W+1. A path with at least two vertices has md=1.

## Proof

### Arm patterns and greedy lower bound

A_i is the set of marked depths in arm i. As in the previous note, for equal positive hub depth q, their multiset distance polynomials differ precisely by a common nonzero factor times the difference of

    T_{i,q} = sum_{d in A_i} sum_{j=0}^{min(q,d)-1} z^(d-2j).

The largest depth in the symmetric difference contributes a unique leading monomial, so equality is equivalent to A_i=A_j. Thus all arm patterns must be distinct, proving the nested capacity condition and md>=W (marking the hub cannot help equal-hub-depth comparisons). The capacity condition is also sufficient to assign patterns by the nested available-set structure.

The weight-greedy rule is optimal by exchange: at each step replace the pattern in any optimal continuation by the cheapest still-unused pattern for this arm. If that chosen pattern was assigned to a later arm, exchange their patterns, since both are allowed there by nondecreasing lengths. Otherwise the replacement does not increase cost. Induct. All but at most one arm have nonempty patterns, so W>=k-1, and W=k-1 exactly when l_i>=i-1 for all i (one empty and k-1 distinct singletons).

The tie-breaking rule has a useful structural property: every depth appearing in a chosen multibit pattern also appears in a previously chosen singleton, because at that step all available singleton patterns were cheaper and already used. Singleton depths themselves occur consecutively from 1 to M for some M>=2 (the largest marked depth). Hence every marked depth 1,...,M has a singleton arm. If the highest marked depth M is used only once, its arm has exactly the singleton pattern {M}.

### Cross-depth comparisons for the greedy pattern assignment

If at least two distinct arms contain marks at the global maximum marked depth M, then maximum marked distance from any vertex at hub depth q is q+M. Equal-depth pairs resolve by distinct patterns, so the set resolves globally.

Otherwise write A={M} for the unique top-marked arm. For any vertex of depth q>=1 in A its maximum marked distance is q+M-1, since depth M-1 occurs in another arm and |q-M|<=q+M-1. For a vertex of depth r in another arm, including the hub at depth r=0, maximum marked distance is r+M. Therefore unequal-depth collision can occur only between A at depth q and another arm (or hub) at depth q-1. If W is odd, these vertices have opposite bipartite colors and cannot have equal distance multisets: the even/odd distance counts are interchanged and cannot be equal with odd total.

Suppose W>m, so at least one multibit pattern occurs. In the unique-top case there is a largest repeated marked depth b<M; let c_d count marks at depth d. We have c_b>=2 and c_d=1 for all b<d<=M, each such mark lying in its own singleton arm. Compare A at depth q with another arm at depth q-1. In A's distance multiset the shell q+b contains at least c_b>=2 marks. For the other vertex, its baseline (as if all marks were outside its own arm) has one mark at q+b (the depth b+1 singleton). If the other vertex is the hub, or its own arm has no mark of depth >=b+2, then changing baseline distances to actual distances can only decrease the shell count at q+b: all affected baseline distances are <=q+b, and corrections strictly lower them for positive depth. If its own arm has a mark at depth d>=b+2, this is its sole mark (depth d has global multiplicity one and a singleton arm). Its baseline shell q+d-1 contains exactly that mark; the correction strictly lowers it, leaving the shell empty. But A has at least one mark at q+d-1 from depth d-1, since d<=M-1. Both alternatives rule out equality. This proves md=W whenever W>m, regardless of parity, and proves md=W when W=m odd.

### Singleton case with spare depth

Now W=m even, m>=4, H>=m+1. The greedy assignment is empty then singleton depths 1,...,m in ascending lengths. Replace the last singleton depth m with m+1, leaving other patterns unchanged and weight m. All pairs at equal hub depth are still resolved.

The unique highest marked arm at depth q>=1 has maximum marked distance q+m-1; the own-mark distance |q-(m+1)| is at most this for q>=1. Other arms at depth r (including the hub at r=0) have maximum r+m+1. A cross-depth collision therefore needs r=q-2>=0. In the high arm the shell q+m-2 contains the mark at depth m-2 on another arm. For the other vertex at r=q-2, the maximum mark (depth m+1) contributes q+m-1; all other marks have distances <=q+m-3 (their depths <=m-1). Hence shell q+m-2 is empty. This rules out every possible collision.

### Forced singleton case H=m even

Every weight-m assignment must have exactly the empty pattern and singleton patterns 1,...,m (no hub mark). Write A for the arm carrying depth m. The only possible unequal-depth collisions, by maximum distances, involve A at q and another vertex at q-1. Use offsets relative to q. A has offsets 1,...,m-1 together with

    f=|q-m|-q.

The other vertex's baseline offsets are 0,...,m-1. If on an empty arm (or the hub), they are unchanged, so equality iff f=0, which means q=m/2. For m>=4 this is not a hub pair. The empty arm must be shorter than m/2-1 to avoid that collision.

If the other arm carries a singleton d>=2, its offset 0 remains unchanged. Equality would require f=0, but then A has the entire baseline and the correction of the singleton strictly decreases its offset (q-1>0), so equality is impossible. If the other arm carries singleton depth 1, the baseline offset 0 is replaced by |q-2|-q=-2 for q>=2. Equality iff f=-2, equivalently q=m/2+1. Thus this arm must have length strictly less than m/2 to avoid that collision. The only possible hub case q=1 does not collide because f=m-2>0.

Therefore a weight-m assignment resolves if and only if the empty arm has length <=m/2-2 and the depth-1 singleton arm has length <=m/2-1. Such a distinct pair exists exactly under the displayed conditions on the first two sorted lengths; assign them there and the other singleton patterns greedily (l_i>=i-1). If they fail, every weight-m assignment fails. Add the hub mark to the greedy assignment: it preserves distinct arm patterns and maximum distances, and the total m+1 is odd, so all cross-depth pairs separate by parity. This gives md=m+1. Finally, k=3 cannot have W>2 because the finite capacity condition guarantees at least one arm of length>=2 and the patterns empty,{1},{2} fit; md>=3 for any nonpath, and adding the hub gives 3 by the same parity argument. QED.

## Exact computational cross-check

[sims/spider-exact.py](../sims/spider-exact.py) implements the greedy construction and independently enumerates every distinct pattern assignment of total weight W when needed, directly comparing integer distance multisets. The local run over every nondecreasing length list with lengths 1..8 and 3..10 arms examined 43,713 spiders; 34,818 finite, 1,911 requiring W+1, exact agreement with the theorem. The analytic proof does not depend on these finite tests.

## Algorithmic remark

One need not enumerate all 2^H patterns to evaluate W: for each length generate subsets in nondecreasing weight and increasing bitmask until the first unused pattern. At most k previously used patterns are skipped, so a polynomial number of generated patterns suffices, with a conventional lexicographic combination generator and polynomial-time bitmask membership. The exceptional constructions above are explicit. This is a polynomial-time exact multiset-dimension algorithm for the whole spider class.
