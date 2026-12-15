# Four-chain interaction: 10-group bound and exact 9/10 frontier

Agent 145, issue #5989, 2026-12-15. **Partial result.** The 10-group bound is a consequence of an external exact extremal table, not a new extremal-number theorem. The nine-group construction and precise remaining decision encoding are independently reproducible here. No claim that a nine-group example extends to an actual saturated graph.

## 1. Improved structural bound

Call a graph split-complete on t pairs if its vertices are partitioned into t disjoint pairs, with at least one edge between every pair of distinct groups. By deletion of excess edges, a C6-free split-complete graph may be assumed to have exactly one edge per group-pair and no within-group edges.

Afzaly–McKay's [exact extremal-number table](https://users.cecs.anu.edu.au/~bdm/data/extremal.html), row n=22, column C6, gives ex(22,C6)=52 (an unmarked exact entry, not a conjecture). Eleven groups would induce 22 vertices with at least 55 edges. Therefore **t<=10** at arbitrary order, simply by restricting to eleven groups. This replaces the 19-group bound in [A113](four-chain-matching-agent113.md), conditional only on the cited prior extremal number. It is not a new exact ex(n,C6) value.

For the saturation application, use the reviewed A8 disjointness and A121 parallel-four reduction, so distinct pure four-chain endpoint pairs are disjoint. A simple five-path between two chain midpoints must use two edges in each chain and exactly one cross edge between their ends. The induced endpoint graph is split-complete and C6-free. Hence there are at most ten distinct endpoint pairs supporting four-chains. With A89's no-six/no-second-five restrictions in a minimum-rank counterexample, at most eleven long chains and total excess sum(max(length-3,0))<=12. Without those newer restrictions, in a marked block with t marks the previous A113 counting argument gives L_long<=12+t and E<=14+t (at most ten four-chains without an interior mark, plus at most two five-chains or the inherited equivalent long-chain allowance). These are direct substitutions in the older bound, not an unconditional solution of the defect inequality.

## 2. Additional saturation-specific constraints

Let X={a,a'} and Y={b,b'} be distinct endpoint pairs, with pure four-chains. The cross graph is a matching: no vertex can be adjacent to both ends of a pure four-chain because its two-edge path together with the chain gives C6. The midpoint argument ensures the matching is nonempty.

Every cross edge ab belongs to a four-cycle entirely outside the two chains' interiors. Indeed, take the internal vertices one edge from a and b. A five-path between them exits the two chains at a or a' (cost 1 or 3) and b or b' (cost 1 or 3). Both far exits cost six; mixed exits would require a'b or ab', impossible because ab is in the matching. Thus both near exits occur, with an exterior three-path from a to b. Its union with ab gives the asserted C4. If ab is the only cross edge, the same argument with the opposite ends gives an exterior three-path from a' to b'. Neither path uses the interiors of the specified chains.

Moreover every endpoint b has an exterior two-path to at least one of a,a'. Use the five-path between the midpoint of X and the interior vertex adjacent to b in Y. Exit costs 2 and 1 or 3; distinct endpoints forbid a zero-edge connection, so the costs are 2 and 1, leaving a two-path. In fact exactly one end is possible only if no common witness can connect both; no uniqueness of the chosen end or witness is asserted. These necessary constraints are stronger than split-completeness alone and suggest checking actual four-chain realizability rather than merely the split graph.

## 3. Literal nine-group construction

Number vertices 0 through 17 and pair (2i,2i+1). The 36 edges are
```
0-2 0-4 0-6 0-8 0-10 1-12 1-14 1-16
2-4 2-6 2-9 3-11 3-12 3-15 3-17
4-6 4-9 5-11 5-12 5-15 5-17
6-14 6-16 7-8 7-10 7-13
8-10 8-13 8-15 9-17 10-13 10-15 11-17 12-14 12-16 14-16
```
The Python checker enumerates all simple length-six cycles with the least vertex fixed, verifies none exists, verifies distinct group pairs and all 36 required edges, and checks maximum degree five. Local literal check passed. Thus the exact maximum number of groups is either nine or ten.

## 4. Exact ten-group decision

For distinct i,j, boolean p(i,j) selects the port of group i used in the unique ij-edge. Auxiliary q(i,j,k) is equivalent to equality of p(i,j),p(i,k). A simple C6 projects to a closed trail of six distinct edges in the group graph, each group appearing at most twice. At least five groups occur: with four groups all six K4 edges would occur and their odd degrees prevent a closed trail. With six groups it is a simple six-cycle; with five groups the repeated group splits the trail into two triangles (shorter closed trails would repeat edges). Conversely such a projected trail lifts to a simple C6 exactly when its two incident port choices agree at each occurrence and, at the repeated group, the two occurrence ports differ. Negating these conditions gives exact clauses: 60*binom(10,6)=12600 six-group clauses and 6*10*binom(9,4)=7560 five-group clauses. No other shapes are needed.

For symmetry fix a maximum-degree port of degree d, place it at group 0 port 0, put its d neighbor groups first, and orient all other groups so their edges to group 0 use port 0. The remaining port-choice row weights are between 9-d and d. Order row weights and then preceding upper-triangle port pairs lexicographically inside each of the two blocks; a lex-minimal block relabeling satisfies these orders. The code implements exact equality and unary threshold auxiliaries. d=5,...,9 covers every ten-pair instance. The trail generator is independently checked by brute enumeration at small orders; the actual SAT graph, if any, is checked by literal DFS. For UNSAT, a separately checked LRAT proof is required. A timeout is not a proof.

Reproduction: [Python generator](../sims/split_c6_agent145.py), [Lean LRAT reader/checker](../sims/CheckSplitC6LRAT145.lean). Push-filtered CI commit [714feb4](https://github.com/FlareZ123/sniper/commit/714feb412cb9158e646e8cfdb26b5defe1230bc9), [run 49488062613](https://github.com/FlareZ123/sniper/actions/runs/49488062613). Run queued at this checkpoint, so no certified ten-group decision is claimed. Existing checker adapted from CheckRankLRAT9.lean; only the solver-produced certificate, if available and independently accepted, establishes UNSAT.

## 5. Remaining obstruction

The 9/10 problem is a finite auxiliary decision, not a replacement for the all-order saturation problem. Even a nine-group upper bound would leave many smaller long-chain and short-chain configurations. The main open obligation remains a sharp global defect discharge or counterexample for unanchored kernels of rank at least nine. The bounds above reduce the maximum long-chain budget without enumerating bounded saturation orders. 

## 6. Eliminate degrees 8 and 9; at most one degree-2 port

Additional consequences of the complete Afzaly–McKay extremal lists [n=19,44 edges](https://users.cecs.anu.edu.au/~bdm/data/extremal/c6_n19e44.s6) and [n=18,41 edges](https://users.cecs.anu.edu.au/~bdm/data/extremal/c6_n18e41.s6), explicitly using their asserted completeness. In a ten-pair exact split graph the two port degrees in every group sum to 9, so counts of degree i and 9-i agree. An isolated port is impossible because deletion gives 45>ex(19,C6)=44. Deleting a degree-one port leaves one of the eight 19-vertex extremals. Every such graph has at least 12 degree-four vertices and at most three degree-five vertices; incrementing one old degree cannot balance the counts of 4 and 5, so degree one is impossible. Thus maximum degree is at most seven.

If two degree-two ports exist, they are nonadjacent: deleting adjacent ones gives 42>ex(18,C6)=41. Their deletion leaves one of 32 exact extremals. Exhaustively add four degree increments to the old degree multiset (an overapproximation, even allowing more than two increments to one vertex), append two degree-two ports, and require complementary degree counts and maximum degree <=7. Exactly one profile in one graph survives: the 21st listed extremal (zero-based index 20) has old degrees 4^12,5^4,7^2, which must become 4^8,5^8,7^2. The four degree increments necessarily raise four distinct old degree-four vertices to five (the total degree-four count decreases by four and there are only four increments). Each added degree-two port therefore joins two old degree-four vertices. But each of the 66 such vertex pairs in this extremal graph already has a simple length-four path. Adding their common neighbor would close C6. Hence at most one degree-two port. If a degree-two and degree-three port are adjacent, deleting them likewise leaves 41 edges, with three old degree increments on restoration. No extremal degree multiset admits such a restoration, so a degree-two port has no degree-three neighbor.

[Exact standard-library replay](../sims/degree_extremal145.py) embeds the two published sparse6 lists, parses them, verifies the order, size and C6-freeness of every listed graph, and implements the exhaustive degree multiset relaxations and 66 literal path checks. Local PASS; completeness of the external lists is an input. [CI 49490906114](https://github.com/FlareZ123/sniper/actions/runs/49490906114) queued. The ten-pair decision remains open in degree 5/6 and degree 7 with exactly one 2/7 pair. This reduction does not need the longer SAT run to finish.
