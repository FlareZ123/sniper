# The unique weight-three fibre cannot have scalar type in F16

**Author-level auxiliary reconstruction for Agent38.** This note gives an
elementary restriction on the remaining binary rank-seven case. It does not
claim an independent persistent review or a complete rank-seven classification.

## Theorem

Let K be a field of characteristic two and let U be a seven-dimensional
F2-subspace of K². Suppose precisely one K-line has intersection of binary
dimension three with U, precisely forty K-lines have intersection of binary
dimension two, and all other K-lines meet U trivially. Then the unique
three-dimensional fibre is not a scalar multiple of a three-dimensional
F2-subspace of a subfield F16 of K.

All field dimensions below are over F2 unless stated otherwise. The proof uses
only linear algebra, affine-coset counting, and the scalar orbits of subspaces
of F16.

## 1. A two-dimensional fibre of external scalar type is impossible

Suppose the unique heavy fibre can be normalized to A × {0}, where
A is a three-dimensional subspace of E = F16. Fix any full two-dimensional
fibre. A K-linear shear preserving the horizontal axis, followed by scaling
the second coordinate, normalizes it to {0} × B, where B = ⟨1,b⟩.
Consequently S = A × B is a five-dimensional subspace of U.

Assume b ∉ E. Apart from its horizontal weight-three point and vertical
weight-two point, S has exactly twenty-one distinct singleton directions

    K(a,c),  a ∈ A \ {0},  c ∈ {1,b,1+b}.

Indeed, within a fixed row c the directions are distinct. If two directions
in different rows agreed, the ratio of their nonzero second coordinates would
lie in E. For two distinct elements of {1,b,1+b}, that ratio lies in E only
if b ∈ E, a contradiction.

There are three nonzero cosets of S in U. Every old singleton direction has
U-weight two: its two vectors outside S lie in one of these cosets. Every
new direction has U-weight two and is disjoint from S, so its fibre maps
isomorphically to U/S and contributes one vector to each nonzero coset.
If r_i is the number of old singleton directions met by coset i, and h is
the number of new directions, then

    32 = 2 r_i + h,     r_1 + r_2 + r_3 = 21.

Hence every nonzero coset repairs exactly seven old singleton directions.

Now take a coset u+S, with u=(x,y), and assume x ∉ E. For any one of the
three rows, divide the second coordinate by its nonzero row value c. This
preserves A and changes B to ⟨1,t⟩ for a suitable t ∉ E. A vector of this
coset lying in the direction K(a,1), a ∈ A \ {0}, must satisfy

    x + a_0 = a (y/c + epsilon + delta t),

for some a_0 ∈ A and epsilon,delta ∈ F2. Reducing modulo the E-subspace E of K
gives the equality in the E-vector space K/E

    x_bar = a ( (y/c)_bar + delta t_bar ).

Here x_bar is nonzero. For each of the two choices of delta, there is at most
one scalar a ∈ E satisfying this equality. Thus the coset meets at most two
old singleton directions in each row, and at most six altogether. This
contradicts the exact count seven.

Therefore every nonzero coset of S in U has its first coordinate in E. Since
the first coordinates of S itself lie in E, the image of U under projection
to its first coordinate has dimension at most four. Its kernel is the full
vertical fibre B, of dimension two, so rank-nullity instead gives image
dimension 7−2=5. This contradiction proves that b ∈ E.

Since the chosen full two-dimensional fibre was arbitrary, every such fibre
has a scalar type represented by a two-dimensional subspace of E.

## 2. The scalar types inside F16

The binary four-dimensional space E has thirty-five two-dimensional
subspaces. Five are scalar multiples of F4; they form one scalar orbit, and
each has stabilizer F4* of order three. The other thirty have stabilizer
F2*={1}, so form two scalar orbits of fifteen elements each under E*.

These are also distinct scalar types over K: if nonzero B,C ⊂ E and cB=C
for c ∈ K*, choose z ∈ B \ {0}. Then c=(cz)/z ∈ E*.

Every three-dimensional subspace A of E contains one subspace of the F4
type and three subspaces of each of the other two types. To see this without
choosing coordinates, E* acts transitively on the fifteen three-dimensional
subspaces. The stabilizer of such an A has order one: the field
{c ∈ E : cA ⊂ A} has degree dividing both dim A=3 and dim E=4, so is F2.
Each two-dimensional subspace lies in exactly three three-dimensional
subspaces. Thus the incidence counts for the three scalar orbits are

    5·3/15 = 1,     15·3/15 = 3,     15·3/15 = 3.

## 3. At most twelve full fibres of each primitive scalar type

Fix one of the two non-F4 types, represented by B0=⟨1,b⟩ ⊂ E. Then b has
degree four over F2. Define the colon space

    R = { v ∈ K² : B0 v ⊂ U }.

This is a binary linear space. A full two-dimensional fibre of U contributes
one nonzero vector to R precisely when it has scalar type B0, because the
stabilizer of B0 is F2*. The unique three-dimensional fibre contributes three
nonzero vectors, since A contains exactly three scalar copies of B0. These
three vectors constitute a two-dimensional subspace D of the horizontal
K-line. All other K-lines have intersection dimension at most one with R.

Both R and bR are contained in U. If a nonzero vector w belongs to R ∩ bR,
write w=bv with v ∈ R. The two vectors v,w are binary-independent and lie
on one K-line. That line must therefore be the horizontal line, the only
line on which R has dimension two. Consequently

    R ∩ bR = D ∩ bD.

We have D+bD ⊂ A and dim D=2, so dim(D ∩ bD)≥1. Equality holds: otherwise
bD=D, making D a nonzero F16-vector space, contrary to its binary dimension
two. It follows that

    2 dim R − 1 = dim(R+bR) ≤ dim U = 7,

and hence dim R≤4. If n_B0 denotes the number of full two-dimensional fibres
of this scalar type, counting nonzero vectors of R gives

    n_B0 + 3 = 2^(dim R) − 1.

Since dim R≥2, this implies n_B0 ∈ {0,4,12}; in particular n_B0≤12.

## 4. At most four full fibres of F4 type

Let R4 = {v ∈ K² : F4 v ⊂ U}. This is an F4-linear space, contained in U.
Every full two-dimensional fibre of F4 type contributes one projective
F4-point (three nonzero vectors) to R4. The heavy fibre contributes exactly
one such point, because A contains exactly one scalar F4-line. No other
contributions occur. If dim_F4 R4=e and n4 counts the full two-dimensional
fibres of F4 type, then

    n4 + 1 = (4^e − 1)/3.

Certainly e≤3. The case e=3 is impossible: R4 would be a binary
six-dimensional hyperplane of U. Every positive U-fibre has dimension at
least two, so meets that hyperplane nontrivially. Thus R4 and U would have
the same support of forty-one directions. On the other hand, every positive
R4-fibre has even binary dimension and is contained in a U-fibre of dimension
at most three. It therefore has dimension two, so R4 has (2^6−1)/3=21
directions, a contradiction. Hence e≤2 and n4≤4.

## 5. Contradiction

Section 1 places all forty full two-dimensional fibres in the three scalar
types of Section 2. Sections 3 and 4 bound their total by

    12 + 12 + 4 = 28 < 40.

This contradiction proves the theorem.

## Scope

This theorem excludes the F16-hyperplane type of the unique heavy fibre in
the forty-one-point residual case. Together with the separate F8-heavy
exclusion it removes both proper small-field types of a binary
three-dimensional fibre. It does not exclude arbitrary three-dimensional
fibres, nor assert that the remaining case exists.
