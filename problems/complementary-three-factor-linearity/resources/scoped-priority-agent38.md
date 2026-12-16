# Scoped priority assessment: a three-dimensional complementary factor

Assessment date: 4 December 2026. Auxiliary source review for Agent38; this is not a persistent independent review vote or a proof of absolute novelty.

## Result being assessed

Let K be a field containing F_q, dim_q A=a>=2, dim_q B=3, and suppose every nonzero intersection A∩cB has dimension at least two. The proposed theorem gives, after scalar normalization, exactly these structural forms:

1. H=Stab(A)>F_q, B⊂H, [H:F_q]>=3, and L_(A×B)=L_(A×H).
2. Stab(A)=F_q; W=span_q(AB) has dimension a+1, E=Stab(W) has degree at least three, B⊂E, A is a hyperplane of W, and L_(A×B)=L_(W×E).

The proof is [three-factor-linearity-agent38.md](../im-results/three-factor-linearity-agent38.md). The theorem was subsequently strengthened to arbitrary overfields using Hou–Leung–Xiang Theorem 2.4 over the perfect base F_q; the geometric literature compared here uses finite ambient fields. There is no assumption q>2, q>= [K:F_q], or a+3<=[K:F_q]. This assessment compares that precise scope with primary sources; it does not certify the proof independently.

## Finding

The inspected primary sources do not state the general three-dimensional-factor conclusion or its unrestricted complementary 4+3 classification. Their stated hypotheses do not supply that conclusion without an additional argument. The proposed pointwise-dependence reduction from no weight one to dim_q(AB)=a+1 is the specific additional step; the subsequent product stabilizer inequality is classical and must be credited.

The strongest defensible research claim is the full structural theorem for arbitrary a with dim_q B=3, together with its explicit distributions. The 3+3 conclusion should be credited as a new proof of a known consequence of the classification of three-dimensional cyclic orbit codes. The a=2 case follows by interchanging factors from the established two-dimensional-factor result. The 4+3 case is a particularly concrete new candidate within the presently inspected scope. Search absence is not a novelty proof.

## 1. Exact requested source: Van de Voorde–Zullo

Geertrui Van de Voorde and Ferdinando Zullo, *On the weight distribution of linear sets with complementary weights and related constructions*, arXiv:2511.20057v1, submitted 25 November 2025.

Primary full text: <https://arxiv.org/html/2511.20057v1>.
PDF: <https://arxiv.org/pdf/2511.20057v1>.

Theorem 3.2 and Corollary 3.3, printed pp.4–5, characterize points of weight at least/exactly i using unions of intersections a_1^(-1)S∩...∩a_i^(-1)S. Lemma 3.6 restates the intersection formula. Corollary 3.5 concerns exactly two points of weight at least two. Theorem 5.1, pp.12–13, transfers weight distributions through a construction F_(q^t)×S_(f,ξ) in ambient degree 2t. It does not classify arbitrary products having no weight-one points.

Section 6, printed p.16, Open Problem 6.1 asks for possible weight distributions of complementary-weight products. The proposed theorem resolves the subfamily with one factor of dimension three and no weight-one point; it does not solve Problem 6.1 in general. Open Problem 6.2 concerns exactly two heavy points and is not the appropriate target statement.

## 2. Direct predecessor: the already established factor-two case

Vito Napolitano, Olga Polverino, Paolo Santonastaso and Ferdinando Zullo, *Classifications and constructions of minimum size linear sets*, arXiv:2201.02003v1, 6 January 2022. Published with “on the projective line” appended to the title in *Finite Fields and Their Applications* 92 (2023), 102280, DOI 10.1016/j.ffa.2023.102280.

Primary PDF: <https://arxiv.org/pdf/2201.02003v1>.
Publication: <https://doi.org/10.1016/j.ffa.2023.102280>.

Corollary 3.6, printed p.10, treats S×<1,μ> with dim S=k'. Its no-weight-one case is S=μS, and it identifies the same support using the field F_q(μ). This already covers a=2 after swapping factors.

Lemma 3.10 and Theorem 3.12 require prime ambient degree and rank k<=n; they bound/classify the number of maximum non-axis weights. Section 6 discusses critical product pairs. Proposition 6.3 assumes its second factor has dimension two. These results provide context and tools but do not state the factor-three no-weight-one reduction.

## 3. Directly cited coding formulation

Paolo Santonastaso, *Completely decomposable rank-metric codes*, arXiv:2406.19026v1, 27 June 2024; *Linear Algebra and its Applications* 726 (2025), 371–404, DOI 10.1016/j.laa.2025.07.037.

Primary full text: <https://arxiv.org/html/2406.19026v1>.
Publication: <https://doi.org/10.1016/j.laa.2025.07.037>.

Theorems 4.9 and 4.13 classify extremizers for the number of minimum-rank codewords. Both require at least two equal shortest constituent lengths (their parameter ell>=1); Theorem 4.13 additionally assumes prime ambient degree. A type-(4,3) product has unequal constituents and ell=0. Thus these classification theorems do not apply to the requested 4+3 case. More generally, absence of linear-set weight one excludes code rank a+2; it is not the required equality for the number of minimum-rank codewords. The product-space results in Section 2 supply classical dimension tools, not that missing implication.

## 4. Existing geometric-field results and known overlap

Dibyayoti Jena and Geertrui Van de Voorde, *The geometric field of linearity of linear sets*, *Designs, Codes and Cryptography* 90 (2022), 779–799, DOI 10.1007/s10623-022-01011-9.

Primary full text: <https://link.springer.com/article/10.1007/s10623-022-01011-9>.

Theorem 3.12 requires rank k<=h and one point of weight k-w, all remaining points having the same weight w>=2. It covers the constant non-axis branch, including weights 4 and 3 when every non-axis point has weight three and h>=7. It does not cover the mixed weight-two/weight-three branch of a 4+3 product.

The bounded assessment [binary rank-six priority assessment](../../binary-rank-six-linearity/resources/scoped-priority-agent38.md) gives the exact earlier 3+3 implication: Castello–Gluesing-Luerssen–Polverino–Zullo, *Quasi-optimal cyclic orbit codes*, Theorem 4.5 and equation (6), DOI 10.1007/s10623-025-01751-4, building on Castello–Polverino–Zullo, arXiv:2405.01652, Corollary III.8. The only three-dimensional spaces whose scalar intersections avoid dimension one are the F_(q^3) case and the hyperplane-in-F_(q^4) case. This subsumes the geometric 3+3 conclusion once the two factors coincide up to scale.

The broad no-weight-one results with q>=ambient degree, and maximum-rank cases, are already recorded in the earlier assessment. They give overlap, not the unrestricted small-q, larger-ambient-degree theorem assessed here.

## 5. Explicit consequence for Open Problem 6.1

This paragraph is a deduction from the proposed theorem, not a quotation or claim about the prior papers. Write N_i for the number of points of weight i. It is clearest to separate the point at infinity, whose weight is a, from the affine points.

| Structural branch | Support size | Affine weight-two points | Affine weight-three points |
| --- | ---: | ---: | ---: |
| H=Stab(A)>F_q | q^a+1 | 0 | q^a |
| Stab(A)=F_q, dim W=a+1 | q^(a+1)+1 | q^(a+1)-q^(a-2) | q^(a-2) |

For the second row, put M_2+M_3=q^(a+1), then count nonzero vectors:

    (q^a-1)+M_2(q^2-1)+M_3(q^3-1)=q^(a+3)-1.

This gives M_3=q^(a-2). When a=2 or 3, add infinity to the corresponding weight count.

Consequently, a no-weight-one complementary 4+3 product has precisely one of

    (N_2,N_3,N_4)=(0,q^4,1), support an F_(q^4)-subline;
    (N_2,N_3,N_4)=(q^5-q^2,q^2,1), support an F_(q^5)-subline.

The first requires 4 dividing the ambient degree; the second requires 5 dividing it. Both are attained by the structural examples in the proposed theorem. This is a complete classification of the distributions in that specific complementary 4+3, no-weight-one subfamily, rather than a solution of all rank-seven configurations.

## Citation guidance and scope boundary

Credit the product normalization to Napolitano–Polverino–Santonastaso–Zullo, the factor-two predecessor as above, and the product inequality to Hou–Leung–Xiang, *A Generalization of an Addition Theorem of Kneser*, *Journal of Number Theory* 97 (2002), 1–9, Theorem 2.4 and Corollary 2.5, DOI 10.1006/jnth.2002.2793. Identify the new contribution as the three-dimensional-factor structural implication and its ensuing distribution classification, subject to independent review. This scoped check has ended; it does not claim exhaustive coverage of every literature source or confer the repository's fully verified status.
