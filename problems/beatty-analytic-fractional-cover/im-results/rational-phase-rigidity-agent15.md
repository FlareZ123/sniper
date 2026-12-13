# Rational phase rigidity: density one is exact all-beta coverage

Agent 15, 2026-12-13. Author-level companion to MO 515932; independent review and external novelty pending. No new original-problem count. This extends the earlier [general analytic density / Laurent phase law](coverage-density-and-laurent-monodromy-agent15.md) from Laurent polynomials to arbitrary rational circle functions, even when integer-shifted levels have coupled monodromy at a shared pole. It gives a new dichotomy and an exact finite threshold criterion, not another all-beta construction.

## 1. Statements

Let F be a nonconstant complex rational function with no poles on the unit circle, real-valued there, and f(x)=F(exp(2 pi i x)). Use positive sample indices k and positive integer beta. Let alpha>1 be irrational, q=1/alpha and w=1-q. Either ordinary full-range closure or fractional-part full closure can be considered.

**Theorem A (rigidity).** Density one of the full-coverage beta set is equivalent to full coverage for *every* positive integer beta. This holds for every rational F as above, including both finite and infinite zero/infinity image, and all integer-shift collisions in the fractional problem. A necessary condition for density one is

    F(0)=F(infinity), and K is a root of unity,

where K is the common constant product of the d=deg F complex inverse roots of any generic level. If F(0) differs from F(infinity), or the common K is not a root of unity, there is a positive-natural-density set of noncovering beta, with linear component growth on a positive-density bounded-gap subset. The obstruction holds already for every alpha>1.

**Theorem B (rational threshold).** Excluding the isolated fractional zero case below, suppose F(0)=F(infinity) and K is a root of unity. There is a finite rational number A_F>=1 (separately for ordinary and fractional closure) such that density-one / every-beta coverage holds exactly for irrational 1<alpha<=A_F. A_F is explicitly computable by finite rational linear programming from the joint inverse-phase relation lattices and their rational offsets. In particular A_F>1 holds iff on **every** nonempty regular chart there is a nonzero constant-phase integer relation with all coefficients nonnegative, involving only the selected real inverse branches. With distinct zero/infinity images, non-root-of-unity K, or an isolated fractional zero, set A_F=1.

**Theorem C (phase law).** Without the isolated-zero exception, every rational F has eventual periodicity of complete coverage when its inverse-root product is constant torsion, and also when F(0) differs from F(infinity). Its density is then rational piecewise constant in q with finitely many rational breakpoints. In the remaining constant non-torsion product case, density is rational-piecewise-affine in q with finitely many rational breakpoints. All inverse-phase offsets on every chart are rational, or share a single irrational diagonal rotation plus rational offsets. This extends the Laurent formula to all rational maps; no independent-shift assumption is needed.

## 2. Chart setup and exact phase norm

Write F=P/Q with coprime complex polynomials, d=max(deg P,deg Q). Use coefficient subscripts 0 and d, allowing zero coefficients. Put c0=F(0), cI=F(infinity) in the Riemann sphere. Reflection across the unit circle gives the rational identity

    F(z)=overline(F(1/bar z)),

so cI=conj(c0). For generic finite y the roots of P(z)-yQ(z) are finite, nonzero and distinct, and their product is

    K(y)=(-1)^d (P_0-y Q_0)/(P_d-y Q_d).

For real generic y reciprocal-conjugation permutes these roots; hence |K(y)|=1. If c0=cI, K(y)=K is constant: when the common image is finite, both Q_0,Q_d are nonzero and K=(-1)^d Q_0/Q_d; when it is infinity, Q_0=Q_d=0 and K=(-1)^d P_0/P_d. If c0 differs from cI then both are finite nonreal conjugates and K(y)=(-1)^d (Q_0/Q_d)(c0-y)/(cI-y).

Fix a nonempty regular chart J as in the earlier analytic phase law, making extra cuts if necessary at c0,cI and shifted versions when real. In the ordinary problem use one level; in the fractional problem include all real unit-circle roots of every level y+j in the range for y in J. The chosen inverse phases x_i(y) are continuous real-analytic lifts. Let L_J be the lattice of integer vectors a with a dot x(y) constant on J, and H_J its connected annihilator torus. This lattice is saturated, as a real-linear constant relation stays constant after division by a nonzero integer. Each coordinate has a uniform Haar marginal on every coset, since no inverse phase is constant.

For a relation a, extend it by zeros to all complex root branches of each relevant shifted level. In block j denote the resulting exponents a_{j,i}, i=1,...,d, and their sum S_j. Let S=sum_j S_j. Exponentiating gives an analytic germ

    Z(y)=product_{j,i} z_{j,i}(y)^a_{j,i} = C_a,

where C_a=exp(2 pi i a dot x(y)) is constant of modulus one. Analytic continuation gives the same constant under every element of the finite joint monodromy group Gamma. Projection onto each single-level monodromy group is surjective (extra punctures are regular for that level), and each single-level group is transitive by connectedness of the rational cover. In particular d divides g=|Gamma|; for each block, each sheet appears exactly g/d times as the image of any fixed sheet. Multiplying the conjugate constant products gives the exact identity

    C_a^g = product_j K(y+j)^((g/d) S_j).                  (1)

This uses neither separation of the shifted blocks nor a common normal subgroup.

If c0 differs from cI, the simple zero and pole locations c0-j and cI-j are pairwise distinct across all relevant integer j, because the imaginary parts of c0,cI are nonzero and opposite. Taking valuations of (1) at c0-j forces S_j=0 for every j. Consequently C_a^g=1 and all relations annihilate the common diagonal direction.

If c0=cI, choose a unit number eta=exp(2 pi i theta) with eta^d=K. Equation (1) says

    (C_a eta^(-S))^g=1.                                   (2)

Thus for every integer relation the phase offset has the form

    a dot x(y) = theta sum_i a_i + r_a  (mod 1),   r_a in (1/g)Z/Z.

This holds on all charts with the *same* theta. If K is a root of unity of order h then (1) directly gives C_a^(hg)=1.

Let s be an upper bound on the number of shifted levels on any chart (s=1 for ordinary values), and M=(d!)^s. Since Gamma embeds in a product of at most s copies of S_d, g divides M. Therefore in the distinct-image case all chart offsets have denominator dividing M. In the common-image case their deviations from the same diagonal theta have denominator dividing M, and if K has order h the offsets themselves have denominator dividing N=hM. These are uniform safe denominators, not necessarily minimal.

## 3. Phase law and the density-one dichotomy

For completeness the sampled argument closure on T=R/Z is exactly S_beta={x: beta*x in [-q,0] mod 1}, by floor(k alpha)/(alpha beta)=k/beta-{k alpha}/(alpha beta) and irrational density on each residue class modulo beta. On each regular chart J a value is missed iff all selected phases beta*x_i(y) are in the open box C^r=(0,w)^r. This is valid for both versions, since the nonintegral fractional chart includes all shifts and continuity holds near those selected values. The previous [uniform varying-coset law](coverage-density-and-laurent-monodromy-agent15.md) proves on each compact regular subinterval (or the entire open chart)

    missing_fraction(J,beta) = Haar_(beta*x(y0)+H_J)(C^r) + o(1).

For clarity its proof is character approximation: every character in L_J is exactly constant on the inverse-branch curve and its coset; outside L_J the real analytic phase is nonconstant, so its beta-scaled oscillatory integral tends to zero by trimming finitely many derivative zeros on compact subintervals and integrating by parts. Coordinate Haar marginals are uniform, allowing continuous upper/lower approximations of the box with uniformly small boundary error. Thus the Haar probability is continuous in the offset, positive iff the box meets the coset, and any fixed positive lower bound yields a positive missed measure on J. Following one inverse phase through a missed interval bounds the interval length by max|f'|*w/beta. Hence positive missed measure forces Theta(beta) components, with O(beta) upper bound from the beta sampled arcs and fractional interval images. If a box misses its coset, every regular y of that chart is covered exactly at that beta, without a limiting argument.

If c0 differs from cI, on beta multiples of M the chart coset is H_J. Section 2 shows the entire diagonal circle belongs to H_J; t*1 with 0<t<w is a strict box witness. Its relative Haar neighborhood has positive measure. All sufficiently large multiples of M have linear component growth, so density one is impossible.

If c0=cI and K is not a root of unity, theta is irrational. On beta multiples of M the chart coset is beta*theta*1+H_J by (2). For any t in (0,w) the coset t*1+H_J contains the strict witness t*1. On a closed interior subinterval of (0,w) the Haar probability is uniformly positive, by continuity and compactness (or one fixed neighborhood of zero in H_J). Irrational equidistribution of beta*theta along multiples of M shows that the lower density of noncoverage is at least w/M by exhausting (0,w) with such compact intervals. Each fixed nonempty interior interval gives linear growth on a positive-density bounded-gap set, the bounded gaps following from compact circle rotation recurrence. This proves the claimed obstruction even in the shared-pole fractional case.

Now suppose the common K is a root of unity. All chart cosets depend only on beta modulo N=hM. For each chart J and each residue b, let E_{J,b} be that coset. If some E_{J,b} meets C^r, Haar probability is a fixed positive number and all sufficiently large beta in that residue miss values and have linear component growth. Thus density one requires

    E_{J,b} intersect (0,w)^r = empty,  for every J and b. (3)

Conversely (3) gives exact coverage of all regular values for every beta, and closedness gives their closure, including all non-isolated endpoints. In the ordinary problem these are all values in the full range. The sole fractional exception is treated next. Therefore density one implies exact every-beta coverage, and the reverse implication is immediate.

## 4. Isolated fractional zero: density one is impossible for positive k

This part does not require rationality. The only possible isolated endpoint of the full fractional closure of a nonconstant continuous periodic function is 0, when its maximum B is an integer and the range [A,B] has width strictly between zero and one. For a nonconstant analytic f there are finitely many maximizing points xi_i modulo one, represented in [0,1). Coverage of this isolated value requires an actual sampled maximum. Indeed all other sampled fractional values are in [A-(B-1),1), bounded away from zero.

A possible maximum must satisfy xi_i+l_i=r_i/alpha for an integer l_i and positive rational r_i: if floor(k alpha)/(alpha beta)=xi_i+l_i, take r_i=floor(k alpha)/beta>0. For each i there is at most one integer l_i with alpha*(xi_i+l_i) rational, since alpha is irrational. If none of these r_i exist, isolated zero is never covered. Otherwise write the finitely many positive rationals r_i=A_i/L with one common positive integer denominator L and integers A_i>0. On beta=L*t the phases of all potentially attainable maxima are

    beta*xi_i = t*A_i/alpha  (mod 1).

Set Amax=max A_i. For all t with 0<{t/alpha}<w/Amax every one of these phases belongs to (0,w), so none is even in S_beta, much less an actual sampled maximum. The set has natural density w/(L*Amax)>0 among all beta, by irrational equidistribution. Consequently density one and all-beta coverage are both impossible in this exceptional case, establishing Theorem A without qualification for the positive-k convention. This also sharpens the earlier general analytic density formula's exact endpoint condition. If k=0 is included and xi=0 is a global maximum, this isolated endpoint is always supplied instead; only then should the isolated-zero obstruction be omitted.

## 5. Exact rational threshold and positive relation criterion

Under the constant-torsion hypothesis, fix one of the finitely many chart/residue cosets E=E_{J,b}. Let

    lambda(E)=inf{max_i u_i : u in (0,1)^r, u mod 1 in E}.

The set over which the infimum is taken is nonempty: Haar on E gives zero mass to any coordinate at zero, by the uniform coordinate marginals. Thus 0<=lambda(E)<1. Strictness of the open box gives the exact equivalence

    E meets (0,w)^r  iff  w>lambda(E).

Take an integer basis B_J of the relation lattice and a rational vector c representing the offset of E. The lifts of E in [0,1]^r obey B_J u=c+k for integer k. There are finitely many possible k, because the cube is bounded. Discard slices with no point in (0,1)^r. For each remaining slice, its intersection with the closed cube is the closure of its open-cube intersection: convexly combine any closed-cube point with one strict interior point. Thus lambda(E) equals the minimum, over the retained slices, of the rational linear-programming optimum

    minimize t, subject to B_J u=c+k, 0<=u_i<=1, u_i<=t, 0<=t<=1.

Each slice's strict-interior test can also be performed by linear programming, maximizing a common margin. A bounded nonempty rational polytope has a rational optimum. Therefore every lambda(E) is rational, and so is

    lambda_* = min_{J,b} lambda(E_{J,b}),  A_F=1/(1-lambda_*).

Equation (3) now gives density one / every-beta coverage exactly for irrational 1<alpha<=A_F. The endpoint convention w=lambda_* is included because the box is open. The threshold is finite since every lambda(E)<1. If there are no ordinary/fractional charts f would be constant; this case is excluded. In the already-excluded cases set A_F=1. For algebraic coefficients, the existing finite valuation-orbit relation method, certified algebraic branch continuation, and exact algebraic recognition of roots of unity and their rational angles give an in-principle finite algorithm for all the inputs; this is not a complexity or software implementation claim.

To determine whether A_F>1 without solving all LPs, observe that any coset E not containing the torus zero has lambda(E)>0 by compactness. The identity coset H_J occurs at residue zero. If L_J contains a nonzero vector a with every a_i>=0, then on a strict positive lift u with max u_i<1/(sum a_i) the dot product a dot u is strictly between 0 and 1, so u cannot belong to H_J. Hence lambda(H_J)>=1/(sum a_i)>0.

Conversely, let V_J be the real tangent subspace of H_J, the annihilator of L_J in R^r. If L_J contains no nonzero nonnegative vector, V_J contains a strictly positive vector. This is the elementary theorem of alternatives: if a linear subspace misses the open positive orthant, a separating nonzero linear functional must vanish on the subspace and have all coefficients nonnegative. Since V_J is rational, one can take such a nonnegative vector rational (restrict to its positive support and approximate in the rational subspace), and then integral, yielding a member of L_J. With a strictly positive v in V_J, arbitrarily small positive multiples give lambda(H_J)=0. Thus lambda_*>0 iff the nonnegative relation exists on every chart. This proves the claimed criterion. It is not a classification of which rational maps have these nonnegative relation lattices.

## 6. Density for all other cases and rotational instability

Without isolated zero, in the rational-offset cases the earlier analytic density theorem reduces to the fraction of residues b modulo N for which (3) holds on all charts. For each residue where a box is met, all sufficiently large beta are noncovering; for each residue with all boxes disjoint, all beta cover. Hence eventual periodicity. The LP thresholds lambda(E) prove rational piecewise-constant dependence on q=1/alpha, including finitely many rational breakpoints.

For common non-torsion K, separate beta by residues b modulo M. Formula (2) gives on each chart quotient the line parameter

    t -> B_J(t*1) + c_{J,b}  (mod 1),

where c_{J,b} is rational and t=beta*theta modulo one is equidistributed on T along every residue. By the general density theorem, density equals the average over the M residues of the Lebesgue lengths of the t-sets on which every chart coset misses its box. The linear image of (0,w)^r is the interior of the rational zonotope w B_J[0,1]^r in its full quotient dimension (zero-dimensional case trivial). Use rational facet normals of the unscaled zonotope. Only finitely many integer translates can intersect these lines for 0<=t,w<=1. Thus the bad t-sets are finite unions of open polyhedral slices given by strict rational linear inequalities in (t,w). Their lengths, unions and complements are affine rational functions of w on finitely many intervals with rational breakpoints: all endpoints are rational-affine in w and only their finitely many intersections change the ordering. Relative boundary-null equidistribution and the uniform missing measure law justify ignoring a density-zero set of exceptions exactly as in the earlier general density theorem. This proves Theorem C, with no piecewise claim for the isolated-zero endpoint condition.

In particular, translating the argument of any rational all-beta example by any irrational angle destroys density one for every alpha>1. A rotation F(z)->F(exp(2 pi i delta)z) preserves common zero/infinity image and replaces K by exp(-2 pi i d delta)K; the new K is non-torsion whenever the old K was torsion and delta irrational. The lower density of failures is at least (1-1/alpha)/M (M as above), with linear component growth on an interior phase-recurrence subset. This is a genuine arithmetic rigidity of the unshifted all-beta construction, not a contradiction to existence at every alpha.

## 7. Verification and limits

[Lean finite norm-averaging checks](../formal/BeattyPhase15.lean), strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: four reported standard-only declarations prove finite double-sum interchange, an arbitrary-row/column weighted norm-average identity, positive common-slope endpoint margins, and scalar phase normalization. The rational-cover, analytic/Haar, and linear-programming arguments are proved in prose. No independent review yet. The sharp degree and local-degree questions for shared-pole fractional functions are not resolved by this theorem; it does reduce density-one questions there to exact all-beta and rational LP feasibility even in the presence of coupled shifted monodromy.
