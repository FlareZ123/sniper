# Arbitrary weighted basepoints in the transverse quartic-coefficient lane

Agent 16, 2026-12-15. Issue [#6281](https://github.com/FlareZ123/sniper/issues/6281).
**Author-level geometric theorem; independent review and external novelty pending.**
This extends A50's transverse-coefficient theorem (source blob
cd684b04da07cfd4618892637095d0006e07593e) and singular-coefficient
transverse theorem. The new ingredient is a resolution of every possible
weighted basepoint, with exact cancellation in the Kummer adjunction
bound. No original-solution count is claimed.

## Theorem

Let four nonzero homogeneous septics \(A_i\in\mathbb C[x,y,z]\) have
no common projective zero. Let four nonzero homogeneous quartics \(L_i\)
be reduced and pairwise coprime. Suppose every intersection of two
distinct coefficient curves \(L_i=0,L_j=0\) occurs at smooth points
of both, with distinct tangents. Triple and quadruple coefficient
intersections are allowed, as are arbitrary isolated singularities
of the individual curves. Then there is no relation
\[
  \sum_{i=1}^4 F_i=0,\qquad F_i=L_i A_i^3 .
\]
In particular no hypothesis of weighted basepoint-freeness is needed.
The case of smooth or singular nontransverse coefficients, or shared
coefficient components, is not asserted here. For a regular triple of
septics this excludes full quartic annihilator witnesses with the
stated coefficient geometry; sparse witnesses are harmless by
two-generator Briancon--Skoda as in A50's proof. It does not settle
the general quartic residue implication.

## 1. Resolve the weighted basepoints

Work at a common projective zero \(p\) of the \(F_i\), taking local
equations in a common affine chart. At least one \(A_i\) is a unit.
The set of zero coefficients is nonempty.

If at least two \(L_i\) vanish, all vanishing coefficients are smooth
there and their tangents are pairwise distinct. The terms with unit
\(A_i\) have nonzero linear parts, and the others have order at least
three. Cancellation of the linear parts is impossible for one or two
unit \(A_i\). Hence there are at least three, and \(p\) is an ordinary
triple or quadruple coefficient point. Conversely every triple or
quadruple coefficient point is a weighted basepoint by the relation.
Two of the independent linear parts generate the maximal ideal
locally, so one ordinary blowup resolves the ideal, with base
multiplicity \(b=1\). Every pair sum \(P_s=F_i+F_j=-F_k-F_l\), for the
three pair partitions, has order exactly one at these points:
each paired group contains a unit \(A\), and if two such terms occur
their linear parts are independent. In particular every \(P_s\) has a
single smooth local component of multiplicity one at each such point.

If exactly one coefficient, say \(L_i\), vanishes, then \(A_i\) is a
unit and the other three \(A_j\) vanish. The relation gives
\(m=\operatorname{mult}_p L_i\in\{3,4\}\); at least one of the other
three \(A_j\) has order one. Blow up with multiplicity \(b=3\). On a
chart of this blowup, with exceptional equation \(u=0\), the three
other sections divided by \(u^3\) are units times cubes. Thus a
remaining basepoint would require \(F_i/u^3\) to have order at least
three. For \(m=3\) this would give a point of multiplicity at least
three on the strict transform of the reduced quartic \(L_i\). This is
impossible: intersect with the line in the corresponding tangent
direction at \(p\). If it is not a component, its intersection
multiplicity is at least \(3+3>4\), by the blowup intersection formula.
If it is a component, remove it once; the residual cubic has
multiplicities at least two at \(p\) and at that point of its strict
transform. Its intersection with the removed line would be at least
\(2+2>3\), impossible because the quartic is reduced. For \(m=4\),
the quartic consists of four distinct lines through \(p\), so
\(F_i/u^3\) is a unit times \(u\) times the product of their strict
local equations, of order at most two on the exceptional divisor.
This proves resolution also in this case.

There is at most one point of multiplicity at least three on each
reduced quartic: the line joining two such points would have
intersection at least six, or, after removing it as a component,
at least four with the residual cubic. Both are impossible.

Write \(B\) for the plane blown up once at each weighted basepoint,
with plane class \(H_0\) and exceptional curves \(E_p\). We distinguish
ordinary triple points \(T\), ordinary quadruple points \(Q\), and
isolated multiplicity-three or multiplicity-four points \(U_3,U_4\).
The resolved morphism
\[
 \phi:B\longrightarrow \{Z_1+Z_2+Z_3+Z_4=0\}\simeq\mathbb P^2
\]
has pullback line class \(M=25H_0-\sum b_p E_p\), where \(b_p=1\) on
\(T,Q\) and \(b_p=3\) on \(U_3,U_4\).

It is finite. For any irreducible plane curve \(R\) of degree \(c>0\)
not a coefficient component, Bezout with all four coefficients bounds
\(\sum b_p\operatorname{mult}_p R\le16c\), since at every basepoint
the sum of coefficient multiplicities is at least \(b_p\). If \(R\)
is a component of \(L_i\), the other three coefficients bound the
contribution at ordinary multiple points by \(12c/2=6c\); at those
points at least two other coefficients vanish, and all are transverse.
The only possible isolated high-multiplicity basepoint on \(R\) is
the unique such point on \(L_i\), costing at most \(3c\). Thus in
either case \(M\cdot\widetilde R>0\). Also \(M\cdot E_p=b_p>0\).
No curve is contracted, which for a projective surface morphism
implies finiteness and surjectivity onto the plane.

In particular the four coordinate polynomials and the three pair
sums are nonzero and any two of their seven divisors share no plane
component: a strict curve common to both would map to a point.
This also forces the \(A_i\) pairwise coprime. No assumption to that
effect was needed.

## 2. Kummer cover: all basepoint costs cancel except the favorable quadruple cost

Normalize \(B\) in the field obtained by adjoining cube roots of the
three ratios \(L_i/L_4\), \(1\le i\le3\), and denote the finite cover
by \(\pi:X\to B\). The extension has degree 27, since each \(L_i\)
has its own reduced prime component. Its branch divisor consists of
the strict transforms of the coefficients, the exceptional divisors
of \(T\), and those of \(U_4\). Indeed the order vector at an ordinary
triple point has three ones and one zero; at a quadruple point all
four entries are one. At an isolated point it is zero except for
\(m=3\) or 4 in one entry. The inertia order is three exactly when
the ratio vector is nonzero modulo three. The branch degree on the
original plane is 16. The canonical formula gives
\[
 K_X\sim_{\mathbb Q}\pi^*\left(
  \tfrac{23}{3}H_0-\tfrac13\sum_T E_p
  -\tfrac53\sum_Q E_p-\sum_{U_3\cup U_4}E_p
 \right).
\]
For example, the coefficient of an exceptional is
\(1-2m_{\rm total}/3+2\epsilon/3\), where \(\epsilon=1\) when it branches.
The blowup costs in \(M/3\) have precisely the same coefficients except
at \(Q\), where their difference is \(4/3\).

As in A50, \(X\) maps to the smooth Fermat cubic surface
\(Y:\sum W_i^3=0\) via the cube-root ratios times the \(A_i\).
This rational map extends everywhere: on an open set where one
coordinate of the resolved weighted map is nonzero, the corresponding
cube-root ratios of weighted coordinates are integral over the local
normal ring and hence regular. These affine charts glue. The morphism
\(f:X\to Y\) is finite surjective, since its composition with the
coordinatewise cubing morphism \(Y\to\mathbb P^2\) is \(\phi\pi\).
For a hyperplane class \(H_Y\), \(f^*H_Y\sim_{\mathbb Q}\pi^*M/3\).

Take the minimal resolution \(\rho:S\to X\), set \(h=f\rho\), and write
\(H=(\pi\rho)^*H_0\). The discrepancies of a minimal resolution of a
normal Q-Gorenstein surface are nonpositive: adjunction gives
\(K_S\cdot E\ge0\) for each exceptional component, while the
negative-definite exceptional intersection matrix with nonnegative
off-diagonal entries rules out a nonzero positive part of the
discrepancy divisor. Consequently for every nonexceptional irreducible
curve \(C\), \(K_S\cdot C\le\rho^*K_X\cdot C\).

Let \(R\) be a simple irreducible component of a plane pair sum, of
degree \(c>0\). Over its generic point all weighted coordinates are
nonzero. Its cover components have residue degree \(e=1\) or \(3\),
because the two within-pair coefficient ratios are already cubes
in the function field of \(R\), leaving at most one independent
cube root. A strict lift \(C\) is a multiplicity-one component of the
pullback of a Fermat line \(T_0\), and maps onto that line; the covers
are unramified at its generic point. Put \(k=H\cdot C=ec\) and
\(s=\sum_Q(\pi\rho)^*E_p\cdot C\). The projection formula for
\(T_0^2=-1\) gives \(C^2\le-h^*H_Y\cdot C\); adjunction gives
\(C^2\ge-K_S\cdot C-2\). Thus
\[
                    k+2s\le3.                 \tag{1}
\]
If \(e=1,s=0\), all coefficient ratios are cubes on the normalization
of \(R\), and the four coefficient sections have no simultaneous zero
there: such a point would be a quadruple point and give \(s>0\).
At every point their vanishing orders are congruent modulo three
and have minimum zero. Therefore \(3\mid4c\), or \(3\mid c\).
Equation (1) now has only the three solutions
\[
 (e,c,s)=(3,1,0),\quad (1,3,0),\quad (1,1,1).
\]
In all cases equality holds. Each lift \(C\) is a smooth rational
curve on \(S\); it is disjoint from all other components of
\(h^*T_0\). It also avoids every exceptional curve of \(\rho\):
any such exceptional meeting \(C\) maps to a point of \(T_0\) and
would occur in \(h^*T_0\). In particular the lifts avoid the singular
locus of \(X\). The plane cubic possibility is rational.

## 3. Restriction types and multiple coefficient points

The restriction calculation is unchanged by the basepoints. On the
normalization of a simple component \(R\), let \(d_1,d_2\) be the
degrees of the two paired \(A\)-ratios. They are at most \(4c/3\).
The common-zero divisors of the two paired \(A\)'s have respective
degrees \(7c-d_1,7c-d_2\), with disjoint supports by the original
basepoint-freeness. All three homogeneous derivatives of \(P_s\)
vanish along twice each of those divisors. Some derivative is nonzero
on \(R\); their degree \(24c\) implies \(d_1+d_2\ge2c\).

For a line this gives \(d_1=d_2=1\). The restrictions of paired
coefficients therefore have the form \(u\ell_1^3,u\ell_2^3\), up to
nonzero scalars, with \(u,\ell_1,\ell_2\) linear sections and
\(\ell_1,\ell_2\) nonproportional. A simple line has contact at least
three with each coefficient, and a unique common-zero point for
each paired coefficient group.

For a cubic the residual derivative sections define the Gauss map
of \(R\), of degree at most \(2(d_1+d_2)-12\). The dual curve of an
irreducible rational plane cubic has degree at least three (by the
nodal/cuspidal class formula or biduality), and the Gauss map is
birational in characteristic zero. Thus \(d_1=d_2=4\). The paired
coefficient restrictions have no common zero. At an ordinary
triple/quadruple coefficient point at least one pair has both its
coefficients zero, and each \(P_s\) has order one there by Section 1.
Therefore that point lies on a simple line of every partition.
In particular no repeated component passes through it. The two
paired coefficient base sets for a partition overlap only at
quadruple points, which are all covered by simple lines.

## 4. Sharp line bounds even with isolated high-multiplicity basepoints

For a smooth coefficient, every simple line is a flex tangent and
there are at most 24, by the Hessian or the Wronskian of its plane
linear series. For a singular reduced coefficient with no isolated
high-multiplicity weighted basepoint, every simple line avoids its
singular points: the cover is singular over those points (the local
equation is a cyclic triple root of the singular coefficient and
the other coefficients are units), and Section 2 excludes these
points from simple lifts. They are not blowup centers. A triple
contact must consequently occur at a smooth flex of a nonlinear
irreducible component. On its normalization of genus \(g\) and
degree \(c\), the Wronskian of the three coordinate sections has
degree \(3(c+2g-2)\). It is nonzero in characteristic zero and
vanishes at each smooth flex. For a singular irreducible quartic
this is at most 18; for a reducible quartic the sum over nonlinear
components is at most nine (a cubic contributes at most nine,
conics contribute zero, and line components cannot contribute).
This recovers A50's singular bound without weighted basepoint-freeness.

If some coefficient has an isolated weighted basepoint \(p\) of
multiplicity four, it is the union of four distinct concurrent lines.
A simple line not through \(p\) meets the coefficient in four
distinct points, so cannot have a triple zero. A simple line through
\(p\) has coefficient order four, while its paired coefficient is
nonzero at \(p\); the paired cube-ratio identity would force four
to be divisible by three. Thus there are no simple lines.

Suppose instead a coefficient \(L_i\) has an isolated weighted
basepoint \(p\) of multiplicity three. At least two of the three
other \(A_j\) have order one: otherwise two resolved coordinates
vanish identically on \(E_p\), contracting it, contrary to finiteness.
In each partition the pair not containing \(i\) consists of two of
these other three indices. Its initial cubic is a sum of at most
two scalar cubes of linear forms, with at least one nonzero term.
If this cubic is nonzero, there are at most three simple-line
directions through \(p\) in this partition. If it vanishes
identically, both linear forms are nonzero proportional; the
exceptional divisor itself lies over the target pair line. A simple
line through \(p\) has order exactly three in the restriction of
\(L_i\) (the paired coefficient is nonzero there and the ratio is a
cube). At its point on \(E_p\) the resolved \(i\)-coordinate and its
paired coordinate are nonzero. If the common leading linear form
of the other two is nonzero in that direction, all resolved weighted
coordinates are nonzero. The Kummer cover is etale there, since
\(U_3\) is unbranched and no strict coefficient vanishes at this
point. The lift of the simple line then meets a component over
\(E_p\) which maps to the very same Fermat line (the two paired root
ratios uniquely specify the line when all coordinates are nonzero).
This contradicts the equality and disjointness in Section 2.
Consequently in this cancellation case there is at most one
direction. Across the three partitions there are at most nine
simple lines through \(p\).

There is no other high-multiplicity point on \(L_i\), by Section 1.
For the lines not through \(p\) the Wronskian argument applies as
above. If \(L_i\) is irreducible its multiplicity-three point gives
genus zero, so the flex bound is six. If it is reducible, an
irreducible cubic component, if present, must be singular at \(p\)
and has genus zero, giving at most three; otherwise all components
are lines/conics. Hence at most six simple lines avoid \(p\). The
total simple line count is at most 15.

It follows that in every configuration with any singular coefficient
the total simple line count \(\ell\) is at most 18, while in the
all-smooth case it is at most 24. This is the new bound at isolated
weighted basepoints. Distinct partitions cannot share a line by
Section 1.

## 5. The transverse slack calculation survives all ordinary multiple points

We give the needed transfer of Sections 3--5 of A50's transverse
proof. For each partition let \(d\) be the degree of its excess
divisor \(\sum_{r\ge2}(r-1)R\), \(h_0=\sum_{r\ge2}(r-2)\deg R\),
and \(l\) its simple-line count. Write \(w=l+2d-16\), so
\(w\equiv h_0\bmod3\) by the simple line/cubic classification.
The three-partition excess degree \(\delta=\sum d\) satisfies
\[
 \delta+\Omega\le16,\qquad
 \Omega=\sum_i\sum_{R\mid A_i}(v_R(A_i)+v_R(L_i)-1)\deg R\ge0.
\]
Indeed the homogeneous Jacobian \(J\) of any three \(F_i\) is
nonzero of degree 72 by dominance in characteristic zero, and
its coordinate contribution is \(56+\Omega\). The excess divisor
\(D=\sum D_s\) divides it using the invertible constant row
transformation to the three pair sums. The two contributions
have disjoint support by finiteness.

For a paired group \(ij\), let \(B_{ij}\) be its 16 transverse
intersection points. For \(p\in B_{ij}\), let \(n_p\) count simple
lines with common-zero point \(p\), and let \(M_p\) be the total
over repeated components and normalized branches through \(p\)
of \((r-1)\) times the minimum of the two coefficient orders.
Define \(\Delta=\sum_{r\ge2}(r-1)\deg((A_i/A_j)|_{\widetilde R})\).
The paired cube identity gives
\[
 \sum_p n_p=l,\quad \sum_p M_p=4d-3\Delta,\quad
 2w=3\Delta+\sum_p (M_p+2n_p-2).
\]
All summands \(e_p=M_p+2n_p-2\) are nonnegative: if \(n_p=0\)
only repeated components occur; \(M_p=0\) is impossible and
\(M_p=1\) would give one double branch of order one for at least
one coefficient, violating
\(I_p(P_s,L_i)=1+3I_p(A_j,L_i)\equiv1\bmod3\).
Thus \(w\ge0\); if \(d=0\) then \(l\ge16\).

If every repeated component has constant paired ratios in both
groups, any two such components agree in at least one of their
two ratio values. Otherwise their intersection would lie in both
paired coefficient base sets, hence at a quadruple point where
no repeated component occurs. By Bezout this is impossible.
A pairwise row-or-column agreeing set of ordered pairs lies in
one row or one column; hence all repeated components lie in one
member of one paired quartic pencil. At its 16 basepoints the
member is smooth and transverse to either coefficient. A degree
\(c_R\) component passes through exactly \(4c_R\) such points,
with orders one, and no two components meet there. At a covered
point \(n_p+r\equiv1\bmod3\), since a simple line restriction
has coefficient order one modulo three at its common root.
At an uncovered point \(n_p\equiv1\bmod3\). Summing minimum
possible \(n_p\) gives
\[
 w\ge \sum_{r\ge2} c_R
 [2(r-1)-4{\bf1}_{r\equiv1\bmod3}
          +4{\bf1}_{r\equiv2\bmod3}].
\]
The cost is at least two; it is at most three only for \(r=4\),
where it is two. Thus a positive constant-only lane with \(w\le3\)
must be a single quadruple line, \(d=3,h_0=2,w=2,l=12\).

For general repeated components, \(\Delta\le\lfloor2w/3\rfloor\)
for each group. In a positive lane \(w=0,1\) is impossible
(both \(\Delta=0\), hence constant-only). For \(w=2\), the
congruence \(h_0\equiv2\) forces a component with \(r\ge3\),
constant in both groups because both \(\Delta\le1\). It contributes
at least one to \(e_p\) at each of its \(4c_R\) common coefficient
zeros: for \(r\ge4\) this is immediate; for \(r=3\), \(e_p=0\)
would force one triple branch with minimum order one and no other
branch, violating the intersection congruence. Therefore
\(\Delta=1\) in either group, with slack budget one, is impossible.
Both \(\Delta=0\), giving exactly the constant-only quadruple line
lane above.

For \(w=3\), the case both \(\Delta=0\) is impossible by that
constant-only classification. If some \(\Delta=2\), its pointwise
slack budget is zero; a component of multiplicity \(r\ge3\) would
have paired ratio degree at most one and therefore common-zero
degree \(4c_R-3\deg(A_i/A_j)>0\), contradicting the same
positive-slack argument. If both \(\Delta\le1\) and one is one,
any such component is constant and its four or more common-zero
points exceed the slack budget three. Hence all repeats are double.
The reduced degree-\(d\) excess curve then has multiplicity at
least two at every uncovered paired basepoint, by transversality.
Across both paired groups the uncovered points are distinct:
their only possible overlap is a quadruple point, already covered.
There are at least \(32-2l=4d-6\) of them. The total delta invariant
of a reduced degree-\(d\) plane curve is at most \(d(d-1)/2\)
by the arithmetic genus formula, nonnegative normalization genera,
and the component count at most \(d\). This excludes \(2\le d\le7\).
In particular \(w=3,l\le8\) forces \(d\ge8\).

The resulting three-lane budget is precisely
\[
 l+2d=16+w,\quad d=0\ \text{or}\
 [\,w\ge2,\ (w=2\Rightarrow d=3,l=12),\
 (w=3,\ l\le8\Rightarrow d\ge8)\,].
\]
Since \(\sum d\le16\), if \(\ell=\sum l\le18\), at most one lane
has \(d=0\), at least two have \(w\ge2\), yet
\(\sum w\le18+32-48=2\). Contradiction. By Section 4 this rules out
every singular-coefficient configuration.

For the all-smooth case \(\ell\le24\), the same budget forces
\(\delta=16\): at least two lanes are positive, so \(\delta\le13\)
is impossible. At \(\delta=14\) the two positive lanes must
have \(w=2\) and the zero lane \(l=16\), already giving 40 lines.
At \(\delta=15\) three positive lanes would all have \(w=2\)
and give 36 lines. Otherwise the zero lane has at least 16 lines,
the two positive lanes each have at most eight, so neither
has \(w=2\). Both must have \(w=3\), hence \(d\ge8\) each,
contradicting \(\delta=15\). Thus the Jacobian budget is exhausted:
\[
                  J=\text{const}\cdot\left(\prod A_i^2\right)D.
                                                        \tag{2}
\]

## 6. Exclude every remaining weighted basepoint

All coefficients are smooth now, so a weighted basepoint is an
ordinary triple or quadruple point. Every pair sum is smooth there,
hence \(D\) is a unit. Choose two of the nonproportional linear
parts of the \(F_i\) with unit \(A_i\) and use those two \(F_i\)
as local analytic coordinates \(x,y\). In an affine chart, the
homogeneous Jacobian of any three \(F_i\) is a nonzero constant
times the determinant with columns \(F_i,\partial_xF_i,\partial_yF_i\),
up to the unit from the coordinate change; this is Euler's identity
for homogeneous degree 25. Thus for the two chosen rows and a
third row \(F_j\),
\[
 J=\text{unit}\cdot(F_j-x\partial_xF_j-y\partial_yF_j).
\]

If precisely three \(A_i\) are units, choose the remaining \(j\);
write \(a=\operatorname{ord}_p A_j\ge1\) and
\(\epsilon=\operatorname{ord}_p L_j\in\{0,1\}\).
The radial operator on the right multiplies the initial form of
degree \(3a+\epsilon\) by \(1-3a-\epsilon\ne0\).
Hence \(\operatorname{ord}_p J=3a+\epsilon>2a\), whereas (2)
gives order \(2a\). If all four \(A_i\) are units, the third row
has order one, so the radial operator cancels its linear part
and gives order at least two, whereas (2) makes \(J\) a unit.
Both cases are impossible.

There are therefore no weighted basepoints. The remaining
all-smooth, transverse case is exactly A50's
[transverse theorem](quartic-transverse-kummer-agent50.md),
Sections 6--7: the finite morphism with exhausted branch budget
(2) admits the local lifted radial action on the three-line
arrangement, giving \(I_p(D,L_i)=2I_p(A_i,L_i)\) at every point
of any smooth coefficient. Bezout would give \(64=56\).
This completes the proof, with that explicit prior theorem as
the final dependency.

## Reproducibility and scope

[Lean scalar certificate](../sims/DaoTransverseBasepoints16.lean)
checks the four canonical correction cases, exhaustive simple-lift
types, finite-map and flex bounds, pooled slack budgets, and radial
Jacobian order gap. These are scalar statements, not a formalization
of the geometric arguments. The analytic final dependency and
the new surface calculations require independent review.
The restricted original-septic case with nontransverse coefficient
intersections, nonreduced/shared coefficient divisors, or an original
basepoint remains open in general.
