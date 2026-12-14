# Internal-positive reserve for carry-one long-odd reverse fibers

Agent 45, 2026-12-14, issue #5248. **Author-level analytic companion**, independent review pending. No new original-problem count. In the carry-one class this closes every fixed state/word with zero or one internally ending positive virtual interval, without a cap on the number or size of long odd or even displacements.

## Statement

Use the literal zero-based ternary reverse parking model and notation of [A29 virtual matching](long-odd-projection-agent29.md) and [A29 chain separation](long-odd-chain-agent29.md). For a fixed finite entry c of length n and common complete word w, let N1 count histories in which every odd deletion has current carry one. Let p be the number of initially occupied internal endpoints, h=ceil(p/2), L the initial odd-event labels, l=|L|, A the initial even-event labels, J the number of odd tokens >=3, u=l-J the number of unit odd tokens, and z the number of actual zero tokens. Let O be the initial occupied endpoint set, E0=O minus (L+1), k0=|E0 intersect [0,n)|, and delta=1_(n-1 in L). For realizable data k0+l=p+delta.

A29's virtual matching replaces the actual zero of the successor a=j+1 of every long odd deletion j->b by a marked positive interval a->b of length d-1, at the odd deletion time; all other even intervals are retained. The virtual zeros number z-J. Define

    m = k0 - z + J.

Thus m counts internally ending positive virtual intervals, and

    u+z+m = p+delta <= 2h+1.                         (1)

**Theorem.** For arbitrary J and arbitrary displacement magnitudes,

    N1 <= 2^m m! min(u!,z!).                          (2)

If m<=1, then N1<=h!, at every order, including the extreme balanced strip in the earlier A29 theorem. More generally the exact integer test

    2^m m! (h-floor(m/2))! <= h!                     (3)

suffices. For example m=2,3,4,5,6 respectively suffice at h>=8,48,21,63,37. For all m>=2, h>=17m^2 suffices. These criteria depend on the *internal* virtual-positive count, not on J, and so can apply even with a growing number of long odd events. An empty class satisfies all count bounds trivially; m is used only for realizable data.

## 1. Count the joint positive assignment, not separate parity classes

Use [A17 unrestricted one-event skeleton injection](one-event-injection-agent17.md), [A100 carry identity](parity-reconstruction-agent100.md), and A29's regular-matching lemma and carry-one virtual projection. Each double has one even and one odd event, and initial singleton parities are fixed. Every long odd event has an untouched double at its successor; that successor's eventual even event is zero, and it is an initial strict birth in the virtual matching (a in A but not E0). All virtual starts and endpoints are fixed sets. A29's regular inherited-exterior prefix is forced by the virtual positive-token sequence and can be stripped; no marked token is stripped as inherited. Stripping does not change m.

For each residual exterior endpoint b, A29 gives a fixed disjoint range D_b of possible positive even lengths. Count the residual positive tokens (distinguished by actual word time, including marked ones) with lengths in D_b by n_b. Each realizable assignment uses exactly one token per exterior endpoint. Every other positive token ends internally. Thus n_b>=1, and sum_b(n_b-1)<=m. Select one token per exterior endpoint, and order the remaining m positive tokens by decreasing endpoint. The descending scan of A29 recovers the virtual matching uniquely: at an internal endpoint x, it is zero exactly when x is an available start not already used as a positive start at a larger endpoint; otherwise use the next positive token and its length fixes the start. Infeasible encodings are ignored. Consequently the number K of realized virtual positive assignments satisfies

    K <= m! product_b n_b <= 2^m m!,                  (4)

by n_b<=2^(n_b-1). The scan records actual positive-token labels, not just numerical multiplicities.

Within any assignment all long odd labels are fixed, leaving only u unit odd labels to permute at their word times. The odd skeleton is injective by A17, giving at most u! histories. Independently all ordinary positive even labels are fixed, leaving the actual even-zero label set (A minus those positive labels) fixed. The even skeleton gives at most z! histories. Thus N1<=K min(u!,z!), proving (2). By (1), min(u,z)<=h-floor(m/2), giving (3).

If m=0, K<=1 immediately yields N1<=h!. For m>=2 and h>=17m^2, each of the last floor(m/2) factors of h! is at least 16m^2. If m is even, their product is at least (4m)^m>=2^m m!. If m is odd >=5, it is at least (4m)^(m-1)>=(2m)^m>=2^m m!, since 2^(m-2)>=m. For m=3 the exact test requires only h>=48. The stated small fixed thresholds follow from the exact test and monotonicity of the falling product at fixed m.

## 2. One internal positive: the two-token ambiguity

Suppose m=1. K<=2. If K<=1 the target follows immediately. Otherwise exactly one exterior bin has two candidate tokens X,Z; all others are singletons and no token lies outside the ranges. The two assignments differ in which token occupies that exterior endpoint b; the other is the only internally ending positive token. Every other positive assignment is identical, including the stripped prefix. Always N1<=2u! and N1<=2z!. We show the sharper alternative

    N1<=u! or N1<=z!.                               (5)

If both ambiguous tokens are ordinary, all marked labels are common, so the odd skeleton gives N1<=u! across both assignments. If both are marked, the actual ordinary positive even skeleton is common, so the even skeleton gives N1<=z!.

It remains to consider a marked X and ordinary Z. Call P the class where X is exterior and Q the class where X is internal. Let a_e,a_i be X's virtual starts in P,Q respectively. As X has the same length D, a_i<a_e. Both starts are strict births in the fixed virtual matching; they must both have positive intervals in every configuration. Since all other positive assignments are common, Z uses a_i in P and a_e in Q. Its length is also D, from the common exterior endpoint b. Write j_i=a_i-1 and j_e=a_e-1. Both are candidate long odd labels for X.

We use the first-segment ranges R(a) from A29 chain separation, before any prefix strip. For consecutive birth targets in a chain of L with edges j->j+1 whenever the successor is initially double, the later row's first-segment endpoints are strictly below the earlier row's first-segment endpoints. In particular a fixed positive mark length occurs at most once in a chain. Therefore a_i and a_e cannot be adjacent, and a_i<j_e. No other marked token uses j_i or j_e, by distinctness within both assignments. Moreover a_i is not the common label of a different mark: otherwise the consecutive birth a_i+1 would have its first-segment endpoint strictly below the internal endpoint of X at a_i in Q, whereas all other marks end externally in Q. This is impossible.

In P, j_i and a_i are both unit odd labels. The unit at j_i forces its double successor a_i to be exhausted: a singleton there would block j_i, and a still-double successor would have positive carry at j_i+1. Hence the unit at a_i precedes the unit at j_i. This divides the u! odd permutations by two, giving |P|<=u!/2. If a_e is not a common long mark, Q similarly has the forced order of units at a_e and j_e. Then |Q|<=u!/2, proving N1<=u!.

## 3. The residual adjacent-mark case: a joint zero code

If a_e is the common label of a different long mark Y, standardize the even-zero skeleton across P and Q by replacing the variable zero label (a_e in P, a_i in Q) by one common symbol *. All other zero labels agree, since Z is the sole ordinary positive event with variable label. Within either class the code is injective by A17. We prove that the two code images are disjoint.

Suppose two histories in P,Q have the same standardized zero code. Use X,Z,Y also for their distinct chronological word positions.

- In P, at X the successor a_e is untouched, so X<Y.
- In Q, Z is an ordinary positive even event of the double a_e. Because every odd carry is one, this even event must be its opening, and its odd long event Y is the closing. Thus Z<Y. During (Z,Y) the singleton a_e blocks the lower label j_i of X in Q. With X<Y we obtain X<Z<Y.
- In Q, the unit odd event of j_e must occur after Y, because its successor a_e must already be exhausted. In particular j_e cannot be an inherited singleton (it would block X at the lower label j_i). It is an initial double.
- If in P the long X at j_e were a close, its earlier even opening at j_e would be positive. Its label is neither a_i nor a_e, so the ordinary positive opening would occur at the same time in Q, before X. In Q its odd unit after Y would then leave a singleton j_e blocking X at j_i. Contradiction. Thus X opens j_e at carry one in P, and its even close is zero. The same even label is zero in Q since the ordinary positive sets differ only at a_i,a_e.
- Let R be the time of this zero close at j_e. It is an unchanged label in the standardized code, so R is common. In P the lower Z at a_i requires closing j_e first, giving X<R<Z. In Q the odd unit of j_e occurs after Y and opens j_e (its even event is zero), giving Y<R. These contradict Z<Y.

Thus the common zero code is injective on the union of both classes, and N1<=z!, proving (5). This argument does not assume that this adjacent-mark case is realized at small orders.

Finally (1) with m=1 gives u+z<=2h. If the sharp factorial in (5) has argument <=h we are done. Otherwise the other argument is <=h-1, and the crude bound twice that factorial pays because 2(h-1)!<=h! for h>=2. Two distinct assignments require at least two positive starts and the distinct forced zero at the smallest initial nonzero label, hence p>=3 and h>=2 (each initially nonzero label is occupied). The smaller h cases are already unique. This proves the theorem.

## 4. Exact diagnostics and limitations

The stronger shortcut N1<=(l-J)! is false in general. For c=(2,2,0,0,2,2), w=(3,0,3,0,1,0,1,0), there are four histories (two choices of order of the independent first long/zero pairs and two choices of order of the remaining unit/zero pairs), all with carry one at odd events. Here u=2, h=3, so 4>2!=2 but 4<=3!=6. This is not a counterexample to the conjecture.

[Literal C++ diagnostic](virtual_internal45.cpp), compiled g++ -std=c++17 -O3, args 9: exhaustive all ternary entry states through nine labels, pruning only non-carry-one odd events and positive-token counts outside m<=1, retaining J>=2. PASS: 6,361,361 word fibers / 12,172,515 histories, m=0: 4,516,824 fibers; m=1: 1,844,537; 148,401 two-configuration ambiguities (62,659 both marked, 14,087 both ordinary, 71,655 mixed). Adjacent-mark residual count zero, so that part is an analytic proof, not empirically confirmed by this run. Checks include exact factorial bound, class sizes, structural swaps and zero code if triggered; 8,495 violations of the stronger odd-only shortcut.

[Lean](VirtualInternal45.lean), Lean 4.36.0-rc2: compiled with --error=hasSorry -DwarningAsError=true, 13 named axiom reports, standard propext/Quot.sound and in one ordering lemma Classical.choice; concrete thresholds axiom-free. The formal file proves the scalar reserve and ordering contradictions, not the complete virtual-matching/parking bridge.

This closes a new all-order carry-one regime; it does not bound arbitrary odd carries, does not claim that every word has m<=1, and does not resolve the unrestricted conjecture. The inherited virtual projection, regular matching and chain separation are prior A29 results; the internal-positive two-parity reserve and the two-token joint code are new here. Independent mathematical review and external novelty assessment remain pending.
