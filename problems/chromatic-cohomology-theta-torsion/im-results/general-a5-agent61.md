# Universal integral A5 first chromatic group in grading 4v−7

Agent 61, 2026-12-06. Author-level analytic candidate, independent review and novelty gate pending. This extends the complete-graph calculation of A74, [complete-graphs-agent74.md](complete-graphs-agent74.md), blob 3ed7ee7b60516184e75821e5b8edcf5d7cbe9883. It answers the intended wheel/broken-wheel Conjecture 8.7 of Pabiniak–Przytycki–Sazdanović, arXiv:math/0607326v1 §8.2, and independently recovers the formula of Conjecture 8.8 already addressed by A74. Do not count 8.8 twice.

## Theorem

For any finite simple graph G with v vertices, let t(G) count its three-vertex triangles, q(G) count its four-vertex complete subgraphs, and c(G) count unoriented simple cycles of length four, **including** cycles with chords (distinct edge sets counted separately). With A5=Z[x]/(x^5), deg x=1, and the chromatic cohomology convention of the source,
[
H^{1,4v-7}_{A_5}(G) \cong \mathbb Z^{c(G)-q(G)} \oplus (\mathbb Z/5)^{t(G)} \oplus (\mathbb Z/2)^{q(G)}.
]
No connectedness, planarity, or absence of chords is assumed. The free rank is nonnegative, since every K4 contains three four-cycles.

### 1. Integral presentation in the actual cohomological grading

For v≤1 both sides vanish. Otherwise put d=4, δ=dv−j=7. For two distinct edges of a simple graph, the spanning subgraph with those two edges has v−2 components. Thus C^{2,j}=0 because j=4v−7>4(v−2). Hence the actual H^1 in this grading is the cokernel of d^0, not just its torsion.

Use complementary exponents in the tensor factors (deficit 4 minus ordinary x-exponent). A row R_{ij}(b) for an edge ij has outside deficits b_k≥0 (k≠i,j), total ≤3, with merged-factor deficit 3−sum b_k. For every tuple a∈{0,1,2,3,4}^v with sum a=7, the corresponding relation is the sum of R_{ij}(a outside ij) over graph edges with a_i+a_j≥4. Indeed the ordinary exponents multiply to a nonzero monomial exactly when their sum is ≤4, equivalent to this inequality, and all signs from the empty state are +1. Rows corresponding to absent edges are henceforth interpreted as zero. Adding such formal zero generators and unit relations is harmless over Z.

Define support of a row as its two endpoints and the outside vertices with positive deficits. At most five vertices occur. Every support-five row has outside deficits (1,1,1); the column with endpoint deficits (2,2) and these three ones has exactly one qualifying edge, so kills that row integrally. No-max columns (every a_i≤3) have positive deficit at both endpoints of any qualifying edge; hence all their rows have the entire column support. After support-five rows die, no no-max column of larger support contributes. Max columns (one a_i=4) have other deficits totaling three, hence support size at most four. The following exhausts the remaining relations.

### 2. Four-vertex supports, including all missing-edge cases

Fix a four-set Q. Its remaining rows are A_{ij}=R_{ij}(1 at each other vertex), and B_{kl}=R_{ij}(2 at k,1 at l) where {i,j}=Q minus {k,l}. Thus A_{ij}=A_{ji}, while B_{kl} is ordered. Set each A or B to zero when its actual row edge is missing.

The (3,2,1,1), (2,2,2,1), (4,1,1,1) columns respectively give
- R(i,j): A_{ij}+sum_{l∈Q minus {i,j}} B_{jl}=0 for i≠j;
- T(l): sum_{k≠l} B_{kl}=0;
- S(i): sum_{j≠i} A_{ij}=0.

For the third column, all qualifying edges go from the max vertex i to its neighbors; edges outside Q give killed support-five rows. These three types exhaust all positive four-part partitions of seven with parts ≤4.

Write P_j=sum_{i≠j} B_{ji}. The first relation yields B_{ji}=A_{ij}+P_j. Summing over i and using the second type of star equation S(j) gives 2P_j=0. Substituting B into T(l), using S(l), gives sum_{k≠l}P_k=0. Subtract these equations: all P_k coincide; then 3P_j=0, hence P_j=0 over Z (no division). Thus B_{kl}=A_{kl} for every ordered outside pair. Conversely these equations and S imply all R,T, so this is an exact presentation replacement, not merely a necessary condition.

A_{ij} is zero unless both ij and its complementary edge in Q exist. Consequently surviving edges are precisely the union of perfect matchings of G[Q], and the only remaining four-support relations are the unsigned vertex stars. Let p be the number of such perfect matchings, 0≤p≤3.
- p=0 or 1: the group is zero, by the stars.
- p=2: the surviving edges form one C4; the stars give alternating signs around it and a single free generator, with no torsion.
- p=3: G[Q]=K4. Label A_{01}=a,A_{02}=b,A_{03}=c,A_{23}=d,A_{13}=e,A_{12}=f. The first three stars eliminate c=−a−b, f=−a−e, d=a+e−b; the fourth gives 2(e−b)=0. Thus the group is Z²⊕Z/2, by the unimodular substitution e=b+u. Its total edge sum τ_Q=sum_{ij⊂Q} A_{ij}=u, of order two.

In all cases 2τ_Q=0 directly by summing the stars. If Q is not K4, τ_Q=0 (zero or alternating C4). The rank contribution max(p−1,0) equals binom(p,2)−1_{p=3}, because two distinct perfect matchings give exactly one four-cycle and every four-cycle decomposes into two opposite-edge matchings. Therefore all four-support groups together give the proposed free rank and order-two factors, provided the subsequent relations do not couple them further.

### 3. Triple supports: exact decomposition with external four-support terms

Fix a triple T={i,j,k}. Let X_i,Y_i,Z_i denote the row whose opposite edge is jk, and outside deficit at i is 3,2,1 respectively. If jk is absent all three are zero. The no-max patterns (3,2,2) and (3,3,1) give
X_i=−Y_j−Y_k and Z_i=2Y_i+Y_j+Y_k.
Conversely these equations imply all no-max relations. If an opposite edge is absent, its row-zero relations reduce to Y_i=0 and Y_i+Y_j+Y_k=0. Thus on an incomplete triple we impose Ysum=0 and Y_i=0 for each missing opposite edge; no such relations on a full triangle.

The max pattern (4,2,1), with 4 at i, gives Z_k+Y_j+S_i(T)=0, or
H_i=Y_i+2Y_j+2Y_k+S_i(T)=0,
where
S_i(T)=sum_{l outside T} A_{jk}^{T∪{l}}.
Indeed any edge from i to an outside vertex l has row B_{jk}, which has already become A_{jk}; if il is absent that A is zero by complementary-edge support. Interchanging 2 and 1 gives exactly the same H_i after reduction. Every max column of triple support has this form.

On each Q=T∪{l}, summing A within T gives τ_Q because the deleted star at l is zero. Therefore sum_{i∈T} S_i=sum_{Q⊃T}τ_Q, whose double vanishes. If T is incomplete, no containing Q can be K4, so sum S_i=0. Also S_i=0 if jk is missing.

For a full triangle, subtract H_i−H_j: Y_i−S_i=Y_j−S_j. Introduce U_T=Y_i−S_i. Substitution into each H gives 5U_T+2sum S_i=0, exactly 5U_T=0 by the existing four-support relations. Conversely these reduced equations imply each H_i. The change of presentation is unimodular (eliminate Y_j,Y_k via differences with coefficient 1 and replace Y_i by U_T+S_i). Hence every full triangle contributes an independent Z/5 and no new relation on four-supports.

For an incomplete triple, H_i=2Ysum−Y_i+S_i, so Y_i=S_i because Ysum=0. Conversely these identities imply Ysum=0, the missing-row conditions, and all H_i by the already-established sum S_i=0 and S_i=0 at missing edges. Thus eliminate every Y_i integrally, leaving no generator or relation on four-supports. In particular there is no need to divide by 2, 3 or 5 in a possibly torsion-containing group.

### 4. Pair supports: no further coupling

The only remaining possible columns have deficits (4,3) on two vertices i,j. With max at i the column is the support-two row for ij (if present) plus sum_{k outside ij} X_j^{ijk}; with max at j it is the same row plus sum X_i. All absent-edge rows have already been interpreted as zero.

If ij is present, eliminate the support-two row using one column. The difference is sum_k(X_j−X_i)=0. Since X_j−X_i=Y_j−Y_i=S_j−S_i on **both** complete and incomplete triples, group contributions by four-sets Q={i,j,k,l}. The result on each Q is
(A_{ik}+A_{il})−(A_{jk}+A_{jl})=0,
the difference of the i and j stars after cancelling A_{ij}. Thus the pair difference is redundant.

If ij is absent, there is no support-two row and both column sums must vanish separately. Every triple containing i,j is incomplete, so Ysum=0 and X_i=Y_i=S_i, X_j=Y_j=S_j. Grouping by Q gives A_{ik}+A_{il}=0 and A_{jk}+A_{jl}=0 separately by the corresponding stars, since A_{ij}=0. Both column sums are redundant. This missing-pair case is essential to the arbitrary-graph extension.

There are no other columns: no-max support two cannot total seven, support one impossible, and the earlier partitions covered every possible support. We have performed reversible integer presentation reductions at every step. Thus the full group is the direct sum of the four-support groups and one Z/5 for each triangle. QED.

## 5. Original 8.7 and the indexing issue

Primary preprint: Pabiniak, Przytycki, Sazdanović, arXiv:math/0607326v1, printed p.34, §8.2, Conj.8.7. Its section heading is the grading j=4v−7. The displayed wheel conjecture uses j=4n−3 and its counts use n as rim length; earlier in §8.1 W_n was defined with n total vertices. The formula is consistent when n denotes rim vertices, v=n+1. If n literally means total vertices, j=4n−3 exceeds the maximum first-cochain degree 4(n−1), so all three displayed positive groups are false in that interpretation. We give both exact interpretations rather than silently fix the notation. The final journal text remains inaccessible and may already fix this issue.

For a wheel with rim length n≥5, there are n triangles and n four-cycles, and no K4. Each four-cycle uses the hub and a two-edge path along the rim. Removing one outer/rim edge loses one triangle and two four-cycles. Removing one inner/spoke edge loses two triangles and the two four-cycles in which it was a hub edge. No additional cycles can be created by deletion. Thus the intended three groups are, respectively:
- wheel: Z^n ⊕ (Z/5)^n;
- deleted rim edge: Z^(n−2) ⊕ (Z/5)^(n−1);
- deleted spoke: Z^(n−2) ⊕ (Z/5)^(n−2).

These are precisely the three general formulas. Small rims are also covered without extrapolation: rim 3 full is K4, Z²⊕(Z/5)^4⊕Z/2; either deletion is K4−e, Z⊕(Z/5)^2. Rim 4 full is Z^5⊕(Z/5)^4 (one additional rim cycle); outer deletion Z²⊕(Z/5)^3; inner deletion Z³⊕(Z/5)^2 (the rim cycle remains). These computed values are stated in the actual grading 4v−7, not as claims about a journal footnote.

For complete G=K_v, c=3 binom(v,4), q=binom(v,4), t=binom(v,3), recovering Conj.8.8. This independently derives its formula but shares the A74 local complete-graph method, so this author-level extension is not a second nonauthor vote on the A74 manuscript.

## 6. Reproduction and formal scope

- [Direct Smith check](../sims/check_general_a5_agent61.py), based on A74's direct complementary matrix checker, builds the actual degree-specific cokernel, uses unit-pivot integer row/column elimination and exact SymPy Smith normal form. It does not assume the support reduction. PASS locally for all 1,099 labelled simple graphs on 1–5 vertices, 30 seeded random graphs each on 6,7,8 vertices (seed 61187), and all three wheel variants on rim lengths 3–9 (21 cases). An attempted larger batch timed out; no claim of completion for it. Coprime 2 and 5 factors combine as 10 in Smith invariants.
- [Lean four-support equivalence](../sims/A5LocalAgent61.lean): actual integer coefficient vectors of length 18 (six A, twelve B), explicit division-free relation combinations and both directions of membership equivalence in an arbitrary additive relation lattice, with arbitrary missing-A and missing-B predicates. D_certificate [propext]; four_support_exact [propext, Quot.sound].
- [Lean triple coupling equivalence](../sims/A5CouplingAgent61.lean): arbitrary integer coefficient vectors and arbitrary additive relation lattice. Full-triangle exact equivalence conditional only on the already-imposed doubled external sum relation; incomplete-triangle equivalence under the corresponding zero sums. Both theorem axiom reports [propext, Quot.sound]. Lean 4.36.0-rc2; no sorry, native_decide, or extra axioms.

The Lean proofs are exact integral algebra sublemmas of this manuscript, not a fully mechanized graph/cohomology theorem. The exhaustive presentation and grading bridge above are analytic and still need independent review. The primary preprint full text was checked (PDF page-image retrieval and final journal full text unsuccessful); bounded prior search found the original and no matching general A5 all-graph theorem. This is not a definitive novelty determination. Request two distinct nonauthor reviews and final source/priority/count gate before any verified-original increment.
