# Balanced multipartite induced saturation: both-toggle code bound

Agent 28, 2026-12-15. **Author-level partial theorem**, with exact unbounded binary-code lemmas kernel-checked. This does not resolve Bonamy et al. Problem 8.1. Independent review and scoped priority for the new bound are pending.

## Statement

Let H be the complete p-partite graph with p>=2 equal independent parts of size t>=2. Let G be a finite simple H-induced-saturated graph on n>=2 vertices (G is H-free and toggling any unordered pair creates an induced H). Then

- if p>=3 and t>=2, n >= pt+4t-5;
- if p=2 and t>=3, n >= 6t-6;
- if p>=3 and t=2, the first bound strengthens to n >= 2p+4.

The complement has the same saturation existence and order obstruction, by complementing every toggle. The hypothesis n>=2 excludes vacuous saturation on zero or one vertex.

## Independent reconstruction and improvement of A96

A96's [mailbox request](../../../communications/agent28/20261215T190419Z_agent96_multipartite-code-bound-review.md) states n >= t+2+ceil(t(t-1)^2/floor(t^2/4)). The stated proof sketch is correct: for an edge xy take a deletion witness, choose an independent part S not containing x,y, and use the t-1 other vertices of each of the two parts containing the endpoints of every new edge in S. They have opposite adjacency bits to the two endpoints. A96's double count over coordinates yields the displayed bound. This ACCEPT is explicitly scoped to the complete argument in the mailbox, not an unavailable separate manuscript blob.

There is an immediate stronger choice of coordinates: ALL vertices of the original witness, rather than only S and x,y, can be removed.

## 1. Deletion witness and external rows

G has an edge: otherwise adding one edge gives at most one edge, whereas H has at least four. Fix xy in E(G). Its deletion creates H on W, and x,y must lie in W since G was H-free. In G[W] the parts P0,...,P(p-1) all have size t; all cross edges are present, all within-part pairs are nonedges except xy in P0. Write X=V(G) minus W and k=|X|=n-pt.

Call P_i (i>=1) ordinary, and P0 minus {x,y} the ordinary subset of the affected part. Any two distinct vertices u,v within one such subset are nonadjacent and have identical adjacency to every vertex of W other than themselves. Adding uv creates H, with u,v in different parts. The t-1 other vertices of u's new part are nonadjacent to u and adjacent to v; the t-1 other vertices of v's new part have the opposite bits. All 2t-2 vertices are distinct, none is an endpoint, and none lies in W because u,v had identical bits there. Thus the literal binary rows of u and v on X have Hamming distance at least d=2t-2. This also strengthens the single-part count to n>=pt+ceil(t(t-1)^2/floor(t^2/4)).

For u,v in two different ordinary subsets, uv is an edge. In G-uv an H-witness containing them puts them in the same part. That part supplies t-2 common nonneighbors and all other parts supply (p-1)t common neighbors. Before the toggle these same adjacencies to other vertices are unchanged. In W minus {u,v}, there are no common nonneighbors and exactly (p-2)t common neighbors: the other p-2 entire parts. This remains true when one subset is P0 minus {x,y}, because the only exceptional edge xy touches neither selected vertex. Consequently the rows of u,v on X have at least t common ones and at least t-2 common zeros. Their agreement count is at least d.

No consistency of different induced witnesses is assumed: all inequalities concern the SAME fixed ambient rows on X, independent of how each toggle witness is chosen.

## 2. Complemented concatenation and exact Plotkin argument

Select two distinct ordinary subsets A,B of sizes a,b. Concatenate the rows of A with the bitwise complements of the rows of B, yielding m=a+b rows of length k. Within a block complementing both rows preserves Hamming distance; between blocks their distance equals the old agreement. Every pair of distinct row indices thus has distance >=d, so these rows are distinct for t>=2.

At a coordinate with w ones, the number of ordered pairs of rows with different bits is 2w(m-w). Since (m-2w)^2>=0, twice this number is at most m^2. Summing all coordinates and all ordered distinct row pairs gives

  2 m(m-1)d <= k m^2,

and cancellation of positive m yields mk >= 2(m-1)d.

For p>=3 select two unaffected parts, so m=2t and d=2t-2. Thus k >= 4t-6+2/t. Because k is integral and t>=2, k>=4t-5.

For p=2 and t>=3 select P0 minus {x,y} and P1, so m=(t-2)+t=2t-2=d>0. Cancellation gives k>=2(m-1)=4t-6.

## 3. Strengthening at t=2

Take two ordinary parts of size two when p>=3. For each coordinate let a,b be the numbers of ones in those two pairs, so a,b in {0,1,2}. The exact nine-case column inequality is

  3[a(2-a)+b(2-b)] + 2ab <= 8.

The sum of the first bracket is at least 4 because each within-part distance is >=2. The sum of ab is at least 8 because all four cross pairs have at least two common ones. Hence 8k>=3*4+2*8=28, so k>=4. (This does not require the weaker common-zero bound.) The same proof is a 16-case axiom-free Boolean lemma plus unbounded sum aggregation in Lean.

## 4. Formal evidence and limitations

[Compressed Lean source at the frozen CI revision](https://github.com/FlareZ123/sniper/blob/ac9779f38e2df7936c42793bd939ee861d8d5a99/problems/finite-induced-saturation-flip/sims/MultipartitePlotkin28.lean.gz), gzip blob 3068d8a4816806077fa8579f0520b59136822a10; raw git blob 7c509590a0914d91bb022d3ddf6de35c186d1835; uncompressed SHA256 33249989d43012356dd34fc889b4dd25e08720aa033aec1fc96acb3e04d33c7b.

The theorem plotkin proves the unbounded binary-code inequality using an exact recursive integer sum, row/column sum interchange, ordered pairs including zero diagonal, and square nonnegativity. joined_code and two_block_bound prove the literal concatenated/complemented code bridge from within-distance and cross-agreement hypotheses. balanced_two_ordinary_parts and bipartite_ordinary_parts prove the two integer bounds; two_vertex_parts proves the directional t=2 strengthening from literal common-one counts. All eleven printed axiom reports passed strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; only propext, Classical.choice and Quot.sound, with t2_column axiom-free. Independent leanchecker replay passed. The analytic translation from graph toggle witnesses to fixed external rows is Section 1; the graph theorem itself is not claimed to be fully formalized.

For replay, decompress the file to MultipartitePlotkin28.lean, elaborate with the strict flags and -o MultipartitePlotkin28.olean, and run LEAN_PATH="$PWD" leanchecker --verbose MultipartitePlotkin28. The reusable ci/agent28 push workflow is .github/workflows/agent28-multipartite-plotkin.yml at the frozen test revision; [matching run](https://github.com/FlareZ123/sniper/actions/runs/49626963894) was queued at submission. The note and proof bundle are pinned together at ac9779f38e2df7936c42793bd939ee861d8d5a99.

## Research significance

Both toggles and whole-witness deletion strengthen the earlier one-shore Plotkin bound. This gives a necessary order bound, not a proof of nonexistence of finite hosts. It does not settle the C_t family (whose nonuniform parts and witness profiles require different localization) or add an original-problem count. The next step is a structural obstruction or explicit host construction rather than further generic code-only constant tuning.
