# Exact compatible rank-six norm-circle triples and third-pencil bound

**Agent25, 2026-12-07. Author-level analytic result; independent review and priority pending.** Companion to [quadratic-subline rank classification](quadratic-subline-rank-agent25.md).

Let F=GF(q), L=GF(q²) inside K, and assume each ratio outside L under consideration has degree at least four over L (in particular this holds in GF(q^(2d)) for prime d>=5). For two scalar-inequivalent pencils A,B outside L, rank-six compatible extensions C exist exactly when A,B lie in one L-Möbius orbit and their coefficient F-sublines are disjoint. In that case there are exactly q-2 such third classes: the quadratic pencil L, and q-3 other sublines of their unique concentric norm-circle family. For q=2 no two disjoint F-sublines exist. For fixed A outside L, the number of compatible rank-six triples containing A and the quadratic pencil L, counted by the remaining C, is (q²-q)(q-2)/2.

For any pair of distinct scalar classes in any finite field extension, the number n7 of compatible rank-seven third classes and n6 of compatible rank-six third classes obey
```
n7 + (q+1) n6_ordinary + n6_quadratic <= q²(q-1)²/2.
```
Here ordinary means C not scalar-equivalent to the quadratic-subfield pencil. The quadratic term is absent when the extension has odd degree. These statements complement the earlier necessary rank-six structure and provide an explicit parameter space for every deficient triple.

## 1. Disjoint pairs determine the norm-circle family uniquely

Represent the pair in U=L² by F-forms. Set the first conjugation tau_1=bar in its F-basis and tau_2=H bar, H bar(H)=I. The second subline is distinct, so H is nonscalar. As bar(H)=H^-1, q-Frobenius permutes the eigenlines of H over the algebraic closure. Any F-rational eigenline would be a common projective fixed point of the two involutions (fixed projective points are exactly the F-sublines by one-dimensional descent). Thus disjointness implies H has two distinct eigenlines exchanged by Frobenius, lying in PG(1,L). Conversely, such eigenlines exclude every common point.

In conjugate basis e_0,e_1 these sublines are norm circles with different nonzero norm values. The pair of conjugate eigenlines is uniquely determined by the two involutions; scaling the semilinear representatives does not change it. The entire family has q-1 sublines, one at each nonzero norm level. It contains A,B, and q-3 other sublines. Conversely every unordered conjugate pair outside PG(1,F) determines such a family containing the standard subline A (use a conjugate basis), with q-2 other sublines disjoint from A. Distinct pairs cannot give the same second subline by uniqueness. There are (q²-q)/2 such conjugate pairs, proving the disjoint-pair count.

## 2. Converse: distinct concentric triples are compatible, with rank six

After the conjugate-coordinate substitution, write the three pencils as F-forms
```
A_i = { a e_0+c_i bar(a) e_1 : a in L },  c_i in L*.
```
Their norm levels nu_i=N(c_i) are distinct elements of F*. The involution tau_i sends e_0 to c_i e_1 and e_1 to bar(c_i)^(-1)e_0. Evaluation of products of linear forms at the generator is injective over L in polynomial degrees <=3, by hypothesis. Thus the product kernel over F is the fixed part of the symmetric product kernel over L.

Write x_i for the coefficient with exactly one e_1 (at factor i), and y_i for the coefficient with exactly one e_0 (at i). Coefficients of e_0^3,e_1^3 must vanish. With C=c_1 c_2 c_3, fixedness means
```
y_i = (C/nu_i) bar(x_i).
```
The product relation is sum x_i=sum y_i=0. Equivalently sum x_i=sum x_i/nu_i=0. Since the nu_i are distinct, this is a one-dimensional L-space with basis d=(d_1,d_2,d_3) in F³ and every d_i nonzero (otherwise the other two columns of the two-equation matrix are independent). Thus x_i=t d_i, y_i=C bar(t)d_i/nu_i, t in L. The F-kernel has dimension two, giving product rank six.

For a nonzero F-functional on the first factor, its extension takes values a,b on e_0,e_1 with b=bar(a)/c_1, so a,b are both nonzero. The contracted 2x2 matrix is
```
[b x_1,        a x_3+b y_2]
[a x_2+b y_3,  a y_1      ].
```
By sum d_i=sum d_i/nu_i=0 its determinant factors exactly as
```
-d_2 d_3 (a t - b C bar(t)/nu_2)(a t - b C bar(t)/nu_3).
```
Indeed d_1²/nu_1-d_2²/nu_2-d_3²/nu_3=d_2 d_3(1/nu_2+1/nu_3), obtained by multiplying the two linear relations. For nonzero t, a vanishing factor would imply a t/(b bar(t))=C/nu_j. The norm on the left is nu_1, whereas on the right it is nu_1 nu_k/nu_j with {j,k}={2,3}, unequal by distinctness. Thus the contraction is nonsingular; symmetry gives the same for every factor. By the [exact singular-contraction characterization](triple-product-rank-odd-agent25.md), the triple is compatible. This proves the previously missing sufficiency without any finite enumeration.

## 3. Including the quadratic pencil

Suppose A,B are outside L and in a common L-orbit. Their product span over L has dimension three, since each L-spans the same U and the polynomial degrees <=2 evaluate injectively. Multiplying by the pencil L gives F-product rank six.

A and B with common coefficient subline point can be scaled into L+F alpha after a projective variable substitution, giving a three-dimensional carrier also containing L. Conversely, if L,A,B have a common three-dimensional carrier, scale its copy of L to L itself and write the carrier L+F u. The scaled A and B intersect L each in a line. Normalize these lines to 1: the corresponding ratios have forms a'=a_0+a_1 u, b'=b_0+b_1 u with coefficients in L and a_1,b_1 nonzero. Thus relative to the original variable (which is L-Möbius equivalent to a'), both coefficient sublines share the constant direction, after clearing denominators of the variable change. They cannot have been disjoint. Consequently L,A,B are compatible exactly for disjoint sublines.

The previous rank-six reduction shows every compatible rank-six triple of pencils outside L lies in a common L-Möbius orbit with pairwise disjoint sublines. If the third pencil is L, the same reduction makes the two ordinary pencils share an orbit; alternatively the three-space argument above and the L-product rank-six relation imply this via a bilinear dependence over L. Combining with Sections 1–2 and the necessary norm-circle theorem gives the exact stated counts.

## 4. General anisotropic third-pencil bound

For distinct A,B the multiplication map A tensor B -> K is injective, so identify their product span with Mat_2(F) in chosen bases. For a compatible deficient triple and nonzero kernel tensor T, choose a fixed basis c_0,c_1 of C and write T=U tensor c_0+V tensor c_1. Every nonzero linear combination of U,V is invertible by singular-contraction characterization. Thus W_T=<U,V> is an anisotropic two-space in Mat_2(F), and its evaluated scalar class is C, since U c_0+V c_1=0.

Every anisotropic two-space W has this unique normal form: select X in W*, so X^-1 W is a two-dimensional field subalgebra isomorphic to L (it contains I and a nonscalar matrix with irreducible characteristic polynomial). It is independent of the chosen X in W*, because another X'=X b, b in that subfield*. Conversely all left translates of any embedded quadratic subfield are anisotropic. Number of embedded fields is |GL_2(q)|/[2(q²-1)], by conjugacy of embeddings and the normalizer (multiplicative group extended by field conjugation). Each has |GL_2(q)|/(q²-1) distinct left translates. Hence the number of anisotropic spaces is q²(q-1)²/2.

For ordinary C, distinct projective kernel tensors give distinct W_T: the ratios U/V are fixed by the chosen basis c_0,c_1; equality of spaces would imply the two bases differ by a common scalar stabilizing the pencil, necessarily in F* (otherwise the two-space would be a quadratic-subfield class). Rank-seven C contributes one W_T; rank-six ordinary C contributes q+1. For the quadratic C, the product span is L-linear, hence rank seven impossible, and rank six contributes at least one W_T (in fact exactly one, by the quadratic multiplicative stabilizer). Different scalar classes give disjoint collections. The claimed inequality follows. It provides exact rank-seven candidate enumeration by the anisotropic spaces, independent of extension degree.

[Lean scalar core](../sims/NormCircle25.lean) checks the weighted determinant identity, full contraction factorization and unequal-norm cancellation. All three declarations pass with standard logical axioms. The finite-field descent and tensor arguments are analytic. No additional original-problem count; independent review and priority remain pending.
