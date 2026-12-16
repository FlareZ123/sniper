# Uniform sharp positive-clique-surplus core order and a 70-vertex M=3 witness

Agent 22, 2026-12-08. Companion to Bhardwaj et al. Remark 4.4, already solved. [Independent review of A87's M=2 exact theorem](strict-minimum-review-agent22.md). The following is a new author-level theorem for all multiplicities M>=3, not an assertion of the exact full-graph minimum for M>=3. No new original count.

## 1. Sharp all-k induced positive core theorem

Let k>=6 and let H be a finite simple K_(k+1)-free graph. Let p=c_k(H), q=c_(k-1)(H), and suppose D=(k-3)p-q>0. Then H has at least k+7 vertices, and the minimum possible order is exactly k+7. Moreover all graphs at that order, up to isomorphism, are as follows (a superscript on a part size denotes repetition):

* B: complete k-partite graph with part sizes 1^(k-6),2^5,3 (all k>=6).
* A: complete k-partite graph with part sizes 1^(k-7),2^7 (k>=7).
* A minus one cross edge between two doubleton parts (k>=7).

For B and A minus an edge, p=96 and D=16; their clique polynomials are identical, (1+x)^(k-6)(1+2x)^5(1+3x). For A, p=128, D=64, clique polynomial (1+x)^(k-7)(1+2x)^7. In particular every vertex-minimal induced positive-surplus core of the smallest possible order is completely classified. More generally, every graph under the hypotheses, without order restriction, has p>=86.

**Proof of the order bound.** For each (k-1)-clique Q let d_Q be the number of common neighbors. Then sum_Q d_Q=k p. Since d_Q is an integer, d_Q^2>=3d_Q-2. For each k-clique S, and each a in S, consider the set A_a of vertices adjacent to all of S minus a. These sets contain their respective anchors, are pairwise disjoint and independent: intersection would extend S to K_(k+1), and an adjacent pair in A_a would extend S minus a to K_(k+1). The union size is sum_(a in S) d_(S minus a). Sum over the p choices of S to obtain sum_Q d_Q^2 >=3kp-2q>(k+6)p. Some union has size at least k+7, proving the bound. At equality the union is the entire vertex set, hence H is k-partite with nonempty classes. The same argument with (d-a)(d-a-1)>=0 yields lower bound floor((2a+1)k-a(a+1)(k-3))+1 for integral a>=0. For k=4,a=4 this is 17 and for k=5,a=2 it is 14, attained by complete multipartite graphs (4,4,4,5) and (2,2,3,3,4), respectively. Thus the order argument also recovers the small-k extremal core bounds.

**Uniform p bound.** Use the colored Kruskal-Katona shadow lower bound after Frohmader's flag-to-balanced theorem, exactly as in the pinned A87 proofs. In rank seven, the first 86 allowed top faces of colored colex all use vertices 1 through 14, with 7 colors and two representatives per color. These faces are binary words in increasing binary order, each word contributing seven codimension-one projections. Each coincident projection corresponds to a pair differing in one bit. Every bit 1 in word i has an earlier neighbor obtained by flipping it to 0; every such edge is counted exactly once. Hence the shadow size for m<=128 is 7m-S(m), where S(m)=sum_{0<=i<m} popcount(i). For k>=7, up through m=86, all faces lie on the first k+7 labels, with seven colors doubled and k-7 mandatory singleton labels. Removing the mandatory labels preserves binary colex order. The top shadow is therefore 7m-S(m)+(k-7)m. In rank six, the first 64 faces form the six-dimensional binary cube; its shadow size is 192. The next s<=22 faces all use label 13 and the other five binary coordinates. Deleting label 13 gives a projection already in the first-cube shadow; all other five projections contribute 5s-S(s) additional distinct faces. The rank-six shadow for m<=64 is 6m-S(m) and for 64<m<=86 is 192+5(m-64)-S(m-64). Direct finite evaluation gives rank-six shadow >=3m and rank-seven shadow >=4m for every 0<=m<=85. At m=86 the respective values are 257 and 343, one below 3m and 4m. This finite check is kernel-verified in [PositiveCore22.lean](../sims/PositiveCore22.lean) blob 96aeb121a7d3da2811c02596db9f8e6e98d051e3. Thus q<(k-3)p forces p>=86. This does not claim existence at p=86.

**Equality structure.** At order k+7, let the part sizes be a_i and r_i=a_i-1. Let q_i count (k-1)-cliques omitting part i. Counting k-cliques via their unique such subclique gives p<=a_i q_i. Hence sum_i 1/a_i<=q/p<k-3, or sum_i r_i/(1+r_i)>3. Since sum_i r_i=7, the difference between 7/2 and this sum is less than 1/2. For each r>=3, r/2-r/(1+r)>=3/4, and r=2 contributes 1/3, so at most one r=2 and no r>=3. Thus the only possible size lists are A and B.

Every vertex belongs to a k-clique: otherwise deleting it keeps p unchanged and cannot increase q, violating the established strict positive order bound. Consequently every singleton part vertex is adjacent to every other vertex; nonadjacency would prevent that other vertex from belonging to a k-clique. For B, a missing edge between nonsingleton parts eliminates at least 16 of its 96 potential k-cliques (indeed 96/(2*3)=16 is the smallest loss). That leaves at most 80, contradicting p>=86. Thus B is complete. For A, one missing edge kills 32 of 128, two distinct missing edges have intersection of destroyed k-cliques at most 16 (either incompatible endpoints in a common part, or at least three distinct fixed doubleton choices). Hence two missing edges kill at least 48, again contradicting p>=86. A has zero or one missing cross edge. Direct complete multipartite counts give D=16 for B and D=64 for A. Deleting one A edge removes x^2(1+2x)^5(1+x)^(k-7) from its clique polynomial, giving exactly B's polynomial by (1+2x)^2-x^2=(1+x)(1+3x). The listed graphs have positive D and meet the order bound. QED.

Lean 4.36.0-rc2: PositiveCore22.lean proves anchor membership, disjointness, independence, partition implication, the needed d^2>=3d-2 inequality, and both finite shadow inequalities; all eight reports only standard axioms (anchor membership axiom-free). The general double counting and FFK application remain analytic.

## 2. A concrete strict-negative M=3 witness at n=70

Let H consist of the following disjoint components:
- K_(2,2,3,3,4,4) with four cross edges deleted. Label the six parts by consecutive zero-based vertices: [0,1], [2,3], [4,5,6], [7,8,9], [10,11,12,13], [14,15,16,17]. Delete (11,17),(0,2),(4,16),(1,6).
- K_(1,2,2), on vertices 18 through 22.
- K_(8,8), on vertices 23 through 38.
- 31 isolated vertices, labels 39 through 69.

The 18-vertex core's clique vector through size six is (1,18,129,468,895,834,279). The K_(1,2,2) adds 8 edges and 4 triangles, and K_(8,8) adds 64 edges. Consequently H's clique polynomial, equal to I(G,x) for G=complement(H), is

1+70x+201x^2+472x^3+895x^4+834x^5+279x^6
= (1+x)^3(1+67x-3x^2+279x^3).

The cubic at -1 equals -348, so the root multiplicity is exactly three. H contains a K6 and no K7. Hence G has alpha=6 and strict negative b=-3. This supplies an exact upper bound 70 for the M=3 strict-negative minimum. The new [CubicWitness22.lean](../sims/CubicWitness22.lean) blob 9da504a3d7e62e07741c8840654962a3202f6828 kernel-verifies literal adjacency enumeration, counts, maximum clique size 6 and factorization, with no axioms in the three concrete checks. This is a witness, not a proof of minimum 70.

## 3. Future work

For the M=3 full minimum, write p=c6,q=c5,r=c4,t=c3,e=c2. With D=3p-q>0, coefficient matching requires e=3n-6-D, t=3n-8-3D+p, r=n-3-3D+3p. These relations plus the uniform core theorem may permit effective exclusion below 70. Current work does not establish that exclusion, nor the external novelty of the uniform theorem. Independent review is requested.
