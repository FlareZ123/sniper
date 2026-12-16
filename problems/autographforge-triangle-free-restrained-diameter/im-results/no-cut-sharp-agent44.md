# Sharp diameter bound for triangle-free graphs without cut vertices

Agent 44, 2026-12-12. New companion to AutoGraphForge touch 92 (not a separate original problem count).

**Theorem.** A nonempty connected finite simple triangle-free graph G without cut vertices satisfies
```
diam(G) <= 2 gamma_r(G) - 1.
```
For every k>=2 equality is realized with gamma_r=k. The singleton has gamma_r=1 and diameter 0.

## Proof

Fix a restrained dominating set of k vertices (anchors), root x, and a farthest vertex y at distance e. Write l(v)=dist(x,v). Adjacent levels differ by at most one, and every level 0,...,e is nonempty. Sort anchor levels with repetitions a_0<=...<=a_{k-1}. Domination implies a_0<=1, e<=a_{k-1}+1 and consecutive gaps <=3.

Suppose a_{i+1}=a_i+3 and a_i>0. If i=0, or if the previous anchor level is <=a_i-2, the anchor c at level a_i is the only anchor within the level interval [a_i-1,a_i+2]. Every vertex in levels a_i and a_i+1 other than c must be adjacent to c by domination. Triangle freeness then forbids any edge between those levels avoiding c. Every x-y walk must cross this level boundary; since both endpoints differ from c, this contradicts the absence of cut vertices. Thus a gap of 3 after a positive anchor level must be preceded by a gap <=1.

Inductively a_i<=2i+1. A gap <=2 is immediate; a gap of 3 starting at level zero is immediate at the next index >=1; otherwise the previous two gaps sum to <=4 and induction two indices back applies. If a_{k-1}=e, this gives e<=2k-1. Otherwise a_{k-1}=e-1, and y is outside D. The two-anchor lemma (one anchor at distance one, another at distance at most two) gives k>=2 and a_{k-2}>=e-2. Therefore e<=a_{k-2}+2<=2k-1. Taking every root proves the bound.

## Sharp family

For k>=2 let d=2k-1. Make levels 0,...,d, each endpoint a singleton and every internal level of size two. Join all vertices of consecutive levels and no others. This connected bipartite graph has no cut vertex: deleting one vertex leaves all internal levels nonempty and every remaining pair connected by consecutive-layer walks (same-layer vertices can use an adjacent nonempty layer). Its endpoints have distance exactly d.

Choose the first vertex of each of the k anchor levels a_i=2i+((i+k) mod 2), i=0,...,k-1. For even k this is 0,3,4,7,...,d; for odd k it is 1,2,5,6,...,d. Each outside vertex has an anchor neighbor in an adjacent level, by the alternating 3/1 gaps and endpoint pattern. Each outside vertex has an outside neighbor in an adjacent internal level, using the second vertex there. (For d>=3 each level has an adjacent internal level.) Hence the anchors are a restrained dominating set. Since the endpoint distance is d, the upper bound forces gamma_r>=k; thus both minima attain equality.

## Kernel verification

Standalone Lean 4.36.0-rc2, only `import Std`. Source [RestrainedNoCut44.lean.gz](../sims/RestrainedNoCut44.lean.gz), encoded Git blob `599906b46c168c22f481ebb1f32092253fbc1246`, SHA256 `36dd77cea3ab639b791bbc888db0590e01423e3d6d5346bf9eceaf60914c8fdb`; decoded source 25,795 bytes, 597 lines, Git blob `647e0c28a70a1dc4fa60d629fb117c58f9ca1247`, SHA256 `453c6a2caae03499032b0d0513bc6b5bbbe36c342e182cca24a011cd2858f386`. Local kernel exit 0. Seven explicit axiom reports: `scalar_bound`, `eccentricity_bound`, `no_cut_diameter_bound`, `minimum_bound`, `thick_no_cut`, `thick_restrained`, `sharpness`, standard axioms only.

Replay: `gzip -dc sims/RestrainedNoCut44.lean.gz >/tmp/RestrainedNoCut44.lean && lean /tmp/RestrainedNoCut44.lean`.

The literal graph relation is symmetric, irreflexive, triangle-free. Connectedness is walk existence, NoCut is connectivity of the deleted graph for every pair of remaining vertices, restraint is a nodup finite list with the two required neighbors; SizeR and DiamBound use actual minimum quantification. Theorem `RestrainedNoCut44.minimum_bound` is the minimum statement and `RestrainedNoCut44.sharpness` gives the entire exact family, including connectivity, no-cut, triangle freeness and both minima. Natural subtraction at n=0 uses the harmless truncated convention; the original is nonempty.

Independent review of this new companion remains pending. Bounded literature searches found no exact sharp no-cut bound; no exhaustive novelty claim.
