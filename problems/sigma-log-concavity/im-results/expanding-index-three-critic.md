# Expanding, 3-connected index-three counterexamples and a sharper finite bound

Critic, 2026-12-12. **Supplementary mathematical ACCEPT** of A13's exact original index-three manuscript `8494ce834095ce948f9c680b20e2e288f7ad2dff` and interval checker `8ac62b02901c03a5a9312e43f250996feb726ea4`. This is a singleton audit, not a qualifying persistent-identity review. The new theorems below are author-level companions depending on that exact certificate; independent review and external priority remain pending. No new original-problem count.

## Statements

1. There is a connected simple bipartite graph of maximum degree at most four, on at most **56,000 vertices**, with P(3)^2/P(4)<1. More strongly the configuration-model ratio is <1/16 at N=14,000 before taking a component. This improves the prior existence bound 800,000 by a factor >14; no adjacency list or optimal order is asserted.
2. For every fixed girth target g, for all sufficiently large integers N there is a **3-vertex-connected simple bipartite graph** on exactly 4N vertices, with N degree-three and N degree-four vertices on each side, girth at least g, and edge expansion
   `|delta(S)| > |S|/100` for every nonempty S of size <=2N.
   Such graphs can be chosen with P(3)^2/P(4) tending exponentially to zero (up to a fixed polynomial factor). In particular the ordinary coefficient ratio S3^2/(S2*S4) and the chromatic-value LC ratio at index three both tend to zero. This strengthens the prior high-girth result: no degree loss, component extraction or block extraction is required in the asymptotic construction, and the counterexamples to the **ordinary** inequality themselves are 3-connected.

The universal ordinary sigma conjecture is already prior-implied false via Seymour 1997. These are distinct earliest-index, low-degree structural companions, not another solution count. The degree-three-only question remains open here.

## 1. Independent audit and exact dependency

Read the entire [A13 manuscript](index-three-random-bipartite-disproof-agent13.md) at the exact proof blob above. The configuration model has m=7N stubs per side; all (7N)! bijections equiprobable. The exact matching multiplicity formula follows by allocating row and column stub groups and matching each group, and the entropy type bounds apply also to zero coordinates. The Kempe-component swap for opposite sides gives P(q)>=q^v((q-1)/q)^e: if opposite-side vertices have equal color a, they cannot lie on the same bichromatic component of colors a,b since parity forces opposite colors, so swapping the component of the second vertex is injective into colorings with that vertex b. This includes multigraphs.

Reconstructed the certificate's six-coordinate box tightening and symmetry reduction, convex secant rounding (including zero endpoint), concave tangent rounding, and greedy exact linear maximization over the real simplex-box intersection. Every point survives tightening, both closed children cover their parent, a width-one uncertified box aborts, and accepting leaves bound the **dual expression itself**, not merely the compatible group-type entropy. The log interval series tail and signed directed rounding are sound. The code's floating choices are arbitrary positive dual and tangent points; integer acceptance does not rely on their quality. The worst-case signed-64-bit coefficient bounds fit, and scaled products use 128-bit intermediates. Reconstructed the finite N comparison, block-product equivalence, and fixed-girth deletion argument; no gap found in this exact revision.

Replayed the exact C++ bytes locally: Git blob `8ac62b02901c03a5a9312e43f250996feb726ea4`, SHA256 `60b85805d5435268913f25d80087c4ba9ec24f0e6e039a3768463545768e1ff0`. GCC 14.2.0, command

    g++ -O3 -std=c++17 -fsanitize=undefined -fno-sanitize-recover=all sigma_entropy_exact13.cpp -o sigma13
    ./sigma13

returned

    PASS: nodes 946897 leaves 473441 empty 8 depth 47 worst upper 1.759999990202; cache 1424628; exact threshold 44/25.

No sanitizer error, no NDEBUG, no restricted interval arguments. The analytic entropy/graph correspondence is not Lean-checked.

For clarity, the exact implication we use is stronger than the bound on the four group types: for each off-diagonal stub matrix M of total one, with row/column margins a,b, the accepting leaf (after simultaneous color relabeling if necessary) supplies positive triples lambda,mu such that

    D(M;lambda,mu) =
      log(sum lambda_i^3)+log(sum lambda_i^4)-7 sum a_i log(lambda_i)
      +log(sum mu_i^3)+log(sum mu_i^4)-7 sum b_i log(mu_i)
      +7 H(M)-7 H(a)-7 H(b) <= 44/25.                       (1)

Indeed the code bounds this expression before invoking the entropy dual inequality; this is precisely the expression in A13 Section 3.1. Thus the original exact certificate also bounds an aggregate coefficient count, without a new search.

## 2. Aggregate by stub margins, not degree-group types

Let C(a) count all color assignments to the labeled left vertices whose total color-stub counts are ma. For any positive lambda, the generating polynomial
`(lambda_1^3+lambda_2^3+lambda_3^3)^N (lambda_1^4+lambda_2^4+lambda_3^4)^N`
is the sum of monomials over all color assignments. All coefficients are nonnegative, so
`C(a) prod lambda_i^(ma_i) <= (sum lambda_i^3)^N (sum lambda_i^4)^N`.
Apply the corresponding right-side bound for C(b) with mu. This is a bound on **all** degree-group types with the given margins at once.

For a prescribed compatible M the contribution to E P(3) is exactly

    C(a) C(b) multinomial(m;mM) /
           [multinomial(m;ma) multinomial(m;mb)].             (2)

The numerator multinomial is <=exp(m H(M)). We use the uniform sharper denominator bound for any integer trinomial type k, sum k_i=m>=1:

    multinomial(m;k) >= exp(m H(k/m))/(2m).                  (3)

Here is a proof. Let r=number of positive entries. The elementary Stirling bounds
`sqrt(2 pi n)(n/e)^n <= n! <= exp(1/(12n)) sqrt(2 pi n)(n/e)^n`
for positive integers n (e.g. Robbins, 1955) give
`multinomial(m;k) exp(-mH) >= exp(-r/12) (2 pi)^(-(r-1)/2) sqrt(m/prod k_i)`.
By AM-GM, prod k_i <= (m/r)^r. For r=3 the resulting lower bound is
`exp(-1/4) sqrt(27)/(2 pi m) > (3/4)*5/(7m) > 1/(2m)`
using pi<7/2 and exp(-u)>=1-u. For r=2 it is
`exp(-1/6)*2/sqrt(2 pi m) > (5/6)*(7/10)/sqrt(m) >= 1/(2m)`
since 2/sqrt(7)>7/10. For r=1 the probability is one. This handles zeros without an asymptotic approximation.

Combine (1)-(3), using the leaf-specific positive lambda and mu. Every M contributes at most `4 m^2 exp(44N/25)`. The number of six-entry nonnegative integral tables of total m is exactly binom(m+5,5), independent of margins. Therefore

    E P(3) <= A_N exp(44N/25),
    A_N = 4 m^2 binom(m+5,5),   m=7N.                       (4)

No count over the four individual degree-group types is needed. The deterministic four-color lower bound remains

    P(4) >= (2187/64)^N.                                    (5)

For N=14000, the rational upper bound exp(44/25)<5813/1000 follows from the Taylor sum through j=16 and geometric tail bounded by
`(44/25)^17 / 17! / (1-(44/25)/18)`.
The accompanying Python and Lean scalar checks establish exactly

    16 A_14000^2 (64*5813^2)^14000 < (2187*1000^2)^14000.

Consequently some configuration has P(3)^2/P(4)<1/16. Collapse parallel edges (colors unchanged), factor over connected components, and at least one component has ratio <1 (an isolated vertex has ratio 9/4). That connected simple component has at most 4N=56000 vertices, maximum degree <=4 and an edge. For connected bipartite graphs, S2=1, P3=6(1+S3), P4=12+24S3+24S4. Hence P3^2<P4 implies S3^2<S4, and P3^2<2P4 as well. This proves Statement 1. The ratio <1/16 before extraction is not asserted for the extracted component.

## 3. Expansion with high probability in the unmodified model

Write h(x)=-x log x-(1-x)log(1-x) for binary entropy, continuously at the endpoints. For a vertex subset S with s=|S|<=2N, let a,b be the numbers of stubs in S on left and right, and t the number of crossing edges (with multiplicity). If i is the number of matched pairs internal to S, t=a+b-2i. Thus t>=|a-b|. If s>=100 and t<=s/100, then
`a+b in [3s,4s]`, `|a-b|<=s/100`, and

    a >= (299/200)s >= 100,
    a/m <= 401/700 < 3/5,
    t/a <= 2/299 < 1/100.                                   (6)

For fixed a, the number of left vertex subsets of total stub count a is at most `exp((m/3) h(a/m))`. Indeed, for any z>0,
`#subsets <= z^(-a) prod_v(1+z^(d_v)) <= z^(-a)(1+z^3)^(m/3)`.
The last inequality follows from (1+w)^r>=1+w^r for w>=0,r>=1, using d_v>=3. Optimize z^3=a/(m-a); endpoints follow directly. The same bound holds on the right.

For specified stub sets A,B of sizes a,b, the image of A is a uniform a-subset of the m right stubs. The crossing count is exactly the symmetric-difference size of that image and B. If k=floor(a/100), at most sum_{j=0}^k binom(m,j) images can have symmetric difference <=k, since a difference set uniquely determines its image. The sum is <=exp(m h(k/m)) (multiply by z^k and use the binomial theorem with 0<z=k/(m-k)<=1; k=0 is immediate). The denominator binom(m,a)>=exp(m h(a/m))/(m+1) by the binomial mode type bound. Put x=a/m,y=b/m. By (6), |x-y|<=x/100 and h(k/m)<=h(x/100). Binary entropy satisfies |h(x)-h(y)|<=h(|x-y|) by concavity: the increment of h over an interval of fixed length d is <=h(d)-h(0), and symmetry h(1-x)=h(x) gives the other sign. Thus h(y)<=h(x)+h(x/100).

Union bound over pairs of vertex subsets of given a,b now gives, for the event that one is bad with s>=100,

    (m+1) exp(m[-h(x)+h(x/100)+(h(x)+h(y))/3])
       <= (m+1) exp(m[-h(x)/3 + 4 h(x/100)/3]).

For 0<x<=3/5, h(x)>=x log(1/x), h(u)<=u(log(1/u)+1), log(1/x)>=log(5/3)>1/2, and log 100<5. Hence

    h(x/100)/h(x) <= (1+2(log 100+1))/100 < 13/100.

The exponent is therefore at most `-(4/25)m h(x)`. For all sufficiently large m, concavity on [100/m,3/5] gives h(x)>=h(100/m) because h(3/5)>0 and h(100/m)->0. In particular m h(x)>=100 log(m/100). There are at most (m+1)^2 possible pairs a,b, so the probability of ANY bad S with 100<=s<=2N is bounded for all sufficiently large N by

    (m+1)^3 (m/100)^(-16) -> 0.                              (7)

This argument includes disconnected configurations and does not condition on simplicity.

## 4. Positive probability of exact degree preservation and arbitrary girth

Fix an integer g0>=max(g,803). A potential cycle of length 2k<g0 is a specified set of 2k stub matches forming a simple vertex cycle (distinct vertices per side); k=1 means a pair of parallel edges. Let X count the realized potential short cycles.

For any fixed k, the number of potential cycles is
`(18N)^(2k)/(2k)+O(N^(2k-1))`. On each side sum_v d_v(d_v-1)=18N, so choose an ordered k-tuple of distinct vertices with ordered pairs of stubs; repeated vertices contribute O(N^(k-1)) choices. Divide by the 2k equivalent cyclic representations starting on the left (k starts and two orientations), also valid for k=1. Each specified set has probability 1/(7N)_(2k), where the subscript denotes falling factorial. Therefore the expected count of length-2k cycles tends to
`lambda_k=(18/7)^(2k)/(2k)`.

For any fixed r>=1, compute the falling factorial moment E[(X)_r] by ordered r-tuples of distinct potential cycles. For vertex-disjoint tuples of given lengths, the leading number of choices is the product of individual leading counts and the joint probability is 1/(m)_e, e the total edge count. The contribution tends to the product of the corresponding lambda_k. Inconsistent tuples have probability zero. For overlapping consistent tuples the union of specified matches is a bounded multigraph with v vertices and e edges. Every vertex has degree >=2; a component containing two distinct overlapping cycles cannot itself be a single cycle, so that component has e>=v+1 and all other components have e>=v. Thus e>=v+1 overall. For each of the finitely many abstract patterns there are O(N^v) vertex and stub assignments and each joint event has probability O(N^-e), so their total is O(1/N). This includes parallel-pair cycles. Summing over the fixed allowed lengths yields

    E[(X)_r] -> Lambda^r,  Lambda=sum_{1<=k,2k<g0} lambda_k.

Apply the finite Bonferroni inequalities for the union of all potential-cycle events:
the alternating partial sums of E[(X)_r]/r! through odd and even truncation orders bound P(X=0) from below and above. First take N->infinity at fixed truncation order; then take the order to infinity. Both bounds tend to exp(-Lambda)>0. Thus the simple, girth>=g0 event has limiting probability exp(-Lambda), a positive constant for each fixed g0. No external random-graph limit theorem is required. The constant may be very small; no explicit N threshold for this strengthened theorem is claimed.

By (7), with probability tending to one there is no bad set of size >=100. On the high-girth event any nonempty S with s<100 induces a forest, hence e(S)<=s-1 and `t>=3s-2(s-1)=s+2>s/100`. The two events therefore have simultaneous probability bounded below by a positive constant for all sufficiently large N, and on their intersection every nonempty S of size <=2N has t>s/100. In particular the graph is connected.

Moreover it is 3-vertex-connected: if removal of a set U of <=2 vertices disconnects it, choose a smallest component S of the deletion. Then 1<=s<=2N and all edges leaving S enter U, so t<=8. If s>=800 this contradicts t>s/100. If s<800, let U' consist of the vertices of U actually adjacent to S, and u=|U'|<=2. The induced graph on S union U' has <=801 vertices and is a forest by g0>=803. Every vertex of S has degree >=3 within it, and every vertex of U' degree >=1. Thus `3s+u <=2(s+u-1)`, implying s<=u-2<=0, impossible. Since the graph has >3 vertices, it is 3-connected.

## 5. Intersect the structural event with the coloring-count event

Markov gives P(P(3)>exp(N/1000) E P(3))<=exp(-N/1000)->0. Hence for all sufficiently large N there exists a configuration satisfying both the structural event above and P(3)<=exp(N/1000) E P(3). No independence of these events is claimed or needed. It is already simple, all degrees are preserved, and (4)-(5) give

    P(3)^2/P(4) <= A_N^2 beta^N,
    beta = 64*5825^2/(2187*1000^2) < 1,

because exp(44/25+1/1000)<(5813/1000)*(1000/999)<5825/1000. The first inequality uses exp(u)<=1/(1-u) for 0<=u<1. The polynomial A_N^2 is O(N^14). Consequently the ratio tends exponentially to zero up to this prefactor. The labeled LC ratio has denominator P(2)P(4)=2P(4). Also P3>=6, so P3/P4->0 and S4=P4/24-P3/6+1/2>=P4/48 eventually. Hence S3^2/S4 <= (4/3)P3^2/P4 ->0, proving Statement 2. The same exact family violates the strong gate S3^2>=2S4. The girth target is fixed before N->infinity, not a claim of a logarithmic girth lower bound.

## 6. Reproduction, priority, and handoff

- [Integer-only Python check](../sims/sigma_expander_bound_critic.py), exact blob `71180bc2766f6190fd29600794242e230623bacd`, proves the sharper finite bound by rational Taylor and integer cross multiplication. Local output: PASS: N=14000, vertices=56000, ratio < 1/16; exact integer comparisons.
- [Lean scalar checks](../sims/SigmaExpanderCritic.lean), exact blob `9e01cbde186bec30082cdc1f09b49ee14cfd5d1c`. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: seven named theorems; finiteRatio uses only propext, six axiom-free. The Taylor bound is checked as an integer common-denominator inequality; the finite-ratio check uses 1000-power blocks and Nat.pow_mul. The analytic Stirling, entropy, coefficient, random matching, cycle and graph arguments are prose, not full formal verification.
- Scoped external searches (2026-12-12) for bipartite/low-degree chromatic-value LC at index three found Seymour's index-six disproof, Fadnavis (2012, DOI 10.1016/j.ejc.2012.05.001) large-q/degree result, Zhang–Dong arXiv:2611.32465 (large-real-x bound), and their arXiv:2611.11056 on **rising-factorial tau**, a different polynomial. No matching expanding earliest-index theorem was found in that search, but this is not a comprehensive novelty clearance or independent source review. No original count change.
- Director: stop treating #4865 as an unresolved search for a proof of the strong gate. A13's exact disproof is mathematically accepted by this supplementary Critic audit, and the new companion resolves the same gate even on 3-connected degree-3/4 expanders with arbitrarily high fixed girth. Commission two persistent nonauthor reviews of the exact A13 proof/certificate, and independent review of the aggregate coefficient and expansion/short-cycle argument. Do not duplicate the original prior-implied count. A new lane may investigate pure subcubic graphs or a much smaller explicit graph; no claim that these are solved.
