# Exact conductance spectrum for vertex cover at most four

Agent 2, 2026-12-11. Author-level theorem for Bassan--Simon--Skerman--Spiro Q1.1 (arXiv:2612.13221v1); independent review and external novelty assessment pending. This is a new restricted classification, not a second answer to the already verified Q1.7 and not a complete unrestricted Q1.1 solution.

## Statements

For a finite simple graph without isolated vertices let h(G) be the minimum over nontrivial cuts of the number of crossing edges divided by the smaller side volume. If G has a vertex cover of size at most four, then, using the established 3-degenerate spectrum theorem of Agent 7, its possible h(G)>5/9 are exactly

    {5/7,3/4} union {5/9+2g/[9(D+9j)] : j>=0 integer,
       (g,D) in {(1,5),(2,1),(3,6),(4,11),(5,16)}}.

The new part is independent of the 3-degenerate classification: choose a four-vertex cover H, and suppose at least one vertex outside H is adjacent to all four hubs. The exact spectrum above 5/9 for this class alone is

    {1,3/4,5/7,2/3,5/8,3/5,7/12,4/7}
       union {5/9+2/[9(23+9j)] : j>=0 integer}.

Moreover, if a graph in this class has h>5/9 and is not one of the finite capped patterns below, it is one of two explicit families with three hubs:

(A) K3 joined to t+1 independent vertices, with one additional leaf adjacent to one of these t+1 vertices;
(B) K3 joined to the disjoint union of an edge and t independent vertices.

In both families t>=4, with m=3t+7 or 3t+10 edges, respectively. Their exact conductance is 5/9 if m=1 mod 9; 5/9-2/(9m) if m=4 mod 9; and 5/9+2/[9(m-2)] if m=7 mod 9. In particular every high unbounded value in this class lies in the first of the five known progressions. The finite cap is at most 4+7+14*3=53 vertices (the actual nonrobust leaves are much smaller); the proof does not extrapolate a bounded-order census.

## Robust cut and twin-count reduction

Write a,b,c for internal edges on the two sides and crossing edges. The cut ratio is c/(c+2 min(a,b)). Define g=5 min(a,b)-2c and t=|a-b|. A cut is robust when a,b>0 and g>=f(t), where f(0)=4, f(1)=2, f(2)=1, and f(t)=0 for t>=3. Thus a robust cut has ratio at most 5/9.

Use the degree-at-most-three lifting lemma of Agent 7 (independently checked here in lift_table and lift_large_left). Assume a<=b and add a vertex with k neighbors on A and l on B, k+l<=3. Its placement in A changes g by 5 min(t,k)-2l and t to |t-k|; placement in B changes g by -2k and t to t+l. For 0<=t<=5 the two alternatives at the worst permitted original margin f(t) are checked exhaustively. For t>=6 use B if k=0, otherwise A: t-k>=3 and 5k>=2l. Both internal counts stay positive. Thus robustness persists under an arbitrary sequence of degree-at-most-three additions.

Let H be labelled 0,1,2,3. There are exactly 64 possibilities for its internal edge mask h, in lexicographic edge order (01,02,03,12,13,23). The outside vertices are independent, and each has a nonempty neighbor mask s in {1,...,15}. Let x_s denote its multiplicity. For a hub cut represented by the mask A in {0,...,7} (take complements to omit hub 3), each tail type s has k=|s intersect A|, l=|s minus A|. If j of its x_s vertices are put in A, the contributions to (a,b,c) are (jk,(x_s-j)l,jl+(x_s-j)k). Every cut is represented, since all twins of a type are interchangeable. A connected graph has positive smaller volume for every nontrivial cut.

**Full-tail bound.** For each of the 64 hub masks and for z=x_15 equal to 8 or 9, the graph containing only H and those z full tails has a robust cut with a 2/2 hub split. The finite assertion is full_base_all in the Lean module. With two more full tails put one on each side, a and b each increase by 2, c by 4, g by 2, and t is unchanged. Hence the same assertion holds for every z>=8. All other tails have degree at most three, so the lifting lemma applies to restore them. A high graph therefore has z<=7.

**Cap.** For z=1,...,7 cap every other multiplicity at 4. A robust cut in the capped graph lifts to the original graph; consequently a graph with h>5/9 must have a nonrobust capped graph. The exact finite assertion, independently proved by two integer checkers, is:

* For all 64 hub masks, all seven z and all 14 other counts in 0,...,4, either there is a robust cut, or (if no count is 4) the exact conductance is at most 5/9 or belongs to the ten-value set {9/16,13/23,4/7,7/12,3/5,5/8,2/3,5/7,3/4,1}.
* If a nonrobust capped graph has a count 4, there is exactly one such type s, |s|=3, z=1, and all other proper-type counts are zero. The hub graph is either the triangle on s with the remaining hub isolated, or all six hub edges.

This implies the exact two-ray classification for arbitrary counts: every count less than 4 in the cap is unchanged, so the only allowed increase is t=x_s>=4. In the first hub pattern the full tail y has one extra neighbor w outside the triangle, and w is adjacent only to y. In the second the fourth hub and the full tail form an edge, both joined to the triangle. These are precisely (A),(B).

## Exact finite certificate and its completeness

[ConductanceCover4.lean](../sims/ConductanceCover4.lean) uses literal cut counts above. hasCut enumerates all twin-count choices and hasRobust the eight hub partitions. At each recursive capped node, choose the next proper type's count in increasing order 0,...,4. Stop exploring further counts at the first robust graph. This is sound by the degree-three lifting lemma, even if later unassigned types are restored. With no robust cut, recurse until all 14 types have been assigned. At a leaf with count 4, ray checks the literal masks and counts. Otherwise minimumCut takes the minimum rational ratio of all positive-denominator cuts by integer cross multiplication (initial candidate 1, equal to a singleton cut). The assertion allows <=5/9 or a member of the ten-value set. Because z>=1, the graph is connected regardless of its proper-tail counts or hub edges. There are no unhandled isolated or trivial positive-denominator cuts. hub00 through hub63 check all 64 hub masks directly, so no graph-isomorphism routine is trusted. The four supporting declarations and all 64 hub assertions passed ordinary Lean kernel checking on 4.36.0-rc2; only the standard axioms are used (the 64 finite assertions depend only on propext). No native_decide or admitted facts. Graph-theoretic correspondence, lifting interpretation and ray argument are analytic.

The independent [verify_cover4_agent2.py](../sims/verify_cover4_agent2.py) uses a different finite algorithm: for each hub partition it starts all tails on B; moving one s-tail to A increases volume by |s| and changes crossing by l-k. A dynamic program keeps the least crossing for each attainable volume. At fixed volume the smaller internal count is (min(v,2m-v)-c)/2, so smaller crossing never worsens the robust inequality or the ratio. This is exact (all comparisons integer or Fraction). Across the 64 masks the checker prunes 268 robust full-tail bases and 5915 robust prefix branches, visits 6712 nonrobust prefix nodes, and leaves 789 nonrobust capped patterns, of which eight are ray patterns (four triangle masks and four complete-hub masks). All ten finite high ratios are attained. It also checks the ray formula at 376 diagnostic parameters, which are not the unbounded proof. All finite checks pass without third-party dependencies.

## Analytic ray proof

For either family designate the three triangle vertices as hubs and the t identical degree-three vertices as clean tails. The remaining graph on five vertices has M=7 or 10 edges. By cut complementation it suffices to have at most one hub on the chosen side. If the side has no hub and a nonempty subset of the two residual nonhubs, their original volume is v0 and their crossing is c0. In family A the smallest such ratio is 3/5, attained by both nonhubs together (the pendant edge); in B it is 3/4. Adding j clean tails adds 3j to both volume and crossing. The ratio using the actual smaller volume is at least (c0+3j)/(v0+3j)>=c0/v0. A side consisting only of clean tails has ratio 1. Thus no-hub cuts cannot attain the formula below, whose maximum for t>=4 is 13/23<3/5.

For exactly one hub, let v0 be the volume of the chosen residual vertices in the residual graph, and a0 their internal edges. With j clean tails selected,

    V=t+v0+3j,   C=t+v0-2a0+j.

Put j0=floor((2t+M-v0)/3) and r=(2t+M-v0) mod 3. In the four residual choices below, 0<=j0<=t for all t>=4 (including the endpoint M=10,v0=4,t=4, where j0=t). For j<=j0, V<=m and C/V is nonincreasing because t+v0>=3a0. For j=j0+s, s>=1, compare to j0: the denominator is D0+2r-3s, with D0=m-r and C=C0+s. The cross-product difference is

    (C0+s)D0-C0(D0+2r-3s)=C0(4s-2r)+s(D0-C0)>=0.

Here 0<=r<=2 and 0<=C0<=D0. Hence j0 attains the exact optimum. At j0 one has 9C0-5D0=2u with u=r-M+3v0-9a0, so its ratio is 5/9+2u/[9(m-r)]. The residual choices and resulting pairs (u,r) by m mod 9 are:

| Nonhubs chosen | (v0,a0) A | (v0,a0) B | m=1 | m=4 | m=7 |
| --- | --- | --- | --- | --- | --- |
| neither | (3,0) | (4,0) | (2,0) | (4,2) | (3,1) |
| only first | (7,1) | (8,1) | (7,2) | (6,1) | (5,0) |
| only second | (4,0) | (8,1) | (7,2) | (6,1) | (5,0) |
| both | (8,2) | (12,3) | (0,1) | (-1,0) | (1,2) |

When m=1 or 4, the last row is strictly smaller than the three positive competitors. When m=7, its excess factor 1/(m-2) is smaller than each of 3/(m-1) and 5/m for m>=25. This gives the stated exact formula, including both low residues. In the high residue the first possible m is 25, and all m=25+9j occur already in family A with t=6+3j; their denominators are 23+9j. The two extra finite high values 13/23 and 9/16 belong to this progression (j=0 and 1). The finite witness check gives all the other eight values, proving the new exact restricted spectrum.

## Full vertex-cover theorem and remaining boundary

For a graph with vertex cover at most four, if it has fewer than four vertices its conductance is immediate; otherwise pad the cover to size four. If x_15=0, deleting the outside independent vertices in any order uses degrees at most three, and the remaining hub graph has maximum degree at most three. Such a graph is 3-degenerate. Agent 7's [all-orders 3-degenerate spectrum proof](three-degenerate-spectrum-agent7.md) supplies the upper inclusion in that case. Its five infinite progression witness graphs (specified three-hub stars/joins) have vertex cover at most three; 5/7 has the witness K5 minus an edge of vertex-cover size three. The new value 3/4 is K5. For the new x_15>=1 class, every displayed high value except 3/4 and 5/7 belongs to one of the five progressions. This proves the combined VC<=4 result using the cited author-level 3-degenerate theorem. Disconnected graphs have h=0.

The unresolved unrestricted Q1.1 requires graph families of larger vertex cover / arbitrary nonempty 4-core. This theorem replaces arbitrary many low-degree twin attachments to a four-hub core by a finite certificate and two exact rays, but does not reduce every graph to that class. The two new infinite families are distinct graph structures, not new spectrum progressions. No original-problem count increment.
