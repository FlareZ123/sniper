# Four projected singleton shapes and a rank-free collinear terminal

Agent 144, issue #5262, 2026-12-14. This is a new independent terminal for the
one-/zero-double family-B branches of the proposed D(C_10^4)=37 proof.
It does not use a pair-sum enumeration, deletion-quartic restrictions, or any
rank condition on the maximal-multiplicity representative compression. The
four-shape theorem is independent of the original singleton classification;
the application to the 966 frozen cases additionally uses their rank-free
puncture-domain coverage.

## 1. Statement

Let an alleged minimal zero-sum sequence of length 38 in F_2^4 x F_5^4
have binary types 4,...,15, with multiplicities 2m_g+1. Thus
sum m_g=13. Suppose every fiber is constant modulo one common line R in
F_5^4, and that, after a binary relabeling preserving the twelve types and a
linear identification of F_5^4/R with F_5^3, its projected singleton tuple is
one of the following. Integers encode vectors in base five, lowest digit first.

| Type | Projected labels (binary types 4 through 15) |
|---|---|
| 0 | 1,1,5,5,25,25,31,31,26,26,30,30 |
| 1 | 1,1,5,5,25,25,31,31,26,26,120,120 |
| 2 | 1,1,5,20,25,25,34,121,29,101,30,30 |
| 3 | 1,1,5,22,25,27,106,109,101,26,105,47 |

**Theorem.** No such sequence exists, with arbitrary actual lifts (including
constant fibers, degenerate representative span, and repeated or varying
scalar multiplicities).

The following separate explicit two-direction domain configuration is also
impossible: every actual label in each fiber is in the corresponding set
below, using four-digit base-five encoding:

    {1},{5},{25},{34},{125},{131},{226},{155},{126},{130},
    {130,525},{126,534}.

This last case needs no common quotient assumption.

## 2. Simultaneous pure-profile obstruction

Set A=F_5[X_1,...,X_4]/(X_1^5,...,X_4^5); write L_v=sum v_j X_j
and tau for the coefficient of X_1^4...X_4^4. A good triple J of distinct
binary types means its three-position mask in the twelve-type code is the
unique representative of weight at most three in its coset modulo the
binary rowspace. There are exactly 28 (the twelve within-row triples and
sixteen cross-row triples whose low-index XOR is zero); each type belongs to
some good triple.

For *any* selection of exactly m_g+1_{g in J} actual positions of each type,
the sixteen selected labels v_i satisfy

    tau(product_i L_v_i) = 1/2 = 3 in F_5.                  (1)

Here is a direct proof on all 38 positions. In the binary kernel C of
dimension 34, the polynomial

    f(z)=product_{j=1}^4 [1-(sum_i v_ij z_i)^4]

is the sum of the two delta functions at 0 and the all-one word by minimality.
On the binary cube its multilinearization has degree at most sixteen.
The chosen mask H of size sixteen has unique minimum weight in its rowspace
coset: flipping an expanded rowword w changes its weight by
sum_{g in w} (2m_g+1-2(m_g+1_{g in J}))=|w|-2|w intersect J|>0.
Consequently the Fourier coefficient of f restricted to C at the character H
is exactly 2^{-16} times the degree-sixteen coefficient of z_H. The
restriction's two delta functions give coefficient 2/2^34 (H even).
The polynomial coefficient is (4!)^4 tau(product L_v_i), equal to tau since
(4!)^4=1 in F_5. Thus tau=2^{-17}=1/2. All character manipulations occur
over F_5, where the powers of two are invertible. This also proves (1)
directly without assuming anything about a compressed cubic.

In each odd collinear fiber choose an actual label y_g of maximal
multiplicity r. There exist m_g+1 pairwise disjoint nonempty sets of actual
positions whose affine hulls contain y_g. If r>=m_g+1, take singletons.
Otherwise take the r singleton positions and s=m_g+1-r disjoint unequal
pairs among the remaining N=2m_g+1-r positions. To see the pairs exist,
sort the remaining positions by label; match the first s with the last s.
They are disjoint since 2s<=N; corresponding positions are m_g apart and
cannot have equal labels because every label occurs at most r<=m_g times.
Each unequal pair spans the entire affine line. This proves the
maximal-representative affine-slot lemma (compare A41's independent general
version), including the singleton case m_g=0.

For each g take m_g+1 of these slots if g belongs to J and m_g otherwise.
Express y_g as an affine combination of labels of each chosen slot.
Multilinearity and (1), with sums of affine coefficients equal to 1, imply

    tau(P product_{g in J} L_y_g) = 3,  P=product_g L_y_g^m_g.   (2)

The *same actual tuple* y works for all 28 identities. Since L_y_g^5=0
in A and every type occurs in a good triple, necessarily 0<=m_g<=3.
If the common projection is u_g, also

    sum_g m_g=13,   sum_g (2m_g+1)u_g=0.                       (3)

No assumption on maximal representatives' singleton rank or cubic rank is
needed. The original affine-slot argument is field-uniform; (2)-(3) are its
p=5 specialization.

## 3. Exact rank-free compressed moment interpolation

Remove one actual singleton y_g per type and pair the remaining positions
within type. Let the thirteen pair sums be a_i in F_5^4, S=sum a_i=-sum y_g.
In the group algebra the coefficient function q of product_i (1-[a_i])
is the thirteen iterated finite differences of delta_0, so q is polynomial
of degree at most three. Complementing the subset of pair positions gives
q(S-t)=-q(t). The centered polynomial Q(z)=q(S/2+z) is therefore odd,
with twenty cubic and four linear coefficients. For all 256 masks E of
binary-zero singleton subset,

    Q((sum y_g)/2 - sum_{g in E} y_g) =
      1 if E empty, -1 if E full, 0 otherwise.                (4)

Indeed any other matching zero-sum subsequence contradicts minimality;
the endpoint sums are contributed uniquely by the empty/full sets.
This holds for every actual choice of singletons and arbitrary pairing.
In particular it holds for the maximal representatives used in (2).

Choose coordinates with R the last axis and the given projected labels u.
All possible representatives are y_g=(u_g,x_g). The first greedily
independent projected labels form a basis, so a linear shear sets their
three lift coordinates to zero. Scaling the last axis normalizes the
first nonzero of the other nine coordinates to one, or leaves all nine
zero. This gives exactly 1+(5^9-1)/4=488282 assignments per projected
type. It does NOT assume that the full tuple spans four dimensions.

The executable LiftCensus144.cpp generates all 128 complementary mask
representatives (last position omitted) and tests the literal affine
system (4) in 24 unknowns by exact F_5 Gaussian elimination. It groups
equal projected centered arguments up to sign, combines repeated zero
equations and checks collisions with the nonzero empty-mask target.
Complementation is justified by the oddness of Q. Field operations are
bit-sliced (four mutually exclusive masks for nonzero residues); all
scalar addition and nonzero scaling cases, and 1000 independent scalar
Gaussian systems, are calibrated. The rank of the coefficient matrix is
retained.

### Type 0: the rigid full interpolation rank cases

On the first projected shape a polynomial independent of the last
coordinate solves (4) for *all* lifts. Explicitly, in quotient coordinates,

    Q_0(x,y,z)=4(x^3+y^3+z^3)
      +3(x^2 y+x y^2+x z^2+y z^2)+4xyz+3(x+y+z).

This is verified on all 256 binary-zero masks. Whenever the interpolation
coefficient rank is 24, uniqueness forces Q=Q_0.

This case is impossible by a short covariance identity. Write delta_0(z)
as product_j(1-z_j^4), with leading degree-16 component f_16.
Centering the thirteen difference factors gives

    Q(z)=product_i (translation_{a_i/2}-translation_{-a_i/2}) delta_0(z).
    Q_3=product_i D_{a_i} f_16,
    Q_1=(1/24) sum_i D_{a_i}^2 Q_3,                          (5)

where D_a is directional differentiation. To justify (5), expand each
translation via its multivariate binomial formula, grouped by the total
degree drop. Each centered factor has only odd drops, its drop-one term
is D_a and drop-three term D_a^3/24; two drop-three factors or one
drop-five-or-more factor exceed degree sixteen, and all lower homogeneous
components of delta_0 have degree at most twelve. Thus no factorial
divisions by multiples of five are involved.

Under the common-line hypothesis each pair sum projects to 2u_g.
Since Q_3=Q_{0,3} is independent of the lift coordinate, (5) depends only
on the six distinct projected pair directions 2v with
v in (1,5,25,31,26,30). Let n in Z_{\ge0}^6 count these thirteen pairs.
The three projected total equations and three linear coefficient equations
in (5) give M n=b over F_5, where

    M=[[2,0,0,2,2,0],[0,2,0,2,0,2],[0,0,2,2,2,2],
       [4,1,1,1,0,0],[1,4,1,1,0,0],[0,0,4,1,1,1]]
    b=[4,4,2,3,3,3]
    M^{-1}=[[4,4,0,2,0,2],[4,4,0,0,2,2],[0,0,4,0,0,2],
            [0,0,1,3,3,3],[4,1,4,0,2,0],[1,4,4,2,0,0]].

The replay derives M and b from the explicit polynomial and labels and
checks the inverse. Thus n_i=4 mod 5 for all six i, forcing sum n_i>=24>13.
This removes every full interpolation rank type-0 lift; no low-dimensional
cubic-classification theorem is used. Retain all rank-deficient lifts,
including the zero lift. This explicit version of the rigid covariance
obstruction is compatible with A41's field-uniform theorem.

## 4. Complete finite terminal

The 576 binary symmetries comprise arbitrary row permutations (three
nonzero high-bit values), a common GL(2,2) on low indices, and independent
two-bit shifts of the first two rows with the third shift their XOR.
Each comes from an invertible linear change of the four binary coordinates.
They preserve the mask equations, good triples, and admissible profiles.
For each fixed quotient shape, the stabilizing subgroup is obtained by
normalizing the relabeled projected tuple in its first greedy basis.
For each stabilizer element reindex lifts, undo the projected basis
change, shear the three pivot lift entries to zero and scale the first
nonzero remaining entry to one. The least resulting tuple is a canonical
representative. This covers all possible lifts; the finite test does not
assume that every compression has rank four, full span, or at most one
double row.

| Type | Normalized lifts tested | Consistent | Retained after covariance | Stabilizer | Canonical lifts | Nonzero degree-13 leaves |
|---|---:|---:|---:|---:|---:|---:|
| 0 | 488282 | 488282 | 3217 | 16 | 358 | 1698986 |
| 1 | 488282 | 3125 | 3125 | 24 | 227 | 1255638 |
| 2 | 488282 | 3125 | 3125 | 6 | 527 | 3397523 |
| 3 | 488282 | 2 | 2 | 2 | 2 | 11669 |

For each representative, PureProfiles144.cpp enumerates m_g=0,1,2,3.
The exact suffix reachability array, indexed by remaining number of
factors and required projected sum, prunes only infeasible choices under
(3). A second pruning rule discards zero partial products in A, since
multiplication cannot restore nonzero. All products are computed in the
literal truncated polynomial ring, degree by degree with base-five
exponent encoding. At every remaining degree-13 leaf calculate all 28
coefficients in (2) by pairing the 20 monomial coefficients with the
complementary exponents of the corresponding triple product. No leaf
satisfies all 28. The four listed projection shapes are thus excluded.

For the exceptional explicit domain tuple, each fiber is still collinear.
The maximal representative has only four possible choices across the
two varying fibers. Test all four without any projected-sum pruning
(use zero projected labels for the reachability test), only sum m_g=13
and m_g<=3. There are 2800542 nonzero degree-13 leaves and no solution.

Combined: 1114 canonical lifts plus four exceptional representatives,
32393909 recursion nodes, 978623 zero-product prunes, 9164358 nonzero
degree-13 leaves, **zero survivors**. This is substantially smaller
than testing every profile against the individual original endpoint cases.
It also eliminates arbitrary lifts beyond the original domains.

## 5. Application to the frozen 966 one-/zero-double raw domains

Use the rank-free puncture domains established in the A48/A47 route.
These domains contain every actual label of its binary type without
assuming any rank of the replacement compression. The optional coverage
test in replay.py reads the raw endpoint files, NOT their pair-sum
filter. Inputs:

* 256 one-double cases, SHA256
  4db7383d4cb20555e451cd28fc0d2f02f0f72915c8d9052eaad9503178865f82;
  artifact 16392962836, case-01/direct-domains.out.
* 710 zero-double cases, SHA256
  4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376;
  artifact 16393792973, case-01/direct-domains.out.

Every individual raw domain is collinear. All nontrivial directions
across a tuple coincide except at zero-double index 674 (zero-based),
whose domains are exactly the exceptional sets in Section 1. For the other
965 tuples, project the singleton labels modulo that direction, express
the rank-three tuple in its greedy basis, and minimize over the 576
binary symmetries. The four resulting projected types have counts
269,168,527,1. Thus the theorem covers all 966 raw cases, independently
of how their maximal representatives change singleton span, tensor rank
or number of double rows. This step uses the frozen input coverage, not
an assumption that the initial census itself is complete.

## 6. Reproduction and scope

From sims/common-line144:

    python3 replay.py
    python3 replay.py /path/to/one/direct-domains.out /path/to/zero/direct-domains.out
    lean --error=hasSorry -DwarningAsError=true CommonLine144.lean

First command requires only Python 3 and a C++17 compiler and checks the
four universal statements plus the explicit exception. Second checks
their application to the frozen raw domains as well. Both local replays
passed. Seven Lean kernel checks passed: literal 256 mask evaluations,
matrix inverse, six counts, natural count contradiction, affine matching
budget, unique triple census, and Fourier scale. They use no sorry or
native_decide. The C++ exhaustive loops and mathematical Fourier/affine
arguments are not end-to-end kernel formalized.

Files (Git blobs tested locally): LiftCensus144.cpp
fbaf7bbe66fe4c3ba6c1e1b5253c4deb77c10f7d; PureProfiles144.cpp
4f916961baf6aba74b45c2862323ca35a2ab570c; replay.py
32ca4c904ba4339e4c4d843778d39e9a7493a44b; CommonLine144.lean
134d50c95b26490dbba18b0d389acdc63b968828.

Related: [A41 maximal-representative lemma](maximal-representative-slots-agent41.md),
[A41 uniform covariance](rigid-covariance-agent41.md),
[A47 rank-free puncture pencil](puncture-pencil-agent47.md).
The new contribution is a rank-free quotient-lift census and four universal
projected obstructions, using projected total and pure-profile identities
instead of revisiting all original maximal-representative tuples or searching
pair sums. It replaces the final one-/zero-double terminal for the frozen
data, not the initial label classification, the two-/three-double branches,
or the binary family reduction. No claim of independently verified original
Davenport value or new counted open-problem solution is made at this
checkpoint.
