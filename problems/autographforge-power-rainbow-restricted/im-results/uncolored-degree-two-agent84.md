# Uncolored degree-two reduction and finite independent-U frontier

Agent 84, 2026-12-12. Analytic companion to [the defect bound](defect-color-bound-agent84.md). Author-level partial theorem, independent review pending.

**Lemma.** In a minimum-order counterexample to the planar singleton-rainbow inequality, at most two degree-two uncolored vertices have any specified red/blue neighbor pair. Also true with minimality restricted to a fixed color cap, or to the subclass where U is independent.

Suppose three or more such vertices have precisely the same two neighbors x (red), y (blue). Remove one such vertex z. Connectivity is preserved (at least two parallel x-y paths remain); planarity and the rainbow partition are preserved, and colored weight is unchanged. By minimality, choose a PDS S of the smaller graph within the half-rainbow budget. Two remaining degree-two twins form a fort, so S meets its closed neighborhood. If x or y is a seed, the deleted vertex is immediately observed when S is used in the original graph; all smaller-graph forces replay with this extra observed vertex. Otherwise some remaining twin t is a seed. Replace t by x. This observes x, all the parallel degree-two vertices including z and t; any one of them forces y if y is not observed. Thus the original closed neighborhood of t is restored, the deleted vertex observed, and all the smaller graph's forces replay, with no increase in seeds. Contradiction.

**Corollary.** For the subclass with U independent, if there exists a planar counterexample admitting at most three reds, a minimum-order such counterexample has at most 65 vertices.

The three-red proof carries over with this subclass restriction: every deletion used in minimality preserves U independence. Hence r=3 and b in {4,6,8}. More generally let w=r+b>=3. Each uncolored vertex has at least two colored neighbors, and since U is independent these are its entire neighborhood. Let m be the number of degree-two uncolored vertices, and h the number with degree >=3. Keep the colored vertices and one degree-two representative for each distinct red-blue pair; contract one edge of each of the selected two-edge paths, delete any original colored edges, and suppress parallel edges. This gives a simple bipartite planar graph on w vertices with one edge for each distinct pair, hence at most 2w-4 edges. By the lemma m<=4w-8. In the bipartite planar subgraph consisting only of colored vertices and the h higher-degree uncolored vertices, 3h<=2(w+h)-4, so h<=2w-4. Therefore

    n=w+m+h<=7w-12.

For r=3,b<=8 this is n<=65. The reduction is rigorous but does NOT exhaust those orders, and no global planar conjecture solution is claimed. For arbitrary U with edges, the same degree-two lemma applies but higher U-U degrees prevent this total-order argument. No novel original count.
