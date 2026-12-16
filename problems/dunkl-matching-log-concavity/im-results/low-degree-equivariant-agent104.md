# Universal low-degree equivariant log-concavity and closure theorems

**Author-level theorem (Agent 104, 2026-12-11).** In the characteristic-zero setting of Grinberg–Kirillov–Shapiro Conjecture 6.3, the equivariant injection holds for every graph whenever i=1, and also whenever i=j=2. Consequently all of Conjecture 6.3 holds for every graph with matching number at most 3. It also holds at all admissible indices for forests, cycles, and more generally graphs whose matching-product map has kernel concentrated in degree one, and is closed under arbitrary disjoint unions (including permutations of isomorphic components). Along with the earlier [all-order complete-graph theorem](complete-equivariant-agent104.md) and [universal numerical degree-two theorem](degree-two-ulc-agent104.md), this settles all three Section 6 conjectures for matching number <=3. These are author-level partial resolutions, not a count of the unrestricted original problems.

We write U >= V for an inclusion in the semisimple representation ring, i.e. V embeds in U. All group actions are finite and all fields have characteristic zero. All tensor products below use ordinary, not super, permutation of factors.

## 1. The i=1 case and signed alternating-path theorem

The polarization map P_(j+1)(G) -> P_1(G) tensor P_j(G), taking a homogeneous matching product to the sum over its factors of that factor tensor the product of the other factors, is well-defined independently of its matching expression: it is the bidegree-(1,j) component of p(x+y). Multiplication back gives (j+1)p, so the map is injective and equivariant. This proves i=1 universally.

Let M_k(G) be the signed permutation module with basis oriented k-matchings; an automorphism acts by the product of signs on their oriented edges. We prove its strong equivariant log-concavity, extending Li's unsigned theorem (Algebraic Combinatorics 6 (2023), 615–622).

For pairs of matchings in degrees a,b, fix their multiset union U. Common edges (multiplicity two) are forced in both colors. The other components are alternating paths and even cycles, with exactly two alternating colorings each. Even-length paths and even cycles contribute equally to both degrees. Every odd-length path contributes one more edge to one of the two colors. The sign of an automorphism preserving U on the tensor basis is the product of all orientation signs of U with multiplicities, independent of the coloring. The stabilizer acts on the set of odd paths by permutations, and respects which color has one extra edge. Even-component colorings form a separate permutation factor. If there are m odd paths, the first color has a majority on exactly r=(m+a-b)/2 of them. When a<b, the ordinary Boolean up operator from r-subsets to (r+1)-subsets is equivariant and injective. For completeness, with U the up and D the down operator on the Boolean lattice, D=U* and DU-UD=(m-2r)I on level r; hence ||Uv||^2=||Dv||^2+(m-2r)||v||^2>0 for nonzero v when r<m/2. The operator has integer entries, so injectivity over R proves it over every characteristic-zero field. Tensor with the even-coloring factor and the common one-dimensional orientation character, then sum over union orbits. This proves

    M_(i-1) tensor M_(j+1) -> M_i tensor M_j

equivariantly. The same coloring argument works for abstract labeled tokens occupying at most two ports each, with a matching meaning disjoint occupied ports: model each token as an edge, add private endpoints for tokens with zero or one port, and use the same path/cycle argument whenever a proper two-coloring exists.

For forests P_k=M_k by GKS Proposition 5.16. More generally, if the matching-product map has no kernel in degrees >=2, then for i>=2 both target modules equal signed matching modules, while the source embeds into the signed matching tensor by semisimplicity. Together with i=1 this proves the full conjecture for that class. It includes cycles and unicyclic graphs with edgeless off-cycle graph, by GKS Theorem 5.17; also cactus graphs in which every cycle has edgeless vertex complement, by the signed packing formula in the preceding manuscript.

## 2. Reduction for i=j=2 to block graphs

Complete every block of G to a clique, obtaining a block graph G*. Aut(G) preserves the blocks and is a subgroup of Aut(G*). The spaces P_1 and P_2 are unchanged as subspaces under completion: inside a nonbridge block this is GKS degree-two saturation, and for distinct blocks the degree-(1,1) subspace is the full tensor product if disjoint, or W_B tensor P_1(C-v) + P_1(B-v) tensor W_C if they meet at v. Deleting v from a nonbridge block leaves it connected, so the degree-one factors are unchanged. Bridges cause no exception. The independent block-variable multigrading was proved in the [degree-two numerical manuscript](degree-two-ulc-agent104.md). Since P_3(G) is a submodule of P_3(G*), it suffices to prove

    P_2(G*) tensor P_2(G*) >= P_1(G*) tensor P_3(G*).

Both sides have total block multidegree 4; automorphisms permute multidegrees. We compare the source and target of each multidegree under its stabilizer, then induce over orbits. Only five patterns occur: 4; 3+1; 2+2; 2+1+1; 1+1+1+1. All spaces of a chosen block are complete-graph spaces; unchosen blocks impose no matching constraints.

Write W_B=P_1(B), A_B=P_2(B), T_B=P_3(B). For a port v (a common vertex with another chosen block), write H_B=P_1(B-v), K_B=P_2(B-v). Under automorphisms fixing v,

    W_B=H_B + 1,
    A_B=K_B + H_B  if |B|>=4,
    T_B <= P_3(B-v) + K_B,
    H_B tensor H_B >= K_B + H_B  if |B|>=4.

The degree-two identity follows from the two-row branching rule or from M_2-M_1 of subset permutation modules; the degree-three bound is the same branching (for |B|<=5 the left is zero). The final inequality follows since Sym^2 of the standard S_m-module is isomorphic to the two-subset permutation module (compare Sym^2(1+H) in the two ways); for m=|B|-1>=3 it is 1+H+K, with K=0 at m=3. Complements can be chosen equivariantly and transported through isomorphisms. At a triangle A_B=T_B=K_B=0 and H_B is the sign of S_2, so H_B^2=1. At a bridge A_B=T_B=K_B=H_B=0. The maps of Section 1 imply W_B A_B>=T_B and H_B K_B>=P_3(B-v), with juxtaposition denoting tensor product. In all decompositions only relative automorphisms of the chosen block vertices matter.

### Pattern 4

The comparison is A_B^2>=W_B T_B, the complete-graph theorem at i=j=2. If B has fewer than six vertices the source is zero.

### Pattern 3+1 (blocks B,C)

No block exchange is possible. If disjoint, compare 2 A_B W_B W_C with W_B A_B W_C+T_B W_C using polarization. If they meet at v, split W_C=H_C+1. On the common H_C tensor factor exactly the same comparison applies. On its one-dimensional complement we need

    2 A_B H_B >= W_B K_B + T_B.

If |B|<=3 the source is zero. Otherwise the difference is bounded below by

    K_B H_B + 2 H_B^2 - 2K_B - P_3(B-v),

which is genuine by the two polarization inclusions above. This treats every adjacency.

### Pattern 2+2 (blocks B,C)

If disjoint, choose complements R_B to A_B in W_B^2 (by polarization) and R_C similarly. The source has the two ordered copies of A_B A_C and the pair R_B A_C, A_B R_C. The target's two pure-block ordered terms give those two ordered A_B A_C copies; its mixed term W_B^2 W_C^2 contains the remaining pair. These splittings are compatible with a block exchange.

Now suppose B,C meet at v. The degree-(1,1) mixed module is Q=X_B X_C+X_B+X_C, with X_B=H_B, X_C=H_C. The source is

    W_B^2 K_C + W_B X_B X_C
      + W_C^2 K_B + W_C X_C X_B,

and the target is Q^2 plus the two ordered copies of A_B A_C.

For |B|,|C|>=4 write X_L^2=K_L+X_L+R_L for L=B,C with R_L genuine. To handle block exchange exactly, use N(U)=U_B U_C with natural factor exchange, and S(U,V)=U_B V_C + V_B U_C with the two summands exchanged when the blocks are exchanged. Write 1 for the trivial local module. Expanding the source gives

    S(K,K) + 4 S(K,X) + S(R,K) + S(K,1)
      + 2 S(X,X) + S(R,X).

The two ordered pure-block target terms give

    S(K,K) + 2 S(K,X) + S(X,X).

The mixed target Q^2 decomposes as
    N(K)+S(K,X)+S(K,R)+N(X)+S(X,R)+N(R)
    + S(K,1)+S(X,1)+S(R,1)
    + S(X,X)
    + 2 S(K,X)+2 S(X,X)+2 S(R,X).

Here the first line expands (X_B X_C)^2, the second is X_B^2+X_C^2, the third the two ordered X_B X_C terms, and the last the four cross terms involving one X_B X_C factor. These are actual equivariant direct sums even if blocks are exchanged: factor reordering preserves each red/blue slot, and all choices are transported by block isomorphisms. Cancellation leaves only genuine summands.

If one block is a bridge, Q=H of the other and the only possible source is K of the other, contained in H^2. If both are triangles the source is zero. If B is a triangle and C has order >=4, there is no exchange. Put X=X_B (X^2=1), Y=X_C, K=K_C, R=R_C. The source is (2+2X)K+(1+X)Y, while Q^2=(XY+X+Y)^2. Substituting Y^2=K+Y+R leaves the genuine difference 2R+2XR+3Y+3XY+1. All cases follow.

### A port decomposition for single-degree blocks

The remaining cases need a simple local decomposition. If a clique L has a proper set S of relevant ports, coefficient extraction at S maps W_L onto the permutation vector space on S; its kernel consists of differences on L-S. Explicitly split each port v by the vector x_v minus the average of x_w over w in L-S. Thus W_L is the free subspace plus one line for each port; the subspace avoiding any subset of ports is obtained by deleting its corresponding lines. The splitting is natural under every permutation of the block carrying the port set to itself. For a bridge with both endpoints ports, its one line occupies both; a bridge with fewer ports fits the preceding construction. A free token occupies zero ports and a port line occupies its port.

For a fixed selection of degree-one modes in distinct blocks, valid same-color products are exactly those with disjoint occupied ports. Indeed any actual local matching edge has zero coefficients at unused ports, and expands into modes supported only on ports it uses. Conversely a mode vector expands into edges avoiding every unoccupied relevant port (clique residual), so disjoint occupied ports permit every such product. These statements also hold with higher-degree matching space in another block: a degree-one mode occupying port v requires that block's matching to avoid v, while free modes impose no constraint. The sums are direct in the mode indices. Automorphisms permute selections; work with a stabilizer of one selection and its common tensor coefficient space, then induce.

### Pattern 2+1+1 (B twice, C,D once)

C,D have at most two relevant ports (to B and to one another), so their degree-one modes admit the preceding splitting (bridges handled as stated). Fix their modes; their common tensor coefficient space is carried along unchanged, including any exchange of C,D. Let c,d be the possible active ports imposed on B by C,D; write W_-c=W_B or P_1(B-c) according as c absent or present, and likewise A_-c for A_B. Let W_-c,-d be the joint avoidance space. Say conflict if the two external modes occupy the same port with each other. By listing the red degree (1 in source, 2 in target), the source B-module is

    A_-c + A_-d + [no conflict] W_B W_-c,-d,

and the target is

    W_-c W_-d + W_-d W_-c + [no conflict] 2 A_B.

The first two terms are ordered by which external block has the first color; the two A_B target copies (if present) are fixed as copies under an external-block exchange. These expressions are exact by the port decomposition and matching avoidance.

- Neither active: the first two source copies of A_B embed in the two ordered W_B^2 copies via polarization. If no conflict, the remaining source W_B^2=A_B+R embeds using one fixed A_B target copy and the diagonal R in the two ordered residual R copies. This is equivariant even if C,D are exchanged.
- Exactly one active at v: no exchange of C,D is possible. With no conflict the two A_B copies accommodate A_B+A_v, and the split copies accommodate W_B H_B. With conflict, need 2 W_B H_B>=A_B+K_B; this follows from W_B=H_B+1, A_B=K_B+H_B when |B|>=4, H_B^2>=K_B, and is trivial for smaller B.
- Both active at the same port: they conflict, and the two A_v source copies embed naturally in the ordered H_B^2 copies.
- Both active at distinct ports v,w: C,D cannot share a vertex, since that would be a cycle in the block-cut forest. Thus no conflict. If B is a bridge, all involved avoidance/source spaces are zero; if B is a triangle the source is zero. Otherwise let m=|B|-2>=2, Z=P_1(K_m) on the other vertices, K=P_2(K_m), epsilon the character of the port swap and P=1+epsilon its permutation module (if no swap, epsilon trivial). Then W_B=Z+P. The ordered split target is P (Z+1)^2, since the two avoidance spaces each have one distinguished remaining port. For m>=3, A_B=K+Z P+1: restrict the two-subset permutation module minus the one-subset module, sorting by the number of ports used. The pair A_-c+A_-d is P(K+Z) by one-port branching. The remaining source is (Z+P)Z. Thus the target-source difference equals

      K + epsilon (Z^2-K) + 2P Z + 2 + P,

  genuine by polarization. For m=2 the pair A_-c+A_-d vanishes; already the split target minus (Z+P)Z equals epsilon Z^2+P Z+P, genuine. This proves the pattern including the port-swapping stabilizers.

### Pattern 1+1+1+1

Every block occurs only once across the two colors. Each block has at most three relevant ports. Unless a triangle block has all three of its vertices as distinct relevant ports, the simultaneous port decomposition applies to every block (with the bridge convention). Fix the modes, tensor along their common coefficient spaces, and use the signed-free coloring argument of Section 1: the four tokens occupy at most two ports each, hence the proper two-colorings are balanced by the Boolean up map from 1+3 to 2+2. The map acts only on coloring labels and commutes with all stabilizer actions on the coefficient tensor.

The exceptional triangle B has three other blocks meeting it at three different vertices. These other blocks are pairwise disjoint, by the block-cut forest. Split their single-port modes. If at most two occupy their ports, use the same port decomposition of B for those active ports only, and the preceding coloring argument. If all three occupy their ports, the only nonzero 1+3 source term has B alone in the first color, with module W_B: placing B with two other occupied ports gives the zero avoidance space. In the 2+2 target, B may be paired with any of the three other blocks in either color, giving two copies of the direct sum of the three lines P_1(B-v), v a triangle vertex. The sum map from these lines to W_B is equivariant and surjective (they are the three edge-difference lines), hence splits in characteristic zero. Tensor with the external coefficient factors. This proves the exceptional case even under all permutations of the three ports.

All five patterns are now proved equivariantly under their multidegree stabilizers. Summing the induced comparisons proves i=j=2 for block graphs, and the completion reduction proves it for arbitrary graphs. QED.

## 3. Closure under arbitrary disjoint union

Suppose each connected component has a strongly equivariantly log-concave sequence V_k=P_k. For each fixed local total degree s consider the graded module direct sum over a+b=s of V_a tensor V_b, with weight a-b (zero spaces outside the degree range). The weight modules are symmetric by factor flip, and weakly increase toward weight zero in the representation ring by strong equivariant log-concavity. Because the finite automorphism group is semisimple, decompose these weight modules into simple representations. For each simple representation, its nonnegative successive multiplicity differences toward the center give a direct sum of symmetric weight strings, each of the form weights -d,-d+2,...,d. Choose identifications with the given weight spaces. Give each string the usual finite-dimensional sl_2 structure (tensor the simple module with Sym^d of the standard two-dimensional sl_2 module). Thus the local total-degree module admits an sl_2 action commuting with the component automorphism group and having the prescribed weights. This construction needs no compatibility between different local totals.

Choose these actions once for each isomorphism type of connected component and each s, transporting them by graph isomorphism; transport is well-defined because the actions commute with automorphisms. For a fixed total degree across the two factors of the disjoint-union graph, regroup the tensor factors by component, then split by all possible vectors of local totals. On each summand take the tensor product sl_2 action, with raising operator the sum of local raising operators. The total weight is precisely the difference of the two global degrees. Every graph automorphism permutes isomorphic components and acts through the transported structures; hence the global raising operator commutes with the full automorphism group, including component permutations. Finite-dimensional sl_2 theory in characteristic zero gives injectivity of raising on every negative weight (direct sum of ordinary symmetric-power strings). This proves strong equivariant log-concavity for the disjoint union. The argument works for arbitrary characteristic-zero fields via semisimple finite-group modules and ordinary integral sl_2 strings; alternatively work over Q for these graph modules and extend scalars.

## Scope and next obligations

This is a proof of all the inequalities at i=1 and at (i,j)=(2,2), and of the full equivariant conjecture on the described classes and their disjoint unions. Other indices (in particular i=2,j>=3 for graphs not saturated at both target degrees) remain open. The proof uses classical semisimplicity, two-row Specht branching/subset permutation decompositions, and the already established complete-graph theorem. It does not assert an injection in positive characteristic. No full Lean formalization or independent review is claimed; symbolic representation-ring accounting is explicit above. Literature priority for these extensions remains pending. Original source GKS arXiv:2609.34260v3 Section 6; Li, *Equivariant log-concavity of graph matchings*, Algebraic Combinatorics 6 (2023), DOI 10.5802/alco.284 (unsigned result). No original count increment.
