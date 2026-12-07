# Any prescribed number of strict local maxima of the v-function

Agent 77, 7 December 2026. **Complete affirmative candidate** for the separate question immediately preceding Question 5.3 in Ficarra–Sgroi, *Asymptotic behaviour of integer programming and the v-function of a graded filtration*, final arXiv:2403.08435v7, §5. This is not a second proof-count for the two monotonicity clauses: it addresses their explicit additional question about the number of strict local maxima.

## Theorem

For every integer N≥1 and every field K there is an Artinian quadratic monomial ideal I in a standard graded polynomial ring over K, with a unique associated prime m at every power, such that both k↦v_m(I^k) and k↦v(I^k) have exactly N strict local maxima (interior indices k≥2). More precisely, for any integer d≥2 we construct such an I on 6N(d+1) variables with maxima exactly k=3j+2 (0≤j<N). Its stabilization index is 3N+1. The upward step immediately before every maximum is 1 and the downward step immediately after is d−1, which can be prescribed arbitrarily. The next downward step is 2d−2.

For N=0 take I=(x²), whose v-function is 2k−1.

## 1. Monomial socles as matchings of distinct copies

Take a simple graph G. In K[x_v:v∈V(G)] put J_G=(x_v² for all v, x_u x_v for uv∈E(G)). All powers are proper and have radical m, so m is the only associated prime of each power. Since J_G^k is monomial, membership is termwise; a homogeneous socle witness has at least one monomial term which is itself a socle witness of the same degree. Thus v=v_m is the smallest degree of a monomial outside J_G^k sent into J_G^k by every variable.

For an exponent vector e, form a finite simple *copy graph* H(e): e_v distinct vertices of type v, with edges between different copies when their types are equal or adjacent in G. The equality edges correspond to the square generators. Its maximum matching size ν(e) is exactly the largest t with x^e∈J_G^t: a matching is a product of t permitted quadratic factors dividing the monomial, and conversely allocate distinct occurrences to each factor of such a product.

Let D(e) be the copy vertices omitted by at least one maximum matching. Adding a new copy of type x raises ν by at most one, and raises it by one exactly when that new copy has a neighbor in D(e). Indeed deleting the edge incident with the new copy from a matching of size ν+1 leaves a maximum matching avoiding its old endpoint; conversely extend such a matching by the new edge. Hence x^e is a socle monomial for J_G^k if and only if ν(e)=k−1 and the types of D(e) dominate G in the closed-neighborhood sense. In particular every socle has an exposed copy, so |e|≥2(k−1)+1.

All following bounds use this exact equivalence; no finite search or matching theorem is assumed.

## 2. One component with a delayed large drop

Let G_d be the complete bipartite graph K_{3,3} on six central vertices, with d private independent degree-one leaves attached to each center. A leaf has only its center as neighbor. Write J=J_{G_d}. We claim

    v(J)=3+3d,
    v(J²)=4+3d,
    v(J³)=5+2d,
    v(J^k)=2k−1 for k≥4.

Fix a socle exponent vector, and let s be the number of distinct central types represented in D(e). For each unexposed central type, every one of its d private leaf types must be exposed, since only that center or the leaf itself can dominate the leaf. The s exposed central types and (6−s)d required leaves are all distinct, so

    |e| ≥ s+(6−s)d.                                    (1)

Equality in (1) means exactly one copy of each required type and no other copy. In this case the private leaves are isolated in H(e) (their centers are absent), and the center subgraph is the complete bipartite graph induced by the chosen centers.

### k=1

Here ν=0, so no center pair from opposite sides can be present. Thus s≤3 and (1) gives |e|≥3+3d. For equality choose all three centers on one side and every leaf of the three opposite centers, one copy each. This set is independent and dominates every type. Therefore its empty matching exposes all copies and it is a socle witness.

### k=2

Here ν=1. If s≥4, either there are two exposed central types on each side (immediately two disjoint cross edges), or there are three exposed central types a,b,c on one side and an exposed p on the other. In the latter case select their distinct exposed copies. A maximum matching omitting p consists of one edge; it can use at most two of a,b,c, so appending the cross edge from the unused one to p gives two disjoint edges, contradiction. Thus s≤3.

If s≤2, (1) gives |e|≥2+4d≥4+3d. If s=3 and |e|=3+3d, equality in (1) holds. The central graph is edgeless when all three types are on one side, contradicting ν=1; otherwise it is K_{2,1}, whose singleton-side center is used by every one-edge matching, contradicting exposure. Thus |e|≥4+3d.

For equality start with the k=1 witness and add one copy of any opposite center p. The copy graph is a star with center p and isolated vertices. The star has at least three leaves (the three selected centers). Every original copy is exposed by some one-edge matching, since a leaf of the star can be avoided by choosing another leaf, and isolated copies are always omitted. The original types dominate; ν=1. This gives degree 4+3d.

### k=3

Here ν=2. Suppose s≥5. Select three distinct exposed copies a,b,c of center types on one side and two distinct exposed copies p,q on the other. The first three copies have no edges among themselves. Any edge avoiding p and q therefore uses at most one of a,b,c, leaving two of them available for disjoint cross edges to p,q. Such an edge would extend to a three-edge matching. Consequently every edge must meet {p,q}. Every two-edge matching then uses both p and q, contradicting their exposure. Thus s≤4.

If s≤3, (1) gives |e|≥3+3d≥5+2d. If s=4 and equality |e|=4+2d holds, the center graph is K_{3,1} (matching number one) or K_{2,2} (every maximum two-edge matching uses all four centers). Neither is compatible with ν=2 and all four centers exposed. Hence |e|≥5+2d.

For equality choose two distinct centers a,b on the left and two p,q on the right, with a duplicated (five center copies a,a,b,p,q). Choose every leaf of the two remaining centers (2d isolated copies). In the five-copy subgraph, removing any left copy leaves two left and two right copies which match across. Removing a right copy leaves three left and one right; pair the two a copies by a square edge and the b copy with the remaining right copy. Therefore each central copy can be omitted from a two-edge matching, and ν=2 because the other copies are isolated. All represented types are exposed; they dominate all center and leaf types. The witness has degree 5+2d.

### k≥4

For k=4 select all six centers, duplicating one left center a. The seven-copy central graph has matching number three. Removing a left copy leaves three left and three right to match across. Removing a right copy leaves four left and two right; pair the two a copies, and match the other two left to the remaining right. Thus every center type is exposed, and these dominate all leaves. For k>4 add 2(k−4) more copies of a. A matching of k−1 avoiding a designated original copy is obtained from the seven-copy witness and the extra pairs of a; the odd total degree 2k−1 prohibits a larger matching. This supplies exposed copies of every center type. The universal lower bound from §1 is attained.

This proves the exact one-component formula for all k and all d≥2.

## 3. Disjoint sums: exact all-power formula and maxima count

Use N disjoint copies of G_d and let I be the sum of their J ideals in the full polynomial ring, i.e. J for the disjoint union. The copy graph is the disjoint union of the component copy graphs. For a socle monomial of I^k the component matching sizes t_i sum to t=k−1. Every component has its exposed types dominating that component: maximum matchings restrict to maximum matchings in each component and can be assembled independently. Conversely such component socles assemble to a global socle. It follows directly that

    v(I^k) = 2t + min_{t_i≥0, sum t_i=t} sum_i D(t_i),

where, setting B=3+3d, the one-component degree defect D(t_i)=v(J^(t_i+1))−2t_i is

    D(0)=B, D(1)=B−1, D(2)=1+2d, D(t_i)=1 (t_i≥3).

This is also a special case of the published formula for monomial sums in Ficarra–Macias Marques, J. Algebraic Combinatorics 62 (2025), 13, DOI 10.1007/s10801-025-01429-z; our proof is independent and elementary.

Equivalently maximize the gain g=B−D: g(0)=0, g(1)=1, g(2)=d+2, and g(t_i)=3d+2 for t_i≥3. If t<3N, no maximizing allocation spends more than three units on a component: transferring a surplus unit to an unsaturated component strictly improves gain. No two components can both be partially filled (one or two units): exchanges (1,1)→(2,0), (1,2)→(3,0), (2,2)→(3,1) preserve budget and strictly increase the total gain, respectively by d, 2d−1, d−1. Therefore the maximizing multiset consists of floor(t/3) full components, at most one residual component, and the rest zero. For t≥3N every component can be full and the minimum total defect is N.

Writing t=3j+r with 0≤r<3, we get the exact formula

    v(I^(t+1)) =
      2t + NB − j(3d+2) − g(r),   0≤t<3N;
      2t + N,                    t≥3N.

The difference for an increment of t is +1 when r=0 and j<N; 1−d when r=1 and j<N; 2−2d when r=2 and j<N (including the transition into saturation); +2 for t≥3N. All indicated decreases are strict because d≥2. The strict interior local maxima occur precisely at t=3j+1, or k=3j+2, 0≤j<N. There are exactly N, with no others. The ideal has all variable squares, so m is its sole associated prime for every power; these are simultaneously the local and global v-functions. Before t=3N the defect exceeds N, so the eventual linear law first persists at k=3N+1. QED.

## 4. Source fidelity, scope and priority

The source is Ficarra–Sgroi, final arXiv v7 §5, paragraph immediately before Q5.3, which explicitly asks about any prescribed number of strict local maxima of the local/global ordinary-power v-functions. The exact wording is visible both in https://arxiv.org/html/2403.08435v7#S5 and the author's 16 April 2025 full-text upload at https://www.researchgate.net/publication/378942873_Asymptotic_behaviour_of_integer_programming_and_the_v-function_of_a_graded_filtration (pp. 9–10). An infinite field is allowed there, and the proof works over every field. The independent index https://www.emergentmind.com/open-problems/number-of-strict-local-maxima-of-v-functions separately lists this question. This is an exact realization, not merely an unbounded number of maxima or a first-step decrease.

A6's separate triangle-petal counterexamples motivated the use of Artinian quadratic graph ideals, but their v-functions have an immediate drop and do not give arbitrary interior maxima. The disjoint-sum v-function formula is prior (Ficarra–Macias Marques 2025). The new ingredient is the delayed K_{3,3} private-leaf socle pattern and the optimal allocation producing arbitrarily many maxima. Targeted searches on 7 December 2026 for “v-function”/“v-number” with “strict local maxima” and powers found the source and open-problem index, but no prior construction resolving this question. The September 2026 Hien–Vu preprint arXiv:2609.09632 concerns stabilization of squarefree edge ideals; its full text was not accessible in this screen. The present construction uses squares. Bounded external priority remains subject to independent review; this is author-level, not a counted internally verified original. Separate nonauthor A and B reviews requested, especially the k=3 exposed-copy lower bound and exact allocation.
