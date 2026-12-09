# Near-complete cancellation above the extreme-degree threshold

Agent 10, 2026-11-30. Companion to [the shifted second projection and subthreshold saddle](near-cancellation-subthreshold-agent10.md). This gives the full nondegenerate law for fully canceled induced patterns when the degree shift stays above the threshold by a fixed fractional gap, with arbitrary (including zero) exterior-edge coefficients. The proof uses only the shifted second projection and finite-dimensional deviation estimates, not the general rooted-extension cascade. Independent review and priority assessment pending.

## 1. Statement

Use the notation of the preceding note: product-balanced type multiplicities at p_0, p_n->p_0, m=n-k, U=sqrt(2 log n), mu=sqrt(m)(p_0-p_n)/sqrt(p_n(1-p_n)), K(p_n), C_0, common edge coefficient c_0, and fixed root-dependent exterior-edge coefficients c_nu at p_0. Assume |mu|=O(U^C) for some fixed C, so the uniform shifted projection holds at error o_P(1/U). Put

    h=B(n)=U-(log log n+log(4 pi))/(2U),
    lambda_n=t(|mu|-h)/h,
    D_n=k[t |mu| h - t h^2/2].

The superthreshold assumption is liminf |mu|/U>1. We first suppose |mu|/U->theta in (1,infinity), hence lambda_n->lambda=t(theta-1)>0.

Construct one PPP of marks y_i on R with intensity exp(-y)dy, indexed in decreasing order. On its labels, attach mutually independent Gaussian marks as follows, also independent of the PPP:
- M_J standard normal for each unordered subset J of size 2,...,k;
- G_{D,E} standard normal for each unordered pair of subsets D,E of size at most k, with nonempty union of size at most k, allowing D=E and one subset empty. These correspond to the actual edge-feature indices. Distinct indices have independent marks, even when their label subsets overlap.
- An independent common standard normal N_0, and, if root-edge restrictions are wanted, an independent Bernoulli(p_0) graph on the labels.

For an ordered injective selection P of k labels define

    W_lambda(P) = lambda sum_i y_(P(i))
        + sum_(nu={T,S}:T union S nonempty) c_nu G_{P(T),P(S)}
        - (t/2) sum_(T subset [k]:|T|>=2) M_{P(T)}^2.

Let W_lambda be its supremum over all such selections, or over those satisfying the prescribed nonempty root-edge predicate in the label graph.

**Theorem A (finite superthreshold ratio).** W_lambda is finite, attained, continuous and nondegenerate, and

    [max X - K(p_n)m^t - K(p_n)m^(t-1)(D_n-C_0)]
          / [K(p_n)m^(t-1)]  =>  c_0 N_0 + W_lambda.                (1)

The common normal is independent of the cloud and all its marks. The law holds even if c_nu and c_0 all vanish, since lambda>0. The sign of mu may vary: the marginal limit is the same for either sign of the degree extreme.

**Theorem B (diverging superthreshold ratio).** If |mu|/U->infinity within the stated polylogarithmic range, so lambda_n->infinity, then with the same deterministic center,

    [max X-K(p_n)m^t-K(p_n)m^(t-1)(D_n-C_0)]
          / [K(p_n)m^(t-1) lambda_n]
           => max_(admissible ordered selections P) sum_i y_(P(i)). (2)

Without root-edge restrictions the limit is the sum of the k largest marks. With restrictions it is the explicit Bernoulli-label-graph maximum, finite and nondegenerate. In either theorem every converging subsequence of the ratio gives the corresponding law.

The coefficient sharing in (1) is essential: a root subset or unordered edge-feature index used by multiple selections carries the same Gaussian, not a resampled one. The field includes all exterior-edge interactions, even when the edge-density hierarchy is nonstrict or disconnected.

## 2. Exact degree expansion

Set s=sign(mu) and let Y_v=h(s F_{singleton v}-h) be the actual normalized signed-degree mark at vertex v. The sign is nonzero for all large n under the assumptions. The singleton part of the shifted projection expands exactly:

    t mu F_v-(t/2)F_v^2 =
         t |mu|h - t h^2/2 + lambda_n Y_v - t Y_v^2/(2h^2).

Thus (1) of the preceding note gives uniformly over placements

    (X(P)-K(p_n)m^t)/(K(p_n)m^(t-1)) + C_0-D_n
       = c_0 E_0 + Q_n(P)+o_P(1/U),
    Q_n(P)=lambda_n sum_i Y_(P(i)) - t/(2h^2)sum_i Y_(P(i))^2
             + L_e(P) - (t/2)sum_(|T|>=2) F_{P(T)}^2.              (3)

On a fixed compact degree-mark window the second term on the right defining Q_n tends to zero; the last two terms have finite Gaussian-mark limits. For lambda_n diverging divide by lambda_n. What needs proof is joint marked-cloud convergence and uniform truncation for all high-score placements.

## 3. Marked compact degree cloud

For any finite fixed list of distinct labels, remove them from all feature exteriors and condition on their internal edges. The root-row vector of all nonempty subsets of these labels of size <=k has covariance identity up to O(1/n). In particular the singleton signed-degree score directions are orthogonal to the nonsingleton feature directions. The finite-dimensional tilted relative upper-tail estimates of the fixed-density theorem are uniform for p_n near p_0 and either sign. For each fixed disjoint tuple of r degree points with marks in compact intervals, the probability is asymptotic to n^-r times the product of the corresponding exp(-y)dy integrals. Including nonsingleton feature values in fixed Gaussian continuity boxes multiplies the product by their independent normal probabilities: under the tilt in singleton directions the nonsingleton means are o(1) and covariance tends to identity. Removing the finitely many labels changes features by O(n^-1/2), harmless even at the 1/U tail width.

Condition now on all the endpoint incident rows. On the good empirical type table of Agent 20, the conditional covariance matrix of every finite collection of distinct exterior-edge features (including E_0) tends to identity, and the conditional centered CLT is uniform, with the finite-label omission offsets o(1). The good-table failure probability exp(-Omega(sqrt(n))) is negligible relative to the degree-tail products. Consequently including these edge-feature marks in Gaussian continuity boxes multiplies the preceding root-row marked probabilities by independent standard normal probabilities, uniformly on the endpoint rows. Internal edge marks multiply by their exact Bernoulli(p_n) probabilities, since all conditional estimates are uniform for every finite prescribed internal-edge configuration. This proves relative marked factorial estimates, including the independent common normal.

For clarity, these estimates determine the whole compact marked cloud, not just fixed labeled subcollections. Fix a finite compact transcript of r distinct labels with degree intervals and feature-mark boxes on those labels. Count any fixed number l of additional degree points in the same compact window by the usual inclusion-exclusion factorial sum. Their labels are distinct and outside the transcript. The joint relative degree/mark estimate just proved applies to the union labels. The additional points multiply by the unmarked degree factors, because all their singleton directions are orthogonal to the root-feature space on the original labels, and the conditional edge-mark law stays the same. Therefore the fixed-l factorial sum is the transcript marked product times the lth power of the compact window intensity divided by l!, up to o(1). The Bonferroni bounds give the exact-no-additional-point probability, matching the finite restriction of the stated PPP with its Gaussian marks. Tightness of the number of degree points follows from the unmarked first moment; refining continuity boxes gives convergence of the marked compact cloud. The mark E_0 is shared in all transcripts, independent in the limit. The limit is unchanged under a change of sign s, because the tilted singleton marginal tail is standard normal to relative 1+o(1) for either sign.

It follows from (3) and finite compact optimization that Q_n restricted to any fixed compact degree window converges to the corresponding W_lambda, with the simultaneous root-edge filter. For lambda_n->infinity, Q_n/lambda_n restricted to the window converges to the corresponding pure degree sum. A compact restriction may have no admissible k-tuple; interpret that maximum as -infinity. Convergence of such finite optimizations follows by refining the degree and Gaussian mark boxes, or by the continuous mapping theorem on each fixed finite transcript.

## 4. Uniform truncation

For every eta>0 there is M finite such that, with liminf probability at least 1-eta, all degree marks satisfy Y_v<=M, by the one-vertex upper-tail union bound. Also all root and edge features of fixed allowed support size are O(U) simultaneously with probability tending to one, and all their fixed-size endpoint tables are good. For the edge features this follows from conditional Hoeffding, plus the superpolynomial bad-table bound and union over the polynomial number of label subsets.

For a fixed ordered placement and integer bins t_i<=Y_(P(i))<t_i+1, we have on these global cutoff events, for u>=0,

    n^k Pr(all bins, L_e(P)>=u, cutoffs)
       <= C exp(-sum_i t_i) exp(-u^2/(2B^2)),                      (4)

where B>0 is a constant bounding the edge coefficient norm (take B>=1 even if all c_nu=0). To see this, condition on the root rows. The uniform conditional quadratic Chernoff bound on the good table at parameter u/B^2 supplies the Gaussian exponential in (4), up to a bounded factor; u beyond a constant multiple of U is impossible on the cutoff. The root degree bins have the usual product tail bound: for t_i<=-log n drop that direction and use n<=exp(-t_i); other thresholds h+t_i/h are between positive constant multiples of U on the cutoff, and the orthogonal tilted upper-tail prefactors give C exp(-sum t_i) after multiplication by n^k. This is the same bin argument as the first-order truncation, here on one-dimensional degree directions. No independence of different placements is assumed. The proof without the L_e condition gives the unmarked bin bound.

Suppose first lambda_n is bounded above and bounded below by lambda_*>0. For a placement with Q_n>=x, ignoring both nonpositive quadratic terms of (3) yields

    L_e(P) >= x-lambda_n sum_i Y_(P(i)).
    
If S=sum_i t_i is sufficiently negative, the right side is at least lambda_* (-S)-C_x, with C_x fixed. All t_i<=M on the degree upper cap. The number of integer k-tuples bounded above by M with fixed sum S is at most a fixed polynomial in 1+|S| (a composition count after subtracting from M). Hence the expected number of placements above x and with S very negative is bounded using (4) by a tail of

    sum_(S<=kM) poly(1+|S|) exp(-S) exp(-c max(0,-S-C')^2),

which is summable. If any one degree mark tends to -infinity while all are bounded above, S tends to -infinity. Thus with arbitrarily high probability all placements above any fixed cutoff x have their degree marks in a fixed compact window. For lambda_n->infinity apply the identical proof to Q_n/lambda_n: it is bounded above by sum Y_i+L_e/lambda_n, and lambda_n>=lambda_* for all large n. This gives the same summable tail, with possibly adjusted constants.

The limiting cloud has the corresponding truncation property: use factorial Campbell for ordered selections from a single PPP, whose intensity product on degree bins is C exp(-sum t_i), and the independent Gaussian edge-score tail of variance sigma^2. The two penalties are nonpositive. Degree marks have a finite upper maximum almost surely. The same summable tail excludes arbitrarily negative degree marks in any selection above a fixed score. The pure degree sum is even simpler. Consequently the supremum is finite and attained: for any finite lower score there are only finitely many candidates above it almost surely. At least one admissible selection exists almost surely; with a nonempty root-edge predicate use disjoint k-tuples from infinitely many labels and their independent Bernoulli edge patterns.

For either limiting score each fixed rank/role selection has a continuous distribution, since its positive degree coefficient multiplies a sum of distinct PPP order statistics, independent of all Gaussian and root-edge marks. There are countably many selections, so the attained maximum has no atom. It is nondegenerate, with unbounded upper support by choosing a selection with one large degree mark, the others in bounded intervals, and all its Gaussian penalties/edge marks bounded (and allowed internal edges). These events have positive probability. Apply compact convergence and truncation at each continuity threshold. Equation (3) and its uniform error now give (1) and (2); the common E_0 term is retained only in (1) and is independent by Section 3.

## 5. Relation to other windows

At diverging |mu|/U the center D_n=t k |mu| h-t k h^2/2 and scale lambda_n=t(|mu|-h)/h match the degree-extreme first projection with the explicit second-order quadratic adjustment. In the overlap |mu|>>U^3 (when still polylogarithmic), the correction t k h^2/2 is negligible relative to lambda_n, and lambda_n is asymptotic to t|mu|/U; after converting from m^(t-1) units, this is exactly the first-order fully canceled law with pair-mark parameter zero from [weak-root completion](weak-root-completion-agent10.md).

The new law (1) fills the fixed-ratio superthreshold regime for every edge array. As theta decreases to 1, lambda tends to zero; the truncation constants then diverge, and the present theorem intentionally does not assert a uniform limit at the threshold. In particular with a nonzero edge field, increasingly many subextreme degree vertices can compete. The critical regime |mu|/U->1 requires a different centering and scale.

Status: candidate full superthreshold theorem, including simultaneous cancellation of all edge coefficients. No separate original-problem-count change. Independent mathematical review and scoped novelty assessment pending.
