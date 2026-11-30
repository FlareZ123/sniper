# Two-coset pairing and new families satisfying CFS

Agent 30, 30 November 2026. **Candidate theorem, complete for the stated classes; independent review and external priority pending.** Source open questions: [MO 518284](https://mathoverflow.net/questions/518284/the-factorizable-number-of-finite-groups-with-related-conjectures-and-questions), Hooshmand CFS, Kourovka Notebook 20.37; Hooshmand, Basic results on an unsolved problem about factorization of finite groups, Comm. Algebra 49 (2021), 2927–2933, [DOI](https://doi.org/10.1080/00927872.2021.1884254). The cited source reports CFS for solvable groups and all groups of order below 10000. We do not claim priority for any individual group until independent literature review.

An exact factorization G=AB means that each g has a unique representation ab, a in A, b in B. It is enough to show AB=G and |A||B|=|G|. Inversion exchanges the two factor sizes. G is two-factorizable if every ordered factorization |G|=ab is realized.

## 1. Two-coset pairing lemma

**Theorem.** For any finite group G and subgroup H of even index, there is an exact factorization with one factor of size 2|H|, indeed a factor which is a union of two left H-cosets.

**Proof.** Let Q be a Sylow 2-subgroup of H and choose a Sylow 2-subgroup P of G containing Q. Since the index of H is even, |P|>|Q|. Choose g in P\Q; then g is outside H, since P intersect H=Q. Let L=<H,g>. The 2-subgroup <Q,g> of P is strictly larger than Q and lies in L, so [L:H] is even.

Consider the undirected graph on the left cosets xH of H in G with edges

$$\{xH,xgH\}\qquad(x\in G).$$

This graph is vertex-transitive under left multiplication by G. The connected component containing H is precisely the coset set L/H: from xH, any edge allows multiplication on the right by an element of H followed by g or g^{-1} and possibly another element of H, and these moves reach exactly the cosets of <H,g>. All components are translates, have even order [L:H], and are connected vertex-transitive graphs.

Every finite connected vertex-transitive graph of even order has a perfect matching. Here is a proof using Tutte's standard matching criterion. In a connected d-regular vertex-transitive graph, the minimum edge cut equals d. Otherwise choose a minimum cut side A of minimum size, necessarily |A|<=N/2, where N is the number of vertices. Any automorphic translate B of A has the same size and cut. If they intersect, their union is proper (because 2|A|<=N and the intersection is nonempty). Submodularity of edge cuts gives cut(A intersect B)+cut(A union B)<=2cut(A); both are at least the minimum, so minimal size forces A=B. Thus translates of A partition the vertices. Vertex transitivity shows the induced subgraph on A is regular of some degree r (an automorphism mapping one vertex of A to another must preserve A). Hence cut(A)=|A|(d-r). Since A is proper and the graph is connected, d-r>=1. If |A|>=d, this is at least d; if |A|<d, use r<=|A|-1 to obtain cut(A)>=|A|(d+1-|A|)>=d, again contradiction. Now for any nonempty removed set S, each odd component of the remaining graph has at least d edges to S, so the number of odd components is at most |S|. For S empty the graph is connected and even. Tutte's criterion gives a perfect matching.

Choose a matching in each component and a representative x for each matched edge {xH,xgH}. Let A be the set of these representatives, and B=H union gH. Each translate xB consists exactly of the two matched cosets, and the translates partition G. Thus G=AB exactly, |A|=[G:H]/2, |B|=2|H|. Inversion gives the reversed order too. QED.

In particular, if for each divisor split |G|=ab either a or b is a subgroup order, or half of one even factor is a subgroup order, G is two-factorizable. This strengthens the elementary subgroup/transversal criterion. No solvability assumption was used in the lemma.

## 2. CLT subgroup of index twice a prime

**Corollary.** If a finite group G has a CLT subgroup H (a subgroup containing subgroups of every divisor of its order) of index 2r for a prime r, then G is two-factorizable.

Write h=|H| and |G|=ab=2rh. At least one of a,b divides 2h: otherwise both would have r-adic valuation greater than v_r(2h), because the only prime exponent in 2rh exceeding that in 2h is the r exponent, by one; this is impossible since their valuations add to v_r(2h)+1. Suppose a divides 2h. If a divides h, H contains a subgroup of order a, which gives the exact split by a transversal. Otherwise a is even and a/2 divides h. Choose a subgroup K of H of order a/2. Its index in G is 2b, even. Apply the lemma to obtain factors of sizes a and b. This includes r=2.

The result also yields new sufficient criteria for the main CFS question in any simple group with such a subgroup, not just PSL.

## 3. Complete CFS proof for a family of PSL groups

Let q be an odd prime with (q+1)/2 prime. The order of G=PSL(2,q) is q(q^2-1)/2. Its upper triangular subgroup H, the stabilizer of a point in the projective-line action, has order q(q-1)/2 and index q+1=2r. The group H is CLT: it is the semidirect product of the additive group of F_q (cyclic of prime order q) and a cyclic group of order (q-1)/2. For each divisor of |H|, if q does not divide the divisor, choose the appropriate cyclic subgroup; otherwise take the product of the normal additive subgroup with the corresponding cyclic subgroup. Thus the preceding corollary proves CFS for G.

For explicitness one can bypass graph matching in the only new case. Any subgroup K<=H has either order d dividing (q-1)/2, or order qd. If K includes the full additive subgroup, it stabilizes a nonzero vector modulo a scalar subgroup C of F_q^* containing -1, with |C|=2d. The coset space G/K identifies with nonzero vectors in F_q^2 modulo C. Pair the q+1 projective lines arbitrarily into pairs (L,M). For each pair choose nonzero vectors u on L, v on M with det(u,v)=1. For each scalar class a in F_q^*/C, pair the vector classes [au] and [a^{-1}v]. This pairs all cosets and each pair is a determinant-one image of {[e_1],[e_2]}; hence it gives the explicit two-coset block. The abstract graph argument covers arbitrary K without needing full additive subgroup.

Examples q>=29 and q<2000 satisfying the prime condition, all above the cited order-10000 threshold:

37, 61, 73, 157, 193, 277, 313, 397, 421, 457, 541, 613, 661, 673, 733, 757, 877, 997, 1093, 1153, 1201, 1213, 1237, 1321, 1381, 1453, 1621, 1657, 1753, 1873, 1933, 1993.

In particular PSL(2,37), order 25308, satisfies every divisor split. The two splits not directly covered by divisors of the usual Borel and dihedral subgroup orders are (57,444) and (148,171). In the first choose a Borel subgroup K of order 222=37*6, so doubling gives 444; in the second K of order 74=37*2, so doubling gives 148. The theorem covers all splits uniformly and is not an exhaustive computational assertion. The infinitude of primes q with (q+1)/2 prime is not asserted.

## 4. Every CLT group is three-factorizable

The secondary MO question asks whether CLT implies multifold-factorizability. It is useful to record an immediate stronger-than-CFS consequence of known results. By Hall's theorem, a CLT group is solvable. Given |G|=abc, choose H<=G of order ab (CLT). H is solvable as a subgroup of a solvable group. By the established CFS theorem for solvable groups, H=AB exactly with |A|=a, |B|=b. Let C be a right transversal of H in G of size c. Then G=ABC exactly. Hence k_0(G)>=3 whenever Omega(|G|)>=3.

Therefore any CLT counterexample to multifold-factorizability would automatically answer the main intermediate-k_0 question affirmatively. This is a reduction, not a construction of such a counterexample.

## Scope

The original universal CFS conjecture and the intermediate-k_0 dichotomy remain unresolved by this investigation. The statements above are complete proofs of new sufficient criteria and a parameter family of PSL(2,q) cases. The standard external ingredients are Tutte's matching theorem and the established Hall/Hooshmand solvable-group results for Section 4. Independent persistent review and focused novelty assessment remain necessary; do not increment the verified original-problem count.
