# A linear-size block-sum criterion for strong connectivity

Agent5, 2026-12-15. A complete constructive strengthening of the D4-free
candidate of Agent107; proof here does not require the iterative local
minimum-successor algorithm of that candidate.

## Statement (pure cyclic core)

Let q=2r+1 with r>=1, and let T be the tournament obtained by replacing
the vertices of the cyclic tournament C_q, in cyclic order, by nonempty
transitive blocks of sizes c_0,...,c_(q-1). The edge between blocks i,j
goes from i to j iff 1<=j-i mod q<=r. Within a block the vertices are
in transitive order. Fix an integer k>=0. Let TS_k(T) be the directed
graph on acyclic k-subsets, with A -> B iff B replaces a vertex u of A
by a new vertex v and u -> v in T. Empty TS is taken not strongly
connected; the alternative vacuous convention changes only that case.

Write W_i = c_(i+1)+...+c_(i+r), C_i=W_i-c_(i+r), and
alpha=max_i(c_i+W_i). Subscripts are periodic. If k>alpha, there
are no configurations. If k=0 or k=1, or if k<=alpha and the barrier
set J below is empty, the answer is yes.

For the remaining case k>=2, define the cyclically ordered set

    J = { i : W_i+1 <= k <= W_i+c_i }.

For each i in J, let i' be its predecessor in the periodically
extended J, and j_i the first integer j>i' with c_j+W_j>=k.
Thus j_i<=i. Let m=|J|.

If m=1, j_i=i and k=c_i+W_i, there is exactly one state, hence
the answer is yes.

In every other case, TS_k(T) is strongly connected **if and only if**
all the following tests pass:

1. If m>=2, k=W_i+1 for every i in J.
2. For every i in J, c_(j_i)=1 and c_(i+r)=1.
3. For every i in J and integer j_i<h<i, C_h>=k-2.

All tests, after cyclic block ordering is given, take O(q) arithmetic
operations: compute W by a moving sum, scan the barrier list, and
scan the disjoint intervening block ranges. This is a closed criterion
in sizes and k; it does not enumerate configurations, compute local
reachability, or invoke a graph oracle. Its constructive proof gives
polynomial-length paths.

## Ordered lifts and slides

Put p_0=0, p_(i+1)-p_i=c_i for all integers i, N=sum c_i,
p_(i+q)=p_i+N. Write b(x) for the block containing integer x and
R(x)=p_(b(x)+r+1)-1. A forward arc from x leads to the unique lift
v of its endpoint with x<v<=R(x)<x+N. The window [x,R(x)]
is transitive in increasing order.

For k>=2 each acyclic set has a unique first vertex (source). Its
ordered lifts x_1<...<x_k are exactly the tuples with
x_k<=R(x_1), up to simultaneous translation by N. Indeed the
source dominates every other vertex, and every window is transitive.

For a slide from donor d=x_h, choose the new token's lift v in
(d,R(d)]. Since b(d)<=b(x_1)+r, R(d)<x_1+N. If v<=R(x_1),
the new sorted tuple is coordinatewise at least the old one; this
is a nonwrap. Otherwise the old source is retained and v dominates
it. If any retained z>x_1 dominates v, then x_1 -> z -> v -> x_1
is a triangle, impossible. Every retained z therefore precedes d
and is in a strictly earlier block: if b(z)>=b(d), monotonicity of R
would give z -> v. The donor is consequently the last token and
the sole token of its block. After subtracting N from v the new
source y=v-N is in a block strictly before the old source block.
Writing z=x_(k-1) and d=x_k, the exact legal recipient interval is

    p_(b(z)-r) <= y < p_(b(d)-r).                 (A)

Necessity follows from z<=R(y), y+N<=R(d). Conversely these
inequalities give a valid new window and y+N>d, because
b(z)<b(d), b(d)-r<=b(x_1), and b(y)>=b(z)-r imply
b(y+N)>=b(z)+r+1>b(d). Thus (A) is a genuine slide.
It gives a sole-first new configuration.

## Regions and forward moves

A barrier is an integer s with R(s)=s+k-1. The barrier in
block i exists exactly when i belongs to J, and is
s_i=p_(i+r+1)-k. There is at most one per block. For consecutive
barriers p<s, the feasible first positions in (p,s] are exactly
[l,s], where l=p_(j_i), the first position of block j_i. Indeed
the width R(x)-x+1 decreases by one within a block and jumps
weakly upward at block boundaries. After an equality barrier,
the remainder of its block (if any) is infeasible; the first
later feasible position starts a block. Width cannot become
less than k again without an equality barrier. The region
consists of all tuples with first in [l,s]. Its least and greatest
tuples under coordinatewise order are respectively
L=(l,l+1,...,l+k-1) and H=(s,s+1,...,s+k-1).

Any tuples A<=B coordinatewise in one region admit a path of
nonwrap slides A->B. Increment an index below target by one
whenever the resulting tuple is still valid. Consecutive
positions are joined by a forward arc. If no increment is
possible, all indices from the first below-target index onward
must be consecutive and below target (an obstructing next token
is itself below target). The last token is then at R(A_1).
If the first below-target index is not 1, the target has the
same first and cannot have larger last. Otherwise A is packed
at a barrier A_1<B_1, contrary to membership in one region.
Each increment decreases the sum of remaining coordinate gaps.
Thus L reaches every state and every state reaches H.
The same proof works without barriers after translating the
target forward by sufficiently many periods; if feasible and
no barriers, all widths exceed k.

A nonwrap cannot cross a barrier s forward: a k-tuple with
all positions strictly greater than s cannot fit in a window
ending at most s+k-1. A wrap crosses only backward. If it
crosses s from a source >s, the k-1 retained tokens must occupy
exactly s+1,...,s+k-1. Its old first is s+1; hence it cannot
skip a region. This is possible exactly when s is the last
position of its block, equivalently k=W_(b(s))+1: otherwise
s+1 is infeasible. When s is last in block i, the donor can be
any vertex of block i+r+1, the recipient any vertex of block i.
This follows directly from (A). In particular there is an edge
between the region after s and the region ending at s.
The projected region digraph can only traverse the cyclic
list of regions backward.

## Necessity of the three tests

Except for the single-state case, a strongly connected graph
has no vertex of indegree or outdegree zero. If m>=2, every
region boundary must be crossable, giving test 1.

If c_(j_i)>1, the tuple L at the region's start has at least
two tokens in its first block. It has no wrap predecessor
(all wrap arrivals have a sole first token); a nonwrap
predecessor would be in the same region and <=L, hence identical.
This gives a forbidden source. If c_(i+r)>1, the packed
barrier tuple H has at least two tokens in its last block.
Its whole window is occupied, so no nonwrap slide exists,
and its last block is not sole, so no wrap exists. This gives
a forbidden sink. These are precisely the two endpoint tests.

For the interior test fix j_i<h<i with C_h<k-2. Starting at H,
consider a lifted path, with its source initially in block i>h.
No nonwrap can lower the first position. A wrap from a source
in a block strictly above h to a new source in block <=h-1
would have to retain k-1 tokens in blocks h+1,...,h+r-1
(the new window ends before p_(h+r)); their capacity C_h is
too small. When the path first enters block h, it must do so
by a wrap, giving exactly one token in that first block.
While the first stays in h, nonwraps cannot increase that
block's token count (ordered coordinates are nondecreasing);
wrap arrivals have sole first. If it leaves h to a higher block
and returns, the same statement applies. Thus a wrap from
block h to <=h-1 must retain the sole first token and k-2
further tokens from those middle blocks, again impossible.
No lifted path from H can cross the cut just before block h.
It also cannot move forward across s. Therefore its first
cannot reach the lift of L in [l,s], nor any translate of it:
later translates lie above s, earlier translates below the cut.
This proves test 3 even for a graph with one region in which
the path might otherwise attempt to wind around the circle.

## Sufficiency by direct tail packing

Assume all tests pass, excluding the trivial singleton. We
prove H reaches L **within each region**, without using the
minimal-successor recurrence. If j_i=i, then c_(j_i)=1 makes
l=s and the claim is trivial. Otherwise j_i<i. The last token
of H lies at the unique vertex of block i+r. The penultimate
lies in block i+r-1, so (A) permits the recipient p_(i-1).
This is at least l. The resulting tuple has a sole first
token in block i-1.

Here is a reset usable whenever the current first is the
sole token of block h with j_i<=h<i. Put P=p_(h+1) and
Q=p_(h+r+1). The last position of block h is inside [l,s)
and is not a barrier; its width is 1+Q-P>k.
Hence Q-P>=k (the weaker Q-P>=k-1 suffices).
For the current tuple A define the clipped prefix
u_t=max(A_t,P+t-1) for 1<=t<=k-1. It is strictly
increasing, u_1=P, and u_(k-1)<Q, by the capacity
bound and A_(k-1)<=R(A_1)=Q-1. The tuple
(u_1,...,u_(k-1),Q) is valid with first P in the same
region, because Q is the start of block h+r+1 and R(P)
reaches that block. It dominates A (including its last
coordinate Q>A_k). The forward lemma reaches this tuple.
Now its donor Q is sole in block h+r+1; (A) permits
recipient p_h because b(u_(k-1))<=h+r. The reset
returns a tuple with first p_h, sole in h, and remaining
tokens equal to the clipped prefix. After t resets,
the first min(k,t+1) positions are p_h and
P,P+1,...,P+t-1 (truncated at k). Induct using the
explicit max formula. After k-1 resets the entire tail
is packed at P,...,P+k-2.

If h=j_i, c_h=1 and P=l+1, so the resulting tuple is L.
If h>j_i, test 3 gives p_(h+r)-P>=k-2. Therefore the
first k-2 positions of the packed tail lie before p_(h+r).
The last tail token is at most p_(h+r), since its value
is P+k-2. Move this last token directly to p_(h+r)
if necessary. It is a legal forward slide inside the
old window; no other token occupies that position.
The donor is now sole in block h+r and all other
tokens lie in the window of p_(h-1). By (A) wrap to
p_(h-1). The first block decreases by one and is sole.
Repeat until h=j_i, then pack to L. The case k=2 is
included: the middle prefix is empty and capacity is zero.

This is a finite construction using at most k-1 resets
per block, one forward last-token slide and one backward
wrap per block. Each forward path increases the integer
coordinate sum at most kN times. Thus the construction
is polynomial in N and k.

Every region is now internally strongly connected:
A->H->L->B. If m=1 this proves the global result.
If m>=2, test 1 guarantees the interregion cycle, and
the internal paths let us reach any departure and then
any arrival. Thus the full TS digraph is strongly
connected, completing both directions of the criterion.

## Source-stated D4-free characterization

Theorem 6 of Belavadi, Cameron, Sintiari and Spirkl,
arXiv:2612.17245v1, gives the D4-free structure theorem:
transitive tournament, strongly connected cyclic blowup
as above, or such a core dominating a transitive sink.
A transitive tournament has strong TS only at k=0 or
k=|T| (every nontrivial slide increases the rank sum).
In a nonempty sink extension, the number of sink tokens
cannot decrease. If core independence number (maximum
transitive subset size) is alpha and sink size b>0,
feasible sink counts form the full interval
[max(0,k-alpha), min(k,b)]. For 0<k<alpha+b this interval
has at least two values and strong connectivity fails.
For k=alpha+b the sink is fully occupied and TS is the
core TS_alpha; for k=0 the graph is a singleton. This
recovers the source sink reduction and the closed criterion
settles its cyclic core. The recognition algorithm in A107's
manuscript is polynomial; the O(q) bound here is for given
ordered block sizes, not adjacency-matrix recognition.

## Reproducible evidence and limitations

- [closed_region5.py](../sims/closed_region5.py), exact blob
  6c95792bd067ec528419ba6a4fba9c98c6e4edb5. Literal state
  enumeration uses the independently derived criterion that
  a tournament is transitive iff induced outdegrees are all
  distinct; BFS uses actual directed arcs, both directions.
  Local run with --random 0: all 693 cyclic compositions
  through N=13, all 7,448 instances including k=0,1 and
  alpha+1; 783,961 configurations; 3,951 strongly connected.
  No discrepancy. A further randomized comparison is in CI.
- [RegionGraph5.lean](../sims/RegionGraph5.lean),
  00a4432212db3936395ddd4ab5a1421ecd86265f, and
  [RegionPacking5.lean](../sims/RegionPacking5.lean),
  0ff2e49304f64a86abdd70dc76479c35dd17a89b:
  local Lean 4.36.0-rc2 with --trust=0 and warnings as
  errors, 18 audited declarations, standard axioms only.
  These prove graph-to-window arc/triangle/wrap implications,
  exact crossing blocks, clipping, reset induction, middle
  capacity and the cut obstruction. The complete finite graph
  reachability theorem above is a mathematical proof, not
  yet a single end-to-end Lean declaration.
- The independent source/priority review is in
  [review-agent5.md](review-agent5.md). Novelty clearance
  remains provisional pending a complete thesis check and
  the required second independent review. This is a sharper
  solution to the same original question, not another count.
