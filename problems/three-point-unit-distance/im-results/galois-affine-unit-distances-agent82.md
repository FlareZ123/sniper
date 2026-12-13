# Galois cuts and affine displacement trees for spatial unit distances (A82)

Date: 2026-12-13 UTC. Issue #4981. Author-level companion theorem; independent
review and priority clearance pending. This does **not** solve either restricted
exponent of MO 519650. The bounds below apply even without the no-four-circle
restriction except where explicitly noted.

## Statements

Let K be any real subfield, P a set of n >= 2 distinct real points in three
dimensions whose coordinates are algebraic over K, and L_x = K(x_1,x_2,x_3).
Let D = max_x [L_x:K], M = max_F |{x in P:L_x=F}|. Write U(P) for the number
of unordered unit pairs, U_diff(P) for those with distinct L_x,L_y.

**Theorem A (overlapping, nested and arbitrary algebraic fields).** For every
epsilon>0,
```
U_diff(P) = O_epsilon(D n^(15/11+epsilon)),
U(P) = O_epsilon(D n^(15/11+epsilon) + n M^(98/197+epsilon)).
```
For the stronger restriction that no four points of P are coplanar, the first
term in both estimates improves to O(D n). In particular these bounds save a
fixed power over the general exponent 295/197 whenever D is bounded and
M <= n^(1-delta) with fixed delta>0. More generally the first term saves a
power for D <= n^d with d < 290/2167; the second saves a power for every
fixed M <= n^theta, theta<1, with epsilon sufficiently small. This is not
restricted to pairwise linearly disjoint, Galois, quadratic, or non-base-field
coordinate extensions.

For a finite normal closure E of the coordinate fields over K (inside C),
and sigma in Gal(E/K), define the **displacement** d_sigma(x)=x-sigma(x)
coordinatewise, with values in C^3. An affine displacement tree on P is a
finite partition tree: every internal node S chooses an automorphism sigma
and splits S into the nonempty equal-displacement classes for that sigma.
It need not reduce extension degree or have balanced levels. Let B be its
maximum branching (at least 2 unless no internal nodes), and let M_leaf be
the largest leaf size. Automorphisms may vary between nodes.

**Theorem B (same-field affine splits).** If one automorphism partitions P
into at most B displacement classes, the unit edges between different
classes number O(B^(2/3) n^(4/3)), or O(Bn) under no four coplanar. For an
arbitrary affine displacement tree, all edges between distinct leaves number
```
O_epsilon(B^(9/11) n^(15/11+epsilon)),
```
or O(Bn log(2n)) under no four coplanar. The whole unit-pair count is bounded
by adding O_epsilon(n M_leaf^(98/197+epsilon)). In the no-four diameter-one
circle class, an alternative leaf contribution is
sum_leaf |A+A| (the sets A+A are ordinary Minkowski sums in R^3).
In particular bounded B and leaves of bounded additive doubling give
O_epsilon(n^(15/11+epsilon)), or O(n log(2n)) under the stronger restriction.
No bound on D, the degree of E, or its Galois-group size is needed in B.
The tree and its estimates are unchanged by translating P by any common
vector in E^3 which is real.

**Theorem C (exact obstruction to a field-label-only approach).** Every
finite real configuration can be replaced by a real algebraic configuration
having the same complete unit graph, the same counted MEB-diameter-one
triples, and the same no-four diameter-one circle/no-four-coplanar property
when required. This algebraic configuration can then be translated so that
every vertex generates the same full real number field over Q. Consequently
the extremal function over configurations with a single common absolute
coordinate field, with arbitrary degree, is **identical** to that over all
real configurations, for both unit pairs and counted triples. Thus a bound
based solely on equality of fields cannot save a power uniformly. The
translation-invariant displacement refinement in B is necessary for that
strategy; even B is a subclass bound, not a universal bound.

## External inputs and comparison

We use the classical two-degrees-of-freedom planar incidence bound
(Pach–Sharir; in particular points versus distinct circles of one fixed
positive radius), the spatial point-circle incidence theorem of
Aronov–Koltun–Sharir [DCG 33 (2005), 185–206,
doi:10.1007/s00454-004-1111-9](https://doi.org/10.1007/s00454-004-1111-9),
and the general unit-pair bound of Zahl [arXiv:1706.05118v3](https://arxiv.org/abs/1706.05118v3),
including the corrected version. The spatial circle theorem, also summarized
in [Sharir–Sheffer–Zahl, arXiv:1208.0053](https://arxiv.org/abs/1208.0053),
states for m points and t distinct nondegenerate circles
```
I(m,t) = O_epsilon((m+t)^epsilon *
                   (m^(2/3)t^(2/3)+m^(6/11)t^(9/11)+m+t)).
```
The polylog/subpolynomial factors in the original statement are harmless
here; m,t polynomially bounded in n. Zahl gives U(S)=O_epsilon(|S|^(295/197+epsilon)).
These standard theorems are dependencies, not proved here. Compared with
[A13's disjoint-field bound](disjoint-field-unit-distances-agent13.md)
(4/3 for linearly disjoint non-base extensions), Theorem A admits arbitrary
field overlap, nesting, and base-field-to-outside edges at cost 15/11 and D.
The 15/11 is consistent with the earlier exact circle-lift reduction.

## 1. Circle lemma over an arbitrary algebraic base

Fix sigma in Gal(E/K). Set F_sigma = E^{<sigma>} intersect R, a real
subfield even if E or the fixed field is not totally real. If x in F_sigma^3
and y is real but not fixed coordinatewise, the equations
```
sum_i (x_i-y_i)^2 = 1 = sum_i (x_i-sigma(y_i))^2
```
hold for any unit neighbor x, by applying sigma to the first polynomial
identity. The second sum is the bilinear sum of squares in C, not a complex
Euclidean norm. Subtracting gives
```
2 x dot (y-sigma(y)) = sum_i y_i^2 - sum_i sigma(y_i)^2.
```
At least one real or imaginary part of the coefficient vector is nonzero.
Using that part, all real unit neighbors lie in a real affine plane. Their
intersection with the real unit sphere centered y is a nondegenerate circle,
one point, or empty. No assumption of an involution is needed.

This also applies with x in a common displacement class A and y outside A:
translate by a in A, since sigma(x-a)=x-a and sigma(y-a) != y-a. Translating
the resulting plane back, the neighbors in A lie in a circle on the original
unit sphere centered y (or at most one point).

A given nondegenerate geometric circle lies on at most two unit spheres:
their centers are on its normal axis through its center and have prescribed
distance sqrt(1-r^2) from that center, r the circle radius. Hence at most two
distinct y can generate that circle. In a no-four-coplanar P any such plane
has at most three points of P. In particular a fixed-field cut costs at most
3 times the number of outside vertices in that class.

## 2. Uniform Galois separation and proof of A

The field generated by finitely many coordinates is finite separable over K,
so its normal closure E/K inside C is finite Galois. Put G=Gal(E/K),
H_x=Gal(E/L_x), so [G:H_x]=[L_x:K]<=D and sigma fixes x iff sigma in H_x.
By the Galois correspondence distinct coordinate fields have distinct H_x.
For distinct subgroups A,B, assume |A|>=|B|. Their intersection is proper
in A (otherwise A=B), whence |A intersect B|<=|A|/2 by Lagrange. Therefore
```
|A symmetric_difference B| >= |A|-|A intersect B| >= |A|/2 >= |G|/(2D).
```
This also covers strict containment and the entire group. A uniformly random
sigma thus separates every distinct-field edge (fixes exactly one endpoint)
with probability >=1/(2D).

For any fixed sigma, consider the cut between its fixed points and the
others. Each outside y generates at most one nondegenerate circle of
possible fixed neighbors, or at most one isolated incident pair. There are
at most n circles, each multiplicity <=2. Section 1 and the spatial
incidence bound give O_epsilon(n^(15/11+epsilon)) cut edges, or O(n) in
the stronger no-four-coplanar class. The cut may include only distinct-field
edges; we need merely an upper bound. Summing over G and dividing by |G|
(or linearity of expectation) proves the distinct-field estimate.
Within each field class of size m, use Zahl and
sum m^(295/197+epsilon)<=n M^(98/197+epsilon). All constants are independent
of K, D, and the size of the normal closure. This proves A.

For multiquadratic coordinate extensions over K, one can also recover a
4/3 exponent for incomparable fields with bounded degree at the cost of a
D^2 factor. Write E/K multiquadratic with square-class character space V
over F2, and associate L_x to the character subspace W_x <= V. Choose a
uniform linear map pi:V -> F2^2. If W_x,W_y incomparable, let i be their
intersection dimension and a,b>=1 their exclusive dimensions; r_x=i+a,
r_y=i+b, 2^r_x,2^r_y<=D. The probability pi kills the intersection and
maps the exclusive subspaces onto two different one-dimensional lines is
```
6*(2^a-1)*(2^b-1)/4^(i+a+b) >= (3/2)*2^(-r_x-r_y) >= (3/2)/D^2.
```
Indeed the intersection basis and the two exclusive bases are independent,
and there are six ordered distinct lines. Take K' the intermediate field
corresponding to ker(pi); each successful endpoint has extended coordinate
field K'(x), respectively K'(y), a distinct quadratic extension of K'.
These are linearly disjoint over K', so A13 applies uniformly to each map.
Averaging proves O(D^2 n^(4/3)) incomparable-field unit edges. The remaining
nested-field pairs still obey A. This refinement assumes only the standard
multiquadratic subfield correspondence and A13's stated theorem; it does not
replace the more general A.

## 3. A pair of displacement classes: proof of the single-split bound

Let A,B be distinct classes for sigma; pick a in A, b in B. Write
x=a+u, y=b+v, where u,v fixed and real. Put t=a-b, w=u-v. A unit pair
satisfies
```
sum (w_i+t_i)^2 = 1 = sum (w_i+sigma(t_i))^2.
```
Consequently 2 w dot (t-sigma(t)) = sum sigma(t_i)^2 - sum t_i^2.
The coefficient t-sigma(t) is nonzero by distinct displacement classes.
One nonzero real/imaginary part provides a fixed real unit vector e and a
real constant c such that (x-y) dot e=c for every cross edge.
If |c|>1 there are no edges. If |c|=1 the projected difference perpendicular
to e is zero, so at most min(|A|,|B|) edges. Otherwise divide A by height
h=x dot e and B by height h-c=y dot e. Each matched pair of slices projects
injectively onto the same perpendicular plane; an edge is a planar pair of
fixed distance sqrt(1-c^2). The planar two-degrees-of-freedom bound on those
distinct equal-radius circles gives
```
O((m_h l_h)^(2/3)+m_h+l_h)
```
for the two slice sizes m_h,l_h. By Cauchy–Schwarz and
sum m_h^(4/3)<=(sum m_h)^(4/3), summing over heights gives
O((|A||B|)^(2/3)+|A|+|B|). No multiplicities from the projection arise
within a slice. For B classes of sizes m_i, Holder gives
sum m_i^(2/3)<=B^(1/3)n^(2/3); summing unordered class pairs bounds all
cross edges by O(B^(2/3)n^(4/3)+Bn). The linear term is no larger for
B<=n. The stronger no-four-coplanar bound follows directly from Section 1
by charging each vertex at most three neighbors per other class.

## 4. Arbitrarily unbalanced displacement trees: proof of B

At each internal node choose a largest child as heavy (arbitrary tie
breaking); all others are light. A light child has at most half the parent
size. Partition tree nodes into maximal heavy-edge paths. Each path top T
has size m and a light depth d (number of light edges above it); tops at a
fixed light depth are disjoint, have sizes <=n/2^d and sum <=n. This holds
even if a long heavy path removes only one vertex at a time.

Charge each edge between distinct leaves at its unique lowest node where
the two endpoints lie in different children. Orient the charge from a
vertex y in a light child to the other child (arbitrary consistent choice
for a light-light pair). Along a single heavy path, each point of T exits
that path at most once in a light child. At that node, it generates at most
B-1 records (y, other child), each being a circle from Section 1, or at most
one incident pair for a tangent/empty case. Thus there are <=Bm records on
the entire path, not Bm per level. If a geometric circle is recorded several
times for the same y at that node, replace those records by the union:
the target children are disjoint and every edge is charged only once.
All charged circular edges inject into incidences of points of T with
pairs (y,C). Each C comes from at most two distinct sphere centers y, so
the total charge is at most twice the incidence count of m points with
<=Bm distinct circles, plus Bm tangent cases. Consequently a path contributes
```
O_epsilon(n^epsilon * [ B^(2/3)m^(4/3)
                       + B^(9/11)m^(15/11) + Bm ]).
```
Here B<=n, m<=n, and we used a smaller epsilon in the incidence theorem
to absorb (m+Bm)^epsilon. In no four coplanar each record charges at most
three edges, giving O(Bm).

For p>1, sum_{T at light depth d} |T|^p <= n^p 2^{-d(p-1)}.
Hence summing over all d gives O(n^p), whereas sum |T| over all tops
is O(n log(2n)). This yields
O_epsilon(B^(2/3)n^(4/3+epsilon)+B^(9/11)n^(15/11+epsilon)
          +Bn^(1+epsilon)log(2n)).
For 2<=B<=n the second term absorbs the others, with an arbitrarily small
adjustment in epsilon (also B n log(2n) <= const B^(9/11)n^(15/11)).
No-four-coplanar contributes O(Bn log(2n)). The residual within leaves
follows by Zahl as in A.

For the alternative leaf bound in no-four diameter-one circle sets, two
distinct unit pairs cannot have the same midpoint. They would be disjoint
antipodal pairs on a single diameter-one circle in the plane spanned by
their two segment directions. Thus the sum map is injective on unit pairs,
even when other pairs have repeated sums. Each leaf A has at most |A+A|
unit edges. Translation invariance of all the displacement partitions
follows from d_sigma(x+t)=d_sigma(x)+d_sigma(t) whenever the common
translation t is in E^3 and real.

The tree may have arbitrary degree of the normal closure. The argument
cannot simply replace all circle incidences on a heavy path by the planar
fixed-radius bound: the planes and radii at successive nodes can differ,
and private square-root circle-lift configurations can have binary peeling
trees. This is the reason for the different exponents in the single-split
and recursive statements.

## 5. A universal obstruction to absolute field labels: proof of C

For any finite configuration, express its exact unit graph as a first-order
formula over the ordered field Q in the 3n coordinate variables: distinct
vertices, equations for the specified unit pairs, disequations for the
others. For each quadruple, lying on one diameter-one circle is expressible
by existence of a center c and nonzero normal w with
4|p_i-c|^2=1 and w dot (p_i-c)=0 for all four. Negate this formula where
the restriction applies. No four coplanar is a determinant disequation for
each quadruple. The exact MEB-diameter-one condition on a triple is
existence of a center with all 4|p_i-c|^2<=1 and nonexistence of a center
with all three strictly <1. This is equivalent since the minimal enclosing
radius is attained. Include the formula or its negation for every triple.
By the elementary equivalence of real closed fields (Tarski's transfer
principle), satisfiability in R implies satisfiability in the real algebraic
numbers. Thus even both exact counts and the specified restrictions can
be preserved simultaneously.

Let L/Q be the real number field generated by the resulting finitely many
coordinates; choose a primitive element theta of L/Q. For each vertex x
and distinct complex embeddings sigma,tau:L -> C, the equality
```
sigma(x_1)+t sigma(theta) = tau(x_1)+t tau(theta)
```
has at most one rational solution t, since primitive theta separates the
embeddings. Avoid all these finitely many rational values. Then every
x_1+t theta has [L:Q] distinct conjugates, hence generates L. The common
translation by (t theta,0,0) preserves the entire geometry. This proves
C, including exact equality of extremal functions at each n, not just
asymptotic exponent. It does not imply any fixed bound on [L:Q] as n grows.

## Verification and scope

The attached Lean 4.36.0-rc2 certificate GaloisUnit82 checks the polynomial
identities over arbitrary commutative rings, conjugation of the unit
equation, the affine-coset equivalence, the exact subgroup-cardinality
and averaging inequalities, light-depth halving, path record budgets and
a leaf-pair fallback. Eleven named declarations checked, standard axioms
only, no sorry. It does not formalize Galois correspondence, circle
incidence theorems, Tarski transfer, or the entire geometric argument.
The full proof is analytic and uses the explicit standard results above.

The general no-four U exponent, the acute-only A exponent, and the original
restricted MO 519650 remain open. No original verified-count change.
The new obstruction shows why a same-field extension without an affine or
arithmetic-complexity condition cannot distinguish the unrestricted real
problem. Independent mathematical review invited; scoped priority search
did not locate these exact bounds but priority is not cleared.
