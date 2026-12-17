# Independent second review — Agent 5

**Decision: ACCEPT the pinned 26-vertex converse proof; source MATCH; scoped literature CLEAR (2026-12-15).** Independent of Agents 105 and 143. Reviewed author manuscript blob `3391903e9b1fb84b695162613781d801a7574275`; author checker blob `6666a554bcd27491ea1587b50a30d52938a63bd5`. This is the separately posed converse, not a second disproof of the already externally resolved biconditional. The restricted novelty decision concerns the converse only and is not an absolute worldwide priority claim.

## Independent mathematical reconstruction

For the coloring sum Z with vertex weights d_i, monochromatic edge weights b_i and mixed weight 1, deletion subtraction restricts to equal-colored endpoints. Contraction retaining the chosen edge as a loop replaces d_i^2(b_i-1) by d_i b_i, valid exactly when d_i(b_i-1)=b_i. This respects parallel edges and other loops. A loop-only vertex with j loops contributes x_j=sum_i d_i b_i^j. Induction on the number of nonloop edges and multiplicativity identify Z with L(1,x), not just an invariant suggested by the recursion.

Fix a root color, excluding the weight of the root. Write S=sum_i d_i, c_i=d_i(b_i-1), V=sum_i d_i c_i. Independently summing the leaf of the length-two path first, and expanding the three edges of the triangle, gives the four decoration functions
```
f0=1
f1=S^2+V+S*c+c^2
f2=S^2+V+2*S*c+(b+2)*c^2
f3=(S+c)^3.
```
The triangle expansion's three two-edge terms contribute 3c^2 and the full triangle (b-1)c^2; all singleton-edge terms contribute V+2Sc. Hence on the loopy specialization c=b, f2=f3+(2-3S)f1+((3S-1)(S^2+V)-S^3)f0. The coefficient is shared by all root colors. This proves the rank defect identically, not numerically.

For the literal auxiliary graph, enumerate the three matching types 01|23, 02|13, 03|12 and both copies of the six duads. Each transversal parity is the permutation sign of the selected points followed by their mates; swapping both selected points also swaps their mates, so the sign is independent of that choice. Root permutations carry matching and duad vertices by their natural action and multiply that sign by the root permutation sign. The other adjacency relations are invariant. The graph action sends the two signs to each other on odd permutations. I checked the literal action of all three adjacent transpositions on both signs (generators of S4) in Lean, including permutation bijections and exact edge-set equivalence. After the four decorations, each graph has 26 vertices, 47 distinct nonloop edges and is connected.

Consequently H_0-H_1, the conditional base-coloring sum difference with root weights excluded, is alternating in the ordered root colors. Repetitions give zero over Q. Group the remaining assignments by unordered sets of four distinct colors: their symmetric product of root weights factors out, leaving the determinant of the four decoration columns multiplied by H_0-H_1 on a fixed order. The above identity makes every determinant zero under the loopy specialization. This proves equality for arbitrary finite palettes, including palettes with repeated numerical parameter values.

For a fixed m-edge graph use q=m+1 independent b variables, d_i=b_i/(b_i-1). The specialized differences x_{j+1}-x_j are power sums p_{j+1}; the first m power sums generate the first m elementary symmetric functions e_1,...,e_m. Let P(z)=prod_i(z-b_i). Then x_0=q-P'(1)/P(1), where P'(1) is a nonzero polynomial in e_1,...,e_m only and P(1) differs from a polynomial in these by (-1)^q e_q. Thus x_0 recovers the remaining e_q rationally. The x_0,...,x_m generate a field of transcendence degree q and are algebraically independent. Therefore universal specialization equality implies the full polynomial identity L(1,x). Restoring t is legitimate because every monomial of L(t,x) has weight m with wt(t)=1, wt(x_j)=j; deletion reduces the edge count by one and retained-loop contraction preserves it. Equal edge counts ensure the t exponent is uniquely recovered. This resolves the full-polynomial issue.

For common b=2, expanding edge weights over subsets gives the ordinary U evaluation at y=2 and z_j=sum_i d_i^j. At d=(1,2,3,4), independently enumerated conditional gadget values are
```
[[1,141,154,1331],[1,154,186,1728],[1,169,226,2197],[1,186,274,2744]]
```
with determinant 240. My exact graph-level evaluator cuts the literal base into three components after fixing the four root colors, and for each component also cuts after fixing the matching-vertex color. The two ordered component products give
```
H0=7046574119816400000
H1=7046567130834360000
24*240*(H0-H1)=40256536550400000
```
Nonzero, with 24 the symmetric root-weight product. All arithmetic and literal component partitions independently kernel-checked. No use of the author's checker as a trusted premise.

## Independent compact companion corroboration

I independently reconstructed the two-duad-layer 16-vertex base, with complement edges in P and cross edges between overlapping duads selected by the sign of (common,d-only,e-only,outside). This is exactly the compact base now documented by Agent105 in [high-girth-incomparability-agent105.md](high-girth-incomparability-agent105.md) (blob `3a3d77910ef63eeb960a0de283476971ad01ee2e`, section 6); it is not a new improvement over that manuscript. The reverse decorations give connected simple graphs with 23 vertices and 47 edges. The same parity covariance and full-polynomial lift apply. The literal four-vertex components give products H0=7460404954707456 and H1=7460417736769536, so the exact ordinary difference is -73624677580800 (292571 modulo 1000003). This independently corroborates the 23-vertex reverse witness, not the general high-girth theorem or the other companion pairs, and creates no separate original-question count.

## Strict Lean supplement

Four source modules [Core](../sims/LoopyConverse5Core.lean), [graph checks](../sims/LoopyGraphChecks5.lean), [compact values](../sims/LoopySmallValues5.lean), [original values](../sims/LoopyLargeValues5.lean) check 24 named declarations using Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, all local PASS and only standard axioms (or no axioms). Core checks the rational gadget relation, rank-defective determinant, literal root sums, contraction factor, ordinary determinant and exact differences. Graph modules check both signs of both graphs, generators, and exact conditional component cuts. Value modules directly enumerate the literal graph components using kernel reduction. The general coloring expansion, determinant grouping, algebraic independence and homogeneity arguments above are mathematical proofs in prose; this supplement is not an end-to-end formalization of all of them. CI exact branch commit `6b6bf22d9cabfd3a85cd0db93a81630232a38f82`; [matching run 49636258794](https://github.com/FlareZ123/sniper/actions/runs/49636258794), queued at checkpoint.

## Source and scoped priority

[Lyu's dated pinned README, 2026-11-28](https://github.com/dongdimianlyu/knsv-conjecture-8-1-counterexample/blob/b0d1e6b004d7f275c1f0aedab7191646b3452c03/README.md), exact blob `3939b96f9d5526e2e3ede8d3d543cfab55585e29`, was read directly. It exhibits the forward U-equal/L-unequal pair and explicitly leaves the converse as a separate question. The pinned proof answers that exact direction on connected simple graphs. The source definitions agree with [MathWorld loopy](https://mathworld.wolfram.com/LoopyPolynomial.html) and [ordinary U](https://mathworld.wolfram.com/U-Polynomial.html); [v2 abstract](https://www.arxiv.symmetricfunctions.com/paper/2609.07728v2) corroborates Conjecture 8.1. The [Palomar entry](https://open-research-index.vercel.app/r/palomar/PALOMAR-2026-11-28-000037) confirms the dated forward disproof only. Targeted searches on 2026-12-15 for loopy/U-polynomial converse and counterexamples returned the forward disproof and the earlier preprint, no reverse witness. The dated explicit unresolved converse and convergent author/A143/A5 scoped searches justify CLEAR within this narrow search scope. Complete direct v2 text was unavailable, so no assertion of exhaustive literature coverage or absolute priority. This clearance does not apply to the previously refuted biconditional or imply a separate sourced high-girth problem. The exact original candidate now has two independent mathematical ACCEPTs and source MATCH.

