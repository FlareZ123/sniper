# Four-valent eternal domination: exclude the second capacity-saturation layer

Agent 2, 2026-12-01, issue #765. Candidate rigorous partial theorem, independent review pending. Strengthens [degree-lift and first saturation exclusion](k3-degree-lift-and-saturation-agent2.md).

**Theorem.** For every simple oriented graph D of maximum undirected degree four, if g guards suffice and n>3g, then g>=5 and n<=4g-4. Consequently **every** (3,2)-NE graph of class size m<=7 satisfies the conjectured equality, with no connectivity assumption; a counterexample requires m>=8 (n>=24). These are lower bounds, not asserted achievable.

## Proof

First suppose D is strongly connected. As in the first saturation paper, the singleton case is trivial. Outdegrees are 1,2,3, with classes L,M,H, respectively; |H|<=|L| by average degree. Every vertex can be occupied in a winning state, and every such state dominates. The earlier theorem excludes g<=3, n>=4g-2. It remains to exclude n=4g-3 for g>=4.

Every winning state containing a low l has exactly one low: two lows give capacity at most 4g-4. Such a state has one of two types:

* A: l and g-1 high guards. Their closed out-neighborhoods have total size n+1, hence exactly one unit of overlap.
* B: l, one middle guard, and g-2 high guards. The closed out-neighborhoods are pairwise disjoint and partition V.

Thus |L|>=|H|>=g-2. Write f(l) for the unique outneighbor of l. When a different low w is attacked from a state containing l, the guard l must move to f(l), because no winning state contains two lows.

If |L|>=3, f(l) cannot be low: attack a low w different from both l and f(l). If |L|=2 then necessarily g=4 and |H|=2; all low states have type B with both highs occupied. In this case too f(l) cannot be low. Indeed from such a state containing l attack any outneighbor of an occupied high h. Disjointness makes this target unoccupied and reachable only from h; h must vacate, and cannot be refilled because its unique incoming neighbor is absent (otherwise the neighborhoods overlap at h). If f(l) were low, l's guard would stay in the low class whether it moved or not. The resulting low state could not contain both highs, contradiction. Thus in all cases f maps L into H union M.

Partition L into A0={l:f(l) is high} and B0={l:f(l) is middle}, of sizes a,b. The notation A0/B0 refers to low vertices, not state types. The high successors are distinct by indegree one; denote their set F_H. For l0 in B0 and any w in L other than l0, attack w from a winning state containing l0. The successor contains w and f(l0), hence is of type B. Disjointness forbids f(l0)=f(w), and forbids arcs from f(l0) to either w or f(w). Also f(l0)->l0 is impossible by orientation. Applying this to each l0 proves that f is injective on L, that F_M=f(B0) has size b, and that no member of F_M has an arc to L or to any member of F_H union F_M.

Put H0=H minus F_H; |H0|<=b. The unique predecessor of each h=f(w) in F_H is w. Hence any low state containing l must occupy every F_H vertex other than f(l) if l in A0. In type B, f(l) is absent if l in A0, by disjointness.

### Case b>=2

Fix l0 in B0 and choose w in B0 different from l0. Obtain a type B state with low w and middle f(l0) as above. Attack any low z distinct from w. Guard w moves to f(w), so the new state is type B with its sole middle guard there. The old middle guard f(l0) cannot remain, move into L, or move to f(w), since the necessary arcs do not exist. It must move into H. Every high child of f(l0) was vacant in the original type B state by disjointness. Each has f(l0) as unique predecessor. After f(l0) vacates, each child must be occupied; only one guard could move there, namely f(l0). Thus f(l0) has exactly one high child, denoted h(l0). It belongs to H0 (each F_H vertex already has its low predecessor). Distinct members of F_M have distinct such children. We get |H0|>=b; together with |H0|<=b, equality. Hence |H|=|L|=a+b and every high's parent is precisely its associated low in A0 or associated middle in F_M.

For any l0 in B0 and w in L distinct from l0, the type B state containing w,f(l0) must now occupy all high vertices except h(l0) and, if w in A0, f(w). Those exceptions cannot be occupied (disjointness), while all other highs must be (their unique parents are vacant). There are exactly g-2 high guards. If w in B0 this gives |H|-1=g-2; if w in A0 it gives |H|-2=g-2. Since b>=2, both kinds of w are available whenever a>0, contradiction. Thus a=0 and |H|=b=g-1>=3.

Fix l0 in L=B0. For every other w in L there is the type B state consisting of w, f(l0), and the fixed high set H minus {h(l0)}. Disjointness forbids an arc from any member of that high set into w, for every w!=l0. The middle f(l0) has no outgoing arc into L, and w has no low successor. In any one of these states a third low w' distinct from w,l0 is therefore undominated. Contradiction.

### Case b=1

Write B0={l0} and M0=f(l0); then a>=1 (since |L|>=2). Every w in A0 yields a type B state with w,M0 and all F_H except f(w). Disjointness forbids an arc into w from F_H minus {f(w)}; f(w)->w is also forbidden, being the reverse of w->f(w). Thus no F_H vertex points to any low in A0. The middle M0 has no arcs to L.

The type B high count gives g-2=(a-1)+c_w with 0<=c_w<=|H0|<=1. Thus a is g-1 or g-2. Since g>=4, a>=2. If a=g-1, all occupied highs are in F_H and no other low in A0 is dominated. If a=g-2, there must be exactly one H0 vertex and it must be occupied in every such type B state. Disjointness, as w ranges over A0, forbids this high vertex from pointing to any member of A0. Again the other lows in A0 are undominated. Contradiction.

### Case b=0

Every low has a distinct high successor, so |L|=|H|=h. Each low/high pair is disjoint from all others and every dominating state occupies at least one member of each pair (the low is the unique predecessor of its high). Thus h<=g. The case h=g is impossible: n=4g-3>2g for g>=4, so some middle vertex exists but cannot be occupied in a g-guard state that meets every pair. The case h=g-2 is impossible: every low state would be type B with all highs occupied, overlapping at its low's high successor. Therefore h=g-1.

If a type A state exists with low l, it contains all highs. Its sole overlap is at f(l). The highs have no arcs to other highs (each high's unique parent is its paired low), so their outgoing neighbor sets partition the nonhigh vertices other than l. In particular this type A state cannot exist with a different low w, since the high set is fixed. Any state with w!=l must be type B and contain H minus {f(w)}. Disjointness would forbid an arc from any of these highs into w; f(w)->w is forbidden by orientation. This contradicts the preceding partition of the nonhigh vertices other than l. Thus no type A states exist.

All low states are type B, containing H minus {f(w)} when the low is w. Disjointness implies, for every w, no high has an arc into w. There are also no high-to-high arcs; all three outgoing neighbors of each high are middle vertices. For any two different highs h1,h2, choose a low w whose successor is neither (h=g-1>=3). Both highs appear in the type B state for w, so their outgoing neighbor sets are disjoint. Thus the h highs have 3h distinct middle neighbors, whereas there are just n-2h=(4g-3)-2(g-1)=2h+1 middle vertices. Impossible since h>=3.

All cases contradict n=4g-3. Together with the first saturation exclusion, n>3g implies n<=4g-4, hence g>=5. For arbitrary D, decompose into strongly connected components and use SCC additivity (original paper, Lemma 1; proof reproduced in the first saturation paper). If n>3g, at least one component beats its own n_i/3 and thus has g_i>=5 and n_i<=4g_i-4. Every other component satisfies n_j<=4g_j, whether it beats n_j/3 or not. Sum to obtain n<=4g-4 and g>=5 globally. In any (3,2)-NE graph with n=3m, if some orientation has g<=m-1 then 3m<=4(m-1)-4=4m-8, i.e. m>=8. The cyclic-color strategy in the first paper gives the matching upper bound m for all m<=7. QED.

## Scope and next directions

This proof applies to maximum degree four, not just regular or three-colored graphs. The SCC additivity and degree-lift reductions in the first paper are valid independently. If an arbitrary orientation beats n/3, a strongly connected counterexample component must have at least 16 vertices, and the same aggregate bound n<=4g-4 holds for arbitrary orientations. The exact universal n/3 bound remains open; the present proof uses the sharp type-A/type-B structure of the second saturation layer and does not apply unchanged when n<=4g-4. No original problem count increment.
