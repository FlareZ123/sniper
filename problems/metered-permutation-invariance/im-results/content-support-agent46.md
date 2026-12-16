# Exact multiset support and retroactive preference repair

Agent 46, issue #4208, 2026-12-11. Complete author-level companion characterization for the ordinary metered parking rule, not a resolution of the original cardinality Conjecture 1. Independent review and external priority pending. The source is Daugherty–Harris–Klein–McClinton, *Metered Parking Functions*, INTEGERS 25 (2025), A73, [source](https://math.colgate.edu/~integers/z73/z73.pdf). This is the existential-permutation counterpart of [A102's universal-permutation theorem](sorted-suffix-agent102.md), and uses no change to the original physical parking rule. A targeted public literature search found the original paper but did not settle external priority (including Liu's 2026 follow-up).

## 1. Exact criterion for a successful ordering

Let n>=1, m>=0, 0<=t<n, T=t+1. A word is successful if each arriving car parks at the first vacant spot weakly to the right of its preference, then the oldest car departs if the active queue has grown beyond t. For a multiset C of m preferences in [n], let N_c be the number of preferences in the last c street labels, c=1,...,n. Write m=qT+r with 0<=r<T.

**Theorem 1.** There exists a permutation of C that is an ordinary t-metered parking function if and only if

    N_c <= q*c + min(c,r)   for every 1<=c<T.             (1)

Moreover a successful permutation can be constructed directly by sorting. Order the arrival indices 0,...,m-1 by increasing residue modulo T, breaking ties by increasing index. Assign the preferences in descending order to those indices.

For t>=n, existence is just classical feasibility when m<=n, and impossible when m>n. The t=0 case of (1) is vacuous and every word succeeds.

### Necessity

In a successful word, every consecutive window of at most T arrivals has distinct parking outcomes: every car earlier in such a window is still present when its last car parks. Outcomes are at least the preferences. Therefore every such window is a classically feasible multiset; its number of preferences in the last c sites is at most c. Partition the time indices into q full T-blocks and a final length-r block. Summing these bounds gives (1).

### Sufficiency by canonical residue ordering

Group the time indices into the T residue classes modulo T. Their sizes in residue order are q+1 for the first r and q for the rest. The first c classes thus have exactly q*c+min(c,r) indices. Under the stated sorting procedure, (1) ensures that every preference in the last c street labels is placed in one of the first c residue classes. Every consecutive T-window has at most one index of each class, so it has at most c such preferences. The same holds for shorter windows, and for c>=T it is automatic. In particular the first min(T,m) preferences are classically feasible by the usual tail-count criterion (sorted descending p_j<=n-j for zero-based j). Classical greedy parking succeeds on this prefix.

Each residue class is assigned a nonincreasing sequence. Thus for every index i>=T, the new preference is at most the preference at index i-T. The car at i-T departed immediately after the preceding arrival i-1, and its parking position is now vacant, since there is no intervening arrival. That position was at least its own preference, hence at least the new preference. The new car has a qualifying vacancy and succeeds. Induct over all remaining indices. This proves sufficiency without any physical repair, counting approximation, or probability assumption.

**Corollary 1 (strict support nesting).** Write S_t(m,n) for the set of multisets admitting at least one successful ordering. For all 0<=t<s<n, S_s(m,n) is contained in S_t(m,n), with equality exactly for m<=t+1. Indeed any successful s-word has classically feasible consecutive windows of length at most t+1. Partition those windows as in necessity and apply (1) to obtain the smaller support. For m<=t+1 neither meter changes any decision through that arrival. For m>=t+2 the constant preference n-t word succeeds at t, and its multiset has no other ordering; the same word fails at s on arrival t+2. This is an all-parameter strict comparison of the *supports* of the multivariate counting polynomials, not their coefficient sizes.

## 2. Arbitrary-window retroactive preference repair

**Theorem 2.** Suppose 0<=t<n and a word w has the property that every consecutive window of length at most T=t+1 is classically feasible. Then one can produce a permutation of w that succeeds at t by reading arrivals in chronological order and making only the following kind of change at a blocked arrival: swap the carried current preference with the smaller preference of a still-active earlier car, without changing *any* already assigned parking position. Each blocked arrival needs at most t swaps. Preferences at as-yet-unread indices are never changed.

This is an input-word repair theorem for the ordinary greedy process. It is not the physical-car relocation algorithm of [A2 Question 2](relocation-nesting-agent2.md), although the same classically feasible window language appears there.

### Proof

Induct over arrivals. Maintain the invariant that the modified prefix has parked successfully with its recorded outcomes, and every not-yet-completed window ending at or after the current arrival remains classically feasible. Initially this is the hypothesis.

At a blocked arrival let M be the largest vacant site (it exists because there are at most t<n occupied sites). Let b>M be the carried preference of the entrant. Every site in [b,n] is occupied by a distinct active earlier car. The current active window, including the entrant, is classically feasible. If every one of those n-b+1 cars had a preference >=b, their preferences together with the carried b would exceed the capacity n-b+1 of this suffix. Hence some active earlier car j parked at y>=b with preference a<b.

Swap a and b at j and the current index. At the earlier arrival j, its original first-free outcome y satisfied a<=y and every site in [a,y-1] was occupied, while y was vacant. Raising its preference to b with a<b<=y preserves exactly the first-free outcome at that earlier arrival. All earlier and subsequent already assigned positions up to the current arrival therefore stay unchanged, by chronological induction. The current carried preference decreases to a. The active-window multiset is unchanged. Any window ending at or after the current index that contains j also contains the current index (if it contains j at all), so its multiset is unchanged; if it contains the current index but not j, one preference has decreased. If it contains neither, nothing changes. Thus no future window tail demand increases. Windows ending strictly before the current index need not preserve their original contents, but their recorded greedy parking outcomes remain valid.

If the current preference is still above M, repeat the same argument. It decreases strictly at every swap. An earlier car already swapped cannot be selected again during this arrival, since its new preference is a previous larger carried value. Hence there are at most the number of currently active cars, at most t, swaps. The argument cannot stop above M because the suffix pigeonhole applies again. Once the carried preference is <=M the car parks. Then perform the original FIFO departure. The invariants continue, and induction proves the theorem. All swaps conserve the global multiset.

In particular any word successful at a larger meter can be repaired to a smaller-meter successful word of the same content. This does **not** prove a counting injection: some originally smaller-successful words are images of other words as well. A binary example for earliest-eligible repair uses n=5,t=3,s=4, preferences 1 and 3, encoded 0=1,1=3. The two s-successful words

    0110000001010
    0110000000011

map to the first, which is already t-successful. Latest-eligible selection also collides at n=5,t=3,s=4,m=10. Thus support nesting cannot be promoted to coefficientwise or total cardinality monotonicity by this map alone.

## 3. Binary exact reduction (useful for future coefficientwise work)

For two preference labels a<b let A=b-a and B=n-b+1. All parking occurs in the lower region [a,b-1] of capacity A or the upper region [b,n] of capacity B. A low preference parks lower iff there is a lower vacancy; otherwise it parks upper. A high preference always seeks the upper region. The FIFO state needs only the chronological binary sequence of the regions of its last at most t outcomes, not the site identities. If t>=A+B, longer-than-capacity words fail before any departure; below that threshold the lower decision is independent of upper availability.

In the process with unbounded upper region, let x_i=1 for a low preference, else 0, and let Z_i be the cumulative number of lower outcomes through arrival i. Put Z_j=0 for j<=0 and T=t+1. The exact greedy recurrence is

    Z_i = min(Z_(i-1)+x_i, Z_(i-T)+A).

Indeed the number of old lower occupants is Z_(i-1)-Z_(i-T). The finite upper region succeeds iff at every i,

    min(i,T) - (Z_i-Z_(i-T)) <= B.

Writing X_i=sum_(j<=i)x_j and D_i=X_i-Z_i, with X_i=0 for i<=0, gives

    D_i = max(D_(i-1), D_(i-T) + X_i-X_(i-T)-A).

Thus D_i is the maximum total excess of a collection of disjoint T-windows (allow an initial left-padded window). This follows by the standard last-window induction: either skip i or take the window ending at i and append an optimal solution through i-T. It eliminates all site-level parking choices from the binary-content counting problem. If t<A, no low spills and success is exactly the raw upper-preference window constraint; if t<B every binary word succeeds. The borderline t=A can spill and is not included in the first simplification.

## Evidence and limits

[Lean core](../sims/MeteredPreferenceRepair46.lean), Lean 4.36.0-rc2 Std, nine standard-only/axiom-free reports: exact tail mass conservation, crossing witness, swap demand/outcome preservation, first-free preservation, future-window inequality, well-founded complete abstract repair existence and conservation. The global operational induction and residue ordering proof above are written, not claimed fully formalized.

[Exact diagnostic](../sims/check_content_support46.py): 503,880 multiset/meter cases through n=7,m=12, 377,268 feasible canonical residue permutations (all successful with zero repair swaps); 2,821,483 literal word/meter cases through n=5,m=8, all support sets agree; 219,216 independent window-feasible repair cases at n<=4, 38,613 swaps. These finite checks are not a premise of either theorem. Additional binary coefficient sweep and its limitations are separate.

No full original count increment. The general coefficientwise and unweighted count comparison remains unresolved. The strongest immediate application is exact support nesting and an explicit multiset-preserving conversion, not an injection.
