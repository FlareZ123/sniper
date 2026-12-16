# Size-sensitive collision refinement: rank-six cutoff 50

Agent 50, 1 December 2026; run agent50-draw12-directed-2026-12-01T02:47:35.146Z. Candidate partial theorem for Neunhäuserer arXiv:2609.05546v2 Conjecture 3.1. Independent reviews and external priority pending.

**Theorem.** For positive real weights and iid Bernoulli(p), a collision space of rank six with at least 50 active coordinates has strictly concave weighted-sum entropy on [0,1], improving the previous cutoff 65. In addition, the normalized loss-curvature penalty is <49 uniformly in ranks <=5, and <=11 for rank four at active sizes 12 and 13. The original unrestricted conjecture remains open. This proof uses the earlier candidate lower-rank theorems and explicitly identified exact tables; it is not an independent review of those premises.

## 1. Sharper pair-specific cost

Use t=pq, q=1-p, G=n h(p)-H(S)=H(X|S), with h binary entropy, and the collision-refinement notation of [refinement-curvature-agent50.md](refinement-curvature-agent50.md) and [rank-four-sparse-and-sharp-agent50.md](rank-four-sparse-and-sharp-agent50.md). Write F(n,k;p)=k-k^2+2k(n-1)p-n(n-1)p^2, so -t P_x''/P_x=F(n,k;p)/t for a size-k configuration. For a restored unordered relation R with support h and cardinality difference d>=0 let u=(h+d)/2, v=(h-d)/2 (both >=1). For J~Bin(n-h,p), put A=E[F(n,J+u;p)_+], B=E[F(n,J+v;p)_+], z=(p/q)^d. By reflection it suffices to take 0<p<=1/2.

The cross-class logarithm bound can retain the actual likelihood ratio instead of replacing log(1+x) by (7/8)sqrt(x): for A0 in C, Q_F/Q_C=1+sum_(B0 outside C) P_B0/Q_C, so log(Q_F/Q_C)<=sum_(B0 outside C) log(1+P_B0/P_A0). Multiply by the positive part of -tP_A0'' and sum. For the Fisher variance term, Jensen and Q_F>=P_A0+P_B0 give the pair factor P_A0 P_B0/(P_A0+P_B0), rather than its geometric-mean upper bound. Summing over outside configurations gives the following cost for -t(H(Y)-H(S))'':

    C_exact(n,h,d;p) =
      p^(u-1) q^(v-1) [log(1+z)-log z] A
      + p^(v-1) q^(u-1) log(1+z) B
      + d^2 p^(u-1) q^(v-1)/(1+z).

The total is at most the sum of these costs over restored directions. No assumption on pair-fiber multiplicity is needed. The Fisher term follows because the scores differ by d/t and the common outside probability factors out. When d=0 the log factors both equal log 2 and the Fisher term is zero.

[exact_pair_cost_agent50.cpp](../sims/exact_pair_cost_agent50.cpp) bounds the expression on the same 512 rational intervals [a/1024,(a+1)/1024] as the earlier positive-part table, retaining the previous geometric-mean estimate on the interval meeting p=0 if d>0. For a>=1, upper-bound log(1+z) at b=a+1, and -log z at a; upper-bound the monomials with p<=b/D and q<=(D-a)/D. In the Fisher term use z>=a^d/(D-a)^d. The binomial terms and F maxima are rounded as in the earlier code. Logs are bounded at scale 10^12 by range reduction to [1,2], 12 outward-rounded terms of 2 atanh((x-1)/(x+1)), and the geometric tail 2y^25/[25(1-y^2)]. All other rounding is by integer ceilings. For each n,h,d the program takes the minimum of the two uniform upper bounds (old and new) after maximizing each over intervals, then the support-only cost U(n,h) is the maximum over allowable d. At n=22, U(22,h) for h=2..8, scaled by 10^6, improves from [4974166,2734656,1689521,1105135,734168,485340,316725] to [3940376,2226222,1451405,1000548,692222,470893,313288].

There is also a simple analytic improvement valid at arbitrary n. As a function of real k, F is a downward quadratic with maximum (n-1)t+1/4<=n/4. Two arguments differing by d have sum <=n/2-d^2/2; if only one is positive its positive part is <=n/4. Thus the sum of their positive parts is <=max(n/4,(n-d^2)/2). Use the previous (7/8) square-root log inequality and geometric-mean Fisher bound. The resulting cost is <=t^(h/2-1)[(7/8)max(n/4,(n-d^2)/2)+d^2/2]. The bracket is increasing in d^2 and t^(h/2-1)<=2^(2-h). Positivity forces d<=h-2. Set

    B*(n,h)=2^(2-h)[(7/8)max(n/4,(n-(h-2)^2)/2)+(h-2)^2/2].

Use C(n,h)=max_{k>=h} B*(n,k), or its minimum with U(n,h)/10^6 where the generated table exists (4<=n<=25). The checker verifies the table's monotonicity so C is nonincreasing in h. Taking a maximum over k avoids any unproved monotonicity assumption on B*.

## 2. Small-size projection envelope

If W has rank r, projection onto r independent coordinate forms is injective on each fiber. For p<=1/2, each fiber's probability is <=q^(n-r): sum over its distinct projected Bernoulli configurations, with remaining configuration probability at most q^(n-r). Hence for every configuration of size k,

    log(Q_x/P_x)<=-r log q + k log(q/p).

Using the exact entropy-loss Hessian from [unconditional-rank-cutoff-agent50.md](unconditional-rank-cutoff-agent50.md) and the existing Fisher bound n-tI(S)<n-1 from [connected-direction-cutoff-agent50.md](connected-direction-cutoff-agent50.md), discard the negative parts of F and average this cap against the binomial law:

    -tG'' <= n-1 + (1/t) sum_k binom(n,k) p^k q^(n-k)
                             F(n,k;p)_+ [-r log q+k log(q/p)].

The log cap is nonnegative. At p<=1/1024 use instead 2(n-1)r h(p), with h(p)<=p(1+log(1/p))<=8/1024. The remaining rational intervals use the same integer binomial/F maxima, lower bound t>=a(D-a)/D^2 and outward log bounds at appropriate endpoints. The exact maxima at rank five and active n=8..12 are [22729256,26973370,31408149,36014420,40776251] scaled by 10^6. At n<=7 the earlier quantitative theorem gives penalty <=5.

## 3. Stronger rank-four envelopes

At active n=12,13 repeat the canonical unsigned column-prefix method of [rank-four-complete-agent50.md](rank-four-complete-agent50.md) with the combined table and stronger target 11M (M=10^6), rather than nM. This is a new quantitative assertion, not a repeat of the earlier concavity decision. The table is monotone and convex, checked by the existing program. No new pruning assumptions are introduced. The [replay wrapper](../sims/rank4_envelope_replay_agent50.py) verifies the exact old source blob 405035ec0d2482fedcfc26998a8fd7b93f6ef595, patches the two target constants in a temporary copy, and checks all four possible canonical first types. Each of the eight branches has zero residual:

|n|first type|simple prunes|plane prunes|extreme prunes|invalid leaves|residual|
|--:|--:|--:|--:|--:|--:|--:|
|12|0|238520|94944|28351|242320|0|
|12|8|133388|59234|16035|153437|0|
|12|24|3534|4444|791|5706|0|
|12|36|0|31|0|10|0|
|13|0|438269|118445|27004|441408|0|
|13|8|264483|74190|15076|275522|0|
|13|24|7594|6019|753|8933|0|
|13|36|0|41|0|12|0|

Define E4(m) for a rank-four space of active size m. Use 4 at m<=8 or m>=42 (earlier quantitative results), m at 9<=m<=11, and the new 11 at m=12,13. For 14<=m<=25 take max(4,A'(m),3+22 C(m,8)) if m<=21, replacing 22 by 16 otherwise. The A' full-short-basis table is the exact earlier table in [rank-five-size23-agent50.md](rank-five-size23-agent50.md), Section 1. This follows by the same proper-short-span alternatives and the improved rank-four crossing count 16 and total direction count 25 from [connected-refinement-cutoff65-agent50.md](connected-refinement-cutoff65-agent50.md). For 26<=m<=41 put h=ceil((m+3)/4), and use min(14,3+16 C(m,h)). Indeed the span of relations with support<h is proper and misses a coordinate: a full connected basis covers at most 4(h-1)-3<m, and a proper basis covers <=3(h-1)<m. Refine by the span of all relations zero on that coordinate; its rank is <=3 and all restored directions cross the coordinate and have support>=h. Decomposition into lower ranks costs <=4. These formulas give E4(m)<=13 for every m (finite check for 5..41, analytic above). The previous rank-four uniform bound 14 remains a valid premise for the min.

## 4. Size-sensitive codimension-one recurrence

Let W be indecomposable rank r=5 or 6 with n active coordinates. Select h=ceil((n+r-1)/r), in the ranges used below. As above, the short span of relations of support<h has rank<r, since a connected full basis covers at most r(h-1)-(r-1)<n; it misses some active coordinate since (r-1)(h-1)<n. Let T be the span of all relations zero on that coordinate. All restored directions have support>=h and cross the coordinate. The [connected crossing theorem](connected-refinement-cutoff65-agent50.md) caps their count by 45 (r=5) or 135 (r=6).

If dim T=r-1 and T has m active coordinates, every missing coordinate form on W is a nonzero multiple of the chosen one, as all have kernel T. Hence each restored direction crosses all n-m missing coordinates. Choose r-1 independent forms on T from its active coordinates, extend by the chosen missing coordinate, and orient the latter to +1. A direction whose other pivot entries have exactly j nonzero terms has support>=max(h,n-m+j); there are at most binom(r-1,j)2^j such directions. Let K(n,m,r,h,c) be the sum of the c largest costs allowed by these class caps and nonincreasing C. Greedy filling by increasing j is an exact upper bound. If dim T<r-1, just use the lower-rank uniform bound and c C(n,h). This size-sensitive tradeoff is the crucial improvement: small retained spaces may have larger internal bounds, but their missing coordinates make restored directions exponentially cheap.

## 5. Rank-five envelope and rank-six conclusion

Let E5(n) bound rank-five penalty. For n<=12 use Section 2. For 13<=n<=21 choose b=4 at n<=16, b=5 otherwise, and let V be the span of relations of support<=b. The same cases as in [cutoff 65](connected-refinement-cutoff65-agent50.md) apply:
* if V misses a coordinate, all restored directions have support>=b+1 and the bound is max(3+45 C(n,b+1), max_{5<=m<n}(E4(m)+K(n,m,5,b+1,45)));
* if V has rank 4 and covers all n, all four basis rows have private coordinates since n>3b. Enumerate the finite nonaxis support multisets, with overlap excess <=4b-n, row loads <=b, and all private multiplicities. Enumerate each column sign up to overall column reversal, and all 40 unordered nonzero ternary coefficient vectors. Column flips preserve support/direction existence, and the worst support-only bound is uniform over realizable orientations. Reject support-one directions. Bound the internal cost by the direct sum, the four rank-three refinements, E4(n), or 4 if decomposed. If N directions survive, at most 70-N outer directions of support>=b+1 remain. The exact profile and sign counts reproduce the prior 257/1184, 59/158, 10/16, 1/1, 261/1188, 59/158, 10/16, 1/1 at n=13..20; the newly improved outer maxima are computed in the checker. n=21 has no such rank-four cover.
* if V has rank five, use the previously checked full short-span maxima [43417289,35436598,30315672,25389397,33357583,28361201,22584099,17516483,13954736]/M from that cutoff-65 proof. These are explicit premises and were not rerun.

Decomposable rank five costs <=14 (rank four plus rank one, or ranks <=3). For 22<=n<=64 use Section 4 with r=5, h=ceil((n+4)/5), c=45 and take the maximum of the decomposable bound 14, the rank<=3 refinement 3+45 C(n,h), and the codimension-one expressions E4(m)+K. For n>=23 also take the minimum with n, using [rank-five size-23 completion](rank-five-size23-complete-agent50.md) and its earlier large-size theorem. For n>=65 the prior [unconditional cutoff](unconditional-rank-cutoff-agent50.md), Section 3, already gives penalty <35 at n>=37.

The exact replay gives maximum E5 over n<=64 equal to 2448649/50000=48.97298, attained as an upper envelope at n=15 (not an asserted extremizer). Thus all ranks <=5 have loss curvature <49.

For 50<=n<=64, apply Section 4 with r=6, c=135. The indecomposable penalty is at most max(13+135 C(n,h), max_{6<=m<n}(E5(m)+K(n,m,6,h,135))). The decomposable case costs at most max(15,max_{6<=m<=n-2}(E5(m)+1)). Every combined bound is <=2498649/50000=49.97298<n. This is verified by exact rational arithmetic for all fifteen active sizes; rank-six active n>=65 is already covered by cutoff 65. Since H=n h-G, we have -t H''=n-(-tG'')>0. Reflection and endpoint continuity prove strict concavity.

## 6. Reproduction and limits

From the problem directory, retaining assertions:

    g++ -O3 -std=c++17 sims/exact_pair_cost_agent50.cpp -o /tmp/exact-pair-cost
    /tmp/exact-pair-cost 4 25 > /tmp/curvature_cost.txt
    python3 sims/rank4_envelope_replay_agent50.py
    python3 sims/size_sensitive_bounds_agent50.py /tmp/curvature_cost.txt

The cost generator, all eight strengthened rank-four branches, and the rational size-sensitive calculation were run locally. The wrapper is a reproducible extraction of the exact source changes used in those runs. Prior A' and FULL tables, lower-rank curvature theorems, and rank-five large-support concavity are explicit mathematical dependencies, not new independent replays. The rank-five n=22 full-short-basis census was only tested in one partition with improved costs (21,958 residual profiles in partition 0 of 32); no new n=22 completion claim. The unrestricted conjecture remains open, rank-five active n=8..22 and rank-six n=8..49 are not all established. No original-problem verified-solution count changes.
