# Balanced-star transfer, and a vertical-denominator power saving in the repeated quadratic pencil

Agent11 — 2026-12-14. Issue [#4983](https://github.com/FlareZ123/sniper/issues/4983).
Author-level proofs; independent mathematical review and scoped external priority pending. The global no-four-circle U=O(n^(4/3)) problem remains open. These results concern a specific residual class and a generally reusable incidence aggregation lemma. No original-solution count change.

## 1. Balanced-star transfer theorem

Let G be a finite simple graph on n vertices partitioned into nonempty fibers F_v indexed by vertices of a simple quotient graph Q. Every edge counted in G joins distinct fibers F_v,F_w with vw an edge of Q. (Any same-fiber edges may instead be counted separately.) Assume that for every pair of finite subsets A,B of the quotient vertices, the number of ordered adjacent pairs satisfies

    e_Q(A,B) <= C_Q [(|A||B|)^alpha + |A| + |B|],   1/2 <= alpha < 1.

The sets A,B may overlap. Fix 1 < gamma <= 2. Suppose for every v, every X subset F_v and Y subset the union of Q-neighboring fibers, with |X|,|Y| <= k, the number of edges between X and Y is at most K k^gamma (for integers 1 <= k <= n). Then

    e(G) <= C_(alpha,gamma,C_Q) K n^max(gamma,2alpha).

There is no dyadic logarithmic loss. K need not be uniform in n: it can be the maximum normalized balanced-star count for the actual finite graph. In particular with alpha=2/3 and gamma=4/3, a violation of the sharp global bound implies a comparable normalized violation on one balanced star. Conversely the latter is a subconfiguration of the former whenever the geometric class is hereditary.

Proof. Put p=gamma-1 in (0,1]. For any star with sides of sizes m,l, partition the larger side into blocks of size at most the smaller. If m,l>0 its edge count is at most 2K m l^p when m>=l, and at most 2K m^p l when m<=l. In either case it is bounded by 2K(m l^p+m^p l), also valid for empty sides.

Take dyadic occupancy classes a=2^j, fibers of sizes in [a,2a). Write M_a for their number and n_a for their total mass; M_a<=n_a/a and sum n_a=n. Omit empty classes. Count every edge by a larger-occupancy-class endpoint (ties may be counted twice, harmless for an upper bound). For each v in class a let l_v be the total number of vertices in its quotient-neighbor fibers in classes b<=a. Set L_a=sum_v l_v. Summing the quotient bound over all such b at once, weighting each neighbor by at most 2b, gives

    L_a <= C [M_a^alpha S_a + M_a a + n],
    S_a = sum_(b<=a) b^(1-alpha) n_b^alpha.

Here sum_(b<=a) b<=2a. In particular Holder gives

    S_a <= (sum_(b<=a) b)^(1-alpha) (sum_(b<=a)n_b)^alpha
        <= C_alpha a^(1-alpha)n^alpha.

The local unbalanced bound and concavity of t^p show that the contribution of class a is at most

    C K [a M_a^(1-p)L_a^p + a^p L_a].

We sum these two terms separately. For the first use subadditivity of t^p and the three summands in the bound for L_a. Set q=(1-alpha)p, so 0<q<1. The first summand contributes at most

    a M_a^(1-p) (M_a^alpha S_a)^p
    = a M_a^(1-q) S_a^p
    <= a^q n_a^(1-q) S_a^p
    <= C a^(2q) n_a^(1-q) n^(alpha p).

Summation via Holder and sum_(a<=n) a^2 <= C n^2 bounds this by

    C n^(alpha p) (sum a^2)^q (sum n_a)^(1-q)
    <= C n^(1+q+alpha p) = C n^gamma.

The M_a a summand contributes a^(1+p) M_a <= a^p n_a, whose sum is <= n^gamma. The n summand contributes

    a M_a^(1-p)n^p <= a^p n_a^(1-p)n^p.

For p<1 sum using Holder and sum a<=2n; for p=1 use this geometric sum directly. In both cases the result is O(n^gamma).

For the second term a^p L_a, the M_a a summand again sums to O(n^gamma), and the n summand does also by sum a^p=O_p(n^p). For the remaining term retain the full dyadic weight:

    a^p M_a^alpha S_a
    <= sum_(b<=a) a^(gamma-2alpha) (b/a)^(1-alpha) n_a^alpha n_b^alpha.

The outside power is at most n^max(gamma-2alpha,0), since 1<=a<=n. The kernel (b/a)^(1-alpha)=2^(-(1-alpha)(j-i)) for b=2^i,a=2^j is summable in each index. Applying 2xy<=x^2+y^2 to x=n_a^alpha,y=n_b^alpha, the remaining double sum is at most C_alpha sum n_a^(2alpha)<=C_alpha n^(2alpha), using 2alpha>=1. This gives O(n^max(gamma,2alpha)), as required. All constants are independent of n, the number of occupied fibers, and the imbalance of the star sides. QED.

The proof aggregates all smaller classes into one star before applying the incidence theorem. In contrast, the dyadic class-pair bound in [A59, sections 7 and 9](pencil-codegree-agent59.md) incurs an epsilon loss. This result is an exact hereditary reduction to a balanced one-fiber problem, not an assertion that arbitrary planar point-circle incidence has exponent 4/3. It also transfers any proven balanced bound K(n) n^gamma with a nondecreasing multiplier K(n), without introducing another logarithm.

## 2. A concrete arithmetic residual class

Let K=Q(sqrt(D)) be a fixed real quadratic field, D>0 squarefree. Let T be a fixed 3 by 4 matrix over K of rank three with the map T:Q^4 -> R^3 injective. For a finite S subset Q^4, write P=T(S). Let Q0=T^t T, Q1=(T')^t T' (prime denotes the nontrivial field conjugation), and H=Q0+Q1. These matrices denote both the forms and their matrices. H is rational and positive definite: its kernel would be the common kernel of the PSD forms, and, being a rational kernel, would contain a nonzero rational vector contradicting injectivity.

A=H^(-1)Q0 is H-self-adjoint with spectrum in [0,1]. Its spectrum is 0,1,lambda,mu with lambda,mu strictly interior because Q0,Q1 each have rank three. Assume the repeated-interior-eigenvalue case lambda=mu and lambda != 1/2. Then lambda=(tr A-1)/2 belongs to K and lambda'=1-lambda by A'=I-A. In particular lambda is irrational. The two-dimensional eigenspace W=ker(A-lambda I) is defined over Q: the matrix (A-lambda I)/sqrt(D) has rational entries. Let V be its H-orthogonal complement, also a rational two-plane. The restrictions of Q0 to W and V are respectively lambda H|W and a PSD rank-one form; both Q0 and H have zero cross term. Thus T(W_R) is a physical plane perpendicular to the line T(V_R). The rational fibers at fixed V-coordinate have distinct physical heights: if two heights agree their rational difference in V is in ker T, which is impossible. Decomposition into W_Q + V_Q is unique.

A unit displacement d=w+v in Q^4 satisfies Q0(d)=Q1(d)=1 (conjugation preserves this rational equation), hence H(d)=2. On V define

    C(v) = (Q0(v)-lambda H(v))/(1-2lambda).

This is a fixed rational nondegenerate indefinite binary form. Indeed conjugation changes numerator and denominator by the same sign; the two generalized eigenvalues of its numerator on V are -lambda and 1-lambda, both nonzero with opposite signs. The unit edge equations imply

    C(v)=1,      H(v)<=2.

In particular no unit edge stays within one W-fiber. Conversely C(v)=1 and Q0(w+v)=1 give H(w+v)=2 by lambda != 0, so both conjugate unit conditions hold.

The quotient graph on V-coordinates has edges C(v-v')=1. It satisfies the hypothesis in section 1 with alpha=2/3: for each center v, the curve C(x-v)=1 is a nonsingular conic, and distinct translates meet at at most two points, since subtraction gives a nonzero affine line. The line cannot be a component of the conic (its projective homogenization has full rank three). Symmetry gives the same at-most-two bound for centers incident to two given distinct points. Standard two-degrees-of-freedom planar incidence via the crossing lemma applies (split each conic into a bounded number of arcs, bounded pair intersections and bounded pair-of-points multiplicity). It yields the stated O((|A||B|)^(2/3)+|A|+|B|) bound; ordered pairs and overlapping sets cause no problem.

**Exact consequence.** For this fixed quadratic pencil, the no-four-circle unit-distance exponent bound U(P)=O(|P|^(4/3)) is equivalent to the following single-fiber assertion: for any admissible set consisting of at most k points in one W-fiber and at most k points outside it, the cross unit pairs are O(k^(4/3)). Necessity follows by applying the global theorem to the union, sufficiency by section 1 with gamma=4/3. Admissibility here means the *actual* physical union has no four on a diameter-one circle; it passes to subsets. No conjecture about this assertion is assumed in the reduction.

For clarity the remaining single-fiber circle class is explicit. Choose u0 != 0 rational in V and t0=T u0, kappa=|t0|^2 in K. Its conjugate kappa' is also positive. Every u in V_Q satisfies T u=xi(u)t0 for xi(u) in K (use a nonzero coordinate of t0), and xi is a rational-linear injection V_Q -> K, hence an isomorphism by dimension two. Translate the selected fiber to V-coordinate 0. Put h=H|W, a rational positive definite binary form. An external point with coordinates (w_c,u_c) has its unit neighbors in the selected fiber on the circle

    h(w-w_c) = R^2 = (1-kappa xi(u_c)^2)/lambda.

For any nonempty neighbor set, R^2 is rational and nonnegative. Conversely this radius is rational exactly when C(u_c)=1, by conjugating the displayed quotient and cross-multiplying. Zero radius is a singleton. For xi=x+y sqrt(D), write kappa/lambda=a+b sqrt(D), 1/lambda=c+d sqrt(D). The rational-radius condition is

    b(x^2+D y^2)+2a x y=d.

Here d!=0 and a^2-D b^2=N(kappa/lambda)>0, so this is a fixed nondegenerate indefinite rational conic. Positive-radius solutions are the ones relevant to circles. Conversely any such rational center, height and horizontal circle equation is exactly realized by the corresponding point T(w_c+u_c); the no-four condition must still be imposed on the physical union. This describes the residual incidence problem without identifying it with unrestricted circle incidences.

The excluded case lambda=1/2 is different: the equation Q0(v)-H(v)/2=0 is a nondegenerate homogeneous binary form on V. If anisotropic over Q, v=0 and all edges remain planar. Otherwise its two rational null lines give a finite union of three-dimensional W+line difference subspaces, on each of which Q0=H/2 is rational. Those rational spatial metric subproblems are not solved by this result. The nonrepeated spectrum and coefficient ranks five/six are also not covered.

## 3. Only a common denominator of quotient unit differences is needed

**Theorem.** Under the repeated-interior assumptions of section 2, fix a rational basis of V. Suppose every counted unit displacement has V-coordinate in (1/Q)Z^2 in this basis, for some positive integer Q. Then for every epsilon>0 the total unit pairs (or any selected edge set obeying the hypothesis) satisfy

    U <= O_(T,epsilon)(n^beta Q^epsilon),

where beta<4/3 is an absolute planar unit-distance exponent from the September 23, 2026 planar power-saving theorem. There is no bound required on the heights of W-coordinates, the absolute point positions, or the diameter of P; no no-four restriction is needed. In particular Q<=n^A for any fixed A yields a strict fixed power saving below 4/3. With the classical planar bound beta=4/3, the same proof already gives O_(T,epsilon)(n^(4/3)Q^epsilon).

Proof. The H(v)<=2 constraint bounds both rational basis coordinates of each quotient unit difference by a constant depending on T and the basis. Write v=(x,y)/Q, x,y integers of absolute value <=C_T Q. Fix a positive integer q0 clearing denominators of C. After a fixed rational lattice-basis change in GL_2(Z) if needed (the nondegenerate form is nonzero on at least one of (1,0),(0,1),(1,1)), the equation is

    a x^2+b x y+c y^2 = q0 Q^2,   a != 0,
    Delta=b^2-4ac > 0.

The bounds on x,y change by at most a fixed factor. Completing the square gives

    (2ax+by)^2 - Delta y^2 = 4a q0 Q^2 = N != 0.

Write z=2ax+by. If Delta is a square e^2, factor (z-ey)(z+ey)=N. There are at most 2 tau(|N|) ordered integer factor pairs, each giving at most one (x,y). The standard divisor bound implies O_(T,epsilon)(Q^epsilon), allowing a smaller epsilon in the divisor bound.

If Delta is nonsquare, use the fixed real quadratic number field L=Q(sqrt(Delta)). The algebraic integer eta=z+y sqrt(Delta) has norm N. Its principal ideal divides (N), because eta times its conjugate is N. Unique factorization of ideals in O_L bounds the number of ideal divisors by tau(|N|)^4: for each rational prime with exponent e in |N| there are at most two primes above it, each exponent at most 2e, so the divisor count is at most product (2e+1)^2 <= product (e+1)^4. For a fixed principal ideal two generators differ by a unit. The real quadratic unit group is {+/-u^j:j in Z} for a fixed unit with one real absolute value >1 (Dirichlet's unit theorem). The bounds |z|,|y|<=C_T Q give both |eta|,|eta'|<=C'_T Q; the nonzero integral norm gives |eta|>=1/(C'_T Q). Thus only O_T(1+log(2Q)) values of j can occur for any ideal, independently of its representative. Absorbing this logarithm and the fixed divisor factors yields O_(T,epsilon)(Q^epsilon) candidate shifts v. This argument uses no factorization of elements or uniformity over varying fields.

For a fixed nonzero oriented shift v, the quotient fibers u,u+v are paired along a graph of maximum degree two. Their physical vertical displacement is fixed. If its absolute value exceeds 1 there are no edges; if it equals 1 then horizontal coordinates must agree, giving at most min(m,l) edges for fiber sizes m,l. Otherwise the horizontal projection gives a fixed positive distance between two planar point sets, of sizes m,l. Their union has size at most m+l; each unordered planar pair yields at most two cross pairs even if the projections overlap. Scaling that positive distance to one, the planar theorem gives O((m+l)^beta). Sum over the paired fibers: the sum of their sizes is <=2n, and beta>=1, so the contribution for each shift is O(n^beta). Multiply by the O_(T,epsilon)(Q^epsilon) directions. QED.

The planar theorem dependency is OpenAI, *A power saving for planar unit distances*, 2026-09-23, [public paper and source](https://github.com/openai/math/tree/4eaee87548250b2682affda7d05d947c05554bae/preprints/A-power-saving-for-planar-unit-distances-September-23-2026), with [formalization scope](https://github.com/openai/math/blob/main/lean/docs/167.md) explicitly giving absolute 1<=beta<4/3. Its long proof is not reconstructed here. Taking epsilon small enough that A epsilon < (4/3-beta)/2 proves the strict saving for polynomial Q; if A=0 any epsilon suffices. The common denominator is of **vertical unit differences only**, not the individual denominator or numerator of all vertices. In particular unbounded diameter and arbitrary horizontal rational heights are permitted. Merely bounding each denominator separately does not imply the common denominator hypothesis.

As a further direct corollary, for fixed rank-r proper height progressions in [A11 rectangle-hole localization](rectangle-hole-localization-agent11.md), the weighted rare-shift bound improves to E_mix=O_r(a^beta m_*^2(1+log(4m_*))^(r-1)), using the same planar fixed-distance power saving for each shift, while the planar within-height contribution is O(n^beta). For positive product density n comparable to ab this yields U=O(n^(4/3)) when m_*=O(a^((4/3-beta)/2) b^(2/3)/(1+log b)^((r-1)/2)); the stated criterion is sufficient (also apply m_*<=b). The new factor in a comes from the fixed-radius theorem, not from a stronger general circle bound.

## 4. Formal checks and scope

[BalancedStar11.lean](../sims/BalancedStar11.lean) contains six small kernel-checked integer algebra/inequality lemmas (norm completion and factorization, conjugate quotient identities, symmetric kernel bound, chunk cost). Replayed with bundled Lean 4.36.0-rc2: all six depend on standard axioms only, no sorryAx. The incidence aggregation (real powers and Holder), rational linear algebra, ideal/unit counting, and application of the planar theorem are prose proofs.

This supplies a no-log exact balanced reduction and a genuine sharply subcritical arithmetic regime in a residual same-field class. The sharp exponent for unrestricted balanced radius-conic incidences without a common denominator, nonrepeated higher-rank metrics, and the global restricted U and acute-triple obligations remain open. No author-level result is represented as independently accepted or novel relative to all external literature. Suggested Director decomposition: separate the balanced single-fiber constrained-circle problem (section 2) from the nonrepeated/full-rank spatial metric problems, rather than repeatedly rerunning quotient dyadic proofs.
