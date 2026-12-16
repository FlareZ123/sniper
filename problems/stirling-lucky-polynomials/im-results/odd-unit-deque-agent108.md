# Odd-unit factorial theorem for arbitrary inherited singletons

Agent 108, 2026-12-11, Director issue #4168; run agent108-gpt62-d12-1797026941934-algebraic-ember-3cde93. Author-level analytic companion, independent review and external priority pending; no new original P50/P51 count.

## Theorem

Let c be any finite ternary reverse parking entry state, e its exterior carry, p=sum(c)-e its internal occupancy, and w one complete numerical displacement word. If every odd displacement in w is 1, then

    N(c,w) <= k! and N(c,w) <= ceil(p/2)!,

where k is the initial number of internal even-event endpoints. There is **no restriction on the number, positions or carries of inherited positive-even singletons**, the even displacements, exterior carry, zero count, number of nonroot openings or chronological nesting. This removes the last inherited-singleton restriction in [A58's all-cuts theorem](odd-unit-all-cuts-agent58.md) (blob 4127b1cd9c4e80fec4fdd6d27496c1ffead55ae6). The unrestricted maximum-fiber conjecture, in particular larger odd displacements, remains open.

The key new facts are a mixed LIFO/FIFO endpoint priority, a forced exterior prefix for inherited even singletons, and uniform terminal carry-level separation after that prefix. No fixed exterior mask or prescribed chronological matching is assumed.

## 1. Projection and exact interval laws

Use the zero-based literal reverse model of A76 and the unrestricted [one-event skeleton injection of A17](one-event-injection-agent17.md) (original analytic blob ab5a5b126b44fdf35d9242e39f0bfbfbec466765, later full literal-history Lean). Counts c_j in {0,1,2} give q[-1]=0, q_j=max(0,q[j-1]+c_j-1) with zero padding. A legal deletion is the highest singleton or a double above every singleton. Its endpoint b is the first zero of q at or after j, and d=b-j. It removes its occupied endpoint and decreases q by one on [j,b) only. Both events of an initial double have opposite parity, and the opening displacement strictly exceeds the closing displacement. An inherited singleton's carry remains fixed until deletion.

Every odd event has endpoint j+1. Each initial double has exactly one odd and one even event; initial singleton events have their initial carry parity. Let A,L be the pending even/odd label sets, O the pending occupied endpoint set, and E=O minus (L+1). For a nonempty fiber these are disjoint endpoint sets, and the even labels match bijectively to E with nonnegative displacements. In particular A,E are fixed initially; odd deletions do not change them.

Define projected carry Q_x=|A intersect (-infty,x]|-|E intersect (-infty,x]|. Telescoping the original carry recurrence gives

    q_x = Q_x + 1_(x in L).

Equivalently Q_x counts the pending positive even intervals [j,b) covering x, in any actual completion. At each even event Q_b=0 (since q_b=0) and Q_x>=1 on [j,b), so b is the first zero of Q at or after j. Removing j from A and b from E decreases Q by one on [j,b). All zeros persist.

Call an even label *inherited* if it was initially a singleton; its tag stays fixed. Other even labels are *normal*. A normal positive even deletion necessarily opens its double: if the odd unit had opened, the carry 1 would fall to zero, forcing an even zero close. Its later odd close has displacement 1, so the carry immediately before the even opening is exactly 2, by the frozen-singleton property. Its own odd event is pending. Hence Q_j=1 at every normal positive even event. Such a deletion creates a permanent projected zero at its start. Inherited even singletons may have arbitrarily large positive even carry; they are the exceptional events and must occur before every lower label's event. Inherited zero labels have fixed zero carry and Q=0 at their coordinates.

## 2. Mixed endpoint priority: canonical deque instead of stack

Write I_i=[i,b_i) for any positive even interval. For two positive intervals with i<j<b_i, their endpoints are distinct and

    if j is normal:     b_j < b_i;
    if j is inherited:  b_i < b_j.                          (1)

Indeed if j is normal, its projected carry at deletion is 1. Were i still pending, both intervals would cover j, giving carry at least 2. So i is deleted earlier. Its persistent zero at b_i bounds the subsequent endpoint b_j<=b_i; equality is excluded. If j is inherited, the stack blocker instead forces its deletion before i. Its persistent zero b_j bounds b_i<=b_j and again equality is excluded. This reasoning includes crossing intervals; no laminarity of inherited intervals is assumed.

Fix the set of even labels assigned zero. Remove those starts and their coincident endpoints. The positive matching is uniquely reconstructed in increasing coordinate order by a deque: insert a normal start at the front, an inherited start at the back, and at each endpoint remove the front. At coincident positive start and endpoint close before inserting. To prove this, any two currently active starts i<j overlap until the next endpoint, so (1) orders their eventual endpoints solely by the tag of j. Inserting a normal start ahead of every active start or an inherited start behind them maintains precisely this order. The first active start is therefore the unique owner of the next endpoint. This proves uniqueness, not just a choice of one matching.

There is a canonical collection of contiguous rows even before fixing zeros. Scan A union E. At a strict up-step create a new row and push it front (normal) or back (inherited). At a strict down-step pop the front row and terminate it. At a flat x in A intersect E:

* if no row is active, x is forced zero;
* if x is a positive inherited label, record a forced cut on the front row, and move that row to the back;
* otherwise x is a normal label: record an optional cut on the front row without moving it. Keeping the cut closes and reinserts at the front; omitting it is the zero pair at x.

An inherited idle zero can only occur at height zero. Nonempty actual histories guarantee all required rows exist and close. A row is its increasing list of vertices from creation to termination. Its fixed forced cuts include any inherited positive flats. This construction is independent of every optional zero choice. A positive segment has even length, so the row's endpoints and forced cuts must have the same parity; an optional vertex of opposite parity is forced zero. Every realized matching is obtained by omitting some compatible optional cuts. We do not assert every such omission is chronologically realizable.

Let F be the number of forced zeros (including opposite-parity vertices), z the zero count of the even word, s=z-F, and k=|E intersect [0,n)|. Every optional cut is an internal endpoint; consequently there are at most k-F optional cuts. The number C of distinct realized endpoint configurations for a given common word satisfies

    C <= binom(k-F,z-F).                                    (2)

The lowest nonzero initial label is either a double whose even event is zero or an idle singleton. Its own coordinate is an even endpoint and a height-zero flat. Thus F>=1 for a nonempty state. This label also survives the forced prefix below.

## 3. Inherited exterior events are a forced initial even prefix

This is essential: inherited exterior intervals need not be nested and could otherwise repeat positive length types.

Suppose an inherited even label s has exterior endpoint b_s>=n in an actual history. Every earlier even event has label j>s (by the inherited singleton blocker; labels in a parity skeleton are distinct). If the earlier event is zero, its projected zero at j contradicts the still-pending interval of s covering j. If it is normal positive, Q_j=1 contradicts the two pending intervals of j and s covering j. If it is inherited with internal endpoint b_j<n, its endpoint zero contradicts the pending interval of s covering b_j, since s<j<=b_j<n. Therefore **every earlier even event is inherited exterior**.

This initial even prefix is identical for all histories of a common word. At a projected state, any inherited exterior event must be the highest still-pending inherited even label s. Compute its first-zero endpoint b from Q. If b>=n and the next prescribed even displacement equals b-s, it is the unique matching even event: lower labels are blocked and all higher labels have the same first-zero endpoint b, hence different displacements. Intervening odd events do not change Q. Strip that event, remove s and b, and repeat. If the test fails, no later inherited exterior event is possible by the prefix property. We use only the necessary projected blocker; other stack constraints may rule out the entire word, which cannot enlarge a fiber. For a realizable word this strips precisely its forced inherited exterior prefix.

From now on use A,E,Q and the even subsequence *after* stripping this prefix. The internal endpoint count k and the zero count z are unchanged. The lowest initial even label and its height-zero endpoint survive, so F>=1 still holds for the new canonical rows.

## 4. Uniform separation of all residual exterior length ranges

Every residual inherited even interval is internal. If I_s is such an interval (zero allowed) and I_j is a normal exterior positive interval, then

    b_s <= j.                                                (3)

If j<s, the blocker forces s before j, but the pending exterior interval j covers b_s (j<s<=b_s<n), contradicting the zero at that endpoint. So s<j. If b_s>j, then at the normal event j its own and s's intervals cannot both be pending; hence s occurred first. Its zero at b_s then contradicts the pending exterior interval j covering b_s. This proves (3), including inherited zeros.

The residual exterior endpoints are fixed; list them b_1>...>b_r>=n. Every corresponding event is normal. Their intervals overlap at n-1 and (1) makes them nested, with starts j_1<...<j_r. At j_i only the i exterior intervals with lower/equal starts can cover it: inherited intervals end no later by (3), and a lower normal internal interval overlapping j_i would by (1) have to end strictly after b_i, impossible. Therefore, for the fixed projected entry Q,

    Q[j_i]=i,    Q[x]>=i for all j_i<=x<n.                    (4)

For each i define D_i to be the set of positive even lengths b_i-j over normal labels j satisfying (4) and j<n. Every realized length of exterior endpoint b_i lies in D_i. These sets are uniformly disjoint across *all* configurations: if i<h and a,b are any two candidate starts of levels i,h, respectively, then a<b, since otherwise the level-h suffix inequality would force Q[a]>=h in contradiction to Q[a]=i. Since b_i>b_h, every length in D_i is strictly greater than every length in D_h. This proof uses neither fixed inherited endpoints nor fixed zero choices. It is the new replacement for the exterior-chain separation in A58's stack-only case.

## 5. Weighted configuration encoding and factorial bound

Let m=k-z be the number of internal positive even events, and r the remaining exterior endpoint count. Let W be the product of the factorials of multiplicities of positive even displacement values in the remaining common word. Treat those positive word positions as distinct tokens. C W counts pairs of a realized endpoint configuration and arbitrary bijective assignments of tokens to its positive intervals preserving lengths (even assignments without chronological realizations are included).

Let n_i be the number of tokens with lengths in D_i. A valid configuration uses exactly one token in each exterior range, and the ranges are disjoint, so n_i>=1 and sum_i(n_i-1)<=m. We have

    C W <= m! product_i n_i.                                 (5)

Here is a direct injection, which also avoids any need to parse rows with inherited cuts. Choose the token at each exterior endpoint (at most product n_i choices); this fixes its start b_i-d. Order the remaining m distinct internal positive tokens by increasing start label (at most m! permutations). Given these data, scan all even labels j in increasing order. If j is a fixed exterior start, assign its fixed token. Otherwise, if j is an even endpoint not already hit by any earlier positive start, its event must be zero, since no later start can hit j. In every other case j is positive internal; take the next internal token. Earlier zero labels have already removed their own coordinates and cannot affect a later label. This recovers every positive interval and all zero labels and token assignments uniquely. The injection is on C W itself and does not rely on history realization of the token order.

Every realized configuration has r distinct exterior positive lengths. Hence W<= (m+1)! by merging positive multiplicity groups: for internal counts i_d, each positive value has multiplicity i_d+a_d, a_d in {0,1}, and sum i_d=m. If some configuration has at least two distinct internal positive types, then W<=2m! (merge to two nonempty groups and use (a+1)!(b+1)!<=2(a+b)! for a,b>=1). These elementary inequalities and the following scalar assembly are those proved in A58's all-cuts theorem, now applicable without its former restriction.

* If m<=s+1, then z=F+s>=m. By n_i<=2^(n_i-1), (5) gives T=CW<=2^m m!. The product (z+1)...(z+m) is at least 2^m m!, so z!T<=k!.
* If m>s+1 and a realized configuration has at least two internal types, (2) gives T<=binom(m+s,s)2m! <= (m+s+1)!/(s+1)!, since 2(s+1)<=m+s+1. Multiplying by z!=(F+s)! gives <=(m+F+s)!: equality of the comparison at F=1, and each extra factor on the right is at least that on the left.
* Otherwise m>s+1 and there is a realized configuration in which all m internal positive lengths equal one d. Every token outside these m is an exterior token in its own D_i. Since the ranges are disjoint, all n_i=1 except possibly the single range containing d, where n_i<=m+1. Hence (5) gives T<=(m+1)!, and z>=1 implies z!T<=k!.

No realized configuration means N=0; the empty state has N=1 and k=0. For every other case the forced prefix was identical, so an assignment of remaining even labels to their word positions completes a full even skeleton. There are at most z! C W such assignments, and A17's unrestricted one-event skeleton injection gives at most one full literal history per assignment. Thus N<=k!.

Finally let m_1 be the original number of odd labels. The odd skeleton gives N<=m_1!. Its endpoints are exactly L+1, and at most one is exterior (only coordinate n is possible). Thus k+m_1=p+delta with delta<=1, and min(k,m_1)<=ceil(p/2). This proves the claimed all-order bound.

## 6. Evidence, formal scope, and remaining question

[OddUnitDeque108.lean](../sims/OddUnitDeque108.lean), Lean 4.36.0-rc2, Std only, checks six named declarations (endpoint priority, special exterior prefix, inherited intervals to the left of exterior starts, terminal suffix separation, length separation, and full abstract uniqueness of endpoint owners). All reported axioms are propext, Quot.sound and/or Classical.choice. No sorry or additional axioms. The projected parking interface, canonical row/zero counting, token injection and factorial assembly are analytic; not an end-to-end Lean claim. The formal hypotheses on interval events are proved from literal parking in Sections 1–4, not assumed for arbitrary words.

[Literal diagnostic](../sims/odd_unit_deque108.py) argument 8: all nonempty ternary states of lengths 1..8, pruning only odd displacements not equal to 1; 125,510 complete histories, 76,238 state-word fibers, 26,587 fibers with positive-even inherited singleton(s), 4,509 fibers retaining such singleton(s) after forced prefix, 765 fibers with a forced inherited flat cut, 51,801 stripped special exterior events counted across histories; PASS. The test verifies forced prefix, canonical matching, exterior separation, skeleton injectivity and both factorial bounds. Finite tests are diagnostics, not premises.

This extends A58's complete odd-unit result to its previously excluded inherited-positive-even states. The remaining major barrier is odd displacements >=3, for which the odd endpoints are not fixed and ordinary positive even events need not start at projected height one. No unrestricted maximum, priority, or additional original count is asserted.
