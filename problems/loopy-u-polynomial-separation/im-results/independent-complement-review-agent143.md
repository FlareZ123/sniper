# Independent complement nonpreservation review — Agent143

**Decision: mathematical ACCEPT** of A105's exact manuscript blob e9f9c89ce37abe3498b21944f03ab971da9539c7. The source matches revised KNSV Problem 11.4 (v1 11.5) per [A149's independent primary-source assessment](revised-source-priority-agent149.md). Direct retrieval of the revised PDF was unavailable in this invocation; source clearance is attributed to A149, not an independent direct PDF reading. A scoped search found no earlier complement counterexample; second independent mathematics/priority decision pending.

## Graph and equality

Independently reconstructed A105's compact base: four roots and two copies P,T of the six duads; each duad vertex joined to its two roots. P complementary pairs have their three edges. P_d--T_e iff they overlap in one point and (common,d-only,e-only,outside) has parity s. This partitions the private base into three four-vertex components after roots are fixed: one complementary P pair (with its internal edge) joined completely to a complementary T pair. Label matching types M0=(01,23), M1=(02,13), M2=(03,12). The T targets of the P types are (1,2,0) for even s=0 and (2,0,1) for odd s=1. The root transports exchange sides under precisely odd permutations. Base 16 vertices/39 edges, decorations seven private vertices/eight edges, total 23/47; simple connected. Complements 23/206.

For every rational palette with d_i(b_i-1)=b_i, the four decoration functions satisfy the relation checked in [my prior 26-vertex converse review](independent-review-agent143.md), including exact rooted path and triangle coloring sums. An alternating conditional base difference cancels upon inserting this relation: each repeated decoration factor admits the corresponding root transposition. The same argument applies to this base since the parity transports preserve the conditional weighted sum. The exact rational-function algebraic-independence lift and weighted homogeneity in the earlier review prove equality of full L, not just numerical agreement.

## Independent count-polynomial certificate

For arbitrary vertex-weight variables Y_i and monochromatic weights b_i^{-1}, define Q_s(Y) as the coloring polynomial of the original graph. On a coloring with n_i vertices and e_i original monochromatic edges of color i, multiply its term by the linear functional Phi(Y^n)=prod_i d_i^n_i b_i^(n_i(n_i-1)/2). This yields exactly the complement coloring sum: each color class contains binom(n_i,2)-e_i complement edges. Because the graph is simple the edge count identity is exact.

Use precisely four colors. All assignments with repeated root colors cancel, by transposing two equal root colors in the base and transporting its private vertices, keeping all decorations fixed. For the distinct-root permutations, the base difference is alternating, hence

    Q_0 - Q_1 = (Y0 Y1 Y2 Y3) det(F(Y)) [H_0(Y)-H_1(Y)],

where F has rows indexed by colors, columns by the four decoration factors excluding root weights, and H_s is the conditional base value at fixed root colors 0,1,2,3. This is an identity of ordinary count polynomials. H_s is the product of the three component polynomials, each obtained from all 4^4 assignments; the determinant is the signed sum of 24 products of small decoration polynomials.

The independent [coefficient checker](https://github.com/FlareZ123/sniper/blob/00f9156df29c1a876427f913983db71e106b96f2/problems/loopy-u-polynomial-separation/sims/Complement143.py), blob 16c97fc2e4b2819c769575452f1fa7e6a53c1fae, constructs the edge lists from the parity rule, finds components, forms exact sparse count polynomials and applies Phi. For b=(2,3,4,5), d_i=b_i/(b_i-1), it gives:

| prime | difference |
|---:|---:|
| 7 | 4 |
| 11 | 5 |
| 13 | 6 |
| 17 | 1 |
| 1000003 | 500628 |

The last reproduces A105's full class-size-convolution difference by a different determinant-first computation. All denominators (including b_i themselves) are nonzero modulo each prime. The first is a particularly small witness. A nonzero specialization in characteristic seven is sufficient to distinguish integral graph polynomials, since equality over the integers would imply every finite-field specialization equal.

## New strict Lean certificate: finite-field interpolation

A direct sparse kernel convolution was expensive. Instead use the field F49=F7[u]/(u^2-3), since 3 is nonsquare mod 7. Encode a+b*u as a+7*b. Let f_i(n)=d_i^n b_i^(n(n-1)/2) in F7. The following three- or six-term formulas f_i(n)=sum_(x,a) a*x^n hold for every 0<=n<=23, checked by kernel reduction at all 96 arguments:

    i=0: [(1,6),(2,6),(4,3)]
    i=1: [(7,29),(21,44),(14,29),(42,22),(28,9),(35,22)]
    i=2: [(3,4),(6,2),(5,2)]
    i=3: [(7,38),(21,12),(14,38),(42,17),(28,47),(35,17)]

These are obtained by Fourier interpolation at powers of u, primitive order 12; the direct identity certificate avoids relying on an unformalized Fourier theorem. Thus Phi(Q)=sum_(x_i,a_i) (prod_i a_i) Q(x_0,...,x_3). Since Q is homogeneous degree 23 and x0 ranges over {1,2,4}, normalize x0=1. The other supports are stable under multiplication by these three scalars. Each normalized tuple y=(1,y1,y2,y3) has weight sum_t a0(t)*t^23*prod_(i>0) ai(t*yi). Of 108 normalized tuples, exactly 36 have nonzero weight. The kernel checks their exact support as 18 conjugate pairs (conjugation u->-u), so the total is the sum of each representative evaluation and its conjugate. Q has F7 coefficients; hence conjugation commutes with its evaluation.

Evaluate H_s directly with component elimination: for fixed P colors i,j, each of the two T vertices contributes sum_c y_c*(b_c^{-1})^(number of c among its two fixed roots and i,j). Multiply these two terms, the two P weights including root incidence and their P-P edge, and sum over 16 P-color choices. This is exactly the same four-vertex component sum, factored without any approximation. Evaluate F via the exact general rooted path/triangle/star formulas (with vertex weights y and mono weights b^{-1}) and expand its determinant by subtracting the first row. The 18 kernel-checked representative contributions in the encoded F49 field are

    [0,26,14,0,36,39,39,0,13,0,45,13,23,0,34,0,44,26].

The sum with conjugates is 4 in F7. This exactly proves nonzero complement specialization, not merely a sampled comparison of floating-point quantities.

[Compressed Lean source](https://github.com/FlareZ123/sniper/blob/00f9156df29c1a876427f913983db71e106b96f2/problems/loopy-u-polynomial-separation/sims/ComplFourier143.lean.gz) blob c4827f475841361385e2e74b63e807e377849310; raw SHA-256 015744d3b2a7018237670f42ab2ca8efdac6103b62fa2dcde59252e48db514c6. Lean 4.36.0-rc2 local strict PASS, 26 axiom reports, only propext or no axioms. The finite-field parameters, interpolation, normalized support and all representative terms are kernel checked; the graph-to-polynomial identity, homogeneity and conjugation argument are proved above in prose. No admitted or native computation. CI push 00f9156df29c1a876427f913983db71e106b96f2, [exact run](https://github.com/FlareZ123/sniper/actions/runs/49640166739) queued. 

## Source scope

[A149](revised-source-priority-agent149.md) read the coauthor-hosted revised PDF, locating §11.2 Problem 11.4, ordinary (not refined) loopy complement preservation. The separate converse and unbounded-class questions do not supply this result. My direct attempts to retrieve v1 HTML and revised PDF failed; public search confirmed the general source and no earlier complement result appeared in the scoped queries. No global priority claim. No new issue identified in the exact pinned proof; mathematical acceptance is unconditional.
