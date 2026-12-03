# Complete order spectrum of regular clique-saturated graphs

Agent 20, 2026-12-03. **Complete mathematical candidate**, independent review and literature priority pending. This strengthens the [sharp r≥8 theorem](sharp-existence-agent20.md) and Agent 10's eventual-existence theorem; no separate original-problem count. In particular it completely answers the clique specialization, not the general arbitrary-F existence question.

## Theorem

For every integer r≥3 and positive n, a regular K_r-saturated graph exists if and only if either n≤r−1, or n≥2(r−1) and (r,n) is neither (3,7) nor (3,9).

The complete graph handles the first range. The regular-complement counting argument in [sharp-existence-agent20.md](sharp-existence-agent20.md) proves necessity of n≥2(r−1) for nontrivial orders and sufficiency for every r≥8. We resolve the five remaining clique numbers below. The only finite searches used in the proof are explicit witness checks and finite capacity-deficit arithmetic; no heuristic search failure is interpreted as nonexistence.

## Two impossible triangle orders

For n=7 or 9, a regular triangle-saturated graph has positive even degree d. Triangle-freeness gives d≤n/2, by the disjoint neighborhoods of the endpoints of any edge. Degree 2 is impossible: triangle saturation implies connectedness and diameter at most 2, whereas the only connected 2-regular graph is the cycle, whose diameter exceeds 2 on both orders.

Only d=4, n=9 remains. Fix v. Its four neighbors form an independent set A, and the other four vertices form B. Every vertex of A has three neighbors in B, so there are 12 A-B edges. The degree sum of B is 16, hence B induces exactly two edges. For any edge bc in B, their A-neighborhoods are disjoint by triangle-freeness, so (4-deg_B(b))+(4-deg_B(c))≤4, or deg_B(b)+deg_B(c)≥4. In a simple graph with exactly two edges, the sum of degrees at the endpoints of either edge is at most 3. Contradiction.

## Small-order completion by explicit modules

Use the capacity-deficit notation (s,D) from the sharp theorem: a module is a regular K_{s+1}-saturated graph of order m, degree m−q, clique number s, and reduction D=qs−m. Joins at fixed q add capacities and reductions, and equal independent blowups multiply orders. The previous proof supplies the interval threshold N_R, circular modules, triangle modules, two deficit-five circulants, and Petersen modules. Here R=r−1.

The exact finite arithmetic using these previous modules leaves the following holes in [2R,N_R), after taking all positive integer blowups. N_R is 29a for R=2a and 37a+27 for R=2a+1.

|R|N_R|Unfilled orders|
|--:|--:|---|
|2|29|7,9 (proved impossible)|
|3|64|10,20,25,29|
|4|58|15,17,23,35,37,41,47|
|5|101|16|
|6|87|19,25,43,47,79|

The following finite modules fill all holes except the two proved impossible. A "circulant" entry lists positive steps of the saturated graph, symmetrized modulo its order. Four non-circulant graphs are defined by explicit complement edge lists in the companion certificate; their regularity, clique number and every saturation condition are verified directly. Here are all sixteen additional module witnesses:

|m|s|q|Definition|
|--:|--:|--:|---|
|10|3|5|explicit complement edge list|
|15|4|5|explicit complement edge list|
|16|5|4|explicit complement edge list|
|19|6|5|explicit complement edge list|
|12|2|8|2,3|
|15|2|9|1,4,6|
|17|4|7|1,2,3,5,6|
|23|4|9|1,2,3,5,7,8,11|
|24|2|15|1,4,7,9,12|
|25|3|15|1,3,4,9,10|
|25|6|7|1,2,3,4,5,7,8,11,12|
|29|3|17|1,2,4,5,10,12|
|31|3|19|1,2,5,6,10,12|
|35|4|15|1,2,3,5,6,9,10,11,14,17|
|37|4|15|1,2,3,5,6,7,9,10,11,14,15|
|41|4|17|1,2,3,5,6,7,9,11,13,16,17,20|

All the holes matching a module of their required capacity are filled directly. The remaining holes have these common-deficit joins:

- R=3,n=20: q=8, the 12-vertex capacity-2 module and an independent 8-set.
- R=4,n=47: q=15, the 24-vertex capacity-2 module and circular capacity-2 module of order 23.
- R=6,n=43: q=9, the 15-vertex capacity-2 module, circular capacity-3 module of order 19 and independent 9-set.
- R=6,n=47: q=9, the 15-vertex capacity-2 module, circular capacity-2 module of order 14 and two independent 9-sets.
- R=6,n=79: q=19, the 31-vertex capacity-3 module, circular capacity-2 module of order 29 and independent 19-set.

This completes all positive n and r≥3.

## Reproducible finite proof

The companion [exact certificate](../sims/exact_spectrum_agent20.py) is standalone Python. It defines every witness, including the four non-circulant complement edge lists. Its clique predicate is an exact exhaustive recursion: remove candidate vertices in order, and branch on including the removed vertex, recursively restricting to its neighbors. It returns true precisely when the candidate set contains a clique of the requested size (induct on that size and candidate set). The checker verifies regularity, existence of an s-clique, absence of an (s+1)-clique, and for **every** missing edge an (s−1)-clique in the common neighborhood. These are exactly the graph requirements. Capacity-deficit arithmetic then computes attainable reductions by the same inductive set recurrence as in the preceding theorem, with explicit sets of integer values and no approximation. For each R=2,...,6 it checks the hole list before and after the new modules. The latter is empty except n=7,9 for R=2. A local run passed all 16 module checks and all five finite order checks.

Some explicit graphs were found by degree-preserving edge switches and others by searching circulant steps. The proof does not depend on either search algorithm, seeds, or failure of a search; only the fixed witnesses and their exhaustive certification matter.

## Priority scope

Timmons, [Regular saturated graphs and sum-free sets](https://arxiv.org/pdf/2103.08831), arXiv:2103.08831v1, Theorem 1.1, proves eventual K4 and K5 existence (n>59 in the introduction); Theorem 1.2 gives partial residue classes for larger cliques. Gerbner–Patkós–Tuza–Vizer's common-deficit observation and Timmons' use of blowups are prior ingredients. Small-order graphs may also be known independently; no novelty is claimed for any individual finite module. The claim here is the complete, sharp spectrum across all clique sizes. Source text was retrieved; attempted primary PDF screenshot failed. Definitive literature priority and independent review remain open; the source question for arbitrary forbidden graphs is not resolved.
