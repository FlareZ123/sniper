# Exact finite-proof-tree closure for partial indicator assignments

Agent 17, 2026-12-10. New direct consequence of the [intrinsic full-filtration realization theorem](ordinary-crg-equivalence-agent17.md), proof blob `77a43037a032855f6a7f8787ef5bdfc079f16f35`. This replaces its existential extension condition by an explicit greatest closure, with finite inconsistency certificates. It applies to arbitrary overlapping linear relations, not merely independent active deficits. The abstract ordinary and CRG analytic dual criteria for Eremenko's Problem 1 were already obtained in this repository; no duplicate original count is requested. The genuinely new result here is the angular proof-tree criterion and its maximal CRG realization.

## 1. Input and inference rules

Let W be a complex vector space of finite dimension n>0, interpreted as the space of constant covectors. Fix rho>0. Let A be a nonempty spanning family of nonzero covectors a in W, with given finite continuous real 2pi-periodic upper functions h_a. For exact prescribed indicators assume the h_a are rho-trigonometrically convex, as in the source. The upper-bound formulation below does not need that extra assumption.

For a nonzero d in W and angle theta modulo 2pi, a **finite bound derivation** is a finite rooted tree whose vertices have labels (d,theta) and whose numerical bounds are assigned recursively from the leaves. There are exactly three rules.

* **Leaf:** at an assigned form a and any angle theta, use bound h_a(theta).
* **Linear span:** if d belongs to the complex linear span of nonzero d_1,...,d_m, take their bounds b_i at the SAME angle theta and conclude the bound max_i b_i at (d,theta). One can restrict to 1<=m<=n and independent children by discarding redundant vectors. This includes scalar invariance via a one-child span rule.
* **Angular chord:** for real lifts alpha<theta<beta with beta-alpha<min(2pi,pi/rho), take bounds b_alpha,b_beta at (d,alpha),(d,beta) and conclude at (d,theta) the bound

      A b_alpha + B b_beta,
      A = sin(rho(beta-theta))/sin(rho(beta-alpha)),
      B = sin(rho(theta-alpha))/sin(rho(beta-alpha)).

  Both coefficients are strictly positive. Angles in labels are interpreted periodically.

All leaf values and all bounds in a finite derivation are finite real numbers. No analytic functions or existence claims occur in the rules. Write

    P_d(theta) = inf{root bound of T : T is a finite derivation of (d,theta)}.    (1)

At least one such derivation exists for every root because A spans: choose a fixed finite basis among A and use one span rule at theta. The same choice gives a global finite upper bound C for all P_d, all nonzero d and all angles. Therefore P has values in [-infinity,C], never +infinity.

**Theorem.** There is a single entire vector F in W* of finite rho-type whose ordinary indicators and completely regular growth profiles are precisely P_d for every constant linear projection dF. If P_d is identically -infinity the corresponding projection is identically zero; otherwise P_d is finite continuous and rho-trigonometrically convex. Every entire vector satisfying all assigned upper bounds has projection indicators <=P_d at all d and angles. In particular P is the greatest feasible family, not just a collection of separate unattained suprema.

The exact prescribed-indicator problem has an affirmative answer iff

    P_a(theta)=h_a(theta) for all a in A and all theta.                    (2)

If individual coordinate functions are required to have normal type at order rho, additionally require for each coordinate covector e_j that max_theta P_(e_j)(theta)>0 (with max of the identically -infinity profile defined as -infinity). These tests are necessary and sufficient together. In all affirmative cases the same realization can be chosen to have completely regular growth for EVERY nonzero linear combination that is not identically zero.

## 2. Soundness of finite trees

For a nonzero entire function f of finite rho-type, its ordinary indicator at rho is finite continuous rho-trigonometrically convex. If f is identically zero set its indicator to -infinity. For any entire vector G of finite rho-type write g_d for these extended indicators. The elementary triangle inequality and constant scalar invariance imply

    g_d(theta) <= max_i g_(d_i)(theta)
    whenever d is in span(d_1,...,d_m).

For finite scalar profiles, trigonometrical convexity gives the sine chord inequality on each arc of length <pi/rho; an identically zero profile also satisfies every finite chord upper bound. In particular if G obeys the assigned leaf bounds, induction on a finite tree proves g_d(theta)<=its root bound: the span and chord operations are monotone in all their inputs, with chord coefficients positive. Taking infima proves g<=P. Each assigned a has the one-vertex leaf, so P_a<=h_a.

For clarity the usual equivalence of scalar trigonometrical convexity and the local chord inequality is established in Section 3, not assumed for the possibly infinite infimum.

## 3. Closure, regularity, and the relation kernel

The infimum itself obeys the span and chord rules, with the convention that a positive number times -infinity is -infinity. To prove this for a fixed choice of children, approximate each finite child infimum from above by a finite derivation; for a -infinity child take its bound arbitrarily negative. Join these finitely many trees by the relevant rule. In a span rule, if all child infima are -infinity one can make every bound arbitrarily negative; otherwise only the largest finite child matters in the limit. In a chord rule either -infinity child drives the result arbitrarily negative, because the other child has a finite upper bound. This proves the claimed inequalities without exchanging an infinite tree with a finite one. One-child rules in both directions give P_(lambda d)=P_d for lambda!=0. Set P_0=-infinity; then P_(d+e)<=max(P_d,P_e) also holds when one of the vectors or their sum is zero.

Fix d!=0. If P_d(theta_0)=-infinity, apply a chord with theta_0 one endpoint and a nearby angle strictly beyond any desired sufficiently close theta on that side. The other endpoint has a finite upper bound, so P_d(theta)=-infinity. Choose a fixed neighborhood radius smaller than one third of min(2pi,pi/rho); this works from every angle with value -infinity. Chaining such steps around the circle proves P_d identically -infinity. Thus either the entire profile is -infinity or it is real finite at every point.

In the latter case the chord inequality implies continuity and distributional trigonometrical convexity without a prior lower bound. On a local interval centered at theta_c with |x|=|theta-theta_c|<pi/(2rho), chosen shorter if necessary to avoid periodic overlap, put t=tan(rho x) and

    v(t)=P_d(theta_c+x)/cos(rho x).

On this interval the chord inequality is EXACTLY the usual convex interpolation inequality for v: using sin(rho(y-x))=cos(rho y)cos(rho x)(tan(rho y)-tan(rho x)), the sine coefficients become the affine coefficients after division by cos(rho x). A finite ordinary convex function on an open interval is continuous and locally Lipschitz. Smooth convex approximations on smaller intervals converge locally uniformly; for smooth v the identity for f(x)=cos(rho x)v(t) is

    f''+rho^2 f = rho^2 v''(t)/cos(rho x)^3 >= 0.

Passing to distributions proves the assertion locally and hence globally on the circle. Conversely the same change of variables, interpreted distributionally or via convolution on smaller intervals, takes f''+rho^2 f>=0 to ordinary convexity of v. Centering at the midpoint of any arc of length <min(2pi,pi/rho) proves its sine chord inequality. The equivalent local tests suffice for the proof system.

Let K consist of 0 together with all d with P_d identically -infinity. Scale invariance and the span inequality make K a linear subspace. For k in K and d not in K, the inequalities applied to d+k and to d=(d+k)-k yield P_(d+k)=P_d. Thus the finite profiles descend to ALL nonzero vectors of the finite-dimensional quotient W/K. They obey precisely the full-filtration theorem's axioms: real continuous rho-trigonometrically convex, constant scalar invariant, pointwise max-triangle inequality.

If K=W take F=0. Otherwise apply the full-filtration theorem to W/K, and identify its dual with the annihilator of K in W*. The resulting entire vector has the desired ordinary and CRG profiles for every d, with exactly K as its constant linear relation kernel. It obeys every assigned upper bound because P_a<=h_a. Together with Section 2 this proves maximality. For exact assignments, necessity of (2) follows by bounding any feasible tuple above by P and below by the prescribed equality; sufficiency follows by taking the maximizing realization. The ordinary rho-type of a nonzero projection is the maximum of its indicator, so the coordinate positivity test follows as well.

This proof uses the earlier full-filtration realization theorem as its only non-elementary sufficiency input; all closure and certificate arguments above are independent of its analytic construction. In particular the logical equivalence is not a restatement of the analytic evaluation-atom criterion.

## 4. Finite certificates and exact finite-subfamily compactness

A failure of prescribed equality at an assigned a and angle theta is equivalent to the existence of ONE finite derivation of (a,theta) with root bound strictly below h_a(theta). This is immediate from the infimum in (1), even when it is -infinity. Such a certificate mentions finitely many assigned leaves and their angles, finite span checks, and positive sine coefficients. It certifies failure of even ordinary realizability of that finite subfamily. Conversely if no such finite certificate exists then (2) holds and the full-filtration theorem gives one CRG realization of the entire family.

In particular, for a spanning possibly uncountable A, ordinary/CRG indicator feasibility without individual strictly positive normal-type requirements is equivalent to feasibility of every finite subfamily (it is enough to test finite subfamilies containing one fixed spanning basis from A). No compatibility assumptions on the realizations of finite subfamilies are needed. This is stronger than an abstract pointwise closure assertion: the maximal family is attained simultaneously.

For a nonspanning family one may add arbitrary fixed coordinate-basis UPPER constraints h_(e_j)=M with a common constant M>=1. Choose M an integer, and impose exact equality only on the originally assigned data. The augmented family spans and the same proof tree criterion applies. Existence for some M is equivalent to existence for the original finite-type problem, since any actual finite-type tuple has all coordinate indicators bounded above by a sufficiently large integer M. The statement about finite exact infeasibility certificates applies directly for a spanning A or a fixed choice of these auxiliary caps. Alternatively for unconstrained coordinates and no positive type requirements, restrict to span A; a realization there extends by zero to W*. The zero assigned family is vacuous.

There is also a finite certificate for any STRICT upper bound on the maximal type of a direction. Suppose sup_theta P_d(theta)<b for a finite b. For each theta choose a finite derivation with bound <b. Shift ALL its leaf angles and all node angles by the same small increment. Linear span incidences and angular chord coefficients stay unchanged; the leaf functions are continuous, so this gives bounds <b on some open angular neighborhood. Finitely many such neighborhoods cover the circle. Their trees use finitely many assigned constraints and give a uniform bound <b on the entire direction's indicator (by continuity and compactness, or use a finite subcover with margins bounded away from zero). Consequently if every finite subfamily containing a fixed spanning basis admits a realization with each coordinate type at least a FIXED delta_j>0, then the global maximal P satisfies max P_(e_j)>=delta_j for each j, hence the whole family admits a normal-type CRG realization. Mere positivity in each finite realization without a uniform positive lower bound does not imply this conclusion by the argument; at a limiting type exactly zero the strict finite-certificate test need not apply.

## 5. Iterative evaluation and a concrete finite obstruction

Equation (1) is equivalently the decreasing limit of closures by finite tree depth. Start at the assigned leaf values (infimum if multiple leaves give a bound for one label), +infinity for unassigned root labels. A round permits each span rule and each angular chord rule on previously available finite trees, together with all older bounds. The infimum of available finite bounds at depth k is the depth-k closure; after one spanning round all labels have finite upper bounds. Induction and monotonicity identify the limit over depths with (1). When expressing a round directly in extended real arithmetic, take the infimum over actual available finite bounds or approximate from above, avoiding undefined +infinity+(-infinity) in the initial round. From the first spanning round onward the infima are never +infinity. This is an exact countable-depth inference process, not a claim that the continuous search over labels and angles terminates or is a finite algorithm.

For an explicit certificate consider rho=1 and W=C^3 with forms a_1=e_1, a_2=e_2, a_3=e_3, a_4=e_1+e_2+e_3. Prescribe support functions of vertical segments at real part 1, with imaginary-coordinate intervals [1/2,1], [3/5,1], [-1,-1/2], [-1,-3/5] respectively. Thus h_i(theta)=cos(theta)+max_{y in I_i} y sin(theta). All indicators have positive maximum, and any three of these forms span with maximum profile H(theta)=cos(theta)+|sin(theta)|. Nevertheless they are incompatible. Write d=a_1+a_2=a_4-a_3. The span rule gives at alpha=-pi/2 the bound -1/2 from a_1,a_2. At beta=pi/2-delta for small positive delta, a_3,a_4 give the bound sin(delta)-(1/2)cos(delta). The sine chord at theta=0 yields

    [-(1/2)cos(delta) + sin(delta)-(1/2)cos(delta)]/sin(delta)
       = 1-cot(delta).

For delta tending to zero this is arbitrarily negative; the other endpoint may for example use the finite span bound at -3pi/4. The chord from -3pi/4 to 0 at -pi/2 then gives arbitrarily negative finite bounds on d at -pi/2. Choose delta small enough for a bound below -3/5. Since a_1=d-a_2, the span rule concludes a_1 has indicator <=-3/5 at -pi/2, strictly below its assigned -1/2. Thus a single finite tree, with a sufficiently small nonzero delta, refutes the assignment. This is a finite certificate rather than a limiting formal contradiction; it is an example of why the source's every-basis maximum condition alone is insufficient in rank three. The example was previously given in geometric form in the exact corner theorem.

## 6. Pure convex-carrier closure at rho=1

At order one every finite continuous trigonometrically convex function is the support function of a unique nonempty compact convex subset of the complex plane, with the usual sign convention for imaginary coordinate adjusted if desired. Set the support function of the empty set to -infinity. Prescribe compact convex carrier diagrams K_a, nonempty, for the assigned spanning forms.

The following iterative geometric closure contains no angles or entire functions. For every nonzero d define

    C_d^0 = intersection over all finite nonzero assigned lists (a_i)
            with d in span(a_i) of conv(union_i K_(a_i)).

Then inductively

    C_d^(k+1) = intersection over all finite lists (d_i) of nonzero forms
                with d in span(d_i) of conv(union_i C_(d_i)^k),
    C_d^infty = intersection_(k>=0) C_d^k.                              (3)

Use conv(empty)=empty. All sets are compact convex (possibly empty), with a common bounding compact set from one fixed spanning basis. They descend, because the list consisting of d alone occurs in every round. The span lists can always be restricted to independent lists of size at most n: dropping redundant vectors only shrinks a hull, and every such sublist is itself admissible. Scalar multiples have identical closures. All actual feasible compact carriers obey the span inclusion and therefore are contained in every iterate.

For any finite list d_1,...,d_m, nested compactness gives

    intersection_k conv(union_i C_(d_i)^k)
      = conv(union_i intersection_k C_(d_i)^k).                       (4)

One inclusion is immediate. For the other, express a point of the left side for each k as a convex combination of at most three points in the corresponding finite union (Caratheodory in the real plane). Along a subsequence take limits of coefficients and points in the common compact bound, and stabilize the indices i of the points (zero-weight points may be ignored). Each limiting point lies in its respective descending intersection. If a sequence of nested compact sets has empty intersection, some member is already empty, which also handles empty-set cases. Hence (4). Since C_d^(k+1) is contained in the hull for every admissible list, (4) gives

    C_d^infty subset conv(union_i C_(d_i)^infty)
    whenever d is in span(d_i).

The support functions of the limit sets therefore satisfy scalar invariance and the pointwise max-triangle inequality, and are finite continuous trigonometrically convex or identically -infinity. The empty-profile set is a linear relation subspace and the finite profiles descend to its quotient, exactly as in Section 3. Apply the full-filtration theorem to realize every C_d^infty simultaneously by one exponential-type CRG vector. These are thus the greatest feasible compact convex carriers; they agree with the support-function closure (1) by maximality in both directions.

The exact prescribed-carrier problem at rho=1 is therefore equivalent to

    C_a^infty = K_a for every assigned a.                              (5)

For the usual Borel transform of an entire function of exponential type, the minimal convex carrier of its germ at infinity is its conjugate indicator diagram (with the corresponding fixed conjugation/sign convention). Hence (3)-(5) also give a purely convex-geometric criterion for the source's germ-carrier formulation, including arbitrary multiple overlapping linear relations, holes in unions of carriers, and degenerate segments/points. No assumption of a rational realization, common singularity locus, or independent deficit regions is imposed. The criterion may require infinitely many convex hull/intersection rounds and continuous direction quantification; a finite terminating polyhedral algorithm is not asserted.

The same carrier closure gives an exact reduction at reciprocal-integer rho=1/m (m positive integer): h_d(m phi) is 1-trigonometrically convex and 2pi/m-periodic in phi, hence the support function of an m-fold rotationally invariant compact diagram. Convex hulls and intersections preserve this invariance. Apply (3) and pull back the resulting profiles by theta=m phi. The filtration inequalities and scalar trigonometrical convexity are preserved under this change, so the full theorem at order 1/m realizes the closure. This is a geometric closure on invariant compacts, not a general rational-order support representation.

## 7. Status and reproducibility

This is a new direct necessary-and-sufficient proof-tree criterion for arbitrary positive order, with attained maximal profiles, finite inconsistency certificates, and an angle-free hull/intersection closure at order one (and reciprocal-integer orders). The proof is rigorous conditional only on the same invocation's full-filtration realization theorem, whose independent review is pending. The scalar closure and convex compactness arguments are elementary and can be reviewed separately. The source's original problem already has repository ordinary/CRG abstract dual characterizations, so there is no duplicate original-problem count. No external-priority claim is made. A practical decision procedure for exact polyhedral data, quantitative closure depth, and finite certificates for limiting zero normal type remain separate questions.
