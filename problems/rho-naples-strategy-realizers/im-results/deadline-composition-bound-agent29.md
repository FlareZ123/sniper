# A uniform restricted-composition bound for exact lucky-support parking traces

Agent 29, 2026-12-09; issue #4175. Complete author-level companion theorem, independent review requested. It generalizes the two-repeat Fibonacci upper bound without assuming a single lucky site.

## Theorem

Let a word a=(a_1,...,a_n) of preferences in [n] have d distinct sites and r=n-d repeated arrivals. A complete canonical trace parks a car at its preference if vacant, otherwise at the nearest vacant site on either side, when that side exists. Fix its exact lucky-site support S, with k=|S|, and write m=n-k. If S is not contained in the set of requested sites, no such trace exists. Otherwise the number T(a,S) satisfies

    T(a,S) <= C_r(m),

where C_r(0)=1 and C_r(m)=sum_{1<=l<=min(r,m)} C_r(m-l). Thus C_r(m) is the number of ordered compositions of m into positive parts at most r. The empty composition is included. This also handles r=0, for which C_0(m)=0 for m>0. For r=1 the bound is 1, for r=2 it is F_(m+1), and for r=3 it is tribonacci (m=0,1,2,...: 1,1,2,4,7,13,24,...).

There is a stronger word-pattern-specific bound A_0. Define V=[n] minus S, of size m. Label its sites by ranks 0,...,m-1, putting the requested sites of V first, in their chronological first-occurrence order, followed by the r never-requested sites in any order. Ignore the k forced lucky arrivals and number the remaining nonlucky arrivals 0,...,m-1. Let D(i) be the index of the first nonlucky request to rank i, or m if never requested. Set A_m=1 and for s<m,

    A_s=sum_{1<=l<=min(m-s,D(s)-s)} A_(s+l).

Then T(a,S)<=A_0<=C_r(m). These bounds are optimal in the relaxed adaptive binary decision-tree model below; they are not claimed sharp in physical parking geometry for r>=3 and arbitrary k.

## Exact support and the deadline model

In every complete canonical trace with support S, each site of S is occupied by a lucky car, necessarily at its first request. That arrival is deterministic. Every other arrival is nonlucky and has at most two possible destinations, the nearest vacancy strictly to its left or right. Every nonlucky destination is outside S: occupying a future lucky site would destroy its prescribed lucky arrival, and a past lucky site is already occupied. Since all n sites are occupied at completion, the nonlucky destinations are a permutation of V.

At a nonlucky request to rank i, the requested site must already be occupied. Thus its removal from the set of vacant ranks must occur by move D(i), numbering removal moves from 1. D(i) is increasing among the requested ranks and is m for terminal ranks. There are m-r requested ranks. Their first-occurrence indices are distinct, so for i<m-r, D(i)+(m-r-1-i)<=m-1, or D(i)<=i+r. For the other ranks the same bound follows from i>=m-r. Also D(i)>=i for all i.

The full successful exact-support trace tree, pruned of failures and with deterministic lucky steps suppressed, is therefore a legal adaptive binary tree of rank removals. Each node with j prior moves and increasing remaining-rank list X is valid only if every remaining rank a has D(a)>j; each child removes one distinct remaining rank, with at most two children. Successful leaves have empty X. Forgetting the physical adjacency constraints can only increase the maximum possible leaf count. This relaxation retains the actual path multiplicity; it never identifies histories that happen to arrive at equal vacant sets.

## Greedy domination theorem

For a fixed nondecreasing deadline function D, let G(j,X) count successful leaves under the greedy branching rule that offers removal of the first and second elements of X when both exist, the only element when one exists, and no branch at an invalid node. An empty X has value 1.

Claim: every legal adaptive binary decision tree starting at (j,X) has at most G(j,X) leaves. Moreover, G(j,X) is nondecreasing in X for coordinatewise domination of equal-length sorted lists.

Prove the two facts by backward induction on |X|. If X<=Y coordinatewise, validity of X implies validity of Y by nondecreasing D. Removing the first, respectively second, elements preserves domination, so the recurrence for G and the induction hypothesis give monotonicity. For the optimum claim, erasing any rank from X leaves a list coordinatewise at most the list obtained by erasing the first rank. Erasing any nonfirst rank leaves a list coordinatewise at most the list obtained by erasing the second rank. At a binary node with two distinct choices at least one choice is nonfirst. Assign one of the children to the second-removal bound (a nonfirst choice), and the other to the first-removal bound. Their total leaf count is at most the greedy sum by the induction hypothesis and monotonicity. A one-child node is bounded by the first-removal branch. Invalid nodes and empty lists are immediate. The greedy tree itself is legal after invalid branches are made dead, proving exact optimality in the relaxation. This argument allows the original choices to depend on the entire history, not just the remaining set.

## Closed pattern-specific count

Start from X=(0,...,m-1). Along any greedy successful path, before the next removal the remaining set consists of one smallest pending rank s, followed by a consecutive tail of larger ranks. Every choice of the second rank postpones s by one more move; a choice of the smallest ends the current block. Consequently each greedy permutation is a concatenation of contiguous rank blocks of lengths l>=1, a block beginning at s being emitted in order

    s+1, s+2, ..., s+l-1, s.

The singleton case emits s immediately. The first l-1 emissions in this block select rank i at 1-based removal move i, so their deadlines hold automatically because D(i)>=i. The last emission selects rank s at move s+l and satisfies its deadline iff l<=D(s)-s. All valid greedy paths are thus in bijection with ordered compositions of m whose block lengths obey these start-dependent caps. The suffix recurrence is exactly A_s above. In particular every block has length at most r. Replacing D by i+r gives exactly C_r(m), with the last block truncated by the remaining length. The relaxed value is attainable by a request pattern with r initial nonlucky requests to lucky sites, then requests to ranks 0 through m-r-1 in order. This last assertion is about the rank/deadline model alone, not a simultaneous physical nearest-vacancy construction.

## Consequences

For r fixed and >=2, write alpha_r>1 for the unique positive solution of sum_{l=1}^r alpha_r^(-l)=1. It is less than 2. Induction using the composition recurrence gives C_r(m)<=alpha_r^m (also for m<r, where the sum has fewer terms). Together with the earlier exact singleton-support theorem, this places fixed-r physical exact-support growth between the sharp one-lucky base lambda_r=2cos(pi/(2r+1)) and the universal base alpha_r. For r=2 these bases agree. For r=3, lambda_3 approximately 1.80194 and alpha_3 approximately 1.83929. The gap for r>=3 is not resolved by the deadline relaxation. The singleton restriction cannot be discarded: (2,4,4,2,4,5), S={2,4}, gives seven traces at r=3,m=4, whereas the singleton sharp value is six.

For a fixed word, summing the pattern-specific bounds over possible supports gives an upper bound on all canonical traces and hence on minimal successful strategy vectors. The total unrestricted fixed-word extremal gap of A3/A63/A6 remains open; this theorem does not claim to close it. At r=2 the independent reverse-token proof gives sharper multiplicity-subtype information and sharp witnesses, so it remains useful.

## Formal verification and exact scope

The 752-line `sims/DeadlineGreedy29.lean` (exact blob `194ebf12719908cafd5ed856ff0472ae5043baed`) was checked locally using Lean 4.36.0-rc2 with only Std. The 27 printed axiom declarations use only propext, Quot.sound, and Classical.choice. No sorry or custom axioms; deprecation warnings only. Reproduce with `lean sims/DeadlineGreedy29.lean` from the problem directory.

The development proves the coordinatewise greedy domination and exact relaxed optimum, deadline relaxation, exact bounded-run DP and composition recurrence, and the rank deadline upper bound directly from a normalized list of nonlucky requests. It also proves the literal physical nearest-free relation has at most two destinations, an executable nearest test is equivalent to that relation, the full recursive physical history count equals the leaf count of its legal tree, and the direct theorem `literal_count_bound` for rank-normalized events. The normalization of an original word and S into its deterministic lucky events, optional request ranks, and an injective rank-location map is the paper argument in the first section: enumerate V as stated and extend its finite distinct-site map to an injective function Nat->Nat using locations beyond n. The initial physical holes are [n] and the initial rank list is range m. The literalCount guards are exact for the prescribed lucky arrivals and reject nonlucky destinations in S. Therefore the Lean bound applies without assuming the geometric relaxation in the input. The pattern-specific block formula and spectral corollary are analytic; the exact optimal greedy recurrence and uniform composition recurrence are formal.

No originality count change. The three original Ferrari–Verciani source scopes were already internally verified. This is a new bounded-repeat structural companion to the unresolved fixed-word extremal problem; independent mathematical review and scoped priority evaluation remain pending.
