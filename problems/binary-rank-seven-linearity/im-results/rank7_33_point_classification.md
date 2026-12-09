# The 33-point branch in binary rank seven

## Theorem

Let K be any field of characteristic two. Let U⊂K² have binary
dimension seven and only pointweights two and three. If it has seven
weight-three points, then its support is projectively equivalent to
PG(1,F_32). In particular F_32⊂K.

The proof has two parts. An elementary scalar-type count forces a
rank-six hyperplane containing three weight-three fibres. Its defining
subspace is A×A with A a three-term geometric progression. A complete
15-case univariate polynomial certificate then forces the progression
parameter into F_32. No search over ambient field sizes is used.

## 1. Scalar-type profiles of binary three-spaces

For a binary three-space A⊂K, record the scalar types of its seven
binary two-subspaces, with their multiplicities. A two-space has
stabilizer F_2 unless it is a scalar copy of F_4; the latter type has
stabilizer of order four. A three-space has stabilizer F_2 or F_8.

The possibilities for this profile are:

| Three-space type | Profile of its two-space types |
|---|---|
| A scalar copy of F_8 | One generic type, multiplicity 7 |
| A scaled hyperplane of F_16 | Two generic types of multiplicity 3, and one F_4 type |
| span{1,t,t²}, deg(t)≥5 or t transcendental | One generic type of multiplicity 3, and four other generic types of multiplicity 1 |
| F_4+F_2v, v∉F_16, up to scale | One F_4 type and six distinct generic types |
| The remaining case | Seven distinct generic types |

Here a generic type means a two-space not scalar equivalent to F_4.
Throughout the proof, a condition deg(t)≥5 includes transcendental t;
its precise meaning is that 1,t,t²,t³,t⁴ are binary independent.
Stabilizers are finite fields even when K is infinite, since evaluation
at one nonzero vector embeds a stabilizer into the finite subspace.

These profiles follow directly from the critical-expansion lemma.
If two distinct two-subspaces D,D' of A are scalar equivalent, write
D'=tD. Then A∩tA has dimension at least two. If it has dimension
three, A is a scalar copy of F_8. Otherwise it has dimension two.
The scalar t cannot have degree two for a repetition of distinct
two-spaces. In that case F_4D=D+tD⊂A. If D is not an F_4 line,
F_4D has binary dimension four, impossible inside A. If D is an
F_4 line, then tD=D, contrary to distinctness.
If A∩tA has dimension two and deg(t)>2, put Z=A∩t^(-1)A. The two
planes Z,tZ in A intersect nontrivially; this gives independent
w,tw,t²w∈A, hence A=w span{1,t,t²}. If t has degree three, this is
a copy of F_8; if degree four, a hyperplane of F_16. If t has degree
two, A∩tA is F_4-linear, so A contains an F_4 line.

If A contains an F_4 line, scale it to write A=F_4+F_2v. For v∈F_16
it is a hyperplane of F_16. Otherwise no two generic two-subspaces of
A can have the same type: such a repetition would produce the preceding
critical expansion, which gives either an F_8, an F_16 hyperplane, or
a progression of degree at least five. The first cannot contain F_4,
the second contradicts v∉F_16, and the last cannot contain an F_4 line.
For the last assertion, two degree-at-most-two polynomials u,v in t
with v/u∈F_4\F_2 would give the nonzero relation u²+uv+v²=0 of degree
at most four, impossible when deg(t)≥5.

For the progression A=span{1,t,t²}, its seven two-subspaces are

    <1,t>, <1,t²>, <1,t+t²>, <t,t²>,
    <t,1+t²>, <t²,1+t>, <1+t,t+t²>.

The first, fourth and seventh are scalar equivalent. The other four
types are distinct and different from this repeated type. This can
be checked from the displayed bases by cross multiplication; every
potential relation has degree at most four, so the check over F_2(t)
remains valid at every parameter of degree at least five.

The F_16 profile can also be counted directly. Its fifteen binary
hyperplanes are scalar equivalent. Each contains exactly one F_4
line. The thirty remaining binary two-spaces of F_16 split into two
scalar orbits of size fifteen; double-counting containment in the
fifteen hyperplanes gives three members of each orbit in every
hyperplane. The F_8 profile follows from its transitive scalar action
on its seven binary hyperplanes.

Finally, the repeated two-space type uniquely determines the scalar
type of a progression three-space. If <1,t'> and <1,t> are scalar
equivalent, then t' is one of the six fractional transforms generated
by t↦t+1 and t↦1/t. The first leaves span{1,t,t²} unchanged, and the
second changes it only by the scalar t^(-2).

## 2. Intersections are dot products of profiles

Suppose A,B are binary three-spaces of different scalar types. Their
mixed pointweights in A×B are one or two. For each two-space type D,
let m_A(D),m_B(D) be its multiplicities in the two profiles, and let
s(D)=1 for a generic type and s(D)=3 for the F_4 type. Then the number
of mixed weight-two points is

    M_2=Σ_D s(D)m_A(D)m_B(D).                 (1)

Indeed, for each scalar-equivalent pair of two-spaces S⊂A,T⊂B, there
are exactly |Stab(S)*| scalars c with S=cT. Since A and B have different
types, A∩cB cannot have dimension three; it is exactly S. This gives
the claimed bijective count.

For reference, the same count in A×A gives the support sizes

    9,17,33,41,45

in the five rows of the table. To see this without an orbit-classification
theorem, the weighted sum of squared profile entries counts the
two-subspaces of every A∩cA. Each full three-dimensional intersection
contributes seven, so subtract 7|Stab(A)*| to get M_2. Then
49=M_1+3M_2+7M_3, M_3=|Stab(A)*|, determines the support size.

## 3. Seven heavy fibres cannot have seven different scalar types

Counting gives |L_U|=33. Any hyperplane W of U meets every fibre, so
L_W=L_U. In particular any two weight-three fibres span a rank-six
hyperplane W=A×B with support size 33.

Suppose all seven heavy fibres have different scalar types. In every
such pair, the nonzero finite slopes satisfy

    M_1+M_2=31,    M_1+3M_2=49,

so M_2=9. Thus every pair of profiles has weighted dot product nine.

An F_8 profile gives a dot product divisible by seven, so none occurs.
A profile of seven distinct generic types gives dot product at most
seven with a progression, at most six with an F_4+v type, at most
seven with another such seven-distinct profile, and at most six with
an F_16 profile. It cannot occur either.

An F_16-hyperplane profile cannot occur. A progression's repeated type
has field degree at least five and cannot equal either generic F_16
type, so the dot product is at most six. For an F_4+v type outside
F_16, none of its generic two-types can lie in F_16: a common such
two-space D would make F_4D a scaled F_16 containing the whole
three-space. Its dot product with the F_16 profile is therefore only
three. Two F_16 hyperplanes would have the same scalar type, contrary
to the supposition.

Only progression types and F_4+v types remain, and they cannot mix:
their dot product is at most 3+4=7.

If all seven are F_4+v types, dot product nine means that all share
the same six generic two-types (three comes from the F_4 type).
Normalize a common generic two-space D in each. Each three-space is
then a hyperplane of the same four-dimensional binary space F_4D:
its F_4 line meets D in a nonzero c, so the three-space is
D+cF_4⊂F_4D.
That space has fifteen binary hyperplanes, and multiplication by
F_4* acts freely in orbits of size three. There are consequently at
most five scalar types, contradicting seven.

If all seven are progression types, their repeated two-types are
distinct, because that repeated type determines the three-space type.
For two profiles with different repeated types, dot product nine is
possible only when their five-element supports agree: both repeated
types must occur in the other's support, contributing 3+3, and the
other three types must coincide. Thus all seven repeated types would
belong to one five-element support, again impossible.

Some two heavy fibres therefore have the same scalar type. Their
rank-six span contains a third heavy fibre and is equivalent to A×A.
Since its support has size 33, the table forces

    A=span{1,t,t²},    [F_2(t):F_2]≥5.

## 4. Only fifteen cosets need be considered

Write W=A×A and U=W+F_2c. Let

    P=(1,t²),  Q=(t²,1),  D=1+t^4.

P and Q are singleton directions of W: degree at least five makes
1,t,t²,t³,t⁴ independent. Since U has no weight-one point, the coset
c+W must meet both KP and KQ.

Any such coset has a representative in KP obtained by projecting an
element of W onto KP along KQ. The projection of (x,y) is

    ((x+t²y)/D) P.

The kernel of this projection modulo W is exactly the binary span of
P,Q: W meets KP and KQ in dimension one each. A complement of that
span in W is generated by (t,0),(t²,0),(0,t),(0,t²). Therefore the
sixteen possible quotient cosets have representatives

    c_N=(N/D, Nt²/D),   N∈span{t,t²,t³,t⁴}.

N=0 is W itself. The other fifteen are distinct and nonzero for every
parameter of degree at least five. No additional ambient-field cosets
are possible: the projection argument solved both incidence conditions
exactly over K.

## 5. The derivative certificate forces F_32

For each nonzero N define the polynomial

    F_N(T)=∏_(a,b)∈A×A
              ((Nt²+Db)+(N+Da)T).

It is D^64 times the direction polynomial of c_N+W. In any valid U,
the number of coset vectors on an occupied direction is 2^(w_U−1),
which is even because w_U≥2. The coset avoids the two axes, whose
weights already equal three in W. Hence every root of F_N has even
multiplicity, and

    F_N'(T)=0.                               (2)

Compute the gcd in F_2[t] of the coefficients of odd powers of T in
F_N. Remove all factors of degrees at most four, which are nonzero
at the allowed parameters. For every one of the fifteen N, the
remaining gcd is exactly

    Φ(t)=1+t+t²+⋯+t^30.                      (3)

This is the entire exact calculation implemented in
[`rank7_progression_extension.py`](../sims/rank7_progression_extension.py). It uses bit-polynomial addition,
multiplication, Euclidean gcd, and exact division only. The removed
factors are the eight irreducible binary polynomials of degrees one
through four. The script asserts (3) independently for all fifteen
cosets and checks the displayed progression profile over F_2(t), with
all cross-multiplication polynomials of degree at most four. Its runtime
is approximately one tenth of a second.

Thus (2) forces Φ(t)=0. Since (t+1)Φ(t)=t^31+1 and t≠1, the
parameter satisfies t^32=t and belongs to F_32\F_2. Both W and the
coset representative c_N therefore lie in F_32². The whole
seven-dimensional U lies in that ten-dimensional binary space.

Every F_32-line has binary dimension five, so it intersects U in
dimension at least 7+5−10=2. Consequently the support is the whole
PG(1,F_32), proving the theorem.

## Scope and remaining case

For finite ambient K, the main reduction and the separate [37-point exclusion](rank7_37_mixed_type_exclusions.md) now leave only (N3,N2,|L_U|)=(1,40,41). That unique-heavy case remains unresolved. The theorem above does not by itself exclude the 37-point case; its separate proof is essential.
