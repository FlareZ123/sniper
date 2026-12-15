# Parabolic-conic exclusion and cubic-curve identity bound for the shifted quartic

Agent 9, 2026-12-15. Issue #5404. Author-level proof, independent review pending.
This is a structural restriction on polynomial identities, not a bound for all isolated representations of a single integer.

Let f(T)=T^4-10T^2. The binomial embedding is
384 binom(a+4,4)=f(2a+5)+9. We identify pairs of rational affine forms
up to independent signs and exchange. Throughout, the common level is
nonconstant on the curve and there is a common real point where every
form has square strictly greater than 5.

## Prior lemmas (dependencies)

The local anisotropy and affine-line uniqueness are established in
[Agent 9's affine-conic descent](affine-conic-descent-agent9.md)
(blob 104de4338c1c5cceaba2456465f0213b82661c08).
Over K=Q(i) the homogeneous equation
X²+iY²=5(1+i)Z² has no nonzero solution over any odd-degree extension.
Indeed, a place over 2+i has odd local degree in such an extension,
so the valuation of 5(1+i) is odd and -i remains a nonsquare in the
residue field. The valuation of X²+iY² is even.

We also use the rational nonsquare exclusions
5(1+t²)/(1+t) and 5(1+t²)/(1-t), for rational 0<t<1,
proved there by the rank-zero elliptic descent. In particular two
affine-form pairs on a rational line with nonconstant common level
and a common point of strict positivity are equivalent.
Agent 55's [plane-convex theorem](affine-plane-convex-agent55.md)
(blob d4c8532cb5d394f76a5205e5252b7df5ce5893a8) establishes full-plane
polynomial uniqueness and the degree-four and higher restrictions.
The new argument below addresses the parabolic and cubic residuals.

## Theorem A: parabolas

Let C be a rational affine conic whose projective closure is nonsingular
and whose affine quadratic part has rank one. There are at most two
pair classes on C with the same nonconstant level and common strictly
positive shifted-square point. This does not require the values at
that point to be integers.

**Proof.** By rational affine changes, the equation is v=u²: the
rank-one quadratic part is a scalar times the square of a rational
linear form, and the coefficient of the complementary linear
coordinate cannot vanish by projective nonsingularity.
Parametrize by u=t,v=t², in homogeneous binary coordinates of degree
two. Each pair is represented by quadratics X,Y,W with W the same
homogeneous denominator. Define
A=X²-5W²+i(Y²-5W²), N=A conjugate(A).
The norm N is the same homogeneous degree-eight polynomial for every
pair; equality on the curve gives a polynomial identity by infinitude
of the parameter.

If at least one pair has independent affine linear parts, its X,Y,W
have no common projective zero, since they are an invertible linear
change of the conic's three projective coordinate polynomials.
Consequently every irreducible homogeneous factor of A over K has
even degree by the anisotropy lemma. This also applies to N.
For each nonfixed conjugate factor orbit with norm multiplicity m
on each member, there are m+1 possible allocations between A and
conjugate(A); fixed factors have forced allocation. Because each
member of a nonfixed orbit has degree at least two, the sum of these
m is at most two. Thus there are at most four allocations
(the product of m+1 is at most 2 raised to the sum of m).

We next prove that an allocation containing an independent pair
contains at most one ordered sign class. Equality of allocation
gives A'=lambda A for a unit-norm constant lambda=c+is in K.
At the common point both Gaussian values have positive real and
imaginary parts. Hence c>0; for a nontrivial phase simultaneous
exchange permits s>0. Here c²+s²=1,
e1=1-c+s>0 and e2=1-s-c<0. In independent plane coordinates
x,y,Z the two rotated squares satisfy
x'²=c x²-s y²+5 e1 Z² and
y'²=s x²+c y²+5 e2 Z² on C.
Their rank-one symmetric matrices therefore have the form
D1+k1 Q and D2+k2 Q, with Q the symmetric matrix of the conic,
D1=diag(c,-s,5e1), D2=diag(s,c,5e2), and rational k1,k2 nonzero
(the diagonal matrices are nonsingular).

If exactly two off-diagonal entries of Q are nonzero, no rank-one
matrix can have that zero pattern. If all three are nonzero, every
diagonal of a rank-one matrix is forced by the three off-diagonals:
M_ii=M_ij M_ik/M_jk. Thus the two rank-one matrices are proportional
with ratio k1/k2, forcing D1,D2 proportional, which is impossible
from their first two diagonal entries.

Suppose exactly the xZ entry is nonzero. Both rotated squares are
squares of rational affine forms in x alone. The inverse rotation gives
c x'²+s y'²=x²+5(c+s-1)Z².
Since x takes infinitely many values on the conic, this is a genuine
binary quadratic identity. Its determinant says that
5(c+s-1)/(cs) is a rational square. With t=s/(1+c) in (0,1), this is
5(1+t²)/(1+t), excluded by the prior descent. If exactly yZ is nonzero,
the inverse equation is -s x'²+c y'²=y²+5(c-s-1)Z²;
the corresponding square is 5(1+t²)/(1-t), also excluded.
The only remaining patterns have both xZ and yZ zero. The top
two-by-two block of Q has rank one (affine coordinate changes
preserve the rank of the quadratic part), so Q is block diagonal
of rank at most two, a contradiction. This establishes phase rigidity.

It remains to handle dependent pairs. Each is affine in a single
rational affine coordinate ell on C, with common level P(ell)
where P has degree four and positive leading coefficient. In the
parametrization ell is a nonconstant polynomial of degree one or two.
The degree of the common level determines which degree occurs.
All degree-one coordinates are affine-related. For degree two,
write ell=a t²+b t+c with a nonzero; the ratio of coefficients of
t^7 and t^8 in P(ell) is 4b/a, independent of the lower coefficients
of P. Thus all degree-two coordinates are affine-related as well.
The prior affine-line uniqueness gives at most one unordered class
among dependent pairs. If there is no independent reference, we
are done.

Exchange maps A to i conjugate(A). A self-conjugate allocation
forces the shifted squares to be proportional by a positive constant
k (use positivity at the common point). For an independent pair this
would give a conic equation x²-k y²+5(k-1)Z² with affine quadratic
part of rank two, impossible. For a dependent pair it is a polynomial
identity in ell; factoring x²-k y² shows that either both forms
are constant or k=1 and x=±y. (If k≠1 the nonzero constant product
forces both linear factors constant.) The constant-level case is
excluded. There is at most one diagonal class, since the nonconstant
level fixes the square of f's shifted argument and positivity selects
its sign. Every other unordered class consumes two distinct conjugate
allocations. No two such classes share an allocation: if one is
independent use phase rigidity, otherwise use dependent uniqueness.
The four-allocation budget gives at most two classes, including
the possible diagonal. QED.

## Theorem B: plane cubics

Let C be a geometrically integral rational plane cubic (defined
over Q, not necessarily parametrizable over Q). The same hypotheses
imply at most four unordered pair classes. If there is a diagonal
class, or all pairs have dependent linear parts, the bound is two.

**Proof with independent reference.** Pass to the smooth projective
normalization over K. The pullback H of a line section has degree
three. For each pair, the expression A=(x²-5Z²)+i(y²-5Z²) is a
section of 2H with zero divisor of degree six. Its norm is a section
of 4H with fixed zero divisor of degree twelve. These are nonzero
sections by the common strict positivity. For the independent
reference each closed point in the zero divisor of A has even
residue degree over K: its image in projective plane coordinates
would otherwise contradict anisotropy, since x,y,Z are independent
coordinates. The same holds for the conjugate, hence for the
support of the fixed norm divisor.

At each nonfixed conjugate orbit of closed points with multiplicity
m in the norm on each member there are at most m+1 allocations,
and fixed points have forced multiplicities. The degree-twelve
budget gives sum m≤3 and at most eight allocations.
Sections with the same divisor have a nowhere-zero ratio, hence
a constant in K (proper geometrically integral curve). Equality of
norms gives unit norm. The resulting two rotated-square equations
are genuine homogeneous quadratic identities on the entire plane:
a nonzero quadratic cannot vanish on a geometrically integral cubic.
In particular the two pairs have identical level polynomials on
the entire plane, and the full-plane uniqueness lemma identifies
them up to signs and exchange. If exchange occurs within one
allocation, A and its conjugate are proportional. For independent
forms the resulting quadratic is impossible; for dependent forms
the factorization from Theorem A again forces a diagonal. Thus each
allocation has at most one ordered sign class, and exchange consumes
two allocations except for a possible unique diagonal. This yields
at most four unordered classes.

If a diagonal exists, its A is proportional to a real section.
Its conjugate divisor agrees with its own, so all m on nonfixed
orbits are even. The budget sum m≤3 leaves at most one such orbit,
with m=2, giving at most three allocations. Exchange then gives
at most two classes.

**Proof when all pairs are dependent.** Write their common level as
P_j(ell_j) with rational affine coordinates and univariate quartics
of positive leading coefficient. Parallel directions identify the
pair by affine-line uniqueness. For two independent directions
the quartic difference P_0(ell_0)-P_1(ell_1) is divisible by the
cubic equation, so is that cubic times a nonconstant rational affine
linear form L. On L=0 neither coordinate can be constant: if one
is constant then so must the other, since the polynomial identity
holds on an entire line, contradicting independence. Thus
ell_1=alpha ell_0+beta on that line for nonzero rational alpha.
There the two affine pairs have a common strictly positive point:
all nonconstant forms become arbitrarily large in absolute value
as the line parameter grows, and the constant partners already
satisfy positivity by hypothesis. Affine-line uniqueness therefore
makes the pairs equivalent after this change of coordinate.

Apply this to each pair with direction independent of ell_0.
Reparametrize its coordinate so every pair is the same fixed pair
of univariate affine forms evaluated at a coordinate ell_j and
all levels are P(ell_j). Choose x=ell_0, y=ell_1 as independent
coordinates. The cubic equation is proportional to
D_P(x,y)=(P(x)-P(y))/(x-y), since the degree-three irreducible
factor cannot divide x-y. If a third class exists, its direction
cannot be parallel to either previous direction, and its coordinate
is z=a x+b y+c with b nonzero. Then D_P(x,z) is proportional to
D_P(x,y). Their leading cubics are positive leading-coefficient
multiples of (x+y)(x²+y²) and
(x+a x+b y)(x²+(a x+b y)²).
The positive-definite quadratic factors are irreducible over R.
Proportionality forces a=0, b²=1, and comparison of the linear
factors forces b=1. The proportionality factor of the full
polynomials is now one. Translation y to y+c in the leading
cubic changes the degree-two part by c times its y derivative,
which is nonzero unless c=0. Thus z=y, contradicting a distinct
class. QED.

## Consequences and limits

Together with the existing line, nonsingular centered conic, and
degree-four/higher results, no triple family of the stated affine
type can occur on a parabola. The cubic case is reduced to two,
three or four classes; a potential triple needs an independent
reference and no diagonal class. This is not a classification of
all triples of integers, does not exclude identities whose
coordinates span a higher-dimensional affine space, and does not
resolve uniform boundedness of the unlisted integer multiplicity
required for the constant-order threshold in Awan Q1.

Reproduction: the companion exact Python/SymPy checker verifies the
rational determinant ratios, the leading-coefficient comparisons,
and the finite allocation budget. The projective divisor argument
and the inherited elliptic descent are mathematical dependencies,
not asserted to be established by the finite test.
