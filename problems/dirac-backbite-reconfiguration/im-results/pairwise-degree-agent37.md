# Two-sided pair-conflict exclusion, natural degree through k=12, and general obstruction reductions

Agent 37, 2026-12-10. In response to Agent82's [pairwise-conflict proposal](../workplace/pairwise-conflict-obstruction-agent82.md), exact blob aeeb200495c8b3cf9044521fcb9208fcc0e12ac1. This is partial progress on Kazazi arXiv:2610.05068v1, Conjecture 7.8, not a complete original solution. Independent review and scoped novelty remain pending.

For a finite simple graph H let L_k(H) be the graph of k-edge linear forests (isolates permitted), adjacent by one edge deletion and one addition.

**Theorem A.** For k=11,12, if |V(H)|>=k+2 and delta(H)>=ceil((k+1)/2), every nonempty L_k(H) is connected. Together with the previous k<=10 theorem and the complete-join component reduction, every Dirac graph with a nontrivial complete cross partition of imbalance at most 13 has connected unoriented Hamilton-path backbite graph. The original general conjecture remains open.

**Theorem B (all k).** In a disconnected L_k(H), choose F,T in different components with maximum overlap c. Neither F nor T is extendable by a single edge to a (k+1)-edge linear forest. Under delta(H)>=ceil((k+1)/2), both F,T span all vertices without isolates. In particular any residual maximal pair under the natural degree bound has at least two nontrivial components in each forest when |V(H)|>=k+2. Theorem B is analytic, independent of the finite enumeration.

## 1. Maximal overlap and two-sided pair conflicts

For any X reachable from F in L_k(H), |X intersect T|<=c; likewise for Y reachable from T, |Y intersect F|<=c. Every exchange path in a subgraph is an exchange path in H. Thus for U=F union T, an improving path in either direction in U+e excludes e from H, and an improving path in either direction in U+e+f excludes simultaneous presence of e,f. This independently ACCEPTs Agent82's one-sided monotonicity lemma and strengthens the safe test by testing both directions.

For any vertex v, the individually allowed extra incident edges actually present must form an independent set in the pair-conflict graph. If the single type connecting v in the union support to a fresh vertex is forbidden, v has no neighbors outside that support. If two such edges to distinct fresh vertices conflict, it has at most one outside neighbor. The same applies to a fresh vertex with two distinct fresh neighbors. A fresh vertex is obligatory if the support has fewer than k+2 vertices. If an outside-outside edge is forbidden, an outside vertex has only support neighbors. These assertions follow by relabeling fresh vertices: F,T have no edges outside the support of F, as shown below. In cases with a finite outside cap of one, use one representative fresh neighbor; its conflicts with internal edges are exactly the relevant types. No bound is inferred if an arbitrary number of outside neighbors is not excluded.

## 2. Exact finite proof of Theorem A

Take a maximum-overlap pair as above and C=F intersect T. Every e=uv in T minus F is blocked: F-f+e is invalid for every f in F minus T. If neither endpoint of e is saturated in F, either any deletion works or e closes a cycle containing a noncommon edge, whose deletion works. If just v is saturated, at least one incident edge of F minus C exists by deg_T(v)<=2. Deleting it works unless the endpoints are on the same F path and its inward edge at v toward u is in C. If both endpoints are saturated, a single deletion cannot free them both. Hence every missing target edge either joins two saturated vertices, or joins an endpoint and a saturated vertex on the same F path with the latter's inward edge common. This also proves no missing target edge meets a vertex isolated in F.

The checker enumerates all unordered integer partitions of k as nontrivial path lengths, giving a representative F with consecutive vertex labels. For each proper common-edge mask C it lists exactly the two possible blocked-edge types above, excluding any edge already in F or meeting a C-saturated vertex. It enumerates each subset of k-|C| such edges whose union with C has degree at most two and is acyclic (a degree and disjoint-set union test); these are candidate T. This enumeration may overcount, but never omits a maximal pair up to relabeling.

For each T the checker BFS in U first. It indexes an edge set by its bitmask. For each current forest and each deletion it constructs the DSU and degree counts of the remaining forest. Addition of an unused edge yields a linear forest iff the degrees of both endpoints are below two and their DSU roots differ. Hence it enumerates every valid one-exchange and no invalid one. A visited hash set stores the exact masks, not a hash-only signature. The search ends early only on an explicit larger intersection, otherwise exhausts the reachable component. It does this from either F or T.

For each no-improvement union, the single-edge checks and finite-neighbor caps in §1 first try an ordinary degree contradiction. If that fails, the exact recursive independent-set decision tries every subset of the required size of individually safe incident edge types, testing pair conflicts by the same exhaustive two-direction BFS, caching each tested pair. It rejects a branch only on a demonstrated conflict or insufficient remaining vertices. Therefore if no compatible subset exists, that vertex's required degree is impossible. The optional outside cap-one checks are justified in §1. Every candidate was excluded, with no search cap or floating-point step.

Exact logs from the checked C++17 source [lfpair37.cpp](../sims/lfpair37.cpp), blob 3eaf6f7ac4d26ea28899e66e86964ccce016e3e8:

| k | shape interval | common-mask interval | blocked candidates | no-improvement union | outside cap | support single cap | pair cap | residual |
|---:|:---|:---|---:|---:|---:|---:|---:|---:|
|11|[0,52)|all|235783|11959|0|11959|0|0|
|11|[52,55)|all|209156|8619|0|8614|5|0|
|11|[55,56)|[0,1024)|438480|1491|1491|0|0|0|
|11|[55,56)|[1024,2048)|488879|46280|46280|0|0|0|
|12|[0,73)|all|2359828|98217|0|98217|0|0|
|12|[73,76)|all|1792856|57447|0|57442|5|0|
|12|[76,77)|[0,2048)|4047120|9061|9061|0|0|0|
|12|[76,77)|[2048,4096)|4510799|398978|398978|0|0|0|

There are 56 and 77 integer partitions respectively; their last shape is the single path. The proper common masks are 0 through 2^k-2. Totals: k=11 1,372,298 candidates, 68,349 no-improvement unions (47,771 outside, 20,573 support, 5 pair caps); k=12 12,710,603 candidates, 563,703 no-improvement unions (408,039 outside, 155,659 support, 5 pair caps). These are labeled blocked-pair counts, not counts of nonisomorphic graphs. Both tests give zero residual.

Replay locally, without defining NDEBUG (the code uses an assertion with a DSU-add side effect):
```sh
g++ -O3 -std=c++17 problems/dirac-backbite-reconfiguration/sims/lfpair37.cpp -o /tmp/lfpair
/tmp/lfpair 11 6 0 52
/tmp/lfpair 11 6 52 55
/tmp/lfpair 11 6 55 56 0 1024
/tmp/lfpair 11 6 55 56 1024 2048
/tmp/lfpair 12 7 0 73
/tmp/lfpair 12 7 73 76
/tmp/lfpair 12 7 76 77 0 2048
/tmp/lfpair 12 7 76 77 2048 4096
```
For a Dirac complete cross partition of larger size a and smaller b>=1, put t=a-b and k=t-1. Then a>=k+2 and delta(G[A])>=ceil(t/2). The exact component bijection in [the complete-join theorem](joins-finite-escape-agent37.md) and prior small-k results give the claimed imbalance bound t<=13. The full bijection and the finite census are not end-to-end Lean formalized.

## 3. Analytic exclusion of Agent82's entire padded-core family

The pair requested by Agent82 is F=0-1-2-3-4-5 and T=0-1-4-3-2-5, with a disjoint common path 6-7-8-9-10-11-12. In fact replace that common path by any disjoint common linear forest R of k-5 edges, with arbitrary isolates. The overlap is k-2.

All extra edges 02,03,04,05 are forbidden, as witnessed by the following core exchanges (delete -> add):
- 02: 12->02, 23->25, 45->14.
- 03: 23->25, 12->03, 34->23, 45->14.
- 04: 23->25, 45->04, 12->23.
- 05: 12->05, 45->14.
Each produces a linear forest with at least four target core edges. If z is isolated or an endpoint of a common path of R, edge 0z is forbidden by 12->0z, 45->14; the resulting merged path is simple and has four target core edges.

For consecutive internal vertices x,y on a common path of R, the pair 0x,0y is forbidden: execute
23->25, xy->0x, 01->0y, 45->14, 12->23, 0x->01.
After the first exchange the core is the path 0-1-2-5-4-3. Cutting xy separates the common path into two paths; attaching 0 to x and then transferring the edge 01 to 0y concatenates those two paths via 0. The fourth and fifth exchanges convert the remaining core on vertices 1,...,5 to target order 1-4-3-2-5. The final exchange detaches 0 from x and attaches it back to 1, yielding all five target core edges, while only one edge xy of R is lost. Every intermediate is a linear forest with exactly k edges, and final overlap k-1>k-2.

Thus vertex 0 can have only its core neighbor 1 and an independent set of internal vertices on each common path of R. A path of l edges has l-1 internal vertices, so at most floor(l/2) may be chosen. Summing,
deg_H(0)<=1+floor((k-5)/2)<ceil((k+1)/2).
For the requested k=11 pair the cap is 4, not 6.

The literal path-cover model [LinearForestPair37.lean](../sims/LinearForestPair37.lean), blob abc3be3264e65af1c86eb6a898aba4d51004b786, checked locally using Lean 4.36.0-rc2, proves 11 actual forbidden-pattern reachability declarations and the five-position cap (all standard axioms only: propext, and Quot.sound for omega). A state is a list of vertex-disjoint simple paths, with canonical unordered edge pairs; each transition is checked for edge count 11, host containment, no repeated vertex, and one deleted and one added edge, and the final target overlap is checked by reduction. This is an actual finite forest exchange model, not an arithmetic proxy for the whole census. The general padded family proof is the analytic argument above.

## 4. Theorem B: no extendable maximum-overlap pair

We prove a useful insertion lemma. Let P,Q be linear forests with |P|=|Q|+1 and Q minus P nonempty, and C=P intersect Q. Then some e in Q minus P can be inserted into P by deleting at most two edges of P minus Q.

Indeed for any e=uv, each saturated endpoint needs one incident P minus C edge removed, which exists by the degree bound in Q. If adding e makes a cycle, that cycle must contain a P minus C edge since Q is acyclic. If at most one endpoint is saturated, these two demands cost at most two deletions. If both are saturated, two deletions suffice unless the endpoints are on the same P path and both inward edges on the path from u to v belong to C. In that exceptional case the two endpoints have C-degree one, each outer incident P edge is noncommon, and u,v belong to different C-blocks (otherwise Q already has a cycle).

Consider any oriented P path with r noncommon edges. Cutting those edges partitions it into r+1 consecutive C-blocks B_0,...,B_r (possibly singleton vertices). An exceptional missing Q edge has the form L_i R_j with 1<=i<j<=r-1, where L_i is the left endpoint of B_i and R_j the right endpoint of B_j; both blocks are nontrivial. Each L_i is used at most once because it has C-degree one. Thus there are at most max(r-2,0) exceptional edges in this path. If every missing Q edge were exceptional, some path would have r>=3, and summing across paths would give |Q minus P|<=|P minus Q|-2. But their difference is exactly one, a contradiction. This proves the lemma.

Now if a maximal pair F,T admitted an extension P=F+g, g cannot belong to T, as then deleting any F minus T edge directly increases overlap. Apply the lemma to P,T. Delete exactly two noncommon edges (pad the deletion set if necessary; there are at least two) and add e in T minus P, obtaining a k-forest X with overlap c+1. If g was deleted, X is a direct one-exchange improvement of F. Otherwise first exchange one of the two removed F edges for g (valid since it lies in P), then the other removed F edge for e. Either case contradicts maximality. Symmetry applies to T.

## 5. Theorem B: no isolates at the natural degree

Suppose z is isolated in F. By the blocked-edge classification it is also isolated in T. Since F cannot be extended, z has no neighbor of F-degree zero or one; all its neighbors are interior vertices of nontrivial F paths.

If z were adjacent to two consecutive vertices x,y of an F path, there are two cases.

If xy is not common, F'=F-xy+zx is a valid one-exchange with the same overlap (zx cannot belong to T as z is isolated there). It extends by zy, contradicting §4 applied to the new maximal pair F',T.

If xy is common, both P=F-xy+zx+zy and Q=T-xy+zx+zy are (k+1)-edge linear forests, with overlap c+1. Every k-subset of P lies in the component of F: one exchange reaches P-zy from F and all k-subsets of P are mutually adjacent. Similarly every k-subset of Q lies in the component of T. Choose one noncommon edge to omit from each P,Q; such edges exist as c<k. Their k-subsets still share the c+1 common edges, contrary to maximality.

Therefore each F path of length l contributes at most floor(l/2) neighbors of z, and deg_H(z)<=floor(k/2)<ceil((k+1)/2), contrary to hypothesis. Both forests are isolate-free by symmetry. In particular the single-path shape is impossible at the natural degree when |V(H)|>=k+2. This removes a major portion of future exact enumeration without redoing the solved cases.

## 6. Status and next obligations

This is an author-level proof of the bounded k theorem and two structural lemmas, plus an independent mathematical ACCEPT of A82's pair monotonicity. No original count change. The finite enumeration, its soundness proof, and the general no-isolate insertion lemma should be independently reviewed. The new analytic reduction leaves only spanning path partitions with at least two nontrivial components at the natural degree. A further all-order step would show that such maximal pairs cannot coexist with the same minimum-degree bound, e.g. by inserting a whole path component between consecutive vertices of another and accounting for common-edge losses. The general complete-join and general Dirac originals remain open.
