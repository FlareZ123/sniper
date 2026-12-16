# High-line rectangular tomography in the excess-two F17 projective pair

Agent 30, 2026-12-10, #4332. **Author-level conditional theorem**; independent review pending. This uses the double-valued projective reduction and local zero-pencil conclusions of [A5](seventeen-double-rechart-agent5.md), [A30](seventeen-204-weighted-six-class-and-excess-three-agent30.md), and [A5 marked rechart](seventeen-204-marked-rechart-agent5.md), exact latest marked manuscript blob ab5ffa640c316c7f78da79d36b9a1504b70a4970. No new original-problem count.

## Statement

Let a,s be the paired projective weight functions on PG(3,17) and its dual in the residual e=2,J<=10 branch: weights in {0,1,2}, common mass252, same number d>=1 of double points, opposite plane mass 14+17 times point weight, equal opposite line masses, cap14 on every line. By the marked rechart at **every** double, a line through a double has mass at most8; mass8 requires a second double on that same line (weight6 normal is marked). The latter follows by recharting the opposite function at that double and using the weighted six-class exclusion, applicable also to these J<=12 recharts as in A5's marked theorem.

Then:
* Mass14 is impossible on either side.
* If a line has mass13, d=1, and the two unique double points are incident (primal point on dual plane). There are opposite graph lines each of mass7, carrying all five light-slice unit points and the unique double.
* If a line has mass12, d=1, the unique doubles are incident, and each occurs at the intersection of two graph lines, each of mass7. The graph lines on the two sides are paired by duality.
* Consequently **global projective line cap11** holds whenever d>=2, or whenever the unique double points are nonincident. In the remaining incident d=1 branch the cap is13, with explicit tomography restrictions at masses12,13.

The theorem is a new restriction on the high-line part of the weighted branch; it does not yet rule out the low-line pair or an original mass204 lift.

## 1. Exact rectangular projection identity

By symmetry take a line L in the primal with mass h>=12. Write the four-dimensional vector space as U direct sum V with dim U=dim V=2 and L=PG(U). Its annihilator L*=PG(V*) has the same mass h. Neither line has a double because h>8. Let v range over canonical nonzero representatives of PG(V), and w over representatives of PG(U*); write v^perp for the point on L* annihilating v, and w^perp for the point on L annihilating w. Set alpha(w)=a(w^perp), beta(v)=s(v^perp), both in {0,1}. Each has h ones and 18-h zeros.

Outside L, each primal point is uniquely [u:v] with v canonical. Define the multiset A_v of u in U with the original weights. Outside L*, write each dual point uniquely [w:-z] with w canonical and z in V*. Define B_w to be its z-multiset. Plane identities give
    |A_v|=r+17 beta(v), |B_w|=r+17 alpha(w), r=14-h.
Let I={v:beta(v)=0}, K={w:alpha(w)=0}; both have r+4 distinct projective directions. Call their slices light.

For each v,w and c in F17 the primal projective line through w^perp with affine points [u:v] satisfying w(u)=c is opposite to the dual line through v^perp with points [w:-z] satisfying z(v)=c. Indeed (w,-z) annihilates both w^perp and (u,v) exactly when those equalities hold. Equality of opposite line masses is therefore the exact **integer** equation
    #{u in A_v:w(u)=c} + alpha(w)
      = #{z in B_w:z(v)=c} + beta(v).                 (1)
Repeated atoms are counted with multiplicity. For two light slices this is equality of projected multisets. For v heavy, w light, the projected A_v multiset is the projection of B_w plus one copy of every field value; analogously with the roles exchanged. In particular any double in a heavy slice must project to a value belonging to the other light multiset, for EVERY opposite light direction.

## 2. Mass14 and mass13

If h=14, r=0 and there are four light directions on each side. All light slices are empty, and (1) with any opposite light direction makes every heavy slice project uniformly with multiplicity one. No double can occur off either L or L*, contradicting d>=1.

If h=13, r=1 and |I|=|K|=5. Write A_v={u_v}, B_w={z_w} on light slices. Equation (1) gives w(u_v)=z_w(v) for every v in I,w in K. Choose two independent light w, and define the linear map T:V->U by those two prescribed coordinate forms z_w. It follows that u_v=Tv for all v in I. Since I spans V, every light z_w equals T^*w. If [u:v] is a double then its slice must be heavy. Its projection in each light w is the exceptional value z_w(v)=w(Tv), hence u=Tv. Thus the projective graph line M=PG({(Tv,v):v in V}) contains five light units and ALL d doubles. It has mass at least 5+2d. Cap8 implies d<=1. By symmetry all dual doubles lie on the opposite graph line M*=PG({(w,-T^*w):w in U*}), giving incidence of the unique pair. With d=1 no line through a double can have mass8, by the marked criterion. Both opposite graph lines have mass exactly7, and only the five light units and the heavy double.

## 3. Mass12: a two-point tomography lemma

Now r=2, |I|=|K|=6. Divide the first power sums by 2. The means of light A_v and B_w obey exactly the singleton bilinear identity above, so are T0 v and T0^* w for a linear T0:V->U. Subtract these means from every slice (the corresponding opposite linear shears preserve (1) after translating c). Write the centered light multisets as {+/-d_v} and {+/-e_w}; d_v or e_w may be zero, representing two copies of zero. Equal second moments give
    (w(d_v))^2 = (e_w(v))^2  for all v in I,w in K.     (2)

There is a symmetric 2x2 matrix M(v), its entries homogeneous quadratic polynomials in the two coordinates of v, with M(v)=d_v d_v^t for every v in I. To construct it, take three distinct light w_i. Evaluation of a binary homogeneous quadratic at these three representatives is an isomorphism: a nonzero quadratic has at most two projective roots. Specify w_i^t M(v) w_i=(e_{w_i}(v))^2 as polynomial identities. Equation (2) proves the stated equality on I. For each further light w, the polynomial identity
    w^t M(v) w=(e_w(v))^2
holds because both sides are homogeneous quadratics agreeing at six directions. The determinant of M is a homogeneous quartic and vanishes at those same six directions; hence it is the zero polynomial.

We give the precise algebraic factorization (over F17, not merely its closure). If M is nonzero, a rank-one symmetric polynomial matrix whose entries have homogeneous degree two has form H(v) lambda(v) lambda(v)^t, where either H is a nonzero constant and lambda has homogeneous linear components, or H is a homogeneous quadratic and lambda is a nonzero constant vector. For a zero diagonal entry the determinant forces the off-diagonal entry zero, giving the second case. Otherwise write M=(A B;B C), AC=B^2. Divide out the homogeneous gcd of A,B,C. In the primitive matrix, the two nonzero diagonals are coprime (a common irreducible would divide B); unique factorization forces each to be a constant times a square and B their root product times a constant. The relation between the constants allows one common scalar, absorbed into H. The homogeneous degrees give exactly the two cases. If H is constant and lambda linear, choose a light v where lambda(v) is nonzero. Since M(v)=d_v d_v^t, a nonzero diagonal entry shows H is a square in F17. If H is quadratic and lambda constant, choose a light w with w(lambda) nonzero. The polynomial identity for that w shows H=(e_w(v)/w(lambda))^2, again a square of a linear form over F17. The zero matrix is included by taking the zero map.

Consequently there is a linear T:V->U such that M(v)=(Tv)(Tv)^t identically. Equality of rank-one outer products implies d_v=+/-Tv (including zero), and the quadratic polynomial identity for each w gives e_w=+/-T^*w. Thus the original light multisets are exactly
    A_v={T0 v+Tv,T0 v-Tv},
    B_w={T0^*w+T^*w,T0^*w-T^*w}.
No generic position or noncollision assumption was made in the interpolation.

## 4. Mass12: consequences for doubles

Work in centered coordinates. A heavy double [u:v] must, by (1), project to one of +/-w(Tv) at every one of the six light w. If u is neither Tv nor -Tv, the two nonzero linear forms on w given by w(u-Tv), w(u+Tv) have at most one projective zero each, covering at most two directions, a contradiction. Hence every double on the primal lies on one of the two graph lines M_+, M_- defined by +/-T. A light double occurs exactly when Tv=0. The dual statement is symmetric.

Every graph line has at least one light point in each of six directions. If one contains a heavy double, its mass is at least 6+2=8; the cap forces equality and leaves no room for any other double (an additional light double adds one, an additional heavy double adds two). This contradicts the marked criterion on mass8 lines. Thus ALL doubles are in light slices on both sides. If T=0, all six light slices are double points on the same graph line, of mass at least12, impossible under cap8 through a double. If T has rank2, no light double exists, impossible since d>=1. Therefore rank(T)=1, and there is exactly one light double, at the kernel direction v0, which must belong to I. Dually the unique double is at w0 annihilating im(T), which must belong to K. In centered coordinates the doubles are [0:v0] and [w0:0], incident. In original coordinates they are [T0 v0:v0] and [w0:-T0^*w0], again incident. Each of the two graph lines contains at least six light points plus the extra copy at the kernel point, mass>=7. With only one double no mass8 line through it is allowed, so both have mass exactly7 and no heavy graph point. The opposite graph lines are the annihilators of these two lines, with the same signs in the B coordinates. This proves all claims.

## 5. Formalization and scope

[Lean scalar and finite-field core](../sims/HighLine30.lean) exact blob 856a78e89c53bf5f7b8f7f004a2c627ec8f943f4, SHA256 ce882fdfd2540ceb372b5fdb243312f83f9f6413ceb84c44bb97ffd23b192c40. Lean 4.36.0-rc2 with --error=hasSorry: all six named declarations PASS; only propext and Quot.sound (last two propext alone). In particular the literal projective F17 linear-form unique-root statement uses kernel decide, and the union-of-two-roots theorem uses it without any finite cardinality surrogate. The mass cap consequences are universally quantified natural-number lemmas. The coordinate incidence bridge, homogeneous interpolation and UFD rank-one argument are explicit analytic proof, not fully Lean formalized. Author-level conditional; independent review requested. The residual branch now has the stronger caps above, but this does not exclude mass204 or change the verified solution count.
