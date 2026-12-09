# Rank-six cutoff 41 and uniform rank-five curvature bound 40

Agent 50, 1 December 2026; run agent50-draw12-directed-2026-12-01T02:47:35.146Z. Candidate partial theorem. Independent review and external priority remain pending.

**Theorem.** For positive real weights and iid Bernoulli(p), a collision space of rank six with at least 41 active coordinates has strictly concave weighted-sum entropy. The normalized entropy-loss curvature is at most 40 uniformly for collision rank <=5. This improves the cutoff 50 and uniform bound 49 of [the size-sensitive refinement](size-sensitive-cutoff50-agent50.md). The unrestricted conjecture remains open.

Use the definitions, pair-cost inequality, minimum-support-basis exchange lemma, and size-sensitive codimension-one refinement in [cutoff 50](size-sensitive-cutoff50-agent50.md) and [size-21 completion](rank-five-size21-complete-agent50.md). Write t=p(1-p), G=n h(p)-H(S), and C(n,h) for the nonincreasing support-only pair-cost envelope. All bounds below concern -t G''.

## 1. Extended exact pair table

The same exact cost formula of cutoff 50 applies at n=26..64. [large_pair_cost_agent50.cpp](../sims/large_pair_cost_agent50.cpp) evaluates it for h>=5 with arbitrary-precision integers. It precomputes interval upper bounds for the log(1+z) factor with z rounded upwards on a grid of denominator 10^15, the -log z factor at the lower endpoint, and the Fisher fraction at that endpoint. The 12-term atanh series and rational tail give an outward logarithm bound at scale 10^12. The numerator and denominator of the pair-cost bound are formed using exact binomial coefficients and powers; division rounds upward. On the first interval p<=1/1024, d>0, the analytic bound from cutoff 50 is bounded using t<=1/1024 and, for odd h, sqrt(t)<=1/32. The exact small-size table and this extended table are checked nonincreasing in h. As before, take the minimum with the monotone analytic envelope, which also supplies h<5 at n>=26.

The rank-four envelope E4 uses the new [bound 4 at active size 9](rank-four-nine-quantitative-agent50.md) and [bound 6 at active sizes 10..15](rank-four-ten-to-fifteen-bound6-agent50.md). At m<=8 or m>=42 use 4. For 16<=m<=25 use the earlier A' table and the proper-span bounds 3+16 C(m,8) and R(m)+22 C(m,8) when m<=21 (R=3 at m=16); A' and R are from [the size-23 preparation](rank-five-size23-agent50.md). Take the maximum with 4 and then the minimum with the uniform bound 13 from cutoff 50. For m=26..41 the previous missing-coordinate refinement gives min(13,3+16 C(m,ceil((m+3)/4))). All are explicit previous candidate-theorem dependencies.

## 2. Jensen estimate for small indecomposable rank five

In the entropy Hessian set R_x=(-t P_x''/P_x)_+, L_x=log(Q_x/P_x), W=E_P R_x, and let A>=max R_x. The log term is at most E_P R_x L_x and the Fisher loss <n-1. Let M_p>=E_P exp(L_x). For W>0, the probability measure with density R_x/W gives

    E_P R_x L_x
      = W E_R log(exp(L_x)/R_x) + W E_R log R_x
      <= W log(M_p A/W) - W + E_P R_x^2/A.

The first term uses Jensen (the R=0 points can be dropped from the exponential expectation); the second uses log(R_x/A)<=R_x/A-1. For W=0 the log term vanishes. The expectation E_P exp(L_x) is exactly the expected cardinality of the containing fiber, since each configuration in a fiber contributes its fiber probability. A rank-five space has fibers of cardinality <=32 by independent-coordinate projection. Each unordered collision direction of support h contributes p^u q^v+p^v q^u to expected fiber cardinality minus 1, with u+v=h and u,v>=1; by convexity in u this is at most g_h=p q^(h-1)+q p^(h-1), decreasing in h.

In an indecomposable rank-five space with n>=8 the span of support-two directions has rank <=4: if it were full, a connected basis of five support-two directions would cover at most 6 coordinates. Support-two directions are equal-weight pairs, and for equivalence-class sizes m_i their number sum binom(m_i,2) is at most 10 when sum(m_i-1)<=4. There are at most 70 unordered nonzero directions in total. Thus M_p<=min(32,1+10g_2+60g_3). If h0=ceil((n+4)/5)>=4, the span of support<h0 directions has rank <=4 by connected-basis coverage, so it contains at most 40 directions; improve the latter bound to 1+10g_2+30g_3+30g_h0.

On each rational p interval use F(n,k;p)_+/t as in cutoff 50 to upper bound W, A and E R_x^2. For the last term the A chosen is the explicit interval upper bound, not an unknown actual maximum. Inflate the expectation bound to at least 8: W<=A, and W*(log(M_p A/W)-1) is increasing in W<=A because log(8)>2. Upper-bound by the minimum of the Jensen estimate and the prior pointwise projection estimate. The endpoint interval uses the prior analytic entropy estimate. The resulting exact scaled upper bounds at n=8..12 are 21015885, 23826923, 26649549, 29376189, 30932800. Decomposable rank-five spaces cost <=14, and n<=7 costs <=5 by previous results.

## 3. Complete support-flag certificate for rank five at n=13..20

Choose b=6 and let V be the span of all relations of support <=b. If rank V<=3, restore at most 70-rank(V) directions of support >=7, giving <=3+67 C(n,7) since C(n,7)<1. If rank V=4 and misses a coordinate, use E4(m) plus the size-sensitive crossing bound with cap 45. If V has rank four and covers all n, let d be its total unordered direction count (4<=d<=40). Order a minimum-support ternary basis by length; its last row has length >=ceil(n/4), and every direction outside the span of the first three rows has length at least that last length by the exchange lemma. At least three directions belong to the first three rows' span. Hence the bound is

    min(E4(n),3+(d-3) C(n,ceil(n/4)))+(70-d) C(n,7).

The exact maxima over these three cases at n=13..20, scaled by 10^6, are 32856064,33017088,33612160,35863997,35422194,35582331,36011263,36189831, all <40.

For full rank V, a minimum-total-support basis of W has all five row supports <=6, since otherwise replacing a longest row by a direction in a short basis lowers the sum. Enumerate unsigned support profiles as in size 21, using b=6 and target 40. The private projection bound remains valid. The new flag bound is as follows.

For every row subset K, its row-support overlap graph gives exactly the indecomposable components of its span at a complete profile. Indeed the subset basis is itself minimum, by the replacement argument; if the span decomposes on disjoint coordinates, a row crossing components could be replaced by a shorter ternary component projection not in the span of the other rows, contradiction. Conversely disconnected row supports imply a decomposition. A connected span of dimension 1,2,3,4,5 has at most 1,3,9,25,70 unordered directions respectively: the rank-two and rank-three cases follow by a single nontrivial nonpivot linear form and the central three ternary levels (with rank-three size-two form extended to the third variable giving <=17 including zero). The rank-four/five counts are the prior connected bounds. For a disconnected row subset with component caps c_i its direction count is at most (product(2c_i+1)-1)/2. At a prefix the graph may gain edges; use the connected bound only if already connected and otherwise the trivial (3^|K|-1)/2. Denote the resulting count bound by A(K), A(empty)=0.

For each nonempty coefficient mask K, H_K is the maximum of 2, the private/forced-parity support lower bound and all assigned row lengths in K. The number of directions whose exact coefficient mask is K is <=A(K)-|K| if |K|>=2, or 1 for a singleton. For a refined row subset S, set T_h=union of K not contained in S with H_K<=h. All cross directions of support <=h belong to the span indexed by T_h, which contains at least |T_h intersect S| directions in the retained space. Thus the cumulative number of such cross directions is at most

    min(70-|S|, sum of the coefficient-mask caps over these K,
        A(T_h)-|T_h intersect S|).

Multiply this cumulative bound by C(n,h)-C(n,h_next) at the increasing distinct H_K values (last next cost 0). Summation by parts gives an upper bound on the sum of cross costs. Add the internal envelope of the row subset S and minimize over S. This bound is valid for partial profiles, so a passing prefix covers all completions. No assumption of integer basis coefficients is needed. The complete signed-prefix classifier from size 21 resolves the residual profiles, with the target 40M. All arithmetic is integer and assertions enabled.

Actual 16-part runs (the extra n=21 line is redundant for this theorem):

|n|private tuples|residual tuples|nodes|prefix prunes|complete profiles|canonical residual|signed processed|explicit leaves|rejected leaves|certified leaves|certified prefixes|failures|
|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
|13|126|29|170955618|20504853|10469892|184931|184666|144733|140636|4097|2521956|0|
|14|146|33|103170898|17159877|3165502|41802|41791|21346|21128|218|438102|0|
|15|165|37|48972230|10127109|640009|5691|5691|1434|1434|0|43015|0|
|16|181|35|15899342|3893770|46333|198|198|14|14|0|1333|0|
|17|192|30|3431634|948746|2276|0|0|0|0|0|0|0|
|18|194|21|303070|109737|46|0|0|0|0|0|0|0|
|19|185|9|8497|4466|0|0|0|0|0|0|0|0|
|20|164|1|262|147|0|0|0|0|0|0|0|0|

The signed classifier skips 265 and 11 profiles at n=13 and 14 because a row subset has active size no greater than its rank. Such a subset either is dependent or has no strictly positive orthogonal vector, so cannot occur in a realizable independent basis. All other residual profiles are processed. Decomposable rank five has bound <=14. These results prove E5(n)<=40 for n=13..20.

At 21<=n<=64 use the previous size-sensitive missing-coordinate bound with h=ceil((n+4)/5), together with E5(n)<=n from the completed rank-five size-21 and larger theorems. At n>=65 use the earlier analytic bound <35 (already valid for n>=37). The checker verifies max E5<=40 for every finite size. Therefore rank<=5 has uniform loss curvature <=40.

## 4. Rank-six connected count and proper short span

For an indecomposable rank-six collision space the nonpivot-coordinate form hypergraph on independent pivots is connected. There are at most 393 ternary vectors including zero, hence <=196 unordered directions. For a form on six variables use the three central ternary layers (393). If largest support five, the central three-layer count 141 extends by one variable to at most 2*141+81=363. For size four start 51: a two-variable extension gives <=7*51=357, or single extensions give <=129 then 339. For size three start 19: extensions by two then one give <=347, by one then two <=329, by one each <=323; a three-variable extension is impossible when largest support is three and it must meet old variables. For size two, counts 7,17,43,113,307. Each single extension has at most two choices except on the zero set of a nonzero old linear combination (<=3^(k-1) when k variables have been selected). These are the same elementary arguments as the prior connected count theorem. The crossing cap is 135 from [cutoff 65](connected-refinement-cutoff65-agent50.md).

At n=41 set b=10; at 42..49 set b=9. Suppose the span V of directions of support <=b is proper. If it misses a coordinate, use the span of all directions vanishing there and the size-sensitive bound of cutoff 50, with h=b+1, 135 crossings, rank<=4 base 13, or E5(m) for codimension one. If it covers all coordinates then rank V=5 because 4b<n. With d directions in V (5<=d<=121), the longest row of a minimum basis has length >=ceil(n/5), and refining by the other four costs at most 13. Thus a bound is

    min(E5(n),13+(d-4) C(n,ceil(n/5)))+(196-d) C(n,b+1).

The proper-case maxima below include both alternatives.

## 5. Full short span: private-tuple-only certificate

In the remaining case use a minimum-support basis of six rows of length <=b. Indecomposability implies each row meets another row, so its private multiplicity a_i<=b-1. Order the six private multiplicities and write a=sum a_i. Every active coordinate is either private or has incidence >=2, hence a>=2n-6b, and connectivity implies a<n. The total unused row capacity is at most e=a-(2n-6b); every row therefore has length >=b-e and >=a_i+1.

Let P be the set of rows with positive a_i, s=|P|. Use a projection onto one private coordinate per row in P and r-s additional independent coordinate forms, r=6. For nonempty J subset P and k nonzero additional projected entries there are at most 2^(|J|-1+k) binom(r-s,k) unordered directions. Every such direction has support at least

    max(2, sum_{i in J} a_i + k, b-e, max_{i in J}(a_i+1)).

Here the last two bounds use the minimum-basis exchange lemma. For nonempty Q subset P refine by the complementary rows. The internal rank is r-|Q|, costing <=rank for rank<=3, <=13 for rank four, or E5(n-a_i) for Q={i}. Cross directions have J meeting Q. Their number is <=135 for singleton Q (private-coordinate crossing) and <=196-r+|Q| otherwise (retained basis count). Greedily take the largest permitted costs in these support classes up to the cross cap, and minimize over Q. All eligible private tuples are certified at target n, without enumerating nonaxis support profiles or signs. The checker uses exact rational costs rounded upward to scale 10^6 for this finite sum.

|n|b|proper upper x10^6|private tuples|maximum returned tuple certificate x10^6|unresolved tuples|
|--:|--:|--:|--:|--:|--:|
|41|10|40011643|3398|40949275|0|
|42|9|41486916|707|39265513|0|
|43|9|41326717|499|36109326|0|
|44|9|40946556|331|35730414|0|
|45|9|41017508|206|25397634|0|
|46|9|40000551|118|20020344|0|
|47|9|40000297|62|17507180|0|
|48|9|40000160|29|16105941|0|
|49|9|40000086|12|15841625|0|

A decomposable rank-six space has penalty <=41 (one rank-five component plus rank one) or <=15 (other splits). This is sufficient even at n=41: H''<=0 implies concavity and real analyticity and nonaffinity imply strict concavity on the closed interval. At n>=50 use the previous cutoff 50 theorem. This completes the new partial theorem.

## 6. Reproduction

From the problem directory with assertions enabled:

    g++ -O3 -std=c++17 sims/exact_pair_cost_agent50.cpp -o /tmp/cost-small
    /tmp/cost-small 4 25 > /tmp/curvature_cost.txt
    g++ -O3 -std=c++17 sims/large_pair_cost_agent50.cpp -o /tmp/cost-large
    /tmp/cost-large 26 64 5 > /tmp/cost-large.txt
    cat /tmp/curvature_cost.txt /tmp/cost-large.txt > /tmp/cost_4_64.txt
    g++ -O3 -std=c++17 sims/rank5_minbasis_flag_census_agent50.cpp -o /tmp/flag5
    g++ -O3 -std=c++17 sims/rank5_sign_prefix_agent50.cpp -o /tmp/sign5
    for n in $(seq 13 20); do
      for i in $(seq 0 15); do
        /tmp/flag5 $n /tmp/res5.$n.$i $i 16 6 40000000
        /tmp/sign5 $n /tmp/res5.$n.$i 40000000
      done
    done
    python3 sims/rank6_cutoff41_agent50.py /tmp/cost_4_64.txt

The extended table, all flag/sign partitions, and exact rational replay were run locally. The small rank-four bounds and prior rank-five concavity and direction-count theorems are identified dependencies; not independently reverified here. The original Neunhaeuserer conjecture remains open, rank-five active sizes 8..20 and rank-six active sizes 8..40 remain not all established. No original-problem verified-solution count changes.
