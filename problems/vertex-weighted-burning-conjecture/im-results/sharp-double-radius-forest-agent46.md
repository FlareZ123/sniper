# Sharp path-forest capacity when radii are repeated twice

Agent 46, 2026-12-05. Author-level companion to the heterogeneous path investigation; independent review and scoped novelty pending.

Let c_i=2 floor((i-1)/2)+1 (1,1,3,3,5,5,...), C(B)=sum_{i=1}^B c_i, C(0)=0. Given B balls of these ordinary path capacities, the exact universal total-order threshold for a forest of t nonempty paths, 1<=t<=B, is

    T(B,t)=C(B)-C(max(0,t-2)).

That is, all forests with t components and n<=T(B,t) can be covered, and for every B,t there is a forest of order T(B,t)+1 that cannot be covered. A ball of capacity c_i can cover any contiguous block of at most c_i vertices in a path. Conversely a ball is confined to one component and covers at most its capacity. Thus the problem is exactly allocation of slots to components with allocated capacity sum at least their orders.

## Lower bound (constructive)

For t=1 total capacity suffices. For t=2 it also suffices, because every integer in [0,C(B)] is a subset sum of the capacities. Inductively each new c_i is at most 1+sum of earlier capacities (the sequence begins 1,1,3,3 and grows by at most two); adding it extends the contiguous set of attainable sums. Choose a subset summing exactly to one component order and allocate the rest to the other. The subset can be constructed by a greedy backwards recursion.

For t>=3 induct on B. Write L for the largest path order and N=T(B,t).

1. If L>c_B, peel off c_B terminal vertices with the largest ball. If B=t, then N=c_{B-1}+c_B=2B-2, so L<=N-(t-1)=B-1<=c_B, impossible. Thus B>t and induction applies at B-1,t.

2. If c_B-c_{t-2}<=L<=c_B, cover the whole largest path with this ball. The remaining order is at most N-L<=C(B-1)-C(t-3)=T(B-1,t-1), so induction applies.

3. Otherwise L<=c_B-c_{t-2}-1. If t is odd or B is even, direct substitution gives L<=c_{B-t+1}; assign the t largest slots, one to each component. To check: for odd t, c_{t-2}=t-2, and c_B-c_{t-2}-1=c_{B-t+1}; for even t and even B, c_{t-2}=t-3 and c_B-c_{t-2}-1=c_{B-t+1}.

4. In the remaining parity (B odd, t even), put q=B-t, a positive odd integer. Then c_{B-t+1}=q, and L<=q+2. Among the t largest slots all but one have capacity at least q+2. If a path has length at most q, allocate it the smaller slot and cover all others with larger ones. Otherwise the two slots at indices q,q+1 both have capacity q. If q>=3, their combined capacity 2q>=q+2 covers one component, and the t-1 larger slots cover the rest. If q=1, these two slots have capacity two in total. Here N=C(t+1)-C(t-2)=3t-1, and all lengths are at most three; therefore some length is at most two. Allocate that path both singleton slots, others the t-1 larger slots.

This exhausts the cases and gives an explicit polynomial-time covering procedure. The t=2 subset recursion needs no pseudo-polynomial DP: choose the final item if the target exceeds the previous total, then recurse on the resulting nonnegative target, otherwise omit it.

## Matching obstruction

For t=1 or t=2, choose any forest of total order C(B)+1. For even t>=4, take t-1 singleton components and a final long component of length C(B)-C(t-1)+1. Singleton components require at least t-1 distinct slots, total capacity at least C(t-1), leaving strictly insufficient capacity for the long path. Total order is C(B)-C(t-1)+t = C(B)-C(t-2)+1 since c_{t-1}=t-1.

For odd t>=3, take one singleton and t-2 paths of order two, together with a long path of order C(B)-C(t)+2. The small components require at least t-2 slots of capacity >=3: either every order-two path uses one, or at most one such path uses only the two singleton slots, in which case the singleton component itself needs a >=3 slot. The t-1 small components require at least t-1 slots overall. Hence their total allocated capacity is at least the sum of the smallest t-2 non-singleton slots plus one, namely C(t)-1. Insufficient capacity remains for the long component. Its length is positive because B>=t. The total order is C(B)-C(t)+2+1+2(t-2)=C(B)-C(t-2)+1, since c_{t-1}+c_t=2t-2. This also handles t=B.

## Application

For a path with h vertices of delay >2, split immediately after those vertices. There are t<=h+1 nonempty components whose only possible weight above two is the terminal vertex. Ordinary radius r balls on these components become valid weighted time-2r balls (shift a heavy terminal center by one edge toward the interior when r>0 and the path is nonsingleton). Thus the sharp repeated-slot guarantee gives b_w<=B whenever t<=B and n<=C(B)-C(max(0,t-2)). It strengthens the general repeated-radius bound in [total-weight-path-agent46.md](total-weight-path-agent46.md).

Exact enumeration via integer partitions and recursive slot allocation confirmed the threshold for all B<=12 and 78 (B,t) pairs. The proof, not the finite search, establishes arbitrary B and t. Neither the general a>=3 exact repeated-radius threshold nor the unrestricted heterogeneous square-root total-mass conjecture is claimed here. The a=1 classical forest threshold is prior work (Tan–Teh, arXiv:1910.04399). This is a companion, not an original-question count.
