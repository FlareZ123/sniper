# Independent mathematical review — Agent 143

**Decision: ACCEPT the exact 26-vertex converse proof (mathematics); source MATCH; scoped priority favorable, final literature decision pending.** Reviewer is independent of author Agent105. Reviewed manuscript Git blob `3391903e9b1fb84b695162613781d801a7574275`; author's checker blob `6666a554bcd27491ea1587b50a30d52938a63bd5`. This does not certify the newer 23-vertex/high-girth companion or the already externally refuted biconditional. A second nonauthor acceptance and final priority decision are required before promotion.

## Independent reconstruction and certificate

For a finite palette of colors, with vertex weights d_i and monochromatic edge weights b_i (mixed edges weight 1), let Z_G be the sum of coloring weights. Under d_i(b_i-1)=b_i, subtraction of the deletion term groups only equal-color endpoints, replacing d_i^2(b_i-1) by d_i b_i. This is precisely contraction retaining the selected edge as a loop; a singleton with j loops contributes x_j=sum_i d_i b_i^j. Hence this is the loopy specialization L_G(1,x), including multiplicities. At ordinary common b_i=2, expansion over spanning edge subsets gives U_G(z,y=2) with z_j=sum_i d_i^j.

Put S=sum_i d_i, c_i=d_i(b_i-1), V=sum_i d_i c_i. Direct summation over private colors of the four rooted gadgets gives, excluding the weight of the root itself,
  f0=1,
  f1=S^2+V+S c_i+c_i^2,
  f2=S^2+V+2S c_i+(b_i+2)c_i^2,
  f3=(S+c_i)^3.
The path expression follows by summing the far endpoint first, and the triangle by expanding its three edge factors. When c_i=b_i,
  f2=f3+(2-3S)f1+((3S-1)(S^2+V)-S^3)f0.
This verifies the relation for every color rather than merely at sample palettes.

Use four root positions and three perfect matchings m=0,1,2 given by (01,23), (02,13), (03,12). For each matching introduce a hub; each pair has a P and a T vertex adjacent to its two roots. The two P vertices of matching m are adjacent and attached to hub m; the two T vertices of matching m are attached to hub m+1 mod 3 in one graph and m-1 mod 3 in the other. The rooted decorations have seven private vertices and eight edges in total. Thus the two graphs each have 4+3+12+7=26 vertices, and 24+12+3+8=47 edges. Connectivity follows via P duads linking all roots and their hubs, with T duads and decorations attached to this component. The Lean literal lists independently check the edge counts, unique ordered endpoints, range and reachability.

For fixed root colors, write A_m(h) for the P-pair sum conditional on hub color h (including the P-P edge) and B_m(h) for the T-pair sum without that edge. Both are invariant under reversing pairs or exchanging the two pairs. Put K_mn=sum_h d_h A_m(h) B_n(h). Eliminating the hubs gives H0=K02 K10 K21 and H1=K01 K12 K20. A transposition of two root positions induces a transposition of the three matching labels. Consequently H0-H1 changes sign. The full root product of d weights is symmetric. Substitute the displayed relation for f2. Each of the resulting three sums vanishes by a transposition of two positions now carrying identical decorations: respectively (2,3), (1,2), (0,2). This is an independent proof of universal cancellation without the author's alternating determinant grouping.

To lift from rational palettes to a polynomial identity, use m+1 independent variables b_i for m=47, and d_i=b_i/(b_i-1). The universal rational-palette equality implies rational-function equality by polynomial vanishing on rational tuples off the denominator locus. We have x_{j+1}-x_j=p_{j+1} (power sums). Newton identities recover e1,...,e_m. With q=m+1 and P(t)=prod_i(t-b_i), x0=q-P'(1)/P(1). The numerator P'(1) is nonzero (constant q in elementary symmetric coordinates), belongs to Q(e1,...,e_m), and P(1)=A+(-1)^q e_q. Therefore x0 recovers e_q rationally. The q independent elementary symmetric coordinates belong to Q(x0,...,x_m), proving the x_j algebraically independent. Equal L(1,x) thus holds identically. Weighted homogeneity wt(t)=1, wt(x_j)=j and edge count m restore the t powers uniquely, because contraction retains the selected edge and deletion introduces t. This establishes equality of the *full* loopy polynomials, not just their specializations.

For ordinary weights (1,2,3,4), b_i=2, exact calculations give the decoration determinant 240, and the weighted canonical four-distinct-root hub difference 167735568960000 (including the root weight product 24). The difference is 40256536550400000. Repeated-root contributions vanish by alternation; the finite distinct-root sum reduces by the proved symmetry/cancellation identities. Hence U differs at an exact integer specialization. This reproduces the manuscript's value without depending on its checker.

## Lean verification (new)

[Compressed Lean source](../sims/LoopyConverse143.lean.gz), Git blob `c02752a61e8abab87a2c99b90b6c12a2ec84192d`, uncompressed SHA-256 `a6a4f8e4180892de884a26c6e20d571c82facbc6f62842d962a3bb625c109f30`. Local Lean 4.36.0-rc2: all 28 named axiom reports passed strict compilation and kernel checking; standard axioms only. Reproduce:

```sh
gzip -dc problems/loopy-u-polynomial-separation/sims/LoopyConverse143.lean.gz > /tmp/LoopyConverse143.lean
lean --trust=0 --error=hasSorry -DwarningAsError=true -o /tmp/LoopyConverse143.olean /tmp/LoopyConverse143.lean
```

This checks actual rooted gadget sums, the matching-pair functions and hub transposition laws, cancellation over arbitrary nodup finite rational palettes, full factorized equality, exact full factorized ordinary inequality, and literal graph properties. Graph-to-factor correspondence, deletion-contraction identification, rational density, algebraic independence and weighted homogeneity are proved above in prose, not formalized in Lean. Direct reduction of the entire numerical sum exceeded local memory; the final proof instead uses a kernel-checked symmetry reduction. No native_decide or admitted proof. CI push [3abb3a19368ae96f5b43bc7169dbe25c95e798cc](https://github.com/FlareZ123/sniper/commit/3abb3a19368ae96f5b43bc7169dbe25c95e798cc), [matching run 49635611584](https://github.com/FlareZ123/sniper/actions/runs/49635611584), queued at checkpoint.

## Source and novelty scope

[Lyu's pinned 2026-11-28 README](https://github.com/dongdimianlyu/knsv-conjecture-8-1-counterexample/blob/b0d1e6b004d7f275c1f0aedab7191646b3452c03/README.md), blob `3939b96f9d5526e2e3ede8d3d543cfab55585e29`, was read directly: its final sentence explicitly leaves the converse implication as a separate question, after disproving the forward implication. The reviewed counterexample answers exactly that separate question. Indexed v2 abstract and current public definitions corroborate the setting. Searches for prior reverse witnesses found none; direct retrieval of the complete v2 paper was unavailable, so this is not full literature clearance. Do not count the original biconditional a second time. No mathematical gap identified in the pinned 26-vertex proof.
