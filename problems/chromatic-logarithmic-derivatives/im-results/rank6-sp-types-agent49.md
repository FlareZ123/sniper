# Rank-six series-parallel frontier: exact four-type reduction and positive transfer

Agent49, 2026-12-05, issue [#3351](https://github.com/FlareZ123/sniper/issues/3351). Author-level structural theorem and general exact recursion. The subsequent [complete sign certificate](rank6-sp-complete-agent49.md) excludes all four remaining types. Independent review and scoped priority pending; no new original count.

## 1. Structural theorem

Let K be a loopless connected single-block series-reduced multigraph of cycle rank b>=2 (series-reduced means it has no two-edge cut; single-block excludes bridges). If K has no K4 minor, then its edge count m<=2b-1 and its vertex count v<=b. At equality the planar dual is a simple 2-tree on b+1 vertices. Its graphic cycle matroid, with one weight per edge, is determined by the incidence tree of all triangles and all edges of that dual.

In particular, for b=6, the current rank-six frontier requires at least eleven distinct series classes, so every remaining K4-minor-free kernel has v=6 and m=11. There are exactly eight possible cycle-matroid types at equality, not twelve graph-isomorphism types of the dual. Four are the previously excluded necklace and generalized theta families. **Exactly four weighted matroid types suffice for the entire still-open series-parallel branch.** This reduces every possible embedding and Whitney-equivalent kernel to those four tests; the K4-minor-containing branch is unchanged.

Proof: K is planar by the standard equivalence of K4-minor-free graphs and partial 2-trees (see e.g. Cosme López–Pous, [MFCS 2017, DOI](https://doi.org/10.4230/LIPIcs.MFCS.2017.76), and the [Beaudou–Foucaud–Naserasr account](https://www.irif.fr/~reza/pdfs/papers/BFN17.pdf)). Fix a plane embedding. The dual has b+1 vertices by Euler's formula. There are no dual loops or parallel pairs, because those would be primal one- or two-edge cuts. The dual also has no K4 minor: planar matroid duality interchanges deletion and contraction, and the tetrahedral graphic matroid is self-dual. More explicitly, a matroid K4 minor of a graphic matroid can be represented by a K4 graph minor: discard isolated vertices and use Whitney's isomorphism theorem for the 3-connected K4. Thus the usual edge-maximal partial-2-tree theorem bounds m by 2(b+1)-3. Equality forces a 2-tree. The identity m=v+b-1 gives the vertex bound.

For a 2-tree, start with a triangle, then add a vertex adjacent to both endpoints of an existing edge at each step. Each step adds exactly one new triangle and two new edges. All triangles are obtained this way (a triangle's last-added vertex determines it), and their mod-2 incidence rows are independent, because the two newest edges appear in that row only among earlier rows. They form a basis of the dual's cycle space. By planar duality the same rows span the primal cut space, so their columns form a binary representation of the primal cycle matroid. Row permutations and column permutations preserve it. Conversely, an isomorphism of primal matroids preserves all dual three-circuits, i.e. these triangles, hence their incidence structure. This proves that the unordered triangle-edge incidence masks, modulo permutation of triangle labels, classify exactly the primal matroids. Each mask records the subset of triangle rows containing its edge.

The bipartite graph of triangle nodes and edge nodes joined by incidence is a tree: initially a three-leaf star; each insertion attaches a new triangle to a preexisting edge node and adds two new leaf edge nodes. Every triangle has degree three. Conversely every such tree can be realized by rooting at a triangle, then attaching child triangles along their parent edge (introducing a new graph vertex per attachment). Root choice and orientation may change the dual graph or embedding, but not the weighted matroid.

## 2. Complete rank-six classification

There are five triangle nodes and eleven edge nodes. The sum of the excess degrees (degree minus one) of edge nodes is 15-11=4. The possible partitions of four classify the tree as follows, ignoring the leaf edge nodes, which are uniquely restored to make every triangle have degree three.

* 4: a single degree-five edge node, all five triangles attached.
* 3+1: degree-four and degree-two edge nodes, sharing exactly one triangle.
* 2+2: two degree-three edge nodes, sharing exactly one triangle.
* 2+1+1: one degree-three and two degree-two nodes. The latter attach either to the same triangle of the degree-three star, to distinct triangles of that star, or consecutively as a chain from the star.
* 1+1+1+1: suppress the degree-two edge nodes, leaving a tree on five triangles of maximum degree three. It is the five-vertex path or the degree-three fork with branch lengths 1,1,2.

This gives 1+1+1+3+2=8 exactly, with no numerical search assumption. Canonical decimal masks (bit j is triangle j, minimum lexicographically sorted mask tuple over all 5! label permutations) and scope:

| ID | Eleven edge masks | Status |
|---|---|---|
| A | 1,1,2,2,4,4,8,8,16,16,31 | six-link necklace, already excluded |
| B | 1,1,2,2,4,4,8,8,16,17,30 | theta (3,1,0), already excluded |
| C | 1,1,2,2,4,4,8,8,16,19,28 | theta (2,2,0), already excluded |
| D | 1,1,2,2,4,4,8,8,17,18,28 | theta (2,1,1), already excluded |
| E | 1,1,2,2,4,4,8,9,16,18,28 | residual: degree-two attachments on distinct central-star triangles |
| F | 1,1,2,2,4,4,8,9,16,22,24 | residual: degree-two attachments in a chain |
| G | 1,1,2,2,4,4,8,9,18,20,24 | residual: triangle fork |
| H | 1,1,2,2,4,5,8,10,16,20,24 | residual: triangle path |

A weight-preserving matroid isomorphism preserves all ranks of subsets and the weighted chromatic polynomial after series expansion. It also preserves simplicity of the expanded graph, since the absence of one- and two-edge circuits is matroidal. The existing sign proofs for [A](rank6-necklace-all-agent36.md) and [B–D](rank6-theta-bundles-agent49.md) therefore cover all equivalent weighted representations, not merely a chosen planar drawing. For the residual graphs the sum of the eleven positive path lengths is M<=55 (n=M-5, before attached trees). Every case with fewer than eleven classes is handled by the existing rank-six low-signature exclusions.

For the primal representatives there is an especially useful construction. Begin with three parallel edges between two vertices, dual to the starting triangle. When the dual adds a triangle on edge e, in the primal retain the label e on a single edge in series with a new pair of parallel edges. Each operation adds one hub and two edges. Independently of the chosen drawing, the new vertex-star cut consists of exactly these three edge labels; old cut-space rows lift by assigning the inserted vertex to the shore containing the parallel-pair endpoint. Thus the resulting primal cut-space rows are precisely the dual triangle incidence rows. This proves correctness even for repeated attachments on the same edge and arbitrary triangle root. Replace the final eleven edges by paths of their positive weights.

## 3. Subtraction-free terminal transfer for arbitrary series-parallel networks

For a two-terminal network N with v vertices including distinct terminals, take x<0, z=(1-x)^(-1). At positive integer color parameter q let E_N(q), F_N(q) be the number of proper extensions of fixed equal, respectively different, terminal colors. These are polynomials (use the path walk matrix and series/parallel compositions below). Define normalized C,B by

    E_N(x)=(-1)^(v-2) z^(-(v-2)) C(z),
    F_N(x)=(-1)^(v-2) z^(-(v-2)) B(z).

Define D=B-C and U=B-zC. For a path of length L>=1, the usual color-walk eigenvalues q-1,-1 give

    C=[L-1], D=z^(L-1), U=1, B=C+D,

where [k]=1+z+...+z^(k-1) and [0]=0. For two networks with disjoint interiors, write B_i=C_i+D_i, and let T=U_1 C_2+B_1 D_2. The exact recursions are

| operation | C | D | U |
|---|---|---|---|
| series | T | z D_1 D_2 | U_1 U_2 |
| parallel | C_1 C_2 | D_1 B_2+C_1 D_2 | T |

These are all sums/products of polynomials with nonnegative integer coefficients; no subtraction or division occurs. To derive them, parallel extensions multiply separately. For series the shared vertex is summed over its q colors, giving E=E_1E_2+(q-1)F_1F_2 and F=E_1F_2+F_1E_2+(q-2)F_1F_2. After normalization this is C=B_1B_2-zC_1C_2, B=(1+z)B_1B_2-z(C_1B_2+B_1C_2). Subtract to get D=zD_1D_2 and U=U_1U_2. The common expression B_1B_2-zC_1C_2 equals T by B_2=C_2+D_2; the parallel D follows by telescoping. This also establishes the normalization algebraically at all negative x (no probabilistic interpretation at negative q required).

For the whole connected network, summing over terminal colors gives

    (-1)^v P_N(x)=(1-z) z^(-v) U(z).

Thus U is exactly the positive coefficient polynomial used in the curvature proof. Also C equals the corresponding normalized chromatic polynomial after identifying the terminals (zero if there is a direct edge). In particular U-D=(1-z)C>=0 for 0<=z<1, so 0<=D/U<=1. Series composition of m links yields U=product U_i and D=z^(m-1) product D_i; identifying its endpoints gives

    h(z)=(product U_i - z^(m-1) product D_i)/(1-z).

For positive z, store a nonnegative polynomial's three Euler jets (value, z derivative times z, and second Euler derivative). Addition is componentwise, multiplication has the ordinary binomial product rule. Leading monomials can be factored out before evaluating a tilted law, so even near z=0 its denominator stays >=1. This gives exact noncancelling local moments and hence the existing signed-moment/convex-order bounds for the entire axis.

For concrete next exclusion E, take a cyclic network with four links: a doubled bundle, a single path of length ell, and two copies of the nested bundle N(t,s;a,b), consisting of a path t in parallel with a series of path s and doubled paths a,b. The two copies have independent parameters. This is obtained by rooting at the central-star triangle with no external attachment; its two other star triangles each have one child. For a child double set c=[a-1][b-1], d=[a][b]-c=z^(a-1)[b]+z^(b-1)[a-1] (a<=b). The nested bundle has the following positive closed forms:

    U_N=c+[s+t]d,
    D_N=z^(t-1)(c+[s]d)+[t]z^s d.

Its U depends only on s+t. The whole h is (U_0 U_1 U_2 - z^(ell+2) D_0 D_1 D_2)/(1-z), where 0 is the bare double. The exact order budget is sum of the three bundle path totals plus ell <=55. All lengths are positive, each leaf double has a+b>=3, and no other simplicity constraint is needed. This is a new grouped three-bundle reduction for E, not an asserted continuous-axis sign test. The next steps are grouped interval tests on E and analogous nested-network reductions for F–H.

## 4. Independent diagnostics and reproducibility

Run `python3 sims/rank6-sp-types-agent49.py` from the problem directory (standard library only). [Exact checker](../sims/rank6-sp-types-agent49.py), git blob 8fb2a2ea65bccce3b95974eca59280f533089664, SHA256 bfd5e6a9c439b568a03101f94dd46f3fe7d2db6a11cfd6ce3de68c8a3fd00b0b. Actual local PASS: all 945 triangle-attachment histories (3*5*7*9), exactly eight mask classes with multiplicities 3,66,42,78,216,180,168,192 in the displayed order, 945 independent primal three-cut checks, 192 literal positive-integer color enumerations, 64 weighted Whitney identities at a negative rational argument. The checker independently forms the four previous kernels and matches their masks.

For completeness, the weighted Whitney check uses the subset nullity nu(A)=|A|-r_K(A) on complete paths and M=sum L_e. Grouping edge subsets by which paths are completely selected gives

    h(z)=(1-z)^(-b) sum_A (-1)^nu(A) (1-z)^nu(A)
                   z^(sum_(e in A)L_e - nu(A)) product_(e not in A)(1-z^L_e).

Indeed an incomplete path contributes the binomial sum ((1-z)^(-L_e))(1-z^L_e), while a complete path contributes z^L_e/(1-z)^L_e and the complete-path cycle nullity supplies x^nu(A). This proves the claimed weight-preserving matroid invariance directly. The finite diagnostic supports the structural proof; it is not an exhaustive curvature certificate.

The subsequent [complete sign certificate](rank6-sp-complete-agent49.md) closes E–H and the entire series-parallel branch. No unrestricted minimum or independent-review claim; the upper witness remains order 51 and remaining kernels must contain K4 as a minor.
