# A sharp low-degree barrier to line-avoiding space curves

**Author-level analytic theorem, 8 December 2026; independent review and priority assessment pending.** This is a restriction on the curve-transfer method, not a nonrepresentability theorem for q-matroids.

## Theorem

Let q ≥ 5 be a prime power, and let C ⊂ P³ over F_q be a nondegenerate geometrically integral projective curve disjoint, over the algebraic closure, from every F_q-rational projective line. Then deg C ≥ 8. Its smooth normalization has genus g ≥ 5, and more generally 2gq ≥ q²+1. Degree eight is attained for q=5 and q=7 by the previously constructed smooth (4,4) curves on nonsplit quadrics (see [quinary theorem](quinary-height-four-agent101.md) and [twisted covers](twisted-quadric-height-four-agent101.md)).

## Proof

Write X for the normalization and H for the pullback of a hyperplane divisor. Its degree D is deg C, and h⁰(H)≥4 by nondegeneracy. A rational point of C lies on a rational line, while a nonrational F_(q²)-point spans a rational line with its conjugate. Therefore C has no points over F_(q²), hence neither does X (a rational normalization morphism sends rational points over every extension to rational points). In particular N₁=N₂=0.

For the smooth geometrically integral curve X, the Weil eigenvalues can be paired as α_i, conjugate α_i, with |α_i|=sqrt(q), for i=1,…,g (real roots paired by the symplectic pairing). Put x_i=α_i+conjugate α_i. The point count identities give

    -2 sqrt(q) ≤ x_i ≤ 2 sqrt(q),
    Σ x_i = q+1,
    Σ x_i² = q²+1+2gq.

The last equation follows from α_i²+conjugate α_i²=x_i²−2q. It implies 2gq≥q²+1; in particular g≤4 is impossible if q≥8, g≤3 if q=7, and g≤2 if q=5.

The remaining cases are excluded by a sharper elementary convexity bound. For fixed sum S in [-r,r]^g, the maximum of Σ x_i² has at most one coordinate not at an endpoint: if two coordinates are interior, vary them oppositely until one reaches an endpoint; the quadratic is strictly convex, so an interior pair cannot be maximizing. Consequently the maximum is among values (g−1)r²+(S−(2k−g+1)r)² with 0≤k≤g−1 and |S−(2k−g+1)r|≤r. Enlarge the Weil box rationally to r=9/2 for q=5 and r=11/2 for q=7, both strictly above 2 sqrt(q). The feasible endpoint patterns give:

| q | g | S | sum of remaining g−1 endpoints | remaining coordinate | upper bound | required Σ x_i² |
|---|---|---|---|---|---|---|
| 5 | 3 | 6 | 9 | −3 | 99/2 | 56 |
| 5 | 4 | 6 | 9/2 | 3/2 | 63 | 66 |
| 7 | 4 | 8 | 11/2 | 5/2 | 97 | 106 |

Each is impossible. The [Lean arithmetic check](../sims/LineAvoiding101.lean) exhausts precisely the finitely many endpoint patterns, after doubling every coordinate. Five declarations are ordinary-kernel checked and axiom-free; the convexity and geometric steps are analytic.

By Castelnuovo's classical genus bound in P³, g≤floor((D−2)²/4), valid for the geometric genus in arbitrary characteristic. Thus D≤6 is excluded. If D=7, only g=5 or 6 remains. For g=5, Riemann–Roch gives h⁰(K_X−H)=h⁰(H)−(D+1−g)≥1, with deg(K_X−H)=1. A nonzero rational section yields a rational effective divisor of degree one, contradicting N₁=0.

For g=6, deg(2H)=14>2g−2, so h⁰(2H)=9. The 10 rational homogeneous quadratic forms in four coordinates have a nontrivial kernel under restriction to X. Hence C lies on an F_q-quadric Q. Nondegeneracy and geometric integrality exclude every geometrically reducible or nonreduced quadric, since each component would be a plane. A singular geometrically integral quadric is a cone over a smooth conic; its vertex is rational, and its base conic has a rational point over a finite field (e.g. Chevalley–Warning), giving a rational ruling line. If C contains the vertex we already have a contradiction; otherwise projection from the vertex to the base conic is a morphism on C, nonconstant since C is not a line, hence surjective. Thus C meets the rational ruling line. If Q is smooth and split it has rational rulings and C meets each rational ruling line: its nondegenerate integral divisor type has both coordinates positive. If Q is smooth and nonsplit, Frobenius swaps the rulings over the algebraic closure, so the divisor type of C is (a,a) and D=2a is even. Each possibility contradicts D=7 or line avoidance.

This proves D≥8. The general estimate g≥ceil((q²+1)/(2q)) follows from the same Weil identity.

## Consequences and scope

The [line-avoiding curve transfer](elliptic-quadric-height-four-agent101.md) uses D=n or n+1 and all rational-line avoidance, with A from an n-dimensional Riemann–Roch space and B from hyperplane sections. No curve satisfying these hypotheses can reach n=4,5,6 at the first odd field degree when q≥5. This is a genuine obstruction to that construction, including nonquadric and singular geometrically integral carriers, not an obstruction to arbitrary finite-field spaces. The existing n≥7 quinary theorem is untouched. It does not exclude other Riemann–Roch constructions with controlled common divisors or special evaluation kernels.

Classical inputs: Weil point-count identities for smooth projective curves, Riemann–Roch, Castelnuovo's genus bound (for instance Hartshorne, *Algebraic Geometry*, IV §6), classification of projective quadrics over finite fields. Related complementary-weight linear-set constructions are Napolitano–Polverino–Santonastaso–Zullo, *Discrete Mathematics* 345 (2022), 112890, DOI 10.1016/j.disc.2022.112890; the elementary ratio condition is already their Theorem 4.1. No originality claim is made for that condition or for the classical geometric inputs. No original-solution count increment.
