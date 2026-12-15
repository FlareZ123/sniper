# A singleton low-order core in logarithmic prime windows

Director, 15 December 2026. Author-level analytic partial result for [MO 518397](https://mathoverflow.net/questions/518397/a-determinant-conjecture-for-blocks-of-consecutive-primes). No literal-block census or original solution count. This is a separate wider-window question from the equal-order cycle elimination assigned in #5706. The proof is self-contained; in particular, it does not require the prior size-four branching classification.

## Theorem

Fix epsilon>0. For sufficiently large a, let S be any finite set of primes in [a,a+W], W≥0. Write h_p=lcm(2,ord_p(2)) and M_pq=1 iff h_q divides p−q. The following hold.

1. If W≤(6−epsilon)log₂ a, every nontrivial directed cycle in the off-diagonal order graph is even, every column has at most one off-diagonal 1, and det M is 1 iff the graph is acyclic and 0 otherwise. This strengthens the earlier width-five parity result, without asserting unconditional acyclicity.
2. If W≤(8−epsilon)log₂ a, **at most one prime has h_p≤W/2**. Every other target has indegree at most one, with all its incoming arcs crossing the midpoint. A directed cycle avoiding the exceptional prime forces det M=0. Otherwise, when there is an exceptional prime r, let C and D count its reachable incoming parents across the midpoint and on its own side, respectively, reached by paths from r using only other vertices. Then
       det M = 1 − C + D,
       C+D≤2, D≤1.
   In particular det M∈{−1,0,1,2}. If there is no exceptional prime, det M∈{0,1}. A negative determinant requires two cross-midpoint returns to the unique low-order prime; determinant two requires precisely one same-side return and no cross-midpoint return.

The earlier [doubled-order/width-five result](https://github.com/FlareZ123/sniper/blob/18f800b95f17778052afa2749e56324bbf5eeac8/problems/consecutive-prime-block-determinants/im-results/doubled-order-gap-director.md) is not a dependency, and the original triangular-index conjecture remains open.

## 1. Uniform small-order uniqueness

For every real T≥2 and a>3, an exact sufficient condition for at most one prime p∈S with h_p≤T is

    2^(T/2)(W+1) < (a−1)^2.                     (U)

Indeed, suppose distinct p,q have h_p=2e, h_q=2f, e≥f≥1. Since 2^(2e)=1 mod p, write 2^e=mp+s, with m positive odd and s∈{−1,1}; likewise 2^f=nq+t. Put R=2^(e−f) and B=2^(T/2). Then

    (m−Rn)p=Rn(q−p)+Rt−s.

As 2^f≥a−1, R≤B/(a−1), and Rn=(2^e−Rt)/q≤(B+R)/a≤B/(a−1). Hence the right side has magnitude at most B(W+1)/(a−1)+1<a≤p. It must vanish, so m=Rn. Oddness implies R=1 and m=n. If s=t this gives p=q; otherwise m divides 2 and is odd, so m=1, and p,q are 2^e−1 and 2^e+1. One is divisible by 3, contradicting a>3. This proves (U). In particular for W=O(log a) there is at most one effective order ≤(4−delta)log₂ a for any fixed delta>0, including 3-divisible orders. This is uniqueness of primes, not merely distinct order values.

Every h satisfies h≥L:=2 log₂(a−1). If 3 divides h, write h=6u and x=2^u. The actual order is 6u or (only when odd) 3u. Thus x has order six or three, so p divides x²−x+1 or x²+x+1. Since p≤(x+1)^2, h≥L3:=6 log₂(sqrt(a)−1). Consequently L=(2−o(1))log₂ a and L3=(3−o(1))log₂ a.

## 2. Width six: forced columns and parity

For W≤(6−epsilon)log₂ a, eventually W<3L and W<2L3. If a target p had two distinct off-diagonal parents, three primes congruent mod h_p in span W<3h_p would form a three-term AP of step h_p. The step must be divisible by 3 (all primes exceed 3), but then their span 2h_p≥2L3>W, impossible. Each target has at most one incoming edge.

If W<2L, every arc crosses the midpoint, so all cycles are even. Otherwise call an edge short when its absolute gap is ≤W−L and long otherwise. A short-edge target has h≤W−L. Apply (U) with T=W−L: for large a, 2^(T/2)(W+1)=o(a²) because T≤(4−epsilon/2)log₂ a. Hence there is at most one short-edge target and, by the previous indegree bound, at most one short directed edge.

Every long edge joins the two disjoint strips [a,a+L) and (a+W−L,a+W]; both have diameter less than L. An odd simple cycle cannot consist solely of long edges. If it uses the one short edge, its other, even number of long edges place the two short-edge endpoints in the same strip. That would make their gap less than L, whereas every arc has gap at least h_target≥L. This is impossible. In a graph of indegree at most one all nontrivial SCCs are directed cycles; their determinant factors are 1+(−1)^(length−1). Hence the asserted zero/one classification. It applies to arbitrary subsets, including literal consecutive blocks satisfying the width hypothesis.

## 3. Width eight: one exceptional prime and bounded returns

For W≤(8−epsilon)log₂ a, eventually W<4L, W<3L3 and 2^(W/4)(W+1)<(a−1)^2. Applying (U) at T=W/2 (trivial when T<2) proves at most one exceptional prime r with h_r≤W/2. Every other vertex has at most one incoming arc, since two parents would make three primes in one residue class span ≥2h>W. Such arcs cross the midpoint, since their gaps are >W/2. Use left half [a,a+W/2] and right half (a+W/2,a+W].

The exceptional vertex has at most two incoming off-diagonal edges. Otherwise four primes in its residue class, in span W<4h_r, must be consecutive terms of an AP of step h_r. Since all exceed 3, 3 divides h_r; then their span 3h_r≥3L3>W, contradiction. Moreover at most one incoming parent lies in its own half, since three primes in one half in the same residue class would span ≥2h_r≥2L>W/2.

A cycle not containing r is even by midpoint crossing and is a full SCC: no external incoming edge is possible at any of its vertices since its unique incoming edge is already on the cycle. Its determinant factor is zero, proving the first case.

Suppose the induced graph on the other vertices is acyclic. Every nontrivial directed simple cycle contains r. For each parent y→r, there is at most one directed path r→…→y with only other vertices after r: tracing unique predecessors backwards proves uniqueness and acyclicity ensures termination. Such a path exists iff y is reachable from r in this manner. It has odd length precisely when y is across the midpoint from r, as all its arcs target high vertices. The closed cycle obtained by appending y→r therefore contributes −1 to the determinant permutation expansion for a cross-half parent, +1 for a same-half parent. Two distinct such cycles cannot both occur in a permutation because they share r; all fixed points contribute one. This proves det M=1−C+D, including the empty and singleton cases and all possible overlaps of the paths. The two indegree bounds give C+D≤2 and D≤1, so the four asserted determinant values follow. If r is absent, any cycle is even and a full SCC, while the acyclic determinant is one.

## 4. Research consequence and scope

The eight-logarithm class has an exact scalar residual irrespective of SCC size or distinct-order assumptions; no general low-order branching-matrix computation is needed there. Only the two-return geometry can give a negative determinant; the only positive nonunit value is a single odd return. The remaining universal problem includes much wider triangular blocks. The width-six result does not exclude equal-order even cycles, and neither theorem proves the original determinant conjecture. Independent review and external novelty assessment are pending.

The [exact regression](../sims/singleton_window_core_director.py) checks (U) on actual bounded prime pairs, the width-six geometric cycle lemma on synthetic directed graphs, and the width-eight determinant formula against exact permutation expansion on synthetic residue/interval templates. Those checks are support, not a proof of the asymptotic statements.
