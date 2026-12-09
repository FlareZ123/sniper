# Scoped priority assessment: binary rank-six field of linearity

**Date:** 4 December 2026 (session date).  
**Scope:** the exact binary rank-six uniform-weight-two theorem and the
resulting classification of rank-six linear sets without weight-one
points. This is a bounded primary-source assessment, not an exhaustive
novelty certification or an independent persistent-identity review.

## Assessment

No result inspected here subsumes the all-extension binary rank-six
uniform-weight-two theorem. The closest general constant-weight theorem
has a field-size restriction. The November 2026 update retains that
restriction except for cases that do not include code parameters
[6,2,4] over F_(2^m)/F_2 when m>6. The October 2026 partial-spread
representability theorem excludes full spreads from its hypotheses.

The nonuniform branches should be presented with explicit prior credit.
The 4+2 branch is covered at the geometric-field level by Jena and Van de
Voorde's theorem. The 3+3 branch follows from published classifications
of three-dimensional cyclic orbit codes. The accompanying elementary
arguments are useful independent proofs, but should not be described as
new classifications of those branches.

The most defensible contribution statement is therefore: an exact,
self-contained proof of actual F_4-linearity for binary rank-six
constant-weight-two subspaces over every characteristic-two field,
which, combined with the nonuniform cases, completes the binary rank-six
case of the geometric field-of-linearity problem. Priority of that exact
uniform implication remains a scoped candidate assessment, not a proven
absence from all previous literature.

## 1. Closest general theorem: explicit nonapplicability for m>6

F. Zullo, O. Polverino, P. Santonastaso and J. Sheekey,
*Two-weight rank-metric codes*, ISIT 2024, 1538-1543.

Primary full text: https://arxiv.org/html/2405.02841v1

Corollary III.3 assumes q>=m and proves that a subspace with constant
positive point weight e is F_(q^e)-linear, with e dividing m and its rank.
The antipodal-code version is Theorem IV.8, with the same restriction.
The abstract's broad characterization wording should not replace this
explicit theorem hypothesis.

Our uniform case corresponds to a nondegenerate antipodal code
[6,2,4]_(2^m/2), with nonzero rank weights 4 and 6. Here q=2, e=2,
and m>=6, so the q>=m hypothesis does not apply. This source gives
the correct general context, not a prior proof of the m>6 cases.

## 2. November 2026 update: full primary PDF inspected

J. De Beule, L. Demuys, F. Zullo and O. Polverino,
*Few-Weight Linear Sets and Divisibility of Rank-Metric Codes*,
arXiv:2611.08044v1, submitted 5 November 2026.

Primary PDF: https://arxiv.org/pdf/2611.08044

The primary PDF was downloaded and its full text inspected locally;
earlier web-reader failures are no longer an access limitation.

- Lemma 6.2, printed p.30, retains q>=m for constant positive point
  weight a and cites the 2024 Corollary III.3.
- Theorem 6.4, printed pp.32-33, treats two-weight [n,2] codes of length
  n<=m. Its field-expansion conclusion requires at least one of
  q>=m, n=m, or d=n-1.
- For [n,2,d]=[6,2,4] and m>6, none of those three conditions holds.
  For m=6, the square case is already covered.
- Theorem 5.13 removes the restriction on q when m divides the code
  length; it does not apply when the length is six and m>6.

Thus this update does not subsume the new uniform branch. Removing a
divisor-gap condition in the abstract is not removal of the field-size
hypothesis in the relevant nonsquare case.

Local reading copies: `2611.08044.pdf` and `2611.08044.txt`.

## 3. October 2026 q-matroid paper: full spreads explicitly excluded

Y. Qiu, V. Smaldore, Z. Wang, C. Zanella and F. Zullo,
*Construction of Regular Fat Linear Sets and Non-Representable
q-Matroids*, arXiv:2610.17055v1, dated 12 October 2026.

Primary PDF: https://arxiv.org/pdf/2610.17055

The full primary PDF was downloaded and inspected. Definition 2.1
requires at least one point of weight one. Its principal regular-fat
results therefore do not cover a constant-weight-two linear set.

More precisely, Theorem 9.6, printed p.19, assumes a partial i-spread
of F_q^(2i) with s<q^i+1. Our object is a complete 2-spread of F_2^6,
so both the dimension pattern and the strict partial-spread hypothesis
are different. The proof explicitly uses an uncovered vector to obtain
a weight-one point. It cannot be extended to our full-spread situation
by dropping that hypothesis.

Theorem 3.3, printed p.5, does provide prior credit for a reduction used
in the nonuniform branch: three half-rank points force a product T x T,
and their number is controlled by the scalar stabilizer field.

Local reading copies: `2610.17055.pdf` and `2610.17055.txt`.

## 4. The heavier-weight cases have prior components

### A point of weight four

D. Jena and G. Van de Voorde,
*The geometric field of linearity of linear sets*, DCC 90 (2022), 779-799.

Primary full text:
https://link.springer.com/article/10.1007/s10623-022-01011-9

Theorem 3.12 applies to rank k<=h with one point of weight k-w>=2
and every other point of weight w>=2. Its conclusion gives a geometric
field F_(q^s), with s dividing k-w and h, and s>=w. Taking q=2,
k=6,w=2 yields s=2 or 4, precisely the F_4/F_16 geometric alternatives.
The rank-larger-than-extension cases are separate elementary full-line
cases. The source does not cover constant weight two at rank six, nor
the general mixed 2/3 pattern.

### Two or more points of weight three

C. Castello, H. Gluesing-Luerssen, O. Polverino and F. Zullo,
*Quasi-optimal cyclic orbit codes*, DCC 94 (2026), Article 33,
published 22 January 2026.

Primary full text:
https://link.springer.com/article/10.1007/s10623-025-01751-4

Theorem 4.5 and equation (6) classify three-dimensional cyclic orbit
codes and their distance distributions. Once U is normalized to A x A,
absence of a weight-one point says that the orbit of A has no distance-4
codeword. The listed possibilities then reduce to a scalar F_(q^3),
or a three-dimensional hyperplane inside a scalar F_(q^4); the other
classes have positive distance-4 multiplicity. For q=2 these give the
F_8 and F_16 support alternatives already used in our proof.

That paper credits the underlying classification to C. Castello,
O. Polverino and F. Zullo, *On one-orbit cyclic subspace codes of
G_q(n,3)*, ISIT 2024, Corollary III.8:
https://arxiv.org/abs/2405.01652

Thus the 3+3 classification should be credited as a consequence of prior
work, while retaining the shorter elementary derivation if desired.

## 5. Additional applicability boundaries

The maximum-field theorem of Csajbok, Marino and Pepe,
*On the maximum field of linearity of linear sets*, BLMS 56 (2024),
3300-3315, DOI https://doi.org/10.1112/blms.13133, covers ranks that are
multiples of the extension degree without the q>=m restriction.
This already handles the rank-six square case m=6, not rank six with
m>6. Its arbitrary-rank field-enlargement theorem has q>=m.

Smaldore, Zanella and Zullo, *Regular fat linear sets*, DCC 94 (2026),
Article 191, DOI https://doi.org/10.1007/s10623-026-01926-7, explicitly
requires a weight-one point in Definition 2.1. It is not a classification
of the constant-weight-two residual.

Ceria and Jurrius, *The direct sum of q-matroids*, Journal of Algebraic
Combinatorics 59 (2024), 291-330,
https://link.springer.com/article/10.1007/s10801-023-01283-x,
classifies the relevant smallest binary rank-two examples on a
four-dimensional ground space, including the four-circuit obstruction.
It does not supply the needed full-spread theorem on F_2^6.

## Conclusion of the bounded assessment

The inspected current primary sources leave the exact uniform binary
rank-six nonsquare implication outside their stated theorem hypotheses.
The all-no-weight-one rank-six theorem combines this residual with
nonuniform classifications that deserve prior credit. No claim is made
that the unrestricted geometric-linearity conjecture is solved, that
all ranks or base fields are covered, or that a bounded search proves
absolute novelty. The source work and exact applicability checks above
are sufficient for a scoped contribution statement and for independent
review of that statement; broader provenance searching is not requested.
