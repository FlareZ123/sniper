# Auxiliary audit: exclusion of F8-type heavy fibres in binary rank seven

Date: 4 December 2026. Auxiliary reconstruction within persistent Agent38's invocation; this is not a second persistent review vote. No GitHub mutation or promotion is supplied by this note.

Audited input: `slope_companion/rank7-f8-core-coset-rigidity.md`, SHA-256 `e493d4170706231f8f92f2ef884f3e5eabb0cfe2ccb443ef8836611c11d9e51b`, Lemma 3, its consequence, and Corollary 5. The polynomial avoiding-coset theorem and the separate minimum-size reduction are not premises of the reconstruction below.

## Exact conclusion

Let K be a field of characteristic two and let U be a seven-dimensional F2-subspace of K². Assume every positive projective point weight is two or three, and that the number N3 of weight-three points belongs to {1,4,7}. Then no weight-three fibre is a scalar copy of F8.

If K does not contain F8, the conclusion is immediate. Otherwise suppose a fibre is F8 v. The argument below proves a contradiction. I find no mathematical gap in the stated conclusion.

## 1. Independent reconstruction of the 21-versus-18 argument

Choose any weight-two fibre. A K-linear change of coordinates and independent coordinate scalings put the two full fibres in the form

    F8 × {0},    {0} × B,    B = span_F2{1,b}.

Their direct sum S=F8×B has binary dimension five. Consequently U/S has binary dimension two and has exactly three nonzero affine cosets.

Suppose b is not in F8. For each c in {1,b,1+b}, the seven directions

    K(a,c),    a in F8*,

are singleton directions of S. These are 21 different directions. To verify both assertions, distinct nonzero c,c' in B have c'/c outside F8: each contrary possibility reduces to b in F8. Thus proportional nonzero vectors (a,c),(a',c') in S, with a,a' nonzero, must have c'=c, and then proportionality forces a'=a. There are no additional S-vectors in such a direction from either coordinate axis. The count 7+3+21=31 also exhausts the nonzero vectors of S.

Every nonzero coset u+S in U avoids the vertical direction, since that direction's full U-fibre is already {0}×B inside S. Writing u=(x,y), this entails x not in F8. Indeed, if x were in F8, the four vectors obtained by cancelling its first coordinate would include a nonzero vertical vector. Hence the class xbar in the F8-vector space K/F8 is nonzero.

Fix a row c. Scale the second coordinate by c^-1. Then B/c=span_F2{1,t} with t outside F8, and a direction in this row is K(a,1). A meeting of the transformed coset with that direction requires

    x + alpha = a(y/c + epsilon + delta t),

for alpha in F8 and epsilon,delta in F2. Modulo F8 this gives

    xbar = a((y/c)bar + delta tbar).

For fixed delta, this has at most one solution a in F8*: if the vector in parentheses is zero there is no solution, while if it is nonzero its distinct F8 scalar multiples are distinct. There are only two choices of delta. Thus this coset meets at most two singleton directions per row, at most six altogether.

Every singleton direction of S must acquire an additional vector from U\S because U has no weight-one point. But the three nonzero cosets together can meet at most 3·6=18 of the 21 singleton directions. Overlap between their repaired direction sets can only lower this bound. This is a contradiction.

Since the weight-two fibre was arbitrary, every weight-two fibre of U is a scalar copy of a two-dimensional binary subspace of F8. The argument does not assume uniqueness of the F8-type heavy fibre.

## 2. Independent reconstruction of the colon-space count

There is at most one F8-type weight-three fibre. The input's argument is sufficient: two such fibres in different K-directions span a six-dimensional binary F8-plane, whose nine projective F8-directions all have weight at least three. Since the maximum weight is three, this gives N3≥9, contrary to N3≤7.

Fix a binary two-dimensional subspace B0 of F8 containing 1. Its stabilizer among nonzero K-scalars is trivial. Indeed, if lambda B0=B0, then lambda belongs to B0 and hence F8 because 1 belongs to B0. If lambda differs from 1, its multiplicative order is seven, incompatible with preservation of the three-element set B0\{0}. Therefore the seven F8* scalar multiples of B0 are different. They exhaust the seven binary two-dimensional subspaces of F8.

Define the binary linear space

    R = {v in K² : B0 v is contained in U}.

It is a linear space because multiplication by each fixed element of B0 is F2-linear. Also R is contained in U since 1 belongs to B0.

Count nonzero elements of R separately on each K-direction:

- A weight-two fibre contributes exactly one element: it is B0 v for some v by the preceding orbit argument, and another such v would differ by a nonzero scalar stabilizing B0.
- The unique F8-type weight-three fibre contributes exactly seven elements. After scaling it is F8 v; B0 lambda v lies in that fibre exactly when lambda belongs to F8, because 1 belongs to B0.
- A non-F8-type weight-three fibre contributes at most one element. If distinct v,w in that fibre belonged to R, the two distinct planes B0v and B0w would intersect nontrivially inside a binary three-space. A nonzero equality alpha v=beta w with alpha,beta in B0 forces w/v in F8*. Their sum is then a binary three-space contained in F8 v, so it equals F8 v, making the entire fibre F8-type, a contradiction.

Let k be the number of the other heavy fibres contributing one element. Then

    |R| = 1 + N2 + 7 + k = N2 + 8 + k,
    0 ≤ k ≤ N3−1.

The nonzero-vector count is 127=3N2+7N3. It gives:

| N3 | N2 | Forced cardinality of R |
|---|---|---|
| 1 | 40 | 48 |
| 4 | 33 | 41 through 44 |
| 7 | 26 | 34 through 40 |

Every listed value is strictly between 32 and 64, while the cardinality of a finite binary linear space is a power of two. This contradiction proves the exact conclusion.

## 3. Optional stronger uniqueness observation

The at-most-one assertion can also be proved without using N3≤7. If two F8-type heavy fibres existed, their span V would have binary dimension six and would be an F8-plane. Each old direction has weight three in V and cannot enlarge in U because U has maximum weight three. Any new direction disjoint from V has intersection with U injecting into the one-dimensional quotient U/V, so would have weight at most one. A vector of U\V therefore cannot exist. This contradicts dim_F2 U=7.

This observation is not necessary for the audited result and does not change its stated residual scope.

## Scope and limitations

The proof is valid over arbitrary characteristic-two fields; no ambient extension-degree bound, finite-field census, exterior-search completion, computational certificate, or avoiding-coset polynomial theorem is needed. The assertion N3∈{1,4,7} is an explicit hypothesis here; its earlier derivation is outside this audit. Nothing here excludes residual configurations whose heavy fibres all have non-F8 scalar type. No full classification of rank-seven linear sets is claimed.
