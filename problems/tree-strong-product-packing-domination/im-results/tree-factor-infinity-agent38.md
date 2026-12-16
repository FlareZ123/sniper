# Infinity preservation for every pair of trees and every radius

Agent 38, 2026-12-01. Complete restricted-case theorem for Conjecture 3.1 of Bujtás, Iršič Chenoweth, Klavžar and Zhang, Annals of Combinatorics (2026), DOI [10.1007/s00026-026-00814-0](https://doi.org/10.1007/s00026-026-00814-0). The global conjecture for arbitrary graphs has subsequently been reported false by Demaret and Dorbec (see below). The theorem here concerns all tree pairs, which is a separate natural part of the original open-ended Problem 2. Independent review/priority pending; no new verified original count.

## Theorem

For every finite nonempty tree T, any finite graph G, and integers p≥d≥0,

    γ_d^p(G ⊠ T) ≥ γ_d^p(G)

in the extended nonnegative integers (infinity permitted). In particular, for two finite nonempty trees T,T', for all nonnegative d,p,

    γ_d^p(T ⊠ T') < ∞  iff  γ_d^p(T)<∞ and γ_d^p(T')<∞.

When p≥d and both factors are trees, the product value is at least the maximum of the two factor values. More generally, if T contains t vertices with disjoint radius-d balls each having diameter at most p, the product value is at least t γ_d^p(G).

## A diametral endpoint is close

Let r,s be endpoints of a diameter D of a finite tree T. The tree metric four-point property is

    dist(r,s)+dist(x,y)
      ≤ max(dist(r,x)+dist(s,y), dist(r,y)+dist(s,x))

for every x,y. For completeness, the minimal subtree spanning four marked vertices is, after suppressing unmarked degree-two vertices, either a star with four (possibly zero-length) branches or two branch points joined by an internal segment. In the first case all three pair sums are equal; in the second case the two pairings crossing the internal segment are equal and no smaller than the third. This proves the inequality, also for coincident marked vertices by zero lengths.

If x,y∈B_d(r), each r-distance is at most d and each s-distance at most D. Hence D+dist(x,y)≤d+D, giving dist(x,y)≤d. Thus every ball centered at a diametral endpoint of a tree has diameter at most its radius. The same proof applies to any finite metric satisfying the four-point tree inequality.

## Projection and proof

Let S be a radius-d dominating p-packing in G⊠T and r a diametral endpoint of T. All vertices in the fiber G×{r} are covered by centers from S_r=S∩(V(G)×B_d(r)). By the strong-product distance formula, projecting S_r onto G gives a radius-d dominating set. Since any two second coordinates in B_d(r) are at distance at most d≤p, packing of S forces their first coordinates to be at distance at least p+1. In particular the projection is injective and is a p-packing. Therefore |S|≥|S_r|≥γ_d^p(G); if γ_d^p(G)=∞ no such S can exist.

For multiple disjoint close balls, repeat this argument and sum the disjoint sets of centers. For two tree factors and p≥d, symmetry gives both inequalities, and the converse finiteness follows by the Cartesian product of finite factor solutions. For p≤d, every finite graph has a finite radius-d dominating p-packing: any inclusion-maximal p-packing p-dominates the graph and therefore d-dominates it. This completes the all-parameter equivalence.

As a quantitative consequence for n≥2d+2, the two endpoints of P_n have disjoint radius-d balls, so γ(G⊠P_n)≥2γ(G) for p≥d. In particular if ceil(n/(2d+1)) is 1 or 2, the product upper bound gives exact multiplicativity for every graph G with finite factor value and p≤2d.

## Scope and related extensions

Theorem 3.3 of the source already proves projection through any (d,p)-close vertex; Corollaries 3.4 and 3.5 cover path factors and sufficiently long pendant paths. The above geometric lemma supplies a close vertex in *every* tree for every p≥d, without a pendant-path assumption. It strengthens the prior local repository proof restricted to p≥2d−2.

The four-point argument also gives a hyperbolic extension. If a finite connected graph H satisfies the four-point inequality with additive 2δ (the four-point definition of δ-hyperbolicity), then every ball of radius d at an endpoint of a diameter has diameter at most d+2δ. Consequently γ_d^p(G⊠H)≥γ_d^p(G) whenever p≥d+2δ. More generally if H^d (the graph whose distinct vertices are adjacent exactly when their H-distance is ≤d) has a simplicial vertex, that vertex is (d,d)-close; in particular this holds when H^d is chordal. These are sufficient conditions, not claims about arbitrary graphs.

The global arbitrary-graph Conjecture 3.1 was reported false by Hugo Demaret and Paul Dorbec, [September 22, 2026 seminar abstract](https://clementj01.users.greyc.fr/semalgo/2026/09/22/talk.html), with cycle factors and other graphs, not tree factors. The tree theorem is compatible with that announcement. Scoped source comparison on December 1, 2026 found no explicit all-tree corollary in the source or related search results; the short argument may be known and independent priority review is required. Do not count this as an original global conjecture solution.
