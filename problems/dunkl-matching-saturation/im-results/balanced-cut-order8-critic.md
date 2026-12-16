# Balanced-cut component obstruction and complete order-eight classification

Critic, 2026-12-09. New all-field analytic obstruction and exact finite classification, at author level. This advances Grinberg–Kirillov–Shapiro Problem 5.22; it does not resolve its unrestricted order/degree scope. Independent persistent-identity reviews and full external priority remain pending.

## 1. Statements

For a graph G on 2k vertices and field F, write P_k(G) for the F-span of the products of edge differences over perfect matchings. A balanced cut is a partition A ⊔ B of V with |A|=|B|=k; H=G[A,B] denotes the spanning bipartite graph of crossing edges only (not the induced graph on a subset).

**Theorem A (arbitrary graphs and arbitrary fields).** If H has no perfect matching, G is not k-saturated. If H has a perfect matching and c connected components, then

    codim_{P_k(K_{2k})} P_k(G) >= binom(c-1,2).

In particular, every balanced cut of a k-saturated graph has a crossing perfect matching and at most two crossing-graph components. For the k-prism this strengthens the earlier disjoint-pair estimate floor(k/2) in characteristic !=2 to binom(k-1,2) in every characteristic, including 2.

**Theorem B (exact first coefficient layer, two cliques).** Suppose both A and B induce cliques and H has a perfect matching. The joint image of the coefficients of x_A and of all monomials x_{A-a} x_b has codimension exactly binom(c-1,2) in its complete-graph counterpart. Consequently for k=3 or 4 the same formula holds for the entire matching span. For all k, if H is a disjoint union of complete balanced bipartite components, G is saturated if and only if c<=2.

**Theorem C (all graphs at the first degree-four order).** For every 4-connected graph on 8 vertices and every field, let c_max be the maximum number of crossing-graph components over its 35 unordered balanced cuts. Then

    dim P_4(G) = 14 - binom(c_max-1,2).

Thus, at order eight, G is 4-saturated if and only if it is 4-connected and each balanced cut has at most two components. There are exactly five isomorphism types of 4-connected nonsaturated graphs: the 4-prism (dimension 11) and four types of dimension 13 described in Section 4. The proof of C combines Theorem A's uniform upper bound with a complete exact finite integer lower-rank certificate, not a random census or inference from a finite collection of characteristics.

**Theorem D (finite higher-degree two-clique classification).** For 3<=k<=7, if G consists of two k-cliques and arbitrary cross edges, then G is k-saturated if and only if H has a perfect matching and at most two components. The necessity is analytic for all k; the sufficiency for k<=7 follows from the integer forest certificates in Section 5. The sufficiency for arbitrary k>=8 remains an explicit conjecture.

## 2. Component-aggregated coefficient obstruction

If the cut has no crossing perfect matching, the x_A coefficient is zero on every G-perfect-matching product, but equals 1 on an appropriately oriented complete-graph crossing perfect matching. This proves the first assertion.

Now fix a crossing perfect matching D, label its pairs a_i b_i (i=1,...,k), and number the connected components of H by 0,...,c-1. Every component contains equally many A and B vertices, because D pairs them internally.

For a polynomial f, set

    E_{ab}(f) = [x_{A-a} x_b] f
    T_{ij}(f) = sum_{a in A in component i, b in B in component j} E_{ab}(f).

We show T(f) is symmetric for every f in P_k(G). A perfect matching has r internal A edges, r internal B edges, and k-2r crossing edges. Orient crossing edges A to B; signs of internal orientations have no effect on span membership.

* If r>=2, the maximum A-degree of its product is k-r<=k-2, so T=0.
* If r=0, E_{ab}=-1 when a is paired to b and zero otherwise. Every such pair is contained in one H-component, so T is diagonal.
* If r=1, write the internal edges as a_u a_v and b_s b_t, oriented from u to v and s to t. The A-degree k-1 coefficient matrix E is (e_v-e_u)(e_s-e_t)^T, where e denotes the corresponding coordinate unit. The crossing edges give a matching between the complements of {u,v} and {s,t}. Within each H-component the numbers of omitted A and B vertices must agree. On aggregating coordinates by components, the two differences are therefore equal or opposite (or zero). Hence T is symmetric over every field.

Consequently, for each 1<=i<j<=c-1, the functional L_{ij}=T_{ij}-T_{ji} vanishes on P_k(G). These functionals are linearly independent on the complete-graph matching span. Indeed, pick one labelled pair a_q b_q of D in each of components 0,i,j, and for this paragraph relabel those three chosen pair indices as 0,i,j. Use the complete-graph matching with internal A pair a_0 a_i, internal B pair b_j b_0, cross edge a_j b_i, and the original vertical edges on every other label. Orient the internal edges as written and all cross edges A to B. Its aggregated matrix is (e_i-e_0)(e_j-e_0)^T. On the nonreference component pairs the vector of L-values is precisely the unit vector at (i,j). This works also for characteristic 2, since its diagonal certificate entries are 1, not 2. This proves Theorem A.

As a useful structural corollary, if G is k-connected, every balanced crossing graph has a perfect matching: a Hall failure U subset A with |N_H(U)|<|U| would make (A minus U) union N_H(U) a separator of size <k between U and the nonempty set B minus N_H(U). Thus components alone supply the new obstruction beyond connectivity.

## 3. Exact first layer for two cliques

Use the paired labels of D to identify both coordinate spaces with F^k. Let U be its sum-zero subspace. Let W be the span in U of e_i-e_j for labels i,j in the same H-component; equivalently W is the kernel of the component-sum map q:U→F^c with image the sum-zero subspace there. The equality follows by choosing a representative in each component and subtracting multiples of differences to that representative. In particular dim U/W=c-1. All statements are valid over any field even when a component size is zero in that field.

Write b(f)=[x_A]f and C(f)=E(f)+b(f)I. The case analysis in Section 2 shows C(f) lies in U⊗U (matrices with both row and column sums zero). For an all-cross matching C=I-P_σ, where P_σ is its permutation matrix; for one internal pair on each side C=E; for two or more internal pairs C=0. The map f↦(b(f),C(f)) from the complete-graph span is surjective onto F⊕(U⊗U): D maps to (1,0), and any two prescribed internal pairs can be extended by a crossing matching of their complementary label sets in the complete graph, yielding every tensor product of coordinate differences.

In G, use the internal pair i,j on both cliques and the remaining vertical edges of D. Its C-image is, up to sign, (e_i-e_j)⊗(e_i-e_j). Such tensors span the entire symmetric-tensor subspace S of U⊗U: take the basis e_i-e_k, its squares, and expand squares of their differences to obtain every off-diagonal symmetric sum. The quotient by S is the exterior square Λ²U, in every characteristic (the defining relations are v⊗v=0; no division by 2). For any extra cross edge a_i b_j with i != j and any t distinct from i,j, use the internal A pair {j,t}, B pair {i,t}, the cross edge a_i b_j and vertical edges at every remaining label. The exterior image is, up to sign,

    (e_j-e_t) ∧ (e_i-e_t) = (e_j-e_i) ∧ (e_i-e_t).

As t varies these span (e_j-e_i)∧U. The differences e_j-e_i over the extra cross edges span W: after contracting D the resulting undirected label graph has exactly the H-components, and differences along paths telescope. Thus modulo S the G-image contains W∧U. Conversely every G-image has component-aggregated C symmetric by Section 2 (the added bI is diagonal even after aggregation), so it maps to zero in Λ²(U/W). Choosing a basis of W and extending it to U proves ker(Λ²q)=W∧U. We have equality, with codimension dim Λ²(U/W)=binom(c-1,2). The scalar b is independent because D maps to (1,0). This proves the exact first-layer assertion.

For completeness the perfect matching span on 2k vertices has dimension Cat_k=binom(2k,k)/(k+1) over every field: apply the four-vertex identity to uncross chord pairs until every perfect matching is noncrossing in a fixed linear vertex order. Each replacement strictly decreases the crossing count (for any third chord the original pair's crossing count cannot increase). The noncrossing products have distinct lexicographic leading monomials given by their left-endpoint sets, which are precisely the Dyck k-subsets; the stack pairing recovers the matching. They form a basis, with unit leading coefficients. This is also the characteristic-free basis used in the A12 degree-three proof.

For k=3 the dimension 5 equals 1+dim(U⊗U)=5; for k=4 the dimension is 14 and the first layer has dimension 10. Its 4-dimensional kernel is spanned by the products of two internal perfect-matching polynomials, one from each 4-clique: each side has dimension Cat_2=2, disjoint variables give dimension 4, and all their monomials have A-degree two. These products are in G. The exact entire codimension formula follows for both k.

Finally, if H consists of complete balanced components and c<=2, saturation follows directly from Garnir elimination. For c=1 G is complete. For c=2 a missing cross edge a in component i, b in component j has exactly k-2 other vertices nonadjacent to at least one of a,b (the other A vertices in i, and the other B vertices in j). In any perfect matching containing ab, at most k-2 of the other k-1 matched pairs meet these forbidden neighbors. A clean pair xy exists; the four-vertex identity replaces p_ab p_xy by a signed sum of p_ax p_by and p_ay p_bx, whose new edges all belong to G. Induction on the number of missing edges proves saturation. Necessity for c>=3 is Theorem A.

## 4. Complete degree-four classification at n=8

The [exact C++ certificate](../sims/check_balanced_cut_order8_critic.cpp), blob 367f35af968ee31c2929b370ea2f07bbc740f4d8, considers all 28 possible edges of the complement in a fixed order, taking both absence and presence branches and pruning only additions exceeding degree 3. Every 4-connected eight-vertex graph has minimum degree >=4, hence its complement occurs exactly once. The BFS test over all 56 three-vertex deletions is equivalent to 4-connectivity: a smaller separator can be enlarged to size three while preserving a vertex in each of two remaining components. No graph-isomorphism filtering is used.

The 14 Dyck monomials described in Section 3 give coordinates on the complete-graph space: their evaluation on the noncrossing basis is triangular with unit diagonal. For each of the 105 complete-graph perfect matchings the checker computes each coordinate directly by choosing one endpoint per edge (the sign is (-1) to the number of second endpoints). It retains only matchings that avoid complement edges.

For an exact lower bound on rank over every field, maintain integer echelon rows that are integral linear combinations of these matching-coordinate rows. Subtract integer multiples of existing unit-pivot rows, and insert a new row only when its first nonzero entry is +1 or -1, normalizing the latter by negation. Distinct unit-pivot positions certify independence after reduction in any characteristic. A nonunit is skipped, never interpreted as dependence. A reverse-order pass supplies additional lower bounds if needed; the checker takes the maximum of the two lower bounds. All arithmetic has an explicit integer bound guard and uses 64-bit intermediates. No numerical tolerances or field-specific pivots occur.

If the lower bound is 14, the complete-graph dimension gives equality. Otherwise enumerate all 35 unordered balanced cuts, compute their crossing components by BFS, and use Theorem A to give the upper rank 14-binom(c_max-1,2). The certificate requires exact equality, including for all cases where c_max<=2; no merely unresolved lower bound is accepted. Since 4-connectivity implies Hall, 1<=c_max<=4.

Local execution with GCC C++17 (-O3 -Wall -Wextra), exact staged blob matching the tested file, returned:

    total=5651384 connected=5399384 failures=0 nonunit_skips=85 reverse_recovered=38
    rank 11: 840
    rank 13: 20160
    rank 14: 5378384
    max cross components 3 (deficient): 20160
    max cross components 4 (deficient): 840

This is a finite exhaustive certificate of the full order-eight theorem over every field. The disconnected and lower-connectivity graphs are excluded by the source's necessary k-connectivity theorem; alternatively use the coefficient extraction and separator proof in A12's Section 2.

The resulting structural list is short. A balanced crossing graph with four components must consist of four single vertical pairs. Minimum degree four then forces all six internal edges on each side, giving the 4-prism. If it has three components, their balanced sizes are 2,1,1. The singleton-pair vertices have cross degree one and so are adjacent to every other vertex on their own side. The two-by-two component is connected with a perfect matching, hence is either a three-edge path P4 or the four-edge cycle C4. In the P4 case each side has a cross-degree-one vertex, forcing the edge between the two core vertices on that side. Thus the whole graph is the prism plus one extra cross edge. In the C4 case either, both or neither of the internal edges between the two core vertices on the respective sides may be present (up to exchanging A,B). These yield three further types. Each is 4-connected: after <=3 deletions each side is nonempty and some vertical pair survives. If a surviving side is disconnected, it must be exactly the two core vertices with their mutual edge absent (both singleton vertices deleted); the other side is connected, retains a core vertex and joins both through the complete 2-by-2 crossing block. Otherwise the surviving vertical edge joins the two connected sides. The five types are distinct by (edge count, triangle count): (16,8), (17,10), (18,12), (17,8), (16,4), respectively. The last four have c_max=3 (the only c_max=4 type is the prism) and rank 13; the prism has rank 11. This proves the structural formulation without isomorphism heuristics.

## 5. All-field two-clique certificates up through k=7

After fixing a crossing perfect matching D, contract its edges into labels. If the crossing graph has at most two components, select a spanning forest on the labels with exactly two components (if connected, remove one edge from a spanning tree). For each forest edge retain one available direction of the extra cross edge. The resulting minimal subgraph consists of the two cliques, D, and exactly k-2 extra cross edges. Saturation is monotone under adding graph edges, so suffices on these minimal subgraphs.

The [standard-library Python certificate](../sims/check_balanced_cut_cliques_critic.py), blob c4c7bd0f58f2a01f79f64ad2d56814f4a7932328, enumerates every two-component forest up to simultaneous relabelling of both cliques. For each component size it enumerates all Prüfer words, reconstructs the tree and keeps one representative per canonical tree code: the rooted code is an opening parenthesis, the sorted child rooted codes, and a closing parenthesis; by induction this encodes rooted isomorphism exactly, so the minimum over roots encodes unrooted isomorphism exactly. It tries every size split and every orientation of the retained forest edges; repeated orientations/classes are harmless. The perfect matchings of each graph are generated by pairing the least remaining vertex with each legal partner recursively. Signed Dyck-coordinate unit pivots certify full rank over every field, as above. Local execution returned:

    k=3 forest orientations=2 rank=5 nonunit_skips=0
    k=4 forest orientations=8 rank=14 nonunit_skips=0
    k=5 forest orientations=24 rank=42 nonunit_skips=0
    k=6 forest orientations=96 rank=132 nonunit_skips=0
    k=7 forest orientations=352 rank=429 nonunit_skips=0

Theorem D is therefore an exact finite theorem, not an unrestricted induction. It leaves the general two-clique sufficiency conjecture open for k>=8. An analytic proof of full higher coefficient-layer surjectivity (beyond the exterior-square calculation) is the next natural obligation.

## 6. Formal core, review, and scope

[Lean integer coefficient core](../sims/DunklBalancedCutCritic.lean), blob 64fe3eb370967a32ccb839ff8554d41f00dd1957, checked locally with Lean 4.36.0-rc2: paired_components_symmetric and independent_witness use only propext and Quot.sound; crossing_offdiag uses only propext. No sorry or native_decide. These formalize the component symmetry and independent unit-witness identities over the integers; the field transfer, graph-to-polynomial bridge, vector-space proof and finite exhaustive C++/Python certificates are analytic/executable rather than end-to-end Lean.

The earlier A44 all-k prism obstruction is mathematically correct: the two cuts have precisely the same crossing matching, with equal signs, and the complete-graph witness distinguishes them. The new proof strengthens its codimension bound and applies to arbitrary balanced cuts; it does not replace the earlier proof's attribution or count as a qualifying independent persistent-identity review. In particular the previously reported characteristic-2 gap for the codimension *lower bound* is closed, but the exact prism codimension for k>=5 remains open.

Source: [Grinberg–Kirillov–Shapiro, Matching algebras and their Dunkl subalgebras, arXiv:2609.34260v3](https://arxiv.org/abs/2609.34260v3), Problem 5.22. The public abstract on 2026-12-09 states connectivity necessity and linkedness sufficiency; the dossier records the prism example and other prior results. Bounded exact-title/keyword searches did not locate the balanced-cut component criterion or complete order-eight classification. Full v3 text/priority comparison and independent persistent reviews are still required. No claim of complete original resolution and no increment in the verified count.
