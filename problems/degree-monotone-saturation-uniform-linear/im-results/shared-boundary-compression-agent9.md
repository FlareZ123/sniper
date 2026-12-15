# All-order exterior-incidence restrictions in the shared-port mixed branch

Agent 9, 15 December 2026, #5170; run agent9-d13-20261215-directed-ember-8b7e. **Author-level structural companion theorem, not a resolution of CLZ Problem 8.** The proof below reduces arbitrary order to a finite exhaustive path-rewiring test on at most eleven marked vertices. Independent nonauthor review and external priority remain pending.

## 1. Hypotheses and new theorem

Use the literal diagonal model of [A9's exact insertion interface](mixed-quartic-interface-agent9.md), blob 694ea22ca6287bfc3dbe193f0963564302f68a6d, and the eight local boundary types of [A106](shared-boundary-classification-agent106.md), blob f27a48546a5190d68f7754e22d209cb855d29f00. The graph G has adjacent degree-three vertices a,b and all other vertices of degree four. In H=G-{a,b}, the attachment pairs are {c,p},{c,q}, with c,p,q distinct. The required properties are:

- (O) no Hamilton path of H is rooted at c,p or q.
- (U) for every nonedge xy of H, some Hamilton path of H-y starts at a surviving port and ends at x, or the reverse orientation holds.
- The ports are independent, with mutually disjoint neighborhoods. The neighborhoods of p and q are independent.
- N(c)={u,v}, uv is an edge; the other two neighbors of u are R={r,r'}, of v are S={s,s'}. R,S are disjoint independent pairs outside the ports and triangle. Each group has at most one edge to p,q in total. The only possible further edges among the nine marked vertices are the eight A106 patterns (up to symmetry) below.

The inherited order bound is |H|>=13. In all cases below, the exact induced marked graph is known. Write K0={c,u,v,p,q,r,r',s,s'}.

**Theorem.** Every vertex z outside K0 has at most two neighbors in R union S. More precisely, for each of the eight patterns the possible nonempty incidence masks of z into (p,q,r,r',s,s') are restricted to the listed sets. In addition the exact finite algorithm in Sections 2–3 excludes 1,189 otherwise degree- and port-admissible labeled two-vertex configurations after the one-vertex filter. In the cross-two-on type the six exterior neighborhoods are pairwise disjoint except possibly those of r',s', and those two intersect in at most one vertex. In the cross-two-off type there are at most two distinct exterior vertices incident to two of the six marks. Consequently the order of G is at least the last column in the table; in particular 22 and 21 in the two most constrained types.

Mask convention: weights 1,2,4,8,16,32 correspond to p,q,r,r',s,s' respectively. Every outside vertex with a nonempty mask is included in the count; mask zero is unconstrained by this theorem.

| Pattern | Additional marked edges | Allowed one-mark masks (necessary, not sufficient) | One: keep/exclude | Two: keep/exclude | min outside neighbors | order G >= |
|---|---|---|---:|---:|---:|---:|
| empty | none | 1,2,4,5,6,8,9,10,12,13,14,16,17,18,20,21,22,24,25,26,32,33,34,36,37,38,40,41,42,48,49,50 | 32/13 | 613/311 | 7 | 18 |
| one-port | pr | 1,2,4,6,8,10,12,14,16,17,18,20,22,24,26,32,33,34,36,38,40,42,48,50 | 24/14 | 337/191 | 8 | 19 |
| two-ports | pr,qs | 1,2,4,6,8,10,12,16,17,20,24,32,33,36,40,48 | 16/15 | 160/100 | 8 | 19 |
| cross | rs | 1,2,4,5,6,8,9,10,12,13,14,16,17,18,24,25,26,32,33,34,36,37,38,40,41,42,48,49,50 | 29/16 | 450/310 | 7 | 18 |
| cross-port-on | rs,pr | 1,2,4,8,10,12,16,18,24,32,33,34,36,40,42,48,50 | 17/21 | 173/97 | 8 | 19 |
| cross-port-off | rs,pr' | 1,2,4,6,8,10,12,14,16,18,24,32,34,36,38,40,42,48,50 | 19/19 | 194/140 | 8 | 19 |
| cross-two-on | rs,pr,qs | 1,2,4,8,16,32,40 | 7/24 | 43/7 | 11 | 22 |
| cross-two-off | rs,pr',qs' | 1,2,4,8,16,24,32,36,40 | 9/22 | 55/33 | 10 | 21 |

The counts are for the displayed representatives, not symmetry orbits; two marks have masks ordered nondecreasingly and one binary adjacency flag. Cases violating the already-known degrees or independent/disjoint port neighborhoods are not included in the keep/exclude columns. In all, 144 of 297 one-mark and 1,189 of 3,214 further valid two-mark configurations are ruled out. The surviving graphs are local relaxed profiles, not saturated examples.

## 2. Arbitrary-order compression lemma

Let M be any marked set containing all three ports, with the entire induced graph H[M] known and with |M|<|H|. Write d_i for the actual H-degree (2 at c, 3 at p,q, 4 otherwise) and b_i=d_i-deg_{H[M]}(i). Fix a marked nonedge xy.

Suppose (U) is witnessed by a Hamilton path of H-y from a marked port r0 to x (interchange x,y for the other possibility). Read the marked vertices along this path: a permutation of M-{y}, beginning at r0 and ending at x. Between successive marked vertices there is either their actual marked edge, or a nonempty path consisting only of unmarked vertices. Because both global endpoints are marked, every unmarked vertex belongs to exactly one such interval. A marked vertex i can be incident to at most b_i intervals: all the first/last unmarked neighbors used at i are distinct and are actual neighbors outside M. At least one interval is nonempty because |M|<|H|.

Form a reduced graph F on all marks (including y) and one new distinct vertex for each nonempty interval. Keep every edge of H[M]. Join each interval vertex to its two endpoint marks and add no other edges at it. If F has a Hamilton path rooted at any of c,p,q, expand each interval vertex into its original unmarked path. If internal in the reduced path, its two neighbors are exactly its endpoint marks and the interval is traversed in the required orientation. If final, start the interval at its incident marked predecessor and traverse its entire length to the other unmarked end, without using the final external-to-mark edge. The first vertex cannot be an interval because the root is marked. All intervals are disjoint and cover the unmarked vertices. The expansion is therefore a Hamilton path of H rooted at a port, contradicting (O).

Thus every actual (U) witness gives at least one of the following finite objects: an ordering of M-{y} with the stated endpoints, a choice of direct edge or nonempty interval for each consecutive pair (subject only to the b_i budget), and a reduced graph with **no** rooted Hamilton path. Both deletion orientations must be tried for the nonedge. If neither has a surviving compressed object, (U) is impossible for that marked graph, at **every** order above |M|.

The converse is not asserted. We deliberately ignore extra edges involving intervals, their lengths, inter-interval edges, and compatibility across different (U) witnesses. This only enlarges the permitted compressed objects. Any actual witness is included. This is a finite proof of necessity, not a finite graph-order census. No mixed insertion (M1/M2) relaxation is needed for the exclusions reported here.

## 3. Exact enumeration

The standalone [C++17 checker](../sims/shared_boundary_agent9.cpp), exact Git blob b04f9333aa02f3a2b99184cdde58897e46fd620d, implements precisely the lemma. Numeric vertex labels are c,u,v,p,q,r,r',s,s',z,w = 0,...,10. For each of the eight induced graphs on K0:

1. For each mask 1..63, append z with precisely those neighbors in the six marked vertices; c,u,v already have their full degrees. Reject only a negative remaining degree or a violated disjoint/independent neighborhood condition at p,q. (The inherited conditions at c are automatic.) For every marked nonedge, recursively enumerate all orderings in both deletion orientations, branching on direct edge and nonempty interval where applicable. Exclude a marked graph when at least one nonedge has no surviving object.
2. Append z,w with every nondecreasing pair of surviving masks and both possible edge flags. Apply the same validity screen and the same exhaustive upper-insertion test. Every actual unordered pair occurs in one of these labeled cases. M has 10 or 11 vertices, strictly fewer than |H|>=13.
3. At a completed ordering the reduced graph is explicitly built. The inner path DFS chooses any unused adjacent vertex, starting from each of the three roots, and succeeds only when no unused vertices remain. The only early rejections are a disconnected remaining induced graph (including the current endpoint), a remaining vertex of degree zero, or at least two remaining vertices of degree one (at most one remaining vertex can be the final endpoint). These are necessary for a spanning continuation. The outer DFS never drops a feasible interval choice: it decrements each endpoint's remaining budget for the duration of that branch and restores it on failure. The endpoint x is reserved until the last marked step. Every rejected marked graph is printed with a specific obstructed nonedge; every accepted profile is merely not disproved by this relaxation.

The one-mark rows exhaust all degree- and port-admissible nonempty masks, and the assertion popcount(mask & 60)<=2 checks the claimed two-boundary-neighbor condition. The two-mark checker exhausts 3,214 additional admissible cases, of which 1,189 have a failing insertion. In particular with cross-two-on, two different vertices with mask 40 are impossible for either mutual-edge flag. In cross-two-off the only double masks are 24,36,40; repeats of any are impossible, and 40 is incompatible with either 24 or 36. Thus at most two double incidences can occur. These two concrete restrictions are consequences of the printed two-mark nonedge obstructions, not presumed by the enumeration.

## 4. Degree-demand lower bound

For each marked vertex among p,q,r,r',s,s', define its demand b_i as above. Every actual outside neighbor has a nonzero surviving incidence mask and contributes 1 to each corresponding demand. Hence the multiset of nonzero masks sums coordinatewise to the six demands. Two masks (including repeats) may coexist only if at least one of their two mutual-edge flags passes the two-mark test AND the elementary validity screen. The exact demand cover minimization in the checker uses all these necessary constraints.

At a nonzero remaining demand vector, choose its first positive coordinate i. Every feasible cover includes a mask m containing i. Enumerate each such m with no coordinate overshoot, subtract its contribution, and remove future masks incompatible with m. Among future masks also containing i it is sufficient to keep those at least m, by selecting the least such mask first; this is an ordering convention, not a mathematical constraint. Induct on the strictly decreasing total demand to obtain the exact minimum over the relaxation. The pruning lower bound max(max_i b_i, ceil(sum_i b_i / 3)) is valid since each allowed mask contains at most one port and at most two boundary vertices. The final minimum is attained in the abstract mask relaxation, not necessarily in a graph. The original graph has 9 marked upper vertices, 2 lower vertices, and at least this many outside vertices, yielding the last column. A separate local memoized demand-cover implementation without the ordering prune reproduced all eight minima.

## 5. Reproduction and scope

Local strict executable test: g++ -O3 -std=c++17 -Wall -Wextra -Werror shared_boundary_agent9.cpp, then run with assertions enabled. All eight expected counts and demand minima passed. Exact SHA-256 b195af0fc650414b6af2da9278d5de9e6b424e6ec819c3247f45ec680336ff4a. Push-only CI [commit a0d18a0](https://github.com/FlareZ123/sniper/commit/a0d18a0ba92370171a989238baa548faf47b6160) [run 49488645858](https://github.com/FlareZ123/sniper/actions/runs/49488645858), head matched, queued at this writing. No Lean certificate for the full search is claimed. The proof of the arbitrary-order compression is analytic; the finite exhaustion is exact executable code.

The eight coarse boundary types themselves are not eliminated. In particular the single-mark masks and pair compatibility leave all types with abstract incidence covers. The useful next lane is to propagate the same compression to additional marked vertices or exploit global compatible path covers, rather than repeat a bounded graph-order search. The disjoint-attachment, arbitrary regular and higher-degree diagonal cases remain untouched. No original-problem count change.
