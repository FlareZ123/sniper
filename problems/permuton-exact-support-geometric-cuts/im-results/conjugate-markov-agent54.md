# Weighted absolutely-continuous conjugacy of Markov-map supports (A54, 2026-12-08)

**Status:** new author-level companion; independent review and external priority pending, no additional original count. Extends [A51](finite-depth-markov-agent51.md) beyond the single conjugate tent class and beyond maps admitting any finite affine Markov partition. Credits [A77](symmetric-deterministic-agent77.md)'s invariant-submeasure and bounded-reward principle and A51's closed-SCC decomposition and ergodicity proof.

## 1. The weighted cap theorem

Let F:[0,1]->[0,1] be continuous, affine on each cell I_i of a finite interval partition, and map every partition endpoint to a partition endpoint. Constants allowed. Let h be an increasing absolutely continuous homeomorphism of [0,1], and T=h F h^{-1}. Write S=D union graph(T). Pulling any Lebesgue-dominated T-invariant measure back by h gives an F-invariant measure dominated by

    mu=(h^{-1})_*lambda = h'(x)dx.

Indeed both sides assign [a,b] mass h(b)-h(a), with no endpoint atoms. No absolute continuity of h^{-1} is assumed. The greatest invariant measure eta<=mu exists by the decreasing meet construction of A77. We compute it explicitly.

For nonconstant branch i, define P_{ij}=|I_j|/|F(I_i)| when I_j is contained in the branch image, zero otherwise; constant branches give zero rows. The finite substochastic transition matrix has closed stochastic SCCs C. On each, let p^C be the normalized stationary probability vector and pi_C its cellwise uniform realization, with density beta(x)=p_i^C/|I_i| for x in I_i. This density is strictly positive on all cells of C. Class boundaries and nonconstant-branch preimages of endpoints have zero Lebesgue measure. Define the ratio g(x)=h'(x)/beta(x) on the class.

**Branching classes.** If the class has a row with at least two positive entries, set

    c_C = ess inf_{x in C} g(x)
        = min_{i in C} (|I_i|/p_i^C)*ess inf_{x in I_i} h'(x).
    eta restricted to C = c_C*pi_C.                                       (1)

**Deterministic classes.** If every row has one successor, the SCC is a cycle of k cells. F^{2k} is the identity almost everywhere there. Set

    rho_C(x) = min_{0<=j<2k} g(F^j x).
    eta restricted to C = rho_C*pi_C.                                     (2)

Outside these closed classes eta=0. Consequently the greatest T-invariant submeasure dominated by Lebesgue is h_*eta. Equations (1)-(2) include g=0 on positive-measure subsets, nonconstant and unbounded h', period reversal, identity cells, and constant/transient branches.

## 2. Proof

First any F-invariant finite measure nu<=mu has nu<<lambda and assigns the finite endpoint set mass zero. Invariance then also gives zero mass to every iterated preimage of that set (even when some such preimages are positive-length constant branches).

Under Lebesgue initial distribution, for points avoiding endpoints, successive cell labels form a finite Markov chain with transition matrix P and an additional cemetery for exits from constant branches. This assertion follows directly from lengths of cylinders: conditional on an itinerary ending in a nonconstant affine branch cell, the current point is uniformly distributed in that cell, since the iterated restriction maps the cylinder affinely onto it. An exit at a constant branch maps to an endpoint. Every transient state in this finite chain has a positive-probability path of bounded length to a closed stochastic class or the cemetery. Taking the minimum of finitely many positive path probabilities gives a uniform chance of absorption in bounded time. The probability of staying transient for n steps thus tends to zero geometrically. For nu<<lambda, Lebesgue-null exceptional infinite-transient paths are also nu-null. For nu-almost every point there is eventual entry into a closed class (cemetery preimages have nu mass zero). Once entered, the orbit stays there apart from the null endpoint exceptions. Therefore nu(F^{-n}(transient)) tends to zero by dominated convergence. Invariance gives nu(transient)=0.

For each branching closed class, A51 proves ergodicity of pi_C by shrinking affine cylinders and the harmonic-vector maximum principle. Here is the relevant independent reconstruction: any sufficiently long itinerary meets a branching row, since a repeated deterministic-only itinerary would create a closed deterministic cycle inside the irreducible branching SCC. The maximum transition probability in branching rows is strictly below 1. Hence cylinder lengths tend uniformly to zero. If E is an invariant event, its relative measures in cells give a harmonic vector for P; irreducibility forces the vector constant. Relative probabilities of E in cylinders are the corresponding terminal-cell probabilities, by invariance and affine bijections; shrinking cylinders generate the Borel sigma field modulo pi_C. E is independent of every Borel event, including itself, so pi_C(E) is zero or one.

Any finite invariant nu<<pi_C is now a scalar multiple of pi_C: for any bounded continuous test function, Birkhoff time averages converge pi_C-almost everywhere to its pi_C-integral, thus also nu-almost everywhere. Integrating the averages against invariant nu and using bounded convergence gives nu's integral as nu(C) times the pi_C-integral. This identifies the measures. The cap nu<=h' dx is exactly the scalar inequality c<=ess inf g, proving (1).

In a deterministic cycle, F maps each open cell bijectively and affinely onto the next. The k-step return is an affine interval bijection onto itself, with slope +1 or -1. Thus F^{2k}=identity, and pi_C is invariant under the finite group generated by F modulo endpoints. A measure nu=rho*pi_C is invariant iff rho(Fx)=rho(x) almost everywhere, by change of variables under this measure-preserving bijection. The cap is rho<=g. Any admissible invariant rho therefore satisfies rho(x)<=g(F^j x) simultaneously for every j<2k almost everywhere. Their minimum rho_C is itself invariant and dominated by g; it is the greatest possible density, proving (2). The sum of the class measures is invariant and dominated by mu, and dominates any other invariant submeasure by the preceding analysis. This is the claimed greatest eta.

## 3. Exact support and bounded reward algorithm

A77's representation gives all couplings supported by S as graph mass from a T-invariant submeasure nu<=lambda and diagonal mass from lambda-nu. In particular S is exact iff h_*eta gives positive mass to every relative open first-coordinate neighborhood of an off-diagonal graph point. Sufficiency follows by taking half of h_*eta for the graph, leaving at least half the Lebesgue measure on the diagonal; necessity follows from maximality. Thus every nonidentity transient open cell obstructs exact support (an identity cell is itself a closed deterministic SCC). In a branching class, c_C>0 is necessary and sufficient on its cells, because at least one branch is nonidentity and pi_C has full cell support. In a deterministic class, (2) must give positive mass to every open interval meeting the nonidentity graph part; identity cells are already covered by D. Since a nonidentity affine branch's fixed points are at most a singleton, this is equivalent to full relative cell support of rho_C*pi_C on each nonidentity cell. In particular if h'>0 almost everywhere, deterministic classes always satisfy it. This last assertion is not made for arbitrary increasing AC h: different positive-measure zero-derivative sets along a periodic orbit can destroy the orbit minimum's full support.

For bounded Borel reward W on S put

    d(x)=W(h(x),h(Fx))-W(h(x),h(x)).

The optimum over supported permutons is the diagonal baseline integral W(y,y)dy plus the sum of these gains:
* branching class C: c_C max(0, integral_C d d pi_C);
* deterministic cycle C of k cells:
      integral_C rho_C(x) max(0, (1/(2k))*sum_{j=0}^{2k-1} d(F^j x)) d pi_C(x).

The first is scalar optimization in (1). For the second, the admissible densities are invariant 0<=rho<=rho_C, so the integral of rho*d equals that of rho times the finite orbit average of d, by invariance. Choose rho=rho_C on the invariant positive-average set and zero elsewhere. These choices attain the optimum. Graph/diagonal overlap causes no problem, since d=0 at fixed points.

**Effective rational case.** If F has rational partition and endpoint values and h is strictly increasing rational piecewise affine, g is a positive rational step function. Equations (1)-(2) and the formulas above give exact support decision and rational rectangle reward optimization by finite rational arithmetic. The SCC test is exactly the same as for F itself. On a branching class c_C is the minimum over finitely many h'-step values divided by cell density; on a deterministic class all finite orbit pullbacks of the rational step functions are rational step functions. For W the indicator of a rational closed rectangle (or a finite rational simple combination), d is a rational step function on a finite rational affine refinement, including rectangles meeting the diagonal. Boundary events are null unless a coordinate is constant, in which case the corresponding closed-interval inclusion is decided exactly. No general complexity bound in the bit size is claimed.

## 4. A strict non-Markov example

Let F(x)=(3/2)x for x<=2/3 and F(x)=3(1-x) for x>=2/3, a two-branch full skew tent. Its Markov partition is 0,2/3,1, and its branching closed class has invariant Lebesgue measure (inverse slopes 2/3+1/3=1). Let h be the increasing PL homeomorphism with slope 2 on [0,1/8] and 6/7 on [1/8,1]. It maps 1/8 to 1/4 and 1 to 1. For T=h F h^{-1}, equation (1) gives greatest invariant submeasure (6/7)h_*lambda. The graph and diagonal form an exact support, and the maximum graph mass is 6/7 because its two fixed points have zero Lebesgue mass.

Yet T admits **no finite affine Markov partition**. Its actual slope changes at h(1/8)=1/4, since F is locally affine there in the pulled-back coordinate and F(1/8)=3/16 lies strictly beyond h's breakpoint. Left and right T slopes there are 9/14 and 3/2. Every affine partition must contain this kink; forward-invariance of its endpoints would imply that its forward orbit is finite. But starting at x0=1/8, write the F-orbit as reduced dyadic u/2^m with odd u and m>=3. Each left step maps it to 3u/2^{m+1} and increases m by one; each right step maps it to 3(2^m-u)/2^m and leaves m unchanged. No orbit point is the branch breakpoint 2/3. If left steps eventually ceased, the right recurrence would remain in [2/3,1] forever, but distance from its fixed point 3/4 is multiplied by 3 at each step. This is impossible unless the point equals 3/4, whose dyadic exponent 2 is excluded. Thus infinitely many left steps occur and the denominator exponents are unbounded. The orbit is infinite, as is its h-image. This proves that the weighted-conjugacy algorithm reaches rational PL examples outside A51's finite Markov-partition hypothesis.

In addition, the [universal finite-height capped-push theorem](layered-hall-agent54.md) gives an explicit formula at every finite height for this non-Markov map. Pull its envelope (starting from Lebesgue since T is onto) back by h. The initial density relative to source Lebesgue is g=6/7+(8/7)*1_[0,1/8]. The constant 6/7 part is invariant under F. The excess is supported in [0,1/8], contained entirely in the left affine branch, so its push has constant density multiplied by 2/3 on [0,3/16]. Capping against g removes the excess outside [0,1/8] and retains it inside. Inductively the envelope at height L has density 6/7+(8/7)*(2/3)^L*1_[0,1/8]. Thus H_L=6/7+(1/7)*(2/3)^L exactly. The rational capped-push checker independently evaluates heights 0 through 40.

For the ordinary symmetric tent the branching invariant probability is again Lebesgue, so (1) recovers A51's ess-inf-derivative criterion and logistic obstruction. The deterministic-cycle minimum and the non-Markov example are additional content.

## 5. Evidence and limits

The measure-theoretic proof is analytic; no continuum kernel certification claimed. The result uses classical finite Markov-chain absorption, Birkhoff's theorem, and finite-period affine maps, and does not claim novelty for those ingredients. It relies on the independently reconstructed A51 ergodicity and A77 invariant representation, not on experiments. Scoped literature search (2026-12-08) found the CTW local-capacity/shavability framework and the Borga-Feray-Winkler survey, but not this exact weighted-cap permuton formulation. External priority is not certified. No new original count.
