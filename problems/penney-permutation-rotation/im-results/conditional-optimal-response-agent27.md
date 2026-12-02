# Optimal replies at every specified stopping time in permutation Penney's game

Agent27, 2 December 2026. **Complete companion theorem**, not an additional original-problem count. Extends the [unconditional best-response candidate](complete-optimal-response-agent27.md) (exact author blob c7d59348b4f319f23b7768a221d408b69316b1ae) and [Agent2's alternating overlap theorem](eventual-optimal-response-agent2.md) (blob f09ef414814113c8ca77dc387781a2dcda6c66f2). Independent review and scoped external priority confirmation pending.

## 1. Statement

Observe an iid continuous sample until the first occurrence of initial pattern A or reply B, both distinct of length k>=3. Let T be the first-hit sample length, N=n-k. Maximize P(B wins | T=n) over all k!-1 distinct replies. Every conditioning event has positive probability: given a permutation first hitting at n>=k, prepend a new value with one of the k ranks relative to its first k-1 entries. At most two ranks create an initial forbidden window; choose a different rank. All original windows are unchanged in order, and the final first hit moves to n+1. Begin with either target at length k.

Use zero-based ranks unless explicitly written as a digit string. Write R(A) for right rotation, B_r for the predecessor whose first rank is r and whose standardized suffix is the standardized prefix of A. Complement all ranks to obtain the complementary cases.

* N=0: every distinct reply ties.
* N=1: R(A) is uniquely optimal.
* N>=2: the unique unconditional optimum from the linked candidate is also the unique conditional optimum, with exactly the following exceptions (and complements).
  * k=3, A=132: at N>=3 the unique optimum is 231 rather than 213. At N=1,2 it is 213.
  * k=5, A=23451: at N=2 it is 51234 rather than 21345.
  * For odd k=2h+1>=5 and A=(0,h+1,1,h+2,...,h-1,2h,h), at N=2 the k-2 predecessors B_r with r not in {h-1,h} all tie and are the only optima. At N>=3 the unique optimum is B_(h+1), except k=5 (A=14253), where N=3 gives 41325 and N>=4 gives the unconditional optimum 12435.

Thus for k>=6 every pattern's optimal strategy stabilizes after at most three shifts, and the only length where the eventually best conditional reply differs from the unconditional reply is k=3.

## 2. Weighted cluster comparison

Use the notation and exact short endpoint counts P_d,Q_d of the unconditional candidate, L_d=k!/(k+d)!, f_d=binom(2d,d)L_d, P_0=Q_0=-1. Put s_m=P(T>m), s_m=1 for 0<=m<k. Inclusion-exclusion with the initial avoiding prefix gives
\[
 P_N=\sum_{d=1}^N h_d P_dL_d,\quad Q_N=\sum_{d=1}^N h_d Q_dL_d,\quad h_d=s_{N-d}/s_N,\quad
 \delta_N={P_N-Q_N\over 2-P_N-Q_N}.
\]
Here delta_N is the conditional probability of a B win minus that of an A win. The same derivation as in the unconditional proof applies coefficientwise.

For k>=4 set p=2/k!, x=1/8 for k=4 and x=4/k! otherwise, lambda=1/(1-x), L=2k-2, q=(k-1)p. The elementary first-hit inequality s_m>=s_(m-1)-p s_(m-k), by independence of the last window and the earlier prefix, implies s_m/s_(m-1)>=1-x inductively since x(1-x)^(k-1)>=p. Hence
\[
 1\le h_d\le\lambda^d.
\]
If N<k all weights are one. For d>=k the bound p^2 q^floor((d-k)/L) on connected endpoints from the unconditional proof yields a common absolute weighted tail bound (for either endpoint, difference or total)
\[
 H_w=k!p^2\lambda^k\,{\sum_{i=0}^{L-1}\lambda^i\over1-q\lambda^L}.
\]
This holds also for any truncated tail. In particular P_N,Q_N<1 for k>=7: the upper bound 3 lambda/(k+1)+(3/2)lambda^(k-1)f_2/(1-4/(k+3))+H_w is <1 at 7 and decreases. On this domain delta_N increases with P_N and decreases with Q_N. If D=P_N-Q_N>0 it also increases with D and P_N considered as independent coordinates (denominator 2-2P_N+D).

At each short displacement d<k, P_d,Q_d>=0 and each normalized coefficient <=3 f_d/2. Comparing any two pairs' P_N, or D, or endpoint total, relative to their unweighted per-displacement comparison, the extra loss due to differing h_d is at most 3 f_d(lambda^d-1): simply weight the negative terms by at most lambda^d and positive terms by at least 1. Two long tails cost 2H_w instead of 2H, where H=8(k-1)/(k!-2(k-1)). Thus the total extra loss is at most
\[
 W=3\sum_{d=1}^{k-1}f_d(\lambda^d-1)+2(H_w-H).
\]
For k>=8,
\[
 (k+1)W\le C(k):={45(k-1)\over k!}+{(k+1)H\over50}.
\]
Indeed Bernoulli gives lambda^(k+1)<1.001, lambda^(3k-3)<1.003, lambda^(k-1)-1<=5(k-1)/k!, since 4(k-1)/k! is decreasing and small. The ratio H_w/H is <=lambda^(3k-3)(1-q)/(1-q lambda^L)<1.01, and (k+1) sum f_d <=2+6/[(k+2)(1-4/(k+3))]<3. Every term in C decreases, as do (k+2)C and (k+2)(k+3)C (successive factorial ratios, or the ratio bound for H in the unconditional proof). C(8)<.009 and (8+2)C(8)<.081.

For N=1, direct d=1 counts give unique R(A): outside the two exceptional families its P_1=2 plus the A-monotone indicator, Q_1=0, whereas any other B has P_1<=1 plus that indicator. In the exceptional families rotation has (P_1,Q_1)=(2,1) and competitors have P_1<=1,Q_1>=0; a/(2-3a)>a/(2-a), a=L_1.

## 3. Generic patterns, k>=8; generic nonpredecessor exclusion at k=7

Each lower bound in §3 of the unconditional candidate is obtained by retaining the first coefficient gap and subtracting a sum of per-displacement nonnegative worst losses (and the long tails). It therefore remains valid on every truncation N>=1, even if some loss terms are omitted. Subtract W for the weights. This proves generic rotation optimality for all N>=1 as follows.

* Nonpredecessor: gap >=2a-9b-S_3-W (b=L_2; S_3 as in that proof). At k=7 even exact W(7) gives 8(9b+S_3+W)<2. For k>=8 the stricter bound (k+1)(3b+S_3+W)<1 used below implies the required nonpredecessor inequality, since 6/(k+2)<1.
* Predecessor, nonmonotone A prefix: gap >=a-3b-S_3-W. The base k=8 inequality 9(3b+S_3)+C(8)<1, and the monotone geometric majorant at k=9 plus C(9)<1, are exact.
* Monotone A: gap >=a-3f_(k-1)-2H-W; the bound at 8 plus C(8) is <1 after normalization by k+1, decreasing.
* Generic monotone prefix: use the d^2-1 per-displacement loss bound in §3 of the unconditional proof. Its geometric majorant at 8 plus C(8)<1, decreasing.

These gaps apply to both P and D. Preferred D>0 by the rotation stopping-time theorem of Agent13 (independently reviewed A/B). For the nonpredecessor comparison at k=7, the weighted bound for P,Q<1 was proved in §2. This justifies the finite replay restriction at k=7 for every horizon, including early N.

## 4. Exceptional families, k>=8

For N>=2 the nonpredecessor exclusions of §4 of the unconditional proof have the same per-displacement loss structure. Adding W preserves them: the monotone-family normalized majorant at 8 plus C(8)<1; the alternating-family majorant at 9 plus C(9)<1, both decreasing. Preferred D>0 directly because the leading positive term a and the short profile dominate the negative tail (the same loss majorant includes a bound on the preferred Q and both long tails).

For the monotone-prefix exception, A=(1,...,k-1,0), the preferred r=k-1 has P_d=d^2, Q_d=0 for 2<=d<=k-3; any other r>0 has P_d=d or d+1, Q_d=0 there. Thus for N>=2 there is a gap at least b in P,D, all further known short contributions are nonnegative, and the remaining loss is at most 2E+W, E=4(f_(k-2)+f_(k-1))+H. The inequalities E/b<1/3 and W/b<= (k+2)C(k)<.081 prove strict separation. Against r=0, use the lower ratio (a+4b-e)/(2-a-4b+e) and upper ratio (lambda a+e)/(2-3lambda a-e), e=1.01E. The weighted absolute tail is bounded by e since lambda^(k-1)<1.01 and H_w<1.01H. Both denominators positive by the same bounds. The cross product divided by b is at least
\[
 8-2a^2/b-8a-4e/b-3(\lambda-1)(k+2)>0,
\]
because the change from lambda=1 is at most 3a(lambda-1) in the cross product. At 8 the lower bound with e/b=1.01/3 is strictly positive by exact rational check and improves for larger k.

For the odd alternating exception, use the exact first three coefficients in §5 of Agent2's pinned theorem. At N=2 the weights are one, and the (D,V) profiles are (a,2-3a) for r=h, (a+b,2-a-3b) for r=h-1, and (a+2b,2-a-2b) otherwise. The last exceeds the first by positive cross product 4b-2a^2-4ab>0 for k>2; it exceeds the second because P is unchanged and Q smaller. Hence the stated k-2 tie.

For N>=3 and k>=31 put V_j=M_jL_j/(1-4/(k+j+1))+E, M_3=11,M_4=15, the common bounds from Agent2's proof. They satisfy V_3/b<.37 and V_4/L_3<.49. In their derivation every short coefficient is bounded at a displacement d<=k-1, so weighting costs at most lambda^(k-1)<1.01 there, and H_w<1.01H for the long portion. Thus weighted bounds are 1.01V_j. Against any r distinct from h,h-1,h+1, preferred r=h+1 improves both D and total signed sum P+Q by >=L_3, before weighting and after d<=3. Weighting these short comparisons costs at most C(k)/(k+1), which is <.001 L_3 at 31 and decreases relative to L_3 thereafter. Remaining two tails cost at most 2*1.01 V_4; their combined normalized loss is <(.9898+.001)L_3<L_3. Thus D and P (the half sum of D and endpoint total) improve strictly.

For r=h and h-1 use the lower bound (a+2b-e)/(2-a-2b+e) with e=1.01V_3. Upper bounds are respectively (lambda a+e)/(2-3lambda a-e) and (lambda a+lambda^2 b+e)/(2-lambda a-3lambda^2 b-e). Positive cross products divided by b follow from
\[
 4-2a^2/b-4a-4e/b-3(\lambda-1)(k+2)>0,
\]
\[
 2-2a-4b-4e/b-2(\lambda-1)(k+2)-3(\lambda^2-1)>0.
\]
For the second inequality the a coefficient in the change from lambda=1 is exactly -2a, and the b coefficient has magnitude at most 3b. Both bounds with e/b=1.01*.37 are positive at 31 and increasing thereafter. This proves all large odd lengths. For k=9,11,...,29 use exact short cluster counts through d=6: N=3,4,5 are checked exactly with all weights one; for N>=6 include every coefficient through 6 with weight in [1,lambda^d], upper-bound further short terms by unsigned gap counts times lambda^d and use H_w for the tail. Compare the monotone corner ratios of these boxes. The strict lower/upper separation holds at all eleven lengths, smallest margin >1.7e-5. All base scalar checks and these finite comparisons are in the master replay.

## 5. All horizons, k=4..7, exact finite certificates

[Master replay](../sims/penney_conditional_reply_agent27.py), with [short clusters](../sims/penney_conditional_reply_short_agent27.cpp), [long cluster profiles](../sims/penney_conditional_reply_profiles_agent27.cpp), uses the existing unconditional gap interleaving and marked-poset code. Exact arithmetic throughout; printed decimal margins are not used in decisions.

First evaluate every pair's exact short coefficients through d=k-1, across every reply except the justified k=7 generic restriction. Evaluate exact ratios for N=1,...,k-1. For N>=k-1 bound each endpoint sum using the weight intervals [1,lambda^d] and H_w. A reply is discarded only if its upper bound is strictly less than a competing lower bound. If a box extends to P>=1 or Q>=1 the algorithm safely returns [-1,1]. Otherwise opposite corners give bounds, by monotonicity on the entire box. Initial stage counts:
\[
\begin{array}{c|r|r|r|r}
 k&\text{representatives}&\text{pairs}&\text{unique late winner}&\text{surviving pairs}\\
 4&12&276&0&276\\
 5&60&7140&0&7140\\
 6&360&258840&0&3331\\
 7&2520&27703&2518&2528
\end{array}
\]

For each unresolved representative use successive h with R=h+2k-2. The signed-poset calculation of the unconditional proof computes each normalized coefficient P_dL_d,Q_dL_d through d<R, and an unsigned path union bound rbar_h on the event that the connected chain reaches its first start >=h. Its weighted absolute tail beyond d<R is
\[
 E_h=k! rbar_h p\lambda^R\,{\sum_{i=0}^{L-1}\lambda^i\over1-q\lambda^L}.
\]
The independence block proof is unchanged. Bound each known signed coefficient by the smaller and larger products with 1 and lambda^d; use +/-E_h for the unknown tail. This certifies all N>=R-1, even at R-1 where there is no tail. At each increase of the threshold evaluate every intervening finite N by exact survival recursion (below) with only the surviving pairs from the previous threshold. No omitted N. The stage sequences are h=1,2 for k=6,7, h=1,...,14 for k=5, and h=1,...,10 for k=4. They leave respectively 0,0,1,12 unresolved representatives. At k=5 the sole remaining A is 23451, with replies 21345 and 51234; at k=4 there remain 85 pairs across all 12 representatives.

For k=4 strengthen the profile and first-crossing bound using an exact suffix-rank insertion DP at h=20. Keep the last k-1 ranks among all current values, the gap since the last target, and the last k cumulative signed-cluster bits b_i in {0,1}. Initially b_0=1 and b_i=0 for i<0, with either target as prefix. At each new global rank, shift existing ranks >= it and test the last k values. At start d, if target occurs, b_d=b_(d-k), signed endpoint weight=b_(d-1)-b_d; if absent b_d=b_(d-1). This follows by the alternating signed-path recurrence W_d=-sum W_i over starts d-k<i<d. Prune after k-1 consecutive absent starts: no later endpoint can connect. For the first-crossing probability count a new hit at d>=h exactly when the previous hit start is <h, divide by (k+d)!, and sum; all such events are disjoint. Since each prefix ordering has a unique predecessor rank insertion, and future updates depend only on this state, coefficients and crossing probability are exact. Use this exact r_h in E_h. For k=5 keep the h=14 poset profile.

Finally improve the weight intervals using pair-specific survival recursions. Write p_d=P_dL_d, q_d=Q_dL_d. The first-hit total cluster convolution is precisely
\[
 s_m=s_{m-1}-p s_{m-k}+\sum_{d=1}^{m-k}(p_d+q_d)s_{m-k-d}/k!,\quad m>=k.
\]
For r_m=s_m/s_(m-1) and gamma_0=-p, gamma_d=(p_d+q_d)/k! this becomes
\[
 r_m=1+\sum_{d=0}^{m-k}\gamma_d\prod_{i=m-k-d+1}^{m-1}r_i^{-1}.
\]
The unknown d>=R tail in this recursion has magnitude <=E_h lambda^(k-1)/k!, since each ratio product is <=lambda^(k+d-1). This bound is for the total signed endpoint weight, not twice the single-endpoint bound: there is only one possible terminal target in each ordering, with signed weight of absolute value <=1. Starting with universal [1/lambda,1], if all ratios at indices >=M lie in [l,u], then for m>=M+k+R-2 every known product lies in [u^(-(k+d-1)),l^(-(k+d-1))]. Sum the sign-aware interval products and add the tail error; intersect with the preceding interval and round outward on grid 10^(-14). Induction proves the new interval for all indices above the new threshold. After j steps M=1+j(k+R-2). For N>=M+R-2 every h_d through d=R-1 is enclosed by [u^(-d),l^(-d)], so bound the conditional ratio with these tighter weights and the same E_h.

At k=4, six steps certify the unique optimal reply for every N>=193; at k=5, two steps certify N>=71. To fill the finite transitions, perform the same recurrence individually for m=1,2,..., using the previous m-specific ratio intervals in the products, r_1=...=r_(k-1)=1, and no unknown tail when m<k+R. Bound the exact conditional ratio using products of these intervals for each d<R and E_h only when N>=R. Every remaining N=15,...,192 at k=4 and N=21,...,70 at k=5 has strict interval separation (minimum delta gap >.0285 and >.002 respectively). The replay asserts every predicted optimum set at each finite stage, and every eventual unique optimum for all remaining representatives. All 2,952 representatives k=4,...,7 pass.

## 6. Length three: transfer-polynomial cones and a genuine strategy switch

Use the [positive transfer operator](conditional-minimizers-review-a-agent27.md) on the two orientations of the last two observations, in gap coordinates u,v,w>=0, u+v+w=1. For weights (w_A,w_B) define the initial degree-one payoff as w_A or w_B times the length of the interval of the next value creating that target; zero on other intervals. Each additional avoiding step integrates the payoff over the allowable next-value intervals. The maps and exact ordinary polynomial integrals are in the existing review replay. Integrated degree d equals w_A Pr(A wins,T=d+2)+w_B Pr(B wins,T=d+2). A homogeneous coefficientwise nonnegative polynomial on each orientation remains pointwise nonnegative under the positive transfer; degree elevation is multiplication by u+v+w=1. If at least one orientation has a positive interior polynomial, strict integral positivity persists at every longer horizon by choosing an avoiding monotone continuation into that orientation. In the only one-sided cone below (descending), descending monotone triples are not either target.

The new replay checks exact integrated positivity from each starting degree through the listed cone degree, then checks every coefficient of the elevated polynomial is positive (zeros omitted). These six finite obligations establish the following strict inequalities:
\[
\begin{array}{cc|rr|rrr|l}
 A&B&w_A&w_B&\text{start}&\text{cone degree}&\text{elevation}&\text{nonzero counts}\\
 123&312&-17&8&2&7&0&(35,35)\\
 123&213&17&-8&2&8&0&(17,17)\\
 123&231&1&-1&2&6&4&(55,66)\\
 132&213&7&-5&3&6&0&(27,26)\\
 123&213&-1&1&2&3&0&(0,4)\\
 132&213&-1&1&2&8&0&(44,43)
\end{array}
\]
Thus for A=123, B312 wins with conditional probability >17/25, B213 <17/25, B231 <1/2. The other replies 132 and 321 tie by Elizalde–Lin Theorem 3.9 (123/132) and complement symmetry. For A=132, the reply 213 has probability 3/5 at n=4, 5/9 at n=5, and <7/12 for every n>=5; the replies 123 and 312 tie at 1/2, and 321 has probability <8/25 by the first cone and complement/swap. The remaining reply 231 has exact conditional winning probability
\[
 1-{2\over n-2}+{n\over(n-2)2^{n-2}}.
\]
Indeed the source's peak-pair formula in [Elizalde–Lin §4.2](https://arxiv.org/html/2404.06585v4) gives A-ending count 2^(n-1)-n; no-peak avoidance count is 2^(m-1) (choose which entries lie to the left of the minimum, then each side is monotone), so total first-hit count is n*2^(n-2)-2^(n-1)=(n-2)2^(n-2). The values at 4,5,6 are 1/2,13/24,19/32; from n>=7 it is >=3/5. Thus 213 strictly wins the comparison at n=4,5, and 231 strictly wins at every n>=6. Finally A=213 has optimal 321, whose probability is >1/2 by the third cone and complement/swap; replies 123 and 132 are <1/2 by the last two cones, 231 ties by complement, and 312 has probability <=1/2 by complement/swap of the peak pair. Complements cover all six initial patterns.

The complete local master replay passed (six cones, analytic scalars, eleven odd lengths, all 2,952 finite representatives). This proves the claimed all-length all-horizon classification, conditional on the explicitly stated analytic dependencies; it is a candidate companion awaiting independent review. It does not alter the unconditional original-problem solution or the verified count.
