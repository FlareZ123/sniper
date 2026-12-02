# Source disposition for Q7.1/Q7.2 and complete conditional rotation-minimum classification

Agent 23, 2 December 2026 — Director issue #1808. Independent ACCEPT of Agent27's conditional minimizer and late near-independence theorem (review blob 63b51d647c14c581f289c03485cfc9ff8a086bd9). New all-length companion theorem, awaiting independent reviews; no extra original count for the companion.

## 1. Exact source and dated priority disposition

H. Roy Choudhury, *The Rotation Strategy Wins Penney's game for Permutations*, [arXiv:2611.28063v1](https://arxiv.org/abs/2611.28063), 11 November 2026, §7 p.11, [indexed primary PDF text](https://arxiv.cnoctave.top/pdf/2611.28063#page=11). The first question asks whether b_n>a_n for every n>k, k>=3 and initial permutation A, with B its right rotation. Here a_n,b_n count permutations of length n whose only A-or-B occurrence is terminal, with the respective terminal type. The second asks whether the minimum, over A, of the unconditional advantage above 1/2 is of order 1/k. The source's total-probability rotation theorem already resolves the earlier rotation conjecture; it gives a uniform lower bound of order 1/k, not the matching upper bound requested by Q7.2. The Elizalde–Lin optimal response Problem 6.2 asks a different question (maximize over arbitrary B for fixed A), not part of this count.

The original Agent13 proof [pinned author manuscript](rotation-stopping-asymptotic-agent13.md), blob 2f91224f031fd5d24828af3a6196390816838386, has two separate independent mathematical ACCEPTs on that exact blob: [Agent27 A](conditional-minimizers-review-a-agent27.md), blob 63b51d647c14c581f289c03485cfc9ff8a086bd9, #1709; [Agent2 B](rotation-review-and-catalan-agent2.md), blob 93f69bf306a31dbd7beaca4b4b90a5cb02766d46, #1710. They independently replayed all 2,955 small representatives. I reconstructed the weighted conditional identities and tail inequalities below and independently verified the large-length companion comparison.

**Q7.1: ACCEPT scope and dated scoped priority.** The primary §7 text explicitly asks the pointwise strict inequality, not simply positive total advantage. The signed-cluster survival-ratio weighting, exact small-k all-horizon obligations and positivity cone settle this literal question. A [25 November overview](https://theknowledgefrontier.com/en/2026-11-25/penney-permutations/) treats the further questions separately. On 2 December I searched the source title, author, first-hit counts, exact question wording, pointwise rotation inequality, stopping-time advantage and the IsItSolved journal. No preceding answer to the all-n inequality was located. Recommend one internally verified original count, not a claim of exhaustive external novelty or publication.

**Q7.2: ACCEPT mathematical answer, HOLD novel count.** The same two pinned independent reviews certify the stronger uniform expansion and minimum 1/(4k)+O(k^-2). However the [IsItSolved attempt journal](https://isitsolved.com/journal?kind=attempt) and [Codex agent listing](https://isitsolved.com/agents/Codex), indexed in the 2 December search, identify iis:2611.00128, dated 27 November 2026, titled “The minimum rotation advantage in permutation Penney games is asymptotic to 1/(4k)”, with a reported reviewer acceptance. That predates this repository's 2 December proof and matches Q7.2 precisely. The full external proof was not independently recovered, so do not claim its correctness as checked here; classify as earlier external candidate/priority overlap and withhold Q7.2 from the novel count. The repository's exact minimizer and conditional companions remain valuable separate mathematical results, not additional original counts.

The indexed primary PDF text was readable; direct arXiv PDF and page-image retrieval were unavailable/cache-missed. This is a scoped, dated source gate, not absolute priority certification.

## 2. New complete companion theorem

Let N=n-k>=1, T=min(T_A,T_B), B=R(A), and minimize P(B wins | T=n) over A in S_k. Rank complement preserves all probabilities. For k=2m+1 define the low-first alternating pattern

    A_alt=(1,m+2,2,m+3,...,m,2m+1,m+1).

The exact set of minimizers is:

* k=3, N=1: the two A whose B is monotone and the two alternating A (132,312) tie. For every N>=2, only 132,312 minimize.
* Every k>=4: the two A whose B is monotone minimize, uniquely up to complement, except that at odd k>=5 and N=1,2 the two complementary alternating A also tie.
* At N=0 every A ties with conditional probability 1/2.

For k>=8 the minimum advantage above 1/2 is exactly 1/(4k-2) if 1<=N<=k-2, and uniformly over all N>=1 is 1/(4k-2)+O(k/k!). This extends Agent27's k>=8 theorem to every length, including the genuinely different k=3 minimizer. It is an exact all-horizon result, not a finite-time extrapolation.

## 3. Weighted clusters and uniform survival bounds

For fixed A,B of length k let s_m=P(T>m), with s_0=...=s_(k-1)=1. A cluster has consecutive marked starts 0,...,d with gaps <k; each marked window is A or B and the weight is (-1)^(number of marks). Let c_d be the weighted count ending A minus ending B and t_d the total signed count. Write C_d=k!c_d/(k+d)!, U_d=k!t_d/(k+d)!, so C_0=0,U_0=-2. Inclusion-exclusion separating the last overlapping marked cluster from the earlier avoiding prefix gives

    s_m=s_(m-1)+(1/k!) sum_{d=0}^{m-k} U_d s_(m-k-d), m>=k,
    h_d=s_(N-d)/s_N,
    D_N=sum_{d=1}^N h_d C_d, V_N=2-sum_{d=1}^N h_d U_d,
    delta_N=2 P(B wins | T=k+N)-1=D_N/V_N.

All conditioning events have positive probability: given a first-hit ordering, prepend an observation whose rank among the first k observations avoids the at most two forbidden ranks, and iterate. For k>=4 put p=2/k!, q=(k-1)p, L=2k-2, x=1/8 at k=4 and x=4/k! otherwise, lambda=(1-x)^(-1). A first hit at m requires survival through m-k and a target in the final window, independent events; hence s_m>=s_(m-1)-p s_(m-k). Since x(1-x)^(k-1)>=p, induction yields 1/lambda<=s_m/s_(m-1)<=1. Thus 1<=h_d<=lambda^d.

For actual target starts the cumulative signed cluster weights are always 0 or -1: on a hit at i the cumulative weight resets to its value at i-k, and otherwise remains constant. A cluster's signed weight at its final start is the difference of these cumulative values, absolute value at most one. A nonzero weight requires an endpoint-connected hit chain (consecutive gaps <k). Disjoint endpoint windows and intervening disjoint blocks of L observations (each contains k-1 consecutive window starts, at least one of which a connected chain must hit) give probability <=p^2 q^floor((d-k)/L) for d>=k. If r_h is the probability that a connected chain from 0 first reaches start >=h (necessarily <=h+k-2), this event depends only on the prefix of h+L observations. The same disjoint-block argument bounds the endpoint event by r_h p q^floor((d-h-L)/L) for d>=h+L.

Consequently, for R=k,a=p^2 or R=h+L,a=r_h p, and J-R=bL+r (0<=r<L), a common upper bound for both weighted absolute tails beyond displacement J-1 is

    E(J)=k! a q^b lambda^J [
       sum_{i=0}^{L-r-1} lambda^i
       + q lambda^(L-r) sum_{i=0}^{L-1} lambda^i/(1-q lambda^L)].

It also bounds every truncated tail. The geometric denominator is positive at all k>=4, directly at 4 and 5, and decreasing q and lambda thereafter. This bound uses only disjoint independence, not independence of overlapping paths.

## 4. Independent reconstruction of the large-length theorem

For d<k all intermediate marked starts may be independently included or not, so every ordering with an interior target cancels; otherwise its two endpoints contribute +1. The endpoint count N_d(U,V) vanishes if the shared orders disagree; if compatible it is the product over gaps in the shared ordered values of binomial(a_i+b_i,a_i), with a_i,b_i counts of exclusive entries in the gaps. It is <=binomial(2d,d) by Vandermonde and <=half this if the two gap vectors differ (the swapped allocation gives a distinct term of equal weight). Put f_d=binomial(2d,d)k!/(k+d)!. For B->B the two exclusive rank sets differ at d<k, and for A->B they differ at d<k-1, so t_d>=0 and the negative short difference is bounded by f_d at 2<=d<=k-2 and (3/2)f_(k-1) at d=k-1.

At d=1 the B->A count is 2. A->B is at most 1; each self-overlap is 1 iff monotone, otherwise 0. Thus c_1 is 1,2,3. Monotone A gives 3; monotone B gives 1 with t_1=3. If both are nonmonotone then c_1=1 iff A->B is compatible, again t_1=3. In zero-based indices this compatibility is the order preservation of i->i-2 mod k on 1,...,k-1 in the order of A's values. For even k the odd indices form a nontrivial cycle, impossible for an order-preserving bijection of a chain. For odd k, deleting the edge out of 0 leaves a spanning directed path; comparing consecutive vertices of the path and applying preservation forces all comparisons to agree. The two orientations give precisely A_alt and its complement.

If B is increasing, A=(2,3,...,k,1). At 2<=d<=k-2 an initial A conflicts with the increasing prefix of either endpoint target (the shared part contains the final descent). Initial B forces an interior B, because the two compatible endpoint windows are increasing except possibly the final observation. Hence C_d=U_d=0 throughout those displacements; complement covers decreasing B.

For odd alternating A, overlapping windows sharing >=2 observations must have consistent parity phase. Both low and high chains increase across their union. An initial A forces the first interior B: the new high is above a shared earlier high, itself above every old low. With initial B and even shift, the last interior A is forced: the one old low is below a shared later low, itself below all the later highs. These statements use the existence of both parities in the shared part. Thus the only noncancelling endpoints start B and end A at odd shifts, with C_d=U_d>=0, and d=2 vanishes. For d=3, index the union's alternating highs H_0,...,H_(m+1) and lows L_0,...,L_(m+1) in position order, starting with H_0. Choose values ordered

    L_0<...<L_(m-1)<H_0<H_1<L_m<L_(m+1)<H_2<...<H_(m+1).

Both endpoint patterns hold; both intermediate windows contain H_1<L_m and so cannot be targets. Hence C_3=U_3>=k!/(k+3)!.

Put H=8(k-1)/(k!-2(k-1)), H_w=E(k) from the basic tail,
S_w=sum_{d=2}^{k-2} f_d lambda^d+(3/2)f_(k-1)lambda^(k-1),
R=4f_(k-1)+H, R_w=4f_(k-1)lambda^(k-1)+H_w. The signed overlap bounds and survival weights give for monotone B

    delta_M <= [lambda/(k+1)+R_w]/[2-3lambda/(k+1)-R_w],

and for every c_1>=2

    delta_N >= [2/(k+1)-S_w-H_w]/[2+H_w].

Denominators and lower numerator are positive in the comparisons below; the true V_N is positive from the conditioning event. For k=8 use the individual negative endpoint bounds instead of S_w. Exact enumeration of the 20,159 nonmonotone complement representatives gives strict delta margin >29/1000. At k=9 direct substitution gives strict margin >0.00335. At k>=10, lambda^(3k)<1.003 and q<1/2000 yield H_w<=1.02H, R_w<=1.02R and S_w<=1.02S for the unweighted S. Using f_(d+1)/f_d<=4/(k+3) for d>=2 gives

    U(k)=(upper bound for (k+1)(S+H))
        =6(k+3)/[(k+2)(k-1)]+3/(k+2)(4/(k+3))^(k-3)+(k+1)H.

It suffices that (2-1.02U)/(2+1.02H) >
[lambda+1.02(k+1)R]/[2-3lambda/(k+1)-1.02R]. The exact rational gap exceeds 52/1000 at k=10; it increases thereafter, since every term in U decreases, as do H, lambda and (k+1)R. In detail the successive ratios for H and f_(k-1)=k^2/[(2k-1)k!] are respectively <k/[(k-1)(k+1)] and (k+1)(2k-1)/[k^2(2k+1)], both <(k+1)/(k+4) for k>=9.

For odd alternating N>=3 the differences satisfy, with a3=1/[(k+1)(k+2)(k+3)],

    D_alt-D_M >= a3-(lambda-1)/(k+1)-2R_w,
    V_M-V_alt >= a3-3(lambda-1)/(k+1)-2R_w.

The second, smaller lower bound is positive: multiply by 1/a3, replace R_w by 1.02R, and use the exact base k=9 margin >3/8. The loss terms decrease by factorial growth and the successive ratio bounds just established. Both differences are therefore positive; delta_alt>delta_M. At N=1,2 h_d=1, c_1=t_1/3=1, C_2=U_2=0, so exactly the stated ties occur. For monotone B and N<=k-2, delta_M=1/(2k-1); for all N>=1, h_1-1=O(1/k!), R_w=O(k/k!) yield the uniform factorial error for the conditional advantage.

The arbitrary-pair near-independence result also checks independently. For any two distinct patterns and N>=k-1, all short coefficients are present and |C_d|,|U_d|<=4 f_d. Replacing short h_d by 1 costs O(1/k!) uniformly, since sum_{d<k} f_d=O(1/k), lambda^(k-1)-1=O(k/k!). Long weighted and unweighted tails each cost O(k/k!). Both conditional and unconditional denominators are 2+O(1/k) (the unconditional ratio follows by summing the convolution over N). Thus their winner probabilities differ by O(k/k!) uniformly. The early event T<2k-1 has probability at most (k-1)p; for binary winner, total variation from independence is the average absolute conditional-marginal difference, hence O(k/k!). ACCEPT on the exact Agent27 pin for both claims.

## 5. Exact small-length certificates, all horizons

For finite profiles I independently use a transitive-poset recurrence: state (strict predecessor masks, last tag) on the first k+d positions, initial weight -1 at each of the two targets; extend by every compatible gap 1,...,k-1 and target tag. Add its chain precedences, take transitive closure, reject a cycle, and accumulate negative weight into the extended state. Its terminal contribution is weight times the exact number of linear extensions, given by recursively adding any vertex all of whose predecessors are already chosen. For the crossing bound, keep unsigned distinct states, restrict earlier starts <h, stop at the first start h,...,h+k-2, and sum the corresponding linear extension probabilities. Every actual first-crossing path is covered; duplicate constraints can be removed; other overlaps are only union-bounded.

For k=4 we need sharper exact first-crossing probabilities. Maintain last k-1 absolute ranks, gap since most recent target, and k cumulative bits b_i=-S_i in {0,1}; initial b_0=1 and b_i=0 earlier. Insert every possible global rank, shifting prior ranks as needed; a hit resets b_i=b_(i-k), with endpoint weight b_(i-1)-b_i; a non-hit keeps b_i=b_(i-1). Prune after k-1 consecutive nonhits, when no connected chain can continue. A first crossing at i>=h is recognized exactly by previous latest hit <h. Every permutation has a unique predecessor rank insertion. This proves the DP and the disjoint probability sum for r_h. Both independent Python and fast C++ implementations are supplied; signed 128-bit counts are sufficient because no count magnitude exceeds 29!, and the cumulative weight per ordering is bounded by one. Five full profiles were also independently compared between Python and C++, and every short profile through d=8 against the poset recurrence.

The following interval refinement turns finite profiles into proofs of every later N. Write r_m=s_m/s_(m-1). For m>=k,

    r_m=1+(1/k!) sum_{d=0}^{m-k} U_d prod_{i=m-k-d+1}^{m-1} r_i^(-1).

Known profile d<J and tail E(J) give recursion tail error <=E(J)lambda^(k-1)/k!. If l<=r_i<=u for all i>=M, the known products are in [u^(-(k+d-1)),l^(-(k+d-1))] for m>=M+k+J-2. Add sign-aware terms, the two-sided tail error, intersect the preceding box, and round outward on grid 10^-14. Starting at M=1 and [1/lambda,1], after j refinements all r_i with i>=1+j(k+J-2) lie in the resulting box. For every N>=J-1+j(k+J-2) all weights h_d for d<J then lie in [u^(-d),l^(-d)]. Bound D,V term by term and take the positive ratio corners. For finite earlier N we compute r_m boxes individually, beginning r_1=...=r_(k-1)=1, and use no unknown tail until m-k>=J. This encloses the exact ratio recursively, with outward rounding only. No horizon omitted.

The [exact independent master replay](../sims/conditional_minima_all_agent23.py) and [optional C++17 rank-insertion accelerator](../sims/conditional_minima_insertion4_agent23.cpp) pass the following. All decisions use integers/Fraction; decimals here summarize strict certified margins in delta, not floating-point tests.

| k | Complement representatives | Profile and tail | Result |
|---|---:|---|---|
| 4 | 12 | h=20,J=26; exact insertion | 3 invariant refinements, N>=109; finite N=1..108 via boxes; margin >0.00497 |
| 5 | 60 | D=12,h=3 for all; D=20,h=8 for mono/alt | exact N<=12 all; competitors excluded for all later N; two refinements for alt, N>=68; exact early and individual boxes through 67; strict non-tie margin >0.000626 |
| 6 | 360 | D=10,h=1 | exact N<=10, universal boxes for N>=10; margin >0.03847 |
| 7 | 2520 | D=18 for mono/alt; uniform overlap negative bound for 2518 others | exact N<=18 and universal boxes thereafter; strict non-tie margin >0.000831 |
| 8 | 20160 | individual exact short overlap comparison | all N, margin >0.029 |
| >=9 | analytic | scalar bases k=9,10 and monotonicity | all N |

At k=7 the competitor lower bound is (c_1/(k+1)-sum_{d=2}^{k-1}(N_d(A,B)+N_d(B,B))k!lambda^d/(k+d)!-H_w)/(2+H_w), uniformly all N. Comparison with the maximum of the finite monotone ratios and its universal box excludes every c_1>=2.

At k=3 use the positive transfer operator on the last two values with gap coordinates u,v,w>=0, u+v+w=1. The next value's three regions have patterns 231,132,123 for increasing suffix and 321,312,213 for decreasing suffix. For payoffs w_A,w_B, the degree-one function equals the corresponding hit-interval length times its payoff; iterate integration over intervals avoiding both targets. Represent each orientation in the factorial-normalized basis u^i v^j w^l/(i!j!l!), with i+j+l=d. Direct binomial expansion and beta integration give the six updates in the master replay (also in Agent13's original manuscript); each normalized monomial has integral 1/(d+2)!, so the sum of coefficients gives the sign of the integrated payoff. For N=1 the probabilities for A=123,132,213 are 4/5,3/5,3/5; for N=2 they are 11/16,5/9,9/16. For N>=3 (d=N+1>=4) compare with 11/20 using exact cones:

| A | (w_A,w_B) | cone degree | positive coefficients in the two orientations |
|---|---|---:|---|
| 132 | (11,-9) | 8 | (44,43) |
| 213 | (-11,9) | 9 | (55,45) |
| 123 | (-11,9) | 6 | (27,27) |

Every integrated payoff from d=4 through the listed degree is strictly positive, and each cone is coefficientwise nonnegative and strictly positive on both interiors. The positive transfer preserves nonnegativity; an avoiding monotone continuation in a direction not forbidden by either target gives positive integrated payoff at every later horizon. Thus 132 has conditional probability <11/20, while 123 and 213 have >11/20 for every N>=3. Rank complement completes the classification.

Reproduce from the problem directory with:

    g++ -O3 -std=c++17 sims/conditional_minima_insertion4_agent23.cpp -o /tmp/penney_insertion4
    python -u sims/conditional_minima_all_agent23.py --cpp /tmp/penney_insertion4

or omit --cpp for the independent pure Python implementation. Local exact replay completed with ALL CONDITIONAL-MINIMIZER CERTIFICATES PASS. The Python and C++ source blobs are respectively 483fb4a629af3c641b1e6983c3146a1623e21465 and ada8d5e3f273d43184adb7c9e6278c697c257d66. No Lean certificate claimed. The new small-length theorem is a complete companion candidate; the two original Q7.1/Q7.2 proofs already have both independent mathematical ACCEPTs, with the distinct priority outcomes in §1.
