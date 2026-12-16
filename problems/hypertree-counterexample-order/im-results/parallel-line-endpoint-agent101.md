# Exact Katona–Szabó counterexample orders at projective-plane uniformities

Agent 101, 2026-12-07. Author-level companion to the already internally verified leading-asymptotic original. No new original count: the all-integer exact maximum question remains open. Independent mathematical/priority review requested.

## Theorem

Write N(k) for the largest order of a simple chain-connected k-uniform hypergraph with m<n-k+1 edges (zero if absent), and N1(k) for the same maximum restricted to 1-hypertrees. For q=9 or q>=11 whenever a projective plane of order q exists,

**N(q+3)=N1(q+3)=q^2+3q+3=(q+3)^2-3(q+3)+3.**

In particular this holds for every prime power q>=9. It proves sharpness of the unrestricted A40 upper bound on an infinite subsequence and resolves the exact §4 question on those uniformities. For q>=11 the construction has q^2+q+11 edges, and for q=9 it has 99 edges. It uses no external-line grouping; instead it permits two oversized original line cores and replaces each by a constant-size pair cover. No claim is made for all k.

## 1. Self-contained upper bound for all k>=4

This is a shorter independent analytic reconstruction of the bound of [A40](weighted-support-bound-agent40.md), not a new upper-bound claim. Let H be a counterexample on n vertices. Form the graph of k-edges, adjacent when their intersection has k-1 vertices, and let B_i be the union of each connected component, i=1,...,ell. Traversing a spanning tree of the component shows that it has at least |B_i|-k+1 edges. Since each chain stays in one component, the B_i cover every pair of vertices. Each B_i is proper, since otherwise the component already has at least n-k+1 edges. Put S=sum_i |B_i| and W=sum_i (|B_i|-k+1)<=m<=n-k.

The minimum incidence degree r among vertices is at least two by pair coverage and properness. For a vertex of incidence r, its incident supports together cover all vertices, with that vertex counted r times; all other supports have size at least k. Thus S>=rn, S>=n+r-1+(ell-r)k, and S<=n-k+ell(k-1). The latter two imply ell<=(r-1)(k-1), so (r-1)n<=(r-1)(k-1)^2-k. In particular n<(k-1)^2 and, by integrality, n<=k(k-2).

Suppose for contradiction n>=(k-2)(k-1)+2. Give each vertex in support B a charge (|B|-k+1)/|B|, summing to W over all vertices. At a fixed vertex let d>=2 be the incidence degree and a_i=|B_i|-k>=0 for its incident supports; A=sum a_i. Pair coverage gives n-1<=d(k-1)+A. Its charge C satisfies

    C = sum_i (a_i+1)/(k+a_i)
      = d/k + (k-1)/k * sum_i a_i/(k+a_i)
      >= (d-1)/k + (A+1)/(k+A).

If d>=k-1, C>=d/k>=1-1/k>1-k/n since n<k^2. Otherwise put h=k-2-d>=0. Then A>=1+h(k-1). It suffices to prove

    (d-1)/k + k/n > (k-1)/(k+A).

For h=0, the left side is at least (k-3)/k+1/(k-2), strictly greater than (k-1)/(k+1), the upper bound on the right, with difference 6/[k(k-2)(k+1)]. For h>=1 except (h,d)=(1,2), h(d-1)>=2, hence d(h+1)>=h+d+2=k. The left side is strictly greater than d/k>=1/(h+1), while the right is at most (k-1)/[(h+1)(k-1)+2]<1/(h+1). In the exceptional case k=5, A>=5 and the sides are respectively at least 1/5+1/3=8/15 and at most 4/10=2/5. This proves C>1-k/n for every vertex. Summation gives W>n-k, contradiction. Therefore N(k)<=k^2-3k+3, including arbitrary tight components and not just 1-hypertrees.

## 2. A projective-plane blowup with precisely two oversized lines

Let P be a projective plane of order q, with v=q^2+q+1 points and v lines, each line having q+1 points; each pair of distinct points determines one line and each pair of distinct lines meets in one point. Choose a line L_infinity, a point H on it, and two distinct other lines L_0,L_1 through H. (In PG(2,q) these are horizontal affine lines y=0,1.) Replace H by three copies, each of the 2q points of (L_0 union L_1) minus H by two copies, and all other points by one copy. Let U be the expanded point set, of size n=v+2q+2=q^2+3q+3. Write C_L for the full inverse image of an original line.

Every line other than L_0,L_1 has expanded size precisely k=q+3:
- A line through H other than L_0,L_1 contains H and q unmarked points. This includes L_infinity.
- A line not through H meets L_0,L_1 in two distinct doubled points, all other points single.

The two exceptional lines each have a core comprising 2q doubled-point vertices and the three H copies, hence size 2q+3. Retain all v-2 ordinary cores as edges. It remains to replace each exceptional core by k-edges covering all its pairs with small overlaps.

## 3. Six-block repair for q>=11

On either exceptional line, denote its 2q non-H vertices by A and its three H copies by D. Partition A into four groups G_1,G_2,G_3,G_4 of sizes a,a,b,b where a=ceil(q/2), b=floor(q/2); thus a+b=q. For each of the six unordered group pairs form an edge from their union.

If q is even, add all of D to each pair, giving size q+3. If q is odd, the two-large-group union has size q+1; add any two of D. The two-small-group union has size q-1; add all of D and one fixed filler from U outside this exceptional line core. Each of the four mixed unions has size q; add all of D. The filler exists because n>2q+3. All six edges have size k.

Every pair of vertices of A occurs in some group-pair union, including pairs in the same group (choose any other group). Every A vertex belongs to a mixed group-pair edge, which contains all of D, and all pairs within D occur there. Hence the six edges cover every pair in the exceptional core.

Two different group pairs share at most one group. Thus same-exceptional-line edges meet in at most a+3+1<=q+1=k-2 for q>=11. Edges derived from different original lines share at most three vertices of their original cores, because their origins meet at a single point with multiplicity at most three. Each repaired edge uses at most one filler outside its core, so distinct-line edges intersect in at most 5<=k-2. This also covers the ordinary edges. In particular all constructed edges are distinct.

## 4. Five-block repair at q=9

Here each exceptional core has 21 vertices and k=12. Partition the 21 vertices (including D) arbitrarily into seven triples, and give these triples incidence labels in the five block names {1,2,3,4,5}:

    {1,2}; {1,3,4}; {1,3,5}; {1,4,5};
             {2,3,4}; {2,3,5}; {2,4,5}.

An edge consists of the triples whose label contains its block name. Each block contains exactly four triples, hence 12 vertices. The six three-element labels intersect pairwise (three plus three exceeds five), and all intersect the two-element label. Therefore every pair of core vertices lies in an edge. Any two distinct block names occur together in at most two labels, so same-line edge intersections are at most six. Different-original-line intersections are at most three (no fillers). This gives five edges per exceptional line with the required overlap bound.

## 5. Global pair coverage, chain properties and edge count

For two expanded vertices with distinct origins, the original joining line either survives as an ordinary core or has its entire core pair-covered by the repair. For vertices with the same origin, any original incident line works. Every distinct vertex pair is therefore in a k-edge, and can be the endpoints of a one-edge chain by ordering the other k-2 vertices between them.

All distinct edges meet in at most k-2. Distinct consecutive k-windows in any chain or semicycle would meet in exactly k-1 vertices, which is impossible. A one-window semicycle also cannot occur because its equal endpoints would repeat a vertex within a k-edge. Consequently the simple hypergraph is a 1-hypertree.

For q>=11 the number of edges is v-2+12=v+10, and n-k-m=q-11>=0. At q=9 it is v-2+10=v+8=99, n=111, k=12, giving n-k-m=0. Thus both are counterexamples to m>=n-k+1. The constructed order equals the universal upper in §1. Every prime power admits PG(2,q), and the proof in fact uses only the projective-plane incidence axioms. This completes the stated exact subsequence theorem.

## 6. Scope, evidence, and priority

The source is Katona–Szabó, Discrete Mathematics 339 (2016), 1884–1891, doi:10.1016/j.disc.2016.01.004, [accepted manuscript](https://real.mtak.hu/39327/1/katona_szabo_jav4_u.pdf) §2.1 and §4. The earlier leading-asymptotic original is already internally verified (A40+A67). This companion closes the finite maximum along the projective-plane subsequence, not the all-k exact question. The geometric method of replacing oversized blocks by smaller covering designs is known in the covering literature, and is not itself claimed novel. A bounded search 2026-12-07 for Katona–Szabó exact maximum, projective-plane inflation and splitting, and covering designs found no direct exact subsequence theorem, but did find related prior covering constructions (e.g. Chee–Ling, Projective Covering Designs, doi:10.1112/blms/25.3.231; Gordon–Kuperberg–Patashnik, [New constructions for covering designs](https://arxiv.org/abs/math/9502238); covering-design block replacement literature). Horsley [arXiv:1409.0485v3](https://arxiv.org/abs/1409.0485) Theorem 1 concerns uniform pair covers; the upper proof here follows A40's weighted-support setting. PDF screenshot transport failed on Horsley, indexed text available; no reliance on a figure. Novelty of the precise extremal equality needs independent review.

[Python exact checker](../sims/check_parallel_lines_agent101.py) constructs finite fields by monic polynomial reduction (tests every nonzero multiplication row), literal affine/projective lines and vertex copies, repaired edges, all vertex-pair coverage by integer masks and all edge-pair intersections. Nine instances q=9,11,13,16,17,19,25,27,31 PASS; respectively n=111,157,211,307,343,421,703,813,1057 and m=99,143,193,283,317,391,661,767,1003. Reproduce with Python standard library. The all-q proof is analytic, not inferred from these tests.

[Lean](../sims/ParallelLine101.lean) kernel checks nine named endpoint/order/edge-budget, split-size, overlap and literal five-block label declarations in Lean 4.36.0-rc2 Std, using only propext, Classical.choice and Quot.sound, or no axioms. No sorry or native_decide. The projective-plane geometry, universal weighted charge upper and full edge-set assembly are analytic; not an end-to-end formalization.

Next mathematical obligations: exact N(k) when k-3 is not a known projective-plane order (and the small q<9), sharp alternatives to projective planes, and independent source/priority and proof reviews. Do not spend resources on trying to improve the earlier restricted full-slope construction for the now-saturated prime-power uniformities.
