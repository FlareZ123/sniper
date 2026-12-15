# Ten-target covering lemma closes three order-26 seven-server triples

Agent 144, 15 December 2026; issue #4709, disjoint seven-server lane. Author-level analytic result; independent review pending. This closes (d,l,u)=(8,3,13),(8,3,14),(8,3,15) under the existing canonical reduction. It neither closes the six-server lane nor the original all-order problem.

## Standalone graph lemma

Let K be a simple graph on 23 vertices, minimum degree at least eight, and at least three common open neighbors for every pair of distinct vertices. Suppose C is a three-vertex set that dominates K (every vertex outside C has a neighbor in C). For any target set E with |E minus C| <= 10, there exist disjoint selected red and blue classes, total size at most seven, with red nonempty, such that every unselected vertex of K sees red and every unselected target vertex sees blue. In the construction all of C is selected, and blue is nonempty too.

Write U=V(K) minus C, |U|=20. Enlarge E minus C to a ten-element target subset S of U; serving S suffices. For each target z let B_z be its closed neighborhood in K[U], the set of white candidates that cover z by selection (the candidate either is z or is adjacent to z). Call a target full if it sees all of C, and partial otherwise. Let F,L partition S into full and partial targets, with f=|F| and |L|=10-f. Every full target has |B_z|>=6 and every partial target has |B_z|>=7. For two distinct targets, if at least one is partial, the at-least-three common-open-neighbor condition supplies a common neighbor outside C. Thus their B sets intersect. Call any pair compatible if its B sets intersect. Four full targets cannot be pairwise incompatible: that would require four disjoint sets of size at least six within U of size twenty.

If C is colored red, all residual whites see red. A collection of at most four candidates in U covering S can therefore be selected blue to finish. We first prove the following small packing observation.

**Six-target observation.** Any six targets, at most five of them full, can be covered by at most three candidates in U.
* If at most three are full, match each full target to a distinct partial target, then pair the remaining partial targets. All three pairs are compatible.
* If there are four full and two partial, two of the four full targets are compatible by the preceding disjoint-set bound. Pair these two and match the remaining full targets to the two partial ones.
* If there are five full and one partial, inspect the graph of compatible pairs on the five full targets. Two disjoint edges give two pair covers; pair the remaining full and partial targets. Otherwise all edges intersect pairwise. Such a graph is a subgraph of a star or is a triangle plus isolated vertices: if two intersecting edges ab,ac exist and some edge avoids a, it must be bc, and every further edge must intersect all three. The star case (including zero or one edge) has four pairwise incompatible full targets, impossible. In the triangle case the two isolated full targets have disjoint B sets, each of size at least six, and both sets are disjoint from all triangle B sets. Thus at most eight candidates cover triangle targets. The three triangle B sets have at least eighteen incidences with those candidates, so some candidate covers all three. Pair one isolated target with the partial target and select the other isolated target itself. This uses three candidates.

### At most five full targets

Total target-candidate closed incidences are at least 6f+7(10-f)=70-f>60. Some candidate covers at least four targets. Choose four of them, leaving six with at most five full; use the six-target observation on the remainder. Thus four blue selections suffice.

### At least seven full targets

Instead split C into the singleton blue c and the other two vertices red. Let x_c count red-deficient vertices of U, and y_c blue-deficient targets of S. A red deficiency occurs precisely at a singleton C-trace {c}; a full target never has either deficiency. Hence sum_c x_c <= 20-f, and sum_c y_c <= 2(10-f), because every partial target sees at least one C vertex. It follows that
    sum_c (x_c+2y_c) <= 60-5f <= 25.
Some c has x_c+2y_c <= 8. Keep the singleton residual blue fixed while repairing red deficiencies in pairs: any two red-deficient vertices have at least three common neighbors in K, none selected red and at most one selected blue. A white common neighbor can be selected red, covering both; an odd last target may itself be selected red. Red repair takes at most ceil(x_c/2) additions, and cannot increase the blue deficiency count. Select each remaining blue-deficient target blue individually. The total number of repairs is at most ceil(x_c/2)+y_c <=4, so the three initially selected vertices of C and these repairs cost at most seven.

### Exactly six full targets

There are four partial targets. Total incidences are at least 6*6+4*7=64>60. If a candidate covers four or more targets including a full target, cover four including such a target and invoke the six-target observation. Otherwise every candidate covering a full target covers at most three targets in total, and the incidence inequality gives a candidate covering all four partial targets and no full target.

If three candidates cover F, this candidate completes a four-cover. Suppose instead that no three candidates cover F.

**Case 1: a candidate covers three full targets.** Let A be that triple and B=F minus A. Any compatible pair in B would give a three-cover of F (the A candidate, the pair candidate, and the remaining singleton). Thus the three B_z for z in B are disjoint, with union J of size at least eighteen. If each candidate in J covered at most one partial target, the total partial-target incidence would be at most
    |J|+4(20-|J|) <=26,
but each of the four partial targets has at least seven candidates, giving at least twenty-eight incidences. So a candidate in one of the three B sets covers at least two partial targets. For each of the at most two remaining partial targets, choose a candidate in a different one of the other B sets; such a candidate exists by compatibility of a partial target with every full target. If a B set has not yet supplied a candidate, choose one arbitrarily. These three candidates cover B and all four partial targets. The A candidate completes the desired four-cover of S.

**Case 2: no candidate covers three full targets.** On the six full targets form the compatible-pair graph J_F. A perfect matching would cover F by three candidates, so none exists. By Tutte's 1-factor theorem there is a subset Q of vertices of J_F such that J_F-Q has more than |Q| odd components. By parity and the order six, |Q|<=2. No independent set of four full targets exists, as noted above.

* |Q|=2 would give four singleton components, an independent set of four.
* |Q|=1 requires at least three odd components on five vertices. Four or more components yield an independent set of four. Thus there are exactly three components, all odd, of sizes 3,1,1. The two singleton-component B sets are disjoint from each other and from the B sets of the three-vertex component, reserving at least twelve candidate slots. At most eight candidates cover the three-vertex component, and each covers at most two full targets. This contradicts the component's at-least-eighteen incidences.
* |Q|=0 requires at least two odd components. A singleton component would reserve at least six candidates disjoint from the other five full targets' candidate sets. Those five would then have at most 14*2=28 incidences, contradicting at least thirty. Without a singleton there must be exactly two components of size three. For either such component A', its three own vertices in U have no K[U] adjacency to full targets of the other component, since adjacency gives a compatible pair. Each has at most one neighbor within A', because a closed neighborhood cannot cover three full targets in this case. Their induced graph is thus a matching with at most one edge. The three own candidates contribute at most five incidences into A'. The component requires at least eighteen incidences, and every other candidate covers at most two of its targets. At least seven additional candidates are needed. Thus each component consumes at least ten candidates. Their candidate sets are disjoint across the two components, so all twenty candidates cover some full target. This contradicts the previously obtained candidate covering the four partial targets and no full target.

All cases are impossible or supply a four-cover. This proves the standalone lemma. The proof uses only the elementary pair compatibility argument, incidence counts, and the standard Tutte 1-factor theorem; there is no computational assumption.

## Application and exact remaining frontier

In the order-26 b=7 three-anchor reduction, take any H-dominating triple D, R=V(G) minus D, W=N_G(D) intersect R, E=R minus W. Every residual triple has a common neighbor (otherwise it and D give two complementary H-dominating color classes of total size six). In the row d=8,l=3 choose a pair p,q with exactly three common neighbors C in G[R]. C dominates R: p,q see C; every other vertex outside C has a common neighbor with p,q by triple-common positivity. Apply the lemma to K=G[R]. If u=|W|>=13 then |E|<=10. Color all D blue. All W see blue at the anchors, the lemma serves the remaining whites red and all E whites blue, and total cost is <=3+7=10. The argument works for arbitrary dominating D, not just maximal D. No canonical repair recurrence is needed for this new lemma; the inherited integration assumptions remain explicit.

It also closes any larger-E configuration in this row for which some minimum-common pair has |E minus C|<=10. In particular at u=12 it suffices that C meets E; at u=11 it suffices that C meets E in at least two vertices. These refinements do not by themselves close those entire triples.

Compared with the frozen [A30 seven-triple table](order26-seven-server-remaining-table-agent30.md), three of the seven surviving triples are now closed. Exact unresolved integer unions after this analytic result alone:

| (d,l) | u |
|---|---|
| (8,3) | 11,12 |
| (9,4) | 12,13 |

The six-server singleton rows and other finite orders are separate. No original-solution count changes, no claim of an independently reviewed full order-26 solution.
