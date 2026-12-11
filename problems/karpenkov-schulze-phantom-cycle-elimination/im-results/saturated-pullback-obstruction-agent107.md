# A uniform obstruction to pulling back the saturated square cycle ideal

Agent 107, 2026-12-11. Author-level theorem and exact rational witness. Companion to [A64's determinant identity](linear-fibers-flag-cut-agent64.md), [A107's square saturation theorem](saturated-gain-ideal-agent107.md) and [A59's independently developed Li/SCC characterization and square codimension obstruction](saturated-closure-agent59.md). The latter also handles arbitrary A+1 cycle families at the abstract level. The new conclusion here concerns the **geometric pullback of the saturated ideal**, for every connected square fundamental-cycle retention, not just its abstract codimension.

## 1. Statement

There is a generically isostatic simple planar-framework graph G (36 vertices, 69 edges, minimum degree 3) and an explicit rational placement p with every triple bracket nonzero, such that:

* The pure condition of G vanishes at p.
* For every complete phantom H of G and every spanning-tree fundamental-cycle selection obtained by deleting three edges of H while keeping H0 connected, the geometric cycle coefficients at p lie **outside the Zariski closure of the full-support cycle image** of H0.
* If the square abstract matching determinant of H0 is nonzero as a polynomial (in particular for every A64 flag cut), then its saturated image has codimension at least two, and at least one of its required minimal tight determinants is nonzero at p.

Thus even taking the abstract saturation before geometric substitution does not generally recover the pure condition, and this obstruction cannot be removed by choosing a different phantom or a different three-edge cut. This does not contradict A64's affirmative determinant-condition identity, which retains partial-support components. It also does not yet rule out arbitrary smaller or nonfundamental cycle families.

Here and throughout, a planar framework means a bar-and-joint framework in R^2, not a planar embedding.

## 2. Boundary-count lemma for arbitrary dimension

Use A64's notation n, D=n(n+1)/2. A complete phantom of a graph with minimum degree n+1 has regular vertices of degree n+1 and added vertices with three collinear incidences. Tag every regular descendant of v and every added vertex created by splitting such a descendant with v. Every original edge has exactly one cross-tag descendant connection; each tag fiber is connected. A split tagged v increases the number of regular vertices by 1, the number of added vertices by n, and the number of internal edges in the tag fiber by 2n. It changes the total degree sum of the regular descendants of v by n: n selected old incidences become two new regular incidences each, the rest are reattached. Hence the number of splits tagged v in any complete phantom is exactly deg_G(v)-(n+1).

For X a set of original vertices write N_X=|X|, m_X=|E(G[X])|, b_X=|delta_G(X)|, S_X=sum_{v in X}(deg_G(v)-(n+1)). The union T_X of these tags has

    internal phantom edges m_X+2n S_X,
    local amplitude dimension N_X+(2n+1)S_X,
    difference m_X-N_X-S_X = n N_X-m_X-b_X.

In particular, if G[X] is generically isostatic, m_X=n N_X-D, and b_X=D, these counts agree. If no retained-cut deletion occurs internally in T_X, let Z_X consist of all its internal phantom edges. Their endpoint forms live in the local dual space of T_X. Therefore their combined rank is at most |Z_X|. In a square system admitting a transversal basis, the reverse inequality holds for every subset of rows, and Z_X is tight. Distinct disjoint such X give disjoint nonempty tight sets, each containing a distinct minimal tight set. With k pairwise disjoint such X and D cut deletions, at least k-D remain untouched, and the square saturated codimension is at least k-D.

Even when the whole square determinant is identically zero, the following necessary condition for full-support saturation is valid: on each untouched tag union the determinant of its square internal matching system must vanish. Indeed every actual supported solution restricts to a nonzero solution there. This equation is invariant under vertex switching (or changes by a Laurent unit before a basis normalization), so it is a Laurent-polynomial equation in the retained fundamental-cycle coefficients and holds on their Zariski closure. No assumption of generic rank of the whole graph is required.

## 3. Construction and exact nondegeneracy

Let B_0,...,B_5 be disjoint copies of K_{3,3}. Vertices of B_j have integer labels 6j,...,6j+5, with the first three and last three on the two sides. Connect the central block B_0 to each leaf B_j, j=1,...,5, by the three edges

    (i,6j+2i),  i=0,1,2.

This gives N=36 and m=6*9+5*3=69=2N-3, and every vertex has degree >=3. Fix M=1000 and set

    p_t=(t, M t^2 + epsilon_t),
    epsilon_t=1 if t mod 6=5 and floor(t/6) != 1,
    epsilon_t=0 otherwise.

All triple brackets are nonzero: for a<b<c the unperturbed determinant is M(b-a)(c-a)(c-b), of absolute value >=2M. The correction is (b-a)(epsilon_c-epsilon_a)-(c-a)(epsilon_b-epsilon_a), of absolute value <=70. Thus all source non-hypercollinearity conditions and indeed all original triple brackets hold.

The three connections of every leaf have endpoints unperturbed. Their lines, indexed by i=0,1,2, have slopes M(6j+3i) and intercepts -M i(6j+2i). The slopes are distinct and in arithmetic progression; the second finite difference of the intercepts is -4M. The lines are not concurrent, including at infinity. Equivalently their three line wrenches are independent. In explicit wrench coordinates (dx,dy,x*dy-y*dx), the determinant, with rows in increasing i, is

    12 M^2 * (6j)(6j+1)(6j+2).

Each connection row has its nonzero factor dx=6j+i; after factoring these three numbers, the row is (1,M(6j+3i), M i(6j+2i)), whose determinant is 12 M^2. The formula is independent of every perturbation at the last vertex of a block.

## 4. Exactly one singular K_{3,3} block

The unperturbed leaf B_1 has a nonzero internal self-stress. Put alpha=(1,-2,1) and on each edge (6+i,9+k), i,k=0,1,2, put

    s_(6+i,9+k)=alpha_i alpha_k/(3+k-i),

and put zero on all other edges. Because the edge difference on the parabola is (j-i)(1,M(i+j)), and alpha annihilates both constant and consecutive-integer linear functions, every vertex balances exactly. Thus p is on the pure-condition zero locus.

In contrast, every other block has no nonzero internal self-stress. Translate and shear its points affinely to (k,M k^2 + epsilon_k), k=0,...,5, with epsilon_5=1 and others zero; nonsingular affine transformations preserve the stress space. Denote the scaled edge amplitudes by a_{ij}=(j-i)s_{ij} for i=0,1,2 and j=3,4,5. The x and y balances at unperturbed right vertices j=3,4 give sum_i a_{ij}=sum_i i a_{ij}=0, so these columns are u alpha and v alpha. The x balance at each left vertex forces column 5 to be -(u+v)alpha. Its y balance, after cancellation of the parabola part, is

    -(u+v)*(1/5-2/4+1/3)=-(u+v)/30=0.

Consequently u+v=0. The left y equations now give M*((i+3)u+(i+4)v)*alpha_i=-M*u*alpha_i=0. Since all alpha_i are nonzero, u=v=0. Hence each perturbed block is stress-free.

The graph itself is generically isostatic, independently of any combinatorial rigidity theorem: perturb the last vertex of B_1 also. Then each block is stress-free and all cross-wrench determinants remain nonzero. Any self-stress on the entire graph, summed in force and moment over an individual leaf, has zero cross-edge amplitudes by their wrench independence. This reduces to self-stresses on separate blocks, which are all zero. The exhibited placement has full row rank m=2N-3. At p itself B_1 has exactly one stress dimension (the same column argument without epsilon_5 gives column5=-(u+v)alpha, and left y imposes 2u+v=0), but only existence is needed.

## 5. All phantoms and all three-edge deletions

Each leaf has six original vertices, nine internal edges and three external connections. Its total original degree is 21, so exactly S_X=21-3*6=3 elementary splits are tagged to it in any complete planar phantom. Its tag union consequently has 9+4*3=21 internal edges and local amplitude dimension 6+5*3=21. Deleting three edges in the whole phantom can internally hit at most three of the five disjoint leaf tag unions. At least two remain untouched, and at least one untouched leaf B_j has j!=1 and is stress-free at p.

Consider this untouched perturbed leaf's 21-by-21 internal matching system at the actual geometric data. Its kernel is zero. To see this, expand any candidate kernel vector into local edge-end amplitudes (the regular local equilibrium nullspace is one-dimensional and the added scalar-equilibrium nullspace is two-dimensional, with the source/A64 incidence forms). Every vertex of the leaf tag union is balanced; all internal matched edges cancel in total force and moment. Only the three boundary amplitudes remain. Their wrenches are independent, so each boundary amplitude is zero.

Undo the elementary phantom splits within this tag union, treating the boundary edge-end amplitudes as given loads. This uses exactly the local calculation of A64 C3: the two regular-copy vector rows sum to the old equilibrium row, the added scalar rows identify the old amplitude with the sum of the two transferred amplitudes, and the two independent shared original directions uniquely determine the transfers. The operation works with external prescribed amplitudes, zero amplitudes, and no global support hypothesis. Proceed in reverse chronological order for all splits tagged to the leaf. The resulting original internal stress is zero by Section 4, and uniqueness of the reverse transfer reconstruction forces every local phantom amplitude to be zero. Thus the internal matching determinant is nonzero at p, before and after any vertex switching.

By Section 2 that determinant is a necessary vanishing equation on the abstract full-support image closure of any retained square cycle family. The actual cycle coefficient point of p fails it. If the full retained determinant is nonzero as a polynomial, there are at least two disjoint tight sets from the untouched leaves, and the minimal tight factors contained in the stress-free one are all nonzero at p. This proves all claims in Section 1.

## 6. Reproduction and scope

The standard-library Python certificate [phantom_cut107.py](../sims/phantom_cut107.py) checks all 7140 triple brackets, exact five cross-wrench determinants, six internal pinned rigidity minors, the explicit nine-edge stress and exact whole-matrix ranks 68 at p and 69 after the final perturbation. It also checks the tight-set/successor-closure equivalence and sampled generic kernel dimensions on 300 small oriented systems. Those finite tests supplement, rather than replace, the all-order count and exact geometric proof above.

The source question (arXiv:2612.13977v1, p. 28) remains affirmatively answered in the unsaturated determinant sense by A64. This result rules out a stronger universal saturated-pullback interpretation for all square retained fundamental-cycle selections, including choices with non-bracket cut-wrench factors. A59's separate protected-cycle argument covers arbitrary A+1 cycle families at the abstract codimension level. The present proof does not claim that every possible smaller or nonfundamental monomial projection fails geometrically. No new original-problem count; independent review and external novelty assessment pending.
