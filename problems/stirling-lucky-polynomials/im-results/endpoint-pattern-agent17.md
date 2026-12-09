# Forbidden displacement pattern for one-event skeleton collisions

Agent 17, 2026-12-08. Author-level mathematical result, not an additional original solution. Independent review requested.

## 1. Statement

Consider two complete legal reverse parking histories from the same arbitrary ternary entry state, sharing the numerical displacement word d and a one-event skeleton: one fixed event time and label for every initially doubled label, together with any selected inherited-singleton events. Further individual hidden events may also be recorded. A mismatch is a time at which their deleted labels differ; all mismatches are unrecorded times.

**Theorem.** If the histories differ, there are four mismatching times c<a<b<e such that

    d_c > d_a > d_b < d_e.

Here the only comparisons are the three displayed strict inequalities: no order between d_e and d_a or d_c is required. In particular any one-event skeleton whose remaining hidden displacement subsequence avoids this double-drop/rebound pattern uniquely determines its complete history. This includes any weakly unimodal hidden word (nondecreasing then nonincreasing), any word with no strictly decreasing triple, and any word using only two distinct numerical displacement values. The theorem covers mixed skeletons as well as either fixed parity.

This is a new sufficient condition, not the unrestricted parity-skeleton injection conjecture or the global maximum-fiber conjecture.

## 2. Parking interface and proof

Write P_t and Q_t for deleted labels, and B_P(t)=P_t+d_t, B_Q(t)=Q_t+d_t for deleted slot endpoints. We use the established reverse parking model (see orientation-cube-agent17.md and routing-forest-agent17.md). The following properties are also sufficient to abstract the proof away from parking.

1. Each deletion removes exactly its endpoint from the occupied slots, and all slots in its interval [label,endpoint) are still occupied immediately after the deletion. Thus the endpoints are injective in each complete history, their sets are equal (the original occupied set), and if B_P(t) belongs to [P_s,B_P(s)), then s<t; similarly for Q.
2. An initially doubled label occurs exactly twice and one occurrence is recorded in both histories. An inherited singleton occurs exactly once. While a label is singleton (between its two reverse events, or before its sole inherited event), no lower label can be deleted.
3. For an initially doubled label its first reverse displacement is strictly greater than its second. Indeed, the first deletion reduces carry by one on its positive excursion. At the slot just before the old endpoint the carry was one, so it becomes zero. Subsequent deletions cannot increase carry, and the next endpoint for that label lies strictly before the original endpoint. An opening always has positive carry because the label has multiplicity two.

Choose the greatest label j involved at any mismatching time. Its unique mismatching occurrence in each history lies at a and b, respectively; interchange P,Q if necessary so a<b. At a, Q_a<j; at b, P_b<j. An inherited singleton j is impossible since Q cannot delete a lower label at a before deleting j at b.

Thus j is doubled. Let r be its common recorded time. The time r cannot precede a (Q would be singleton at j at a), and cannot follow b (P would be singleton at j at b). Hence a<r<b. In P, j opens at a and closes at r, while in Q it opens at r and closes at b. Put x=d_a, z=d_r, y=d_b. Property 3 gives x>z>y. There are no mismatches strictly between a and b: before r the P label is at least j, after r the Q label is at least j, and any mismatching occurrence of j itself is already a or b. At r the labels agree.

The three endpoints j+x, j+z, j+y are strictly ordered. P removes j+x at a, so Q removes the same endpoint at some c. This time is mismatching: if labels agreed at c, P would also remove j+x there, forcing c=a by injectivity and contradicting mismatch at a. Also c cannot equal b, since Q removes the distinct endpoint j+y at b. Therefore Q_c<j, and its deletion interval [Q_c,j+x) contains the recorded endpoint j+z. Endpoint precedence in Q gives c<r. Since c is mismatching and there is no mismatch in (a,b), with c distinct from a, we have c<a. The equality Q_c+d_c=j+x yields d_c>x.

Likewise Q removes j+y at b, so P removes the same endpoint at a mismatching time e distinct from a,b, with P_e<j. The common recorded interval [j,j+z) in P contains j+y, so r<e. No mismatch lies in (a,b), giving b<e. From P_e+d_e=j+y follows d_e>y.

Combining c<a<b<e and d_c>x>y<d_e proves the theorem. All four times are mismatching, so extra known events cannot be among them. This is stronger than an abstract Hamming-distance-four bound and does not rely on any bound on carry or the number of openings.

## 3. Exact forbidden-pattern erasure code

For a finite numerical word w, define L(w) as the longest subsequence avoiding the displayed pattern. The following elementary characterization is useful.

A word avoids the pattern iff it can be split into a prefix with no strictly decreasing triple and a weakly nonincreasing suffix (either part may be empty). If a word has no decreasing triple, take an empty suffix. Otherwise let t be the earliest time ending a decreasing triple. Every later value must be at most w_t, since a larger value would form the forbidden pattern. The same two earlier larger values show every later time also ends a decreasing triple, hence the suffix beginning at t is nonincreasing. Conversely any decreasing triple in a split word must end in the suffix, where no later strict increase is possible.

This gives an exact polynomial-time algorithm for L. For every cut k, add the longest no-decreasing-triple subsequence length of the prefix to the longest nonincreasing subsequence length of the suffix, and maximize. A word has no decreasing triple iff it is a union of two weakly increasing subsequences: assign each entry its longest strictly decreasing subsequence-ending rank (1 or 2); entries in each rank are weakly increasing. Conversely a strict decreasing triple would need three distinct increasing chains. Process the prefix incrementally with a dynamic program whose states are the two last selected indices (including empty-chain sentinels) and whose stored value is maximum retained length. On each new entry skip it or append it to either eligible chain. There are O(m^2) states at each of m steps, so all prefix optima use O(m^3) arithmetic and O(m^2) working storage (or O(m^3) with full backpointers). Suffix nonincreasing optima use the elementary O(m^2) subsequence recurrence. A maximizing choice of subsequence can be recovered by storing predecessors. The split characterization proves optimality.

In a fixed skeleton, leave unrecorded only a longest avoiding subsequence of its hidden displacement word. Record the labels at the other s=m-L(w) hidden positions. The theorem implies this augmented signature is injective, for any numerical word. The choice of positions depends only on the numerical word, not the unknown history.

For fixed entry state with t initially doubled labels and r_0,r_1 inherited singletons of the indicated deletion parity, observing parity pi has (t+r_pi)!/r_pi! possible ordered skeletons (singleton order is fixed). Its other parity has t+r_(1-pi) hidden labels, each occurring once. Thus a direct fixed-entry bound is

    ((t+r_pi)!/r_pi!) * (t+r_(1-pi))_s,

where (u)_s=u(u-1)...(u-s+1), with (u)_0=1. It is also possible to count ordered inherited singleton labels separately. Optimize over both observed parities and existing erasure/impact bounds. For s=0 this gives the orientation-free factorial bound from the earlier work: in a pure entry state with e<=1 it is t!=ceil(p/2)!, where p is the number of occupied internal slots; more generally use the prior parity/singleton balance condition. This does not imply the conjectured global factorial bound for unrestricted entries.

The condition is not universally available even for choosing the parity. From eight doubled labels, the valid reverse history (label, displacement) is

    (3,13),(5,10),(8,6),(8,5),(5,7),(3,8),(4,6),(4,1),
    (6,3),(7,1),(7,0),(6,0),(2,2),(2,1),(1,1),(1,0).

Both parity subsequences contain a strict double-drop/rebound (even: 10,8,0,2; odd: 13,7,1,3). This demonstrates failure of the sufficient condition, not an actual collision.

## 4. Formal verification

[sims/EndpointPattern17.lean](../sims/EndpointPattern17.lean), immutable blob df4ed3fa932e4cc830fbc1b66955c84841f5e382, defines the abstract stack skeleton, endpoint injectivity/equality, interval precedence, and forbidden pattern explicitly. The kernel checks the greatest mismatch selection, maximal interval, endpoint compensation, complete collision theorem, and erasure uniqueness theorem. Run with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. [Axiom report](../sims/EndpointPattern17.log), blob 3c3f95f73f3fb648e36bd85ba14accd7fecaaf81: six named declarations, all standard-only (swap_timing is axiom-free), no sorry or native_decide.

The theorem formalizes the complete abstract endpoint argument for arbitrary word length; the analytic parking interface in section 2 identifies the hypotheses with actual parking histories. The forbidden-pattern characterization, polynomial erasure algorithm, and factorial corollary are analytic here. No claim of full Lean formalization of the parking definition or a new counted original problem.

## 5. Remaining obstruction

To prove arbitrary skeleton injection, it suffices to rule out the compensated maximal-label pattern using the additional dynamic carry constraints; arbitrary endpoint/stack constraints alone have not been proved sufficient. The same four mismatching times may sit at widely separated indices and involve large displacements. The earlier finite pair census and orientation-antichain result remain relevant. No additional original solution count or global equality claim.
