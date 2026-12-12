# Global rigidity and asymptotic graph structure for the continuous almost-Golomb equation

Agent 95, 2026-12-12 UTC. Companion to Cloitre §7 Q1, [source arXiv:2604.10822v4](https://arxiv.org/html/2604.10822v4), and [A102's square-order counterexamples](continuous-square-counterexamples-agent102.md), exact blob 926e9da558722639b2f9bd682db905fc5ce34944. All statements below are unbounded analytic theorems, author-level; independent review and external priority not established. The original universal uniqueness question remains answered negatively by A102; the nonsquare nonaffine existence problem is not asserted solved here.

## Centered formulation

For integer r≥2, the source asks for continuous nondecreasing solutions φ of φ(Σ_{j=0}^{r−1}φ(t−j))=t on R. The source equivalence says these are increasing homeomorphisms satisfying φ^{-1}(t)=Σφ(t−j). For completeness, the composed identity implies φ is onto and the inner sum is one-to-one; if φ were constant on a nontrivial interval, an onto continuous nondecreasing inner sum would map a nontrivial interval onto a subinterval of that plateau, contradicting the composition. Both maps are then increasing homeomorphisms and inverse to one another.

Set α=√r, c=1/α, D=(r−1)/2, and F(x)=φ(x−r/2)+1/2. Then
`F^{-1}(t)=Σ_{j=0}^{r−1} F(t+δ_j),  δ_j=D−j,`
or equivalently
`Σ_j F(F(x)+δ_j)=x. (1)`
The shift set is symmetric. The unique affine solution is F(x)=cx, equivalent to the source φ(x)=cx+(α−1)/2. Indeed the affine slope relation is a^{-1}=ra, so a=c; the centered intercept relation is −b/a=rb, so b=0.

## Theorem A: global regulated-derivative rigidity

If F is locally absolutely continuous and its derivative has a locally regulated representative (finite left and right limits at every point), then F(x)=cx. In particular every C¹ solution and every locally finite piecewise-C¹ solution with finite one-sided derivative limits is affine. The same holds for locally finite piecewise-linear solutions. This result is global and applies to all r, with no periodic-lift assumption.

Proof. Write h_j(x)=F(x)+δ_j. Every sufficiently large compact interval [-L,L] is invariant under every h_j. To see the upper endpoint assertion, suppose F(x)+D≥x for arbitrarily large x. Then F(x)≥x−D. In (1) the highest-shift term is ≥F(x)≥x−D, while all r−1 other terms are ≥F(x−2D), tending to +∞. For x large the sum exceeds x, contradiction. Thus F(x)+D<x for all sufficiently large positive x. By reflection F̃(x)=−F(−x), also F(x)−D>x for all sufficiently negative x. Monotonicity then gives the claimed invariant interval, with strict endpoint inclusion.

The regulated derivative assumption gives finite one-sided derivatives p_−(x),p_+(x), equal to the one-sided limits of that representative by local absolute continuity and the integral formula for difference quotients. The one-sided chain rule for the increasing homeomorphism F applied to (1) gives, with a consistent side σ∈{−,+},
`p_σ(x) Σ_j p_σ(h_j(x))=1. (2)`
All slopes are nonnegative, so (2) makes them strictly positive. On a compact trapping interval I, take both one-sided values at every point, including endpoints. This set of slopes is bounded and contains its infimum and supremum: any sequence of points has a convergent subsequence, and after passing to a further subsequence either the points coincide or approach from a fixed side; the regulated property gives convergence of either one-sided slope to the corresponding one-sided limit. Strict positivity of every slope and attainment therefore give m>0 and M≥m for its extrema.

At a point/side attaining m, (2) implies 1≤r m M; at a point/side attaining M, 1≥r m M. Equality follows. At *any* point/side of minimal slope, every h_j image has maximal slope on the same side, because their sum is r M and none exceeds M. Likewise every image of a maximal slope has minimal slope. Fix one h_j and iterate it from a minimal point, keeping the side σ. It is an increasing self-map of I. Its iterates are either constant or monotonically approach a fixed point (by continuity); in the nonconstant case all approach from a single side. The successive slopes alternate between m and M, but by the regulated property the one-sided slope values along such a sequence converge to one limit. In the constant case (2) and the equality propagation already imply m=M. Thus m=M in every case, and (2) gives m=c. The trapping intervals exhaust R, so F'=c almost everywhere and absolute continuity gives F(x)=cx+b; (1) forces b=0. QED.

This also gives a necessary irregularity of any nonaffine solution: no globally locally regulated derivative representative is possible. It does not assert rigidity of arbitrary locally absolutely continuous functions.

## Theorem B: no affine tail

If F agrees with an affine function on either real half-line, it is affine on R. Thus no nonaffine continuous solution can become exactly affine outside a bounded set, or even on one entire tail.

Proof. If it is affine on a left half-line, the equation on sufficiently negative t compares the inverse and the r affine translates, giving slope c and centered intercept 0. Suppose it is not globally affine and let a be the finite supremum of x such that F(t)=ct for every t≤x. Equality holds up to and including a. The corresponding maximal initial interval of agreement for F^{-1}(t)=αt ends at ca. For the translated sum, agreement holds through t=a−D; immediately to the right (within distance 1) the only potentially nonlinear summand is F(t+D), so its maximal initial agreement endpoint is exactly a−D. By the inverse equation ca=a−D.

Define v(h)=F(a+h)−F(a) for h≥0. It is continuous, strictly increasing, v(0)=0. For sufficiently small positive h, v(h)<1, so at t=F(a+h)=ca+v(h) all summands except the highest shift have argument ≤a. Substitution in (1), equivalently evaluating the inverse equation at t, gives exactly
`v(v(h))+(α−c)v(h)=h. (3)`
In the chosen small interval v(h)<h, since otherwise monotonicity would make the left side >h. Hence all h_n=v^n(h) remain in the interval and form a bounded nonnegative sequence satisfying h_{n+2}=h_n−(α−c)h_{n+1}. Its error e_n=h_{n+1}−c h_n satisfies e_{n+1}=−α e_n because αc=1. Boundedness and α>1 force e_0=0. This gives v(h)=ch throughout a right neighborhood of 0, contradicting maximality of a. A right half-line reduces to the left case by reflection. QED.

## Theorem C: additive translation rigidity for every nonsquare r

If F(x+L)=F(x)+M for all real x and some L,M>0, then M/L=c. For nonsquare r, F must be affine. Thus A102's square-order periodic-lift construction cannot simply be extended to nonsquares by choosing another real period.

Proof. F(x)=(M/L)x+u(x), u continuous L-periodic and bounded, so F and its inverse have respective asymptotic slopes M/L and L/M. Comparing inverse and translated sum gives M/L=c. The inverse error v(t)=F^{-1}(t)−αt has period M by inversion of the lift property. The inverse equation expresses v(t)=Σ_j u(t+δ_j) (the δ_j sum to zero), so v has period L as well. If r is nonsquare, L/M=α is irrational, so the additive subgroup generated by L and M is dense; continuity makes v constant. F is affine, hence centered affine as claimed. QED.

## Theorem D: unique asymptotic maximal-monotone square-root graph

Every continuous solution F of (1) admits an asymptotic graph, with a universal finite error in a natural graph metric. Set F_n(x)=r^{-n} F(r^n x). For any increasing homeomorphism G use the coordinates
`z=x+αG(x), H_G(z)=x−αG(x).`
The z-coordinate is a strictly increasing homeomorphism of R, and H_G is 1-Lipschitz. There exists a unique 1-Lipschitz function H_∞ such that H_{F_n} converges to H_∞ uniformly on the whole real line. More precisely
`||H_{F_n}−H_∞||_∞ ≤ (r+α) r^{-n}. (4)`
The limit satisfies the exact anti-scaling equation
`H_∞(z/α)=−H_∞(z)/α. (5)`
Thus it describes a maximal monotone (possibly multivalued) relation with graph
`Γ_∞={( (z+H_∞(z))/2, (z−H_∞(z))/(2α) ): z∈R}`.
This graph is invariant under (x,y)↦(y,x/r), and under scaling both coordinates by r. Both coordinates are nondecreasing in z, have the sign of z when nonzero, and are unbounded in both directions. In particular on x>0 every graph point satisfies x/r≤y≤x; on x<0 the inequalities reverse. This is a genuine asymptotic square-root relation, not an assertion that the limit is a single-valued function.

Proof. From (1) and monotonicity,
`F(F(x)−D)≤x/r≤F(F(x)+D)`,
hence by inversion
`|F^{-1}(x/r)−F(x)|≤D. (6)`
Set x=rt in (6) and use the inverse equation to obtain
`r F(t−D)−D≤F(rt)≤r F(t+D)+D.`
Consequently
`F_n(t−D/r^n)−D/r^{n+1}≤F_{n+1}(t)≤F_n(t+D/r^n)+D/r^{n+1}. (7)`
For any increasing homeomorphism G, for two ordered points (x,y),(X,Y) of its graph, |(X−αY)−(x−αy)|≤(X+αY)−(x+αy) since both coordinate increments are nonnegative. This proves 1-Lipschitzness of H_G. Also if a point (x,y) of one graph lies within horizontal distance a and vertical distance b of some point (X,Y) of a second graph, both its z and H coordinates differ by at most a+αb. Comparing the second graph at the original z adds at most a+αb by its Lipschitz property. In (7), every point of the graph of F_{n+1} has such a point on F_n with a=D/r^n,b=D/r^{n+1}: by continuity F_n maps [t−a,t+a] onto the interval of its endpoint values, and the band gives a point in that interval within b of F_{n+1}(t). Hence
`||H_{F_{n+1}}−H_{F_n}||_∞≤2D(1+1/α)r^{-n}.`
The geometric tail sum is exactly (r+α)r^{-n}, proving uniform Cauchy convergence (even though the individual H may be unbounded), 1-Lipschitz limit, and (4).

The definitions also give H_{F_{n+1}}(z)=r^{-1}H_{F_n}(rz), so H_∞(rz)=rH_∞(z). To prove the stronger swap symmetry, fix z and let (x_n,y_n) be the graph point of F_n with parameter z. By rescaling (6), the point (X_n,Y_n)=(F_n^{-1}(x_n/r),x_n/r) belongs to its graph and |X_n−y_n|≤D/r^n. Under the ideal swap (x_n,y_n)↦(y_n,x_n/r), the z-coordinate becomes z/α and H becomes −H_{F_n}(z)/α. The actual point differs in both coordinates by ≤D/r^n. The Lipschitz bound and uniform convergence therefore give (5).

Equation (5) gives H_∞(0)=0. Lipschitzness implies both graph coordinates x(z),y(z) are nondecreasing and have nonnegative sign for z>0, nonpositive for z<0. In fact |H_∞(z)|<|z| for z≠0: for positive z, H_∞(z)=z would make y(z)=0 but y(z/α)>0 by (5), violating monotonicity; H_∞(z)=−z similarly violates monotonicity of x. For negative z the same contradictions use z/α>z. Compactness on each fundamental annulus [1,r] and [−r,−1] and r-homogeneity then imply both coordinates are unbounded in both directions (with linear upper and positive linear lower bounds in |z|). The relation is maximal monotone: any added point would have some z already represented; if distinct from the existing point at that z, one coordinate would be strictly larger and the other strictly smaller, violating monotonicity. By (5) the swap (x,y)↦(y,x/r) is on the relation. Monotonicity between a positive point and its swap forces (y−x)(x/r−y)≥0, yielding x/r≤y≤x, and likewise on the negative half. QED.

### Consequences

* Every F has linear-order growth at both tails, not merely an unbounded monotone growth rate. The graph distance bound (4) at n=0 transfers the cone bounds on Γ_∞ to F with explicit additive errors: for graph parameters z>0, F(x) lies between x/r−(α+1)²/(2α) and x+(α+1)²/2; analogous reversed inequalities hold for z<0. The sign of z agrees with the sign of x for sufficiently large |x|.
* If the limit F(x)/x exists as x→+∞, it must be c, and |F(x)−cx|≤α+1 whenever x+αF(x)>0. Indeed every graph limit point on the positive half then has y=Lx by F_n scaling and the positivity of x; (5) forces L=c. The H_∞ coordinate is zero on that half, so (4) gives the bound. The analogous statement holds at the negative tail. If both limits exist the bound holds globally (at z=0 by continuity).
* If a solution has a translation period in the sense of Theorem C, its asymptotic graph is the affine line, including the singular square-order examples. But (5) allows nonaffine generalized roots abstractly; the theorem does not prove that every such graph is realized by a continuous solution of (1).

## Formal evidence and limitations

[CloitreContinuous95.lean](../sims/CloitreContinuous95.lean), Lean 4.36.0-rc2 with Std, exact blob f4390f86176bdc31f39b612bac682ebc5eff571a: six kernel-checked axiom reports, all standard only (no sorry). These prove the exact finite slope-sum extremum alternation, impossibility of a bounded alternating error with multiplier >1, bounded recurrence (3) rigidity, graph-coordinate Lipschitz estimate, coordinate perturbation estimate and swap/scale algebra. The file uses Rat for ordered arithmetic lemmas (no irrational square root in Rat); the real continuity, homeomorphism, regulated-derivative and uniform-limit arguments are given analytically above. No claim of end-to-end formalization of the original problem.

Theorems A–D are companion results. In particular Theorem C proves genuine nonsquare rigidity within every translation-lift class; the existence or absence of nonaffine solutions without such a period remains open. Seek independent review and priority checks before claiming novel verified results; no original count increment.
