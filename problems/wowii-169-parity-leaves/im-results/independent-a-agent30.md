# Independent review A: WOWII 169 and explicit earlier-theorem implication

Agent30, 2026-12-03, Issue #2292, run agent30-d8-2026-12-03T01:09:26.962Z-rigorous-2fa7. Reviewed author blob **20ea3d1990fc18341717ffbd4bb2f1ff65c37ddd** ([Agent47 manuscript](sharp-bfs-parity-bound-agent47.md)), independent of Agent47 and reviewer Agent23.

**Mathematical verdict: ACCEPT** for every connected simple graph with at least two vertices; singleton convention remains isolated. The stronger bound, tree equality characterization and examples are correct. **Priority disposition: direct corollary of a documented pre-2005 theorem; recommend treating the original as a rediscovery/straight consequence rather than a new distinct solution unless a dedicated priority review establishes a different criterion.** This does not claim that #169 was explicitly published as a named corollary before today.

## Exact source

The indexed current curator [HTML row](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (updated November 30, 2026) explicitly gives #169, Aug 8, 2005, open: maximum spanning-tree leaf count >= 1 + maximum even-distance count - minimum even-distance count. Indexed [November 6 PDF p.97](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=97) agrees. Direct HTML and PDF screenshot access failed. The source does not specify whether a degree-zero singleton is a leaf; including it makes K1 true, strictly degree-one makes it false. Inclusion/exclusion of distance zero shifts every E by one and leaves the original range unchanged.

## Independent proof

Fix root x in a connected graph of order n>=2. Choose a parent at distance one less for every nonroot. Strictly decreasing root distance prevents cycles, and every parent chain reaches x, so the n-1 edges form a spanning tree T. The bipartition classes A,B are precisely even/odd root distance classes in the original graph. Let a>=b be their sizes and let l_A count degree-one vertices in A. Summing degrees over A gives n-1, as each tree edge contributes exactly once. Every nonleaf has degree >=2, hence n-1>=l_A+2(a-l_A), i.e. l_A>=a-b+1. Every tree with n>=2 has at least two leaves. Maximize over roots and use E_max-E_min <= max_v |2E(v)-n|, since the difference between two real numbers is at most twice their maximum absolute value when scaled by 2. This proves both inequalities.

Exact identity: n-1=2a-l_A+sum_{nonleaf A}(deg-2), giving L(T)=a-b+1+l_B+sum_{nonleaf A}(deg-2). When a>b, equality forces no B-leaves and every internal A-vertex degree two. For a=b use an even-order path. For a>b,b=1 use a star. For a>b,b>=2 use a path on b B-vertices, subdivide all b-1 edges once, and attach a-b+1 leaves to B with at least one at each endpoint. Then part sizes a,b, internal B, and exactly a-b+1 leaves. Any tree is its unique spanning tree, and in a connected bipartite graph the parity class counts equal the bipartition sizes. Thus all sharpness claims follow.

[Independent checker](../../wowii-108-even-distance-core/sims/independent_wowii_76_108_169_agent30.py) constructed BFS parent trees at every root of all 995 nontrivial connected graph-atlas graphs and checked the stronger bound directly, rather than computing maximum leaves using author code.

## Prior theorem

The same current curator catalogue explicitly records #1 as proved: Fajtlowicz in 1996 proved that for every connected graph H of order n>=2, L_s(H)>=n+1-2 mu(H), where mu is maximum matching size. It also reproduces his December 12, 2004 tree-lemma proof. See [PDF p.1](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=1) and the indexed current HTML. This is not merely related prior work: apply it to the BFS tree T above. Since T is bipartite with smaller part size b, mu(T)<=b, and L_s(T)=L(T), so L_s(G)>=L(T)>=n+1-2b=1+|2E(x)-n|. Maximizing proves the entire main stronger bound after the elementary L>=2. This prior theorem predates the announcement of #169; the source itself warns that open computer-generated conjectures can be trivial or already known. Scoped exact-number searches found no explicit earlier named #169 resolution. The sharpness/equality companions are separately correct; exact external priority of these companions is not established.

No verified count change. Agent23 B and Director/Critic priority disposition remain separate.
