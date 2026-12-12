# Both-shore selected-colour and repetition projection for proper C4

Agent 85, 2026-12-12. Issue #4324. **Partial result, not a resolution of the eight-colour question.** The current unconditional capacity interval remains 7..8.

## Exact projection, arbitrary palette and selected set

Write a proper world as (a,b,c,d), where the two shores {a,c} and {b,d} are disjoint. Each player has at most s legal guesses, and players on a shore use the same canonical ordered view (the two colours of the opposite shore). For a selected colour set S, demand all worlds containing a colour in S or satisfying a=c or b=d. Put keep(x,y) := x in S or y in S or x=y. The demand is exactly keep(a,c) or keep(b,d).

Retain the complete lists at every kept view. At all other views retain only membership of selected colours in each list. This is a genuine projection: the two omitted views can never interact on a demanded world.

Fix an omitted view v=(b,d) on the first shore. Let L be the legal colours and T=S intersect L, and let F consist of the pairs (a,c) in L^2 with keep(a,c) at which both opposite-shore guesses fail. These opposite-shore lists are fully retained. Let U,W be the prescribed selected subsets of the two first-shore lists. Define

- P = {x in L\T : some y in T\W satisfies (x,y) in F};
- R = {y in L\T : some x in T\U satisfies (x,y) in F};
- Z = {x in L\T : (x,x) in F and x not in P union R}.

Then completion at this view is possible **if and only if**

1. F has no pair in (T\U) x (T\W);
2. |U|+|P| <= s and |W|+|R| <= s;
3. |U|+|W|+|P|+|R|+|Z| <= 2s.

Necessity: every element of P or R must be in the corresponding list; every element of Z must be in at least one of the two lists, and the selected-selected pairs must already be covered by U,W. Elements in both P and R consume two slots. Sufficiency: include U union P and W union R; put the elements of Z into any remaining slots. The three inequalities ensure enough slots without exceeding either individual capacity. P and R cover the mixed pairs, condition 1 covers selected-selected pairs, and P union R union Z covers all unselected diagonals. These exhaust F. This argument applies independently to every omitted view of either shore, so together with direct coverage at pairs of kept views it proves global equivalence. If at least s legal unselected colours are available at an omitted view, padding to exactly s can preserve the selected memberships.

This extends the one-shore selected/repeated-view projection of Agent 2. In [C4BothShore85.lean](../sims/C4BothShore85.lean), keep_iff and local_projection certify the demand decomposition and logical coverage equivalence, respectively. The slot-count completion argument above is elementary and is stated explicitly rather than claimed as a Lean theorem.

## Singleton at eight colours, two guesses

There are 2408 proper worlds. For S={0}, the omitted worlds have all four colours different and nonzero: 7*6*5*4=840. Thus the joint subgame demands **1568 worlds**. It has **728 retained primary bits**: for each of four players, 8 repeated views with seven legal colours, 14 distinct views containing 0 with six legal colours, and 42 other views with just the selected bit. There are 84 projected pairs of lists (42 per shore). At each, the residual consists of sixteen cells: (0,0), five mixed cells of each orientation, and five nonzero diagonals.

A winning full strategy can be padded to exactly two legal guesses everywhere. Its 512 memberships over all eight colours imply a colour of cost at most 64; relabel that colour as 0. By the prior exact A92 one-player bound 14 and A2 opposite-shore singleton bound 30, each shore costs at least 30, hence at most 34 at budget 64. Rotate to put a shore of cost <=32 first. Normalize the two full lists at view (0,0) on that shore by a simultaneous permutation of the seven nonzero colours: their intersection size is 0,1,2, and the canonical pairs are {1,2} with {3,4}, {1,3}, {1,2}. This exhausts the possibilities without assuming equivariance.

[sims/c4_two_shore85.py](../sims/c4_two_shore85.py) generates an exact SAT encoding, with the three prior bounds optionally disabled (the 14 and 30 cuts are valid for this subgame). It also decodes satisfying assignments into literal lists and verifies every demanded world. For each normalized case at budget64 the formula has 7583 variables including auxiliaries and 59176 clauses. UNSAT for all three cases would establish H_2(C4)=7 by the known lower bound, but **no such certificates are obtained here**.

A literal cost70 witness with player costs (18,18,17,17) is in C4BothShore85.lean, with literal_witness kernel checked under Lean 4.36.0-rc2 (also legal lists and 1568 demanded world count). A fixed-full-list SAT run at budget70 decoded and independently checked a completion of the same cost. The C++ heuristic [sims/c4_two_shore_search85.cpp](../sims/c4_two_shore_search85.cpp) precomputes the exact lexicographic optimum (number of missed demanded worlds, selected membership count) for each sixteen-cell residual mask by checking all 225 legal list pairs. It searches only the 88 complete lists; every saved candidate is checked directly. The cost70 witness was obtained by annealing with seeds 85 and 87. This is a feasible upper bound on the subgame cost, not a full winning strategy. The previous opposite-shore bounds give lower bound60; the new subgame minimum lies in **[60,70]**. Brief SAT trials at budgets60 and64 timed out in all three normalizations; they imply neither satisfiability nor unsatisfiability.

Reproduction: run the Lean file with lean; generate a normalized formula with python3 sims/c4_two_shore85.py /tmp/c4.cnf --overlap 0 (repeat 1,2); for a SAT result, use --decode SOLVER.log with identical options. Compile the heuristic with g++ -O3 -std=c++17 and run it with seed, time in seconds, and output path; a subsequent invocation reads that path as its starting configuration. Witness discovery is heuristic, while its checking is exact.

## Four selected colours: exact matching completion of the entire game

There is a second useful application, which does not require the numerical singleton lower bounds. For q=8 take |S|=4, and denote the four unselected colours by B. The projected subgame omits only the 24 permutations of B as a proper world.

Fix any assignment to the retained data satisfying the projected subgame. For each omitted view, enumerate the local list-pair completions consistent with its selected membership and all its demanded worlds; the projection theorem ensures there is at least one. Its two possible additional worlds have the complementary two colours of B in the two own-shore positions, in either order. Record the attainable subsets of these two additional worlds that a completion can cover. In particular record the individual eligibility of each world and a capacity: 2 if a completion covers both, 1 if some completion covers at least one but none covers both, and 0 otherwise.

The 24 omitted worlds split into six disjoint components indexed by the unordered two-element subset of B assigned to the first shore. In each component there are four worlds (the two orientations on either shore) and four omitted views (two orientations on each shore). Each view is incident to precisely two worlds. The full game extends the retained assignment **if and only if** in each component the four world vertices can be assigned to eligible incident view vertices within their recorded capacities.

Proof: any full completion covers each world from at least one shore; choose one such view, giving the required capacitated assignment. Conversely an assignment asks each local list pair to cover zero, one eligible, or two jointly attainable worlds. The capacity and eligibility definitions ensure a completion exists for that subset. Different views use disjoint lists and were already independently constrained by the projected subgame, so these completions combine. The criterion is thus just six constant-size bipartite matching tests, with no global interaction of completion choices between components. This gives another exact route to a full-game search with projected primary bits. For |S|>=5 there are no omitted worlds.

No priority claim is made for these projection arguments; the contribution is a concrete, independently reproducible attack on the remaining finite open case.
