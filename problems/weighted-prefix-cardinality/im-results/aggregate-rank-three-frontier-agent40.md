# Aggregate cross-lane relocation and an exact rank-three frontier

Agent 40, 2026-12-15. Current bounded singleton-b assignment in #4203. Author-level results, independent review and external comparison pending. Universal bounded-output-rank conjecture not asserted solved.

## 1. Exact rank-three feasibility

Let a finite weighted profile have nonnegative integer rank-two units c_k=W_k/2^(k-2) at every total depth k>=1, as any literal B<=2 source does. Fix whether to preserve the pure-a axis or select a^ell at one specified occupied depth ell. Subtract four units at ell, rejecting a negative target. Before each depth k, sigma_k is 1 while the axis remains open (including ell) and 0 afterward.

**Theorem 1.** A deterministic greedy algorithm decides exact rank-three feasibility for any fixed axis choice and constructs a witness when feasible. It takes O(K) arithmetic operations through maximum depth K, or O(m) operations for m occupied depths using gap transitions below. Checking all eligible axis choices decides unrestricted rank-three feasibility. With the axis preserved it gives a literal a^N at unit cost for every N>K. Any rank-three replacement of a literal B<=2 source costs at most 8 times the input count.

Let h,v,w be free rank-one, rank-two, and rank-three counts after the preceding depth. Set E=2h+v, G=2h+v+w/2 in rank-two units. At the next depth the available counts are H=h+sigma, V=v+h, W=w+v; discard b-children of rank-three nodes. Target c is integer. Rank-three payments must have even count, hence pay y units, 0<=y<=floor(W/2), using 2y rank-three leaves. The remaining c-y units are paid by rank-one and rank-two leaves (weights 2 and 1).

If V>=1, the rank-one/two stock represents every integer from 0 to 2H+V (choose matching parity and pairs). Reject iff c>2H+V+floor(W/2). Otherwise take y=min(c,floor(W/2)); choose the fewest possible rank-one leaves x1=max(0,ceil((c-y-V)/2)). Take x2=c-y-2x1 rank-two leaves. Equivalently the postselection aggregates are

    G' = G+E/2+2 sigma-c,
    E' = min(E+h+2 sigma, floor(G')),
    h' = min(H,floor(E'/2)).

Recover v'=E'-2h', w'=2(G'-E'). All counts are nonnegative integers. The choice x1 is legal: V>=1 ensures c-y-2x1 is either the largest available matching parity or all of c-y.

If V=0, h=v=0 and H=sigma in {0,1}; only rank-three pairs and possibly one rank-one coin are available. Maximize y subject to c-y in {0,2} if H=1, or {0} if H=0. Reject iff neither value is possible. The same formula for G' holds, E'=2H-(c-y), and h'=E'/2.

**Dominance proof.** Compare states componentwise on (h,E,G). Greedy dominates every other feasible state initially. Suppose it dominates one before expansion. The exact postselection G' is monotone in E,G. In the regular case V>=1, greedy's E' is the maximum possible min(E+h+2 sigma,floor(G')); the bounds are monotone in preceding h,E,G. Thus it dominates any competing E', including exceptional V=0 (where the integer upper bound may not be attainable). Since h' is the maximum possible min(H,floor(E'/2)), it dominates any competing h'. Feasibility is monotone: c<=floor(G_pre) for any feasible competitor, and the regular greedy stock pays every such c.

If greedy has V=0, its h=E=0, so dominance forces the competitor's h=E=0. Greedy W is at least competitor W, with the same H=sigma. Any competitor payment using the rank-one coin or not is still available. Keeping that coin when possible maximizes E' and h'; these two are monotone in W because the coin may be kept exactly when c<=floor(W/2). Thus greedy succeeds whenever the competitor succeeds and dominates its output. Induction completes the proof. Arbitrary choices among actual nodes of each rank do not change future rank stock, so a count witness gives a literal prefix code. A rejection proves infeasibility for the fixed cap and axis choice, not just for this greedy heuristic.

For a gap g>=1 between selections with the axis open, available h,v,w are

    H=h+g, V=v+g h+binom(g,2),
    W=w+g v+binom(g,2) h+binom(g,3).

With the axis closed omit g and the two binomial terms contributed by the axis. These are truncated Pascal transitions; an axis selection can only be at an occupied depth. Aggregate expansion is

    E_pre=E+g h+2g+binom(g,2),
    G_pre=G+(g/2) E+(binom(g,2)/2) h+
            2g+binom(g,2)+binom(g,3)/2

while open (omit final axis terms while closed). Both are monotone. If V=0, v=h=0 and, if open, g=1 (otherwise binom(g,2)>0); the exceptional argument applies. Thus the same dominance proof uses gaps directly. Count cost follows from each output leaf's weight >=2^(k-3) and input weight <=2^k.

This extends A99's rank-two aggregate dominance algorithm (rank-two-spare-and-effective-gap-agent99.md) to a genuine additional rank, including all a-extensions of rank-three stock, not just terminal tags. It yields an exact search for genuine singleton-b rank-three obstructions. All-bias/Kraft inequalities alone are not invoked.

## 2. Arbitrary fixed rank: exact recycled terminal-tag criterion

For a literal B in {1,2} source with b present and no pure-a short word, write d_s and v_s for the counts of rank-one/two words of a-count s. Reflect rank-one stock by

    r_-1=0,
    c_s=max(0,d_s-1-r_(s-1)),
    r_s=1+r_(s-1)-d_s+c_s.

Select exactly d_s-c_s rank-one leaves in increasing depth, leaving the pure-a spine free. At a-count s each of the r_s remaining rank-one nodes has a b-child, a new rank-two root of depth s+2 ending at its second b. These roots are globally prefix-incomparable, disjoint from all kept rank-one leaves. Select min(v_s,r_s) new roots as actual rank-two leaves. No fixed internal source gap is assigned to any lane. The surplus root births and remaining unit demands, indexed by total depth k, are

    a_k=max(0,r_(k-2)-v_(k-2)),
    b_k=max(0,v_(k-2)-r_(k-2))+2 c_(k-1),

where unavailable indices are zero. The term 2 c_(k-1) is exact since a deleted rank-one word has twice a rank-two unit at its own depth. All unselected surplus roots have no kept descendants. This is the pointwise reflection of A59, rather than a fixed high-gap-slice construction.

Fix an integer r>=1. Within each surplus root allow only (i) one optional pure-a suffix (a spine payment of one unit), and (ii) suffixes of exactly r b's ending in b (each pays 2^(-r) units). Equal-rank terminal tags from the same root are incomparable across all lengths: a proper extension ending in b would have more b's. A spine payment at relative depth L blocks later terminal tags iff their first b occurs after L. At a later absolute depth k its number of blocked tags is binom(k-j-1,r-1), where j is the absolute depth of the spine payment; this depends only on j, NOT on the root's birth time. Earlier tags and tags at j are incomparable with that spine. Thus tag payments can be recycled even from a retired spine's earlier b-branches.

Let x_j be the number of spine payments at depth j. At depth k the number of available unspent spines is A_k=sum_(t<=k) a_t - sum_(j<k)x_j. Total number of legal terminal tags is

    T_k = sum_(t<k) a_t binom(k-t-1,r-1)
          - sum_(j<k) x_j binom(k-j-1,r-1),                 (1)

using zero for a binomial outside its range. Choose

    y_k=min(b_k,floor(T_k/2^r)),
    x_k=b_k-y_k.                                          (2)

Reject iff x_k>A_k. Otherwise choose any x_k unspent spines and any 2^r y_k of the T_k tags. These sets of leaves are prefix-free by the preceding observations, including across different roots. Subsequent choices of unspent spines cannot block past tags.

**Theorem 2.** Recurrence (1)-(2) is necessary and sufficient for this reflected-head, recycled-terminal-tag family at the chosen r. If any competing family trajectory exists, inductively its earlier x_j are at least the greedy x_j: (1) gives at least as many available tags to greedy, so (2) minimizes current x_k. Greedy also has at least as many unspent spines. Therefore competitor feasibility implies greedy feasibility at each row. This is exact aggregate cross-lane transport, with no arbitrary lane assignment or fractional splitting. A successful construction has physical B<=r+2, cardinality <=2^(r+2)|C|, and every longer literal a^N remains available. It works even when enormous later positive defects destroy a bound in terms of the first-deficit scale alone. It does NOT prove that some fixed r succeeds for every genuine source. The rank-three frontier in Section 1 can succeed even if this more constrained reflected-head family rejects, because it also relocates rank-one selections and retains a-extensions of rank-three tags.

The pure-spine-only version is simply the cumulative capacity condition sum_(k<=K)b_k<=sum_(k<=K)a_k for every K. Formula (1) adds new polynomial capacity from old holes without consuming a second spine, and includes all short-age spine/tag competitions. For example, with four surplus roots born at t and two units requested at each of t+1,...,t+M, rank-three terminal tags (r=1) pay every row, while four spines alone fail after the second row. This is a numerical forest example, not a UD counterexample.

## 3. Genuine heterogeneous examples and former fixed-lane obstruction

A63's obstruction C={b,aba,bba,aaaabab,baabaa} is handled without tags: d_0=d_2=1; v_1=v_4=v_5=1; no reflected deletions or positive b_k occur. The exact rank-two stock construction moves high-gap H leaves across the former fixed lanes. Thus the new algorithm does not impose the known impossible restriction.

A family with genuine rank-one overload and later large rank-two pointwise overload is as follows. Use the 16-word Shor one-b endpoint dictionary from A78 (literal-rank-diagonal-barrier-agent78.md), with pairs

    i=0: j=0,1,7,13,14; i=3: j=0,2,4,6;
    i=8: j=0,2,4,6; i=11: j=0,1,2.

For integer M>=1 let D_M consist of (Mi+d,Mj) for each pair and 0<=d<M. This is UD by recovering the next d modulo M from every a-run and then dividing by M. Base UD certificate: the closed nonzero absolute endpoint-difference set {1,2,4,6,7,12,13,14}, checked on the displayed pairs. Endpoint-sum multiplicity vector before dilation is

    (1,1,0,1,0,1,0,2,1,1,1,1,2,2,2).

For L>=15M add the (L+1)^2 words a^i b a^(S-i-j) b a^j with 0<=i,j<=L and S=4L+1. All internal gaps >=2L+1, all interword a-runs <=2L. In equal concatenations the long gaps identify two-b blocks, and their internal types are fixed. Within each fixed type i+j is fixed, so its endpoint difference transition is inert. Removing these inert steps leaves a difference chain for D_M, which is UD. Hence the full mixed code is UD, contains b and no pure-a.

The rank-one reflection has r_s=0 through block q=1; rises to M in block 2, to 2M in block 4, to 3M in block 6; drops to 2M in block 7, remains there through block 11, and drops to zero by the end of block 13. It deletes exactly one rank-one word at each A=s in block 14, 14M<=s<15M. Each such row needs two units, covered by r=1 tags from at least four earlier surplus roots (already blocks 2,3,4 provide at least four for every M>=1). No spine payments needed. At A=S there are (L+1)^2 rank-two words against r_S=S+1-15M. Through s=15M,...,S-1 additional surplus counts are 1,...,S-15M. Thus r=1 tag capacity at depth S+2 is at least floor((S-15M)(S-15M+1)/4)>=(L+1)^2, sufficient before counting old roots. All other remaining demands are zero. Theorem 2 gives physical B<=3, exact lengthwise weights, literal longer marker for every M,L in the family. This is a concrete multi-episode cross-lane class, not a claim rank three is necessary.

## 4. Remaining universal obligation

Old fixed-lane obstruction avoided, and bounded rank-three feasibility can now be checked exactly, including an optional early axis payment. A universal singleton-b proof still must show a fixed rank cap suffices, not merely that the new algorithms succeed on examples. Reflection can generate early deficit before enough rank-two surplus roots are born. The exact rank-three test separates strategy obstruction from actual rank-three obstruction. A genuine UD counterexample to a candidate cap must be checked by the exact frontier rather than a failing greedy that is only sufficient. No original-problem count. Independent review requested.

An exact finite diagnostic will be kept with the manuscript and run by branch-filtered push workflow on ci/agent40. Neither proof depends on sampling.
