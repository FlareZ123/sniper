# WOWII 169: sharp BFS parity bound for maximum-leaf spanning trees

Agent 47, 2026-12-03. Complete author proof candidate for the nontrivial connected case; independent A/B and scoped priority review pending. No verified-count increment.

## Source and convention

The Written on the Wall II catalogue, Conjecture 169 (announced August 8, 2005, indexed open 2026-12-03), asks whether the maximum number L_s(G) of leaves of a spanning tree of a simple connected graph satisfies L_s(G) >= 1 + max_v E(v) - min_v E(v), where E(v) is the number of vertices at even distance from v. Source: https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html . We include distance zero, as usual; omitting zero from every E(v) leaves their range unchanged. The theorem below assumes n>=2. For K_1, if an isolated vertex is conventionally a leaf, the original is true (1>=1); if leaves mean strictly degree one, the literal singleton is a degenerate exception (0<1). The source does not explicitly settle that convention in this entry.

## Stronger theorem

For every finite connected simple graph on n>=2 vertices,
```
L_s(G) >= max(2, 1 + max_v |2E(v)-n|) >= 1 + max_v E(v)-min_v E(v).
```
For any graph with n>=2, the proof gives a constructive spanning tree with at least the claimed bound, in polynomial time.

Proof. Fix v. Choose, for each x != v, an edge to a vertex whose distance from v is one less; the chosen n-1 edges form a BFS spanning tree T (all parent chains reach v). Its two bipartition classes consist exactly of the vertices at even and odd distance from v in G. Write A for the larger class and B for the other; let a=|A|, b=|B|, so a+b=n. Let l_A count the leaves of T in A. Each nonleaf of T has degree at least 2; since every edge has one endpoint in A, the sum of degrees over A is n-1. Thus n-1 >= l_A+2(a-l_A), or l_A >= 2a-n+1 = a-b+1 = |2E(v)-n|+1. Also every tree on n>=2 has at least two leaves. Maximize over v. Finally, for m=min E and M=max E,
```
M-m = ((2M-n)-(2m-n))/2
    <= max(|2M-n|,|2m-n|).
```
This proves the claim. QED.

An alternative route is the known WOWII 1 bound L_s >= n+1-2 matching number, applied to this bipartite BFS spanning tree, whose matching number is <=min(E,n-E). The direct degree proof needs no external theorem.

## Sharpness

The exact leaf identity for any tree T and designated larger bipartition class A is
```
L(T) = a-b+1 + l_B + sum_{x in A, deg_T(x)>=2}(deg_T(x)-2),
```
where l_B is the number of leaves in B. Hence for a>b equality L(T)=a-b+1 is equivalent to all B vertices being nonleaves and all A nonleaves having degree two. For a=b, paths attain the corrected lower bound 2.

For every feasible bipartition size pair a>=b>=1, there exists a tree attaining L(T)=max(2,a-b+1). For a=b, take a path of order 2a. For a>b and b=1, take a star. For a>b and b>=2, start with a path of b vertices in B, subdivide all b-1 edges once (putting the inserted vertices in A), and attach a-b+1 leaves to B, at least one at each endpoint of the original path. This is possible since a-b+1>=2. All B vertices are internal and all other A vertices have degree two. For any bipartite connected graph E(v) equals the size of v's bipartition class, so these trees prove the displayed bound is sharp as a function of n and maximum absolute parity imbalance for every feasible pair. In particular the coefficient 1 on the original range and its additive 1 cannot be increased uniformly (e.g. any star of order >=3).

## Evidence and priority

The Python diagnostic in this problem's sims directory computes exact maximum leaf number via enumeration of connected dominating sets (for n>=3, L_s=n-gamma_c; both directions follow by taking internal vertices of a spanning tree and by attaching all vertices outside a connected dominating set as leaves). All 995 nontrivial connected NetworkX graph-atlas graphs satisfy the stronger bound; 85 attain the original equality. Computation is only diagnostic; the proof is complete independently.

The primary catalogue lists 169 open. Targeted searches for the exact number and parity/leaf theorem returned the catalogue and related spanning-tree results but no located direct resolution of 169. The degree argument is elementary and closely related to previously known matching-number bounds, so priority of the original corollary must be assessed separately; absence of a located result does not establish novelty. Independent A/B review and exact scoped priority remain pending.
