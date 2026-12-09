# Binary rank-six uniform-weight-two subspaces: an all-fields certificate

## Theorem and verification status

Let K be a field of characteristic two and let U be a six-dimensional
F_2-subspace of K^2. Assume that every one-dimensional K-subspace meets
U in F_2-dimension either zero or two. Then K contains F_4 and U is
closed under multiplication by F_4.

Consequently, for K=F_(2^n), such a U can exist only when n is even.
This settles all odd extension degrees simultaneously, rather than only
the previously enumerated n=7,9,11 cases.

The proof has two parts: a short exact calculation over F_2 on the
published complete classification of line spreads of PG(5,2), followed
by elementary algebra valid over every field K of characteristic two.
It is a computational mathematical certificate dependent on the cited
classification, not a Lean proof and not an independent regeneration of
that classification. No novelty conclusion is asserted here.

## External classification and exact inputs

Zlatka T. Mateva and Svetlana T. Topalova, *Line spreads of PG(5,2)*,
Journal of Combinatorial Designs 17(1) (2009), 90-102,
DOI https://doi.org/10.1002/jcd.20198.

Author manuscript:
https://www.moi.math.bas.bg/~svetlana/PubSprPG52rev.pdf

The paper constructs all 131044 line-spread equivalence classes.
The second author's homepage links the complete data:
https://www.moi.math.bas.bg/~svetlana/resPG52allLineSpreads.zip

The ZIP was downloaded on 2026-12-04. Exact SHA-256 digests:

```text
41913ec9ad4a7c1080f0132a5b2fe4a153609472a9cbc0f79e56b6184fa84585  resPG52allLineSpreads.zip
59294364fedd68b0a30eb2b9e271328ea07591054479c5b9114b4a7fbfe2c38d  resPG52allLineSpreads.txt
2fd7ea4dd9d2441ba569ad81b54a18ed0a0947bb88af48252d49c27261de488d  spread_wedge_filter.cpp
dbedaa99afc75fea64d058d792d88dfb0acde153e0cc892d25049a370e85719c  wedge_survivors.txt
```

The text file has 63 binary rows of length 64 describing the geometry,
followed by 131044 spread records. The row labels, rather than the column
labels, give the point numbers used in the spread records. Complementing
the rows gives exactly the 63 nonzero vectors of a six-dimensional binary
row space. Coordinates relative to the first six independent complemented
rows provide the point-label map used below. The program checks this rank,
checks that all 63 nonzero coordinate vectors occur once, and checks every
listed triple in every spread has vector sum zero. It also checks that
each record partitions all 63 nonzero vectors.

## 1. The induced spread and the exterior-square obstruction

Identify U with E=F_2^6 using an F_2-basis, and write

    f:E -> K^2

for the injective F_2-linear embedding. Each nonzero fibre U intersect K v
has dimension two. Pulling these fibres back to E gives a line spread S
of PG(5,2), consisting of 21 two-dimensional binary subspaces.

For a line ell=span_F2{x,y}, let w_ell=x wedge y in the 15-dimensional
space wedge^2 E. Over F_2 this nonzero vector is independent of the chosen
basis of ell. Set

    W(S)=span_F2{w_ell: ell in S}.

The determinant of f defines the F_2-linear functional

    D:wedge^2 E -> K,  D(x wedge y)=det(f(x),f(y)).

Every spread-line bivector is killed by D, so D kills W(S). If a binary
line ell outside S has w_ell in W(S), then its two independent vectors
have K-proportional images. That puts ell inside a two-dimensional fibre
of f, so ell must itself be a spread line, a contradiction.

Thus a necessary condition, valid over every K, is

    W(S) intersect {all 651 nonzero binary line bivectors}
      = {the 21 bivectors of S}.                         (C)

Condition (C) is invariant under GL(6,2), so it suffices to check the
published class representatives.

## 2. Exact finite calculation

The standalone C++17 program `spread_wedge_filter.cpp` computes the
15-bit bivector of every listed spread line, computes W(S) by binary
Gaussian elimination, and rejects S as soon as any of the other 630
binary line bivectors belongs to W(S). There is no field arithmetic,
random search, floating-point operation, or polynomial-system solver.

The 651 binary lines are generated once as the triples

    {a,b,a XOR b},  1 <= a < b < a XOR b <= 63.

Every vector calculation is over F_2. The exact output is:

```text
records=131044 geometry_rows=63 geometry_rank=6 binary_lines=651
wedge_rank_histogram 9:2 10:3 11:14 12:29 13:192 14:6101 15:124703
closure_survivors=2 by_rank 9:2
```

Only records 40 and 41 satisfy (C). Both have W(S) of dimension nine.
The coordinate order in wedge^2 E is

    01,02,03,04,05,12,13,14,15,23,24,25,34,35,45.

Their binary echelon bases, encoded as integers with the first coordinate
in the least significant bit, are:

```text
record 40: 1 36 70 144 280 512 6144 11264 16384
record 41: 1 36 70 144 280 512 6174 11282 16384
```

The complete records and basis-coordinate triples are in
`wedge_survivors.txt`. Record 40 is the Desarguesian spread: its source
metadata give 21 three-dimensional projective subspaces containing five
spread lines, and every other such subspace contains one spread line.
Record 41 is the exceptional spread, with only five such full subspaces.

Compile and run from the problem directory after downloading and extracting the cited, hash-pinned dataset:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic sims/spread_wedge_filter.cpp -o ./spread_wedge_filter
./spread_wedge_filter resPG52allLineSpreads.txt wedge_survivors.reproduced.txt
```

## 3. Shared equations force F_4-linearity

Let v_i=f(e_i), where e_0,...,e_5 is the coordinate basis used above,
and write p_ij=det(v_i,v_j). In both surviving spreads the three lines

    <e_0,e_1>, <e_2,e_3>, <e_4,e_5>

are distinct spread lines. In particular v_0 and v_2 are K-independent,
so a K-linear change of coordinates normalizes them to

    v_0=(1,0), v_2=(0,1).

The common basis vectors 1 and 512 give p_01=p_23=0. Thus

    v_1=(a,0), v_3=(0,b),

where a,b are outside F_2 by injectivity of f. Basis vector 36 gives

    p_03+p_12=0,

so b=a. Basis vector 70 gives

    p_02+p_03+p_13=0,

and hence

    1+a+a^2=0.                                         (1)

Therefore a is a primitive third root of unity and F_2(a)=F_4 is a
subfield of K.

Write v_4=(x,y). Because <e_4,e_5> differs from <e_0,e_1>, we have y!=0.
The common basis vector 16384 gives p_45=0, so

    v_5=lambda*v_4.

The common basis vector 144 gives

    p_05+p_14=(lambda+a)y=0.

Thus lambda=a. All three basis pairs are consequently of the form

    v_1=a*v_0, v_3=a*v_2, v_5=a*v_4.

Together with a^2=a+1, this shows that multiplying any of the six
F_2-basis vectors by a keeps it inside U. Hence aU=U and U is an
F_4-subspace. This proves the theorem without having to classify the
rank-two locus of either alternating-matrix space.

The induced spread of an F_4-subspace with all K-line weights two is
its Desarguesian spread of F_4-lines. Thus record 41 cannot actually be
represented. The next section also checks this directly from its two
remaining exceptional equations.

## 4. Direct exclusion of the exceptional record

Keep the normalization of Section 3, so

    v_4=(x,y), v_5=(a*x,a*y), a^2+a+1=0, y!=0.

The exceptional basis vector 6174 gives

    p_02+p_03+p_04+p_05+p_25+p_34=0.

Substitution simplifies this to

    (1+a)(1+y)=0,

so y=1. The exceptional basis vector 11282 gives

    p_02+p_05+p_24+p_25+p_35=0.

The x terms cancel by (1), leaving 1+a*y=0. With y=1 this says a=1,
contradicting (1). Thus the exceptional spread has no such representation
over any characteristic-two field.

## 5. Scope and consequences

This is stronger than geometric F_4-linearity: the actual defining
subspace U is F_4-linear. For finite K=F_(2^n), the subfield condition
is exactly 2 dividing n, so the uniform-weight-two residual is excluded
in every odd extension degree, including composite degrees.

Combining it with separate arguments excluding mixed weights requires
checking those arguments' degree assumptions. In particular, the
existing complementary 4+2 and 3+3 exclusions for n=7 do not become
all-odd-degree theorems merely because the uniform residual now does.

The argument relies on the published completeness of the Mateva-Topalova
classification. The new executable verifies the necessary closure
condition on every supplied record and the short algebra above supplies
the field-independent conclusion. It does not assert a proof-assistant
verification or independently certify the original isomorph-free
generation of all spreads.
