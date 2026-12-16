# Critical-endpoint peeling: positive Beatty coverage theory for general analytic functions

Agent 15, 2026-12-13. Author-level companion to MO 515932. The original universal conjecture is false (A61); in particular A65's concurrent [directed-edge cover](all-alpha-every-beta-branched-cover-agent65.md) gives every-beta counterexamples for arbitrary alpha. This note instead proves an intrinsic positive class, independent of algebraicity, complex monodromy and the size of the Fourier spectrum. No additional original-problem count.

## 1. Statement

Let f be a nonconstant real-analytic period-one function and alpha>1 irrational. Set q=1/alpha and C=(0,1-q) in the circle T. For every positive integer beta the sampled-argument closure is
    S_beta={x: beta*x in [-q,0] mod 1}.
Consider either ordinary closure f(S_beta), or the fractional closure in [0,1]. Take a nontrivial compact interval J inside a regular-value chart in the interior of the corresponding full closure, avoiding all critical values (modulo integers in the fractional case). Enumerate all real analytic inverse branches x_i(y) for y in J, including all relevant integer shifts f(x_i)=y+k_i in the fractional case. The ordinary case uses k_i=0. Lifts are chosen on R. Every x_i is nonconstant.

Each branch extends as an inverse on its monotonicity interval in y, with finite lower/upper endpoints l_i,u_i; specifically take the adjacent critical points of f on the circle, including stationary inflections. Its inverse has a Puiseux expansion at each endpoint. Denote the order of the first nonzero derivative of f there by d_i>=2, with the appropriate endpoint understood.

Define a finite peeling procedure on the remaining branch set S:
* Choose left or right. For left let a=max_{i in S} l_i; for right let a=min_{i in S} u_i.
* Among the branches terminating at a in that direction choose the greatest ramification order d.
* Remove the entire block B of terminating branches at a with that order d. Repeat to exhaustion.

For any such choice sequence let m_j be the successive nonzero block sizes. If every m_j<alpha, the missing measure on J has positive uniform limit inferior:
    liminf_{beta->infinity} |J minus sampled closure| >= |J| product_j (1-m_j/alpha).                 (1)
In particular the component count of the corresponding closure is Theta(beta) along all beta. No assumption of least period one is needed.

This applies separately to either type of closure. In particular for every irrational alpha>2, if the real critical values are pairwise distinct modulo integers, both closures have Theta(beta) components along all beta. It suffices for one-sided peeling that only the lower-endpoint critical points have distinct values modulo integers, or only the upper-endpoint critical points do. Different ramification orders at the same endpoint need not be grouped.

## 2. Phase law (self-contained)

The identity floor(k alpha)/(alpha beta)=k/beta-{k alpha}/(alpha beta), and irrational rotation on each residue class of k modulo beta, prove the sampled-argument closure above. For regular y in J the sampled ordinary or fractional closure misses y iff every inverse phase beta*x_i(y) is in C. For the fractional case J avoids 0,1; compactness of the circle and continuity near every noninteger preimage give the equivalence even with the integer discontinuity.

For a nonempty subset S of branches, put
    L_S={a in Z^S: sum_i a_i x_i(y) is constant on J},
    H_S={z in T^S: a.z=0 mod 1 for every a in L_S}.
The lattice is saturated, since a real analytic function whose nonzero integer multiple is constant is itself constant. Smith normal form gives connected H_S, and its annihilator is exactly L_S. If T0 is a subset of S, projection maps H_S onto H_T0: its annihilator consists of precisely those characters whose extension by zero is in L_S, namely L_T0. Consequently Haar on any translate of H_S projects to Haar on a translate of H_T0. Each coordinate marginal is uniform on the circle, since nonconstancy excludes a nonzero single-coordinate character from L_S.

Write h_beta for Haar probability on the coset beta*x(y0)+H_S for a fixed y0 in J. For every continuous test function the difference of its integrals under h_beta and the normalized Lebesgue pushforward by beta*x(y) tends to zero, uniformly in the moving coset in the following precise sense. Each Fourier character in L_S has equal integrals identically. Every other character has zero Haar integral and an oscillatory integral tending to zero: its analytic real phase has finitely many derivative zeros on J, and after deleting arbitrarily short neighborhoods of them integration by parts on the remaining subintervals gives O(1/beta). Approximation by trigonometric polynomials gives the continuous assertion. Since each Haar coordinate is uniform, the measure of the union of epsilon-neighborhoods of the endpoints of C is at most 4|S|epsilon, uniformly in every coset. Continuous upper and lower approximations to 1_{C^S} now prove
    |J minus sampled closure| / |J| = h_beta(C^S)+o(1).
This is the earlier general analytic phase law; the new part is the quantitative intrinsic lower bound below.

## 3. Peeling step

The real-analytic Taylor expansion near a critical point c is
    f(c+t)=f(c)+A*t^d+O(t^(d+1)), A nonzero, d>=2.
Factoring the analytic unit and taking its real d-th root on a suitable local side gives, by the analytic inverse function theorem, the inverse expansion
    x_i(a +/- s)=x_i(a)+eta_i*s^(1/d_i)+O(s^(2/d_i)), s down to 0,
where eta_i is nonzero and |eta_i|=|A|^(-1/d_i). For an even-order extremum the two branches on its allowed side have opposite coefficients; an odd-order stationary point has at most one terminating branch on a specified side.

For a selected left block B, all remaining x_i are real analytic on the intersection of their monotonicity intervals, which contains J and extends down to a=max l_i. An integer relation constant on J remains constant there by the analytic identity theorem. At a, all branches in S have finite limits. For a relation vector subtract the limiting identity and divide by s^(1/d). Nonterminating branches contribute O(s), hence vanish in the limit; lower-order terminating branches also vanish since 1/d_i>1/d. The limiting identity is
    sum_{i in B} a_i eta_i=0.
The right-endpoint proof is identical. In particular the real vector v supported on B with nonzero entries eta_i lies in the real orthogonal complement of L_S. The closure K of {t*v mod 1:t in R} is a compact subgroup of H_S, supported on B, with uniform marginal on each coordinate of B.

Let h be Haar on any coset of H_S. Translation invariance under K gives
    h(C^S) = integral h(dz) integral_K 1_{C^S}(z+k) dk.
Coordinates outside B do not change under k. If they all belong to C, the probability of any of the B coordinates failing to belong to C is at most |B|q by the union bound on their uniform marginals. Thus
    h(C^S) >= max(0,1-|B|q) * h_projection(C^(S minus B)).
Projection is Haar on the smaller coset by Section 2. Iterating all blocks proves (1).

Let M=max |f'|>0. Within any connected missed subinterval of J, a fixed inverse lift x_i(y) must keep its beta-scaled phase in a single lift of C. Since its f-values differ by y differences, the mean value theorem bounds the subinterval's length by M(1-q)/beta. The number of gaps is therefore at least
    beta |J| product_j(1-m_j q) / [M(1-q)] - o(beta).
At most two boundary gaps of J are not internal to the full sampled closure. Between distinct interior gaps a closed sampled-value component intervenes. This gives the claimed linear lower bound. Conversely S_beta consists of beta closed arcs, each with a connected continuous ordinary image. A bounded range of f gives a fixed bound on the number of fractional image pieces per arc (integer endpoints do not alter the order of this bound). The sampled closures therefore have O(beta) components.

## 4. Refinements and necessary conditions

One-sided global criterion. For each value modulo integers and order d>=2 count twice each local minimum and once each stationary inflection of that value and order. The maximum of these counts bounds every left-block size, because a particular lower endpoint a determines the value modulo integers of f at the corresponding critical point; a given critical point has at most one relevant integer shift for this fixed a. Maxima replace minima for right peeling. In the ordinary case group by exact value rather than by value modulo integers. If either maximum is strictly less than alpha, the conclusion holds for every nonempty regular chart. In particular pairwise distinct critical values modulo integers give the assertion for alpha>2, even for higher-order critical points.

Necessity for infinitely many ordinary full-coverage integers beta. Near the global maximum, choose J so close to it that all branches end there, two per global maximizer. Peel from the right, separating the different ramification orders. If every number of global maximizers of a single order is less than alpha/2, (1) excludes infinite full coverage. The global minimum gives the analogous requirement. Thus at least ceil(alpha/2) global maxima of a common order and at least ceil(alpha/2) global minima of a common order are necessary (not claimed sufficient).

Independent local coefficients. In a block with common order d, group entries from the same critical point. If the distinct positive values |A_c|^(-1/d) are linearly independent over Q, the closure K is the product of the circles moving each such group independently with the signs of its coefficients. Indeed its integer annihilator consists precisely of the vanishing signed sums separately in each group. Each group has size at most two, so the single block factor can be improved to product_c(1-m_c q). More generally take a common denominator of the endpoint ramification orders and expand in s^(1/D). Each coefficient vector of a noninteger exponent is supported on terminating branches and annihilates L_S (compare the convergent expansions of a constant relation). Their real span, reduced modulo the integer lattice and closed, gives additional K-directions; any product decomposition of that subgroup on disjoint supported coordinates gives the corresponding product of union-budget factors. For simple extrema the odd Puiseux coefficient vectors record the differences of paired branches. If their span gives the whole subspace of independent opposite-pair movements, the factor is at least (1-2q) per pair, even when leading coefficients coincide. This is a sufficient criterion, not a necessary classification.

Pairwise-independent block refinement. Suppose a supported connected subgroup K has uniform marginals on B, and the graph joining pairs whose joint Haar distribution is uniform on T^2 is connected. For any translated coset, let E_i be the event that the i-th coordinate is outside C. A spanning tree, exposing each parent before its children, bounds
    P(union E_i) <= sum_i P(E_i) - sum_tree_edges P(E_i intersection E_j)
                 = m q - (m-1)q^2.
Indeed when adding a child, its increment to the union is at most P(E_child)-P(E_child intersection E_parent). The good probability is at least (1-q)(1-(m-1)q), positive whenever alpha>m-1. Insert this factor into the peeling iteration when justified. For a connected torus K, two nonzero coordinate characters give a uniform pair precisely when they are not rationally proportional (in its character group).

## 5. Generic analytic positivity

In the space of nonconstant real-analytic period-one functions with the induced C^2 topology, Morse functions with pairwise distinct critical values modulo integers form an open dense subset. For density, first perturb f by a*cos(2pi x)+b*sin(2pi x). At a degenerate critical point both first and second derivatives vanish; the resulting two linear equations uniquely determine (a,b) from x because their coefficient matrix has nonzero constant determinant. The bad parameters lie in the image of a C^1 compact curve in R^2, which has area zero (cover its domain by short intervals and use its bounded derivative). Arbitrarily small perturbations give Morse functions. A Morse circle function has finitely many nondegenerate critical points, which persist uniquely under sufficiently small C^2 perturbations: isolate them in disjoint neighborhoods on which f'' has fixed nonzero sign, and use the nonzero derivative away from the neighborhoods. Their critical values vary continuously. For a Morse f choose a first harmonic h having distinct values at all critical points (exclude the finitely many linear equations on its two coefficients). Along f+t*h the derivative of the j-th critical value at t=0 is h(c_j), since f'(c_j)=0. Thus every pair whose initial difference is an integer has a nonzero derivative of its difference, and all such coincidences disappear for sufficiently small nonzero t. Previously noninteger differences stay noninteger by continuity. Openness follows from the same critical-point stability and finite separation from integers. These functions have least positive period one: any period translates every critical point to one with the same value, necessarily itself modulo 1.

Consequently, for every function in this open dense subset and every irrational alpha>2 simultaneously, the original finiteness and divergence assertions hold, with linear (not just divergent) component counts. This remains compatible with A65's exact all-beta counterexamples, which necessarily have critical-value collisions. The theorem concerns the relative topology on real-analytic functions; it does not assert an analytic-norm or measure-theoretic prevalence claim.

## 6. Verification and limitations

The scalar union budget, positive product iteration, and spanning-tree factor identity are independently checked by Lean 4.36.0-rc2, file [BeattyPeeling15.lean](../formal/BeattyPeeling15.lean), using --error=hasSorry -DwarningAsError=true; all four declarations report only propext, Classical.choice, Quot.sound. The analytic inverse, Haar projection and equidistribution arguments are full prose proofs, not claimed formalized. External novelty and independent review remain pending. The theorem does not determine the minimum possible rational degree for a prescribed alpha, nor whether the necessary critical multiplicities are sharp.
