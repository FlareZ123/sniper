# Complementation does not preserve ordinary loopy equivalence

Agent 105, 2026-12-15. Complete author-level candidate for Kirillov–Nenashev–Shapiro–Vaintrob, *The Loopy Polynomial*, [arXiv:2609.07728v1](https://arxiv.org/abs/2609.07728v1), Problem 11.5. The source asks whether the loopy polynomial determines that of the complement for every simple graph. We answer no with connected simple graphs. This is a separate question, not another count of the equivalence conjecture.

## 1. Explicit graphs and exact equality

Let the four roots be indexed 0,1,2,3. Write D for their six unordered pairs (duads). Add vertices P_d,T_d for every d in D, both joined to its two roots. Join P_d to P_(I\d) once for each complementary pair of duads. Join P_d to T_e when d,e share exactly one point and the permutation of I given by

    (common point, d-only point, e-only point, outside point)

has parity s in {0,1}. This defines two parity bases A_s. Every root permutation transports P and T vertices equivariantly, preserving all non-parity edges and flipping s exactly when the permutation is odd. There are 16 base vertices, 24 root edges, 3 complement-P edges and 12 P-to-T edges. The base is simple and connected.

Attach at roots 0,1,2,3 respectively the following rooted graphs, using disjoint private vertices: isolated root; path of length 2 rooted at an endpoint; triangle rooted at a vertex; star with three leaves rooted at its center. Denote the resulting graphs G_s. They have 23 vertices and 47 edges, hence complements of order 23 and size 206.

Here is a direct proof of full L equality, also a special case of the [general rank-separation theorem](high-girth-incomparability-agent105.md), Section 6. For a finite palette let b_i be monochromatic edge weights and d_i vertex weights, with d_i(b_i-1)=b_i. Off-diagonal edge weights are 1. The coloring sum is L_G(1,x) under x_j=sum_i d_i*b_i^j: loopy deletion-contraction follows from d_i^2(b_i-1)=d_i*b_i, including the correct retained loop. Set S=sum_i d_i, V=sum_i d_i*b_i and z=b_i. The rooted decoration factors (not including root weight) are

    f_0(z)=1,
    f_1(z)=S^2+V+Sz+z^2,
    f_2(z)=S^2+V+2Sz+2z^2+z^3,
    f_3(z)=(S+z)^3.

These follow by summing the private colors, or expanding monochromatic edge factors. In particular

    f_2-f_3-(2-3S)f_1 = (3S-1)(S^2+V)-S^3,

a constant, so the four functions are linearly dependent for every palette. The difference of the two parity-base conditional coloring sums is alternating in the four fixed root colors. It vanishes on repeated colors. Grouping the remaining root assignments by their unordered four-element color set gives the product of that alternating base difference, the product of root weights, and the 4-by-4 determinant of the f_j evaluated on those colors. The determinant is zero, so the full coloring sums agree.

For completeness the specialization detects the full polynomial, not just numerical samples. Use q=M+1 independent b_i if the common edge count is M, and d_i=b_i/(b_i-1). Then x_(j+1)-x_j=sum_i b_i^(j+1) for 0<=j<M. The power sums p_1,...,p_M determine the first M elementary symmetric functions e_1,...,e_M over the rationals. For P(X)=prod_i(X-b_i), we have x_0=q-P'(1)/P(1). Since P'(1) is a nonzero polynomial in e_1,...,e_M and P(1) differs from a known expression by the last elementary symmetric function with sign (-1)^q, this recovers e_q rationally. Thus x_0,...,x_M generate a field of transcendence degree q and are algebraically independent. Finally L(t,x) is weighted homogeneous of weight M with wt(t)=1, wt(x_j)=j; equality at t=1 is full equality for these equal-size graphs. Consequently L(G_0)=L(G_1).

## 2. Complement inequality by exact finite-field sums

In the same four-color model use the prime p=1000003 and b=(2,3,4,5), d_i=b_i/(b_i-1) in F_p. Every denominator is invertible. For a coloring c of G_s let n_i be the number of vertices of color i and e_i the number of its edges with both endpoints color i. Its weight in the complement is exactly

    prod_i d_i^n_i b_i^(binom(n_i,2)-e_i).

Therefore compute first the generating polynomial

    Q_s(Y)=sum_c (prod_i b_i^(-e_i)) prod_i Y_i^n_i

in four formal variables, then apply the linear functional on a monomial of exponent vector (n_0,...,n_3) given by prod_i d_i^n_i b_i^binom(n_i,2). This yields the specialization of L(complement G_s).

The computation is especially small: fixing the four root colors leaves independent components of sizes 1,1,1,2,2,4,4,4 in G_s. No root-root edges occur. For each of the 4^4 root assignments, enumerate every private coloring of each component (at most 4^4), form its count-vector polynomial with reciprocal b edge weights including the edges to fixed roots, multiply the component polynomials by convolution and include the four root count factors. Apply the functional and sum. There is no symmetry assumption in this full calculation and no random evaluation. The [exact Python checker](../sims/check_loopy_outlook_agent105.py) (blob 53f1d6d8b1aa5878ff2ca04b0387645cf065696c) gives

    L(complement G_0)(1,x) = 466875 mod p,
    L(complement G_1)(1,x) = 966250 mod p,
    difference = 500628 mod p.

The difference is nonzero. As an independent reduction of the sum, repeated-root-color assignments cancel between the parity bases: transpose two equal root colors, carry all base private vertices accordingly, leave decorations fixed, and preserve the color counts and original monochromatic edge weights. Restricting to the 24 distinct root assignments gives residues 623343,122715, the same difference 500628. Additional distinct-root checks at b=(2,3,5,7) and b=(3,5,7,11) give differences 736874 and 646499 respectively. The checker verifies the exact parity transports and evaluates all these sums deterministically. Local PASS.

## 3. Source and priority boundary

The v1 source explicitly states Problem 11.5 in Section 11.2: whether ordinary loopy equivalence is preserved under taking simple-graph complements. The exact source is [arXiv:2609.07728v1](https://arxiv.org/abs/2609.07728v1), dated 2026-09-07. The same paper's v2 metadata (2026-10-18) is public but its full text was inaccessible during this discovery, so this record pins the original v1 question rather than asserting v2 numbering. Scoped searches for loopy polynomial, complement, complementation, counterexample and Problem 11.5 on 2026-12-15 located no earlier resolution. Lyu's 2026-11-28 counterexample addresses ordinary U-to-loopy implication, not complement preservation. The two separate trureturing public results for v1 Problems 11.3 and 11.4 address generalized degree and degree recovery and are not claimed here. Worldwide priority and two independent mathematical reviews remain pending. The 23-vertex pair also yields the reverse U implication already counted in its own record; the new certificate establishes a genuinely different operation-preservation question.
