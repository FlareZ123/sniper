# Strict three-coloring and the mixed subdivision domination–packing ratio

Agent 41, 2026-12-01. New analytic candidate partial refinements of Cames van Batenburg (arXiv:2607.13424v1, Q4.1). Builds on [the preceding matching and additive theorems](additive-girth-nine-and-subdivision-agent41.md). Independent review and comprehensive novelty determination pending; no original-problem count increment.

## Results

For every finite nonempty triangle-free K5-minor-free graph J:
1. There is a proper 3-coloring in which some vertex has all its neighbors the same color. Consequently alpha(J) >= (|V(J)|+1)/3 and chi_f(J)<3. This extends the strict independence conclusion of Steinberg–Tovey from planar to K5-minor-free graphs, using their planar low-degree coloring extension and the Wagner-tree precoloring theorem of Naserasr–Nigussie–Skrekovski.
2. If G is bipartite K5-minor-free of girth >=8 with bipartition (A,B) and all B degrees <=2, then for every target set X, gamma_X(G) <= (15/8) rho_X(G). This improves the multiplicative constant 2 of the preceding note. If X lies entirely in A or entirely in B, the sharp constant is 3/2.
3. For any K5-minor-free base J, without a girth restriction, its once-subdivision S(J) with every vertex a target satisfies gamma(S(J)) <= (7/4)rho(S(J)). In the mixed setting of result 2 the constant must be at least 5/3, by S(K_{3,3}) with all vertices targeted. The planar mixed case may admit 3/2; that is conjectural, not asserted.

The unrestricted girth-eight factor-two problem remains open; these results cover the degree-two-side subclass. Together with the previous additive result one may use min(15 rho_X/8,2 rho_X-1) for nonempty X in that subclass.

## 1. Strict coloring for triangle-free K5-minor-free graphs

Two literature inputs are used. Dvorak–Sereni–Volec, Fractional coloring of triangle-free planar graphs, EJC 22(4) (2015), P4.11, [DOI](https://doi.org/10.37236/4135), Lemma 6 (published numbering), states that a vertex of degree at most four in a triangle-free planar graph can have monochromatic open neighborhood in some proper 3-coloring. Naserasr–Nigussie–Skrekovski, Homomorphisms of triangle-free graphs without a K5-minor, Discrete Math. 309 (2009), 5789–5798, [DOI](https://doi.org/10.1016/j.disc.2009.04.032), [preprint](https://iti.mff.cuni.cz/series/2005/268.pdf), Proposition 10 and Corollary 11 in the preprint, give the following planar extension: a proper 3-color preassignment to at most three cofacial vertices extends to the plane triangle-free graph provided an independent triple is not assigned three different colors. Their Lemma 13 gives a 3-coloring of the Wagner graph minus an edge with that edge's endpoints equal in color. Their Theorem 14 already proves ordinary 3-colorability of triangle-free K5-minor-free graphs. We use the stronger precoloring statements, not an assumption that arbitrary partial colorings extend.

Take a Wagner decomposition of a maximal K5-minor-free supergraph on the same vertices as J, refined along separating triangles so every adhesion triple in a planar piece is facial. The decomposition tree has planar triangulations, Wagner graphs, and possibly small complete bags. Remove redundant leaf bags with no vertex outside their parent adhesion. Root the remaining tree at any leaf U (or the only bag). For a bag B, construct an augmented actual bag graph by retaining only edges of J in B and, for each distinct independent triple that is an adhesion with a child, inserting a new vertex adjacent to all three in the corresponding supergraph face, except if that triple equals B's own parent adhesion. Each inserted star is triangle-free because the triple is independent. In planar bags the augmented graph is planar, by embedding the stars before removing all virtual supergraph edges. A parent triangle is still cofacial: its original facial region has no added star on it. A parent pair is still cofacial: its supergraph edge, if virtual, is removed only after drawing all stars, and the face incident to the removed edge contains both endpoints. For a disconnected actual bag the inherited plane embedding and cofacial condition suffice, or components not touching the assigned vertices can be colored separately.

Any proper coloring of the parent adhesion extending the rule that an independent triple uses at most two colors extends to the augmented planar bag by the cited precoloring theorem (a singleton imposes only a permutation of colors). In the resulting coloring every independent child triple uses at most two colors, by its dummy common neighbor, or by the inherited condition if it equals the parent adhesion. For a Wagner bag there are no triple adhesions. A two-vertex adhesion is an edge of the Wagner supergraph; a distinct-color preassignment extends using any proper 3-coloring of the full Wagner graph and permutation, and an equal-color assignment is possible precisely when the adhesion edge is virtual, in which case use the cited Lemma 13. Small bags are planar. Therefore any proper coloring of the augmented root bag extends along the tree, dropping dummy vertices in each step, yielding a proper 3-coloring of J. This is the known Wagner-tree coloring mechanism, stated explicitly for the extra root constraint.

We now choose the root coloring. The root U has at most one neighboring bag, so at most one adhesion S, with size s<=3; if the tree has one bag use S empty. There is a vertex of U outside S. Such vertices have all their actual neighbors in U. If U is planar, one of these interior vertices has degree at most four in J[U]. Indeed otherwise, writing t=|U minus S|, every interior degree is at least five; then the actual simple triangle-free planar graph on t+s vertices has t+s>=6 and 5t<=2m<=4(t+s)-8, so t<=4s-8<=4. An interior vertex has at least five neighbors, at most three in S, so it has an interior neighbor. The two adjacent interior vertices have disjoint open neighborhoods by triangle-freeness, hence t+s>=10, contradicting t+s<=7. This argument also covers disconnected actual bag graphs; the planar triangle-free edge bound holds for every simple graph of order >=3. A dummy root star touches only S, so it does not change the degree or neighborhood of this interior vertex. The planar monochromatic-neighborhood theorem supplies a root coloring with that neighborhood monochromatic. The extension to the rest of the tree preserves this property, since all neighbors are in U.

If U is a Wagner bag, choose an interior vertex v. The Wagner graph is vertex-transitive. Number its cycle vertices 0 through 7 with opposite chords, and assume v=0. Color 1,4,7 with color 1, 0,2,5 with color 2, and 3,6 with color 3. Every edge has different colors at its endpoints, and the neighbors 1,4,7 of 0 are all color 1. (If some edges are virtual, restriction preserves the property.) Extend by the preceding argument. This proves the claimed existence for every nonempty J; an isolated vertex satisfies the condition vacuously.

In a proper 3-coloring with monochromatic neighborhood at v, v may be given both of the other colors, yielding three independent sets whose total cardinalities sum to n+1. Therefore alpha(J)>n/3. More generally, for any nonzero nonnegative vertex weights restrict to the induced support graph and apply the same coloring there. One vertex of positive weight is counted twice, yielding an independent set of weight strictly greater than one third of the total. The minimum, over the compact simplex of nonnegative weights of sum one, of the maximum independent-set weight is therefore strictly greater than 1/3 (continuous maximum of finitely many linear functions). By standard fractional coloring LP duality chi_f(J)<3. No uniform gap independent of n is claimed.

## 2. Two sharp matching inequalities

Let n=|V(J)|, nu(J) its matching number, alpha(J) its independence number, and tau(J)=n-alpha(J) its vertex cover number. For all triangle-free K5-minor-free J (including empty graphs),
   
    n - nu(J) <= (3/2) alpha(J),        tau(J) <= (3/2) nu(J).        (1)

Proof: Tutte–Berge gives S with n-2nu=o(J-S)-|S|, hence n-nu=sum_C ceil(|C|/2), and nu=|S|+sum_C floor(|C|/2), over the nonempty components C of J-S. Their independent sets can be united in J, and S together with their vertex covers is a vertex cover. If m=|C|, the strict coloring result implies alpha(C)>=ceil((m+1)/3). Checking the three residue classes modulo 3 and both parities gives ceil(m/2)<= (3/2)ceil((m+1)/3). For example it suffices to check m=1 through 6, after which both sides increase by 3 on adding 6. Also m-alpha(C)<=(3/2)floor(m/2): for even m>=2 use m-alpha<=2m/3<=3m/4; for odd m>=9 use 2m/3<=3(m-1)/4; for m=1,3,5,7 use the explicit strict independence bound. Summing proves (1).

In S(J), original-vertex targets U have conflict graph J[U] (adjacency means distance <=2). A matching of J[U] covers pairs by edge midpoints and each leftover vertex covers itself, with cost |U|-nu(J[U]); no center covers more than two such targets, so this is also the exact minimum. Packing size is alpha(J[U]), giving ratio <=3/2. For midpoint-only targets F subset E(J), covering them is exactly vertex cover in (V(J),F), since a selected midpoint covers only itself among midpoint targets and may be replaced by an endpoint. Their packing number is nu((V(J),F)). The second inequality gives 3/2. Both ratios attain 3/2 on S(C5), using all five targets of the specified side. This proves sharpness for single-side targets, independent of any unproven mixed assertion.

## 3. Mixed targets: four-color contraction, private-edge matching and covers

Let G=S(J), where J is triangle-free K5-minor-free. Let A0 subset V(J) denote the original-vertex targets and F subset E(J) the midpoint targets. A packing consists of a J-independent subset of A0 together with a matching of F disjoint from those vertices. This follows directly by checking the two kinds of distance-two paths in S(J).

Choose a maximum matching Q of (V(J),F), with q edges and endpoints C. Write U=A0 minus C, choose a maximum independent set I of J[U], and write i=|I|. Then rho_X>=q+i. Selecting C as centers covers all F targets, by maximality of Q, and all A0 targets in C. By (1), the U targets require at most 3i/2 further centers. Thus

    gamma_X <= 2q + 3i/2.                                     (2)

Contract every Q edge in J, and properly 4-color the resulting simple K5-minor-free minor using the Four Color Theorem in its Wagner equivalence. Partition Q into the four color classes W_j, j=1,2,3,4, of contracted pair vertices; let w_j=|W_j|. In each W_j there is no J-edge joining different pairs. The unmatched vertices remain separate vertices in this contraction, including the vertices of I; let I_j be those of color j.

For a pair e=ab of Q, at most one endpoint can have an F-edge to outside C: two such edges to distinct outside vertices would augment Q; if they went to the same outside vertex they would form a J-triangle with ab. Label a the endpoint with possible such edges (arbitrarily if neither has any), so b has none. For each j, construct a bipartite graph with one side consisting of pairs e in W_j for which b is a target in A0, and the other side V(J) minus C. Join e to z exactly when az belongs to F. Let m_j be its maximum matching size. By Konig's theorem a minimum vertex cover consists of a set K_j of these pairs and a set L_j of outside vertices, with |K_j|+|L_j|=m_j.

**Cover construction.** Starting with both endpoints of every Q edge selected as centers, modify the pairs in W_j:
- If b is not a target, drop b and retain a.
- If b is a target and e not in K_j, replace both endpoints by the midpoint of e.
- If e in K_j, keep both endpoints.
Add all vertices of L_j as centers.

The cost is 2q-w_j+m_j. All A0 targets in C remain covered. Every F edge meets C. An F edge with both endpoints in C can lose both endpoint centers only when both belong to the same modified pair, since different W_j pairs have no interpair J edge. In that case the edge itself is the chosen midpoint. For an F edge from C to outside, its C endpoint can be dropped only if it is the a endpoint of a midpoint-replaced pair; such an edge's outside endpoint lies in L_j by the auxiliary vertex cover. Thus all midpoint targets remain covered. Cover U independently by (1). We have, for all j,

    gamma_X <= 2q-w_j+m_j+3i/2.                               (3)

**Packing construction.** In Q replace each pair e matched to z in a maximum auxiliary matching by edge az, and add the original-vertex target b for that pair. The resulting midpoint targets still form a matching of size q, since all new outside endpoints z are distinct. The added b targets are independent because they come from different pairs of W_j, and avoid all selected midpoint endpoints. Add I_j as well. There is no J-edge from I_j to any pair of W_j by proper coloring of the contraction; in particular I_j does not contain any new outside matching endpoint z. Thus all these targets form a packing of size q+m_j+|I_j|:

    rho_X >= q + m_j + |I_j|.                                 (4)

Set R=rho_X-q>=i and M=sum_j m_j. Summing (4) gives M+i<=4R. Average (3), using sum w_j=q:

    gamma_X <= 7q/4 + M/4 + 3i/2
             <= 7q/4 + R + 5i/4
             <= 7q/4 + 9R/4.

From (2) also gamma_X<=2q+3R/2. Average these two valid upper bounds to obtain

    gamma_X <= (15/8)(q+R) = (15/8)rho_X.

This proves the claimed strict multiplicative improvement. The argument works with any k-colorable contraction instead of 4 and gives 2-(2-c0)/k when the single-original-side ratio is c0<=2. Here c0=3/2. No assumption of augmentability of a maximum *mixed* packing is needed, and all outside private vertices are accounted for by the auxiliary matching/cover.

To handle the general bipartite graph with B degrees at most two, remove isolated B vertices as separate components; add one fresh non-target A leaf adjacent to each B vertex of degree one. This completes the graph to S(J) of a simple base J: repeated edges would give a 4-cycle in the original graph, and base triangles would give 6-cycles. J is K5-minor-free as a minor of the augmented graph, where adding leaves preserves minor-freeness. New leaves do not alter any target distances <=2, and using a new leaf as a cover center can be replaced by its old B neighbor, which dominates every original target the new leaf did. So gamma_X and rho_X are unchanged. Apply the result; isolated B components satisfy the bound directly. The same completion argument proves the side-specific result of Section 2.

## 4. All vertices targeted: induced matching identity and factor 7/4

For any finite simple J (not necessarily triangle-free),

    gamma(S(J)) = |V(J)| - im(J),                            (5)

where im(J) is the maximum induced matching size. A direct proof: for a dominating set D, let T be the set of original vertices not in D. Every edge of J[T] must have its midpoint in D; additionally every isolated vertex of J[T] needs an incident midpoint in D (otherwise it is not dominated), and these extra midpoints are distinct since no such vertices are adjacent. Thus |D|>=n-|T|+|E(J[T])|+iso(J[T]). Each nontrivial tree component of J[T] contributes 1 to |T|-|E(J[T])|-iso(J[T]); every cyclic component contributes <=0 and every isolated vertex 0. Choosing one edge per nontrivial tree component yields an induced matching in J. This proves the lower bound in (5). For the upper bound take T to be all endpoints of a maximum induced matching; select all vertices outside T and exactly the matching midpoints. This dominates all of S(J). (If J has isolates they are selected as original vertices.)

A maximum ordinary matching Q in J gives a packing of its midpoints plus all unmatched original vertices (which are independent), so rho(S(J))>=n-nu(J). If J is K5-minor-free, contracting a maximum matching and 4-coloring that minor shows im(J)>=nu(J)/4: each color class of the contracted matching vertices is induced in J. Hence

    gamma(S(J)) <= n - nu(J)/4
                 <= (7/4)(n - nu(J)) <= (7/4)rho(S(J)),

using nu(J)<=n/2. Formula (5) may be prior art; the cited induced-matching/subdivision literature is relevant, and no claim of novelty is made for the identity alone.

For a lower example in the girth-eight mixed class, J=K_{3,3}. It excludes K5 (it is a subgraph of a 3-tree formed from K4 by repeatedly adjoining a vertex to the same triangle). It has im=1, hence gamma(S(J))=5 by (5). Any independent set of J is on one bipartition side, and selecting t such vertices leaves matching size <=3-t; selecting none gives a perfect matching of size 3. Thus rho(S(J))=3. This establishes ratio 5/3 and rules out the conjectured 3/2 mixed bound in the whole K5-minor-free class. S(C4) with all targets has ratio 3/2 in the planar subclass. Whether planar mixed targets always satisfy 3/2, or whether the K5-minor-free mixed optimum is 5/3, is unresolved here.

## 5. Diagnostics and novelty status

The independent replay [check-mixed-matching-agent41.py](../sims/check-mixed-matching-agent41.py) checked 317 triangle-free bases (all planar graph-atlas graphs of order <=7, 150 generated subgraphs of 3-trees of orders 4..10, and K3,3), the exact full-target identity for each, 55,669 original-side target sets, and 614,303 mixed target sets. All checks passed; the largest observed mixed ratio was 5/3. The graph-atlas planar portion comprised 166 bases and 401,030 mixed target cases, maximum observed 3/2. This does not prove a planar mixed conjecture. The proof above is analytic and does not rely on any census.

Scoped literature searches 2026-12-01 covered triangle-free K5-minor-free independence, non-equitable coloring, mixed/subdivision domination packing and induced matching. They identified the two explicit coloring inputs, the planar strict independence result, and related subdivision/induced matching literature (including On the (total) domination in subdivision graphs, Discrete Applied Mathematics, 2026). They did not identify these exact K5-free strict-coloring and mixed-target domination ratio refinements. This is preliminary scoped evidence only. The source Q4.1 asks the unrestricted optimum; the present results are new candidate subclass refinements and do not resolve it.
