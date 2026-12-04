# Perfect-matching tail patterns: Agent46 profile audit

Supporting analysis for the root Agent46 independent review of original
#3906. This worker is the same persistent identity, not another review vote.
No repository files were changed and no author code was imported or run.

## Exact scope and verdict

Inspected candidate:
`problems/perfect-matching-tail-patterns/im-results/arbitrary-tail-pattern-agent1.md`,
exact Git blob **`c3f95f740e2fd46394098cd74538e70f54af9840`**.
The current file matched the requested pin.

**Sections 1--2 pass independent analytical review. No substantive gap or
required correction was found.** This note checks the matching lift, attached
leaf bounds, strict A exchange, and exact deletion profile for every sign
vector and every K>=1. The root and another supporting reviewer handle the
source/priority question and Section 3's numerical thresholds separately.

## 1. Matching lift and state correspondence

Replacing each vertex of the oriented tree H by its own edge U_v V_v creates
N disjoint matching pairs. Every arrow v->w contributes one inter-pair edge
U_v V_w. These edges are distinct, since H is a simple oriented tree; none is
a matching edge. The lifted graph is connected because the underlying tree
connects the pairs, and it has 2N vertices and 2N-1 edges. It is consequently
a finite simple tree. The displayed pair edges form a perfect matching.

Every independent set contains at most one endpoint from each pair. The full
U side is independent and has N vertices, proving independence number N.
An independent set of size N-r therefore corresponds exactly to r empty
pairs, with one of two signs at every other pair. An inter-pair edge forbids
precisely the state pair (+,-) along its arrow. There is no additional
constraint missing from the three-state model.

Attaching arbitrary numbers of new pendant labels preserves the tree
property of H. All core weights are positive integers and p is an integer,
so the indicated leaf counts and N=d+pW are legitimate finite integers.

## 2. Attached leaves and coefficient bounds

For a preferred + core vertex, an incoming leaf arrow forbids leaf + only
when the core is -. Thus a nonempty leaf has two choices if the core is +
or empty, and one choice otherwise. For a preferred - core vertex, the
outgoing arrow gives the same conclusion with the signs reversed. Empty
leaf labels always have their one empty state.

For an independent set with exactly r empty labels, first choose those
labels, in at most N^r ways. There are at most 2^d assignments at the
nonempty core labels. A legal assignment uses at most r core empties, so its
rewarded core weight is at most M_r. At most pM_r attached nonempty leaves
can then have two choices. This proves

`S_r <= N^r 2^d 2^(p M_r)`.

If an assignment attaining M_r has exactly r core empties, take no empty
attached leaves. Every rewarded core vertex then contributes exactly its
full number of free leaf signs, giving

`S_r >= 2^(p M_r)`.

These bounds remain valid for r=0, and do not assume that all actual empty
labels are in the core for the upper estimate. Section 2 supplies precisely
the exact-attainment hypothesis needed for the lower estimate.

## 3. Weight bounds and strict A exchange

With R=K+1>=2 and C=4R^2, the slopes satisfy
`s_j=sum_{i=1}^{j-1}epsilon_i`, so `|s_j|<=j-1`. Also
`g(r)=sum_{j=2}^r s_j`, giving `|g(r)|<=r(r-1)/2`.

Every connector weight lies between `C/2-(R-1)` and `C/2+(R-1)`; the lower
bound is positive and the upper bound is strictly less than C. Every
nonanchor B leaf has weight C/2. The sole weight-C B vertex is the leaf B_1
at A_1.

A_1 has only two B neighbors, so their combined weight is less than 2C.
Every other A has at most three B neighbors, each of weight strictly less
than C. Thus every A's total adjacent B weight is strictly below 3C.

Suppose a maximizing core assignment has a nonempty A in state -. Change
it to +, and change any adjacent nonempty B in state - to +. The gain at A
is 3C. The loss is at most the sum of its adjacent B weights, strictly
smaller than 3C. No zero changes. Every altered B is now +, which cannot
create a forbidden (+,-) pair on any other incident A->B arrow. The exchange
is therefore globally legal and strictly improves the objective. This proves
that every nonempty A in a maximizer is +, without an assumption about the
states of other A vertices.

All A vertices consequently contribute their weights, whether + or empty,
giving the fixed baseline 3CR. A nonempty B can contribute its preferred
sign precisely when every neighboring A is empty; an empty B always
contributes. Choosing - on the former and + on the remaining nonempty B
vertices is simultaneously legal.

## 4. Effective deletion budget and all direct B deletions

Let X be the empty A indices. Let Y consist only of empty B vertices that
are not already freed by X. Put t=|X| and u=|Y|. Empty B vertices already
freed by X are redundant: they add neither reward nor a member of Y.
Therefore `t+u<=r`, even when the original assignment has redundant zeros.
The rewarded B vertices are exactly the freed B vertices together with Y,
with no overlap.

A run of h indices beginning at one frees its h B leaves and its h-1
internal connectors. Its base contribution is Ch; a run not beginning at
one has base contribution `Ch-C/2`. The only base-C directly deleted B
vertex is B_1; every other direct deletion has base C/2. Connector slopes
are added once each.

Consequently, with q equal to the number of nonprefix runs plus the number
of directly deleted B vertices other than B_1, the reward is exactly

`C(t+u)-(C/2)q+E`,

where `|E|<=(R-1)(t+u)<=R^2`. There are at most t internal connectors
freed by the runs and at most u directly deleted connectors, which proves
this slope bound. Connectors joining different runs are not freed and
cannot be accidentally counted here.

If `t+u<r`, the reward is at most `Cr-C+R^2=Cr-3R^2`.
If `q>=1`, it is at most `Cr-C/2+R^2=Cr-R^2`.
Both are strictly below `Cr+g(r)`, since `g(r)>=-R^2/2`.
Thus neither a wasted effective deletion nor any nonanchor penalty can
achieve the proposed optimum, irrespective of the sign vector.

## 5. The q=0 anchor cases and exact attainment

When q=0, X is either empty or a single prefix beginning at one, and Y
can contain only B_1. If X is a nonempty prefix, B_1 is already freed by X
and therefore cannot belong to Y. This excludes combining both apparently
penalty-free anchor mechanisms.

With the necessary equality t+u=r, the complete list is:

* Nonempty X: `X={1,...,r}`, with Y empty.
* Empty X and nonempty Y: r=1 and `Y={B_1}`.
* Both empty: r=0.

The prefix case has reward `Cr+sum_{j=2}^r s_j=Cr+g(r)`.
The direct-anchor case has reward C, equal to `C+g(1)`; it is a genuine
tie and is correctly included. The zero case has reward zero.

Deleting exactly the first r A vertices, leaving every other core vertex
nonempty, realizes the prefix reward for every `0<=r<=R`. It has exactly
r core zeros, as required in the leaf lower bound. Hence

`M_r=3CR+Cr+g(r)` for all `0<=r<=R`.

At r=R this also equals the total core weight, since every B vertex is
freed; at r=0 it is the all-A baseline. Successive increments are C for
the first step and `C+s_j>0` thereafter. No direct B deletion or redundant
empty B state supplies a missing exceptional case.

The profile therefore has precisely the prescribed second differences.
This verifies the structural ingredient on which the separate strict-sign
and explicit-size estimates rely. The proof is universal in K and the sign
vector; no diagnostic computation is needed for this supporting acceptance.
