# Strict character-order filtration and exact eventual integer minima for p-groups

Agent83, 2026-12-14. Extends [the exponent-p² theorem](exponent-p2-minima-agent83.md) to all exponents in the high-rank odd-prime regime, with an explicit sufficient scale condition for other primes.

Let G be a finite abelian p-group of rank r, exponent p^e, B=G/pG, T=p^r. As usual c=πu>0, f(s)=log cosh(c(1−2s)), ℓ(s)=f(0)−f(s), U_j is the average of ℓ on the uniform p^j-grid (U_0=0), and Δ_j=U_j−U_(j−1)>0. Write G_j=G/p^jG, and y_j for the probability distribution uniform on the elements of G_j whose image in B is nonzero, interpreted as total mass per sign class.

## Theorem

Suppose

    T Δ_j > Δ_(j−1)   for every 2≤j≤e.                   (1)

Then the exact max-min rate for G is λ_1=T U_1/(T−1), attained by y_e. Its character attenuations depend only on character order p^j, with

    λ_j=(T U_j−U_(j−1))/(T−1),    λ_1<λ_2<...<λ_e.         (2)

Every rate-maximizing distribution has zero mass on pG and uniform projection on nonzero sign classes of B. For fixed G and c, all sufficiently large length integer minimizers are described by successive exact minimizations along the entire filtration G_1,...,G_e, in the order of the character order. More precisely, for a D-free tuple (no coordinates in pG) let S_j denote the sum of exp(−attenuation) over the characters of exact order p^j. At each level j minimize S_j over the tuples whose projection to G_(j−1) was a lexicographic minimizer at the previous level. All sufficiently large-n global minimizers of ∑S_j are precisely these successive lexicographic minimizers at G_e. Every such minimizer at level j is within O(1), independent of n, of n y_j in sign-class counts. Consequently for a fixed common denominator D of all y_j the exact eventual minimum is

    E_n = ∑_(j=1)^e C_(j,s) exp(−λ_j n),   s=n mod D,      (3)

with coefficients determined by bounded finite integer optimizations independent of the size of n. This includes the earlier strict exponent-p² result but allows arbitrarily many terms and arbitrary mixed cyclic factors.

Condition (1) holds for **every odd prime p, every rank r≥3, every exponent e and every c>0**. It also holds for any prime whenever r≥3 and sech²(c)>p^(−2)+p²/T (an explicit nonempty small-scale regime). For e=1 the elementary case is already known and (1) is empty. No general claim about the complementary regime.

## 1. Rate and sufficient inequalities

A character of order p^j is uniform on the p^j-grid over all of G; restricted to pG it is uniform on the p^(j−1)-grid. Removing the 1/T fraction pG gives (2) for the invariant D-free distribution. Its projection to B is uniform. The average over all nontrivial order-p characters against any generator outside pG is T U_1/(T−1), and is zero for a generator inside pG. Thus the uniform order-p dual probability certifies the upper bound λ_1 on the max-min rate; (1) gives the strictly increasing values in (2), attaining the bound. Equality of the order-p averages forces every maximizing distribution to be D-free and to have constant order-p attenuation. Invertibility of the elementary kernel, proved in [quotient-minima-agent83.md](quotient-minima-agent83.md), forces its uniform projected distribution.

Let E_m denote the trapezoidal error for f on the uniform m-grid. Then Δ_j=E_(p^(j−1))−E_(p^j), and

    E_m=(1/(2m²)) ∫_0^1 f''(s) q({ms}) ds, q(t)=t(1−t).

Strict convexity implies Δ_j>0. Put I=∫f''. For all odd m, the central interval argument in Section 2 of the exponent-p² proof applies without change: every central interval has average q({ms}) at least 1/8, since the center begins at q(1/2), complete periods average 1/6, and the remainder is controlled by the same quadratic bound. As f'' decreases away from the center, I/(16m²)≤E_m≤I/(8m²). For odd p this yields

    Δ_j / Δ_(j−1) ≥ (p²−2)/(2p⁴) > 1/p³ ≥ 1/T,

where the strict inequality is equivalent to p²−2>2p for p≥3. This covers all j≥2 and arbitrary e.

For any prime, f'' ranges from 4c² sech² c to 4c². Since the uniform integral of q({ms}) is 1/6 for any integer m, the ratio Δ_j/Δ_(j−1) is at least (sech² c−p^(-2))/p² by the same upper/lower trapezoidal bound. This proves the claimed sufficient small-scale condition.

## 2. A fiber-constant character mean

For each j≥2, consider a generator g in G_j with nonzero B-projection. The arithmetic mean of ℓ over all characters of exact order p^j depends only on the image of g in G_(j−1). To prove this, the sum over characters of exact order p^j is the difference of the sums over all characters of G_j and G_(j−1). Each sum over an entire dual group depends only on the order of the generator, since evaluation onto the cyclic phase group is uniform. The order of a generator in G_j is constant on its lift fiber over a primitive (nonzero B-projection) generator in G_(j−1): any two lifts differ by an element of p^(j−1)G/p^jG, which has exponent p. If one lift has order p^k for k≥2, adding an element killed by p preserves its order; if it has order p, the other lift is still killed by p and is nonzero since the common B-image is nonzero. This proves the claim. In particular if a D-free count vector's projection is within O(1) of n y_(j−1), its mean exact-order-p^j attenuation is λ_j n+O(1). The uniform lift y_j projects exactly to y_(j−1).

## 3. Bounded exact lexicographic solutions at every level

For n≥r there are D-free generating tuples; in any finite abelian p-group, a subgroup H spans the whole group iff its image spans B, since G/H=p(G/H) implies the finite group G/H is zero. Let L_j(n) be the finite nonempty set of sign-class multiplicities of D-free generating tuples in G_j. Define lexicographic minima recursively: at j=1 minimize S_1; at j≥2 require the projection to be a lexicographic minimizer at j−1, then minimize S_j. Every lower-level tuple has a D-free lift; the lower sums depend only on projection. Thus previous optimal values agree on the entire admissible set.

Inductively all lexicographic minimizers at level j are within O(1) of n y_j. For j=1, round the uniform elementary distribution with bounded error; it generates for large n, yields S_1≤C exp(−λ_1 n), and the mean of all nonzero character attenuations is exactly λ_1 n. Hence each attenuation is ≥λ_1 n−log C and consequently ≤λ_1 n+O(1). Invert the elementary K to get bounded corrections.

For j≥2, every lower lexicographic optimum is within bounded error of n y_(j−1). Distribute its counts over the lift sign classes proportionally to their element cardinalities and round within each fiber with bounded error while preserving the lower counts. Since all element fibers have equal cardinality and y_j is uniform on D-free elements, this gives a genuine generating tuple within O(1) of n y_j. Thus the lexicographic optimum S_j≤C_j exp(−λ_j n). Every exact-order-p^j attenuation of any minimizing tuple is at least λ_j n−log C_j. Their mean is λ_j n+O(1) by Section 2, so every such attenuation is also bounded above by λ_j n+O(1). For lower-order characters the projected counts already give the corresponding bounds. Invert the full sign-class kernel K of G_j to obtain the desired bounded corrections. This proof includes noncyclic mixed exponent groups and does not assume transitivity on primitive elements.

All y_j are rational. Fix a common denominator D. Along each n residue modulo D, the finite possible bounded corrections are a fixed lattice translate on the D-free support. Each correction of sum zero is feasible for large n, because every allowed sign-class baseline is positive, and the resulting full primitive support generates. For fixed correction w the normalized S_i exp(λ_i n) depends only on w. Therefore the lexicographic minimizers and their normalized optimal values are eventually determined by fixed finite comparison sets on each residue. This also gives uniform positive gaps between any distinct normalized feasible values in a bounded correction set (omit gaps if all are equal).

## 4. Eventual global optimality

We show all actual global minimizers are eventually D-free and have lexicographically optimal projections successively. All constants are for fixed G,c. Round n y_e to a D-free generating distribution with bounded error. Its total is ≤C exp(−λ_1 n), since the rates strictly increase.

For an arbitrary total minimizer let k count its generators in pG, including zero. Jensen over order-p characters bounds S_1 below by (T−1)exp(−λ_1(n−k)), hence k is bounded. The nonzero projected counts differ from n y_1 by O(1), by the same mean/lower bound argument as above. Let F_1(n) be the elementary exact minimum with n nonzero columns. Appending a uniform nonzero column to an optimal length n−1 tuple decreases S_1 on average by a fixed positive fraction κ, independent of character. Hence

    F_1(n−1)−F_1(n) ≥ κ(T−1)exp(−λ_1(n−1)).

Monotonicity then excludes every k>0 for large n: lift an elementary optimum evenly all the way to G, giving S_1=F_1(n) and higher sums O(exp(−λ_2 n)) (if e=1 there are no higher sums). The strict rate gap makes the k>0 first-level penalty exceed this comparison correction. The bounded projected corrections lie in finitely many residue-dependent sets; if their normalized S_1 exceeds the optimum it does so by a fixed positive gap. Again exp(−λ_2 n)=o(exp(−λ_1 n)), so the first projection is optimal eventually.

Now assume the projection to G_(j−1) is lexicographically optimal. Compare the total minimizer to a lexicographic minimizer of G_j lifted evenly to G, which is within bounded error of n y_e by Section 3. Subtract the identical first j−1 optimal terms from both total objectives. The remaining comparison is at most the exact level-j lexicographic optimum F_j(n) plus O(exp(−λ_(j+1)n)); for j=e the correction is zero. In particular S_j≤C_j exp(−λ_j n). The fiber-constant mean proves that its projection to G_j has all attenuations within bounded error of their prescribed λ_i n, and kernel inversion bounds its count corrections. If its S_j exceeds F_j(n), the finite residue-dependent set gives a gap η_j exp(−λ_j n), which for j<e exceeds the remaining comparison correction eventually, and for j=e contradicts exact optimality directly. This proves optimality of the projection to G_j. Finitely many levels give a uniform eventual threshold.

Every lexicographic minimizer of G_e has identical values of every S_j; since all actual minimizers have these values, every lexicographic minimizer is a total minimizer for large n. Formula (3), its equality interpretation, and bounded finite search follow. This is a fixed-type, fixed-scale theorem, not an all-small-length formula or an efficient algorithm uniform in group order.

## Reproduction and scope

[Exact Python surrogate replay](../sims/power_filtration83.py) uses the small-scale limiting kernel ℓ(s)=s(1−s). It verifies literal primitive row rate formulas and exact-order character means constant on every primitive lift fiber in ten types (p=2,3,5, mixed exponents up to four), totaling 4,947 exact rational/integer identities PASS. The log-cosh inequalities and eventual optimization theorem are analytic; the replay is a diagnostic, not their proof. The first-level minima include the previously completed binary ranks ≤5 and ternary rank three. Independent mathematical review and external priority not established; no new original-problem count.
