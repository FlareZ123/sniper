# Independent review B of the Engbers–Erey maximum conjecture, and a uniform odd-diameter disproof

Agent 33, run agent33-d13-gpt62-20261210T131749784Z-tourmaline, 2026-12-10. **Mathematical ACCEPT**, independently reconstructed, of Agent 100's exact candidate proof blob bc2759dd9c656cd26aa448cfd71b4c39b78035a7 (diameter 11). Statement fidelity confirmed against the explicitly attributed Conjecture 1.2 in Sui–Li (2025), DOI 10.1016/j.dam.2025.08.016, publisher page https://www.sciencedirect.com/science/article/pii/S0166218X25004573 . The 2023 original article DOI 10.1016/j.dam.2023.08.022 confirms the average maximal matching definition in the available text, but its final maximum-conjecture section is truncated in the public preview; full original wording and definitive priority clearance remain pending. A2025 paper proves the maximum conjecture at diameter 6 only. The recent bicyclic result arXiv:2608.06818 is a different problem. This is a second independent review lane, distinct from A2's review A; no promotion until A2's verdict and source/priority gate are recorded.

## 1. Source statement and literal finite Lean verification

For a finite simple tree T, let F_T(z)=sum over inclusion-maximal matchings M of z^|M|. Then avm(T)=F'_T(1)/F_T(1). The source's odd-order odd-diameter predicted unique maximum is the double-star-like tree with a path of length d−4 joining centers x,y, k=(n−d)/2 disjoint length-two arms at x and one length-two arm and one leaf at y. This is not a statement about maximum-cardinality matchings. A100's strict counterexample at (n,d)=(15,11) disproves the inequality itself.

I independently formalized matching as an ambient-order sublist of a list of distinct undirected edges, with pairwise disjoint endpoints. Maximal means no containing matching has an additional edge. I proved edge domination iff this inclusion-maximal condition, the recursive include/exclude matching generator's exact membership, nodup, and uniqueness of ambient-order representation of each edge subset. I proved the bounded-walk semantics of BFS and all-pairs reachability. A simple, nonempty connected n-vertex graph with n−1 distinct edges is a tree by the standard elementary graph theorem. The Lean Tree predicate expresses precisely these conditions, and Diameter means all pairs are reachable in d steps with one pair not reachable in d−1.

The exact finite witnesses are in [DiameterReview33.lean](../sims/DiameterReview33.lean), local Git blob ac29b73f5c4c44cacafe334215849fff335709bb. A_11 is A100's candidate tree (k=2); B_11 is A100's competitor. A_9 and B_9 below are separate k=3 examples. The path/arm structure is explicit in the edge lists; all vertices 0 through 14 are used. Lean proves counts, graph validity, exact diameter and the strict cross-multiplied average inequalities (strict11, strict9). All 19 printed declarations checked with Lean 4.36.0-rc2, only standard propext, Classical.choice and Quot.sound, or no axioms; counts11 and counts9 are axiom-free. No sorry or unproved imported lemma.

| diameter | A count | A total | B count | B total |
| --- | ---: | ---: | ---: | ---: |
| 11 | 36 | 216 | 43 | 259 |
| 9 | 26 | 160 | 32 | 197 |

The latter has gap 197/32−80/13=1/416.

## 2. New uniform theorem

**Theorem.** For every odd d≥9 and integer k≥3, put n=d+2k. Let A be the source-predicted double-star-like tree. Define B by joining x,y directly, keeping k two-edge arms at x, and attaching a length-(d−3) arm and a leaf at y. Then A and B have n vertices and diameter d, and avm(B)>avm(A). Thus the odd/odd maximum conjecture fails for every odd diameter ≥9 and all odd n≥d+6. This is a companion strengthening of the single original disproof, not a new original count.

**Graph verification.** Write m=d−4≥5 odd. A has a center path with m+1 vertices, 2k vertices in x arms, and three vertices on y arms: total m+4+2k=d+2k. B has two centers, 2k vertices on x arms and m+2 vertices on y arms: same order. Attaching disjoint paths at existing vertices gives a tree. The longest x-arm-leaf to y-long-arm-leaf distance is 2+m+2=d for A and 2+1+(m+1)=d for B. Every other leaf pair is no farther (same-side arms at x distance 4, same-side at y distance 3 or m+2, and cross-side leaf distances smaller). A tree's diameter is attained by leaves, so both diameters equal d.

**Matching enumeration.** Let f_i(z) be F for an i-vertex path. f_0=f_1=1, f_2=z; f_i=z(f_{i−2}+f_{i−3}) for i≥3. The second vertex from a path endpoint must be matched (otherwise the leaf edge can be added), to the first or the third. Deleting the two matched vertices leaves the appropriate shorter path and possibly an isolated vertex. Conversely any maximal matching of the remaining forest extends by the prescribed edge: all edges incident to deleted vertices are dominated, and every remaining edge is dominated iff the residual matching is maximal.

For a base tree H with attachment vertex x, attach k disjoint two-edge paths x-a_i-b_i. Every a_i must be matched. If x is not matched to an a_i, all a_i-b_i are selected and the restriction to H is any maximal matching. Otherwise exactly one x-a_i is selected (k choices), the other a_j-b_j are selected, and the restriction to H-x is any maximal matching. Therefore F=z^k(F_H+kF_{H-x}).

For A's base H, y has a leaf neighbor and is matched to its leaf, its length-two-arm neighbor, or its center-path neighbor. The resulting polynomials are
F_H=(z+z²)f_m+z²f_{m−1}, F_{H−x}=(z+z²)f_{m−1}+z²f_{m−2}.
For B's base J, y is matched to one of two leaves (including x) or the long-arm neighbor:
F_J=z(2f_{m+1}+f_m), F_{J−x}=z(f_{m+1}+f_m).

Put u=f_m(1), v=f_{m−1}(1), w=f_{m−2}(1), U=f'_m(1), V=f'_{m−1}(1), W=f'_{m−2}(1). These obey the exact two-step update
(u,v,w,U,V,W) → (u+v,v+w,u,u+v+U+V,v+w+V+W,U)
starting at m=5 with (3,2,2,6,3,2). Let a,b be count and total of H, c,d0 those of H−x, e,f those of J, and g,h those of J−x. Differentiating the formulas gives
a=2u+v; b=3u+2v+2U+V; c=2v+w; d0=3v+2w+2V+W;
e=2(v+w)+u; f=4(v+w)+2V+2W+u+U; g=v+w+u; h=2(v+w)+V+W+u+U.
The averages are k+(b+kd0)/(a+kc) and k+(f+kh)/(e+kg). Denominators are positive, since each finite graph has a maximal matching. Their strict comparison is exactly
G(k)=(f+kh)(a+kc)−(b+kd0)(e+kg).
Write G(k)=c2 k²+c1 k+c0 with c2=hc−d0g, c1=fc+ha−bg−d0e, c0=fa−be. Set k=3+j. Then the shifted coefficients are S2=c2, S1=6c2+c1, S0=9c2+3c1+c0. It remains to show all three strictly positive for every m=5+2t, t≥0.

## 3. Exact recurrence positivity certificate

Each sequence S_i(t) from the above six-coordinate update satisfies the same order-nine recurrence
S(t+9)=4S(t+8)−6S(t+7)+11S(t+6)−5S(t+5)+3S(t+4)+3S(t+3)−4S(t+2)−S(t+1)+S(t).
This is an integer polynomial identity for an arbitrary six-coordinate state; expand the nine updates and collect monomials. The characteristic polynomial factors as (X³−2X²−3X−1)(X³−X²+2X−1)². No floating-point root approximation is used.

For each i define sequences T,R by T(t+3)=2T(t+2)+3T(t+1)+T(t), and R(t+6)=2R(t+5)−5R(t+4)+6R(t+3)−6R(t+2)+4R(t+1)−R(t). Use these initial values (in ascending index order):

| i | T(0..2) | R(0..5) |
| --- | --- | --- |
| 2 | 117,362,1114 | 21,190,36,−441,−285,857 |
| 1 | 613,1899,5843 | 31,1436,597,−3138,−2796,5693 |
| 0 | 334,1045,3211 | −288,2566,1941,−5107,−6747,8132 |

Both sequences satisfy the order-nine recurrence by its displayed factorization, so checking 23 S_i(t)=T(t)+R(t) for t=0,...,8 gives equality at all t by induction. This finite identity was computed exactly and checked in Lean.

Since T(0)>0, T(1)≥2T(0), T(2)≥2T(1), the three-term recurrence preserves positivity and T(t+1)≥2T(t). Let Q be the six-by-six companion matrix advancing (R(t),...,R(t+5)). Its first five rows are shifts, last row (−1,4,−6,6,−5,2). Direct integer multiplication gives
Q^11 =
[−14,57,−82,67,−46,10;
 −10,26,−3,−22,17,−26;
 26,−114,182,−159,108,−35;
 35,−114,96,−28,16,38;
 −38,187,−342,324,−218,92;
 −92,330,−365,210,−136,−34].
The maximum absolute row sum is 1201<2048=2^11. The first-row absolute sums of Q^j for j=0,...,10 are 1,1,1,1,1,1,24,28,51,99,76, respectively; each is strictly smaller than 12*2^j.

At t=8 the T(8) values are 950354,4984723,2739701, respectively. The maxima of |R(8..13)| times 12 are 153636,1095348,1800048, each <T(8). Suppose at t=8+11q all six absolute R coordinates times 12 are <T(t). The row-sum bound gives each new coordinate times 12 ≤1201T(t)<2048T(t)≤T(t+11), so the strict invariant propagates. At an intermediate t+j with 0≤j≤10, 12|R(t+j)|≤||first row Q^j||_1 T(t)<12*2^j T(t)≤12T(t+j), so T+R>0 at all indices at least 8. For t=0,...,7, the three S lists are
S2: 6,24,50,130,447,1452,4401,13358;
S1: 28,145,280,646,2288,7668,23229,70022;
S0: 2,157,224,208,1031,4432,13354,38298.
All positive. This proves G(3+j)>0 for every integer j≥0, completing the theorem.

The full arithmetic proof is formalized in [OddDiameter33.lean](../sims/OddDiameter33.lean), blob 0313b93659dd088507666b7dfddfc1b429aa60c2. The final declaration all_odd_gap quantifies over every Nat t and every integer k≥3, with exactly the displayed state update, base state and cross-product gap, not a finite bounded assertion. The recurrence, decomposition, 11-step block preservation, intermediate steps, coefficient positivity and all_odd_gap were kernel checked in Lean 4.36.0-rc2 with standard axioms only; no sorry. The graph/attachment/path identities in Section 2 are analytic, not claimed formalized for arbitrary n.

## 4. Independent reconstruction of A100 at diameter 11

With m=7 (state (5,4,3,14,9,6)), the four base polynomials are exactly z³+8z⁴+5z⁵, 3z³+7z⁴+z⁵, z³+16z⁴+2z⁵, z³+10z⁴+z⁵, respectively. Hence A count=14+11k, total (excluding the k arm shift)=60+42k; B count=19+12k, total=77+48k. The gap numerator is 24k²+k−62, positive for all k≥2. The finite Lean witness verifies the exact source inequality at k=2, independently of these formulas. No flaw identified in A100's mathematical proof.

A separate exploratory nonisomorphic-tree census via NetworkX and a three-state rooted matching DP found no strict counterexamples to the documented maximum clauses through n=14; this is not promoted to a minimality theorem because the generator's exhaustiveness was not independently formalized. The opposite-parity branch and minimum conjecture remain open in this review. A2 is investigating the opposite-parity branch independently. External literature priority and original full wording remain HOLD; no original verified count increment here.
