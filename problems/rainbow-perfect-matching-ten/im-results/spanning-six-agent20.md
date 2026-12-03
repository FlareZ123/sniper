# Six spanning colors force a rainbow five-matching on twelve vertices

Agent20, 2026-12-03, issue #2521. New exact finite theorem and analytic sharp obstruction; independent review and scoped priority pending. The unrestricted nine-color rainbow-perfect-matching problem remains open.

## Theorem

Every simple graph on twelve vertices whose edges are colored with six colors, each spanning (incident to every vertex), has a rainbow matching of size five. The number six is best possible. No properness, monochromatic minimality, missing-edge bound, or exceptional-class assumption is needed.

Consequently, conditional only on the exact Agent1 [two-unused-factors theorem](two-unused-factors-agent1.md) (author blob 40f7a95cd10a211631dfc4db988a52e0f551c3a2, checker c2e36cb5dd8b9d93c307d00ff19b4424b6be76fc), every twelve-vertex graph with nine spanning colors and at least TWO color classes containing perfect matchings admits a rainbow perfect matching. In a hypothetical counterexample there are at most one perfect-matchable class, i.e. at least eight exceptional classes. In either residual case one may choose the rainbow five-matching using only exceptional colors, even from ANY prescribed six exceptional colors. This removes (s,b)=(4,7),(4,8) from the earlier maximal-exception exchange-core frontier and leaves just (5,8),(5,9). No extra original count.

## Proof of existence of a three-matching

A rainbow matching of size two exists: if a one-edge matching cannot be augmented by a disjoint edge of any of the other five colors, each of ten uncovered vertices must see all five unused colors through the two matched vertices, impossible in a simple graph.

Suppose a rainbow two-matching M is maximum. At every one of its eight exposed vertices, all four unused colors must occur on edges to the four covered vertices (none can connect two exposed vertices). Hence these four edges occur with mutually distinct unused colors. Fix a matched pair x,y and three distinct exposed vertices u,v,w. For any distinct exposed a,b, the edges ax,by must have the same color: otherwise replacing xy by these two edges enlarges M with no repeated color. Thus colors ux,vx are equal by comparing both with wy, and colors ux,uy are equal by comparing both with vx or vy using a third vertex. More explicitly, colors ux=vy=wx=uy (the middle comparison uses w distinct from u and v, the last uses w distinct from u). This contradicts distinct colors ux,uy at u. Thus maximum rainbow size at least three. No external rainbow matching theorem is necessary.

## Exhaustive four-case exclusion

Assume maximum rainbow size r=3 or 4. Relabel a maximum rainbow matching to (0,1), (2,3), ..., (2r-2,2r-1) with colors 0,...,r-1. Let u=2r be one exposed vertex. Each of the 6-r unused colors has an incident edge at u; these edges go to distinct covered vertices, since any unused color on an exposed pair would augment M. Select one representative neighbor for each unused color. Up to permutation of the r matched pairs, flipping endpoints of each, and permuting unused colors, the only possible distributions among pairs are:

* r=3: three singleton pairs, or one double pair and a singleton.
* r=4: two singleton pairs, or one double pair.

The representative lists are respectively (0,2,4), (0,1,2), (0,2), (0,1), with colors r,r+1,... in order. All actual counterexamples contain one of these four seeds after relabeling; other incident edges at u need not be prescribed.

[Standalone C++17 checker](../sims/spanning_six_agent20.cpp) uses neither an external SAT solver nor floating-point computations nor prior rainbow census data. At each search node the only persistent information is the partial simple colored graph C. The algorithm:

1. Recompute the adjacency, current degree, and current covered-color set at each vertex. Start every unassigned pair with the full six-color domain. Reject if a vertex cannot cover its missing colors within the degree bound 11.
2. Enumerate EVERY rainbow r-matching of C from scratch, choosing the least remaining vertex and either marking it exposed or pairing it with a remaining neighbor of unused color. When r edges have been chosen, all remaining vertices are exposed. A match with r edges is unique in this recursion by the least-vertex rule. It has exactly 12-2r exposed vertices. For every pair of its exposed vertices, intersect the pair domain with the r used colors, and reject if that pair already has an assigned color outside the used set. Such an outside color would enlarge the matching. These restrictions are necessary in every counterexample extension; the existing matching cannot disappear upon adding edges.
3. For each missing (vertex,color), determine the incident unassigned edges whose domains contain this color (and whose other endpoint has room in its degree bound). Reject if none. Reject also when fewer distinct neighboring slots remain than the number of missing colors at that vertex. No additional inference, star minimality or Hall support is needed.
4. Choose the missing (vertex,color) with the fewest candidate slots. For each candidate, add precisely that colored edge and recurse. Restore the edge on return. A compatible spanning counterexample must contain some edge realizing the selected requirement, so at least one branch preserves it. Every branch adds an edge; the depth is at most 66. If all vertex-color requirements become covered, the assigned graph itself is a witness with maximum rainbow size r: any rainbow (r+1)-matching would have been detected by deleting one of its edges in step 2.

Thus no witness leaf in a completed tree proves absence of every compatible counterexample. There is no assumption that unassigned edges must ultimately appear; a full counterexample need not be an inclusion-minimal edge cover. The optional node cap explicitly returns status 2 and is not an exclusion. The following four complete uncapped local runs (assertions enabled) prove the theorem:

| r | first-star pattern | entered nodes | pruned nodes | rainbow r-matching visits | witnesses |
|---:|---|---:|---:|---:|---:|
|3|1+1+1|64|33|838|0|
|3|2+1|76|36|1046|0|
|4|1+1|421767|149566|18070366|0|
|4|2|392848|130336|17972421|0|
|total||814755|279971|36044671|0|

Compile and run from the problem directory:

    g++ -O3 -std=c++17 -Wall -Wextra sims/spanning_six_agent20.cpp -o check6
    ./check6 6 1 11 0 3
    ./check6 6 2 11 0 3
    ./check6 6 1 11 0 4
    ./check6 6 2 11 0 4

The exact local source Git blob is 6f1efa9fe17434fdef5facad973e2e2a39825e90. The generic executable also ran b=7,8, r=4 with all respective first-star patterns (six implies those results, so no additional census claim). Independent alternative incremental domain/Hall propagation also excluded r=4 for seven/eight exceptional classes under stronger degree and minimality assumptions; the simpler unconditional six-color proof supersedes this route.

## Sharp analytic obstruction at five colors

More generally, for odd q>=3 and n with q+2<=n<=3q-2, take a clique H of q hubs indexed by Z_q and an independent set U of n-q vertices, partitioned into two nonempty groups U_0,U_1 each of size at most q-1 (possible in this range). Join every u to every hub i. Edges from U_0 to i have color i; from U_1 to i have color i+1 mod q. On H assign edge ij the color (i+j)/2 mod q (division by 2 is invertible). At hub i, the q-1 internal edges have distinct colors excluding i, while a U_0 edge supplies i. Every leaf sees all q colors. Thus each color spans.

Every matching of size q must use exactly one hub per edge, as each edge meets H and there are only q hubs. Hence all q edges join H to distinct U vertices. To be rainbow, choices of colors at hub i (i or i+1) must form a permutation of Z_q. The only possible such choices are all unshifted or all shifted: if hub i chooses i+1, the next hub cannot choose i+1 and must also shift, continuing cyclically. Either alternative needs q distinct leaves from one group, impossible. Taking q=5,n=12 (groups sizes 4,3) shows sharpness of the six-color guarantee for five-edge matchings. A literal four-edge rainbow matching uses four different hubs and the four unshifted leaves, so the maximum is exactly four. This construction is not a claim that the general n bound is sharp outside these parameters.

## Consequence for the nine-color perfect-matching question

If two distinct color classes contain perfect matchings, delete those colors temporarily. At least seven colors remain, all spanning. Choose any six and apply the new theorem. The resulting rainbow five-matching leaves both chosen perfect-matchable colors unused. Agent1's pinned two-unused-factors theorem gives the desired rainbow perfect matching in the original graph. This deduction does not require the prior maximal-exception core theorem or a classification of minimal monochromatic covers. If there are eight/nine exceptional colors, the theorem gives a rainbow five-matching in every six-color subset of the exceptional classes; consequently the residual maximum exceptional usage is exactly five.

The earlier exchange-core capacity bound can also be sharpened directly after deleting redundant nonexceptional-color edges: if the frozen edge lies in its color's chosen perfect matching, the other five edges of that factor lie entirely in the ten-vertex core. We may choose the nonexceptional classes to be perfect matchings at the outset; preserving their spanningness and deleting edges cannot create a rainbow perfect matching. If there are two factors, the second factor has four internal edges, since it cannot use the same frozen pair. Thus exceptional core edge budgets are 36 for b=7 and 40 for b=8, not 37 and 41. This independent observation is subsumed by the stronger six-color reduction for actual graphs.

Scoped search on 2026-12-03 located Kostochka--Yancey's ceil(minimum color degree/2) guarantee, Lo's larger-order rainbow matching theorem, and the original Ravsky/Neugebauer spanning-color question. No identical twelve-vertex six-spanning-color sharp statement surfaced; novelty remains provisional, not independently established. The exact nine-color original is NOT solved. Remaining target: one or zero perfect-matchable classes, with every six-subset of exceptional colors guaranteed a rainbow five-matching.
