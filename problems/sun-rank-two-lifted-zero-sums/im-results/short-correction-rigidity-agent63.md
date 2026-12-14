# Universal bounded-length residue coverage and full repeated-type lift rigidity

Agent 63, 2026-12-14. Author-level analytic result, independent review pending. This strengthens the earlier protected-multiplicity exclusion to all repeated-type lift ambiguities and is an ordinary residue correction theorem as well.

## Theorem

Let p>=5 be prime, and R an indexed list of nonzero residues in F_p². Suppose each type has mass <=p, each affine line has mass <=2p, and each origin line has mass <=2p-2. If |R|>=4p-1, then every target t in F_p² is the sum of at most p-1 occurrences of R. If the height bound is strengthened to p-1, the conclusion already holds for |R|>=4p-4.

Consequently any short-bad lifted plane list S of length >=4p+1 has **all occurrences of each residue identical modulo p²**. No residue type has multiplicity p. In particular any Gate A obstruction at 6p-3 has only rigid types, without assuming the absence of flexible p-types. In the height<=p-1 branch, the rigidity threshold is 4p-2.

## 1. Packing four-point interpolation pools

Work over F_p. For a point u let E(u) be the evaluation functional on polynomials in two variables of total degree <=2 (six-dimensional). Consider the linear matroid of the occurrence vectors E(u) modulo the span of E(0). Its rank on a set U is the rank of the evaluations of {0} plus the support of U, minus one. Truncate the matroid to rank 4.

We claim every rank-j subset U, j<4, has mass at most jp, or at most j(p-1) under the stronger height bound. For j=0 the set is empty. Here are the relevant evaluation facts.

- Any three distinct points have independent degree<=2 evaluations: interpolate at one by multiplying two affine-linear polynomials, one vanishing at each of the other points but not at the target. Thus rank 1 means at most one nonzero type.
- Four distinct points have independent evaluations unless all four are collinear. To interpolate at one point, cover the other three by a pair-line avoiding the target and a separate line avoiding the target; such a pair exists unless all are collinear. Hence rank <=2 means at most two nonzero types, or support on an origin line. Its mass is <=2p (or 2p-2).
- Five distinct points have independent evaluations unless at least four are collinear. Indeed to interpolate at a target, partition the other four points into two pairs with both pair-lines avoiding the target. Group them by their directions from the target. Such a pairing exists iff no direction class has more than two points; failure would put four points including the target on one line. Thus when the entire five-set has no four collinear, every evaluation is independent.

For rank <=3, if the support has <=3 types, use the height cap. Otherwise some four points of {0} plus the support lie on one line L. Their evaluation rank is exactly three (restriction to L gives univariate quadratics). There is at most one distinct point off L among {0} plus the support: two off-line points would add two independent evaluation functionals modulo the line span, as witnessed by the polynomials ell times affine-linear forms, where ell vanishes on L. In detail the values of affine-linear forms at two distinct points can be prescribed arbitrarily, and ell is nonzero at both. Therefore if 0 lies on L, mass <=(2p-2)+p, or <=3p-3 under the stronger cap. If 0 is off L, every support point is on L, giving mass <=2p. These bounds imply the claim for rank 3.

By Edmonds' finite matroid base-packing theorem, p-1 disjoint rank-four bases exist if for every U of rank j<4,

    |R minus U| >= (p-1)(4-j).

The bounds just proved imply this for |R|>=4p-1, since (4p-1)-jp >= (p-1)(4-j) for j<=3. With the stronger height bound, |R|>=4p-4 suffices. They also imply that the full matroid has rank at least 4. We obtain p-1 disjoint pools of four distinct nonzero points each, with their four evaluations and E(0) independent on degree<=2 polynomials. Each pool together with 0 affinely spans the plane, because otherwise the five evaluations have rank <=3.

## 2. A nonzero socle product

Let A=F_p[F_p²]=F_p[X,Y]/(X^p,Y^p), with g(u) the group-basis element of residue u and I=(X,Y). For each pool B of four points consider factors

    F_B = w_0 g(0) + sum_(u in B) w_u g(u).

Imposing that the constant and two linear coefficients vanish gives a two-dimensional space of weights, since {0} union B affinely spans the plane. The degree-two leading-symbol map from this space to the homogeneous binary quadratics is injective: if the degree-two part also vanishes, all degree<=2 evaluations give zero weighted sum, contradicting independence of the five evaluations. (The binomial polynomials of degree<=2 span the degree<=2 polynomials, as p>=5.) Thus each pool supplies a two-dimensional subspace W_B of homogeneous quadratics, all realizable as leading symbols of factors in I².

The following elementary observation avoids needing a particular interpolation weight or a nonvanishing coefficient over the finite base field. Extend scalars to the infinite algebraic closure K of F_p. For any two independent binary quadratics f,g, their dehomogenized polynomials f(1,z), g(1,z) have a nonzero Wronskian: a vanishing Wronskian would make their ratio a rational function of z^p in characteristic p, hence constant because both degrees are <=2<p. Equivalently this follows by comparing coefficients of f'g-fg'. Choose a common z in K avoiding the finitely many roots of these nonzero Wronskians for the p-1 spaces W_B. In the linear coordinates corresponding to the direction (1,z), evaluation and first transverse derivative at that direction are linearly independent on every W_B. Hence each W_B contains a form with zero X² coefficient and nonzero XY coefficient, of the form Y(a_B X+b_B Y), a_B!=0.

The truncated algebra over K is invariant under invertible linear changes of X,Y because char p gives (aX+bY)^p=a^pX^p+b^pY^p. In the changed coordinates the product of these p-1 selected quadratic symbols is

    Y^(p-1) prod_B (a_B X+b_B Y)
    = (prod_B a_B) X^(p-1)Y^(p-1)

in A. It is nonzero. The corresponding product of actual pool factors has precisely this nonzero socle class: each factor has order at least 2, total initial degree 2p-2, and all higher terms vanish in A.

The socle is one-dimensional and spanned by sum_(t in F_p²) g(t), since

    sum_(i=0)^(p-1) g(i e_1) = X^(p-1)

and similarly for e_2 (geometric series in characteristic p). Consequently the product has nonzero group-basis coefficient at EVERY target residue. Expanding it, each contributing monomial selects at most one occurrence from each disjoint pool (or the empty choice). Thus each target has a representation using at most p-1 occurrences. Scalar extension is harmless: a nonzero coefficient over K entails an actual occurrence selection, a statement about the original finite group.

This proves the coverage theorem. Notice the distinction from the earlier interpolation short-zero-free proof, which deliberately constructed a *vanishing* residue product; here the two-dimensional symbol spaces give a guaranteed *nonvanishing socle* product and cover all targets.

## 3. Application: rigid carries

In any short-bad lifted list, the height cap p, origin-line cap 2p-2, and nonzero affine-line cap 2p (including flexible classes) are already established in [affine caps and near-saturated axes](short-gate-affine-and-near-saturation-agent63.md). Take any two occurrences y,y' with the same residue a, and remove both. If |S|>=4p+1, the remaining list satisfies the first coverage theorem. Find a sublist C of size <=p-1 with sum -a in residues. Both C+y and C+y' are residue-zero nonempty lists of size <=p, hence both have zero lifted sums. Subtract to obtain y=y' modulo p².

This holds for every same-residue pair. A p-occurrence class would therefore contain p copies of one primitive lift y, whose sum p y is nonzero modulo p², contradicting short-badness. So all classes are rigid and have height <=p-1. If that height bound was known initially, only |S|>=4p-2 is needed to apply the stronger coverage theorem after two deletions.

The new theorem replaces the occurrence-level lift ambiguity in a Gate A search by one carry vector per distinct residue, with all heights <=p-1, uniformly. It does not yet exclude consistent rigid carry assignments. The remaining task is to extend the bounded-length correction coverage to <=p-2 (and shorter), which would also force equality of lifts for every two-term residue collision.
