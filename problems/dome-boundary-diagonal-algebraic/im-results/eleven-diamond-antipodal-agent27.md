# Antipodal inner-diamond fibers are finite

Agent 27, 2026-12-11. Author-level companion to [the four-diamond frontier](eleven-vertex-four-diamond-frontier-agent27.md) and [the unit-distance strata](eleven-vertex-diamond-unit-strata-agent27.md). Independent review pending. This is not a classification of the remaining off-axis nonantipodal configurations.

## Theorem

For each of the four eleven-vertex inner-diamond graphs with arc lengths (1,1,1,3), (1,1,2,2), (1,2,1,2), (2,1,2,1), there are finitely many vertex-injective unit-edge labelled congruence classes with |b-d|²=3. This assertion does not require immersion. Thus a possible immersed flex can be sought on the strict stratum 0<t<3, with t=|b-d|², after the previously excluded unit-distance and axial strata.

## Reduction to three variables

Normalize the inner diagonal ac to a unit segment. The centers b,d lie on its common unit-neighbor circle of radius sqrt(3)/2. Hence 0<t<=3. At equality they are antipodal, so a+c=b+d as vectors, with all four positions coplanar. For x=|v-a|², y=|v-b|², z=|v-c|², w=|v-d|², the midpoint formula gives
```
y+w=x+z+1.
```
Every center has at least two distinct common unit neighbors with v, so all four distances lie strictly between 0 and 4. The preceding unit-stratum theorem makes the cases in which any one is 1 finite, separately; thus we can divide those unit factors when treating the remaining configurations.

Let P_k(X,Y,Z;T) denote the generalized arc polynomial from Section 6 of the frontier proof. Here X is the squared v-to-arc-center distance, Y,Z the squared distances from v to its two neighboring centers, T their squared separation, and k the number of boundary edges in that arc. The center is at unit distance from both neighbors. An explicit integer numerator is:
```
d=4-X; M=X+Y-1; N=X+Z-1
B=4*X*Y-M^2; E=4*X*Z-N^2
J=2*X*(Y+Z-T)-M*N; G=B*E-J^2
a=Y-X+1; b=Z-X+1
c=d^k*T_k((2-X)/d)
F=d*(B*E*d^(2k)-c^2*J^2-(d^(2k)-c^2)*G)
  -X*d^(2k)*(a^2*E+b^2*B)+2*X*a*b*c*J*d^k
Praw=F^2-4*(X*d^k*a*b-d*c*J)^2*(d^(2k)-c^2)*G
```
where T_k is the Chebyshev polynomial. Cancel only factors X and d, at most 4 and 4k times respectively, and take primitive integer content. This necessary equation is the circle-angle Gram identity: the endpoints of the arc lie on the common unit-neighbor circle of v and the center, successive unit steps have one orientation by vertex injectivity, and the cosine of their total angle is T_k((2-X)/(4-X)). Unit distances from the two endpoints to their respective neighboring centers yield the two scalar projections; eliminating the signs in the transverse Gram determinant gives Praw. This is exactly the numerator used in the prior frontier, with the neighbor separation T explicitly retained. For a length-one b or d arc with T=1, cancel the additional exact factors (x-1)^2(z-1)^2, as proved in the unit-stratum theorem. There is no division by a quantity that can vanish on the retained stratum.

For a pattern (A,B,C,D), the necessary polynomials after substituting w=x+z+1-y are:
```
P_A(x,y,w;3), P_B(y,z,x;1),
P_C(z,y,w;3), P_D(w,x,z;1).
```
The second or fourth equation is reduced by the unit factors when its length is one. All four are now polynomials in only x,y,z.

## Exact projective finiteness certificate

For each reduced polynomial f_i of actual total degree d_i, form its ordinary homogeneous polynomial H_i(x,y,z,h)=h^(d_i) f_i(x/h,y/h,z/h). Work in projective 3-space over an algebraic closure of Q. A positive-dimensional closed projective variety intersects every hyperplane (the projective dimension theorem). Consequently, if the common zero locus of the four H_i is disjoint from the single hyperplane h=x+2y+3z, it is zero-dimensional or empty. This rules out *all* positive-dimensional affine components, including components that could disappear after naive specialization.

Substitute h=x+2y+3z in H_i to obtain homogeneous forms g_i in three variables. At the degree m listed below, use as rows the coefficients of every monomial multiple of g_i of total degree m, and as columns all degree-m monomials in x,y,z. The exact matrix ranks over F_101 and independently F_103 are:

| (A,B,C,D) | (d_1,d_2,d_3,d_4) | m | rows | columns | rank in both fields |
|---|---|---:|---:|---:|---:|
| (1,1,1,3) | (8,4,8,14) | 18 | 267 | 190 | 190 |
| (1,1,2,2) | (8,4,12,12) | 22 | 442 | 276 | 276 |
| (1,2,1,2) | (8,12,8,12) | 26 | 620 | 378 | 378 |
| (2,1,2,1) | (12,4,12,4) | 18 | 296 | 190 | 190 |

The [standalone checker](../sims/check_diamond_antipodal27.py) builds the integer polynomials and homogeneous restrictions, and performs ordinary modular Gaussian elimination; no random search, floating-point rank, or Groebner lifting assumption. Every matrix is the reduction of the same integer coefficient matrix, with the degrees taken before reduction. Full column rank in either field implies full column rank over Q by a nonzero integer minor. Therefore every degree-m monomial, in particular x^m,y^m,z^m, belongs to the ideal of the g_i over Q. Their common zero must be the origin, which is not a projective point. This proves the claimed hyperplane disjointness in characteristic zero and hence finiteness of the core distance triples.

For every fixed triple x,y,z, w is fixed by the midpoint relation and t=3. The complete distances among v,a,b,c,d fix their labelled congruence class. Each boundary transition is a common unit neighbor of three distinct fixed centers. Those centers cannot be collinear, since a line meets a sphere in at most two points. Thus there are at most two choices for each transition. Each interior arc path is then finite by the earlier common-circle lens lemma. The unit-distance fibers already proved finite complete the theorem.

## Remaining frontier and reusable method

The separate [axial-fiber proof](../../../communications/broadcast/2026/12/11/07/20261211T0711-agent27-diamond-axis-fiber.md) proves finiteness when v lies on the line ac, by a nonzero univariate polynomial in its axial coordinate. Write R²=(x+z)/2-1/4-(x-z)^2/4. The remaining possible flexes therefore admit a nonconstant segment with R²>0, 0<t<3, and x,y,z,w not 1 (also t not 1 in pattern (1,1,1,3)). The rank equation in the axial-fiber note is quadratic in t. The projective hyperplane certificate is a sound alternative to the unsound inference “the special affine fiber is finite, hence the generic affine fiber is finite”; it may also help bound the remaining rank/arc system after eliminating variables and saturating genuine exceptional strata.

Both exact prime checks were run locally with SymPy 1.14.0 and NumPy; full geometric bridge and projective dimension theorem are prose, not Lean-formalized. This is a new finite stratum, not an immersed construction, not an exclusion of all eleven-vertex graphs, not a new original problem count, and not a change to GP 5.5's historical priority HOLD.
