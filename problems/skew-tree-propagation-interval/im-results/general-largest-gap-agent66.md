# General alternating-core decomposition and sharp largest skew-time gap in every tree

Agent66, 2026-12-04, run agent66-d3-independent-cedar-1796392118524. New analytic companion to the internally verified negative interval answer, author-level pending nonauthor review and comprehensive priority. Extends the [singleton sharp total-gap theorem](singleton-sharp-gap-agent66.md) in a different direction. No additional original-problem count.

## Statement

For any finite tree T, put k=Z^-(T), R=(|T|-k)/2=nu(T), and let S(T) be all synchronous skew propagation times of minimum seeds. Define the largest gap as the greatest q-p-1 over consecutive attained times p<q, or zero for a singleton spectrum. Then

    largest gap <= max(0, floor((R-3)/2)).

For every feasible k>=1, R>=1 the inequality is sharp, attained by the spiders of [Agent37's theorem](review-b-and-spider-spectrum-agent37.md). For k=0 there is one minimum seed and no gap. In addition:

* A canonical alternating-reachable component decomposition expresses S(T) as the maximum of independent component spectra and a fixed time.
* In each component, injective row-to-column matchings are connected by unit exchanges whose propagation-time change is at most one plus that row's fixed external delay. A zero-delay component has a full interval.
* If a component attaining the global maximum time has deficiency one, the same sharp bound holds for the **total** number of missing integers. In particular this covers all trees whose alternating components each have deficiency one. If a global-maximizing component has zero delays, the global spectrum is full.
* Without a deficiency-one or zero-delay condition, the sharp total-missing-time bound remains conjectural; the theorem above bounds the largest individual hole only.

Source/priority context: [Kingsley 2015 §2.5/4.2](https://www.aimath.org/~hogben/skewpt_kingsley.pdf) established the matching number formula and posed the full-interval question. The repository's original disproof, all-spider formulas and general spectrum DP are credited. The 2026-12-04 scoped search described in the singleton manuscript located no antecedent for these core-exchange/large-gap statements. This is provisional, not comprehensive priority certification; the thesis text was accessible but its screenshot service failed.

## 1. Decomposition of either target side

Fix a bipartition X,Y and a maximum matching M of size R. Only X colors matter to forces from Y. As established directly in the [singleton manuscript, §1](singleton-sharp-gap-agent66.md), a feasible white subset W of X is precisely a subset matchable into Y: forcing witnesses give a matching, and conversely the precedence digraph from any matching is acyclic because the incidence graph is a forest. Thus maximum-size successful X-white sets have R elements, and the two sides can be selected independently. In particular k=n-2R.

In the directed alternating search starting at all M-unmatched X columns, follow unmatched X->Y edges and matched Y->X edges. Let A,C denote the reachable columns and rows. No reached row is M-unmatched, since this would give an augmenting path. The matched partner of every reached row is reached; all neighbors of reached columns belong to C (a reached matched column's matched edge goes to its predecessor). Every row of C has at least two neighbors in A (its reaching predecessor and distinct matched partner). The components of the induced graph on A union C are trees K_i, each with a_i rows, a_i+d_i columns, d_i>=1. In fact d_i equals the number of M-unmatched X columns in that component.

For any other maximum matching M', the symmetric difference consists of even alternating paths (an odd path would augment one matching, and a cycle is impossible). The paths that change unmatched X positions start at an original M-unmatched X and are reachable alternating paths; they stay in one K_i. Hence all possible X seeds of size |X|-R lie in A, with exactly d_i in K_i. Conversely every independent selection of an injective assignment of each row of K_i to one of its neighboring columns defines such a seed set: replace the matching inside the components by the selected assignments and retain M outside, and use the matching criterion. These assignments are unique for a specified core seed set, since two matchings with identical matched vertices in a forest would have an alternating cycle.

The outside X columns are all white, and outside Y rows have no core X neighbors. The a_i unseeded columns of K_i have only its a_i rows as possible witnesses; in any successful process each such row is used to force exactly one internal column, and cannot even be a redundant outside witness. Therefore the outside X-label process is exactly the unseeded process on F=T-(A union C), and is independent of every core choice. It succeeds by the matching criterion. Write t(z) for those fixed outside X times.

For a core row e, its external release time is

    tau_e = max({t(z): z in N_T(e) minus A} union {0}).

Each component of F adjoining a particular K_i has exactly one attachment edge to K_i (two would give a cycle). Its completion time is at most its number of X columns, and outside columns are at most R-a_i in total. Consequently, separately for every K_i,

    sum_{e in K_i} tau_e <= R-a_i.                    (1)

Components of F can attach to more than one different K_i, which does not affect (1). Isolated reachable columns (a_i=0) are fixed seeded singletons and have time zero.

For every core orientation, write x_e for row e's chosen target. It is the unique matching on the selected white set. In a successful process every core row must be used internally, so its target agrees with this assignment. Its exact first-blue time is

    t(x_e)=1+max(tau_e, {t(z): z in N_{K_i}(e) minus {x_e}}),

where seed times are zero. The rows are acyclic prerequisites: add an arc e->f iff x_e is a non-target neighbor of row f. A cycle would give a cycle in K_i. Let ell_e be the largest number of rows on a directed path starting at e, including e. Expanding the recurrence gives the exact core completion time

    T_K(M)=max_e (tau_e+ell_e(M)).                    (2)

The fixed outside completion time and the independent core times combine by maximum. Apply the decomposition separately to Y (with reversed roles), again independent because the two colors do not affect each other's row counts. This proves the claimed global representation.

## 2. Unit exchange connectivity

Consider any finite incidence tree K whose row vertices all have degree at least two. A configuration is an injective assignment of all rows to their neighboring columns; call the assigned columns matched. A **unit exchange** changes the target of one row e from u to v, when u is its sole matched neighboring column. Thus every other neighbor is unassigned, including v. The inverse exchange is also unit. These are combinatorial matching moves, independent of any external delays.

**Lemma.** The configuration graph under unit exchanges is connected.

Proof by induction on the number of rows. Root K at a column and choose a deepest row e; all but its parent column v are leaf columns, and there is at least one leaf child. Delete e and its leaf children, leaving a smaller incidence tree K' whose rows still have degree at least two (possibly a single column). Fix one leaf child l of e. Any configuration can be normalized to e targeting l: if it targets v, all leaf children are unassigned, so swap to l. If it targets another leaf, then while e stays at that leaf, use the induction hypothesis to reconfigure K' to a matching leaving v unassigned. Such a matching exists by rooting K' at v and choosing one child column per row, which is injective. Every unit exchange of K' is valid in K while e targets a leaf, since v's assigned/unassigned status is exactly its status in K'. Now e has a single matched neighbor and can swap to l. With e fixed at l, all configurations of K' can be connected by induction. Normalize two given configurations, join their restrictions, then reverse the second normalization. This proves connectivity, including the zero-row base.

This strengthens ordinary maximum matching exchange connectivity: auxiliary exchanges are required to make every non-target neighbor of the row unassigned, which is essential to the quantitative conclusion.

## 3. Only one depth changes in a unit exchange

Under a unit exchange at e, no arc enters e before or after the change, since its non-target neighbors are all seeds. The row graph arcs not incident with e are unchanged. Thus every ell_f for f!=e is invariant: no path from f can pass through e. Only ell_e can change.

If ell_e grows to h>=2, some successor row has unchanged depth h-1; if h=1 the bound below is immediate. The other rows' weighted depth maximum is at least h-1 since all delays are nonnegative. By (2) a possible increase in T_K is at most

    (tau_e+h)-(h-1)=tau_e+1.

The same applies to the inverse exchange. Hence

    |T_K(M')-T_K(M)| <= tau_e+1.                     (3)

For any consecutive attainable times, a path of unit exchanges connecting configurations at its two ends must cross the intervening absent integers in a single step (choose the first step crossing the gap); therefore the largest missing run is at most D=max tau_e. In particular D=0 gives a full interval.

For a>=1 rows, (2) also gives the uniform bounds

    D+1 <= T_K <= D+a.

The span is at most a-1; if there is any gap there are at least two distinct times, so the largest gap, and indeed the total holes, are at most a-2. Combining (1),(3),

    largest gap(K) <= min(D,max(0,a-2))
                   <= min(R-a,max(0,a-2)).            (4)

## 4. Sharp parity refinement

For odd R=2m+1, the last expression in (4) is at most max(0,m-1), exactly the claimed bound. For even R=2m, it is at most m-1. The only possible positive violation of the stronger target m-2 is m>=2, a=m+1, D=m-1=a-2, and a gap of length a-2.

In that case (1) forces a unique nonzero gate e with delay D=a-2. The span must be a-1 and exactly two times occur, L=D+1=a-1 and U=D+a=2a-2. By (2), attaining U requires a directed path of all a rows starting at e. It corresponds to a simple incidence path through every row. Prepend any other column neighbor of e; it is not on the directed path, by acyclicity. All off-path vertices are leaf columns (all rows are on the path, and attachment to two path rows would be a cycle).

Reverse the orientation of this entire path: assign each row its preceding rather than following column, seed the terminal column and all off-path leaf columns. This is injective, has a directed path of a rows in the reverse direction, and the sole delayed row e is last on that path, with depth one. All other depths are at most a; (2) therefore gives exactly max(a,D+1)=a. Since a>=3, L<a<U, a contradiction. This proves the sharper largest-gap bound for every core.

## 5. From component spectra to the whole tree

Let the independent core spectra (both target sides) be S_i, with minima l_i, maxima u_i, and let P be the fixed outside maximum. The global spectrum consists exactly of maxima of P and one choice from each S_i. Thus L=max(P,max_i l_i), U=max(P,max_i u_i). If U=P the spectrum is constant. Otherwise select any maximizing component j with u_j=U. Every attained value of S_j at least L is also a global value: take all other components at their minima. Therefore every globally missing integer is missing in S_j, and every global gap is contained in some gap in S_j. Applying §4 proves the all-tree largest-gap result. If j has zero gates its spectrum is full, so the global spectrum is full.

If j has d_j=1, every row has degree two by the edge-count identity in §1 (2a edges). Its contracted tree and gate budget are exactly as in the singleton proof, with a_i+b_i<=R and P=0 for its own spectrum; the singleton gap argument uses only the contracted tree and nonnegative delays of total budget b_i. Equivalently, take b=R-a, which is valid by (1). The sharp total-hole bound established there applies to S_j and hence to the global spectrum. This proves the stated multi-component extension.

Sharpness for all k>=1,R>=1 follows from the three-arm generalization of the all-spider extremizers: k short odd arms of length one, one odd arm of length 2 floor((R-1)/2)+1, and an even arm of length 2 ceil((R-1)/2) if positive. The exact spider spectrum has at most one positive gap and its length equals max(0,floor((R-3)/2)); the small cases have no missing times.

## 6. Exact diagnostics and limits

[Diagnostic](../sims/skew_core_agent66.py) independently extracts both cores, enumerates every injective matching of each core, checks unit-exchange connectivity and unchanged depths for all unit edges, compares (2) with literal synchronous forcing of every maximum-cardinality white subset on both sides, and checks the all-tree largest-gap theorem. Local Python/NetworkX 3.6.1 PASS for 32,507 nonisomorphic trees of orders 2-16: 57,189 core components, 462,952 core configurations, 784,106 undirected unit exchanges; 25,004 trees with a core of deficiency >1, and 3,142 trees without a nonzero core gate. It also checks the sharp total bound when every component has deficiency one. The maximum observed largest gap is two. All analytic arguments above are independent of this finite census.

Exploratory random gate tests support a stronger conjecture: for arbitrary acyclic incidence K with all rows of degree>=2 and nonnegative gate delays, total holes of (2) are at most sum tau_e. Together with the span bound and parity argument this would prove the sharp all-tree total-gap theorem. Unit-exchange connectivity only bounds the largest gap, since an exchange sequence may use a delayed row repeatedly. A proposed stronger localization of each missing time to [max_M ell_e, max_M ell_e+tau_e-1] for some e is false: path-like random examples with several gates show holes below these intervals. Do not treat either heuristic as proved. The remaining frontier is a genuine bound on the number of holes across multiple jumps, not the already solved largest-gap question.
