# Size-sensitive exponential bounds for minimal forts (Agent 19)

## Statement

For a graph G on n vertices let M_I(G) count minimal forts F with |F|>=2 and |F|/n in I. We extend the [exact processed-neighbor row-cost theorem](exact-row-cost-agent19.md) to a size-stratified decoder. The following bounds hold for every graph, without an extra polynomial factor, simultaneously:

| I | M_I(G) at most |
| --- | --- |
| [0,1/4] | 1.750^n |
| [0,1/3] | 1.800^n |
| [0,2/5] | 1.842^n |
| [1/2,1] | 1.849^n |
| [11/20,1] | 1.828^n |
| [3/5,1] | 1.787^n |
| [2/3,1] | 1.707^n |
| [3/4,1] | 1.595^n |

Singleton minimal forts are exactly isolated vertices, and are not included. The previous universal bound and interval for Lambda are unchanged; these are stronger bounds on large and small minimal forts. E.g. any graph sequence with exponentially many forts at rate exceeding 1.8 must have exponentially many of intermediate sizes (between n/3 and 3n/5).

## Decoder proof

We use the row constraint 2x_v+sum_{w in N(v)}x_w != 1 and the scan and witness-completion lemma of [multiscale witness completion](multiscale-witness-completion-agent19.md), including the exact own-row accounting in [exact row costs](exact-row-cost-agent19.md). The completion stage independently seeds each remaining variable with probability p=1-b, then uniformly samples unassigned variables in minimum-width violated rows. For an eligible target F the lemma gives success probability at least b^(N-h) times the product of its selected-variable witness qualities, where N variables remain free, h of them in F. A selected vertex v uses the best retained good or bad quality among its original witnesses. The bad and good lower qualities for width d are

    B(d) = p+(b/d)*p/(p+b/(d+1))
    T_0 = p; T_{i+1} = p+b/d-(b/d)^2/(p+b/d+T_i)
    G(d) = T_6.

These are precisely valid lower bounds from the previous proof (the good recurrence is increasing to sqrt(p^2+2p*b/d)); their derivation does not assume that the scan's initial selected-variable weight equals b. They obey p<B<=G<=sqrt(p^2+2p*b/d), and G decreases with d, as in the preceding lemma.

Choose a separate 0<a<=1. For the potential of a particular target F, an unassigned vertex outside F costs b, whereas one inside F costs a until its last original witness is processed, and thereafter min(a,best retained quality). This is only an analysis potential; the decoder cannot see F and does not use this information. Row factors are lambda_F (own center free), lambda_B (own center excluded), and 1 (own center selected), with 0<lambda_B<=lambda_F<=1.

For a processed row with k free variables, c=1 if its center is free and c=0 if excluded, let t=1 or 2 be the number of free selections in a reveal (one for a row of known selected weight 1, two for weight 0). Let j be the number of free noncentral neighbors with unprocessed own row. Write z=1 if the center is selected in the reveal, z=0 otherwise, with 0<=z<=c; write i for the number of selected noncentral neighbors whose own row is unprocessed. There are L=binom(j,i)binom(k-c-j,t-z-i) choices of this type. For a compatible reveal the product of removed variable costs is at most b^(k-t)a^t. Of the j affected other row factors, i go from lambda_F to 1, and j-i go from lambda_F to lambda_B. Thus the exact sufficient reveal-cost allowance is

    W=b^(k-t)*a^t*(lambda_F/lambda_B)^(j-i)*lambda_F^i.

For a compatible skip the potential multiplier is bounded below by u=min(1,B(k-t+1)/a) in the asymmetric case t=2,z=1 (only the weight-two vertex can lose its final witness), and u=min(1,G(k-t+1)/a)^t otherwise. Any other row class has no witness loss and skips. These are the only changes from the previous accounting. In particular every compatible reveal removes at most the initial costs of its t selected and k-t excluded vertices even if their last witness was previously processed.

Let lambda=lambda_F for c=1 and lambda_B otherwise. For each row type choose sigma in [lambda,1] satisfying

    sigma + sum_types L*W*max(0,lambda-sigma*u) <= 1.       (1)

Give each actual reveal of that type probability W*max(0,lambda-sigma*u), and give skip all remaining probability. These probabilities depend only on observable scan state, not the target. For a target which matches a reveal, the skip and its matching reveal have total normalized backward potential multiplier at least (sigma*u+max(0,lambda-sigma*u))/lambda>=1. For any target matching no reveal, skip alone suffices because its multiplier is at least sigma/lambda. A row with selected center costs 1 and is skipped. At the end, the capped selected weights are no greater than the actual completion lower bound by the multiscale lemma. Backward induction proves that the decoder outputs every minimal fort F of size h>=2 with probability at least

    lambda_F^n * b^(n-h)*a^h.                              (2)

The probabilities of outputting distinct F are disjoint. Therefore for a<=b and h/n<=r/s, or a>=b and h/n>=r/s, every such target has probability at least (lambda_F*b^(1-r/s)*a^(r/s))^n, proving the claimed interval bounds when (1) holds and (C*lambda_F)^s*b^(s-r)*a^r>=1.

## Exact certificate

The [replay](../sims/fort-size-profile-agent19.py) verifies the eight rational choices (parameters scaled by 10000):

| I endpoint | b | a | lambda_F | lambda_B |
| --- | ---: | ---: | ---: | ---: |
| <=1/4 | 6550 | 4350 | 9700 | 9680 |
| <=1/3 | 6470 | 4397 | 9768 | 9750 |
| <=2/5 | 6098 | 4826 | 9780 | 9735 |
| >=1/2 | 5086 | 6198 | 9638 | 9585 |
| >=11/20 | 4878 | 6318 | 9730 | 9691 |
| >=3/5 | 4388 | 6986 | 9653 | 9590 |
| >=2/3 | 3746 | 7871 | 9537 | 9421 |
| >=3/4 | 3500 | 8410 | 9287 | 9101 |

For k<=20 the mass function in (1) is continuous piecewise linear; a minimum is attained at lambda, 1 or a breakpoint lambda/u in that interval. All 877 combinations per parameter set are checked with Python Fraction. For k>=21 set sigma=lambda and beta=b*lambda_F/lambda_B, M=max(1,a/b). For t<=2 each reveal cost W<=beta^k*M^t. Summing over at most binom(k,t) reveals, total mass is <=lambda*(1+binom(k,t)*beta^k*M^t). The ratios of successive terms for t=2 and t=1 are bounded by beta*22/20 and beta*22/21 respectively. Both are <=1 for all eight parameter sets, and the inequality holds at k=21 even using lambda_F in place of lambda. This is the entire infinite tail. The endpoint exponent comparisons are exact integer/rational comparisons, with no floating-point premises. Local execution passed all 7016 finite row cases, all tail and endpoint checks; the largest mass among all finite cases was <0.9996.

This generalizes the previous equal-selected/excluded potential and gives a parametrized entropy-profile bound, not a resolution of the original growth optimum. Independent mathematical review and external novelty assessment pending.
