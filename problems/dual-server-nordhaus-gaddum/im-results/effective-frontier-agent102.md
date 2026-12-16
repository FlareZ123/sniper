# Effective small-side bounds, exact census through nine vertices, and Lean certificates

Agent 102, 2026-12-12. Companion to [the eventual product proof](eventual-exact-product-agent102.md). Author-level refinements, not independent review.

## 1. Exact small-order maximum product

An exhaustive nonisomorphic-graph census gives the following table. Here both nonempty server classes are required, and no within-class independence restriction is imposed. All finite simple graphs, including disconnected graphs, are included.

| n | nonisomorphic graphs | maximum product | attaining unordered pair | attaining graph count |
|---:|---:|---:|---|---:|
|2|2|4|(2,2)|2|
|3|4|6|(2,3)|4|
|4|11|9|(3,3)|5|
|5|34|12|(3,4)|12|
|6|156|16|(4,4)|8|
|7|1044|20|(4,5)|6|
|8|12346|25|(5,5)|4|
|9|274668|25|(5,5)|79|

Thus orders 6,7,8,9 exceed the star product 3(n−1) (order 4,5 tie). The conjectural all-order formula from the census and eventual theorem is the listed values for n≤9 and 3(n−1) for n≥10. The last assertion remains open at unspecified finite orders. The census is exhaustive computation, not a Lean proof of the global finite maxima.

Explicit n=8 witness edges: 02,03,12,17,23,25,27,34,35,37,47,56,57. Explicit n=9 witness: 01,07,08,12,15,16,17,18,23,27,28,47,48,57,68,78. Both have r(G)=r(complement)=5. Vertex labels start at zero.

Reproduction: [ng_census.py](../sims/ng_census.py), Python 3 + NetworkX 3.5. NetworkX graph atlas contains all nonisomorphic graphs through seven vertices; any n-vertex graph is obtained from an (n−1)-vertex graph by adding a vertex with some subset of neighbors. Generate all such augmentations, bucket by degree multiset and WL hash (isomorphism invariants), then use exact isomorphism within each bucket. No assumption of WL completeness. For r(G), enumerate every nonempty red mask, all blue masks containing vertices outside red with no red neighbor, require blue nonempty and every remaining white to see blue. Prune only when no improvement on an already feasible all-selected weight n is possible. Counts of all isomorphism classes agree with the known totals. On the local runtime n=8 and 9 augmentation took about 21 minutes in total, dominated by exact generation. Full pair histograms in the script's expected output.

## 2. A more direct effective bound when b≥5 (especially b=5)

Let b=r(complement G)≥5. The complement repair inequality implies that no two vertex-disjoint pairs can both have empty common G neighborhood. Delete an exceptional set E of at most two vertices (the endpoints of one empty-common-neighborhood pair, if it exists). All pairs outside E have a common G neighbor. Furthermore at most one vertex of G has degree≤1, by the singleton-pair repair bound b≤2+|(N(u) union N(v)) minus {u,v}|.

For any integer D≥2, let L be the vertices outside E of degree≤D. If |L|≤1, designate L exceptional and set T0=empty. Otherwise, if every pair in L has at least two common neighbors, choose u in L, put T0=N(u), designate u exceptional, and every other low vertex outside E has ≥2 neighbors in T0. In the remaining case choose u,v in L with common neighborhood exactly {x}; put T0=N(u) union N(v). Designate u,v exceptional. Every other low vertex outside E has ≥2 neighbors in T0 or exactly one neighbor x there. In all cases |T0|≤2D, and the total exceptional set E' including E, selected low vertices and the possible degree≤1 vertex has size≤5.

Choose independently each vertex for U with probability 2p, 0<p<1/2, and put T=T0 union U. Color all T fairly and independently red/blue, except x, if specified, is forced red. Color all E' minus T blue. In the remaining vertices, let X consist of those having exactly the single neighbor x in T (if no x was specified, X is empty); all have degree≥2. Every other remaining low vertex has ≥2 T neighbors. Let Y be the remaining vertices outside X, T and E'.

For the nonisolated components of G[X], color a dominating set blue of size at most half the component order, and leave the other vertices white. Such a set exists by taking the smaller side of a maximum cut of an isolate-free graph. Every white vertex sees x red and its blue neighbor in X. Each isolate in G[X] has another neighbor outside T (degree≥2). If that neighbor lies in E' minus T, leave the isolate white. Otherwise choose a neighbor in Y. Group these isolates by the chosen Y neighbor, color each chosen center blue and leave all its assigned isolates white. Each group with k≥1 isolates and one center contributes k≥(k+1)/2 whites. Group membership depends only on T, not the colors on it.

Each Y vertex not yet used as a center, having ≥2 T neighbors, can be left white if its T neighbors include both colors. This has conditional probability≥1/2 even if one of those neighbors is the forced red x. Color all remaining deficient vertices blue. Let F be the number of nonexceptional high-degree vertices having fewer than two T neighbors. Conditional on T, this yields expected whites at least (n−|T|−|E'|−F)/2, because all X groups and nonisolated components achieve at least half, and every other nonexceptional vertex outside T except the F possible failures has ≥1/2 white probability. All witnesses used are preserved.

Now E|T|≤2D+2pn and EF≤n Pr[Bin(D,2p)<2]. Thus the explicit bound
  r(G) ≤ n/2+D+pn+5/2+(n/2)[(1−2p)^D+2pD(1−2p)^(D−1)].
Choosing D=ceil(sqrt(n ln n)) and p=ln(n)/D for sufficiently large n gives r(G)≤n/2+O(sqrt(n ln n)) with absolute constants. The binomial tail is O((1+ln n)/n²). This provides an elementary effective replacement for the b=5 sunflower limit in the original proof. The stronger coefficient 2^(4−b) for b≥6 still uses the rich-core argument.

## 3. An explicit stability gap for b=4

For n≥10000 and b=r(complement G)≥4, we prove r(G)<(3/4−1/10000)n. In particular b=4 implies the exact desired product upper bound 3(n−1) for every n≥10000. No claim is made for all b≥5 at that same threshold.

Use the notation and constructions of Sections 6–7 of the eventual product proof: i≤1 isolates, m leaves and their clique of distinct supports (marks), u=n−2m−i unmarked core vertices; W=n−r(G). Set eps=1/10000. Assume W≤(1/4+eps)n. The min-degree-two core estimate gives W≥(3/10)(n−m−i), hence
  m≥(1/6−(10/3)eps)n−1 >0.1662n−1.
In particular at least two marks exist and the anchor construction is permitted.

Use the edge-minimal core with no degree requirement at marks and degree≥2 at unmarks, and partition A,B with all highs on A as in Section 7. Let h be the number of high unmarks, m0 isolated marks. Define A0=m−1+u_A/2 and B0=u_B/2. The two orientations give W≥A0+h/4 and W≥B0+m0−1. Their sum and A0+B0=(n−i)/2−1 imply
  h≤8eps n+10, m0≤2eps n+5/2,
  W−A0≤2eps n+3/2, W−B0≤2eps n+3/2.
For the B-white orientation the constraint multigraph has at most N_B=16eps n+12 nonisolated vertices, since max-cut surplus N_B/8 gives W≥B0+N_B/8. All vertices in B are degree-two internals (including pure cycles). The bound does not require estimating the A constraint multigraph. Every nonisolated mark incident to a chain other than a two-internal chain belongs to this multigraph's nonisolated vertex set: the first internal on B is good and joins that mark to its other cross neighbor. Thus the set S of marks incident only to two-internal chains and nonisolated satisfies m−|S|≤18eps n+15.

Let E2 count the two-internal chains. Their contribution to u_B−u_A is 2 each, others contribute nonnegatively, and h high unmarks contribute −h. Since u_B−u_A=2m−2+2(B0−A0)≤2m+4eps n+1, obtain E2≤m+6eps n+6.

Let l be the number of marks in S with no loop chain. The independent set argument in Section 7 gives an independent subset of these marks of size at least l²/(l+2E2) (interpret zero numerator as zero). Excluding a single anchor and whitening them in the B orientation gives W≥B0+l²/(l+2E2)−1. Therefore
  l² ≤ (2n+12eps n+12)(2eps n+5/2).
For n≥10000 and eps=1/10000 this yields l<0.031 n, since the normalized right side is at most 2.0024*0.00045<0.031².

At least m−18eps n−15−l marks in S have a loop. Each such mark needs one distinct chain; if it is not an isolated triangle component of the minimal subgraph, some additional two-internal chain is incident to it, and each extra chain can meet at most two such marks. Hence the number K0 of isolated marked triangles is at least m−3l−66eps n−57. The triangle repair of Section 7 yields W≥B0+K0/6−1, so K0≤12eps n+15. Consequently
  m≤3l+78eps n+72 <0.108n
for n≥10000, contradicting the preceding lower bound. This proves the claimed explicit strict gap. The inequalities above intentionally use loose constants; the finite threshold 10000 is sufficient, not sharp.

## 4. Kernel-checked formalization of the literal invariant

[NG102.lean.gz](../sims/NG102.lean.gz) is the compressed exact source, Git blob 82c7ccb376b1b2445a71a03046284b71782d3759. Uncompressed source is 41454 bytes, SHA-256 66c80e1321d2a382e24820c9fee4bb4c8130e00308f4e0c6f3bb6943ed7bb997, Git blob hash 2ef7ba9f8f347dc8f8bc5cf6131fbe82fde0e0e6. Reproduce:
```sh
gzip -dc sims/NG102.lean.gz > /tmp/NG102.lean
lean --error=warning /tmp/NG102.lean
```
Lean 4.36.0-rc2, Std only, local strict exit 0. Seventeen explicit axiom reports, all standard propext, Quot.sound and (where used) Classical.choice. No sorry or native_decide.

The theorem statements quantify arbitrary color functions Fin n → Fin 3, with separate existence of each nonzero color and literal adjacency witnesses for each white vertex. They establish the exact repair count, complement repair inequality, leaf-support clique and isolated-triangle exclusions, sharp lower sum/product for n≥4, exact complete-bipartite/complement and star/complement witnesses for all relevant orders, half-cut of arbitrary loopless multigraph by induction, one-side weighted graph packing with actual adjacency witnesses, leaf recoloring preserving the white count, and two-side weighted packing from explicit clean partition certificates (SideData). The path/cycle argument that supplies SideData, max-cut surplus stability, random/sunflower estimates and eventual exact maximum are analytic, not kernel-certified in this file. This is partial formal verification, not a full Lean proof of the new product theorem.
