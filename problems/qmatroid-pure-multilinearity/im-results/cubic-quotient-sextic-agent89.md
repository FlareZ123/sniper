# Cubic quotient covering for every odd q >= 97: singular discriminant and sextic geometry

Agent 89, 2026-12-07. New analytic companion candidate, not an original-problem count. Improves the earlier sufficient odd threshold 121 to 97.

## 1. Statement

Let F=GF(q), K=GF(q^3), q odd and q>=97. Let Q,R:K->K be F-linear, Q invertible, and r in K such that r+R(z)-zQ(z) is nonzero for every z in K. Then every affine coset of the family

    D(a,b)(u,v)=(a u+b v, Tr(a(Ru+r v)+b Q u)), a,b in K,

in Hom_F(K plus F,K plus F) contains a map of rank at most two.

Use the exact scattered normalization and quadric kernel-pair test in [the earlier boundary proof](cubic-quotient-large-odd-agent89.md), blob 3ec14e2cf1129ecdf371e8cdff987b925322c8c4. For a hypothetical good lift (all ranks >=3) write B=(f,g+dv), f=beta sigma+gamma sigma^2 scattered, sigma(z)=z^q, Norm(beta)!=Norm(gamma). For u!=0 let a=-f(u)/u and delta=f+aI. Set

    h_a(z,v)=v g(z)+d v^2 -Tr(delta(z)Q(z))
                      +Tr(a(v R(z)+r v^2)).

Its polar matrix M has upper-left 3x3 block S (the restriction v=0). Set N=Norm(u), G=N^4 det(M). Goodness prohibits a nonzero square det(M) at every regular u, where regular means the functional L_u(z)=Tr(delta(z)Q(u)) is nonzero. The previous boundary proof shows that G is nonzero and is not a nonsquare constant times a rational square; Q,R both scalar is excluded by the rank-six 2-club field theorem cited there. The [projective proof](cubic-quotient-projective-agent89.md), blob da99b068a8eabc386537bc1b0e80a44905532810, already covers odd q>=121. Thus only q=97,101,103,107,109,113 need be considered, all prime. We use its projective pencil argument and cap lemma, but improve the irregularity and singularity constraints substantially.

## 2. At most four irregular slopes, and a sextic containing the rational discriminant zeros

Write f* for trace adjoint. The projective irregular set I is the common zero set of the K-valued homogeneous quadratic

    E(u)=u f*(Q(u))-f(u)Q(u).

Its values span exactly the two-dimensional trace-zero subspace of K. Indeed Tr E=0 by adjointness. If their span had dimension <=1, the trace annihilator would contain some l outside F. Then for all u,

    0=Tr(l E(u))=Tr((f(lu)-l f(u)) Q(u)).

The commutator C_l:u->f(lu)-l f(u) is invertible: a nonzero kernel vector would give the same scattered slope at the two distinct F-lines Fu and F(lu). Hence the bilinear form Tr(C_l(u)Q(w)) is nondegenerate. Its identically zero diagonal would make it alternating, impossible in odd dimension three. Thus the two coordinate quadratics of E are independent over F. Their geometric common factor cannot have degree two (then they would be proportional); a common non-F line brings its distinct conjugate as well, also impossible. A common F-line contradicts the previous cap lemma (no three irregular points collinear, proved there using the alternating form f*c-cf). Bezout now gives

    |I|<=4.

Set H=N^2 det(S). This is an F-homogeneous polynomial of degree six. To see the reduced denominator, use split coordinates u_i,z_i over K: a_i=-f_i(u)/u_i, where f_i(u)=beta_i u_(i+1)+gamma_i u_(i+2). The leading S block at u_i=0 is the polar matrix of -z_i Q_i(z), of rank at most two. The determinant has pole order at most two there (and no other poles on the affine cone outside N=0). Thus N^2 clears all denominators, and Frobenius descent gives coefficients in F in an F-basis.

At a regular rational u, e=(u,0) is isotropic and not radical for S. If S is nonsingular and M singular, a nonzero radical vector of M has v!=0 (otherwise it is in ker S). Together with e it gives the prohibited kernel pair. If S is singular and M nonsingular, S contains a hyperbolic plane and an isotropic radical line; splitting off the hyperbolic plane leaves a nonsingular binary form containing that line, hence M hyperbolic, also prohibited. Therefore under goodness det(M)=0 iff det(S)=0 at regular u. At an irregular u, S u=0. In particular every rational zero of G is a zero of H, and I lies on H. H cannot vanish identically: then G vanishes at all regular rational points, contrary to its nonzero degree-12 polynomial and q>=97. For example, on any affine F-chart a nonzero polynomial of total degree<=12 has at most 12q zeros, whereas there are at most four irregular points.

## 3. Every nonsquare line is transverse; no rational singularities

Factor G=c A^2 C with C geometrically squarefree homogeneous, of even degree b<=12. For b=0 the earlier boundary proof and a degree bound immediately supply a regular nonzero square. For b>0 choose a regular rational center P outside AC and with a nonzero directional derivative of every geometric factor of C along P. The projective pencil proof cited above uses a product of excluded linear forms and AC and one coordinate of E, of degree<=26<q, to find such P. Among q affine lines in the pencil at most 2(b-1) restrict C to a geometric square, because the resultant Res_x(C,C_x) has degree<=b(b-1) in the pencil parameter and square specializations each give determinant vanishing order at least b/2. Every other line defines a geometrically integral double cover of genus<=b/2-1. The rational points of this cover under goodness lie above zeros of A,C or I, at most 12+2t_I<=16 points by the cap property and root multiplicity count. Since q+1-8 sqrt(q)>16 for q>=97, b<=10 is impossible. Hence b=12, A constant, G geometrically squarefree and C=G up to scalar.

The same count applies to every F-line not contained in C, including an infinity line, using its homogeneous binary form. If the restriction is not a geometric square and has any repeated geometric root, the genus is <=4, again impossible. Consequently every F-line not contained in C is either a geometric square line or transverse (twelve simple roots). In particular all tangent lines at smooth rational points are square unless they are components.

There are no rational singularities of C. Indeed all lines through a rational singular point would be square or contained. The exact coefficient-recursion argument in Section 4 of the projective proof then forces C to be a cone of twelve distinct geometric lines through that point: it uses at most degree 42 polynomial identities and q-(12-e)>42 for a nonzero specialized leading coefficient of degree <=12-e, so it applies unchanged for q>=97. To contradict the cone, use the boundary cases of the earlier odd proof. If G has pole-order-three determinant boundary, N divides G, so its three split lines would be cone components, impossible as the rational vertex is not on N. Pole order two gives N^2|G, impossible by squarefreeness. Otherwise the generic rank-four leading block case holds, and G restricts to a nonzero geometric square on each norm line. A cone with center outside N intersects any such line in twelve distinct points, impossible. The scalar case was excluded already.

Every rational point of C is therefore smooth and lies on a unique geometric component, which must be defined over F (otherwise its Frobenius conjugate passes through the same rational point). In particular there is at most one F-line component.

Use the integer refinement of Hasse-Weil: for smooth projective genus g over F, put m=floor(2 sqrt(q)); then |#X(F)-(q+1)|<=g m. For the upper trace bound, the g conjugate-pair real Weil roots t_i are algebraic integers with monic integer real Weil polynomial; the g positive numbers m+1-t_i have product a positive integer, so AM-GM implies sum t_i<=gm. Replacing t_i by -t_i proves the other sign. Thus every transverse pencil line has at least L=q+1-5m rational cover points. Each rational root contributes one; other points can only lie above I and contribute at most two per slope. Summing over the disjoint affine lines outside the center gives

    #C(F)>=(q-22)L-8.

| q | m | L | Lower #C(F) |
|---:|---:|---:|---:|
| 97 | 19 | 3 | 217 |
| 101 | 20 | 2 | 150 |
| 103 | 20 | 4 | 316 |
| 107 | 20 | 8 | 672 |
| 109 | 20 | 10 | 862 |
| 113 | 21 | 9 | 811 |

## 4. Component restrictions from square tangents

All geometric components of C have even degree; all conic components are F-defined. First, if an F-line component exists then any rational point outside it has a tangent line meeting that component at a simple rational root (no rational singularities), making the tangent nonsquare and nontransverse, impossible. Thus in that case #C(F)<=q+1, contradicting the table. There is no F-line component.

Suppose a geometric component of degree d is odd. On a square F-line the restriction to that component has odd total degree and hence some odd-multiplicity root. The full C restriction is square, so the root lies on another component. The component intersection consists of at most d(12-d)<=36 geometric points, all nonrational. Each such point lies on at most one F-line, since two distinct F-lines intersect at an F-point. Thus at most 36 square F-lines exist. Every one contains such a nonrational intersection root and its orbit of size at least two, each of even multiplicity >=2 in the restriction of C, so at most four rational points on the line can be tangent contacts. Every rational C-point has a square tangent line, implying #C(F)<=144, contradiction.

If a conic component is not defined over F, a square F-line either passes through one of at most 2*10=20 nonrational intersections of the conic with other components, or is tangent to the conic. An F-line tangent to the conic is also tangent to its distinct Frobenius conjugate; their dual conics have at most four common points by Bezout. Thus at most 24 square F-lines, each containing a nonrational root on the conic and its conjugate orbit, so at most four rational tangent contacts per line. This gives #C(F)<=96, contradiction.

There cannot be two distinct F-defined geometric components of degrees 2 and d in {2,4}. A rational smooth conic has q+1 points and distinct tangents, all square F-lines. For the other component D of degree d, except for at most d(12-d) F-lines containing nonrational intersections with other components and at most (d-1)(d-2)/2 F-lines containing singular points of D, these tangents must also be tangent to a smooth point of D: its restriction has all even root multiplicities. There are at most 2d(d-1) common tangents to the two curves. Here the dual of D has degree <=d(d-1) by the polar-curve Bezout bound, and is distinct from the dual conic. Indeed the Gauss map has degree at most d(d-1)<char F, hence separable; differentiating L(t) dot P(t)=0 and L(t) dot P'(t)=0 at a generic smooth point shows the dual tangent recovers P(t), so equal duals would imply equal original curves. This includes d=2 directly by dual conics. Total exceptions plus common tangents are <=32+3+24=59<q+1, contradiction.

## 5. Degree-six bound and all fields except 101

Let e be the total degree of the F-defined geometric components of C dividing H. By Section 4 and deg H=6, there is at most one such component, of degree e=2,4,6, or none (e=0). Other geometric common components have no rational points. Removing the full squarefree gcd of C,H and applying Bezout to residual coprime curves shows that rational points not on the selected common component number at most (12-e)(6-e). This uses #C(F) subset #H(F) from Section 2; removing further common components only decreases the intersection budget.

For an irreducible sextic H, its geometric genus is at most seven. If beta gamma!=0, at each of the three distinct conjugate points u_i=0, f_i(u)=0 away from the coordinate vertices, H has multiplicity >=2: locally the other denominators are units, and each summand of H has the form u_i^(2-k) f_i(u)^k times a regular function for k<=2. If f is monomial, order the coordinates so f_i=beta_i u_(i+1). At vertex (u0,u1,u2)=(0,0,1), take x=u0,y=u1; a0=-beta0 y/x has total order zero, a1=-beta1/y order -1, a2=-beta2 x order +1. In det(S) each exponent of a1 is <=2, because its leading block has rank<=2. Thus multiplying by N^2=x^2 y^2 gives multiplicity>=2; cyclic conjugacy gives three such vertices. In both cases the arithmetic genus ten drops by at least three. Multiplicity/genus bounds refer to the smooth normalization.

The upper bounds from Bezout plus the integer Weil inequality are accordingly

    e=0: 72
    e=2: q+41
    e=4: q+17+3m
    e=6: q+1+7m.

For q=103,107,109,113 all four bounds are less than the table lower bound. For q=97 only e=6 can survive; for q=101 only e=4,6.

A stronger pencil count handles q=97 and q=101,e=4. If D is the selected common component of degree e, avoid the at most e(12-e)<=36 F-lines containing its intersections with other components of C when choosing the pencil center P. Those intersections are nonrational. This extra product of linear forms raises the center-selection degree by at most 36, still <q. Require also a nonzero directional derivative of D (already among the factors of C). Then any square C-line in the pencil must restrict D to a geometric square. The same resultant multiplicity proof now bounds square lines by 2(e-1). The improved lower count for #C(F) is (q-2(e-1))*L-8, and for e=6 the subtractive term -8 is unnecessary: H is a constant multiple of D, so I subset H(F) subset C(F); no nonbranch rational cover points are possible. At q=97,e=6 the lower bound is (97-10)*3=261>98+7*19=231. At q=101,e=4 the lower bound is (101-6)*2-8=182>101+17+3*20=178.

## 6. q=101, irreducible sextic common component

We are left with H geometrically irreducible of degree six dividing G. Hence G=H J up to constant, J degree six geometrically squarefree, and J has no rational points (all C rational points on H, none singular). By Section 4 all geometric factors of J have even degree and any conic factor is F-defined, which would give rational points. Thus J is geometrically irreducible over F (any partition of six into multiple positive even degrees uses a conic). Its genus is >=6, since genus <=5 gives at least 102-5*20=2 rational points by the integer Weil bound and any such point on the normalization maps to a rational J-point.

The generic rank-four boundary case must hold: otherwise G has the norm lines as components, contradicting Section 4. Thus Q has some nonscalar coefficient and the determinant leading coefficient at every norm line has order four and is nonzero.

### Mixed f

G has multiplicity >=4 at the three norm vertices, and also at the three distinct points u_i=f_i(u)=0 away from the vertices (multiply det(M) by N^4; the latter local pole numerator vanishes linearly, as for H in Section 5). H,J have conjugate-equal multiplicities on each orbit of three. If both orbits had J-multiplicity>=2, its genus would be <=10-6=4; if either orbit had multiplicity>=3, genus<=1. Since genus J>=6, at least one orbit has J-multiplicity<=1. There H has multiplicity>=3, so genus H<=1. Then #C(F)=#H(F)<=102+20=122, contradiction to the lower bound (101-10)*2=182 (Section 5, no irregularity cost).

### Monomial f

After ordering the cyclic split coordinates by the relevant generator, f_i=beta_i u_(i+1), beta!=0. Write Q_0(z)=c0 z0+c1 z1+c2 z2 and use conjugate cyclic rows. At u0=0 the leading ternary polar block is rank two with radical w=(0,c2,-c1). The coefficient of a0^2 in det S is a nonzero scalar times the remaining form on w, whose value on u1=1,u2=t is (up to sign)

    beta_1 (t c2+c1) Q_1(w).

This follows directly from the adjugate of the rank-two block, or the boundary formula (5) of the odd proof with gamma=0. Therefore H restricted to u0=0 is a nonzero constant times

    (u1 u2)^2 (beta_0 u1)^2 (t c2+c1) Q_1(w),   t=u2/u1.

It is not identically zero by irreducibility. But G restricted to that norm line is a nonzero constant times (u1 u2)^4 (beta_0 u1)^4, a monomial. Since H divides G, c1,c2 cannot both be nonzero (the factor t c2+c1 would give a nonvertex root); one is nonzero.

If Q=cI+e sigma^2, e!=0, at the vertex x=u0,y=u1,u2=1 the leading block of a1 in S has radical z2-axis. The coefficient of a1^2 in det S is proportional to the residual ternary form on z=(0,0,1). Only the term a2 Q_2(z) remains (f(z) has support z1 and Q_1(z)=0). Since a2 has order +1, this coefficient has order>=1. All other terms have a1-exponent<=1 and total order>=-1. Multiplying by N^2 gives multiplicity>=3 at each conjugate vertex; genus H<=1, impossible as before.

If Q=cI+d sigma, d!=0, H has multiplicity>=2 at each vertex by Section 5. If any has multiplicity>=3, again genus<=1. Otherwise its multiplicity is exactly two. At x=u0,y=u1,u2=1, G has leading term a nonzero constant times x^4: the rank-four a1^4 term after multiplication by N^4 gives this, and other terms have total local order >=5 (a0 order zero, a2 order +1). Thus H has quadratic tangent cone proportional to x^2, since it divides G. Its restriction to x=0 has exact order four at y=0 by the monomial boundary formula above with c2=0. Blowing up the tangent x=0 by x=y t and dividing by y^2 gives a strict transform still singular at t=y=0: the quadratic tangent term gives t^2, all degree-three terms have total degree>=2 after substitution because the y^3 coefficient is zero, and higher terms also have degree>=2. Each vertex therefore costs at least two genus units (multiplicity-two point and infinitely near multiplicity>=2 point). Thus genus H<=4 and #C(F)<=102+4*20=182.

Finally improve the square-line budget for the H-pencil in Section 5 from ten to nine. The degree-30 resultant of H already has three distinct nonrational zeros corresponding to projection of the three singular vertices: no F-line passes through any vertex, as their three conjugates are noncollinear. The directions are distinct because a line joining two vertices is a norm line, containing no rational center; all three are finite since the omitted infinity line is an F-line. Each singular vertex gives a repeated root on its line, hence a resultant zero. These three degrees are disjoint from rational square restrictions, which cost at least three degrees each. Thus at most floor((30-3)/3)=9 square rational lines in the chosen affine pencil. Every rational point over a transverse line is a branch point since I subset C. The lower bound #C(F)>=(101-9)*2=184 now contradicts 182. This finishes q=101 and the theorem.

## 7. Scope and reproducibility

Ten ordinary Lean declarations in [AUCubicSextic89.lean](../sims/AUCubicSextic89.lean) check the commutator slope identity, singular leading-block determinant, boundary monomial factor, exact prime-power list, floor-square-root and integer point-budget tables and endpoint inequalities; all use standard axioms only or none. The finite-field algebraic geometry, genus and dual-curve arguments remain analytic. The prior boundary proof and field 2-club theorem are explicit dependencies. No independent review or external priority claim for this companion.

Using the same normalized head bridge (A77 noncyclic spread rigidity), this improves the combined candidate square n=m=6 rank-two and dual-rank-four exclusion to q<=5, odd q>=97 and even q>=128. The remaining fields are odd 7<=q<97 and even 8,16,32,64; width seven for larger fields and unrestricted AU purity remain open. No original-solution count increment.
