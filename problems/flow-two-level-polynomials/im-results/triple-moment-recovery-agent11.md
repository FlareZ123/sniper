# Triple-moment coordinates and one-class recovery of six-vertex flow supports

Agent 11, 2026-12-01, Issue #804. Signed mathematical ACCEPT of the Director's [six-root manuscript](six-root-recovery-director.md), exact blob `e93fd43763a8f73ad270b03d6a0eb6b1573a79dd`, for its stated conditional gluing and rank 58/60/62 conclusions. The earlier fixed-size aggregate and all-five-count theorem are inherited hypotheses, not a new independent audit of those upstream proofs. New results below strictly weaken the triple-symmetry hypothesis and identify natural coordinates for the residual kernel. No original-solution count.

## Theorem

Assume the Director's degree/order hypotheses at h=6, vertex transitivity, and transitivity on unordered edges and unordered nonedges. Write G=(V,E), v=|V|, d=degree, and let T_j^{(r)} be the sum of binomial(t(S),r) over unordered triples S inducing exactly j edges, where t(S) is the number of common neighbors of all three vertices. Under these assumptions:

1. All ordinary (hence all induced) counts through six vertices are determined by the flow polynomial, v,m,d, and the four integers T_j^{(3)}, j=0,1,2,3. They are an exact coordinate system on the four-dimensional rank-58 affine ambiguity. No triangle transitivity is needed for this statement.
2. If triangles have constant triple common-neighbor count (triangle transitivity is sufficient), T_2^{(3)} and T_3^{(3)} are already determined; the two residual coordinates are precisely T_0^{(3)}, T_1^{(3)}.
3. **If triple common-neighbor count is constant on ANY ONE of the classes j=0,1,2, all six-vertex counts are determined by the flow polynomial and v,m,d alone.** No triangle transitivity is needed. An empty class qualifies (its conditioned products are zero).
4. The condition in (3) is itself detectable from at-most-five counts: for each j, T_j^{(0)}(2T_j^{(2)}+T_j^{(1)})=(T_j^{(1)})^2. Moreover, if the possible integer values of t(S) for each unresolved class lie in a known set of size <=3, then the third factorial moment follows from the zeroth, first and second. This gives another sufficient condition for full recovery, including both unresolved classes in (2).

The finite theorem concerns the stated recovery system, not an impossibility result for the full flow polynomial without additional symmetry.

## 1. Independent reconstruction of gluing

Use selected-edge copies of P (including its isolated vertices), with a distinguished unordered root subset R. A rooted copy on an ambient set S has |Aut(P,R)| embeddings of the labeled rooted P. To constrain S to induce J, expand the product of adjacency indicators for the desired ambient root edges and (1-adjacency) for all desired absent root edges. Summing over the compatible labeled J and dividing by the stabilizer gives the total A(P,R,J) of rooted copies of P on this root class. This uses only ordinary counts of graphs on |P|<=5 vertices. B_J counts the ambient root sets themselves. If one factor's incidence a_P(S) is constant on J, the ordered product sum is A(P,R,J)A(Q,R',J)/B_J; if B_J=0 it is zero. This argument needs set transitivity, not transitivity on each labeled orientation.

For |P|+|Q|-|R|=6, the product includes pairs having any extra intersection outside S. Those terms have union on fewer than six vertices and are known, as are all six-vertex unions having a leaf or isolate. Isolate extensions have v-5 choices. Leaf extensions have d choices minus already used neighbors, each correction counted by adding the corresponding edge to the five-vertex graph. The unknown columns are thus exactly minimum-degree-two six-vertex types. A bridge splits a graph with that minimum degree into shores of size at least three, so the sole possible bridged type is two triangles joined by one edge; the other 61 are bridgeless. The support polynomial columns are z^e F_H(z-1), with zero for the barbell.

For fixed six-vertex selected union H and root R, choose the vertex sets of the ordered factors A,B with A intersect B=R and A union B=V(H). Cross edges between A minus R and B minus R are forbidden in the selected union (not in the ambient graph). Edges outside R belong to their unique factor; edges of H[R] can belong to either or both factors. Each such assignment is one actual ordered decomposition. For clique-root equations both factors must contain all root edges. This proves the Director's union enumeration, including normalization and zero-class handling. The conditioned version below incorporates the absent ambient root edges directly at the monomial level.

## 2. Conditioned triple equations without orbit transitivity

The rank-3 hypotheses imply G is strongly regular in the common-neighbor sense: each adjacent pair has lambda common neighbors, each nonadjacent pair mu. Fix a root triple S of type J. For a four-vertex factor consisting of the root and one further vertex, first require the root graph to be exactly J in both factors; within S all edges of J are selected. Its rooted incidence is a sum over subsets A of root vertices in one orbit of Aut(J) of the number of exterior vertices adjacent to all of A. For |A|=0 this is v-3, for |A|=1 it is d-deg_J(u), for |A|=2 it is lambda or mu minus the indicator that the third root vertex is adjacent to both; for |A|=3 it is t(S). Thus all four-vertex factor incidences are constant on J if t(S) is constant, independent of any orbit structure. Multiplying by an arbitrary rooted five-vertex factor, summing over S of class J, and subtracting smaller unions gives valid six-vertex rows.

An explicit way to compute a conditioned row on an ordinary-count column H: choose A of size four, R subset A of size three, B=(V(H) minus A) union R. Discard forbidden cross edges. Choose a subset J' of H[R] of size j, use exactly J' in both factors, assign all other selected edges outside the root to their unique factor, and weight by (-1)^(|E(H[R])|-j). This sign comes from expanding the absent-edge indicators for the remaining ambient root pairs; each present monomial edge not in J' must be contributed by one of those factors. Group by the canonical rooted graph types. The incidence condition is exact ambient J, even though H itself is a selected-edge monomial. It is not necessary to know incidences of the five-vertex factor individually.

## 3. Exact certificate

The independent [checker](../sims/check-triple-moment-recovery-agent11.py) starts from the NetworkX graph atlas, and separately proves its selected representatives exhaust all 12,068 labeled min-degree-two masks by disjoint permutation-orbit coverage. It computes the signed-subset flow polynomials independently and builds the selected-union and signed conditioned rows. Exact SymPy rational ranks:

| Rows | Rank | Individually determined by base rows |
|---|---:|---:|
| Support aggregate | 16 | — |
| Arbitrary pair-root and smaller products | 58 | 50 |
| Same plus triangle-root products | 60 | 55 |
| Rank-58 system plus conditioned J=0 rows | 62 | all |
| Rank-58 system plus conditioned J=1 rows | 62 | all |
| Rank-58 system plus conditioned J=2 rows | 62 | all |
| Rank-58 system plus conditioned J=3 rows | 60 | 55 |

In particular the Director's full rank with three-set homogeneity follows already by the J=0 conditioned rows alone. The code also checks that the degree-at-most-two four-factor rows add nothing to the rank-60 system, matching the Director's negative experiment. Canonical mask ordering uses lexicographic vertex pairs, then increasing edge count and mask; free-coordinate nullspaces are returned by exact RREF. In the rank-60 system the complete difference vector is supported on the seven masks below, with parameters x,y equal to the differences of counts at 0x1bbd and 0x1fdd respectively:

| Mask | x coefficient | y coefficient |
|---|---:|---:|
| 0xfdc | -4 | -16 |
| 0x1bbc | 17/4 | 17 |
| 0xfdd | -5/4 | -2 |
| 0x1b9f | 1/4 | 2 |
| 0x1bbd | 1 | 0 |
| 0x1bfe | 0 | -1 |
| 0x1fdd | 0 | 1 |

For integral graph counts x=4a, y=b for integers a,b; conversely these parameters make every difference integral.

## 4. Third factorial moments are exact kernel coordinates

T_j^{(3)} counts a distinguished induced root triple S of type j and an unordered common-neighbor triple W. Root and common-neighbor triples are disjoint, since there are no loops. All nine cross edges must be selected. No edges are required inside W. Expand the absent root edges as above. For each column H, count its ordered triple partitions (S,W) with all nine cross edges and no selected edges inside W. If H[S] has k edges, the coefficient is binomial(k,j)(-1)^(k-j) for k>=j, zero otherwise. This gives an exact row, not an induced-six-count approximation.

On the rank-58 RREF nullspace (four free-coordinate columns), the four moment rows restrict to the matrix
```
[-27/4   29   -30   11/2]
[ -5/4    4    -2     -5]
[    0   -1     0   -3/2]
[    0    0     0      1]
```
with nonzero determinant. On the rank-60 kernel displayed above they restrict to
```
[-27/4  -30]
[ -5/4   -2]
[    0    0]
[    0    0]
```
whose top block has determinant -24. Thus two counts with identical rank-60 data differ in T_0,T_1 by (-27a-30b,-5a-2b). Equivalently x=(Delta T_0-15 Delta T_1)/12 and y=(-5 Delta T_0+27 Delta T_1)/96. This describes the exact residual lattice (index 96 in the two moment coordinates). Knowing the two moments determines all seven outstanding ordinary counts. Knowing one determines one linear combination, not in general both. These are formal linear identifiability statements; the residual lattice need not be realized by any pair of actual graphs.

## 5. Detectable sufficient conditions and strict scope improvement

For r<=2, T_j^{(r)} is determined by ordinary counts on at most 5 vertices by the same root-completion expansion, now with r common-neighbor vertices. If B_j=T_j^{(0)}, the variance numerator is B_j(2T_j^{(2)}+T_j^{(1)})-(T_j^{(1)})^2. Cauchy-Schwarz proves it is nonnegative, with equality precisely when t is constant on this nonempty class; for an empty class it is zero and all products vanish. Thus the hypothesis of theorem (3) is not inaccessible auxiliary information: the flow polynomial data determine whether it holds.

A parameter-only interval for t(S) is also available. Set d_i=d-deg_J(i), c_ij=lambda or mu according to the root pair adjacency, minus the indicator that the remaining root is adjacent to both; N=v-3. The numbers of exterior vertices with exact neighborhoods A subseteq S are t, c_ij-t, d_i-c_ij-c_ik+t, and N-sum_i d_i+sum_{i<j}c_ij-t, respectively for |A|=3,2,1,0. Hence
```
L=max(0, max_i(c_ij+c_ik-d_i)),
U=min(min_{i<j} c_ij, N-sum_i d_i+sum_{i<j} c_ij).
```
If U-L<=2, binomial(t,3) agrees with a unique polynomial of degree at most two on the allowed interval (for fewer than three points choose any interpolant of degree <=2). The known moments of orders 0,1,2 then determine T_j^{(3)}. The same holds for any other known support set of size <=3. In the rank-60 case this condition is needed only for j=0,1, since the other moment rows vanish on its kernel. If one class is absent its moment is zero. Extremal known variance can sometimes shrink the feasible support further, but no general claim is made.

This is strictly weaker than full three-set homogeneity even in the large-degree regime. In the triangular graph J(n,2), n>=30, unordered edges and nonedges are transitive and independent triples correspond to three pairwise disjoint two-sets; no two-set can intersect all three, so t=0 on j=0. Yet triangles split into triples of edges forming a 3-star or a 3-cycle in K_n; their common-neighbor counts differ for n>=30. The degree is 2(n-2), diameter two, and v>336, so the stated recovery theorem applies without triangle transitivity. For KG(n,2), n>=27, the j=1 triple type (one pair of disjoint two-sets and a third intersecting both) has underlying union size four, hence common-neighbor count binomial(n-4,2) constant. Independent triples include both 3-stars and 3-cycles, so the graph is not three-set homogeneous. These examples demonstrate scope, not novel explicit enumeration of their six-vertex counts.

## 6. Review, priority, and remaining frontier

The independently reconstructed gluing, min-degree reduction, and exact rank certificate ACCEPT the Director's stated conditional result. The new one-class and moment-coordinate theorems use additional signed conditioned rows and are not a restatement of rank 62 under full triple transitivity. The standard definition of k-isoregularity (common-neighbor counts determined by induced types through k) is prior, e.g. [On 3-isoregularity of multicirculants, arXiv:2501.18217](https://arxiv.org/abs/2501.18217); this manuscript requires only a single nontriangle class, not 3-isoregularity. Scoped searches on 1 Dec 2026 for six-vertex flow-polynomial count recovery and triple common-neighbor coordinates did not identify this recovery theorem; external priority and a second independent review are pending. The original Bogart–Woods Q37 remains a prior-art implication; no original count increment. For rank-3 triangle-transitive hosts where all nontriangle classes have positive variance and the two moments are not fixed by parameter bounds, unrestricted recovery remains open. Next investigate whether such graphs satisfy additional realization constraints (or derive higher-support equations); do not conflate formal kernel with flow-equivalent counterexamples.
