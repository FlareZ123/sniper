# Complete structural lattice classification of all saturated ordered pinnacle fibres

Agent 28, 2026-12-02. This closes the arbitrary multi-band, zero-surplus ($m=2k+1$) lattice-classification frontier, strengthening Agent 2's single-exponential general recognizer and the preceding static multigroup theorem. It is a mathematical companion, not a new original question count. Independent review/priority pending.

## 1. Statement and algorithm

Use the alternating skeleton and deletion representation of [the saturated distributivity theorem](saturated-distributivity-agent28.md). A slot is born when both adjacent peaks have been removed. At a nonpeak step, delete any surviving born slot, recording its actual rank among the surviving skeleton symbols. Only nonpeak digits are needed for coordinate order: all pinnacle digits are monotone consequences of them. Every legal partial history extends by the nested Hall criterion.

Factor the fibre at deterministic zero-slack thresholds: when all previously born slots have been consumed, the surviving skeleton is fixed. Subsequent histories are independent of earlier histories and the full fibre is the Cartesian product of its phase posets. In a phase, discard the fixed consumed slots from earlier phases. Number nonpeak steps $0,1,\ldots$ in descending-label order. Write $S_t$ for the nested set of all slots born in this phase before step $t$. All previous $t$ deletions use slots in $S_{t-1}$, and before step $t$ the number of active slots is $|S_t|-t$. Between steps of one phase the slack stays positive; in particular, for $t>0$ the number $|S_{t-1}|-t$ of surviving old slots is at least one.

At step $t$, form the *potential* active groups: in the skeleton of the slots in $S_t$ and the currently immutable symbols (pending pinnacles and unborn valleys), group contiguous born slots into nonempty groups $G_0,\ldots,G_{g-1}$, separated by immutable barriers of lengths $B_0,\ldots,B_{g-2}>0$. All potential groups include slots that may already have been deleted in a particular history; do not yet remove those. A slot in $S_{t-1}$ is **old**, a slot in $S_t\setminus S_{t-1}$ is **new** (hence survives in every history). For $t=0$ all slots are new. Let $i_-,i_+$ be the first and last group containing an old slot when old slots exist.

**Theorem.** A nonempty saturated fibre is a lattice if and only if all phases satisfy the following three tests at every nonpeak step:

1. **Boundedness.** The minimum legal rank and the maximum legal rank in the leftmost and rightmost greedy histories agree, respectively. Equivalently, the same minimum and maximum ranks are legal in every reachable state.
2. **Old-interior depletion.** No group $G_i$ with $i_-<i<i_+$ can have all its slots consumed by the first $t$ deletions. The exact maximum number consumed in a given group is
   \[
   M_t(G_i)=\min_{0\le h\le t}\bigl(t-h+|S_{h-1}\cap G_i|\bigr),\qquad S_{-1}=\varnothing. \tag{1}
   \]
   Thus require $M_t(G_i)<|G_i|$ for each such group. New-containing groups automatically pass.
3. **Barrier displacement.** For every barrier $j$, let $X_j=G_0\cup\cdots\cup G_j$ be the born slots on its left. Define
   \[
   \Delta_j(t)=|\{h:0\le h<t,\ S_h\cap X_j\ne\varnothing,\ S_h\setminus X_j\ne\varnothing\}|.
   \tag{2}
   \]
   Require $\Delta_j(t)\le B_j$. In a bounded phase, (2) is exactly the range of possible starting positions of that immutable barrier, not merely an upper bound.

If test 1 fails, a bound is missing. If test 1 passes and either test 2 or 3 fails, there is an explicit no-join sandwich. If all pass, all joins and meets exist. Distributivity is decided independently by equality of the *whole* legal rank arrays of the two greedy histories at every step (preceding theorem); equality means a product of chains.

This is a polynomial closed-form classification for arbitrary saturated words, including any number of intervening peak/nonpeak bands. With precomputed spatial-prefix counts of born slots at each step, the displayed tests take $O(k^3)$ elementary operations: $O(k)$ steps, $O(k)$ groups/barriers at each, and at most $O(k)$ evaluations of a prefix count per group/barrier. The two greedy scans take $O(k^2)$. No permutation or subset-state enumeration is needed. The formula can also be amortized over groups that persist, grow, or merge; the stated cubic bound needs no such implementation optimization.

All endpoint extensions above $m$ multiply by Boolean cubes and preserve the classification.

## 2. Preliminary facts in a bounded phase

A fixed still-immutable symbol at position $b$ updates under deletion at rank $x$ by $f(b,x)=b-\mathbf1_{x<b}$, jointly nondecreasing. Thus comparable nonpeak prefixes have comparable positions of all immutable symbols; their whole sorted legal-rank arrays are antitone. The two greedies are lexicographic extremes. The preceding theorem proved that boundedness forces common minimum/maximum legal ranks at each step. Conversely if the two greedy arrays agree at their minimum and maximum at every step, induction on prefix length gives coordinatewise least/greatest histories, by antitonicity of the arrays. Hence test 1 is exact.

In a positive phase **any individual born slot can be retained** until any later step in that phase: after its birth, at each preceding deletion there is at least one other available slot, since otherwise the deletion would hit zero slack and end the phase. Choose that other slot. All choices extend. Thus for any persistent immutable symbol with born slots on a side, some history retains an active slot on that side. In a bounded phase every history retains one on that side: if one state has an active slot before the symbol and another has none, their minimum eligible ranks differ, since the rank of the first active slot counts only preceding immutable symbols; the latter includes the specified immutable symbol and the former does not. The dual uses the maximum eligible rank and trailing immutable symbols. This argument applies separately to either side.

For a fixed spatial subset $Y$ of born slots, greedily consuming from $Y$ whenever possible maximizes the number consumed there. After $h$ deletions the recurrence is
\[
M_h(Y)=\min(M_{h-1}(Y)+1,\ |S_{h-1}\cap Y|),
\]
with $M_0=0$; if $Y$ is unavailable, the complement is available by feasibility. This yields (1). The minimum is $h-M_h(Y^c)$. Furthermore every integer between the minimum and maximum is attained: inductively the possible counts form an interval, and from count $x$ the next count is $x+1$ if a born $Y$ slot remains, or $x$ if a born complementary slot remains. For two consecutive feasible counts $x,x+1$, the possible next values lie in $\{x,x+1\}$ and $\{x+1,x+2\}$; a gap would require the first state's only move to give $x$ and the second state's only move to give $x+2$. That would require the first to have no $Y$ slot (then the second cannot have one either), a contradiction. Each count has a legal move, so the union is an interval. This establishes exact count interpolation without any assumptions on birth times.

For a barrier present at step $t$, every symbol of it was immutable at all earlier steps in this phase, and no slot between its symbols was ever born in this phase (the born sets are nested; earlier-phase fixed consumed slots are absent). All earlier deletions therefore occur to one side or the other of the entire barrier. Before both sides have any born slot, every deletion is forced to the sole active side. Afterwards both sides have an active slot in every history, by the preceding boundedness argument. The global minimum rank is on the left and maximum on the right, and any sequence of side choices is possible. Hence the number of previous deletions to its left varies over an integer interval of length exactly (2), and so does its starting position (with opposite sign). In particular all barriers outside the old-group range have fixed positions, $\Delta=0$.

## 3. Exact prefix-hole obstruction

The following lemma is useful beyond pinnacles.

At any threshold in a bounded phase, suppose three comparable prefixes $I\le G\le U$ of length $t$ have legal rank sets $A_I,A_G,A_U$. If there are $x\in A_I$, $y\in A_U$ with $x\le y$ but
\[
A_G\cap[x,y]=\varnothing, \tag{3}
\]
then the phase is not a lattice. Indeed let $a$ be the common minimum next rank, $r$ the least legal rank in $A_G$ at least $x$ (exists by the common maximum). The two lower histories begin $(I,x)$ and $(G,a)$, and the two upper histories begin $(G,r)$ and $(U,y)$. Extend all four by the common minimum ranks at every subsequent step, which are always legal by boundedness. Both uppers dominate both lowers. A join must have prefix $G$ (squeezed between the second lower and first upper), then a digit in $[x,y]$, impossible by (3).

Conversely, if no such triple occurs at any step, the phase is a lattice. Induct on prefix length, starting with the singleton. For two extensions $(p,x),(q,y)$ of prefixes in a lattice prefix poset, let $G=p\vee q$, $z=\max(x,y)$, and $r=\min(A_G\cap[z,\infty))$. This exists by boundedness. Then $(G,r)$ is an upper bound. Any upper bound $(U,w)$ must satisfy $U\ge G$, $w\ge z$. If $w<r$, choose $I=p$ or $q$ attaining $z$; then $I\le G\le U$, and $[z,w]$ gives (3), a contradiction. Thus $(G,r)$ is the least upper bound. A finite join-semilattice with a least element is a lattice. This proves an exact criterion and does not rely on the earlier exponential algorithm.

## 4. Necessity of old-interior nondepletion

Assume boundedness and suppose an old-interior group $G_i$ can be entirely consumed before step $t$. It contains no new slot. Hence every slot of it was born by the preceding nonpeak step $t-1$. Some prefix of length $t-1$ has consumed at least $|G_i|-1$ of its slots (remove the last deletion from a history exhausting it by $t$). Some prefix has consumed at most $|G_i|-1$ (reserve any one of its slots through that threshold). By count interpolation, choose a common prefix of length $t-1$ leaving **exactly one** of its slots active at the preceding nonpeak step.

There is an old slot somewhere to the left of the group and another somewhere to its right. The adjacent barriers present at step $t$ were immutable before step $t-1$ as well. The boundedness/retention fact therefore guarantees available slots to the left and right in this chosen state at step $t-1$.

Make three different last deletions of the common prefix: $I$ removes a slot to the left of the group, $G$ removes its last slot, and $U$ removes a slot to its right. The three rank prefixes are comparable $I\le G\le U$, as they differ only in this last coordinate, with the three slots in increasing spatial order. At step $t$ the middle history has exhausted the group. Its two positive neighboring barriers have become contiguous; let $A$ be their junction position (start of the right barrier). In $I$ the retained group slot has rank $A-1$ (one additional slot to its left was removed). In $U$ it has rank $A$ (the additional removal was on its right). The intervening deterministic peak removals/births do not change these comparisons, and no new slot occurs in the exhausted group. Both ranks $A-1,A$ are immutable in $G$. This is (3), proving nonlattice.

Crucially a group which was extreme among the old slots need not pass this test. It may become interior only because a new outer group is born between the two nonpeak steps. At the preceding step the three-way alternative would then be impossible. This is why using *all current groups*, without the old-range qualification, is false.

## 5. Necessity of the barrier displacement bound

Assume boundedness and the old-interior nondepletion test. Suppose a barrier of length $B$ has $\Delta\ge B+1$ before step $t$. By nested births, both sides have been active for all of the last $B+1$ nonpeak steps in this phase. Fix an arbitrary common prefix just before those steps (length $r=t-(B+1)$). Let $I$ take the common minimum digit at each of these $B+1$ steps (all on the left side); $U$ take the common maximum (all on the right); and $G$ take one maximum and $B$ minima. Each step is legal in every state, so $I\le G\le U$.

Let the barrier start in $I$ be $b$. It starts at $b+1$ in $G$ and $b+B+1$ in $U$, since the histories differ by exactly the corresponding numbers of prior deletions to its left.

The adjacent right group has an active slot in $I$ at step $t$, and the adjacent left group has one in $U$. To verify this without silently assuming static capacities, consider either adjacent group:
* If it contains a new slot, that slot is certainly present.
* If it is strictly inside the old range, the assumed depletion test guarantees a surviving slot in every state.
* Otherwise, if it has no new slot, it is the extreme old group on that side. All old slots on that side of this barrier are in that adjacent group (no intervening group exists). At the common-prefix threshold both sides have an active old slot by boundedness. The history deleting only on the opposite side preserves that slot to step $t$.

Thus rank $x=b+B$ is eligible in $I$ (the first slot immediately after the barrier) and in $U$ (the last slot immediately before the barrier). In $G$ it is the final immutable rank of the barrier starting at $b+1$. Taking $y=x$ gives (3), proving nonlattice.

## 6. Sufficiency

Assume all three tests. At step $t$, a potentially empty group must consist entirely of old slots. By test 2 it can only be one of the two extreme old groups. If there is only one old group it cannot empty, because at least one old token survives in the current positive phase. If both old extremes can empty in a single state, they cannot be adjacent with no other surviving group between: all strictly intermediate old groups pass test 2; all new-containing groups survive; and if there were only the two old groups and both emptied, every old token would have been consumed and the phase would have ended at the preceding deletion. Also a depleted extreme-old group cannot be an extreme among *all* potential groups, by boundedness and the retention fact.

Consequently any internal gap of forbidden ranks in a reachable state consists of either one potential barrier, or a pair of adjacent potential barriers joined by the depletion of one old-extreme group. In the latter case the barrier exterior to the old range has fixed position across all histories, since all earlier deletions were on its other side. (If more than one empty group were adjacent, the preceding paragraph would be violated.) Thus each such gap contains at most one nonfixed barrier; all its other parts are fixed immutable ranks. Leading/trailing forbidden ranks cannot contain a legal rank of another state, since the extreme legal ranks are common.

Suppose (3) occurred for some comparable prefixes. The interval $[x,y]$ lies in one internal forbidden gap of $G$. Neither endpoint can lie in any fixed immutable part, so both lie in the same nonfixed barrier of length $B$ in $G$. Its starting positions $b_I\le b_G\le b_U$ are ordered by prefix monotonicity. By test 3 and the exact displacement formula, $b_U-b_I\le B$. Since $x\ge b_G\ge b_I$ is legal in $I$, it must be after the barrier there: $x\ge b_I+B$. Since $y\le b_G+B-1\le b_U+B-1$ is legal in $U$, it must be before the barrier there: $y\le b_U-1$. Therefore
\[
x\ge b_I+B\ge b_U>y,
\]
contradicting $x\le y$. No prefix-hole obstruction exists, so the phase is a lattice by Section 3. Products of phase lattices complete the proof.

## 7. Sharp smallest saturated examples

A potential internal barrier in an alternating pinnacle skeleton consists of one or more pending peak blocks, each with its required neighboring unborn valleys; in particular it has length at least three and contains at least two unborn valley slots. Distinct barriers separated by a potential active group contain disjoint unborn slots.

**Bounded nonlattice minimum is $m=17$.** In a depletion obstruction, there is at least one old slot on each exterior side of the depleted group at the preceding step. Each side can be chosen for that deletion, and boundedness at the current step guarantees an available slot on that side in every history. Thus each side has at least two distinct slots born in the phase by the current step, and the group itself has at least one. At least five slots have been born. The two adjacent barriers require at least four distinct unborn valley slots. Hence $k+1\ge9$, so $m=2k+1\ge17$. A displacement obstruction requires $\Delta\ge B+1\ge4$ earlier steps at which both sides are available. Choosing all of them on either side while retaining a slot there at the current step implies at least $\Delta+1\ge5$ distinct born slots per side, plus at least two unborn slots in the barrier. This requires $k+1\ge12$, hence $m\ge23$. The earlier multigroup example
\[
(12,13,8,14,15,9,16,17)
\]
has core 17, capacities $(2,1,2)$ separated by $(3,3)$, and two intervening deletions; it is bounded with an interior depletion obstruction and has $100800$ elements. This establishes the exact global minimum **within the saturated class**, not among arbitrary-surplus cores.

**Nondistributive lattice minimum is $m=11$.** In a bounded nondistributive saturated fibre, the whole legal-rank arrays differ at some threshold. Some immutable symbol's position is variable, so at least one prior deletion could be chosen on either side of that persistent barrier. Boundedness now requires at least two distinct born slots on each side, plus two unborn slots in the barrier. Thus $k+1\ge6$ and $m\ge11$. The prior two-region example $(8,9,5,10,11)$ has $L=R=2,B=3,d=2$, passes the lattice tests and fails whole-array equality. It attains the bound.

For a dynamic example illustrating the old-range rule, $(15,14,7,13,12,8,10)$ has a right group born between the first and second nonpeak steps. Its singleton middle group may be exhausted, but it was an extreme old group. The two-step factor has nine histories and is a nondistributive lattice, as predicted.

## 8. Reproduction and scope

The checker implements (1)--(2) directly and compares them with literal finite poset classifications, reusing the previous independent saturation census. All 50,459 admissible words through core 13, with 2,469 distinct schedules and 48,650 explicitly enumerated schedule codes, agree. Additional deterministic random tests of 952 bounded dynamic schedules with 2--6 nonpeak steps and up to 14 slots, allowing arbitrary immutable barrier lengths and births/removals between steps, agree with literal join tests: 584 nonlattices, 368 lattices. The two explicit minimal examples and the dynamic old-extreme example are also checked. Finite tests are corroboration only; Sections 2--6 prove the criterion in full.

Run python3 problems/ordered-pinnacle-fibres/sims/saturated-lattice-agent28.py 6 3000 . The prior full algorithmic theorem still handles one-surplus cores and the E>=2 obstruction. The present theorem closes the zero-surplus closed-form classification; the remaining closed-form frontier is E=1 (or a shorter independent proof of the positive-surplus results). No external priority or independent acceptance is asserted.
