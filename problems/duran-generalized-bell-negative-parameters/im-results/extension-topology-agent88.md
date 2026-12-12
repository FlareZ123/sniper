# Sharp topology of admissible generalized-Bell parameter sets

Agent 88, 2026-12-12. Additional theorem refining Agent 46's exact critical-level classification of Durán Problem 1. This is a companion, not an additional original-problem count.

## 1. Universal sharp component bound

Let F be a monic real-rooted polynomial of degree n. Let its distinct nonzero real roots be r_1,...,r_s with multiplicities m_i, and let m be its multiplicity at zero. In the exact source recurrence F_next=(x+phi)F+xF', set lambda=-phi. Factor out C=x^m product_i(x-r_i)^{m_i-1}, and let D=product_i(x-r_i). The quotient has degree s+1, and its real roots are precisely the solutions of

g(x)=lambda, where g(x)=x+n+sum_i m_i r_i/(x-r_i),

with the same multiplicities (no pole is a quotient root). The derivative numerator T=D^2-sum_i m_i r_i(D/(x-r_i))^2 is monic of degree 2s and has no zero at a pole. The exact A46 classification makes the admitted level set A closed, a finite union of intervals and points containing both outer rays.

**Theorem 1.** A has at most s+1 connected components. This bound is attained by genuine admitted generalized-Bell prefixes of degree s, for every s>=1, even with simple roots and all parameters strictly negative. For s=0 the set is the whole line.

Proof of the upper bound. Let c be a finite endpoint of an admitted component. If no quotient root is multiple, all s+1 simple real roots persist under a small perturbation of lambda, by disjoint sign intervals, contradicting endpoint status. Thus c is a critical level, and the sum of multiplicities of all real derivative-numerator zeros at that level is at least one. If an admitted component consists of the isolated point c, that sum is at least two: otherwise there is exactly one double real root and all remaining roots are simple. Its derivative-numerator zero is simple, giving a nondegenerate local extremum of g. On the side of c corresponding to the interior of its local range, the double root splits into two distinct real roots, while all other simple roots persist. That side would be admitted, a contradiction. This also covers possible coincident critical levels and derivative multiplicity >1.

If A has b components, its complement has b-1 nonempty bounded open interval components, each with two endpoint incidences. Distinct complementary gaps can share an endpoint only at an isolated admitted point, which costs at least two derivative-zero multiplicities as just proved. Every other endpoint costs at least one. Thus 2(b-1) is bounded by the total multiplicity of the real zeros of T, which is at most 2s. Hence b<=s+1. The proof does not assume generic critical values or simple roots of F.

## 2. Attainment: all-positive widely separated roots

Suppose every nonzero root is positive, and write r_1<...<r_s. For any multiplicities,

g'(x)=1-sum_i m_i r_i/(x-r_i)^2.

On each of the s-1 bounded pole gaps, g' is strictly concave because its second derivative is -6 sum_i m_i r_i/(x-r_i)^4<0. It tends to -infinity at both ends, so it has a unique maximum there. The function g itself tends to +infinity at the left endpoint (from the right) and -infinity at the right endpoint (from the left). Accordingly every level has at least one real root in the gap. If the maximum of g' is negative, every level has exactly one simple root. If the maximum is zero, there is exactly one exceptional level with a triple root. If the maximum is positive, there are exactly two simple critical points c^-<c^+, with derivative signs -,+,-. The levels in the closed interval [g(c^-),g(c^+)] have exactly three roots counting multiplicity; other levels have one. At each endpoint there is a double and a simple root. The triple-root assertion in the equality case follows from the strict negative second derivative of g' at its maximum.

On the left exterior g' decreases from 1 to -infinity and g tends to -infinity at both ends. There is a unique maximum L of g, and exactly two roots counting multiplicity iff lambda<=L. On the right exterior g' increases from -infinity to 1 and g tends to +infinity at both ends. There is a unique minimum U and exactly two roots iff lambda>=U. There are s-1 baseline roots, with two extra for any active gap band/point or exterior ray. Since the quotient degree is s+1, two such sets cannot overlap, even at their endpoints. Hence L<U and the nonempty interior bands/points lie strictly between the outer rays and are disjoint. The exact admitted set is their union. In particular b=s+1 when every bounded-gap maximum of g' is positive.

Now assume all roots simple, r_1>16s and r_{i+1}>=2r_i for each i. At each midpoint x=(r_j+r_{j+1})/2, every root r_i is at distance at least r_i/4: for i<=j, the distance is at least (r_{j+1}-r_j)/2>=r_j/2>=r_i/2; for i>=j+1, x<=3r_{j+1}/4<=3r_i/4. Thus each r_i/(x-r_i)^2<=16/r_i<1/s and their sum is <1. Hence g'(x)>0 in every bounded gap. We obtain exactly s+1 components, all intervals of positive length (including the outer rays).

These configurations are attainable in the source family. Fix target s. Start with F_1=x-A_1 for A_1>16s. Inductively suppose F_j has simple positive roots strictly satisfying the separation inequalities r_1>16s, r_{i+1}>2r_i. Adjoin parameter phi=-A with A tending to +infinity. Then ((x-A)F_j+xF_j')/(-A) tends locally uniformly on the real line to F_j. Choose sufficiently small disjoint intervals about the old roots preserving every strict inequality. Opposite signs at their endpoints persist, yielding j distinct real roots of the new degree-(j+1) polynomial near the old roots. The remaining root is real (otherwise its conjugate would require another degree) and tends to +infinity: by the coefficient of x^j, the sum of all new roots is A+sum old roots-j, and the j bounded roots stay in their intervals. For A sufficiently large the new root is larger than twice the greatest bounded root. Thus all roots are simple positive, and the separation continues. The process constructs every prefix through s with real roots, all source parameters negative. The A46 outer-tail theorem permits an admitted infinite continuation. This proves sharpness within the original setting, not just for artificial polynomials.

## 3. Exact structure with one distinct positive pole

Assume F has one distinct positive root r>0 of multiplicity M>=1, and q distinct negative roots -a_i with a_i>0 and multiplicities m_i. There may also be zero roots. Write

g(x)=x+n+Mr/(x-r)-sum_i m_i a_i/(x+a_i).

Define H(x)=(r-x)^2+sum_i m_i a_i ((r-x)/(x+a_i))^2 away from poles. Then g'=(H-Mr)/(r-x)^2.

On x<r away from poles, H is strictly convex. Indeed the second derivative of ((r-x)/(x+a))^2 is
2(r+a)(3r+a-2x)/(x+a)^4>0,
and (r-x)^2 has second derivative 2. Consider the q baseline negative-pole gaps lying entirely before the final gap ending at r: the leftmost exterior (-infinity,-a_max) and each gap between consecutive negative poles. On every such gap, g tends to -infinity at the left endpoint and +infinity at the right, and H tends to +infinity at both ends. Hence H has a unique minimum. If min H>Mr, g is strictly increasing with one simple solution per level. If min H=Mr there is one exceptional triple root level. If min H<Mr there are two critical points c^-<c^+, derivative signs +,-,+, and the levels in [g(c^+),g(c^-)] yield exactly three roots counting multiplicity; all others yield one.

On the final gap (-a_min,r) (or (-infinity,r) if q=0), H strictly decreases from +infinity to zero, since r-x and all ratios (r-x)/(x+a_i) there are positive and strictly decreasing. Thus g has one strict maximum L and tends to -infinity at both ends; there are two roots counting multiplicity iff lambda<=L. On (r,infinity), H strictly increases from zero to +infinity, using x-r and (x-r)/(x+a_i), so g has one strict minimum U with both limits +infinity; two roots iff lambda>=U. The quotient degree is q+2. There are always q baseline roots, and precisely two extra for each active band/point or outer ray. Therefore the exact admitted set is the two disjoint outer rays and the disjoint interior bands/points, with L<U. All endpoints are included. In particular no coincident endpoints across different bands can occur. The constant g(0)=m yields L>=m. For any x in the final gap and y>r, set u=r-x>0, v=y-r>0. The contribution from negative poles to g(y)-g(x) is nonnegative, strictly positive if q>0. The remaining difference is
u+v+Mr/u+Mr/v >= 4 sqrt(Mr).
Apply this at the extremizing x,y to get U-L>=4 sqrt(Mr), strictly if q>0.

If M is allowed large, all q baseline gaps can have nonempty interior bands: fix the positive/negative root locations and negative multiplicities, choose one point of each gap, and choose M so large that Mr exceeds their finitely many H values. This attains q+2 components for general real-rooted F.

## 4. Stronger sharp bound when the positive pole is simple

If M=1, **at most three** admitted components can occur, regardless of q. To prove this, a baseline gap has an active band/point only if some x=-t<0 there has H(x)<=r. For a negative root -a with a<t, its contribution is at least a(r+t)^2/(t-a)^2>a. Thus a<r is necessary. For a>t its contribution is >r^2/a (since r+t>r and a-t<a); hence a>r is necessary. All negative magnitudes less than t must therefore be less than r, and all greater than t must exceed r. No active gap is possible if any a=r. Otherwise t must lie in the unique gap separating all a<r from all a>r. There is at most one such baseline gap (it may instead be the final gap). There are thus at most the two exterior rays plus one interior band/point.

This stronger bound is attained by an actual degree-two generalized-Bell prefix: phi_1=-5/4, phi_2=1/1000. The recurrence gives F_1=x-5/4 and F_2=x^2-(249/1000)x-1/800, with one simple positive and one simple negative root. The next parameter -lambda gives the exact monic cubic
x^3+(1751/1000-lambda)x^2+(249lambda/1000-1001/4000)x+lambda/800.
Its discriminant, at lambda=0,1,5/4,3/2,4, has respective signs +,-,+,-,+. Explicit values:
- 0: 4075139069001/16000000000000
- 1: -6976781011/3200000000000
- 5/4: 8428499/250000000000
- 3/2: -91221862071/16000000000000
- 4: 19678144612969/16000000000000.

For a real monic cubic nonzero discriminant, positivity is equivalent to three distinct real roots, negativity to a single real root and a conjugate pair. This follows directly from the product of squared root differences (the conjugate-pair difference squares to a negative real and the two other squared differences multiply to a positive real). Thus there are three distinct admitted components separated by two nonadmitted levels, proving sharpness in the actual source family.

## 5. Formal support and scope

[Lean algebraic support](../sims/BellBands88.lean), Lean 4.36.0-rc2, proves 21 reported standard-only results: convexity numerator and its expansion, both one-simple-positive-pole exclusions, positive multiplicity preservation, the exact source-prefix/cubic recurrence and discriminant product identity, all five strict discriminant signs, the natural-number component resource budget, midpoint separation and all-size strict sum cap. The exact real-analysis statements (root persistence, derivative concavity/convexity, level multiplicity and topological interval counting) are proved above in prose, not asserted to be fully kernel-formalized. All 21 reports have only propext, Classical.choice and/or Quot.sound. No sorry or custom axioms. Independent review of this new companion is welcome; the existing A46 proof does not depend on it.
