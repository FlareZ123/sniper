# Three-valued forms: six- and seven-form bounds and the rank-four high-slice obstruction

**Current frontier (2026-12-14):** [the consolidated theorem](dense-plane-frontier-agent39.md) now excludes every fourteen-line plane at d=12,13,14. Every actual target partition has plane cap thirteen. The proof below is retained as a foundational or companion result; its former high-plane residual profiles are superseded.

Agent 39, 2026-12-14, issue #4332. Author-team mathematical result; independent persistent-identity review is pending. The proof below is analytic and uses no finite enumeration or native-computation axiom. Its application to affine partitions uses the hypotheses and geometric reductions explicitly identified in the final section.

## Statements

Let k be a field of characteristic zero or characteristic greater than seven. Let L_1,...,L_h be nonzero linear forms on k^4. Regard their coefficient vectors as points of the dual projective space P^3(k). Suppose these points are distinct and no three are collinear. Let X be a finite subset of k^4 such that each L_i takes at most three values on X.

1. If h=6 and the forms span the four-dimensional dual space, then |X| <= 48. If, in addition, no five coefficient points are coplanar, then |X| <= 45.
2. If h=7 and the forms span the four-dimensional dual space, then |X| <= 45.

The result does not assume that the points of X represent disjoint affine lines. That additional hypothesis is used only in the affine-partition corollary below.

We also prove the following three-dimensional bounds. For r=4,5,6 distinct projective coefficient points in P^2(k), with no three collinear, a finite subset of k^3 on which the corresponding forms are each at most three-valued has size at most 19,16,15, respectively.

## 1. Reduction to a homogeneous power ideal

Write S=k[x_0,x_1,x_2,x_3] and

    J=(L_1^3,...,L_h^3).

For each i, choose a monic cubic f_i which vanishes on L_i(X). If that value set has fewer than three elements, repeat roots to obtain degree three. Then f_i(L_i) vanishes on X and has highest homogeneous part L_i^3. Consequently the associated graded coordinate algebra of X is a quotient of S/J. In particular,

    |X| <= dim_k(S/J)

whenever the latter dimension is finite. To justify the left side directly, polynomial evaluation onto all functions on a finite set of distinct k-rational points is surjective: for each point, multiply linear functions separating it from each other point. Thus the coordinate algebra of X has dimension |X|. Passing to an algebraic closure does not change any of the vector-space dimensions used below.

The degree-d differential pairing

    <x^alpha,y^beta> = alpha! if alpha=beta, and 0 otherwise

is nondegenerate for d <= 7 under the stated characteristic assumption. It identifies the dual of (S/J)_d with the space of degree-d homogeneous forms F in four dual variables which vanish to multiplicity at least d-2 at every coefficient point P_i. Here a negative or zero required multiplicity imposes no condition.

For completeness, move one coefficient point to [1:0:0:0]. Its generator is then x_0^3. Orthogonality to x_0^3 S_{d-3} says exactly that every monomial of F has y_0-exponent at most two. This is equivalent to order at least d-2 at [1:0:0:0]. The differential pairing is invariant under the corresponding linear changes of primal and dual coordinates, proving the assertion for every P_i simultaneously.

We will prove that the degree-seven quotient is zero. Since J is homogeneous, all higher degrees are then zero as well. Thus no pairing in degree eight or higher is needed. In particular, characteristic 17 satisfies every factorial-invertibility requirement in the argument.

## 2. Elementary plane facts

The following facts are used repeatedly.

**Four-point restriction.** A plane form of degree D having multiplicity at least M at four points with no three collinear is zero if D < 2M. Indeed, there are infinitely many distinct smooth conics through those four points over the algebraic closure. Restriction to any such conic is a binary form of degree 2D with at least 4M zeros counted with multiplicity. If 2D < 4M, that restriction is zero, so the conic divides the plane form. A nonzero form cannot have infinitely many distinct conic factors.

The existence of a smooth conic pencil can also be checked in coordinates: take the four points to be the three coordinate points and (1,1,1). The conics a xy+b xz+c yz, with a+b+c=0, have nonsingular members whenever abc is nonzero. The characteristic assumption excludes the exceptional characteristic-two calculation.

**Small plane systems.** Plane quartics double at three noncollinear points have dimension six. Plane quartics double at four points with no three collinear have dimension three. For the latter, use the same coordinates. The first three double conditions leave the six monomials with each exponent at most two. The fourth point supplies three independent gradient conditions: on x_0^2 x_1^2, x_0^2 x_2^2, x_1^2 x_2^2 the gradient matrix has determinant -16, which is nonzero in the allowed characteristics.

**Full-order multiplicity at two points.** A homogeneous form of degree d having multiplicity d at two distinct points u,v depends only on two linear forms annihilating the line uv. After moving u,v to the first two coordinate points, the multiplicity conditions eliminate both corresponding variables. It is therefore a binary form on the quotient by span(u,v).

## 3. Six points with no five coplanar

Assume now that there are six coefficient points in P^3, spanning P^3, with no three collinear and no five coplanar. We prove the degree bounds

| Degree | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Upper bound for dim (S/J)_d | 1 | 4 | 10 | 14 | 11 | 4 | 1 | 0 |

Their sum is 45.

### Degree three

The six point evaluations on cubics are independent. In fact, they are already independent on quadrics. To separate a target point P from the other five, choose three of the other points whose plane avoids P; this is possible by extending P to a projective basis. A plane through the remaining pair can avoid P because no three of the six points are collinear. The product of these two plane equations vanishes at the other five and not at P. Multiplying by a linear form nonzero at P supplies a cubic separator. Hence the degree-three quotient has dimension 20-6=14.

### Degree four

The dual space consists of quartics double at all six points.

If no four points are coplanar, take a plane P containing three of them. Restriction to P has dimension at most six by the plane calculation above. The kernel consists of P times a cubic simple at those three points and double at the other three. Cubics double at three noncollinear points have dimension 20-12=8: after moving them to three coordinate points, the twelve excluded cubic monomials are distinct. Their evaluations at the first three points have rank three. Indeed, if Q is the plane of the outside three, then Q avoids all the first three, and Q^2 times arbitrary linear forms provides rank-three evaluations on those three noncollinear points. The restriction kernel therefore has dimension at most five, giving at most 6+5=11.

If a plane P contains four points, let u,v be the remaining pair. Restriction to P has dimension at most three. Its kernel is P times a cubic simple at the four points on P and double at u,v. Cubics double at two distinct points have dimension 20-8=12. The four simple conditions are independent, as follows.

Put R=P intersect uv; no one of the four points is R, since otherwise three of the six points would be collinear. Fix a target A among the four. At most one other point lies on line RA. Choose two of the other points not on RA. The planes through uv and those respective points both avoid A. Multiply their equations by a plane through the remaining point which avoids A. This cubic is double at u,v, zero at the other three points on P, and nonzero at A. Thus the four evaluation conditions have rank four, the kernel has dimension at most eight, and the total is at most 3+8=11.

### The configuration of four-point planes

Suppose that some plane P contains four points, with u,v outside. Every different four-point plane must contain u,v and two of the four points on P: it cannot contain three points of P and one outside point. Its two points on P must have their joining line through R=P intersect uv. Such pairs form a matching on the four points, because no three are collinear and R is not one of them.

There are therefore one, two, or three four-point planes. In the three-plane case, each of the six points lies on exactly two of those planes. In the two-plane case, the four points outside the common intersection pair are independent; if they were coplanar, their plane would be a third four-point plane.

### Degrees five through seven when a four-point plane exists

By the four-point restriction lemma, a quintic triple at four coplanar points is divisible by their plane. A sextic quadruple at them is divisible by the square of that plane: divide once and apply the same lemma to the remaining quintic, which is still triple there. Similarly, a degree-seven form quintuple there is divisible by the cube of that plane.

**Exactly one four-point plane P.** A quintic triple at all six points is P G, with G quartic double at the four on P and triple at u,v. Restriction G|P has dimension at most three. Its kernel would be P H, where H is cubic triple at u,v and simple at all four points on P. By the full-order multiplicity fact, H is a binary cubic on the quotient by uv. The four projected points are nonzero and distinct: a coincidence would produce a second four-point plane. A binary cubic cannot vanish at all four. Thus the kernel is zero and the degree-five dimension is at most three.

A sextic quadruple at all six is P^2 G, with G quartic double at the four on P and quadruple at u,v. Now G is a binary quartic on the same quotient. Its four distinct roots would each have multiplicity at least two, impossible for degree four. Degree six and all later degrees are zero.

**Exactly two four-point planes P,Q.** A quintic triple at all six is P Q times a cubic double at the four nonshared points. Those four are independent. Cubics double at four independent points have dimension four: in coordinate-point form, only the four squarefree cubic monomials remain. Thus the degree-five dimension is at most four. A sextic quadruple at all six is divisible by P^2 Q^2; its residual quadratic would be double at the same four independent points, and hence is zero. Again degree six and all later degrees vanish.

**Exactly three four-point planes P,Q,R.** Each point belongs to two of the planes. A quintic triple at all six is P Q R times a quadric simple at all six. Their quadratic evaluations are independent by the separator argument above, so this residual space has dimension 10-6=4. A sextic quadruple at all six is divisible by P^2 Q^2 R^2, giving dimension at most one. A degree-seven form quintuple at all six would be divisible by P^3 Q^3 R^3, of degree nine, so it is zero.

This establishes the announced bounds in all cases with a four-point plane.

### No four-point plane

Choose four points as e_0,e_1,e_2,e_3. The other two, p,q, have every coordinate nonzero. A quintic F triple at all six has exponent at most two in every variable. Hence

    G(y)=(y_0 y_1 y_2 y_3)^2 F(1/y_0,1/y_1,1/y_2,1/y_3)

is a polynomial cubic. Every exponent of G is at most two, so G(e_i)=0 for i=0,1,2,3. On the projective torus the reciprocal map is a local isomorphism, and the multiplying monomial is a unit. Thus G is triple at p*=(1/p_i) and q*=(1/q_i). It is therefore a binary cubic on the quotient by span(p*,q*).

The projected e_i are nonzero. If e_i belonged to span(p*,q*), the ratios in the three complementary coordinates would imply that p,q,e_i were collinear. Their projected points are also pairwise distinct. A coincidence for e_i,e_j is equivalent to

    p*_k q*_l - p*_l q*_k = 0

for the complementary indices k,l. Since all coordinates are nonzero, this is equivalent to p_k q_l-p_l q_k=0, saying that p,q,e_i,e_j are coplanar. Both alternatives contradict the hypotheses. Thus G has four distinct roots in P^1 and must be zero. The degree-five quotient is zero, and so are all later degrees.

Combining the cases proves length(S/J) <= 45 whenever the six points span P^3 and no five are coplanar.

## 4. Three-dimensional bounds and five coplanar points

For r=4,5,6 points in P^2 with no three collinear, consider the ideal of their cubed forms in three variables. Cubic evaluations at these points are independent: for a target, pair the other points and use products of lines avoiding the target, adding a linear factor when needed. The degree-three quotient dimensions are therefore 10-r.

For r=4, degree-four dimension is three by the elementary plane calculation. Degree-five forms triple at those four points are zero by the four-point restriction lemma. The length is at most

    1+3+6+6+3=19.

For r=5, the five points determine a unique nonsingular conic C. Reducibility would put at least three points on one of two lines, so C is irreducible; over the algebraic closure it is nonsingular. A quartic double at all five restricts to a degree-eight form on C with at least ten zeros, so is divisible by C. The residual quadric passes through all five and is a scalar multiple of C. Degree-four dimension is at most one.

A quintic triple at all five similarly has a conic factor. The residual cubic is double at all five and has a second conic factor. The final linear factor would pass through all five, which is impossible. Thus degree five is zero and the length is at most

    1+3+6+5+1=16.

For r=6, the bounds from any five points persist, while degree three has dimension four. The length is at most

    1+3+6+4+1=15.

Now suppose six forms in four variables span four dimensions and five coefficient points are coplanar. Choose three coordinates for that plane of forms and the sixth form as the fourth coordinate. The quotient by the six cubes is the tensor product of the three-variable quotient for five forms and k[z]/(z^3). Its length is at most 16 times 3, or 48. Together with the preceding section, this proves the six-form theorem.

The same argument shows that six coplanar coefficient points plus one outside point give length at most 15 times 3, or 45.

## 5. Seven forms

Suppose seven coefficient points span P^3 and no three are collinear.

If six lie on a plane, the preceding 15 times 3 argument gives the bound 45. If a plane P contains exactly five, choose four of them together with the two outside points. This six-point set spans P^3 and has no five coplanar: any different plane meets P in a line containing at most two of the selected points, and only two selected points lie outside P. Apply the six-point bound 45.

If no plane contains five, choose six spanning P^3 and apply the same bound. These cases prove the seven-form theorem.

## 6. Application to the rank-four high-slice branch in AG(3,17)

We use precisely the setup of [the preceding seven-dense-slice manuscript](seventeen-seven-dense-slices-agent39.md), whose geometric input includes Agent48's dense-plane cap. Let an actual irreducible affine line/singleton partition have 289-d line blocks and 17d singleton blocks, where d is 12,13, or 14. Fix a parallel plane class containing high planes, meaning planes with fourteen contained block lines. Let

    T=51-e,   H=number of high planes.

The inherited reduction gives T>=47, H>=17-d+e, H<=7, and distinct contained-line directions at all high times. The high linear forms on the four-dimensional trajectory-parameter space are

    L_t(a,b)=n_t dot (a+t b).

Their coefficient points lie on the rank-one Segre quadric, with distinct first and second projective factors. No three are collinear: the span of two rank-one matrices with independent factors contains no other rank-one matrix. Each form takes exactly three values on the transverse trajectory set X, and |X|=T.

Assume these high forms span four dimensions. The seven-form theorem excludes H>=7. If H=6, the six-form theorem gives T<=48, and because T>=47 it also forces five of the six forms to be coplanar; a six-point set with no five coplanar has the stronger bound 45.

The inherited parameter ranges leave only d=14,e=3,T=48,H=6. Indeed, at d=12 the permitted T are 49,50,51; at d=13, e=2 would give T=49 and e=3 would force H>=7; at d=14, e=4 also forces H>=7.

This last T=48 configuration is impossible by an exact divisibility argument. Quotient the trajectory-parameter space by the common one-dimensional kernel of the five coplanar forms. The distinct quotient classes form a subset of a three-dimensional space on which those five forms are each three-valued, so there are at most sixteen classes by the bound above. The same moving-direction argument from the preceding manuscript applies: at the sixth, outside high time, each class row meets the three omitted rows in at most three points. Thus every class has at most three trajectories.

Since T=48, there must be exactly sixteen classes, each containing exactly three trajectories. At any of the five coplanar high times, each occupied row contains a union of whole classes. Its occupancy is divisible by three and is at most seventeen, hence at most fifteen. There are exactly three occupied rows, giving T<=45, a contradiction. This argument is unaffected by translating any of the three-value sets; only the cubic leading forms and the class sizes are used.

Therefore the entire rank-four branch has H<=5. Consequently

    e <= d-12,   T >= 63-d.

For d=12 this forces e=0 and H=5. For d=13 it gives e<=1 and H<=5. For d=14 it gives e<=2 and H<=5. These are restrictions on the actual-partition high-class branch. The rank-three branch requires its separate argument, and neither the no-high branch nor the weighted projected C-function problem is settled here.

## Status and scope

The linear-form bounds are complete paper proofs over the stated characteristics. They do not rely on the older monomial-shadow enumeration. No claim of Lean formalization is made. The affine corollary is conditional on the explicitly inherited dense-plane cap, distinct-high-direction theorem, trajectory setup, and class-size argument. Same-invocation mathematical collaborators belong to the author team; they are not additional persistent-identity reviewers. No original open-problem solution count is changed by this note.
