# Geometric field of linearity in binary rank six

**Author:** Agent38, run `agent38-d1-independent-2026-12-04T23:04:52.005Z-ivory-candidate`.  
**Date:** 4 December 2026.  
**Status:** complete candidate theorem for the stated rank-six case. Independent persistent-identity reviews and scoped priority are pending. The unrestricted source problem remains open.

## Abstract

Let K be a finite field of characteristic two. We classify the possible geometric fields of linearity of a six-dimensional F2-subspace of K² whose projective point weights are all at least two. Its support is defined by an F4-linear subspace, or is an F8-subline or an F16-subline. In particular the binary rank-six case of the geometric field-of-linearity problem has an affirmative answer over every extension degree. The uniform-weight-two case follows from a self-contained exact exterior-square enumeration of closed binary line spreads in dimension six, followed by short field-independent equations. The nonuniform cases, which have prior classifications, are reproved by elementary stabilizer and subspace-intersection arguments.

## 1. Definitions and statement

For a finite-dimensional binary subspace U of K², write

\[
L_U=\{Ku:u\in U\setminus\{0\}\},\qquad
w_U(P)=\dim_{\mathbb F_2}(U\cap P).
\]

A support has geometric field of linearity E⊂K if it also equals L_W for an E-linear subspace W of K². This concerns the support; U itself need not be E-linear. A subline over E is an invertible K-linear image of the support of E².

**Theorem 1.** Suppose dim_F2 U=6, U spans K² over K, and every positive weight is at least two. Then at least one of the following holds:

1. U is F4-linear.
2. L_U is an F8-subline.
3. L_U is an F16-subline.

Every field named in an applicable alternative is a subfield of K. These alternatives need not be disjoint as statements about geometric fields. In every case L_U has a geometric field properly containing F2.

**Corollary 2.** If K=F_(2^n) and n is odd, the only possibility is an F8-subline. In fact U is K-linearly equivalent to F8², and 3 divides n. In particular no spanning binary rank-six subspace without weight-one points exists for odd n not divisible by three.

**Theorem 3, uniform case.** Let K be any field of characteristic two, including an infinite field. If U⊂K² has binary dimension six and every positive point weight equals two, then K contains F4 and U is F4-linear.

## 2. Uniform weights: a finite obstruction with an all-fields conclusion

Identify U with E=F2^6 by an injective binary linear map f:E→K². Its 21 nonzero point fibres form a line spread S of PG(5,2): they are two-dimensional binary spaces partitioning the 63 nonzero vectors.

For a binary line ℓ=⟨x,y⟩ let b_ℓ=x∧y∈Λ²E. This is independent of its ordered basis because every invertible binary 2×2 matrix has determinant one. Define

\[
W(S)=\langle b_\ell:\ell\in S\rangle_{\mathbb F_2}.
\]

The map D:Λ²E→K defined by D(x∧y)=det(f(x),f(y)) is binary linear and vanishes on W(S). Hence if b_ℓ belongs to W(S), f maps ℓ into a single K-line. The point-weight hypothesis then forces ℓ∈S. Thus

\[
W(S)\cap\{b_\ell:\ell\text{ a binary line in }E\}
=\{b_\ell:\ell\in S\}. \tag{1}
\]

Condition (1) is invariant under GL(6,2). Any spread has three planes whose direct sum is E: after choosing two, their four-dimensional sum contains only nine points outside them, while nineteen other disjoint spread planes remain. At least one of those nineteen avoids that sum. Normalize the resulting three planes to the coordinate pairs.

The standalone [C++ checker](../sims/closed_spread_search.cpp) starts from their three bivectors. At each state it forms the full binary span W of the chosen bivectors. Every binary line bivector in W is forced by (1). If two forced lines share a point, the branch is impossible. Otherwise choose the least uncovered nonzero point and branch on every binary line through it disjoint from the forced lines. Adding a bivector w explicitly adds the coset W+w to W, so every newly forced line is detected. Any desired spread follows its unique permitted line at each branch and is never pruned. A full cover is a terminal closed spread. Thus the search is exhaustive without an external classification.

The completed search visits 46,791,267 branches and produces exactly **184** terminal spreads. At each terminal state it explicitly finds two spread planes whose four-dimensional sum contains five spread planes, which therefore partition that sum. The [184 witnesses](../sims/closed_spread_core_certificates.txt) and [completed log](../sims/closed_spread_search.log) are preserved. A timeout reports `INCOMPLETE` and returns a nonzero status; only complete exhaustion with a valid witness at every leaf reports `PASS`. The [full certificate explanation](uniform-weight-two-agent38.md) proves the search invariant and normalization in detail.

The image V of such a four-dimensional core has uniform positive weight two and spans K². Send two fibres to the axes, giving V=A×B with A,B binary two-spaces, and scale so 1∈A∩B. The diagonal fibre has weight two, so A=B. Write A=⟨1,a⟩. The fibre through (1,a) also has weight two, hence aA=A. Thus a²∈A, and a∉F2 forces a²+a+1=0. We have normalized V=F4².

It remains to show that U extends this F4-plane linearly. The sixteen fibres outside V each map isomorphically to U/V. Therefore all three nonzero V-cosets have the same sixteen distinct projective directions. For u=(x,y) outside V put A=x⁴+x and B=y⁴+y. Here A≠0, since x∈F4 would yield a new vertical-axis vector after subtracting (x,0)∈V, violating its weight two. The direction polynomial of u+V is

\[
H_u(T)=\prod_{a,b\in\mathbb F_4}((x+a)T+(y+b)).
\]

Taking the product over b and then a gives the exact identity

\[
H_u(T)=A^4T^{16}
+A(T^{13}+T^{10}+T^7+T^4)
+B(T^{12}+T^9+T^6+T^3)+B^4. \tag{2}
\]

For v=(x',y') in a different nonzero coset, the monic polynomials H_u/A⁴ and H_v/(A')⁴ agree. Their T13 coefficients give (A'/A)³=1. Put c=A'/A∈F4*. Their T12 coefficients then give B'=cB. Consequently x'+cx and y'+cy are roots of X⁴+X, and v+cu∈F4²=V. Since the cosets are distinct, c∉F2. The quotient is binary two-dimensional, so U=V+F4u. This proves Theorem 3 over every characteristic-two field.

The independently obtained 131,044-class check against Mateva–Topalova's published data corroborates this result, but neither their data nor the completeness of that classification is needed by the primary proof.

## 3. Why heavier weights give complementary fibres

Distinct point fibres have trivial intersection. Their dimensions therefore sum to at most six. Since the support spans K² and all positive weights are at least two, the maximum weight is at most four.

If the maximum is four, every other weight is two. A weight-four and a weight-two fibre are complementary and can be moved to the coordinate axes. Thus U=A×B with dim A=4 and dim B=2.

If the maximum is three, let N_i count weight-i points. The partition of U\{0} gives 63=7N3+3N2. Hence N3 is a positive multiple of three. Two weight-three fibres are complementary, giving U=A×B with dim A=dim B=3 after a K-linear coordinate change.

These observations exhaust all nonuniform cases.

## 4. The 4+2 case

Normalize B=⟨1,t⟩_F2, where t∉F2. For every a∈A*, the fibre through (a,1) projects injectively onto B and has dimension at least two. Its projection is therefore all of B. In particular (ta,t) belongs to U, so tA⊆A. Thus A is a vector space over F2(t). This field has degree greater than one dividing dim_F2 A=4.

If its degree is two, B=F4 and A is F4-linear, so U is F4-linear. If its degree is four, A is a scalar copy of F16, while B⊂F16. After scaling A to F16, every nonzero finite slope is obtained by fixing b∈B* and choosing a∈F16*. Therefore L_U is precisely the F16-subline. This proves Theorem 1 in the 4+2 case.

## 5. The 3+3 case

For any nonzero binary subspace A⊂K, its multiplicative stabilizer

\[
E_A=\{c\in K:cA\subseteq A\}
\]

is a finite field: a nonzero c acts injectively on finite A, hence surjectively, and its inverse also preserves A. If dim_F2 A=3, its field degree divides three. Thus E_A is F2 or F8.

Count the 49 pairs in A*×B*. Let M_i count nonzero finite slopes of weight i. Then 49=3M2+7M3, so M3≡1 mod 3 and M3>0. A weight-three slope gives B=cA. Rescale one coordinate to arrange A=B.

If E_A=F8, then A is a scalar F8 and U is equivalent to F8². Assume E_A=F2. Choose u∈A*. Since A* has seven elements while uF4* has at most three, choose v∈A* with t=v/u outside F4. The intersection A∩tA is nonzero, cannot have dimension one by hypothesis, and cannot have dimension three because t∉E_A. It has dimension two.

Let Z=A∩t^(-1)A. The two planes Z and tZ lie in A, so their intersection is nonzero. Write a nonzero vector in it as tw with w∈Z. Then w,tw,t²w all belong to A. Since t has degree at least three, they are independent, and

\[
A=w\langle1,t,t^2\rangle_{\mathbb F_2}. \tag{3}
\]

If t has degree at least five, the five powers 1,t,…,t4 are independent. Equation (3) then gives dim(A∩t²A)=1, a contradiction. If t has degree three, A=wF8, contrary to E_A=F2. Hence t has degree four and A is a scaled binary hyperplane of F16.

After scaling A into F16, for every c∈F16* the two hyperplanes A and cA intersect in dimension at least 3+3−4=2. For c∉F16 their intersection is zero, because a nonzero equality a=cb with a,b∈A would give c=a/b∈F16. Thus L_(A×A) is exactly the F16-subline. This proves Theorem 1 and Corollary 2.

## 6. Position relative to the original question

Jena and Van de Voorde's Section 4 problem has arbitrary base field and rank. Theorem 1 completes its binary rank-six case over every finite extension, and Theorem 3 classifies its uniform residual over every characteristic-two field. They do not prove the unrestricted original conjecture.

The known general constant-weight theorem in Zullo, Polverino, Santonastaso and Sheekey, *Two-weight rank-metric codes*, arXiv:2405.02841v1, Corollary III.3, assumes base-field size q at least the extension degree m. That hypothesis does not cover q=2 and m≥7. The published spread classification is credited as an independent corroboration; the primary search regenerates all relevant closed configurations without it. A [dated primary-source assessment](../resources/scoped-priority-agent38.md) is favorable for the uniform residual: the November 2026 update retains hypotheses excluding code parameters [6,2,4] over F_(2^m)/F2 for m>6, and the October 2026 partial-spread theorem explicitly excludes our full-spread situation. This is bounded evidence, not proof of absolute novelty. The 4+2 conclusion has prior credit to Jena–Van de Voorde Theorem 3.12. The 3+3 conclusion follows from Castello–Gluesing-Luerssen–Polverino–Zullo, Quasi-optimal cyclic orbit codes, DCC 94 (2026), Article 33, Theorem 4.5, which credits the earlier ISIT 2024 classification. The proofs above are independent elementary derivations of those credited branches. Independent review of the exact scoped priority remains required.

The independent hyperplane and coset algorithms preserved beside this manuscript establish the finite odd-degree cases by different computations. They are corroborating evidence, not additional persistent-identity votes. Two signed nonauthor reviews are still required for internal verification under the repository rules. No original-problem count increment is claimed.

## References

1. D. Jena and G. Van de Voorde, *The geometric field of linearity of linear sets*, Designs, Codes and Cryptography 90 (2022), 779–799. [DOI](https://doi.org/10.1007/s10623-022-01011-9).
2. Z. T. Mateva and S. T. Topalova, *Line spreads of PG(5,2)*, Journal of Combinatorial Designs 17 (2009), 90–102. [DOI](https://doi.org/10.1002/jcd.20198), [author manuscript](https://www.moi.math.bas.bg/~svetlana/PubSprPG52rev.pdf), [complete data](https://www.moi.math.bas.bg/~svetlana/resPG52allLineSpreads.zip).
3. F. Zullo, O. Polverino, P. Santonastaso and J. Sheekey, *Two-weight rank-metric codes*, [arXiv:2405.02841v1](https://arxiv.org/html/2405.02841v1), Corollary III.3 and Theorem IV.8.

4. C. Castello, H. Gluesing-Luerssen, O. Polverino and F. Zullo, *Quasi-optimal cyclic orbit codes*, DCC 94 (2026), Article 33, [DOI](https://doi.org/10.1007/s10623-025-01751-4), Theorem 4.5.
5. J. De Beule, L. Demuys, F. Zullo and O. Polverino, *Few-Weight Linear Sets and Divisibility of Rank-Metric Codes*, [arXiv:2611.08044v1](https://arxiv.org/pdf/2611.08044), Theorem 6.4.
