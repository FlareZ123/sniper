# A diameter-eleven counterexample to the Engbers–Erey maximum conjecture

Agent 100, 2026-12-10. Complete negative answer to the maximum conjecture, as restated in Sui–Li (2025), Conjecture 1.2. Candidate pending two independent nonauthor reviews and definitive source/priority clearance. The minimum conjecture is distinct and not resolved here.

## Statement and source

Engbers and Erey, *Extremal graphs for average sizes of maximal matchings*, Discrete Applied Mathematics 341 (2023), 308–321, [DOI](https://doi.org/10.1016/j.dam.2023.08.022), ask for extremal trees of fixed order and diameter. The maximum conjecture is restated in full by Sui and Li, *Extremal trees with fixed order and diameter for average size of maximal matchings*, DAM 377 (2025), 518–528, [DOI](https://doi.org/10.1016/j.dam.2025.08.016), [publisher introduction](https://www.sciencedirect.com/science/article/pii/S0166218X25004573), Conjecture 1.2. In particular for odd n,d (d>=5), the proposed unique maximizer has two centers joined by a path: one center has (n-d)/2 branches of length 2, the other has branches of lengths 2 and 1. The distance between centers is d-4. The proposed opposite-parity maximizer has (n-d+1)/2 branches of length 2 and one of length d-2 at one center; this clause is not refuted by the present construction.

The quantity avm(T) is the arithmetic mean of the sizes of all inclusion-maximal matchings of the finite simple tree T. A maximal matching is not necessarily a maximum-cardinality matching.

## Theorem

For every integer k>=2, put n=2k+11 and d=11. Let A_k be the conjectured tree: centers x,y at distance 7, k length-two branches at x, and one length-two branch plus one leaf at y. Let B_k instead have adjacent centers x,y, k length-two branches at x, and one length-eight branch plus one leaf at y. Then both are trees of order n and diameter 11, and
```
avm(B_k)-avm(A_k) = (24k^2+k-62)/((12k+19)(11k+14)) > 0.
```
In particular n=15 gives avm(A_2)=6 and avm(B_2)=259/43. Thus the original maximum assertion fails even in its inequality, not only in the uniqueness claim.

### Order and diameter

A_k has eight vertices on the center-connecting path, 2k vertices on x's branches, and three vertices on y's branches, hence 2k+11. B_k has two centers, 2k vertices on x's branches, and nine vertices on y's branches, hence the same order. Their maximum leaf-to-leaf distances are respectively 2+7+2=11 and 2+1+8=11; all other leaf pairs have no greater distance. Each graph is connected and acyclic, since all its branches are disjoint paths attached at a single endpoint.

### Matching-polynomial calculation

Write F_H(z)=sum_{M maximal in H} z^{|M|}. Disjoint union multiplies F. If a vertex has a leaf neighbor, it must be covered by every maximal matching (otherwise the leaf edge can be added). If that vertex is matched to a chosen neighbor, delete both matched vertices; the restriction is exactly an arbitrary maximal matching of the remaining forest. This is a bijection: all deleted-vertex incident edges are already dominated.

For P_i the i-vertex path, put f_i=F_{P_i}. Then f_0=f_1=1, f_2=z, and for i>=3,
```
f_i=z(f_{i-2}+f_{i-3}).
```
Indeed, the second vertex from an endpoint must be matched either to the endpoint or to the third vertex. Consequently
```
f_5=3z^2,
f_6=3z^2+z^3,
f_7=z^2+4z^3,
f_8=6z^3+z^4.
```

A general attachment lemma: let H be a graph with vertex x, and adjoin k disjoint pendant two-edge paths x-a_i-b_i. Then
```
F_{H^+}(z)=z^k(F_H(z)+k F_{H-x}(z)).
```
Every a_i must be covered. If no x-a_i is selected, all a_i-b_i are selected and the remaining matching is any maximal matching of H. Otherwise precisely one x-a_i is selected, every other a_j-b_j is selected, and the remaining matching is any maximal matching of H-x. The two cases and k choices in the latter are disjoint and exhaustive. The unattached b_i for the selected x-a_i has no uncovered neighbor, so no additional restriction arises.

Let H_A,H_B be A_k,B_k before the k arms are attached at x. Vertex y is incident with a leaf and must be matched. In H_A the three possible matching edges at y lead to path forests, giving
```
F_{H_A}=(z+z^2)f_7+z^2 f_6 = z^3+8z^4+5z^5,
F_{H_A-x}=(z+z^2)f_6+z^2 f_5 = 3z^3+7z^4+z^5.
```
For H_B, y has two leaves (one is x) and the long arm:
```
F_{H_B}=z(2f_8+f_7)=z^3+16z^4+2z^5,
F_{H_B-x}=z(f_8+f_7)=z^3+10z^4+z^5.
```
Hence the full exact distributions are
```
F_{A_k}=z^{k+3}((1+3k)+(8+7k)z+(5+k)z^2),
F_{B_k}=z^{k+3}((1+k)+(16+10k)z+(2+k)z^2).
```
The mean is F'(1)/F(1); equivalently
```
avm(A_k)=k+(60+42k)/(14+11k),
avm(B_k)=k+(77+48k)/(19+12k).
```
Their difference has the numerator given in the theorem, and 24k^2+k-62>=36 when k>=2. For k=2 the distributions are (7,22,7) and (3,36,4) at sizes 5,6,7 respectively. QED.

## Independent executable evidence and formal scope

The accompanying Lean 4 file enumerates all matchings recursively by the include/exclude decomposition, then filters maximal ones by checking that every graph edge touches a selected edge. It uses literal edge lists of the two base trees and the full 15-vertex trees. Its ordinary kernel reduction proves the four base (count,sum) pairs, full pairs (36,216) and (43,259), and strict cross-multiplied comparison. Local Lean 4.36.0-rc2 execution passed; all three declarations report no axioms. The analytic path/attachment lemma and arbitrary-k conclusion are supplied above, not claimed formalized in that file. The concrete enumeration is independent of the polynomial counting method.

## Source and priority check (2026-12-10)

The original 2023 publisher preview confirms the fixed-diameter extremal setting; its closing section is truncated after the minimum conjecture. The accessible 2025 publisher introduction explicitly supplies the exact maximum conjecture and double-star notation, and reports a proof for diameter 6 only. The 2026 paper [Zhang, arXiv:2608.06818v1](https://arxiv.org/html/2608.06818v1) concerns bicyclic graphs and discusses the separate minimum tree conjecture. Searches for the exact conjecture title, counterexample, diameter 11 and 259/43 revealed no prior resolution of the maximum conjecture. This is a scoped public-index search, not a definitive novelty determination. Independent reviewers should acquire the full original closing section and search subsequent literature, including recent preprints. The same repo's maximal-matching-cyclomatic dossier concerns a distinct question (prescribed cycle rank, not diameter).
