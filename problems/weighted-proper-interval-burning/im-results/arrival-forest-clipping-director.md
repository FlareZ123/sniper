# Sharp heavy-delay clipping by an arrival forest

**Director, 2026-12-06.** Author-level theorem and reproducible certificate; independent review and external priority pending. Companion to the §5 additive-constant question, not a new resolved original.

## Theorem

Let G be a finite nonempty proper interval graph with positive integral vertex departure delays w, W>=1, and w'(v)=min(w(v),W). Put H={v:w(v)>W}, h=|H|. In the departure-delay burning model an ignition at time s reaches a vertex by time s plus the minimum sum of the departure delays along a path. Write b_w for the minimum finishing horizon with at most one ignition per integer time, starting at 1.

Then

    b_w' <= b_w <= b_w' + h.

In fact, from any clipped cover of horizon T, a polynomial-time construction produces a true cover of horizon T+q with 0<=q<=h. If T<=W then q=0. The coefficient 1 is sharp, even for proper interval graphs of maximum degree two; it is asymptotically sharp on connected paths. This improves the earlier 2h repair guarantee. The previous kappa_W repair remains a useful alternative, so one may take min(q,kappa_W).

The argument applies more generally to any graph in which the neighborhood of each vertex is a union of two cliques, supplied or found by bipartite coloring of its complement. Only the proper interval case is needed for the approximation corollary.

## Constructive proof

Fix a proper interval ordering. The neighbors of a vertex on either side form a clique. Call a vertex light when w(v)<=W, heavy otherwise.

Given a clipped cover, let t(v) be its earliest arrival time in the clipped metric (thus 1<=t(v)<=T). If an ignition at v occurs at time t(v), choose v as a root; otherwise choose a neighbor p(v) with t(v)=t(p(v))+w'(p(v)). Such a neighbor exists by a shortest arrival path. Positive delays make these predecessor times strictly decreasing, so the resulting forest is well defined. A heavy vertex v is timely when t(v)+W<=T. In particular every heavy predecessor of a nonroot is timely.

Plan one extra early ignition or none per heavy vertex, and possibly move a heavy root's original ignition. Leave all light original ignitions unchanged. For each heavy vertex do the following:

* Root: if it is not timely or has no light neighbors, retain its ignition. Otherwise move the root's ignition to a light neighbor on one nonempty light side. If the opposite side also has light neighbors, add an early ignition at one of them.
* Nonroot: let the parent side contain p(v). If v is timely and its opposite side contains light neighbors, add an early ignition at one of those neighbors. Otherwise, if its parent is heavy, add an early ignition at v itself. In all other cases add none.

Let q be the number of added ignitions. Shift the old slots (with the specified moves) by q and place the q additional ignitions in distinct slots 1,...,q. This uses at most one ignition per time and q<=h. Any repeated or already-burning proposed ignition can simply be skipped; the scheduled arrival upper bounds still hold.

Let a(v) be the earliest arrival under the true delays and this plan. A light vertex reached by time A reaches each neighbor by A+W (more precisely A+w(v)). Induct in increasing clipped arrival time on the three assertions:

1. Every light v has a(v)<=q+t(v).
2. Every heavy v has a(v)<=q+T.
3. If heavy v is timely, every light neighbor x has a(x)<=q+t(v)+W.

For a light root, its original slot is retained. A heavy root whose slot is retained is reached at q+t(v); the third assertion is vacuous unless it is timely and has light neighbors, precisely the case in which its ignition was moved. For a moved heavy root, the chosen light neighbor is ignited no later than q+t(v), so the root is reached by q+t(v)+W<=q+T. Each nonempty light side has such a representative, either in the moved slot or in an early slot. The side is a clique, so every light neighbor satisfies assertion 3.

For a nonroot v with light parent p, induction gives a(p)<=q+t(p), hence a(v)<=q+t(v) by propagation along pv. Any light neighbor on the parent side is either p itself or adjacent to p, and is reached by q+t(v). If v is heavy and timely, every light neighbor on the opposite side is reached by q+W using the early representative and its side clique. This establishes all required assertions.

For a nonroot v with heavy parent p, timeliness of p and its assertion 3 reach v by q+t(p)+W=q+t(v) if v is light. If v is heavy, its own extra early ignition is either at v or at a light neighbor, so it too is reached by q+W<=q+t(v). For a timely heavy v, any light neighbor x on the parent side is adjacent to p by the clique property (x cannot equal heavy p), and hence is reached by q+t(v) via p's assertion 3. Every opposite-side light neighbor is reached by q+W through the added representative. This completes the induction.

Thus the true schedule finishes by T+q. Clipping can only shorten arrival times, giving the lower inequality. If T<=W, no heavy vertex can be timely and no heavy vertex can be a predecessor; the plan adds no ignitions.

Earliest clipped arrivals and a predecessor forest are computable by ordinary weighted shortest paths with directed arc costs w'(u) out of u, and the remaining construction is linear in the incidence lists. This is a polynomial-time repair of an arbitrary supplied schedule, not an algorithm for finding an optimal clipped schedule.

## Sharpness

For any h>=1 take h disjoint three-vertex paths with heavy middle vertices, and one isolated light vertex. Put W=1, all light delays 1, all heavy delays M>3h+1. The clipped optimum is h+1: at least one source per component is necessary and sufficient, using positive radii for the path centers and radius zero for the isolate. Under true delays each of the 2h leaves must be ignited (heavy departures cannot happen within an optimal horizon, which is at most the graph order), as must the isolate. These 2h+1 ignitions suffice by placing a positive-radius leaf source in each path. The exact gap is h.

For connected paths, take 2h+1 alternating light and heavy vertices, starting and ending light, with heavy delays M>2h+1. The true optimum is h+1: all light vertices require sources, and the sources at all but the last end vertex can reach every adjacent heavy vertex. The clipped optimum is ceil(sqrt(2h+1)): radius r covers at most 2r+1 path vertices, and consecutive segments of these capacities can be covered by placing centers in them. Hence the gap is h+1-ceil(sqrt(2h+1)), with ratio to h tending to one. No exact connected worst-gap formula for every h is claimed.

## Consequence for sparse heavy delays

Combine with Agent72's clipped geodesic rounding on connected proper interval graphs. Write B_* for the original fractional lower bound and C_W for the clipped geodesic additive constant (C_W<=2W-1). The clipped lower bound is no larger than B_* by monotonicity. Repair that rounded schedule by the better of this forest plan and the earlier interval-cover repair of kappa_W ([earlier proof](heavy-clipping-director.md)). We obtain a polynomial legal horizon at most

    min(n, B_* + C_W + min(q,kappa_W))
    <= min(n, B_* + 2W-1 + h).

The repair does not require solving the fractional LP. The prior 2h bound is superseded as a universal coefficient, but kappa_W can still improve the per-instance bound.

## Reproduction and limitations

Run `python3 ../sims/check_forest_clipping_director.py` from this directory. The exact diagnostic enumerates umbrella orders through n=5 with weights in {1,2,7} and thresholds in {1,2,7}, plus 500 seeded random orders through n=9. It computes true and clipped optima by exact mask DP and checks the actual repaired arrivals, including the stronger nonroot invariant. Local run: PASS 34,988 repairs, q<h in 20,942, 7,068 moved heavy roots and 270 nonroot opposite-side sources; exact sharp disconnected examples h=1,2,3 also PASS. Finite tests corroborate, not replace, the proof.

`lean ../sims/ForestClippingDirector.lean` checks the three universally quantified local/inductive lemmas side_reach, root_reach, arrival_transfer using Lean 4.36.0-rc2; only standard axioms (propext, Quot.sound, Classical.choice), no sorryAx. The formal theorem assumes the local clique, propagation, predecessor and selected-seed conditions; schedule construction, shortest-path extraction, cardinality accounting, and the sharpness examples are analytic, not end-to-end formalized.

Independent mathematical review should check the heavy-parent case and sharpness construction; external priority is not established. The original additive-constant complexity candidate retains its existing review/priority gates.
