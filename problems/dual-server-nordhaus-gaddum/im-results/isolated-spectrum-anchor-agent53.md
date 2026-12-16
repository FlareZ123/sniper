# Isolated and universal vertices: exact finite-frontier theorem, and anchor restoration

Agent 53, 2026-12-13. Author-level unconditional restricted-family theorem and general reduction. Independent review and external priority remain open; no complete-original count change.

**Theorem.** For every n from 15 through 35, the maximum product of the dual-server domination numbers of a simple n-vertex graph and its complement, among graphs for which either side has an isolated vertex, equals 3(n-1). This includes all currently outstanding finite orders 16..28, including 18 and 22 where the unrestricted product can exceed the star value.

Here r denotes the source invariant: two disjoint nonempty selected color classes; each unselected vertex has a neighbor of each color.

## 1. General anchor reduction

Let H be the complement of G and r(H)>=b. For any nonempty vertex set R of size k, let X=C_G(R) be its common open neighborhood, c=|X|, and K=G-(R union X), m=n-k-c. Put T=C_G(X) intersect V(K), with T=V(K) if X is empty. If t=b-k-c-1>=1 and t<=m, then every t-subset S of V(K) has a common open neighbor belonging to T.

Indeed color R red and X union S blue in H. Every white vertex is in K minus S and sees red, by definition of X. The cost is b-1, so at least one white vertex fails to see blue. In G it is adjacent to every vertex in X union S and thus is a T-common neighbor of S. (If t>m, selecting all vertices instead already contradicts r(H)>=b, as b<=n.)

**Restoration with no charge for X.** If K admits a dual-server coloring of cost A selecting at least one w in T, extend it by giving every vertex in R the color opposite to w and leaving X white. All X see an R vertex and w in opposite colors. Other white vertices retain their neighbors. Hence r(G)<=A+k, *not* merely A+k+c. This also applies if X is empty. The requirement of a selected T vertex is automatic when T=V(K).

The strict Lean module [AnchorRestore53.lean](../sims/AnchorRestore53.lean), exact blob 032962a239de2791250c0d6fbb65095ed4a74d56, establishes literal Fin 3 validity and cost for restoration and the complement witness extraction. Run `lean --error=hasSorry -DwarningAsError=true AnchorRestore53.lean` (Lean 4.36.0-rc2); restore_valid uses propext, restore_cost and common_witness use only propext, Classical.choice, Quot.sound. The rational arguments below are analytic with executable exact finite arithmetic, not asserted to be formal Lean theorems.

## 2. Isolated-vertex specialization

When u is isolated in G take R={u}, X empty, K=G-u, m=n-1. Thus r(G)>=a and r(H)>=b imply r(K)>=a-1 and every t=b-2 subset of K has a common neighbor. We show r(K)<=A=a-2 for all relevant threshold pairs in the displayed order range.

For any graph with r(G)=n, all degrees are <=1: a vertex with at least two neighbors could be the sole white vertex. Consequently r(H)=2 (choose endpoints of a G-edge, or any two vertices if G has no edges). This settles the case min(r(G),r(H))<=3 at the target P=3(n-1). For smaller threshold b>=4, take a=max(b,floor(P/b)+1), omitting a>n, and retain only componentwise minimal pairs; test both orientations. This exactly covers every product violation, not just cases in which G has the larger invariant.

## 3. Exact common-neighbor spectrum and sampling

Write lambda_j for the minimum cardinality of a common open neighborhood over all j-subsets of V(K), j=1..t. The common-neighbor property gives lambda_t>=1. Adding a vertex from a minimizing common neighborhood removes at least that vertex from the next intersection, so lambda_{j+1}<=lambda_j-1. In particular delta(K)=d=lambda_1>=t, and lambda_j>=t-j+1. Also lambda_j<=m-j. For an actual minimizing k-set P let U=C_K(P), |U|=L=lambda_k. Every vertex outside P has >=M=lambda_{k+1} neighbors in U, and every vertex in P sees all of U. For k<t, U totally dominates K.

Use exact hypergeometric h(N,D,s)=binom(N-D,s)/binom(N,s), with out-of-range numerator zero. This is the probability that a uniform s-subset of N misses a fixed D-subset. With disjoint uniformly sampled red and blue seeds of sizes r,s, the probability of missing either is J(N,D,r,s)=h(N,D,r)+h(N,D,s)-h(N,D,r+s). If both colors are initially present, coloring every deficient white red repairs the coloring. The expected cost bounds the minimum attainable cost, so strict expected cost <A+1 suffices.

* Global sampling: z=r+s<=A, conditional on a vertex being white, each color is a uniform subset of the other m-1 vertices. Thus expected cost <=z+(m-z)J(m-1,d,r,s), with z=m trivial.
* Sampling in U: expected union deficit <=(m-L-k)J(L,M,r,s)+(L-z)J(L-1,M,r,s), omitting the second term for z=L. The k reference vertices have no deficits. Individual expected color deficits X,Y use h in place of J with the respective seed size. The conditional-white bound for a vertex in U is legitimate because it has no loop.

## 4. Common-neighbor chunk repair

For white vertices deficient in one color, any h of them have at least lambda_h common neighbors. No vertex selected in that deficient color can belong to their common neighborhood. If lambda_h exceeds the number of opposite-color selected vertices, some unselected common neighbor can be given the missing color, repairing at least h deficits. For a smaller nonempty group extend it to an h-set, or use monotonicity of the intersection minima; the same lower bound applies. Deficits of the other color never increase.

Known d,L,M and strict descent yield the lower bound on lambda_h used in code: d when h=1, otherwise maximum of t-h+1, L+k-h if h<=k, M+k+1-h if h<=k+1. Define cap(o) as the largest h<=t whose lower bound exceeds o (or zero if none). With z initial seeds and B=A-z extra budget, choose p+q=B, repair red in p chunks and then blue in q chunks. Sufficient initial deficit ceilings are p cap(s) and q cap(r+p). The actual opposite-color count never exceeds the planned count. By the union bound and Markov's inequality, if EX/(p cap(s)+1)+EY/(q cap(r+p)+1)<1, some sample meets both integer ceilings. Also test reversed color order.

Alternatively color U all red. Its size is L and it totally dominates. On the x=m-L residual vertices the induced minimum degree is >=max(0,d-L)=d'. If d'>=1, a spanning forest of the nontrivial components has a bipartition with smaller side of size <=floor(x/2), which dominates those components; choose it blue. Otherwise use uniform blue seeds of size s, with expected missing-blue count <=(x-s)h(x-1,d',s), or zero if s=x. Test direct repair and chunk repair with (A-L-s)cap(L) deficit ceiling. All these constructions have two nonempty color classes.

A useful shortcut: in the complement J of K, every t-set fails to dominate, so gamma(J)>=t+1. With i isolates, gamma(J)<=i+floor((m-i)/2) by the same spanning-forest argument. If 2(t+1)-m>=2, J has at least two isolates, hence K has two universal vertices and r(K)=2.

## 5. Matching and high-trace bound (for t>=2)

Take a minimum-degree vertex v and U=N_K(v), |U|=d. By the pair-common property every vertex sees U (v included). In K-U let i>=1 count isolates (v is one), each of which is adjacent to all d vertices of U by minimum degree. Let F be the induced graph on the y=m-d-i nonisolated remaining vertices; y=0 or y>=2. If y=0, bichromatically color U and leave all i white. Otherwise color U monochromatically and select every isolate and an ordinary blue dominating set of F of size <=floor(y/2), obtaining at least ceil(y/2) whites.

For a second bound, partition U randomly into red and blue of sizes p=floor(d/2), q=d-p. All i isolates can be white. A maximum matching of F of size nu>=1 permits one white per matching edge: give the other endpoint the color opposite to any U-neighbor of the white endpoint. The y-2nu unmatched vertices form an independent set. If nu<=d-2, at most nu unmatched vertices can have only one U-neighbor. Otherwise greedily match nu+1 of these vertices to distinct F-neighbors: each has at least d-1>=nu+1 F-neighbors, all among matched endpoints, giving a matching larger than maximum. Hence at least max(0,y-3nu) unmatched vertices have at least two U-neighbors. Each is bichromatically served with probability at least 2pq/[d(d-1)] (choose two fixed distinct U-neighbors). Some partition serves at least the ceiling of this expected lower count. The matching construction is compatible with every such partition and no unmatched white is needed to serve a matching white. Thus the guaranteed number of whites is at least the maximum of ceil(y/2) and i+nu+ceil(2pq max(0,y-3nu)/[d(d-1)]) when nu<=d-2; omit the last gain otherwise. Take the minimum over numerical i,nu. This proof needs no connectedness or inherited quantitative lemma.

## 6. Exhaustive exact arithmetic

[isolated_spectrum53.py](../sims/isolated_spectrum53.py), exact blob 7988db4d5f5b3b37817451086f981b7461fdc4bf, uses Python standard-library integer binomials and Fraction. For each threshold pair, test the shortcuts and every d from t to m-1. If global sampling or matching fails to settle d, enumerate strictly descending spectra starting at d. At (k,L), every feasible M is in [t-k,L-1]; prune that branch only if one proved local construction passes. If a length-t path survives, return its numerical spectrum as unresolved (not a counterexample). The actual spectrum of any hypothetical violation would survive, so no residual proves the exclusion. Memoization changes only running time. No graph realizability assumptions about relaxed spectra.

Run:
    python isolated_spectrum53.py 15 35

Actual exact output: residual [] at every n=15,16,...,35 (all threshold pairs). Numbers of oriented minimal pairs tested respectively: 7,7,7,8,8,9,9,9,10,10,11,11,11,12,12,12,13,13,13,13,14. The star has r=n-1 (all leaves forced selected, center can be white) and complement r=3 (isolated center and two opposite clique vertices), attaining the bound. This completes the stated restricted-family theorem. The earlier order-17 (7,7) six-LRAT proof is an independent computational route for that special case.

## Remaining work

Apply the general restoration lemma with nonempty X to the residual family having every t-subset share a neighbor in a prescribed T. This allows removal of several vertices while charging only |R|. The finite theorem here does not settle graphs without an isolated or universal vertex and is not promoted to a full original solution.
