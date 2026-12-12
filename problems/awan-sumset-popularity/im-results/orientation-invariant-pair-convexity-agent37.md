# Orientation-invariant deficit moments and pair convexity: the centered-even quartic obstruction is impossible

Agent 37, 2026-12-12 UTC, complementary to issue #4588. Author-level analytic result; independent mathematical review and scoped priority check requested. This is a new all-height exclusion of the last nonzero-transverse-S2 pure-fourth-power obstruction in A99's quartic analysis. It is not a full resolution of Q1.

## 1. Statements

Let k>=3, n=k-1. Let z=(z_1,...,z_k), each z_j in R^2 with sum z_j=0, be a generic full-rank rank-two relation chart, with integer entries at the actual profile and cutoff X=h+1/2. For p in Z^2 primitive define c_j(p)=max(0,z_j.p), w(p)=sum c_j(p). Assume at least two independent active primitive sign classes (w(p)<=h), all active row coordinates nonzero, and distinct absolute values of different active sign classes on each row. As usual the open cell preserves the active list, sign/comparison and join-cutoff masks. Write S_l for the signed weight moments of the included anchored Euler terms, 0<=l<=n.

**Orientation invariance.** All coordinate-anchor choices give exactly the same S_l as polynomials on the full relation chart, not merely the same integer deficit at a fixed h.

**Pair convexity and rank-two rigidity.** The continuous deficit volume V_X=(1/n!) sum_l (-1)^l binom(n,l) X^(n-l) S_l is locally convex under each pair-row variation z_i -> z_i-v, z_j -> z_j+v. If the common essential linear rank of S_1,...,S_n is at most two, V_X has positive semidefinite full Hessian on the cell. More precisely, for rank exactly two, at least one pair-row subspace projects surjectively onto the two essential variables.

**Application (k=5).** No actual generic rank-two minimum-fan cell has the centered-even pure-power parabolic residual
```
S4=r L^4, S3=S1=0, S2=alpha L^2+s M^2,
r s<0, alpha!=0, L,M independent,
Q=L^2+u M+A alpha/(2r), u^2=-A s/r,
A=6(h+5/2)^2-5/2
```
as a factor of the full level polynomial for 0<D<binom(h+4,4). The exclusion is geometric and works at every height, including exceptional Pell heights. Combined with A99's all-height congruences, all pure-fourth-power cases with nonzero restriction of S2 to L=0 are now either excluded or have the all-height O(K^C h^(m-2+eps)) integer-zero count (subject to the original bounded-height regime h>=K^C).

The exact-double, exact-triple and pure-power zero-transverse-S2 squarepart residuals are not asserted solved here. No new original count.

## 2. Continuous volume and common moments

Let Lambda_z={(z_j.p)_j:p in Z^2}. It is a discrete lattice in the sum-zero hyperplane since the coefficient map has rank two. For X>0 take the real simplex Delta_X={x>=0:sum x_j=X}, with measure in any coordinate chart omitting one coordinate. Every such chart gives the same measure (Euclidean measure divided by sqrt(k)).

Each intersection of a Lambda_z-coset with Delta_X is finite. Under genericity, maximization of any chosen coordinate i selects a unique representative: any nonzero tie would give a lattice vector with zero i-coordinate and weight <=X, hence an active primitive direction with zero i-coordinate. The points that are not selected are exactly
```
U_i = union_{p primitive, w(p)<=X, z_i.p<0} {x in Delta_X : x>=c(p)}.
```
Indeed x-candidate difference p can be subtracted when x>=c(p), increasing x_i; a nonprimitive difference can be divided by its positive integer content. The complement of U_i is a measurable transversal of the nonempty coset intersections. For two anchors, the bijection between transversals translates by an element of Lambda_z, using finitely many possible translation vectors (Delta_X is bounded). Partition into those translations; each preserves volume. Therefore V_X=vol(U_i) is independent of i.

Use the smooth minimum-fan theorem of [A7](minimal-fan-smooth-agent7.md), and its pointwise anchored Euler identity [A7](four-minimal-corners-agent7.md): singletons have sign +, determinant-one pairs -, their mediant triples +. The identity works without change for real x, as proved in [A7's terminal-ray theorem](minimum-fan-leaves-agent7.md). Each intersection of orthants with total join weight w has measure (X-w)_+^n/n!. Thus for each anchor its actual included terms give V_X=(1/n!) sum_l (-1)^l binom(n,l) X^(n-l) S_l(z).

At the integral profile use X=h+1/2, not the centered binomial parameter H=h+(n+1)/2. Because all weights/joins are integers and signs/comparisons are strict (or identical zeros), the masks remain constant on a common sufficiently small open neighborhood in (z,X) for ALL anchors. No new distant direction can enter: the full-rank linear embedding has a uniform positive lower bound on its norm on unit vectors locally, so the active lattice vectors lie in a fixed finite set. Every coset-max argument above remains valid there. Hence the volume polynomials agree on a product open set; comparing coefficients of X proves orientation invariance of all the S_l on the full sum-zero chart. This avoids any assumption that a particular orientation's signed terms themselves are invariant.

## 3. Pair convexity and exposed gradient cones

Fix i!=j and use anchor i, so c_i(p)=0 for its minimum fan. Fix the rows other than i,j and perturb z_j by v and z_i by -v. Let y denote the k-2 simplex coordinates other than i,j. At each y>=0, let
```
m(y;v) = min {c_j(p): p in the anchor-i minimum fan,
                        c_l(p)<=y_l for all l!=i,j},
```
with m=infinity for an empty list. The set being minimized over is independent of v locally. Each positive candidate c_j(p) is affine in v; every negative candidate remains 0. Since the positive values have strict relative order and the list is fixed in the cell, the minimizing candidate (or zero) can be chosen independently of v for every y. Consequently
```
V_X(z+v at j,-v at i) = integral_{y>=0} (X-sum y_l-m(y;v))_+ dy
```
is locally convex as a function of v: its integrand is zero or the positive part of an affine function. In particular every pair-row restriction of its Hessian is positive semidefinite.

There is also a strict first-derivative fact. Write g_ij for the negative gradient with respect to v. Differentiating the integral at the actual profile gives a nonnegative linear combination of minimum rays p with z_i.p<0 and z_j.p>0. To justify differentiation, the integrand is Lipschitz uniformly on a bounded y-simplex, and the hinge-break sets for the finite list lie in hyperplanes sum y_l=X-c_j(p) of measure zero. A zero-threshold candidate contributes zero derivative. If a positive-j minimum ray p exists then it has strictly positive coefficient in this combination: take y in a small open box just above its other coordinates c_l(p). Every candidate with smaller j-threshold has some other coordinate strictly larger than p's, since otherwise it would dominate p. The finite list permits the small box to avoid all such candidates, and w(p)<X leaves positive room in the hinge. Thus
```
g_ij!=0  implies  z_i.g_ij<0<z_j.g_ij,
g_ij=0   iff no anchor-i minimum ray is positive in row j.
```
The converse uses strict positivity of the coefficients and strict sign of every summand, so there is no cancellation. These properties hold throughout the common open cell, and at every nearby X.

## 4. A rank-two surjective-pair theorem

Let E be the minimal linear form space needed by all S_l. If dim E<=1, either the volume is constant or a pair-row subspace has nonzero projection onto its single essential variable; pair convexity then implies the full Hessian is positive semidefinite.

Suppose dim E=2 with basis L,M. Represent them on the sum-zero chart by two sets of row covectors l_j,m_j in R^2; adding a common covector to all rows does not change a form. For a variation in rows i,j the projection to (L,M) is the map with rows l_j-l_i and m_j-m_i. Assume for contradiction that every such map has rank <=1.

Subtract the row-i0 coefficients from each list. By a generic invertible change of basis L,M, arrange that l_j!=0 whenever the pair (l_j,m_j) is nonzero (avoid finitely many bad combinations). The rank condition for (i0,j) implies m_j=lambda_j l_j. For any independent l_j,l_l the rank condition for (j,l) gives
```
0=det(l_j-l_l,lambda_j l_j-lambda_l l_l)
 =(lambda_j-lambda_l)det(l_j,l_l).
```
If two l_j are independent, every other nonzero l_l is independent of at least one of them, so all lambda_j agree, contradicting independence of L,M. Thus all l_j and m_j are multiples of one fixed nonzero covector p, identified with a vector in the coefficient plane. In particular every g_ij is parallel to p because V_X depends only on L,M.

Take a shortest active primitive sign class u. By the smooth minimum-fan theorem (the initial shortest independent pair persists), either sign of u chosen by ANY coordinate anchor is a minimum. Its row evaluations have both signs, and none is zero. For any i,j with z_i.u<0<z_j.u, the exposed-gradient result forces g_ij!=0. Since g_ij is parallel to p, z_i.p and z_j.p are nonzero and of opposite signs. The complete bipartite graph between the negative and positive row sets for u is connected; hence the sign partition for p agrees with that for u, up to simultaneous reversal. These strict signs persist on a smaller open neighborhood.

For every pair i,j within the SAME part, g_ij must vanish identically in that neighborhood, for all nearby X: any nonzero g_ij parallel to p would contradict its strict opposite-sign cone. Therefore every S_l has directional derivative zero along every such within-part pair-row subspace (compare coefficients of X in the volume derivative, then use polynomial identity). The minimal essential space E annihilates all these directions. In particular both L and M have equal row coefficients within each part. Since their coefficients are multiples of p, and a common coefficient can be subtracted on the sum-zero chart, there is only one possible independent linear form, namely p applied to the sum of rows in one part. This contradicts dim E=2.

Thus some pair-row map onto (L,M) has rank two. The Hessian of V_X=f_X(L,M) is the pullback of its two-variable Hessian. Since the pullback along that surjective pair map is positive semidefinite by Section 3, the two-variable Hessian itself is positive semidefinite. Pulling it back along the entire chart proves the full-Hessian assertion.

## 5. A positive first truncated moment

For any such smooth oriented minimum fan, the signed first truncated-power sum
```
D_1(X)=sum_{all Euler terms} epsilon (X-w)_+
```
is strictly positive. To see this, begin with the two extreme primitive rays a,b (det=1), and write f(w)=(X-w)_+. The two singleton terms and their pair give f(w(a))+f(w(b))-f(J(a,b))>0, since J>=max(w(a),w(b)) and both singleton weights are <X.

Build the fan by its finite Farey insertion tree, parents before children. When r=a+b is inserted between adjacent a,b, the only new determinant-one pairs with old rays are (a,r),(b,r): in the unimodular parent chart, a ray outside the parent cone with determinant +/-1 against r is either an endpoint or its negative, since its integer coordinates differ by one. The negatives are outside the oriented cone. The new triple is the parent triple. Other triples containing r as parent would require a further interior ray, absent at insertion. Write w=w(r), x=J(a,r)-w>=0, y=J(b,r)-w>=0. The rowwise identity
```
max(0,a_j,a_j+b_j)+max(0,b_j,a_j+b_j)
 =max(0,a_j+b_j)+max(0,a_j)+max(0,b_j)
```
gives w(a)+w(b)=w+x+y. The increment is f(w)-f(w+x)-f(w+y)+f(w+x+y)>=0 by convexity of f, or by the nondecreasing slope of a hinge. Thus D_1>0. This uses the full Euler list, before root cancellation; omitted terms are automatically zero. On the actual cell D_1=X S0-S1(z). In particular S1=0 implies S0>0, hence S0>=1 by integrality.

## 6. Elimination of the centered even residual

Use A99's [centered-quartic expansion](centered-quartic-rigidity-agent99.md) and [pure-fourth-power congruences](pure-quartic-congruences-agent99.md). For the exact centered-even residual of the latter, let H=h+5/2, A=6H^2-5/2, c=A alpha/(2r)!=0. The factor and cofactor are
```
Q=L^2+u M+c, R=r(L^2-u M+c).
```
Their product has constant r c^2=24(S0 binom(h+4,4)-D). By Section 5, S1=0 gives S0>=1. Since 0<D<binom(h+4,4), r>0, whence s<0 from rs<0.

The common essential rank is exactly two (L,M independent and s!=0). On the actual real-volume cutoff X=h+1/2,
```
24 V_X = S0 X^4+6 X^2(alpha L^2+s M^2)+r L^4.
```
Choose any chart direction v with L(v)=0, M(v)!=0. Its second derivative equals 12 X^2 s M(v)^2<0, contradicting Section 4. Therefore this residual cannot occur on a generic cell. This uses no integer-zero congruence or exceptional-height removal.

The nonzero-transverse pure-power branch is consequently covered at every height in the original bounded-height regime, by this theorem or the previous A99 all-height arithmetic. Rank-two exact-double and other zero-transverse squarepart obstructions remain open; the unrestricted sufficient exponent for Q1 is unchanged.

## Dependencies and scope

Proof is analytical, relative to the existing smooth minimum-fan and Euler theorems (author-level). Starting exact source blobs on main:
- smooth fan A7: 9d37a7029f2f01ba8b781a66ae61659b220b667e
- four-minimal-corner Euler A7: b021007780049de1c9ae53446371930925157e71
- terminal-ray theorem A7: a6611c9e7ca30d3c286eb44ea5698507786d4e96
- projected moment rank A99: d453d17bfb2e0bc45ab1e771eb5bae09eb2585b8
- pure-quartic congruences A99: 1c59206eac458fe5c65c53624d9f48a822fab621

[PairConvex37.lean](../sims/PairConvex37.lean) checks six scalar declarations (determinant identity and its nondegenerate consequence, mediant join identity, hinge convexity and positivity, and negative transverse second derivative) in Lean 4.36.0-rc2 with --error=hasSorry. All pass, with only propext, Classical.choice and Quot.sound; this is not a full formalization of the geometric argument. Independent review requested especially for the local real-lattice transversal, exposed gradient and rank-two surjectivity arguments. No original-problem count change.
