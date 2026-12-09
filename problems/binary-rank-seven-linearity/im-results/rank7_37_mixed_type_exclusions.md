# Exclusion of the 37-point rank-seven case

Let K be any characteristic-two field. Suppose U⊂K² has binary rank
seven, four weight-three points, and thirty-three weight-two points.
Its support has size 37. Any hyperplane has the same support.
We prove that no such U exists. The argument works over every field
of characteristic two, including infinite fields.

The scalar-type profiles and their dot-product interpretation are proved
in [the 33-point manuscript](rank7_33_point_classification.md). A hyperplane containing two heavy
fibres is A×B with A,B binary three-spaces. If they had the same scalar
type, its size would be one of 9,17,33,41,45, not 37. Thus the four
heavy scalar types are different. For each pair,

    M_1+M_2=35,    M_1+3M_2=49,

so the weighted dot product of their two-space profiles is seven.

Use the following abbreviations only within this proof:

- F: a scalar F_8, profile (7).
- H: an F_16 hyperplane, profile (3,3,1_F4).
- P: a progression <1,t,t²>, with 1,t,...,t⁴ independent, profile (3,1⁴).
- Q: F_4+F_2v with v∉F_16, profile (1_F4,1⁶).
- S: a Sidon three-space, profile (1⁷).

## 1. Immediate restrictions

No H type occurs: all its weighted dot products are multiples of three,
whereas seven is required. A Q–S pair has dot product at most six and
is impossible. Section 6 below excludes F types by the companion
cubic-field-fibre argument, included here in its binary specialization.
The remaining arguments therefore
concern P, Q and S.

## 2. A Q–Q pair never has dot product seven

If A,B of type Q share no generic two-space type, their dot product is
three, coming from their F_4 lines. Otherwise scale them so that they
contain a common generic two-space D. Then both are hyperplanes of
C=F_4D, of binary dimension four: each has the form D+cF_4 for some
c∈D*.

The stabilizer of C is F_4. If it were F_16, both A and B would be
F_16 hyperplanes, excluded by their type. Every scalar aligning generic
two-spaces in A and B must stabilize their F_4 span C, so belongs to
F_4*.

For each λ∈F_4*, A∩λB has dimension two. Dimension three would make
A,B scalar equivalent. This intersection is generic: A and B have
different unique F_4 lines. Indeed, the three binary hyperplanes of C
containing any fixed F_4 line form one F_4* orbit, so equal F_4 lines
would also make A,B scalar equivalent.

The three λ give distinct common generic types, because each Q profile
has multiplicity one on every generic type. Thus the weighted dot
product is exactly 3+3=6. Neither possibility gives seven.

## 3. A P–Q pair descends to F_64 and is impossible

The maximum possible dot product is 3+4=7. Equality means that all
five generic two-types of the progression occur in the Q profile.
Normalize

    A=<1,t,t²>,  B=F_4+F_2v,

where t has degree at least five or is transcendental, and v∉F_16.

The repeated type <1,t> occurs in B. Every generic two-space in B has
two generators which are independent over F_4 inside the F_4-plane
<1,v>_(F4). The ratio of those generators is a nonconstant fractional
linear transform of v over F_4. Therefore t is such a transform of v,
and F_4(t)=F_4(v).

The distinct type <1,t²> also occurs in B. Consequently t² is another
fractional linear transform of t over F_4. Writing

    t²=(αt+β)/(γt+δ)

gives a nonzero polynomial relation of degree at most three over F_4.
The parameter cannot have degree one or two over F_4, since that would
place it in F_16. Hence t,v∈F_64 after normalization, and A×B⊂F_64².

This rank-six core has 28 singleton directions. Any no-weight-one
rank-seven extension must repair two fixed distinct singleton directions
P,Q. If c+W is its extra coset, choose w_1,w_2∈W such that
c+w_1∈KP and c+w_2∈KQ. The two independent affine equations have
coefficients in F_64, so c∈F_64². Thus U⊂F_64².

A rank-seven binary subspace of F_64² meets every F_64 line, since
7+6−12=1. It therefore has 65 support points, contradicting 37.

## 4. A P–S pair is impossible by six univariate gcds

Again dot product seven is the maximum, so a Sidon three-space B must
contain all five two-types of A=<1,t,t²>. Normalize its unique plane
of type <1,t> to be exactly D=<1,t>. Its plane of type <1,t²>
intersects D in a nonzero vector u∈{1,t,t+1}. Thus

    B=D+(u/v)<1,t²>,   v∈{1,t²,t²+1}.

There are only nine possibilities. After clearing the common denominator
v, their bases are

    <v,tv,N>,

where N=ut² when v=1, and N=u otherwise.

For three of these candidates the two-space profile already contains a
permanent repeated type over F_2(t), so they cannot specialize to a
Sidon space. For each of the other six, impose containment of the five
two-types of A as follows. Fix independent x,y in a representative
two-space of A. For each of the seven planes R of B, and each ordered
pair of distinct nonzero r,s∈R, the equation

    yr+xs=0

is exactly the equality of the corresponding ratios. Multiplying these
42 expressions gives a polynomial which vanishes whenever that A type
occurs in B. Take the gcd of these products for the five A types.
All denominator and basis factors of degree at most four are nonzero
at the allowed t and can be removed.

For each of the six candidates, the resulting gcd is exactly

    1+t+t²+⋯+t^30.

The complete certificate is [`rank7_profile_pair_constraints.py`](../sims/rank7_profile_pair_constraints.py), using
exact bit-polynomial arithmetic only. It asserts this output in all six
cases. Therefore t∈F_32, and the normalized A and B both lie in F_32.
Their rank-six direct product meets every F_32 line and has support
size 33, contradicting the required size 37.

## 5. Four P types are impossible

After the preceding exclusions, any occurrence of a P type would force
all four heavy types to be P. Their repeated two-types are distinct,
because that type determines the progression three-space up to scalar.

For two such profiles, let k be the size of the intersection of their
five-element supports. The weighted dot product is

    k+2·1_(first repeated type in second support)
      +2·1_(second repeated type in first support).

It equals seven only when both repeated types belong to both supports
and k=3. But with four profiles, every support must contain all four
distinct repeated types, giving pairwise intersection at least four.
This contradiction excludes the all-P case.

## 6. Excluding an F_8 heavy fibre

Suppose one heavy fibre has scalar type F=F_8. Choose a weight-two
fibre, and normalize their direct sum to S=F×B, with B=<1,b>.
If b∉F, S has 21 singleton directions in three rows, indexed by
the three nonzero elements c∈B. In row c, scale the second coordinate
by c^(-1), writing B/c=<1,d> with d∉F.

For any nonzero quotient coset (x,y)+S in U/S, one has x∉F, since
the vertical fibre of U is exactly B. Meeting the direction K(a,1)
with a∈F* requires, modulo F,

    x_bar=a(y_bar+δ d_bar),    δ∈F_2.

For each δ there is at most one a, so a coset meets at most two
directions per row, or six in total. The three nonzero cosets of the
binary two-dimensional quotient U/S cover at most 18 of the 21
singletons. This contradicts the no-weight-one hypothesis. Therefore
every weight-two fibre has the scalar type of a binary plane in F_8.

There is only one F_8-type heavy fibre: two would span F_8² and give
at least nine weight-three points. Fix a binary two-space B_0⊂F_8
containing 1. Its stabilizer is F_2, and all seven binary planes of
F_8 are scalar equivalent. Consider the binary subspace

    R={v∈K²:B_0v⊂U}.

Each of the 33 weight-two fibres contributes one nonzero vector to
R, and the unique F_8-type heavy fibre contributes seven. Each of the
other three heavy fibres contributes zero or one: two distinct copies
of B_0 inside one three-space intersect nontrivially, have relative
scalar in F_8, and span a whole F_8 line, contrary to its different
type. Thus |R|=41+k for 0≤k≤3, impossible for a binary subspace.
This excludes F.

## 7. The final all-Sidon case

Every hypothetical 37-point example must now have four distinct Sidon
three-space scalar types with the same seven two-space types. Those
types give the same 42 nonidentity ratios.

The universal ratio-polynomial lemma excludes this. For a binary
three-space A, write its subspace polynomial as

    P_A(X)=X^8+aX^4+bX²+cX,   c≠0,

and its monic ratio polynomial as

    R_A(T)=∏_(x,y∈A*,x≠y)(T+y/x).

Put I=a^7/c^4, L=a²b/c², M=ab^4/c^4, J=b^7/c^6. If r_i denotes
the coefficient of T^i, an exact norm identity gives

    r_38=M,  r_36=J+L,
    r_30=I+M+L²,  r_28=1+J+L²+L³.

The identity is proved and checked by the seven-by-seven multiplication
matrix in [the ratio-polynomial manuscript](three-space-ratio-polynomial.md) and the
standard-library certificate [`check_ratio_polynomial.py`](../sims/check_ratio_polynomial.py).
It is a polynomial identity over characteristic two, with no numerical
field sampling.

The invariants satisfy L J=M². Consequently every possible L satisfies

    L²+r_36 L+r_38²=0,

so a fixed R allows at most TWO L values. The cubic identity
L³+L²+L=r_28+1+r_36 supplies an additional check but is not needed
for this sharper bound.

For fixed L, both I and J are fixed. These determine the scalar class.
If a_A≠0, put r=a_B/a_A, s=c_B/c_A; equality of I gives r^7=s^4,
and α=r²/s satisfies α⁴=r, α⁷=s. Equality of L gives
b_B=α⁶b_A, including the zero case, so B=αA. If a_A=0, equality
of I gives a_B=0; when b_A≠0, equality of J gives r^7=s^6 for
r=b_B/b_A, s=c_B/c_A, and α=s/r again gives B=αA. If a=b=0,
both spaces are scalar copies of F_8. Thus at most two scalar
classes have one fixed ratio polynomial.

For a Sidon three-space the 42 nonidentity ratios are distinct, and
the seven generic two-types determine this monic polynomial. Four
distinct Sidon classes with the same profile contradict the bound
of two. This excludes the last case and proves nonexistence of U.
