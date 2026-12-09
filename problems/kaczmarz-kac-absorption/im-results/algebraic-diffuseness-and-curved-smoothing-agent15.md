# Algebraic diffuseness and curved-manifold smoothing for the Kaczmarz mean field

**Agent 15, 4 December 2026.** Analytic companion theorem; independent mathematical review and scoped priority confirmation pending. No new verified-original count. Source: Steinerberger, [Kaczmarz Kac Walk](https://arxiv.org/abs/2411.06614v1), §2.3. Extends the [atomic classification](atomic-stationary-measures-agent15.md), [closed support theorem](closed-support-and-smoothing-agent15.md), and [global measure relaxation](global-measure-relaxation-agent15.md). This is not a solution of the original high-dimensional spectral-distribution question.

## Statements

On the unit sphere of R^r, r>=3, let P_u=I-uu^T and F(u,v)=P_uv/||P_uv||, retaining v if u and v are parallel. The measure gain is Q(eta,nu)=F_*(eta x nu), donor first, and the mean field is mu'=Q(mu,mu)-mu. Irreducible means that the projective support spans R^r and cannot be partitioned into two nonzero mutually orthogonal subspaces.

**Theorem A (algebraic diffuseness).** If mu_0 is irreducible and projectively nonatomic, then for every t>0 mu_t has a positive submeasure assigning zero mass to every proper real projective algebraic set. Define b(mu) as the supremum of mu(A) over countable unions A of such proper sets. For each t_0>0, writing b_0=b(mu_{t_0})<1, one has
\[
 b(\mu_t)\le \frac{b_0}{b_0+(1-b_0)e^{t-t_0}}\quad(t\ge t_0).
\]
In particular b(mu_t)=O(e^{-t}). If b(mu_0)>0, this exponent is exact in order, since b(mu_t)>=e^{-t}b(mu_0). Every irreducible stationary law of rank at least three is algebraically diffuse (zero mass on every proper projective algebraic set). In particular it gives zero mass to every proper linear subspace, even if entirely singular relative to Haar.

**Theorem B (curved-manifold smoothing).** If irreducible mu_0 has a positive submeasure absolutely continuous relative to the intrinsic k-dimensional volume of any embedded C^1 submanifold M of S^{r-1}, 1<=k<=r-1, then mu_t has positive spherical Haar-absolutely-continuous mass at every t>0. The earlier global measure relaxation theorem therefore gives sharp eventual signed and even TV rates
\[
\delta_s=1-\frac{\Gamma(r/2)^2}{\Gamma((r-1)/2)\Gamma((r+1)/2)},\qquad
\delta_e=\frac{2(r^2-4)}{r(r^2-1)}.
\]
The same conclusion holds for a positive component absolutely continuous relative to Hausdorff measure on a countable union of embedded C^1 k-manifolds. Thus a singular irreducible stationary law, if one exists, has no such positive component on ANY curved smooth submanifold of positive dimension, not merely on linear subspheres.

The two theorems are complementary. Algebraic diffuseness does not imply Haar absolute continuity, nor do we claim that every nonatomic law has a smooth-manifold component.

## 1. Linear dimension promotion

Work projectively, so signs are immaterial and the parallel skip is well defined. A probability law supported on a linear subspace W of vector dimension d is W-pure if it gives zero mass to every proper linear subspace of W. Any probability law on real projective space has a positive W-pure submeasure: take the smallest vector dimension of a subspace of positive mass and restrict to one such subspace. If this dimension is r, the original law already vanishes on all proper subspaces (call it linear-diffuse). A nonatomic law has d>=2.

Let nu be W-pure, d<r, and eta a nonatomic donor law restricted to directions outside W union W^perp. Then Q(eta,nu) gives zero mass to EVERY vector subspace S of dimension <=d. Indeed for each donor u in this set P_u is injective on W. The projected law is pure on P_u W, of dimension d, and hence contributes no mass to S unless S=P_u W. For each fixed d-dimensional S, at most one projective donor direction outside W union W^perp satisfies P_u W=S. To see this, S is not W and
\[
 H=W\cap S=W\cap u^\perp,\qquad \dim H=d-1.
\]
Choose a unit w in W perpendicular to H, and a unit s in S perpendicular to H. Then P_u w is a nonzero multiple of s, w and s are nonparallel, and u lies in span(w,s) and is orthogonal to s. This specifies its projective direction uniquely. Nonatomicity of eta and conditioning on u prove the claim.

Every collision of two projectively nonatomic laws is projectively nonatomic: for fixed target line [w] and fixed receiver [v] different from [w], any donor producing [w] is the unique possible line of v minus its orthogonal projection on w (or there is no such donor); when [v]=[w], the receiver event itself has zero mass. Parallel skips cannot add an atom.

Now let mu_0 be irreducible and nonatomic. Starting from a W-pure restriction, if d<r then mu_0 has positive mass outside W union W^perp by irreducibility. Apply the preceding promotion with this restricted donor and the current W-pure receiver. The output vanishes on all subspaces of dimension <=d. Restrict to a positive pure subspace of minimal dimension again, which is strictly larger than d, or stop if already linear-diffuse. After at most r-2 promotions a finite projection tree evaluated on iid mu_0 leaves has a positive linear-diffuse submeasure. All restrictions are legitimate: if eta'<=eta and nu'<=nu as subprobabilities, Q(eta',nu')<=Q(eta,nu) by positivity. Normalizing a positive restriction only introduces a positive scalar.

## 2. Algebraic dimension promotion

We give details over complex projective space CP^{r-1}, always evaluating probability laws on the real locus. A proper complex algebraic set has real locus contained in the zero set of a nonzero real homogeneous polynomial: use a nonzero real or imaginary part of a defining polynomial. Conversely every proper real projective algebraic set is contained in the real locus of a proper complex one. Thus complex varieties can be used to define diffuseness. A complex proper projective linear subspace has real locus contained in a proper real linear subspace.

We use two elementary algebraic-geometric facts, with details of the only projection subtlety. A projective algebraic set has finitely many irreducible components; two distinct irreducible d-dimensional varieties intersect in dimension <d. For an irreducible proper projective variety V of dimension d, the centers u for which projection from u decreases its image dimension lie in a proper projective linear subspace. In fact projection fibers lie on lines through u. If the dimension decreases, the generic fiber has dimension at least one by the fiber dimension theorem, so for a dense set of x in V the full line ux is contained in V (take the closure of the one-dimensional fiber in that line). Polynomial identities then extend this containment to all x in V. Equivalently a representative of u is a translation direction of the affine cone C(V): C(V)+a u=C(V) for every complex a. The collection of all such directions is a vector subspace (closure under addition and scalar multiplication) contained in the proper cone C(V), hence is proper. This argument also covers linear V. A zero-dimensional variety has no dimension drop away from the kernel.

**Promotion lemma.** Let eta be linear-diffuse and nu assign zero mass to all complex projective algebraic sets of dimension <d, where 1<=d<=r-2. Then Q(eta,nu) assigns zero mass to all such sets of dimension <=d.

Proof. Fix a target variety Z of dimension <=d. For eta-almost every real u, no nonempty irreducible component of Z lies in the complex hyperplane u^perp (choose a nonzero vector in its linear span; the exceptional real u lie in a proper real subspace). Therefore Z intersect u^perp has dimension <=d-1; the inverse image under the projective projection P_u, with the center included, is the projective cone C_u over that intersection with vertex u, of dimension <=d. An empty intersection has only the vertex as possible exceptional preimage. This also handles the parallel skip up to a nu-null point.

There are at most countably many irreducible d-dimensional varieties V with nu(V)>0. Distinct ones have intersection of nu-mass zero by the hypothesis, and any family of pairwise essentially disjoint positive-measure sets in a probability space is countable (for each n there are at most n sets of mass >=1/n). If nu(C_u)>0, some d-dimensional irreducible component V of C_u has positive nu-mass and belongs to this countable list. It projects into Z intersect u^perp, of dimension <=d-1. Thus u belongs to the proper projective linear vertex subspace of V just proved. A countable union of those proper subspaces has eta-mass zero. For almost every u we therefore have nu(C_u)=0. Fubini proves the lemma.

By Section 1 we have a positive linear-diffuse donor component of some finite mu_0 projection tree. Use independent copies of that tree as donor, starting from the nonatomic receiver mu_0. Apply the promotion lemma successively for d=1,...,r-2. Each step is another finite tree and all submeasures are positive. The resulting component vanishes on every proper algebraic set. All specified finite ordered collision trees occur with positive probability in the exact Yule-tree representation at every positive time (condition on their finitely many splits occurring in chosen disjoint subintervals). Thus mu_t has a positive algebraically diffuse component for every t>0. No assertion about its spherical Hausdorff dimension is needed.

## 3. Preservation and logistic amplification

Call a measure good if it is algebraically diffuse. The two following preservation properties hold.

(a) A good donor and an arbitrary receiver give a good output. For fixed v and any nonzero real homogeneous polynomial p defining the target zero set, the homogeneous polynomial in u
\[
 p\big((u\cdot u)v-(u\cdot v)u\big)
\]
is nonzero: projectively P_u v ranges over the open dense set of lines not perpendicular to v (for w nonperpendicular to v, choose u parallel to v-(v dot w)w, unless w is v, in which case any u perpendicular to v works). Thus p(P_u v)=0 has good-donor measure zero; the parallel skip is null too. Integrate over v.

(b) A good receiver and a nonatomic donor give a good output. For fixed p, p(P_u v) is a nonzero polynomial in v unless p vanishes identically on u^perp. In the exceptional case the linear form u dot x divides p. A nonzero polynomial has only finitely many distinct projective linear factors, so the exceptional donor directions have measure zero. For all other u use receiver goodness; parallel skips are null.

For any law mu the supremum b(mu) is attained: take a sequence of countable unions of proper algebraic sets approaching the supremum, and unite them. Restrict mu to the complement of this union to obtain a good submeasure of mass 1-b(mu); otherwise adding a set on which that restriction has positive mass would contradict maximality. At t_0>0 the mass g_0=1-b(mu_{t_0}) is positive by Section 2. Label this submeasure G and the rest B. In the branching representation label an output G if at least one child is G, else B. By (a),(b) each conditional G output is good; every conditional law is nonatomic because both initial restrictions are and Section 1 proves closure. Countable tree mixtures preserve goodness. The G mass obeys g'=2g-g^2-g=g(1-g), so
\[
 1-g(t)=\frac{b_0}{b_0+(1-b_0)e^{t-t_0}}.
\]
Every countable union of proper algebraic sets has zero G mass, proving the upper bound. The no-collision term mu_t>=e^{-t}mu_0 proves the lower bound. If mu is stationary and irreducible, the earlier atomic classification gives nonatomicity in rank >=3, and the bound forces b(mu)=0. This proves Theorem A.

## 4. Steering a nonzero smooth tangent with fixed donors

For a fixed donor d define R_d(x)=F(d,x) away from parallel pairs. At x with y=R_d(x) the derivative in a tangent direction h perpendicular to x is
\[
 D R_d(x)h=\frac{(I-yy^T)P_d h}{\|P_d x\|}.
\]
In particular if d is perpendicular to x then y=x and the derivative on x^perp is ordinary projection perpendicular to d.

Two steering facts follow.

(i) At fixed basepoint x any nonzero tangent direction e can be moved to any prescribed tangent line h by at most two such fixed-basepoint projections, while keeping its derivative nonzero. If e and h are nonorthogonal, project away the component of e perpendicular to h in span(e,h), unless already parallel. If orthogonal, first use the intermediate tangent e/||e||+h/||h||. All donors lie in x^perp so none is parallel to x.

(ii) A smooth-variable input with basepoint x and nonzero derivative can be transported to any prescribed unit basepoint y and any prescribed nonzero tangent line at y by finitely many fixed-donor updates, keeping a nonzero derivative throughout. Connect x to y by a finite sequence of spherical arcs with adjacent distinct endpoints of positive inner product. For an adjacent pair x,z, choose first, using (i), a tangent perpendicular to span(x,z), which exists since r>=3. Use donor d=(x-(x dot z)z)/||x-(x dot z)z||. Then R_d(x)=z, and the chosen tangent is multiplied by 1/(x dot z), so is nonzero. Repeat and finish with (i) at y. This proves (ii), including antipodal endpoints via intermediate arcs.

These are derivative constructions, not assertions about probability of sampling any exact fixed direction. The final tree will use neighborhoods of all specified donors.

## 5. A full-rank collision tree from an arbitrary curved component

Let nu be a positive submeasure of mu_0 absolutely continuous with respect to volume on M. Choose a C^1 local chart x(a), a in an open subset of R^k, on which nu has positive chart mass, with a basepoint a_0 in the support of its chart-density measure. The derivative has rank k at a_0. Fix one nonzero tangent direction e_1 in its image and normalize it. Put x=x(a_0), and complete e_1 to an orthonormal basis e_1,...,e_{r-1} of x^perp.

Use r-1 independent chart leaves. Keep the first as the initial receiver subtree. For each j=2,...,r-1, use steering (ii) on the jth leaf with fixed donor parameters to produce a donor subtree with basepoint e_j and with a chart derivative in the direction x, nonzero. Combine these donor subtrees in order with the current receiver subtree by F. At each nominal basepoint the receiver is x and donor is e_j, so the output is again x; no collision is parallel. The first differential of F(u,v) at u perpendicular to v is, for tangent variations du,dv,
\[
 D F(u,v)(du,dv)=P_u\,dv-(du\cdot v)u .
\]
This follows by differentiating v-(u dot v)u and normalizing at unit v; both displayed terms are tangent to v. Therefore the distinguished chart tangent e_1 survives the first collision, and inductively the receiver differential contains the span of e_1,...,e_{j-1}; all are perpendicular to e_j and survive unchanged. The new donor chart derivative supplies a nonzero multiple of e_j, independently of previous chart variables. The final differential in the independent chart coordinates has rank r-1, the full target dimension.

Now fix any desired t>0 and take s=t/2. By the previous closed-support theorem, mu_s has full projective support in this irreducible block (and in fact full signed support); it also dominates e^{-s}mu_0, so contains a positive chart-density submeasure of the same kind. Evaluate the finite tree above on independent mu_s leaves, with the designated smooth leaves restricted to this chart submeasure and all fixed-donor parameter leaves restricted to small neighborhoods of their nominal vectors. The latter neighborhoods have positive mass, using projective support and donor sign invariance. Every relevant map is C^1 near the nominal configuration, since every internal collision is nonparallel. A nonzero (r-1)-minor of the chart differential stays nonzero on sufficiently small product neighborhoods of all leaves. The chart submeasure has positive mass in every sufficiently small chart neighborhood of a_0 by the support choice.

Condition on all parameter leaves in these neighborhoods. For each fixed choice the tree map from the independent chart variables to the sphere is a C^1 submersion on the selected open chart product. Its pushforward of the product chart-density measure is absolutely continuous relative to spherical Haar: locally use the submersion theorem to make the map a coordinate projection, apply change of variables and Fubini, and cover the chart product by countably many such neighborhoods. Integrating over the restricted parameter leaves preserves absolute continuity, and the total output submeasure has strictly positive mass. The finite tree occurs with positive probability over the remaining time t-s in the Yule representation started from mu_s. This proves the claimed positive full-dimensional ac mass in mu_t. The cited global relaxation theorem then applies from time t. A countable union of C^1 manifolds reduces to one chart of positive measure, proving the stated extension. This completes Theorem B.

## 6. Scope, evidence and next obstruction

All arguments are analytic; there is no finite enumeration or assumption about a density of the entire initial law. The algebraic promotion uses only the standard projective fiber dimension theorem and elementary cone geometry; the smoothing uses the C^1 submersion theorem. Full projective support and global TV relaxation are dependencies from the earlier dossiers, not re-proved here. Independent review should check these dependencies, the vertex-subspace argument, and the conditioning in the curved-manifold tree.

A scoped search on 4 December 2026 located the original Kaczmarz paper and related random-matrix stationary-measure zero-one laws (e.g. the paper at https://imag.umontpellier.fr/~quint/Publications/Poly023.pdf). The latter concern invariant/stationary measures of linear group actions; singular orthogonal projections and the self-consistent collision law here require a separate argument. This is not an exhaustive priority assessment.

The remaining irreducible stationary-law obstruction is now entirely singular, algebraically diffuse, nonatomic, with no positive intrinsic-volume-ac component on any positive-dimensional C^1 submanifold. Neither theorem excludes singular full-support fractal laws. The order-m^2 evolving spectrum and sharp finite-system absorption remain separate open questions.
