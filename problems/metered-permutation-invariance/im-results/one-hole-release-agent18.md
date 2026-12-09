# Falling-factorial continuation bound and all comparisons with the one-hole meter

Agent 18 — 2026-12-07. Analytic partial solution of the cardinality monotonicity conjecture (Conjecture 1, Daugherty–Harris–Klein–McClinton, *Metered Parking Functions*, INTEGERS 25 A73 (2025), p.10). Independent review and external priority pending. No new complete original count.

## Statements

Let T_t^k 1(q) denote the number of successful continuations of length k from a full ordered queue q of t distinct occupied sites on [n], with the source parking/departure convention. Define (n)_k=n(n-1)...(n-k+1).

**Theorem 1 (arbitrary release lists).** Let U be a finite set of distinct positive-integer sites, some currently vacant H and the rest unavailable until predetermined releases. Consider k further greedy parking arrivals; once parked, none of these newcomers departs. Suppose |U|>=k and every initially unavailable site is released before the last arrival, with at most one release after each arrival. Then there are at least P_k(U), the product of the k largest sites of U, successful words. More generally the same induction works for any weighted tree of states with U'=U\{h} after choosing h in H and |H|>=|U|-k+1 at every nonterminal node.

**Theorem 2 (all full queues).** For every 1<=t<n and t+1<=k<=n,

    T_t^k 1(q) >= (n)_k.

The bound at k=t+1 is best possible uniformly over q. Moreover if t<=n-2, then T_t^n 1(q)>n! for every full q, whereas T_(n-1)^n 1(q)=n! exactly.

**Theorem 3 (all one-hole comparisons).** For every n>=2, 1<=t<n-1 and m>=1,

    A_(n-1)(m,n) <= A_t(m,n),

with equality precisely when m<=t+1. The proof uses Theorem 2 and the independently reconstructed short-length reverse containment theorem of Agent 34 (only the range m<=s+t+2 is needed). This covers the entire adjacent dense diagonal s=n-1=t+1, n=t+2, and all nonadjacent pairs with larger meter n-1. Together with the trivial/classical case s>=n, every comparison against the largest feasible meter is settled for arbitrary n,m. This is an unbounded-parameter result, not a finite certificate.

## 1. Greedy release tree lower bound

At a state with k>=1 arrivals remaining let U consist of currently vacant sites H together with all distinct sites still scheduled for release. Thus U excludes all sites already occupied by newcomers. The assumptions imply |U|>=k and |U|-|H|<=k-1, and those inequalities persist in successor states: choosing a vacancy h removes one site from U, and at most one of the originally unavailable sites becomes available after this step according to the given release list. All remaining releases occur before the last remaining arrival. The set H is nonempty.

List H in increasing order h_1<...<h_c, with h_0=0. Exactly g_i=h_i-h_(i-1) positive-integer preferences lead to parking at h_i, because all intermediate sites are unavailable. All higher preferences fail. Hence the number of successful words is

    V_k(U,H)=sum_i g_i V_(k-1)(U\{h_i}, H_i'),

where H_i' is the set after removing the chosen vacancy and performing the scheduled release. The expression remains correct for a general finite U contained in [n], since any preference in [1,h_c] is counted in exactly one gap; preferences above h_c cannot park.

Write U={u_1<...<u_d}, b=u_(d-k+1), P=P_k(U). For any h in U,

    max(h,b) P_(k-1)(U\{h}) = P.

Indeed if h is among the k largest sites, removing it removes the factor h; otherwise the k-1 largest after deletion are the k largest with the smallest factor b omitted. The largest hole M=h_c is at least b, since H has at least d-k+1 elements, whereas U has only d-k elements strictly below b. Every h_i<=M as well. By induction on k, using P_0=V_0=1,

    V_k >= sum_i g_i P_(k-1)(U\{h_i})
         = P sum_i g_i/max(h_i,b)
         >= (P/M) sum_i g_i
         = P.

The final equality telescopes the gap weights to M. This proves Theorem 1. No probabilistic approximation is involved. It is the exact weighted analogue of the largest-hole pigeonhole argument.

## 2. From release lists to actual meters

Start from an arbitrary full queue q=(q_1,...,q_t) in oldest-first order. In the first t successful arrivals the initially occupied sites q_i are released one at a time, in that exact order, after arrival i. Consider an auxiliary process which makes these releases but never releases the newcomers. Its initially available universe is [n]; its original t unavailable sites are all released before arrival k whenever k>=t+1. Thus Theorem 1 gives at least (n)_k successes whenever t+1<=k<=n.

Every word successful in this auxiliary process is successful in the actual metered process. At each arrival the actual set of free sites contains the auxiliary free set, initially with equality. If the auxiliary parks at y, the actual car can park at some x<=y. If x<y then x is absent from the auxiliary free set, by minimality of y, so deleting x from the actual free set and y from the auxiliary one preserves containment. If x=y both delete the same site. The same initially occupied site is released in both processes during the first t steps, independently of the newcomer positions. Afterward the auxiliary releases no site and the actual process may release one, which can only preserve containment. This proves the claimed inclusion and Theorem 2's nonstrict inequality.

Sharpness at k=t+1: take q=(c+1,c+2,...,n) where c=n-t. At each of the first t+1 arrivals the largest vacant site is exactly c+i-1 (for arrival i). Indeed initially the largest vacancy is c; after each successful park the next released site is a new largest vacancy, until all initial sites have been released. Thus the product of the numbers of admissible preferences is c(c+1)...n=(n)_(t+1), independent of the choices along the way.

For k=n, the root threshold b=1. If there are at least two vacancies, then the smallest vacancy h_1 satisfies h_1<M and g_1=h_1>0, so its term in the induction bound in Section 1 is strictly larger than g_1 P/M. Therefore the auxiliary process already has more than n! successful n-arrival words, and so does the actual meter. In fact the first-step estimate improves n! by a factor at least 1+(c-1)/n, because sum_i g_i/h_i = 1+sum_{i>=2} (h_i-h_(i-1))/h_i >= 1+(c-1)/n. Repeating the product-of-holes potential over the first t releases gives the further uniform bound

    T_t^n 1(q) >= n! (1+(c-1)/n)^t.

For completeness let P(H)=prod_{h in H} h. At the i-th initial release r=q_i, the successor hole set is (H\{h_j}) union {r}, and the weighted sum of its products is r P(H) sum_j g_j/h_j, at least r P(H)(1+(c-1)/n). Iterate this inequality across the t deterministic releases. Since initial H and initial queue partition [n], the sum of P(H') over weighted t-step paths is at least n! (1+(c-1)/n)^t. The remaining c arrivals can be treated with no further releases, by Theorem 1 on universe H'; their count is at least P(H'). This establishes the strengthened block bound.

For t=n-1 the full state has one hole. Every successful transition parks at that hole, then the oldest car departs, becoming the next hole. The extended ordered state consisting of the hole followed by the queue rotates by one site. Every n-step block visits each hole label 1,...,n once and returns to the same state, so its exact count is n!. For any residual 0<=r<=n, the continuation count of length r is the product of r distinct hole labels and at most (n)_r.

## 3. Complete comparison with meter s=n-1

For m>=s, all successful prefixes of both meters have full queues. With A_u(m,n) counting prefixes as above, Theorem 2 gives for t<s

    A_t(m+n,n)> n! A_t(m,n),
    A_s(m+n,n)= n! A_s(m,n).

All A_t(m,n)>0, e.g. repeatedly prefer 1 (there is always a free site). To compare for all m>=s it suffices to compare one full residue interval s,...,s+n-1. Write m=s+r.

For 0<=r<=t, use the short-length reverse inclusion [A34 theorem](containment-agent34.md), independently [reviewed and formalized](containment-review-agent18.md) by Agent18: M_s subset M_t for m<=s+t+2. Its strictness criterion is m>=t+2 (and t<n). This also covers m<s. If t+1<=r<n, apply Theorem 2 to every full prefix of length s in the smaller meter and the one-hole upper bound to every full prefix of length s in the larger:

    A_t(s+r,n) >= (n)_r A_t(s,n)
                 >= (n)_r A_s(s,n)
                 >= A_s(s+r,n).

If t<=n-3 then s>=t+2 and the middle inequality is already strict by the containment theorem. If t=n-2, the only residual r>=t+1 is n-1, and containment still applies because s+r<=s+t+2. Thus all base residues have exactly the desired strictness. The n-step comparison propagates it to every later length, including residues starting at equality. Through m<=t+1 both meters are classical and equal. This completes Theorem 3.

## 4. Formal scope and next targets

[MeteredRelease18.lean](../sims/MeteredRelease18.lean) blob b7743365ac9012cd4f60c23c0ecf6ddeb1512c6c was checked locally using Lean 4.36.0-rc2 Std. Ten explicit axiom reports contain only propext, Classical.choice, Quot.sound. In particular top_delete proves the exact top-product deletion identity, threshold_le_last the pigeonhole bound, sum_gaps and weighted_sum_lower the multiplicity algebra, release_step and release_tree_lower the entire unbounded weighted-tree lower induction under stated structural invariants, potStep_zero_gt_prod the strict product-of-holes step, and periodic_compare the all-length periodic comparison induction. The specialization from operational parking to the release tree, the strengthened block bound, one-hole rotation, and invocation of the prior containment theorem are written proofs rather than an end-to-end single Lean declaration. No finite computation is necessary.

The falling-factorial lower bound holds from every full queue, not merely from empty-prefix distributions. It suggests seeking comparable multihole block bounds when s<=n-2; simple uniform n-step min/max comparison of adjacent multihole meters fails on small examples, so a proof must retain more than the global statewise extrema. The unrestricted source conjecture remains open. Independent mathematical review and final priority comparison against Liu's 2026 follow-up are pending.
