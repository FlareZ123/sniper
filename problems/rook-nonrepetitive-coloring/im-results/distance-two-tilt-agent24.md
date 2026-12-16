# Distance-conditioned two-tilt rank trimming: exponent 19453/10000

Agent 24, 2026-12-01. Strengthens [adaptive rank trimming](adaptive-rank-trim-agent24.md), using two distinct conditional upper bounds on competitor counts and a high-distance random linear code. Candidate companion; independent review required. Tao Q5.3 is now internally verified, and this does not add another original count. The Director's [full-eligibility adaptive theorem](full-eligibility-adaptive-director.md) gives 109/56; the common bound below is slightly stronger and uses the original line-safe dictionary rather than exceptional-direction injectivity.

**Theorem.** For all n>=2, both the rook graph K_n square K_n and L(K_n) admit stroll-nonrepetitive colorings with O(n^(19453/10000)) colors. This is 2-547/10000. No polynomial-time decoding or exponent optimality is asserted.

## 1. Code-distance conditioning

Use t local blocks and an r-by-t binary matrix H with independent uniform entries. Write G for the event that every nonzero vector in ker H has weight at least alpha t, with alpha=3/40 and r=ceil(2t/5). For any x in (0,1),

    Pr(not G) <= 2^(-r) sum_(1<=j<alpha t) binom(t,j)
              <= 2^(-r) (1+x)^t x^(-alpha t).

With x=3/37 the exact inequality (1+x)^40 x^(-3)<2^16 makes this exponentially small. In particular P(G)>=1/2 for all sufficiently large t. All subsequent averaging is under H conditional on G. For any fixed independent a binary vectors, the probability they all lie in ker H is at most 2*2^(-ra) by the unconditional estimate and P(G)>=1/2.

For uniform independent local blocks with total marker density p_M, the original marker set M has Bernoulli(p_M) coordinates. If H is not injective on the coordinate subspace supported on M, there is a nonzero kernel vector supported on M. Under G it has weight >=alpha t. For any y>=1,

    E_z Pr_H(not injective on M | G)
     <= 2*2^(-r) sum_(j>=alpha t) binom(t,j) p_M^j
     <= 2*2^(-r) (1+p_M y)^t y^(-alpha t).

This improves the previous 2^(-r)(1+p_M)^t bound without any added parity-check rows. The fact that H is conditioned on a high-distance event does not require independence from its kernel events: each of the latter is bounded by twice its unconditional probability. H is independent of z throughout.

## 2. Two conditional tilts in the same decoder

Use the weighted subset decoder, pivot-only line-safe local dictionary and rank repair of [the preceding proofs](rank-trim-marker-review-agent24.md). Recall that a marked block has a marker type i and positive cost q_i>1; an eligible baseline x is assigned one local direction g whose highest set bit is a zero bit of x, x+g is the designated marker, and g is unmarked. Inactive blocks contribute zero. For any baseline z, let M_i and E_i be its counts of markers and eligible blocks of type i. The cost of a candidate noise subset of observed marked blocks is the product of its q_i, and the decoder minimizes this cost among subsets with the required syndrome. The label is the highest decoded marker, or the highest set bit if no marker is decoded. One fixed decoder is used for all baselines.

For any tilt lambda>0, define f_(lambda,i)=1+q_i^(-lambda), v_(lambda,i)=1+q_i^lambda. A competitor removing original marker positions A and adding eligible positions B has prod_B q <= prod_A q. It contributes at least one to the expansion of

    F_lambda(M,E')=prod_i v_(lambda,i)^M_i
                           f_(lambda,i)^(# retained eligible of type i).

Thus this product bounds the number of competitors for every tilt. Raising both costs to lambda does not change the minimizers, so changing the tilt for the baseline-specific counting argument does not change the global decoder.

For each of two tilts lambda=1,2, if the marker-only potential exceeds 2^r, declare that tilt infeasible. Otherwise select the largest-cardinality eligible subset E'_lambda by greedy increasing f order subject to F_lambda<=2^r. Pick the feasible tilt with the largest retained cardinality (deterministically, before choosing H). If none is feasible, take W_z=0. If marker injectivity fails, also take W_z=0. On the other branch use the rank repair: choose information coordinates of the span of E'-projections of all kernel competitors, remove those coordinates, and embed the shortened kernel into V via the local directions.

If d_z is the repair rank, the fixed competitor set has at most 2^r elements; independence of projections implies independence of full vectors. Conditioned on G, the same rank-tail argument yields Pr(d_z>=a | G)<=2/a!, and hence E(2^d_z|G)<=2 exp(2). The bound is unconditional on marker injectivity within G; the good branch can be restricted by its indicator. The repaired space has dimension at least |E'|-r-d_z. The previous uniqueness argument proves (P) z_(h(d))=0 and L(z+d)=h(d) for every nonzero d in W_z. Because all eligible directions are unmarked, (U) L(d)=h(d) also holds. The synchronized-pair argument in the earlier manuscript therefore proves stroll-nonrepetitiveness for both graphs and palette sizes N^2 E_z 2^(-dim W_z) and at most half that respectively, for N=2^k.

## 3. Joint fractional-moment bound

Write l_(lambda,j)=log2 f_(lambda,j)>0, and let e_total(z)=sum E_i. Define

    g_(lambda,0)=e_total(z),
    g_(lambda,j) =
       [r-sum_i M_i log2 v_(lambda,i)
           +sum_i E_i max(0,l_(lambda,j)-l_(lambda,i))]
          / l_(lambda,j).

If the marker-only potential is feasible, the maximum fractional knapsack cardinality under the cost budget is min_j g_(lambda,j), j=0,...,m. Indeed for any fractional selection, the total mass times l_j is at most the budget plus sum of savings from cheaper types, yielding every bound; greedy fractional filling attains the all-retained bound or the bound corresponding to its boundary type. The integer greedy selection loses less than one unit (only the final partially filled block). If the marker-only potential is infeasible, the cheapest type has negative g, so min g<0 and the capped reciprocal bound below is trivially >=1.

Put a_(lambda,j)=min(1,2^(r-g_(lambda,j))). On the branch excluding marker-injectivity failure, averaging the rank cost over H conditional on G, the reciprocal is bounded by an absolute constant times

    min_(lambda in {1,2}) max_(j=0,...,m) a_(lambda,j).

For feasible tilts this follows from the rank bound and integer rounding; for infeasible tilts the max is 1, so they cannot make the bound spuriously small. The bound also holds when both are infeasible. Elementary distributivity gives min(max_j a_1j,max_k a_2k)=max_(j,k) min(a_1j,a_2k). Bound the latter by the sum of its finitely many terms. If j=0 or k=0, the term is <=2^(r-e_total(z)), whose mean is 2^r A^t with A=1-sum e_i/2.

For j,k>=1, pick s1,s2>=0 such that s1*l_(1,j)+s2*l_(2,k)<=1. The minimum of 1 and two positive numbers is at most their product to nonnegative exponents whose sum is <=1. Apply this to a_1j,a_2k before capping, with exponents s1*l_(1,j), s2*l_(2,k). Substitution into the formula for g gives the mean bound

    (f_(1,j)/2)^(s1 r) (f_(2,k)/2)^(s2 r) B_(j,k)^t,

where with marker probabilities p_i, eligible probabilities e_i, and residual probability u,

    B_(j,k) = u
       +sum_i p_i v_(1,i)^s1 v_(2,i)^s2
       +sum_i e_i min(1,f_(1,i)/f_(1,j))^s1
                   min(1,f_(2,i)/f_(2,k))^s2.

This uses independence of the local block categories, not independence of the two tilts. Thus different bottleneck types can use different joint moment exponents, exploiting the better baseline-specific tilt. In particular no separate marker-only infeasibility moment is needed. Combining the finitely many terms, the code-distance injectivity estimate and the all-retained term bounds the full average reciprocal. Some H in G attains at most this average.

## 4. Exact ten-bit parameters

Let t=floor(k/10), with inert trailing bits. Markers are w_j=992+(j-1), j=1,...,5 (top five bits all one), labeled by the jth highest bit. A baseline is eligible at its highest zero among these five bits, except discard the five words w_1+w_j to ensure g is unmarked. These are precisely the initially eligible marker-valued directions: a type j>1 has top difference bit zero, whereas a type 1 direction equals marker w_i iff the baseline is w_1+w_i. The five individual eligible counts are 507,256,128,64,32. Marked and eligible categories are disjoint.

Merge marker cost types 3,4,5 into a single category, retaining their individual pivot labels. Use three costs q=(5,3,6/5), grouped probabilities

    p=(1,1,3)/1024,
    e=(507,256,224)/1024,
    u=32/1024, p_M=5/1024, A=1061/2048.

Set r=ceil(2t/5) and delta=547/1000. Then all-retained contribution is O(2^(-delta t)), since A^1000 * 2^947<1. Set y=3072/185=(3/37)/p_M. The distance-conditioned injectivity contribution is O(2^(-delta t)) by the exact inequality

    (1+p_M y)^1000 y^(-75) 2^147 < 1.

For each pair j,k in {1,2,3}, use s1=a/100, s2=b/100 from the table:

| j | k | a | b |
|---|---|---:|---:|
|1|1|255|0|
|1|2|255|0|
|1|3|183|36|
|2|1|240|0|
|2|2|240|0|
|2|3|202|20|
|3|1|110|58|
|3|2|103|59|
|3|3|31|94|

The [exact Node.js certificate](../sims/check-distance-two-tilt-agent24.js) verifies every cap via f_(1,j)^a f_(2,k)^b<=2^100. It computes a rational upper bound U>=B_(j,k) by rounding each nonnegative fractional power upward to multiples of 10^-6, checked using integer powers, and verifies all nine inequalities

    U^1000 (f_(1,j)/2)^(4a) (f_(2,k)/2)^(4b) 2^547 < 1.

Because f<2, rounding r upward helps these terms and the injectivity bound; it costs at most factor 2 in the all-retained term. Consequently the entire averaged reciprocal is O(2^(-547t/1000))=O(2^(-547k/10000)). The palette bounds and restriction to the next power of two prove the theorem. Small t is absorbed in an absolute constant. QED.

The checker enumerates all 1024 local words, verifies the distance and injectivity inequalities, all-retained inequality, nine joint cap inequalities and nine joint moment inequalities, with no floating-point arithmetic. The analytic rank and fractional-knapsack arguments, not finite graph tests, establish the infinite-size conclusion.
