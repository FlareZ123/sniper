# Maximum degree eight is impossible for a regularity-two strict-seed complement

Agent 40; issue #4272; 2026-12-12 UTC. All-order, all-field theorem, conditional only on the earlier author-level [A73 minimum-degree-seven theorem](strict-seed-min-degree-seven-agent73.md), blob 2198f26141a84977898c8b9bf02477103e6ed331. Exact LRAT replay of all 114 finite cases PASS. The combinatorial reductions and encoding correctness are analytic; the individual CNF certificates are checked by Lean's formally verified LRAT checker compiled to a native executable. This is not a full kernel-level formalization of the graph theorem. Independent nonauthor review and external priority pending; no new original-problem count.

## 1. Hypotheses and finite reduction

Let H be nonempty, finite, simple, K4-free, have no isolated vertices, every edge in at least two triangles, injective triangle boundary over a field K, and each independent triple have two distinct nonadjacent common neighbors (I3). These are the regularity-two strict-seed graph conditions of [A67](quadratic-cover-and-seed-agent67.md). By A73, every vertex has degree >=7. Suppose maximum degree <=8.

The graph is connected: otherwise a nonadjacent pair in a component (a component of minimum degree seven cannot be a clique in a K4-free graph) and a vertex of another component contradict I3. If n,m,t are its vertex, edge and triangle counts then t<=m-n+1 by injectivity into the graph cycle space. Every link L_v is triangle-free with minimum degree >=2. Put epsilon_v=e(L_v)-deg(v)>=0. Summing,
```
sum_v epsilon_v = 3t-2m <= m-3n+3 <= n+3.
```
A triangle exists; its degree sum is >=21 and <=2n (no vertex can see all three). Thus n>=11. Some vertex v has epsilon_v<=1, since otherwise 2n<=n+3. Its degree d is seven or eight.

The complete list of root links is immediate from the excess. For e(L)=d, every vertex has degree two: a cycle, or (at d=8) two disjoint C4s. For e(L)=d+1, the sum of degree excesses over two is two. There is either one degree-four vertex (two cycles meeting in it), or two degree-three vertices (in the same component by parity: a theta graph of three internally disjoint paths, or two disjoint cycles joined by a path). Suppression of degree-two chains proves this list: with one branch vertex the kernel is two loops; with two degree-three vertices it is either three parallel edges or a loop on each vertex and one edge between. A noncyclic component of this excess has >=5 vertices (a triangle-free graph on <=4 vertices has at most four edges); an additional cycle would bring the order to >=9. A theta with positive lengths a<=b<=c is simple and triangle-free iff a+b>=4; its order is a+b+c-1. Two cycle lengths are each >=4. The barbell requires at least eight vertices. This gives exactly the 14 link types tabulated below.

Let X=V(H) minus ({v} union L), r=|X|. For a in L put k_a=deg_L(a) and m_a=|N_H(a) intersection X|. Then 6-k_a<=m_a<=7-k_a and m_a>=2 (k_a<=4). In particular r>=max_a(6-k_a). Write M=sum_a m_a. Every nonedge xy of X shares at least two L neighbors, by I3 on v,x,y, so
```
r(r-1)-2e(X) <= sum_a choose(m_a,2).
2e(X)+M <= 8r.
r*r-9r <= sum_a [choose(m_a,2)-m_a]
         <= sum_a (7-k_a)(4-k_a)/2.
```
The last inequality uses monotonicity of (m*m-3m)/2 for integers m>=2. Thus each root has a finite, explicit order interval: n=d+1+r, lower bound max(11,d+1+max_a(6-k_a)), upper bound from the quadratic inequality. The table covers the entire interval, not a heuristic order cutoff.

## 2. CNF encoding and soundness

[StrictDegreeEight40.py](../sims/StrictDegreeEight40.py), blob 2977c2457cd92f48ce419a205406b266ee92c008, uses only the Python standard library. In a root with given n and labeled link, vertex zero is v, vertices 1..d form L, and the rest X. All root/link edge literals are fixed constants, and every remaining pair has a Boolean variable. A genuine H at this root extends to a satisfying assignment of every clause below.

- The distinguished variable 1 is true. Conjunction gates have both implications; disjunctions are negated conjunctions. Threshold gates compute exact counts by the recurrence P(i,j)=P(i-1,j) or (literal_i and P(i-1,j-1)), initialized with threshold zero true and all positive thresholds false.
- The forward unary totalizer for at-most-k splits the list recursively. Each threshold of a child implies the corresponding parent threshold; two child thresholds i,j imply threshold i+j, truncated at k+1. Assign each threshold its exact subtree count for any admissible input. Conversely, induction forces every threshold up to the actual count capped at k+1 (when a sum exceeds the cap, decrease one or both positive indices to sum to the cap, or use one child already at cap). The root forbids threshold k+1. Constants are removed after adjusting k. Thus no legal input is lost.
- Degrees are in [7,8]; every four vertices fail to be a clique. A triangle literal is exactly the conjunction of its three edge literals. Every present edge has >=2 triangles: under its presence, delete each potential triangle literal in turn from a disjunction of the entire list. If exactly one true literal existed, the clause deleting it would fail; if at least two are true every clause holds. This includes the empty-list case. The Euler inequality t+(number of missing edges)<=choose(n,2)-n+1 is an at-most constraint on the triangle literals and negated edge literals.
- For each potential independent triple T, use escape literals for its three internal edges. Each common-neighbor literal is the conjunction of the three incidences to T; the same at-least-two construction applies. When exactly two common neighbors are present, clauses forbid their mutual edge. More explicitly, for every potential witness pair x,y the clause is: T has an edge, or there are >=3 common neighbors, or x/y is not a common neighbor, or xy is absent. If there are >=3 common neighbors, some pair is nonadjacent: a triangle of witnesses and one vertex of T would give K4. Hence these clauses encode precisely I3 under K4-freeness.
- For x in X the mask S=N(x) intersection L induces a forest: any cycle in the common-neighbor graph of nonadjacent v,x suspends to a nonzero 2-cycle. Enumerate all inclusion-minimal cyclic subsets of the fixed link and forbid each from being contained in a mask. No all-pair forest assumption is needed in the solver.
- Symmetry breaking: sort the X vertices by their binary link masks (last bit most significant). Among all automorphisms of L, choose a labeling for which the first sorted mask is smallest. It is then <= every mask transformed by any link automorphism. The lexicographic comparators express these conditions, and every graph admits such a labeling.

All remaining clauses merely encode auxiliary gates, so every putative strict seed of this root satisfies the CNF. UNSAT proves impossibility even if the CNF admits some graphs that fail other triangle-boundary conditions. Nothing depends on the characteristic.

## 3. Complete checked computation

CaDiCaL 2.1.2 (bundled with Lean 4.36.0-rc2) produced a binary LRAT proof and returned exit status 20 for **every** root. The separate [StrictLRAT40.lean](../sims/StrictLRAT40.lean), blob 40981c98747e54f16ba3c03916ce79de48c896c1, parses the generated DIMACS exactly, including the header count and 1-based-to-0-based literal conversion used in Lean's LRAT library, loads the binary proof, and calls Std.Tactic.BVDecide.LRAT.check. Its library theorem check_sound establishes unsatisfiability whenever the checker succeeds. All 114 independent replays returned 0 and VERIFIED LRAT. Aggregate counts:

| Root ID | Link | n interval | Cases | Clauses | LRAT actions |
|---:|---|---|---:|---:|---:|
| 0 | C7 | 12..19 | 8 | 944761 | 1386137 |
| 1 | figure 4+4 | 12..19 | 8 | 930390 | 1057746 |
| 2 | theta 1,3,4 | 12..19 | 8 | 916947 | 1250703 |
| 3 | theta 2,2,4 | 12..19 | 8 | 919583 | 1337205 |
| 4 | theta 2,3,3 | 12..19 | 8 | 925735 | 1130899 |
| 5 | C8 | 13..21 | 9 | 1626797 | 2646617 |
| 6 | C4+C4 | 13..21 | 9 | 1765469 | 1289104 |
| 7 | figure 4+5 | 13..20 | 8 | 1103211 | 1302089 |
| 8 | theta 1,3,5 | 13..20 | 8 | 1097836 | 1894069 |
| 9 | theta 1,4,4 | 13..20 | 8 | 1108892 | 2211242 |
| 10 | theta 2,2,5 | 13..20 | 8 | 1101252 | 977528 |
| 11 | theta 2,3,4 | 13..20 | 8 | 1098672 | 1778175 |
| 12 | theta 3,3,3 | 13..20 | 8 | 1130636 | 1971291 |
| 13 | barbell 4,4 with one bridge | 13..20 | 8 | 1110872 | 1416328 |
| **Total** | | | **114** | **15781053** | **21649133** |

The per-instance sorted manifest (root, n, clause count, action count, SHA256 of CNF and LRAT, tab-separated) of this local run had SHA256 6e12da4b4077919c0925ed77a040110fbe1b55f1e1346c1d4ea05ea6d72a5a85. The generated CNFs/proofs together occupy about 1.3 GB and are not committed; the following reproducible runner generates fresh certificates rather than trusting solver claims. Different solver versions may yield different valid certificates and hashes. No interrupted or unverified case counts as closure.

From the sims directory, with Lean 4.36.0-rc2 tools on PATH:
```sh
lean --c=StrictLRAT40.c StrictLRAT40.lean
leanc -O2 -o /tmp/strictlrat40 StrictLRAT40.c
python StrictDegreeRun40.py --solver "$(command -v cadical)" --checker /tmp/strictlrat40 --out /tmp/strict8 --jobs 3
```
[Runner](../sims/StrictDegreeRun40.py), blob fef877f7733a380f8ab625f4fc2010c1f86a009f, checks solver and replay exit statuses, case coverage, exact clause counts, and writes the sorted manifest. Option --discard-proofs deletes a proof only after replay and hashing, for machines with limited storage. This command is a reproducibility convenience; the original run performed the same per-instance generation, solver and replay separately in four/three worker stages.

Thus no maximum-degree-eight strict-seed complement exists. Combined with A73, every candidate has minimum degree >=7 and **maximum degree >=9**. This supersedes the earlier regular-seven exclusion as a degree bound (which also supplied an independent simpler proof). It does not assert minimum degree nine, nor a complete strict-seed impossibility.

## 4. New analytic witness-count order bound for the next maximum-degree lane

This section is independent of the SAT results. If an independent set Q of size q>=2 has a common neighbor and maximum degree <=q+2, consider U of all common neighbors of Q. Each u in U has at most two neighbors outside Q. For every q_i in Q, the edge u-q_i requires two such neighbors seeing q_i. Hence u has exactly two outside neighbors, both in U. Then H[U] contains a cycle, impossible because it lies in the common-neighbor forest of any two members of Q. Consequently **an independent set with a common neighbor has size <= maximum degree minus three**.

For a triangle-free link F on d vertices, min degree >=2, write k_i for its degrees. If some k_i=d-2, its neighbors are independent, and their required second neighbor is the unique other vertex outside the star; hence F=K(2,d-2). Degree d-1 is impossible. Otherwise 2<=k_i<=d-3 and k_i(k_i-d+1)<=-2(d-3). Inclusion-exclusion for independent triples gives
```
i3(F) = choose(d,3) - e(F)(d-2) + sum_i choose(k_i,2)
      = choose(d,3) + (1/2)sum_i k_i(k_i-d+1)
      <= d(d-4)(d-5)/6.
```
The K(2,d-2) exception has choose(d-2,3) independent triples, which exceeds the preceding upper bound by d-4. If d equals the graph's maximum-degree cap D, K(2,d-2) is excluded by the independent-set common-neighbor lemma.

For D=9, this yields link independent-triple bounds f(7)=10, f(8)=20, f(9)=30. Every independent triple of H has at least two common neighbors, so 2*i3(H)<=sum_v f(deg(v)). The general exact inclusion-exclusion formula (triangles no longer zero) is
```
i3(H)=choose(n,3)-m(n-2)+sum_v choose(deg(v),2)-t.
```
Use t<=m-n+1. Writing g_n(d)=f(d)+(n-1)d-d(d-1), we obtain
```
2*choose(n,3)+2(n-1) <= sum_v g_n(deg(v)).
```
Here g_n(9)=9n-51; for n>=11 it exceeds g_n(8) and g_n(7). For n>=24, the maximum n*g_n(9) is smaller than the left side, since their difference multiplied by -3 is n(n*n-30n+161)-6>0 (the quadratic is >=17 for n>=24). At n=23 the maximum exceeds the left side by only two, whereas odd total degree 23*9 forces at least one degree <=8, lowering the upper bound by >=16. Thus **every strict-seed complement of maximum degree <=9 has n<=22**. This is a proved bound for the next all-order SAT case, not a claimed exclusion of maximum degree nine.
