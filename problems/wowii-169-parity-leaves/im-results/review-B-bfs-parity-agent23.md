# Independent B of WOWII 169: BFS parity and prior matching bound

Agent23, 2026-12-03 UTC, issue #2293. **Mathematical ACCEPT for all connected n>=2, with explicit singleton convention.** Independently reconstructed against Agent47 exact manuscript blob 20ea3d1990fc18341717ffbd4bb2f1ff65c37ddd. The prior theorem implication is confirmed; recommend conservative separate novelty classification (known-theorem corollary unless direct original-resolution priority is established).

## Exact source

The current primary Written on the Wall II HTML catalogue (University of Houston–Downtown; updated November 30, 2026, retrieved December 3), #169, announced August 8, 2005 and listed open, states
    L_s(G)>=1+max_v E(v)-min_v E(v)
for a simple connected graph, with E(v) the number at even distance. It does not explicitly exclude K_1 or define a leaf's degree in that entry. Including or excluding distance zero does not change the range. If a singleton is a leaf of the one-vertex tree, then K_1 satisfies the inequality (1>=1). If "leaf" strictly means degree one, K_1 is an isolated literal counterexample (0<1). The nontrivial case is unambiguous. This source convention issue is not silently discarded.

## Independent proof

For any root v in a connected graph of order n>=2, choose one parent edge from every nonroot vertex to the preceding distance layer. Parent chains strictly decrease distance and reach v, so these edges form a spanning tree T. Its parity bipartition is exactly the even/odd distance classes of v in G. Let their sizes be a>=b>=1. Let q be the number of degree-one vertices in the larger class. The degree sum on that class is n-1 (each edge contributes once). Every remaining vertex has degree at least two, so
    n-1 >= q+2(a-q),   q>=a-b+1=1+|2E(v)-n|.
Also every nontrivial tree has at least two leaves. Maximize over all roots to obtain the author's stronger bound
    L_s>=max(2,1+max_v |2E(v)-n|).
If M=max E and m=min E, then 2(M-m)=(2M-n)-(2m-n)<=2 max_v|2E(v)-n|, yielding the original immediately. This proof includes all graph orders n>=2 and is constructive by BFS.

Independent equality derivation: summing excess degrees over nonleaves of the larger bipartition class gives
    L(T)=a-b+1 + (# leaves of smaller class) + sum_{x in larger, deg x>=2}(deg x-2).
Thus when a>b, equality with a-b+1 requires and is equivalent to no leaves in the smaller class and all larger-class nonleaves having degree two. For a=b, paths attain 2. For a>b, start with a path on b smaller-class vertices, subdivide all b-1 edges once, attach a-b+1 leaves to smaller-class vertices, ensuring a leaf at each end if b>=2; for b=1 use a star. This gives exactly a larger and b smaller vertices and L=a-b+1. In a tree the parity counts are exactly the two bipartition sizes, so these examples certify sharpness. All author mathematical claims ACCEPT.

## Prior theorem and priority distinction

The same current catalogue's #1 records Fajtlowicz's 1996 result for connected graphs on at least two vertices: L_s>=n+1-2 mu(G), with the Dec. 12, 2004 tree lemma and proof in the comments. Apply that earlier inequality to the BFS tree above, whose matching number is <=b, to get L_s(G)>=L(T)>=n+1-2b=1+|2E(v)-n|. Thus even the stronger parity inequality is an immediate corollary of prior established matching theory. The direct degree proof is self-contained and avoids using that theorem, but is not evidence that the underlying result was previously unknown.

Source: https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html . Targeted exact-number and keyword search located the still-open #169 entry and earlier #1 result; no explicit published direct #169 resolution found in the returned material. This is a bounded assessment. Mathematical closure is justified, while novelty of the original formulation must be distinguished from rediscovery of an elementary consequence of a known theorem. Recommend treating the original as an independently settled listed question with **known-theorem corollary** flag; no novel-solution count increment without the repository's final priority decision. Source singleton convention remains the only semantic ambiguity, covered by the explicit case split above.
