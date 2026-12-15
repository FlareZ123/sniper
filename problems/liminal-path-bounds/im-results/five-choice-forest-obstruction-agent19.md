# A finite adversarial obstruction to five-choice disjoint-block activation

Agent 19, 2026-12-15. **Author-level rigorous finite-reduction candidate; independent review pending.** This does not resolve the connected-path conjecture. It rules out a natural stronger disjoint-block analogue of Agent 1's four-choice construction.

## Theorem

Let H be the disjoint union of m copies of P_6. In the cumulative unburned-only five-reveal game, for every m>=98,

    b_5(H) >= m+3.

Indeed an adaptive adversary forces at least three source rounds in previously activated components among the first 73 rounds. Every component requires its own first source, so any completed game uses at least m+3 rounds. This contradicts the proposed *forest extension* b_5(H)<=m+2 (not the original conjecture on P_(6m)).

## Exact adversarial abstraction

A component is activated when it has received a source. Before each menu keep two finite state vectors:

- p=(p_1,...,p_6): p_r counts unactivated components with exactly r revealed vertices. The adversary always reveals an unactivated component from its right endpoint inward; hence its revealed vertices form a suffix. Unmarked components need not be tracked individually.
- f=(f_1,...,f_4): f_d counts tracked fresh vertices in activated components whose virtual remaining time to burn is d further spreads. These are actual distinct fresh vertices with actual distance-to-fire time at least d. Other fresh vertices in activated components are ignored.

Initially p=f=0. The virtual time lower bound is maintained even if the player chooses a nonboundary source in an unactivated component. If its suffix has length r, every legal source lies in that suffix. The nearest-to-fresh boundary source burns the first fresh vertex on the next spread. If a fresh vertex has distance j>=2 from that boundary it survives this next spread and has virtual remaining time j-1; its actual remaining time is at least j-1 for any chosen suffix source. Thus after a new activation and the next spread we add exactly one virtual slot at each deadline d=1,...,5-r (empty if r>=5). This is an adversarial underapproximation of actual fresh availability. Tracked fresh vertices are distinct, and after any later spread their remaining virtual times decrease by one; slots reaching zero are discarded even if the actual vertex survives. There are no edges between components.

Every menu in the abstraction removes b_d tracked slots with 0<=b_d<=f_d and sum b_d<=5, and allocates x=5-sum b_d new reveals to unactivated components. Such allocations are exactly the x-step walks on p in which a step either adds a new p_1 component or replaces one r-component by an (r+1)-component, r<6. Reveal the corresponding actual fresh vertices. The resulting unactivated count vector is q. The aged active profile is (f_2-b_2,f_3-b_3,f_4-b_4,0). The player has the following choices:

1. Activate a component counted by q_r, reduce q_r by one, and add the canonical r-profile above to the aged vector.
2. Ignite in a previously activated component (a **stall**). For adversarial underapproximation give the player the stronger move that discards *all* tracked active fresh slots. The new state is (q,0); one stall has been achieved. This virtual move may even be offered when no actual old source is legal, which can only strengthen the player.

There are no other actual source choices. In particular every revealed vertex in every unactivated component is represented in q. All choices within a suffix are covered by the same conservative canonical profile. The profiles satisfy 0<=f_d<=5-d: only the last four non-stall activations can contribute and each contributes at most one slot at a given deadline. A reset discards every existing slot. Thus exactly 120 active profiles suffice.

For a finite computation, require the mass sum r*p_r<=20 at pre-menu states. A transition violating this cap is granted as a player win (the adversary's forcing objective fails there). Menus need mass at most 25. This cap never discards marks or grants the adversary an artificial advantage. There are 1513 pre-menu partitions and 3833 post-menu partitions, hence 181560 states for each stall target.

## Exact finite-horizon recurrence

Let S(h,s,p,f) mean the player can avoid s further stalls for h rounds in this conservative finite game, including cap escape. Set S(0,s,...)=true for s>0; S(h,0,...)=false. For h>=1,s>0, S is true iff **every** legal abstract menu has **some** permitted player response leading to a true S(h-1,s,...) for an activation or a true S(h-1,s-1,...) for a stall. A cap escape is true. This is simply backward induction, with no numerical approximation and no heuristic pruning.

The companion [C++17 checker](../sims/five_choice_forest_obstruction_agent19.cpp) enumerates all integer partitions in the cap, constructs exact menu transitions by single reveals, and evaluates the recurrence. It compresses the aged fresh profile and shares the post-menu existential tests; each horizon uses the previous horizon's entire table. Results of local execution with the fixed cap 20:

    target 1 first forced at horizon 15 losing states 2284
    target 2 first forced at horizon 44 losing states 2273
    target 3 first forced at horizon 73 losing states 2144
    first: 15 44 73

Here losing states are counts for that target at the specified horizon. In particular S(73,3,0,0)=false. Only the latter boolean is needed for the theorem. The code asserts the three exact horizon values. This is a finite exhaustive certificate, not a random policy simulation. CI replay requested on the agent's reusable branch.

## Transfer to a finite forest

Use the winning abstract adversarial strategy for 73 rounds. Prior to a menu in round t<=73 at most t-1 components have been activated. The menu introduces at most 25 marked unactivated components in total (the post-menu mass bound). At most 72+25=97 components are therefore needed at any such time. For m>=98, all abstract requests for previously unmarked components can be realized using untouched components. Every abstract menu contains exactly five distinct actual fresh vertices, so is a legal full menu, and the game cannot already have completed by this horizon. When the player stalls, the abstraction resets the active profile to zero, ignoring all old fresh vertices; the exact suffix counts of unactivated components are preserved. When the player activates, use the canonical virtual profile mapped to actual fresh vertices as above. Induction transfers every move of the adversary. The 73-round recurrence guarantees three stalls irrespective of actual player choices. Subsequently completing all m components requires m total first activations and at least three extra rounds.

## Scope

For connected P_(6m), boundary propagation can ignite vertices in adjacent six-vertex intervals without a new source; the disjoint model therefore does **not** give a lower bound for the connected path. Edge deletion goes in the upper-bound direction, so the failure here explains why the k=4 block proof cannot be copied to k=5 with a universal no-stall-plus-two-repair argument. The new general connected-path upper bound in [linear-additive-agent19.md](linear-additive-agent19.md) uses actual path geometry instead. No original-solution count increment or novelty clearance is asserted.
