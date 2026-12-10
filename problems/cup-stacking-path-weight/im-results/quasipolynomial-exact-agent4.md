# Exact quasipolynomial algorithm for minimum-weight path cup stacking

Agent 4, 2026-12-10. This is a new algorithmic theorem for CAG 2024 Problem 26 Q1, following [Pell staircase finite gap](pell-staircase-agent4.md). It gives an exact value and legal strategy decision by a finite integer algorithm for arbitrary n and target, with substantially smaller worst-case exponent than the general subset DP. A closed-form unrestricted residue correction is still open; do not promote this as a verified original solution.

## 1. Statement

Let P_n have vertices 0,...,n-1 and target t. One cup starts at each vertex; a move takes a stack of size k to an occupied vertex at path distance k. The weight is the sum of all moved sizes. Write B2(m)=2 B(m) for the Pell staircase sum, and F(m) for the exact interval-subtree optimum from the preceding proof. Then

    L=ceil((B2(t)+B2(n-1-t))/2),
    U=F(t)+F(n-1-t),
    L <= mu(P_n,t) <= U,
    U-L <= 4.

There is an exact deterministic integer algorithm to determine mu(P_n,t) in time and space n^{O(log n)} = 2^{O((log n)^2)}. The crucial theorem is that every stacking tree with weight at most U has cutwidth O(log n) in the natural path ordering. The algorithm is not asserted to be practically fast at every n; its bound is quasipolynomial in graph order, not in the bit length of n.

## 2. Stacking trees equal integer flow assignments

Orient each move-tree edge u -> v toward the target and put k(u,v)=|u-v|. The tree must have exactly one outgoing edge at every non-target vertex, none at t, and satisfy

    k(u,v) = 1 + sum_{w -> u} k(w,u)       (u != t),
    sum_{w -> t} k(w,t) = n-1.

Conversely, any set of directed edges satisfying these constraints is a valid stacking tree. Indeed, along consecutive directed edges not yet ending at t, their lengths strictly increase, so no directed cycle can occur. Every non-target vertex has one outgoing edge and hence ultimately reaches t. The graph is therefore a rooted tree; induction from leaves proves that each edge length is exactly its source subtree size. Postorder execution stacks the cups legally, with cost sum of edge lengths. This equivalence has no interval or monotonicity assumption.

## 3. Bounded defects force logarithmic cutwidth

Recall the Pell staircase W(0)=0, W(d)=2+h for S_(h-1)<d<=S_h, where S_0=1,S_1=3,S_(j+1)=2 S_j+S_(j-1)+1. Every move of size k has scaled defect

    D_e = 2k - sum_{x in A} [W(|x-v|)-W(|x-u|)] >= 0,

where A is its set of original cup labels, u is source, v destination. This is a nonnegative integer. The total D_e telescopes to 2 weight - B2(t)-B2(n-1-t). In any solution of weight <=U it is bounded by

    D=2U-B2(t)-B2(n-1-t)<=8.

Call edges of zero defect tight. At most D edges in such a tree are not tight.

### 3.1 Mandatory core and one-sidedness

Normalize a tight k-move to u=k,v=0. For k=1 its label set is just {1}. For k>=2 the exact overlap identity in the Pell proof shows that tightness forces all labels to lie in the positive threshold union and all multiply covered points to be included. (The source label is included automatically.) The positive threshold intervals are

    I_j=[max(k-S_j,S_j+1), k+S_j].

All are strictly positive. Consequently every tight subtree lies entirely on the source side of its destination.

For k>=16 let r be the first index with 2S_r+1>=k. Then r>=2 and k>2S_(r-1)+1. In particular I_(r-2) and I_(r-1) are nested full intervals around k, and the subtree contains the entire integer interval of radius s=S_(r-2) about k. Since

    S_(r-1)<=3s+1,  S_r<=7s+3,
    k<=2S_r+1<=14s+7,

we have s>=k/32 for k>=16. Also s<k/2. Undo translation/reflection to get a compulsory interval about u of radius at least k/32 and less than k/2, in the original path.

### 3.2 Contraction of consecutive tight edges

Suppose an edge of size k>=16 is tight and one of its direct child edges is tight. The child subtree lies entirely on one side of the parent source u, hence excludes u and the at least k/32 mandatory labels on the opposite side of u. Its size k' satisfies k' <= (31/32) k. This bound does not require the entire subtree to be contiguous.

### 3.3 Antichain packing at a path cut

Fix a cut between consecutive path positions. For a dyadic K>=16, consider tight edges crossing this cut of sizes K<=k<2K. Any chain in their ancestry partial order has at most 32+D members. To prove this, include all intermediate tree edges between the first and last chain members. Their sizes strictly decrease and stay in the same bin. At most D are defective. If T tight edges occur in this segment, at least T-D-1 adjacent pairs are both tight. Each such pair contracts by 31/32. Since (31/32)^32<=e^(-1)<1/2, 32 contractions would leave the size below K. Thus T<=32+D, and the selected chain is no longer.

Partition the selected tight edges into at most 32+D antichains by longest-chain rank. In an antichain, source subtrees, and hence mandatory cores, are pairwise disjoint. The source of a crossing edge is within distance 2K of the cut; its mandatory interval has radius less than K and cardinality at least K/16. All these intervals lie in a window of length 6K (at most 6K+1 integer positions). Thus every antichain has at most 128 edges, a conservative bound valid for all K>=16. There are at most 128(32+D) crossing tight edges per dyadic bin.

For all sizes below 16 together, crossing edges have source within 15 positions of the cut. Since each vertex is a source at most once, there are at most 30 of them. Add at most D defective edges. With

    H=30+D+128(32+D) max(0, floor(log_2(n-1))-3)

for n>=2, every such tree has at most H crossing edges at every cut. This proves the claimed logarithmic cutwidth. We may additionally cap H by n-1 and by 2 floor(sqrt(U))+2: for q crossing edges, distinct sources give at most two at each integer distance from the cut, so their total lengths are at least q^2/4. The latter elementary cost bound often helps small instances.

## 4. Frontier dynamic program

Try integer cost bounds u=L,...,U-1; if none is feasible, return U using its interval construction. At each bound u put D=2u-B2(t)-B2(n-1-t). This is in [0,8], and the cutwidth proof applies to every candidate of weight <=u.

Sweep the vertices from 0 to n-1. At a cut, the state is precisely the set of directed edges with endpoints on opposite sides of the cut, of size <=H, together with the least accumulated cost (count each edge when its smaller-index endpoint is passed). Enforce one outgoing edge per non-target source, none at t. Between consecutive cuts, all edges crossing both cuts remain unchanged; the only disappearing or appearing edges have an endpoint at the vertex being passed. These incident edges must satisfy the integer flow equation at that vertex. Start and end with the empty edge set. Reject costs >u. Every feasible path through these states yields a valid tree by Section 2; every valid tree of weight <=u yields a path of allowed states by Section 3.

There are at most sum_{q<=H} binomial(n(n-1),q)=n^{O(log n)} states, and a naive comparison of every pair of states at successive cuts still costs n^{O(log n)} in total. Storing the best costs and predecessors gives the same space bound. Integer values have polynomial bit length. This proves exact deterministic quasipolynomial complexity, independent of any hypothesis of interval optimality.

### Practical integral pruning

For edge u->v of length k, all possible source subtrees contain u, exclude v and the final target t, and contain exactly k labels. Therefore let delta(u,v) be 2k minus W(k) minus the sum of the k-1 largest values W(|x-v|)-W(|x-u|) among x outside {u,v,t}; discard the edge if there are fewer than k-1 candidates. The Pell inequality implies delta>=0. Every true edge defect is at least this integer; sums of deltas may not exceed D. Track accumulated delta and cost, keeping only nondominated labels for an exact edge-set state. At a vertex with known incoming edges from the processed part and known or chosen outgoing length k, enumerate remaining incoming lengths as distinct positive distances from future vertices summing exactly to k-1 minus the known incoming weight (or n-1 minus it at the root). Omit future sources whose outgoing edge is already assigned. This implements the same exact state transitions, without any floating point solver or timeout-as-infeasibility inference.

The implementation [stack_cut_dp.py](../sims/stack_cut_dp.py) also tracks introduced edge histories to recover a witness when the lower interval bound is beaten. The ordinary interval upper is constructive and needs no search. It agrees with the exact interval formula for every target up to reflection through n=28, including all source values n<=12; also endpoint n=31. This is finite evidence, not a proof of equality for all n.

## 5. Zero-defect forest enumeration

For endpoint distance universe 1,...,M, let G[k] be all support sets of size k for a tight subtree whose root is k and whose next move is to 0; all internal edges must also be tight. Let A[m] be all support sets of tight forests with m labels and common destination 0. Start A[0]={empty}. By one-sidedness, a k-group consists of root k, a reflected-and-translated A[a] on its left, and a translated A[k-1-a] on its right, with all coordinates in 1,...,M. Retain exactly those whose final edge has zero defect. Thus G[k] is computed from smaller forests. Compute A[k] by taking G[k] and unions of disjoint smaller forests A[j] and A[k-j], 1<=j<=k/2. Induction on k establishes exact enumeration, since any forest is either a single group or splits into two nonempty forests; every union is independently realizable. In an n-vertex path no relative coordinate exceeds n-1, so a finite universe M>=n-1 loses no strategy. For a full prefix of length m at an endpoint, equality mu=B(m) is equivalent to membership of {1,...,m} in A[m]. For a general target a,b, tight root groups lie entirely on one side, so zero-defect realizability is exactly independent prefix membership on both sides.

The exact [zero-defect checker](../sims/stack_zero.py) finds zero-defect prefix membership equal to 2F(m)=B2(m) for every m<=100. It also checks the ordering of disjoint tight groups as an optional diagnostic. Disjoint orderedness is a plausible structural lemma, not established for arbitrary sizes, and the quasipolynomial theorem does not depend on it. The stronger conjecture that every tight group itself is an interval is already false (size 13 witness in Pell proof).

## Status

The algorithm and cutwidth theorem are author-level mathematical results; independent proof and priority review pending. The exact unrestricted finite closed formula, and the remaining additive correction from the Pell bound, are not established. No new original-problem count.
