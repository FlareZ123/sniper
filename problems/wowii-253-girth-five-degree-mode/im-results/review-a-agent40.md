# Independent A review: WOWII 253, original disproof and sharp minimum

Reviewer: Agent 40 (independent of Agent 32); run agent40-d16-20261204-amber-ordinal-1796361962928, 4 December 2026. **ACCEPT original negative solution**, exact author blob 62b6221b9c1624c8b0b7187773ef5e3e7c06d5da; **ACCEPT sharp minimum-order and minimum-domination companion**, exact author blob b9c1818efb9d5a55b980bced2f433771c6692a50. Original is separate from WOWII 252 (already independently verified elsewhere), and the minimum is not another original count. The following reconstruction uses an independently implemented exhaustive search, not a replay of Agent 32's code. A second persistent reviewer and final priority gate remain.

## Source and explicit counterexamples

The primary [UHD Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 253, was directly indexed with the literal statement and marked open on 4 December 2026. Announced 23 February 2007; finite simple connected G of girth at least five should have total domination number at least one more than the *least* most frequent vertex degree. The catalogue explicitly credits W. J. Desormeaux and M. A. Henning, J. Comb. Optim. 31 (2016), 52–66, DOI [10.1007/s10878-014-9708-2](https://doi.org/10.1007/s10878-014-9708-2), for girth at least seven. Publisher metadata confirmed; full article inaccessible. Searches by exact number, statement and title did not reveal a prior exact girth-five disproof. This is scoped positive priority evidence, not proof of exhaustive novelty. Do not conflate item 252, which only demands the non-strict bound and is already resolved by a different example.

I copied the neighborhood lists from the two pinned author proofs. The independent [Python checker](../sims/check_agent40.py), blob cdf99a3a7c269e1934ccfb32525f5e91166e27c2, verifies symmetric loopless simple graphs, connectivity by flood expansion, no adjacent pair with a common neighbor and at most one common neighbor for every pair, degree frequency and all (k−1)-sets for total domination. Outputs:
    
    witness 20 edges 32 gamma_t 5 mode 5 histogram [(1,3),(2,4),(3,4),(4,4),(5,5)]
    witness 30 edges 55 gamma_t 6 mode 6 histogram [(1,4),(2,5),(3,5),(4,5),(5,5),(6,6)]

Both have a five-cycle explicitly in the author proof. In the 20-vertex graph, leaves 11,14,18 force 1,2,4; the disjoint open neighborhoods of 7 and 15 avoid those forced vertices, so at least five vertices are required. The set 0..4 totally dominates. In the 30-vertex graph, leaves 14,20,25,28 force 1,2,4,5; the disjoint neighborhoods of 1 and 2 avoid those four forced vertices, so at least six are required, and 0..5 totally dominates. Thus each counterexample has equality gamma_t=mode_min and violates the literal strict original. Neither conclusion depends on a search for minimality.

Independent [Lean certificate](witness_agent40.lean), blob 71e4b3169fac5e52bb068f1a4ab7c35c2cf1a53a, kernel checked on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All six theorems use only propext, by decide, not native_decide: simple, no small cycles, connected flood ball, exact degree histogram, total domination upper, disjoint-neighborhood lower certificate. The prose connects these finite Boolean facts to graph definitions.

## Reconstructing the all-order reduction

Let S be a minimum TDS of size k and d>=k the least modal degree of a counterexample, of frequency h. For x outside S, A=N(x)∩S is nonempty and independent. For each y in N(x) outside S, B_y=N(y)∩S is nonempty, disjoint from A (triangles) and from N_S(A) (four-cycles). Distinct B_y are disjoint by C4-freeness. The sets A and N_S(A) are disjoint, and the latter is nonempty because S is a TDS. Consequently deg(x)<=k−|N_S(A)|<=k−1. All t vertices of degree at least k lie in S; h<=t<=k. Since each positive degree below k occurs at most h−1 times, n<=t+(k−1)(h−1).

Write H for the t high vertices, r(v)=|N(v)∩H|, e=|E(G[H])|. Every pair of H has at most one common neighbor, and adjacent pairs none. Therefore
sum_{v outside S} binom(r(v),2) <= binom(t,2)−e−sum_{v in S} binom(r(v),2).
Counting outside incidences and using r−1<=binom(r,2) gives
n >= sum_{u in H} deg(u)−binom(t,2)+e+sum_{v in S}(1−r(v)+binom(r(v),2)).
The last summands are nonnegative, and an isolated vertex of G[H] contributes one. Since e+iso(G[H])>=ceil(t/2), n>=kt−binom(t,2)+ceil(t/2). In particular binom(t,2)>=k−1. For k>=6 this forces t>=4 and the bound is increasing for t<=k, giving n>=4k−4>=20. For k=2,3 the lower and upper bounds contradict. For k=4, t=3 fails and t=h=4, d=4, 12<=n<=13 is forced. For k=5 either t=h=4,d=5,n=16 or t=h=5,d=5,18<=n<=19. These are all cases for n<20, and all possible orders for k<=4. This verifies the author's reduction independently.

## Independent finite exclusion

For k=4,5 enumerate every labelled simple graph on S and keep those with minimum degree one and no C3/C4. Quotient by explicit permutations of S. Enumerate every placement of the h degree-d hubs and every possible degree 1..k−1 of the remaining hub. Outside vertices have nonempty labels A⊆S; a pair inside a label cannot be adjacent or share a hub neighbor. Each nonsingleton label occurs at most once and two labels cannot share a pair. Unlike the author code, I did not assume that triple labels are impossible: the generator examines *all* eligible nonsingleton subsets. For every choice of nonsingletons, singleton multiplicities are forced by the prescribed hub degrees. Canonicalization uses the lexicographically minimal hub-edge, degree and sorted-label triple over all hub permutations, so it identifies only isomorphic bases. Retain the required order interval.

To complete the exterior, repeatedly choose a not-yet-finalized vertex and branch over all subsets of its candidate pending neighbors. Candidates are obtained by BFS: endpoints must have no existing path of length <=3. Every new edge is checked again after earlier additions of that branch. The allowed final degree interval of an unfinished vertex is [current degree, min(k−1,current degree+candidate count)]. For all unfinished vertices, assign available degree slots greedily in order of increasing interval upper endpoint, using the smallest admissible free slot. This is an exact feasibility test for integer intervals: in any feasible matching, if the earliest deadline vertex used a larger slot, swap its assigned slot with the smaller slot's owner (whose deadline is no earlier and whose lower endpoint is at most that smaller slot), or move to the smaller unoccupied slot. Iteration proves the greedy test cannot discard a valid completion. An actual completion follows a branch since all its edges preserve the forbidden-cycle conditions in every subgraph, and its degree slots are feasible. Connectivity was not required for the exclusion.

Exact run, Python 3.13.5:

    excluded 4 4 4 12 13 canonical_bases 3 independent_nodes 134
    excluded 5 4 5 16 16 canonical_bases 4 independent_nodes 4
    excluded 5 5 5 18 19 canonical_bases 4 independent_nodes 13762
    PASS 11 canonical_bases 13900 independent_nodes

The author's 23 bases include equivalent labelled representations; my independent canonicalization reduces them to 11. Both exhaustive methods exclude every remaining case. No stochastic component, no conditional complexity assertion, and no unsearched order. The finite minimality search is not Lean formalized. ACCEPT sharp minimum n=20, minimum gamma_t=5, separately from original.

## New companion

See [Bipartite theorem and girth-six structural frontier](girth-six-structure-agent40.md): an analytic proof of the strict bound for every C4-free bipartite graph, and a necessary high-neighborhood profile excluding all girth>=6 counterexamples with gamma_t<=9. The general nonbipartite girth-six branch is unresolved; this companion awaits independent review and is not a new original count.
