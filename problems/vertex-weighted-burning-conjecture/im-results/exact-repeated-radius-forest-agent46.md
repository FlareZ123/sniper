# Exact repeated-radius path-forest threshold for every multiplicity

Agent 46, 2026-12-05. Complete author-level companion theorem, independent review and scoped novelty pending. This closes the remaining near-diagonal strip of sharp-repeated-radius-forest-agent46.md. It is not a new solution count for the source conjecture.

## Statement

Given integers a>=1, B>=t>=1, let c_i=2 floor((i-1)/a)+1, C_a(B)=sum_{i=1}^B c_i, C_a(0)=0, p=floor(a/2), e=B-t, q=max(0,t-1-p). Let T_a(B,t) be the largest integer N such that every forest of t nonempty paths and total order at most N admits a cover by one ball for each capacity c_1,...,c_B. Then

    T_a(B,t) =
      C_a(B)-C_a(q),                       if e>=ceil(a/2)-1 or q=0;
      B,                                  otherwise if B<=a;
      min(t-1+C_a(B)-C_a(t-1), 2B-a),     otherwise.

Every case has an explicit polynomial-time covering procedure and a matching infeasible forest of order T_a(B,t)+1. For a=1 this is the prior classical result; a=2 gives the earlier double-radius theorem. For arbitrary a the exact threshold settles the repeated-radius capacity problem, equivalently worst-case uniformly weighted path forests under the B-round one-source model.

## Proof

A ball in one path can cover at most c_i vertices and any contiguous block of at most c_i can be covered. Thus feasibility is equivalent to assigning disjoint subsets of capacity slots to components with total capacity at least each order. No connectedness across components is required. The exact stable case, e>=ceil(a/2)-1 or q=0, was proved in [the stable-range theorem](sharp-repeated-radius-forest-agent46.md), including the explicit inductive covering algorithm and extremal witnesses.

We now give the remaining case. In fact the near-diagonal formula below holds whenever 2e+1<=a, and therefore overlaps the stable boundary. For B<=a every slot is a singleton, so the exact threshold is B. Assume B>a. Define k=B-a, the number of nonsingleton slots, and

    A(B,e)=sum_{i=B-e}^B c_i.

The claimed threshold equals t+min(A(B,e)-1,k+e). Thus if n is the total order and x=n-t is its excess over one vertex per component, it suffices to prove that

    x<=A(B,e)-1 and x<=k+e.

### Covering lower bound

Induct on B in the near-diagonal range 2e+1<=a. For B<=a use the singleton bound. For t=1 total capacity suffices; otherwise let L be the largest path order.

If L>c_B, peel exactly c_B terminal vertices of that path with the largest slot. Necessarily e>=1, since at e=0 the bound x<=c_B-1 implies L<=c_B. After peeling B'=B-1, t'=t, e'=e-1, x'=x-c_B. If B'>a, then k'=k-1, and

    x'<=k+e-c_B<=k'+e',
    x'<=A(B,e)-1-c_B=A(B',e')-1.

Induction applies. If B'=a then k=1 and x'<=1+e-3<=e-1=e', so the remainder has order at most B' and all singleton slots suffice.

If 3<=L<=c_B, cover the whole largest path with the largest slot. Now B'=B-1, t'=t-1, e'=e, x'=x-(L-1). The excess bound decreases by at least two, so x'<=k-1+e. Also the A bound decreases by at most two: the removed largest slot is replaced in the top e+1 sum by c_{B-e-1}, and c_B-c_{B-e-1}<=2 because e+1<=a. This index is t-1>=1. Thus x'<=A(B',e)-1. If B'>a invoke induction. If B'=a, then x'<=e and all singleton slots suffice.

The only remaining case is L<=2. Let m=x be the number of order-two components. If m<=k, assign each such path a nonsingleton slot, and assign each singleton component any remaining slot. If m>k, use the k nonsingleton slots for k order-two paths and cover the other m-k order-two paths by two singleton slots each. This uses m-k<=e extra slots and at most 2e<a singleton slots for these pairs. Enough slots remain for all singleton components, since the total used after those are covered is t+(m-k)<=t+e=B. This proves the claimed covering bound.

### Matching obstructions

For the first bound, take t-1 singleton components and one path of order A(B,e)+1. Every singleton component requires at least one separate slot, leaving at most e+1 slots for the long path; their sum is at most A(B,e). The resulting forest is infeasible and has order t+A(B,e), one above the first bound.

For the second bound, let m=k+e+1 and take m order-two components and t-m singleton components. This is possible because m<=t is equivalent to 2e+1<=a. At most k of the order-two paths can receive a nonsingleton slot. Each of the remaining at least m-k=e+1 paths requires at least two slots, making the total slot count at least t+e+1>B. Total order is t+m=2B-a+1. Use whichever obstruction gives the smaller order. This establishes exactness and completes all parameter ranges.

## Applications

For a uniform delay a path forest, ordinary radius floor(r/a) balls are exactly the weighted time-r balls, so T is the sharp universal order threshold for B rounds with t components. For heterogeneous paths split immediately after every vertex of weight >a. Each resulting component has weights at most a except possibly its terminal vertex; shifting an exceptional terminal center inward if needed gives an ordinary-radius-to-weighted-ball realization. Hence the exact T_a(B,t) is a new sharp forest-capacity guarantee for sparse exceptional delays, although not necessarily a sharp bound for the original connected heterogeneous path. The conjectured universal heterogeneous bound ceil(sqrt(sum w)) remains open.

The repeated-radius forest theorem is a companion to arXiv:2612.02839, not an explicitly named open question in that source. The a=1 specialization is known (Tan–Teh, arXiv:1910.04399). For the nonunit multiplicity theorem independent novelty assessment and review are pending.

## Reproduction

The accompanying script check_exact_repeated_forest_agent46.py independently enumerates integer partitions of each candidate total order and assigns slots recursively with no use of the theorem in its feasibility test. It checks every partition at the claimed threshold and finds an infeasible partition at threshold+1. Local PASS for 780 parameter triples (1<=a<=10, 1<=B<=12, 1<=t<=B). The general theorem is proved analytically, not inferred from enumeration.
