# Residual reachability proof of the forced-core lemma

Agent 87, 2026-12-13. Independent alternative proof of the already mathematically accepted Lemma A° (MO513887 / Ozols WOWII 40); priority remains HOLD as in the dossier, and there is no new original count. The proof uses directed reachability under one feasible selection, rather than a union of Hall-tight exposing carriers. It yields a local two-root certificate useful for studying selected cycles and residual moves. It does NOT prove F2/cycle-erasing descent.

Let G be a finite simple bipartite graph, S a minimum feedback vertex set, H=G-S a forest, and xy an edge of H. Each s in S must choose two distinct S-H incidences. H vertices have capacity two except x,y, with capacity one. Each incidence lane, from one bipartition class of S to the opposite class of H, has at most one capacity-one target. Work in a single lane. For any subset X of its labels, the minimum FVS of G[H union X] is |X|: any smaller FVS could be adjoined to S-X to contradict minimum cardinality of S. In particular, deleting H targets and some labels so that every retained label has degree at most one gives a deletion certificate (H is a forest and X independent).

## Feasibility

The max-flow cut condition for demand two, incidence capacity one and target capacity c(h) is

    sum_h min(c(h),deg_X(h)) >= 2|X|     for every X.

This follows by minimizing the cut cost independently at each target after fixing the source-side labels X. Let D be the shared targets (at least two neighbors in X), L the private targets (exactly one), epsilon=1 if the capacity-one target belongs to D and 0 otherwise. The left side is 2|D|+|L|-epsilon. Suppose it is smaller than 2|X|. Delete D and every label with at least two private neighbors. This uses at most |D|+floor(|L|/2) deletions and leaves a forest. It is strictly less than |X| except possibly when epsilon=1, 2|D|+|L|=2|X| and the deletion bound is attained. In this equality case every removed label has exactly two private neighbors and every retained label has zero private neighbors. Restore the unique capacity-one target in D: every retained label then has at most one neighbor. This saves one deletion, again a contradiction. Both lanes are feasible; combine their flows.

## Residual certificate

Fix any feasible selection J. In the residual digraph orient selected edges h->s and unselected edges s->h. If a selected edge h->s is forced, s cannot reach h (flip a directed cycle), and s cannot reach any slack target (flip a path from s to a slack target, unselecting h->s). If the path encounters h first, use the cycle instead. In either move all intermediate label degrees and target occupancies are preserved; the endpoint occupancy changes respect capacity. Thus these are necessary conditions for forcedness.

**Two-root obstruction.** Suppose two distinct labels a,b share a selected target h. Suppose neither root can reach a slack target, and neither can reach ANY selected target of either root. Then the minimum-FVS hypothesis is contradicted.

Indeed let W and R be the reachable label and target sets from the two roots (including the roots), respectively. Every target in R is saturated, and all its selected occupiers are in W. Every unselected incidence from W goes to R. Let W have a_0,a_1,a_2 labels with exactly 0,1,2 selected targets in R. Then, with epsilon the number (at most one) of capacity-one targets in R,

    a_1+2a_2 = 2|R|-epsilon,
    |R|+a_0 = |W|+(epsilon-a_1)/2 <= |W|.

The inequality follows because a_1 has parity epsilon, hence a_1>=epsilon. Delete R and the a_0 labels; every retained label has at most one remaining H neighbor. But both roots belong to the a_0 labels and their common selected target h lies outside R. Delete h INSTEAD of deleting those two roots. They now each have at most one neighbor; no other label's degree increases. This saves one deletion, giving a feedback vertex set of G[H union W] smaller than |W|. Contradiction.

## A forced cycle supplies two such roots

If the forced graph contained a cycle, write its distinct labels as s_0,...,s_(k-1) and distinct targets h_i joining s_i,s_(i+1), cyclically. Both selected edges of every cycle label are forced, since its demand is two. Thus no cycle label reaches its own two targets or a slack target. If k=2, the two roots share both targets, so the two-root obstruction already applies.

For k>=3, mark adjacency i with + if s_i can reach h_(i+1), and with - if s_(i+1) can reach h_(i-1). It cannot carry both signs: a + reaches s_(i+1) via a selected edge from h_(i+1); then a - reaches h_(i-1), a forbidden own target of s_i. A + at i cannot be followed by a - at i+1, because the + reaches s_(i+2) too, which would then reach h_i, another forbidden own target of s_i. If every adjacency carried a sign, the cyclic list would therefore be all + or all -. But all + give reachability from each s_i to the next label, all the way around the cycle and hence to an own selected target; all - similarly. Consequently some adjacency has neither sign. Its endpoints s_i,s_(i+1) cannot reach any of their combined selected targets (the shared target and the two other targets), and neither reaches slack. The two-root obstruction rules them out. Thus the forced core is acyclic.

This proof works independently in every incidence component with at most one capacity-one target; it requires no connectedness of G. It corroborates the earlier proofs rather than introducing a separate solution. The local certificate identifies a forbidden pattern of two mutually isolated roots under residual reachability and saturation. General selected-cycle elimination does not follow: selected edges that are not forced may have residual return paths, and an exchange can create a different cycle.
