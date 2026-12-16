# Relative-slack forest extension for bounded low-weight rank

Agent 76, 2026-12-07. Extends [absolute-slack and complete-limit theorem](bounded-b-slack-agent76.md) toward vanishing global Kraft gaps. Author-level analytic result; independent review and external priority pending. The unrestricted O(n) alternative, and arbitrary bounded-B near-complete stability, remain open.

## Statement

Let C be a finite UD binary code, with B(w)=#b<=d for every word (weight at depth k is 2^(k-B)). Suppose the words of lengths <=L have a prefix realization matching their *full Parikh histogram*. Let R_b be the number of available prefixes of depth L of b-count b. Assume all available prefixes have b-count <=d0, R=sum R_b>0. Define
[
 S_0=\sum_b R_b2^{-b},\qquad
 \mathcal M=\sum_{s>=1}\sum_j n_{L+s,j}(2/3)^s2^{-j}.
]
Thus S_0 times (2/3)^L is the initial residual Bernoulli mass at p=2/3, and mathcal M times that factor is the tail mass. Write n_{k,j} for the source histogram.

**Theorem A.** For fixed d,d0 and 0<delta<1, assume mathcal M<=(1-delta)S_0, the nonzero root ranks form an interval, and the tail has a feasible weighted extension from this residual forest. There is a weighted-prefix extension fixing the initial leaves with total output cardinality <=K(d,d0,delta)|C|, independent of L, R and all word lengths. In fact all new leaves have b-count bounded solely by d,d0,delta.

**Theorem B.** If the first tail length is >=L+J(d,d0), the same conclusion holds without relative slack, feasibility or interval-support assumptions, with factor 2^(d+d0+1) or less on the tail. This covers a sufficiently long relative gap after any exact bounded-rank initial forest, even when L is arbitrarily large.

**Theorem C.** For d<=2 and d0<=1, the separate weighted-extension hypothesis in A is automatic; the interval-support hypothesis is also automatic. Thus fixed relative slack suffices after any exact initial forest with only zero-/one-b roots. In particular this applies to exact finite portions of complete infinite UD limits with B<=2 as in the earlier manuscript, provided the actual tail retains a fixed relative gap. No claim that every near-complete sequence must have such a gap.

## 1. Uniform relative count bound

The exact initial Parikh matching and biased Kraft give, for every 0<p<1 and q=1-p,
[
 \sum_{s>=1}\sum_j n_{L+s,j}p^{s-j}q^j\le\sum_b R_b p^{-b}q^b.       (1)
]
This follows by subtracting the matched initial leaves' Bernoulli mass from 1, which equals the residual prefix mass, and dividing by p^L. For relative depths s<=u choose p=u/(u+1), q=1/(u+1). Every left summand has probability factor >=p^u q^d. On the right p^-b<=2^d0. Hence
[
 N(u)=\sum_{s<=u,j} n_{L+s,j}\le3\,2^{d0}R(u+1)^d.                  (2)
]
The important point is that the polynomial growth is in relative depth u, not absolute depth L+u, even when L is huge.

## 2. A reservoir of linearly many roots

Use the feasible exact descending dyadic greedy algorithm from the specified forest through a fixed relative depth l (if no tail at larger depths this already suffices). Feasibility follows from the dyadic refinement exchange argument of A16, which works starting from any multiset of available powers of two. A contiguous rank support remains contiguous after expansion and descending exact selection, as in the earlier manuscript.

At relative depth l the residual Bernoulli mass, after dividing by (2/3)^L, is at least delta S_0. There are at most H=d0+l+1 ranks. Every individual available prefix of b-count b has mass mu_b=(2/3)^l2^-b <=(2/3)^l. Choose l sufficiently large, depending only on d,d0,delta, so
[
 (2/3)^l\le \delta 2^{-d0}/(16H),\qquad
 2^d(5/6)^l\le\delta/8.                                    (3)
]
There exists a rank with count n_b satisfying n_b mu_b>=delta S_0/H. In particular n_b>=16 because S_0>=R2^-d0>=2^-d0. Reserve
[
 Q=\min(\lfloor n_b/2\rfloor,\lfloor \delta S_0/(8\mu_b)\rfloor)
]
distinct prefixes of this rank, along with their full subtrees. There is at least one coin left in that rank, so contiguity is preserved. The reserve costs at most delta S_0/8, and
[
 Q\ge \frac{\delta S_0}{16H\mu_b}
 \ge \frac{\delta 2^{-d0}}{16H} R = c_*R.                 (4)
]
Indeed both unrounded quantities are at least delta S_0/(8H mu_b)>=2, so the floor loses at most half; mu_b<=1. This is a reservoir proportional to the original forest size, not merely one prefix.

Continue exact greedy outside these reserved subtrees through any fixed larger relative depth M. At every such step the available mass (and the mass after subtracting the entire target) is at least 7delta S_0/8, by the total relative slack and reserve cost. For divisibility, the total mass of *all* descendants of the original forest at relative depth s with b-count <d is at most
[
 S_0\,\Pr(\mathrm{Bin}(s,1/3)<d)
 \le S_0 2^d(5/6)^s\le\delta S_0/8
]
by Markov's inequality applied to 2^-B and (3). So the available outside forest contains a prefix of rank >=d; its smallest denomination divides the target because all source words have B<=d. The available support is contiguous, so an exact selection exists whenever total mass suffices, by the dyadic interval subset-sum induction. This justifies continuing outside the reserve without assuming the original feasibility survives removal of those subtrees.

All leaves placed through relative depth M have B<=d0+M. Thus their cardinality at each level is <=2^(d0+M) times source count there, by comparing their minimum normalized weight to the maximum source normalized weight 1.

## 3. Long relative tail using polynomial tags

Let b0 be the common rank of the Q reserved roots (b0<=d0+l). Choose h=d+1 additional b positions in the suffix, and use only leaves of total rank D=b0+h. At relative depth s> M the required number is exactly
[
 m_s=\sum_j n_{L+s,j}2^{D-j}\le2^D n_{L+s}.
]
Within each reserved subtree never reuse an h-element set of relative b positions; words with equal additional b-count and distinct sets of b positions cannot be prefix-comparable (all other positions are a). Different root subtrees are disjoint. The available tag count at depth s is Q binom(s-l,h), increasing with s. By (2),(4), there exists M depending only on d,d0,delta with, for all s>M,
[
 Q\binom{s-l}{d+1}\ge c_*R\binom{s-l}{d+1}
 \ge 3\,2^{d0+d0+l+d+1}R(s+1)^d\ge 2^D N(s).
]
Existence follows from degree d+1 on the left vs d on the right, and positivity of the leading coefficient; no dependence on L or R. Allocate unused tags in increasing depth. Earlier used tags all belong to the current tag set, so the cumulative demand bound guarantees allocation. This matches all remaining targets, with factor <=2^D. The total factor is max(1,2^(d0+M),2^(d0+l+d+1)). This proves A.

For B, use the entire original forest as reservoir, without initial greedy. For each root of rank b, choose additional h_b=D-b tags with D=d+d0+1. These sizes are >=d+1. At relative depth s>=D, total tag capacity is sum_b R_b binom(s,D-b). By polynomial growth, for a sufficiently large J depending only on d,d0, every binom(s,D-b) is >=3\,2^(D+d0)(s+1)^d for s>=J. Use the same cumulative count and greedy distinct-tag allocation, now with no short tail targets. This proves B and the advertised factor 2^D.

## 4. Automatic extension feasibility for d<=2, d0<=1

We prove C directly, without invoking global weighted-prefix existence (which would not by itself guarantee feasibility fixing the given initial leaves).

Run descending dyadic greedy, with contiguous residual rank support (initial support is a subset of {0,1}). If the residual is empty before a positive demand, the weighted Kraft inequality from (1) at p=2/3 is contradicted. If any residual prefix has b-count >=1, its b-child has rank >=2 at the next depth. Thus the available smallest denomination divides the target for d<=2. Total mass suffices by (1), so greedy succeeds by the interval subset-sum property.

The only potentially problematic case is when the residual consists solely of a pure-a prefix, necessarily unique. As long as that pure-a spine survives, the normalized demand at each processed depth is <1, because otherwise greedy takes the pure-a coin (weight 1 in units of 2^k). Such a demand can remove at most one rank-one prefix (weight 1/2), while the surviving pure spine contributes a new rank-one child at every step. Therefore the number of residual rank-one prefixes is nondecreasing as long as the pure spine survives. If R_1>0 initially, the pure-only case never occurs. If R_0=0 initially, it also never occurs because b-count cannot decrease under extension.

It remains R_0=1,R_1=0 initially. Whenever the residual at some later depth is pure-only, the rank-one count must have been zero at every preceding depth while the pure spine survived. At each such preceding step the demand is exactly 1/2 (consume the single rank-one child and leave the pure child). We claim the source histogram at all these levels must have been exactly one B=1 word. Prove inductively: after earlier levels of this kind have exact Parikh matching, subtract their masses from (1). The residual before the next step is a single pure-a prefix of depth k-1. Thus the total source mass at that depth and later is <=p^(k-1) for every p. Any source word at depth k with B=2 has mass p^(k-2)(1-p)^2, which violates this bound as p->0 (if k<2 such a word is impossible anyway). So B<=1 at that depth, and a normalized demand of 1/2 must be one B=1 word. The same argument at the currently pending level (even if it does not leave a pure-only residual) forces B<=1 there. Hence the smallest available denomination (rank one) divides the demand. Total mass suffices as before, and the greedy step succeeds.

This rules out a first failure in every case. The forest has a feasible weighted extension, so A applies. Notice why the argument is special to d<=2: a residual rank-one prefix only supplies rank two at the next step, insufficient by itself for higher-rank divisibility.

## Scope

This provides relative-depth and relative-mass control beyond the earlier global-gap result, including many near-complete sequences with arbitrarily long initial exact prefix portions and huge residual forests. It does not show that the relative slack or long relative gap condition always occurs. For d<=2 a counterexample sequence must approach complete infinite UD limits (earlier theorem), whose exact initial forest can have rank <=1; these forest extensions identify the remaining problem as stability of the shifted tail when its relative gap tends to zero and it has short relative targets. Independent review requested; no new original count.
