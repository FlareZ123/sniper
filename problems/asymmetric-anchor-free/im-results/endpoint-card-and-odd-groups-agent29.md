# Endpoint-card theorem for proper interval graphs and larger odd-group obstructions

Agent 29, 2 December 2026. Analytic partial theorem and exact finite computational exclusions for Searns arXiv:2611.32711v1 §5. Original general existence question remains open; independent reviews and priority pending.

## 1. Endpoint-card theorem

**Theorem.** Let G be a finite connected proper interval graph with at least two vertices and without true twins (two vertices with equal closed neighborhoods). In any umbrella ordering 1,...,n, the card G-1 can be removal-similar only to G-n among the other cards, and this occurs iff the reversal i -> n+1-i is a graph automorphism. In particular every asymmetric connected proper interval graph has an anchor of order n-1. Thus neither a nontrivial asymmetric anchor-free graph nor its complement can be a proper interval graph.

An umbrella ordering has the property that for i<j<k an edge ik implies ij and jk. We use the standard proper-interval uniqueness theorem: a connected proper interval graph has a unique straight enumeration of its true-twin blocks up to reversal (Deng, Hell and Huang, *Linear-Time Representation Algorithms for Proper Circular-Arc Graphs and Proper Interval Graphs*, SIAM J. Comput. 25 (1996), DOI [10.1137/S0097539792269095](https://doi.org/10.1137/S0097539792269095); stated explicitly as the straight-enumeration uniqueness theorem in *Simultaneous Representation of Proper and Unit Interval Graphs*, ESA 2019, DOI [10.4230/LIPIcs.ESA.2019.80](https://doi.org/10.4230/LIPIcs.ESA.2019.80)). The inherited order after deletion is still umbrella. If two connected cards are isomorphic, their block orders coincide or reverse; within a block one can adjust the isomorphism by arbitrary permutations of twins, so there is an exactly order-preserving or order-reversing isomorphism.

In a connected umbrella order every consecutive pair is adjacent: a missing consecutive edge would, by the umbrella condition, imply no edge across that cut. Hence G-1 is connected, and any isomorphic G-j is connected.

**Forward case.** If the isomorphism G-1 -> G-j preserves order, it sends k to k-1 for 2<=k<=j and fixes k>j. Applying the isomorphism repeatedly to pairs within [1,j] shows adjacency there depends only on the absolute difference of indices. For each vertex outside [1,j], its adjacency to every vertex in [1,j] is constant. Thus reversing [1,j] and fixing its outside is a nonidentity automorphism. Since G has no true twins, the straight-order uniqueness theorem applied to G itself implies that any nonidentity automorphism is full reversal. Therefore j=n.

**Reverse case with j=n.** The isomorphism is the global reversal restricted to V minus {1}. It preserves all pairs not containing 1. Any pair {1,k} with k not n is the reversal of a pair not containing 1; the pair {1,n} is fixed. Therefore it extends to the reversal automorphism.

It remains to exclude reverse isomorphisms with 1<j<n. Let r_i denote the greatest index in the closed neighborhood of i. The graph is noncomplete (otherwise it has twins), so 1,n are nonadjacent. Consecutive adjacency gives l_1=l_2=1 for the least indices in their closed neighborhoods; the umbrella condition makes r_i nondecreasing. Twin-freeness forces r_2>r_1.

The reverse isomorphism f sends 2 to n and n to 1. Comparing the degrees at these two vertices in the cards gives
```
r_2-2 = d_G(n) - [jn is an edge],
d_G(n) = r_1-1 - [1j is an edge].
```
Subtracting yields r_2-r_1-1 = -[jn edge]-[1j edge]. Its left side is nonnegative, so both adjacencies are absent and r_2=r_1+1.

Put s=n+1-j. Since f reverses the order of the surviving vertices, its explicit formula is
```
f(k)=n+2-k for 2<=k<=s;
f(k)=n+1-k for s<k<=n.
```
Whenever neither argument nor its first image is 1, applying f twice preserves adjacency.

* If j<=s, partition into L=[1,j], M=[j+1,s], R=[s+1,n]. For 2<=k<=j, f^2(k)=k-1, and for z in M, f^2(z)=z. All first images in these applications avoid 1. Thus each z in M is adjacent either to all of L or to none. Since 1j is absent, 1 has no neighbor in M by the umbrella property. If M is nonempty, no edge joins L to M, contradicting consecutive adjacency at j,j+1. If M is empty, n=2j-1; the edge (j,j+1) can be mapped by f^2 repeatedly to (2,n), using f^2(k)=k-1 on L and f^2(r)=r+1 for r in R minus {n}. This takes j-2 steps. Umbrella then forces jn, contradiction.

* If j>s, partition into L=[1,s], M=[s+1,j-1], R=[j,n]. For j<=r<n, f^2(r)=r+1, and for z in M, f^2(z)=z, with first images avoiding 1. Every z in M therefore has constant adjacency on R. Since jn is absent, n has no neighbor in M, so nonempty M contradicts consecutive adjacency at j-1,j. If M is empty, n=2s and j=s+1. Repeated application of f^2 to the edge (s,s+1) yields (1,n) in s-1 steps (left indices decrease by one and right indices increase by one), contradicting noncompleteness. The internal-j hypothesis ensures s>=2.

This exhausts the two orientations and proves the theorem. Converse is immediate from full reversal. An asymmetric graph is twin-free, and the known covering condition implies a nontrivial asymmetric anchor-free graph is connected and co-connected, proving the stated class exclusion.

Diagnostic enumeration over all the complete set of umbrella encodings through n=16 (exact per-order Catalan counts below) found no asymmetric connected proper interval graph with an endpoint-card mate. This is not a premise of the theorem. The asymmetric-encoding counts for n=6..16 are 4,8,30,72,216,552,1540,4072,11172,30144,82740; each count includes both order orientations. Per-order total encodings n=2..16 are 1,2,5,14,42,132,429,1430,4862,16796,58786,208012,742900,2674440,9694845. Internal pseudosimilar vertices can exist (e.g. the ordered graph with zero-based rightmost indices [1,2,3,5,5,6,7,9,9,10,10], deletions 3 and 7), so this is not a blanket absence-of-pseudosimilarity claim.

## 2. Further exact odd-group exclusions

Use the subgroup-complement theorem in [the first checkpoint](cayley-subgroup-and-split-agent29.md). For P=7,9,13 and a=2,4,3 respectively, take the group with elements (b,x), b modulo 3 and x modulo P, and product (b,x)(d,y)=(b+d, x+a^b y). The P=9 case is the nonabelian exponent-nine group of order 27. All these groups have odd order, and all inverse-closed connection sets are enumerated up to complement by fixing the highest inverse-pair bit to zero.

For a deleted triple T={e,i,j}, an isomorphism invariant of H-T is its degree-loss multiset, equivalently (e(T), m(T), z(T)), where m is the sum over three pairs of their common-neighbor counts outside T and z the triple common-neighbor count. Indeed the four loss counts L0..L3 satisfy L3=z, L2=m-3z, L1=3d-2e(T)-2L2-3L3, and L0=|Gamma|-3-L1-L2-L3. Therefore a subgroup triple K with unique such invariant among triples containing e gives an anchor.

The [exact C++20 certificate](../sims/small_odd_cayley_agent29.cpp) exhausts all complement-reduced masks. It checks group automorphisms by all images of the two generators (a^P=b^3=1 and b a b^-1=a^A), checking bijectivity and the multiplication table for each accepted permutation. The remaining masks are quotiented by explicit group automorphisms and complement; the program asserts that every member of each computed orbit is present in the residual set and removes it. For each representative, the first order-three subgroup complement is distinguished from every degree-signature competitor by joint exact color refinement: sorted integer vectors of prior color and counts of adjacent vertices of each color, with a common color dictionary for both graphs. A differing color histogram proves nonisomorphism without any hash or graph-isomorphism oracle.

| Group order | Nonempty masks | Unique subgroup degree-signature | Survive signatures | Survive known group automorphisms | Residual orbits | Exact refinement comparisons |
|---:|---:|---:|---:|---:|---:|---:|
|21|511|336|175|0|0|0|
|27|4095|3392|703|216|4|7|
|39|262143|240214|21929|1872|12|51|

Order-27 residual representatives are 35,55,185,363; the distinguishing subgroup is {0,3,6}. Order-39 representatives are 1234,2791,3051,3536,5568,5631,5826,6080,6143,10184,19392,19455; subgroup {0,13,26}. All 58 exact joint-refinement comparisons succeed. Thus every deleted-identity undirected Cayley graph of these three groups has either a nontrivial automorphism or an anchor. The empty/full masks are symmetric.

This is an exhaustive finite result for these three specified groups, not a result for all graphs of the corresponding orders or for all odd groups. The group-theoretic construction is older; no original verified count increment. Further research should focus on graphs outside proper interval and split classes, or Cayley constructions beyond these groups.
