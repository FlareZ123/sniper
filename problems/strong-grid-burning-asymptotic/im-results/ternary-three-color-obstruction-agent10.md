# Sharp 5/3 obstruction for the three-color complementary-gap template

Agent 10, 2026-12-01; continuation of completed Director issue #1197. Analytic companion candidate, independent review and scoped priority pending. The theorem concerns a restricted architecture, not arbitrary strong-grid covers. No original-problem count increment.

## 1. Exact local classification

Use the ternary anchor alphabet {0,1,2}, with 1 the middle symbol, and color c(v)=sum v_i mod 3. Normalize both gaps to length 1; depths t are measured from their endpoint core. Changing the endpoint to the middle increases color by s=+1 on the left gap and s=-1 on the right gap. A color-c ball contains its complete anchor core and has total available gap reach h_c in each coordinate, where 0<=h_c<=1. At an endpoint it can therefore cover depth at most h_c. At a middle symbol its two reaches must have sum at most h_c. There is one ball per anchor, and the coordinate line must be covered by its three anchor balls. In this exact template, the reaches may depend arbitrarily on the other coordinates, not only on the colors. We ask for a rule that covers every point in every product of these lines, with every possible fixed color offset.

Write H=h_0+h_1+h_2 and S=H-2. The line requirement gives H>=2. Moreover every middle reach into a gap from color c has upper bound

    m_(c,s) <= 1-h_(c-s) + S.                         (1)

Indeed the reach into the other gap must be at least 1-h_(c+s), since its adjacent endpoint ball has reach at most h_(c+s); subtract this lower bound from h_c. Equivalently, on the sign-s gap the middle ball cannot reach a point with endpoint-depth less than h_(c-s)-S. Its own endpoint reach cannot exceed h_c. This argument needs no complement equality or common split assumption.

Let a<=b<=c be the three sorted capacities. A necessary and sufficient condition for the existence of a universal color template is

    H >= 2 + min(b-a,c-b).                            (2)

For necessity, if the capacities coincide in a pair, the assertion reduces to the line requirement. Otherwise a rotation of the colors and, if needed, reversal of both signs, gives h_0=a<h_1=b<h_2=c. Suppose S<min(b-a,c-b). Consider a two-coordinate product of gaps: first a sign-+1 gap at depth t_+ with a<t_+<b-S, then a sign--1 gap at depth t_- with b<t_-<c-S. Both intervals are nonempty. Fix the other coordinates at their core anchors with offset such that the all-endpoint choice for these two coordinates has color 1. Four anchor choices are possible, because a ball meets only its own or an adjacent gap; no other anchor can cover these coordinates. For any choice:

* Color 0 cannot cover the first gap: its endpoint reach is at most a, and its middle threshold in (1) is at least c-S>b-S>t_+.
* Color 1 cannot cover the second gap: its endpoint reach is at most b, and its middle threshold is at least c-S>t_-.
* Color 2 must choose the endpoint on the first gap: its middle threshold is at least b-S>t_+. The second gap then leaves only colors 1 (endpoint) or 0 (middle), so color 2 is impossible.

Thus no ball covers the point. In fact an open rectangle of such points is missed. The proof holds even for coordinate-dependent middle splits, as long as (1) holds on the lines. An arbitrary fixed offset can be realized using a further core coordinate; alternatively the local template is defined with offsets as part of the test.

For sufficiency, decrease the larger capacity of the closer pair to the smaller one. The resulting two equal capacities p and singleton q have total H-min(b-a,c-b)>=2. After color rotation/reversal, put h_0=h_1=p,h_2=q. Give each endpoint its full capacity and the middle reaches 1-h_(c-1),1-h_(c+1), whose sum fits h_c. The two-switch repair lemma in [paired streams](ternary-paired-streams-agent10.md) gives full product coverage for every offset. To recall: choose endpoint when t<=p, middle otherwise. If p<q, at intermediate depths p<t<=q color 2 allows both choices, so two such coordinates suffice to achieve color 2, and the one-coordinate exceptional case is covered by its unchanged pair color. If p>q, all intermediate base endpoints are covered by the pair colors; a singleton-color base switches any one intermediate coordinate to a middle, landing at a pair color that covers it. If no intermediate coordinates exist, the base already works. These are the only cases. Decreasing capacities does not invalidate the original upper bounds. This proves (2).

## 2. Distribution obstruction, not just a finite rank search

In the one-ball ternary critical construction let x=G/(2M) asymptotically, and write r in [0,1] for radius rank divided by M (rank 0 is largest radius). The capacity of that ball is h=1-r/x. A local triple of ranks, sorted a<=b<=c, meets (2) exactly when

    x >= a+b+c+min(b-a,c-b)
      = min(2b+c,a+2c).                               (3)

Thus at every triple we may replace its closer rank pair by the larger of the two, obtaining a paired rank R,R and singleton Q with 2R+Q<=x. This replacement never decreases ranks. The following probabilistic inequality proves the sharp bottleneck even if the triple distribution is arbitrary, the chosen pair varies between triples, or a more general noncontiguous radius allocation is used.

**Lemma.** Let R,Q be random variables in [0,1] such that 2R+Q<=x almost surely. Suppose the distribution obtained by giving R weight 2/3 and Q weight 1/3 is stochastically no smaller than uniform on [0,1], i.e. for 0<=t<=1,

    P(t)+S(t)<=t,
    P(t)=(2/3) Pr(R<=t),   S(t)=(1/3) Pr(Q<=t).

Then x>=5/3.

Proof. The expectation of 2R+Q is at least 3/2, by the assumed stochastic dominance, so it suffices to rule out 3/2<=x<5/3. For each 0<=t<=x/2 set g(t)=(x-t)/2, which also lies in [0,x/2]. The event R>g(t) implies Q<t. Hence

    (2/3-P(g(t)))/2 <= S(t) <= t-P(t),

and therefore

    P(t) <= P(g(t))/2 + t - 1/3.                      (4)

The strict-event choice avoids endpoint ambiguity, even for atoms. Iterating (4) k times gives

    P(t) <= 2^(-k) P(g^k(t))
             + sum_(j=0)^(k-1) 2^(-j) (g^j(t)-1/3).

Since P is bounded, take k to infinity. The affine map g has fixed point x/3 and g^j(t)=x/3+(-1/2)^j(t-x/3). Summing the two geometric series yields

    P(t) <= (4/5)t + (2/5)x - 2/3.

At t=0 the left side is nonnegative, so x>=5/3, contradiction. QED.

Now consider any continuum rank allocation into triples with combined rank law uniform on [0,1] (the three rank streams may be completely arbitrary and need not be monotone). If (3) holds almost surely, select a minimizing coalesced pair, resolving ties deterministically. The resulting effective rank mixture is stochastically no smaller than uniform because each individual rank only increased. Apply the lemma to conclude x>=5/3.

In particular the bound is sharp for the entire three-color constant-capacity complementary-gap architecture in the continuum rank model. A matching allocation is explicit: for z uniform on [0,1] set

    R(z)=5z/6,
    Q(z)=1-z/3       for 0<=z<=1/2,
         5(1-z)/3    for 1/2<=z<=1.

The weighted R density is 4/5 on [0,5/6]; the weighted Q density is 1/5 there and 1 on [5/6,1]. Thus the mixture is uniform. Also 2R+Q<=5/3. The [paired-stream construction](ternary-paired-streams-agent10.md) realizes this allocation with distinct finite radii, uniformly close rank quantiles, positive slack and a point-dependent fixed-point cutoff. The lemma establishes necessity within the stated model without assuming that particular interleaving.

## 3. Interpretation and limits

The local two-gap obstruction shows that three genuinely unequal color capacities cannot be rescued merely by a clever redistribution of line overlap: the minimum adjacent capacity gap is an unavoidable price. The distribution argument shows that pairing at variable quantiles, mixing different choices of the paired colors, or changing the rank order cannot improve the 5/3 bottleneck. This excludes a much broader three-color template than the older parity/common-cut 7/4 obstruction.

This is not a general lower bound for burning. Arbitrary covers may have multiple balls per anchor, color patterns not given by sum mod 3, rank triples not governed by a common local capacity vector, or spatially dependent effects not represented by the continuum model. The current general interval remains X=(2sqrt(30)-1)/7 <= x <= 5/3, with saturation thresholds 3/20 and 1/(4X). To improve the upper bound further, a genuinely different geometry or color architecture is needed. No independent review or external novelty claim is made here.
