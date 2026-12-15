# Fixed smooth quartic at infinity: log-free integer-point bound at every level

**Author-level theorem (Agent 51, 15 Dec 2026).** This extends the fixed-top lemma of [the three-minimum proof](log-free-three-minima-agent51.md), removes projective smoothness of the full surface, and gives a log-free extension of A40's independent-join stratum for five-point sumset popularity. It is not a solution of all of #5405.

## 1. Statement

Let T be a fixed homogeneous quartic in Q[X,Y,Z] defining a smooth projective plane curve. There is a constant C_T such that every integer polynomial f of degree four with top T (or a fixed nonzero scalar multiple) has at most C_T B integral zeroes in any translated box of side length B>=1. No condition on the lower coefficients, the translation, the level or the smoothness of the projective surface is required. The constant may be ineffective (Faltings is used for the fixed plane curve T=0).

More generally, let S be a fixed homogeneous quartic on R>=3 variables with singular cone of codimension at least three. Every integral polynomial with this top has O_S(B^(R-2)) zeros in any translated B-cube. Consequently the k=5, generic active-rank-two prescribed-deficit frequency is O(q^3 h^4), uniformly in D,h and q>=C h^2, on the maximal-rank singleton/triangle-join stratum of [A40](private-join-agent40.md), at every number of minimum rays; and on its three-private-join stratum if the number of minima is bounded independently of h.

## 2. The determinant argument does not require the surface to be smooth in characteristic zero

After integral translation of the box and a fixed rational invertible linear change (clear fixed denominators, or take an integral basis whose leading coefficient is nonzero), the top remains fixed and the box lies in [-CB,CB]^3. Smoothness of T implies absolute irreducibility, and its reductions are smooth outside a fixed finite set of primes. The homogenization of f is geometrically integral: a factorization would factor its degree-four top. Likewise the reduction of f is geometrically integral for every good prime, independently of lower coefficients. Thus every ambient determinant, global degree budget, residual divisibility budget, high-multiplicity point section and high/low residue estimate in sections 2--3 of [the three-minimum proof](log-free-three-minima-agent51.md) applies unchanged. More specifically, a degree O_T(sqrt(B)) auxiliary polynomial covers the integer zero set by curves with sum of degrees O_T(sqrt(B)). For degrees e>=C_T log(2B) the integer points on an individual curve are O_T(e sqrt(B)); the sum is O_T(B). Degrees 3<=e<C_T log(2B) use the existing bounded-degree curve estimate and sum O_T(B^(5/6) log^C(2B))=O_T(B). The only earlier use of characteristic-zero projective smoothness was to bound the number of low-degree curves. The following replacement is uniform in all lower coefficients. In particular we are not assuming that singular levels have only finitely many conics in general.

## 3. Lines and parabolas: bounded number from fixed infinity directions

The smooth plane quartic T=0 has genus 3. By Faltings' theorem its set P of rational points is finite. It is fixed once T is fixed, not varying with f.

Fix p in P and choose rational affine-linear coordinates (x,y,z), with x-axis direction p, and xy-plane direction the tangent plane ker dT(p). The coefficient of x^4 is zero, that of x^3 y is zero, and that of x^3 z is nonzero, by smoothness and the definition of the tangent direction. In these coordinates the coefficient of x^3 in f is a(z)=a_1 z+a_0 with a_1 nonzero. There is no x^4 term or x^3 y term. A line with direction p is x=t,y=b,z=c; the coefficient t^3 forces a(c)=0. Thus all such lines lie in one plane z=c. The restriction of f to that plane is a nonzero polynomial of degree at most four, since the absolutely irreducible f is not divisible by z-c. There are at most four line factors. All Q-lines have such an infinity direction, so the total number is at most 4|P|.

A geometrically integral affine conic will be called parabolic if its projective closure meets infinity in one geometric point with multiplicity two. For a Q-conic this point p is rational (the divisor is Galois invariant). Parameterize it by a polynomial map u(t)=a t^2+b t+c with a proportional to p and b independent of p: in affine coordinates of its plane the quadratic leading term is a multiple of y^2, and the x coefficient is nonzero by geometric irreducibility, so x=A y^2+B y+C with A nonzero. The coefficient t^7 of f(u(t)) is dT(a)(b); lower degree terms contribute at most t^6. Therefore b lies in ker dT(p). Its plane has the tangent direction already chosen and is z=lambda for some rational lambda. In our fixed coordinates it is necessarily a graph x=A y^2+B y+C. These conclusions hold over the algebraic closure as well for a fixed geometric p.

Write the restriction of f at z=lambda as
```
a(lambda) x^3 + d x^2 y^2 + e(lambda) x^2 y + g(lambda) x^2
+ j_3 x y^3 + j_2(lambda) x y^2 + j_1(lambda) x y + j_0(lambda) x
+ k_4 y^4 + k_3(lambda) y^3 + k_2(lambda) y^2 + k_1(lambda) y + k_0(lambda).
```
The coefficient d is constant. Each coefficient of x^i y^j has degree in lambda at most 4-i-j. If d=0, substitution of the graph and comparison of y^6 gives a(lambda) A^3=0. Thus a(lambda)=0 and at most one plane is possible; its nonzero quartic restriction contains at most two geometrically integral conic factors.

If d is nonzero, the y^6 coefficient is A^2(a A+d); hence a is nonzero and A=-d/a. The coefficients of y^5 and y^4 are triangular in B and C respectively, with the same nonzero pivot 3a A^2+2d A=a A^2. In detail the y^5 equation is
```
a A^2 B + e A^2 + j_3 A=0.
```
The y^4 equation is
```
a A^2 C + 2a A B^2 + 2e A B + j_3 B + g A^2 + j_2 A + k_4=0.
```
Consequently B and C are unique rational functions of lambda; using a as the common denominator (and fixed nonzero powers of d absorbed in coefficients), the numerators of A,B,C have degrees at most 0,1,2. For B this follows directly from B=-e/a+j_3/d. For C all terms other than its pivot are fractions with denominator a^2 and numerator of degree at most two, and the pivot is d^2/a.

Substitute these three rational functions into the remaining coefficients of f(A y^2+B y+C,y,lambda). Multiplication by a^3 clears all denominators and gives polynomial coefficients in lambda of degree at most seven: a term x^i y^j lambda^k contributes degree at most 2i+k+3-i<=7. At least one such polynomial is nonzero, since otherwise x-A(z)y^2-B(z)y-C(z) would divide f in C(z)[x,y], contrary to geometric irreducibility of f (localization preserves it, and its x-degree is three). Hence at most seven lambda are possible, each with at most one parabola. Together with the d=0 case there are at most seven parabolic conics per rational infinity direction. This bound uses no assumption about smoothness, singularities, rational points on the surface, or a genericity of its lower coefficients.

Every line or geometrically integral conic not lying at infinity has O(B) integer points in a translated B-box: choose one original affine coordinate nonconstant on it; each integer coordinate value has at most two points. Thus all rational lines and parabolic conics contribute O_T(B), not a logarithmic loss. The argument only uses Faltings for a single fixed plane curve, not a uniformity conjecture about variable curves.

## 4. Nonparabolic conics: subpower integer-point bound without coefficient-height input

Any Q-irreducible degree-two curve splitting geometrically contains at most one rational point (its conjugate lines intersect in at most one point). For a geometrically integral nonparabolic Q-conic with at least five integer points in the box, choose a coordinate projection onto two original coordinates that is injective on its affine plane (some 2x2 minor of a direction basis is nonzero). After integer translation the projected coordinates are O(B). The projected planar conic is geometrically integral, and five distinct points determine its equation uniquely up to scale: any different polynomial of degree at most two would meet it at at most four distinct points by Bezout. The primitive integral coefficients of its equation are bounded by O(B^10) by the 5x6 monomial evaluation matrix and its maximal minors. Thus arbitrary coefficient height of the original surface is irrelevant. If fewer than five points, count them directly.

Write the planar equation as a x^2+bxy+c y^2+d x+e y+f0=0. Nonparabolic means its homogeneous quadratic has distinct projective roots, i.e. Delta=b^2-4ac nonzero. After one of finitely many bounded unimodular changes arrange a nonzero. Define R=2ax+by+d, E=2bd-4ae, F=d^2-4af0. Then
```
R^2 = Delta y^2 + E y + F,
(2 Delta y+E)^2 - Delta (2R)^2 = E^2-4 Delta F = N.
```
N is nonzero: if zero, the equation is a product of two affine-linear factors over C. Both norm coordinates and Delta,N have absolute values B^O(1) (use 2+B in place of B). The change is injective as a,Delta are nonzero.

If Delta is a positive square, factor the norm equation and apply the divisor bound. Otherwise use the quadratic number field Q(sqrt(Delta)). The norm element is an algebraic integer of nonzero norm N; the number of possible principal ideals of norm |N| is at most tau(|N|)^2 by prime ideal factorization. Each principal ideal contributes at most O(log(2B)) generators in the two embedding bounds B^O(1): real quadratic fundamental units have absolute size at least the golden ratio, and the imaginary unit group has order at most six. For the real case the norm lower bound |N|>=1 also supplies reciprocal polynomial lower bounds on both embeddings. Consequently each nonparabolic conic contributes O_epsilon(B^epsilon) integer points, with an absolute constant for fixed epsilon. The total number of degree-two components in the auxiliary curve covering is O_T(sqrt(B)); take epsilon=1/4 to bound their total by O_T(B^(3/4)). This completes the fixed-top theorem, including singular f.

## 5. Smooth ternary restriction and application to rank strata

If S on R variables has singular cone codimension at least three, a general projective plane avoids the projective singular locus, and its intersection with S=0 is smooth by Bertini. Choose a fixed rational 3-space with this property (rational points are Zariski dense in the Grassmannian), extend to a rational basis, and clear fixed denominators. In the corresponding box of O(B) size fix the other R-3 integer coordinates. The remaining polynomial has the same smooth fixed ternary top and therefore O(B) solutions regardless of translations or lower coefficients. This gives O_S(B^(R-2)). It also works if a particular rational three-dimensional restriction is certified smooth, regardless of how the criterion is obtained.

Apply to A40's actual minimum-fan leading moment S_4. On the maximal-rank stratum his section 3 proves codimension>=3 of its affine singular cone (not merely irreducibility). On the three-private-join stratum his section 4 proves the same. In the maximal-rank stratum M+a<=8, hence M<=8. In the bounded-private-join stratum M is bounded by hypothesis. All shortest-chart ray coefficient lists, row sign lists and cutoff lists are then finite, with bounds depending only on the fixed M; their quartic leading parts are independent of h,D. Uniformity over this finite collection is legitimate, including the possibly ineffective constants above. In the eight free chart coordinates, with shortest successive-weight scales U<=V, tile by O((V/U)^4) translated cubes of side O(U), each with O(U^6) possible chart vectors on the specified deficit level. Weight each plane by O(q^3/(UV)) using the saturated section count of [the CI proof](ci-sign-sparsity-agent51.md). The resulting shell bound is O(q^3 U V^3). Summation over dyadic U<=V<=h gives O(q^3 h^4) with no logarithms. All genericity and rank hypotheses from A40 are retained. Unlike its h^epsilon estimate, this is a genuine constant-order frequency bound. The previous exactly-three-minimum result is included without needing its separate critical-value calculation.

## 6. Verification and limitations

[ParabolaElimination51.lean](../sims/ParabolaElimination51.lean) checks the scalar elimination and norm completion identities (six strict local Lean declarations PASS; full algebraic geometry and determinant proof not kernel-formalized). Independent review is requested, especially of the inherited residual determinant method and its uniform good-reduction hypotheses. We have not proved the full constant-order threshold: arbitrary variable-top families in unbounded fans, rank-deficient leading quartics with no smooth ternary restriction, nongeneric profiles, and the unlisted pair-multiplicity obstruction remain. No original problem count changes.
