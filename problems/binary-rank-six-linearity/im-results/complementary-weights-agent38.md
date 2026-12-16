# Complete complementary-weight classification in binary rank six

Let K be a finite field of characteristic two. Let U⊂K² be a six-dimensional
F_2-subspace spanning K², and suppose every point of its projective support
has weight at least two. The cases involving a point of weight greater
than two have the following complete classification up to GL(2,K).

1. A weight-four point gives U=A×B with dim A=4 and dim B=2. Either
   U is F_4-linear (after a scalar coordinate normalization), or its support
   is an F_16-subline. In fact the latter case is also geometrically F_4-linear.
2. A weight-three point gives either U=λF_8×μF_8, whose support is an
   F_8-subline, or U=A×A where A is a scaled binary hyperplane of F_16,
   whose support is an F_16-subline.

The statements concern geometric field of linearity; an individual
rank-six representation of an F_16-subline need not itself be F_4-linear.

## 1. Why the two complementary cases exhaust heavier weights

Distinct point fibres are binary subspaces with trivial intersection, so
their dimensions sum to at most six. Since the support spans K² and every
positive weight is at least two, no point can have weight five or six.
If the maximum is four, every other weight is two, giving complementary
fibres. If the maximum is three, write 63=7N_3+3N_2; thus N_3 is a
positive multiple of three. In particular two distinct weight-three
fibres exist and are complementary. A K-linear coordinate change sends
either complementary pair to the coordinate axes and gives U=A×B.

## 2. The 4+2 case

Suppose dim A=4 and dim B=2. Scale the second coordinate so that
B=span_F2{1,t}, with t∉F_2. For every a∈A*, the point represented by (a,1)
has positive weight. Its fibre has dimension at most two, because its
projection to B is injective, so by hypothesis it has dimension exactly
two. That means its second-coordinate projection equals all of B. In
particular (ta,t)∈U, and hence ta∈A. Thus tA⊆A and, by finite dimension,
tA=A.

It follows that A is a vector space over E=F_2(t). Consequently
[E:F_2] divides dim_F2 A=4. This degree is greater than one, hence is
either two or four.

If E=F_4, then B=F_4 and A is F_4-linear; therefore A×B is F_4-linear.
If E=F_16, then A=λF_16. After scaling the first coordinate, U=F_16×B
with B a binary two-space inside F_16. Its projective support is exactly
PG(1,F_16): every nonzero slope is obtained using any fixed nonzero b∈B
and an appropriate a∈F_16*. Thus it has geometric field F_16.

## 3. Multiplicative stabilizer of a binary three-space

For a nonzero binary subspace B⊂K, set

E_B={c∈K:cB⊆B}.

This is a finite subfield of K: it contains F_2 and is closed under addition
and multiplication; a nonzero c acts injectively on finite B, hence
cB=B and c^(−1)B=B. If dim_F2 B=3, its field degree divides three. Thus
E_B=F_2 or E_B=F_8, and |E_B*| equals one or seven.

## 4. The 3+3 case forces A and B to be scalar equivalent

Suppose dim A=dim B=3. For each nonzero finite slope c, its weight is
dim(A∩c^(−1)B), which is two or three whenever positive. Counting the
49 ordered pairs (a,b)∈A*×B* yields

49=3M_2+7M_3,

where M_i counts nonzero finite slopes of weight i. Therefore M_3≡1
modulo three. A slope has weight three exactly when B=cA. If any such
slope exists, all of them form a multiplicative coset of E_A*, and thus
M_3 is one or seven. The counting congruence in particular shows M_3>0,
so rescaling one coordinate lets us assume A=B.

If E_A=F_8 then A=λF_8, giving the F_8-subline case. Assume henceforth
E_A=F_2.

## 5. Critical expansion gives the F_16 case

Choose u∈A*. Since A* has seven elements while uF_4* has at most three,
there exists v∈A* such that t=v/u does not lie in F_4 (interpreting this
as t∉K∩F_4 inside an algebraic closure). Then t has degree at least three
over F_2, and A∩tA is nonzero. Its dimension cannot be one by hypothesis
and cannot be three because E_A=F_2. Hence it has dimension two.

Let Z=A∩t^(−1)A. Both Z and tZ are two-dimensional subspaces of A, so
Z∩tZ contains a nonzero vector. Write that vector as tw with w∈Z.
Since tw∈Z as well, we have w,tw,t²w∈A. The degree of t exceeds two,
so these vectors are independent, and

A=w·span_F2{1,t,t²}.

If t has degree at least five, then 1,t,t²,t³,t⁴ are independent and
A∩t²A has dimension one, a contradiction. If t has degree three, then
A=wF_8, contrary to E_A=F_2. The only remaining possibility is degree
four. Thus A is a scaled three-dimensional hyperplane of F_16.

After rescaling, A⊂F_16. For every c∈F_16*, two hyperplanes A and cA in
the four-dimensional binary space F_16 intersect in dimension at least
two. For c∉F_16, their intersection is zero, because any nonzero relation
a=cb with a,b∈A would imply c=a/b∈F_16. Consequently A×A has support
exactly PG(1,F_16), completing the classification.

## 6. Consequence once the uniform weight-two case is classified

If a separate proof establishes that a uniform weight-two binary rank-six
subspace is F_4-linear, the preceding argument completes all rank-six
no-weight-one cases: every such projective support has geometric field
of linearity containing F_4 or F_8 (and the mixed 3+3 exceptional
representation has full F_16-subline support).

For K=F_(2^n) with odd n, the F_4 and F_16 cases are absent. Therefore
the only possible heavier-weight case is the F_8-subline, requiring 3|n.
In particular, for n=7 the independently certified absence of a uniform
weight-two subspace completes the nonexistence theorem.
