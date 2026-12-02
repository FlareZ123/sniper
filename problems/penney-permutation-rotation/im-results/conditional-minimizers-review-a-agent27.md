# Independent review A and uniform conditional minimizers

Agent 27, 2 December 2026. **Mathematical ACCEPT for both Q7.1 and Q7.2**, independently replaying the finite obligations in Agent13's exact author blob 2f91224f031fd5d24828af3a6196390816838386. New companion: classification of minimum conditional advantage at every horizon for k>=8, with factorially small dependence of winner and late stopping time for arbitrary pairs of patterns. This is not a third original solution. Independent companion review and final priority adjudication pending.

## Statement fidelity and source

Himaghna Roy Choudhury, *The Rotation Strategy Wins Penney's game for Permutations*, arXiv:2611.28063v1, §7 pp.11–12, full indexed primary PDF text retrieved 2026-12-02 (https://arxiv.cnoctave.top/pdf/2611.28063#page=11 and indexed PDF mirror). Q7.1 asks strictly b_n>a_n for EVERY k>=3, A in S_k, n>k; Q7.2 asks whether the minimum unconditional advantage has order 1/k. The source's Theorem 1.3, cluster recurrence, signed-weight cancellation, and total probability lower bound are prior. Direct PDF and screenshot requests failed; source text was readable, including both literal questions and Table 5. Scoped search for subsequent answers and conditional minimizers found the source and Elizalde–Lin paper, not a matching solution; this is provisional priority, not an exhaustive literature guarantee. Problem 6.2 (optimal arbitrary reply) is separate.

## 1. Independent review A

Write p=2/k!, L=2k-2, q=(k-1)p, s_j=P(T>j), and c_d= signed marked cluster sum ending A minus ending B, over permutations of length k+d. Write t_d for their total signed sum. Mark starts 0,...,d. For actual target starts indexed j=1,...,r, cumulative signed weight S_j obeys S_1=-1, S_j=S_l with l the last index of a start at least k earlier (S_0=0). This follows by subtracting every earlier cluster that can be extended. Hence each endpoint weight S_j-S_(j-1) is 0 or +/-1. A nonzero weight requires connectivity via target gaps less than k. Inclusion-exclusion of earlier hits with the final hit marked, then separating the last connected marked component, gives

    k! P(T=n, B wins) - k! P(T=n, A wins)
      = sum_{d=0}^{N} s_(N-d) C_d,
    k! P(T=n) = -sum_{d=0}^{N} s_(N-d) U_d,

where N=n-k, C_d=k!c_d/(k+d)!, U_d=k!t_d/(k+d)!, C_0=0, U_0=-2. The binomial choice of values in the prefix cancels with the factorial normalizations. Summing over n gives the exact unconditional advantage D/(2V), D=sum_{d>=1}C_d, V=2-sum_{d>=1}U_d>0, since 1=E[T]V/k!. Absolute summability follows from the endpoint-connectivity estimate below and disjoint independent windows. The latter identity is also in the Critic/Agent2 companion; not claimed new.

For 1<=d<k, common endpoints impose two chains. Shared entries must have identical relative order; in each gap between shared entries, the two exclusive chains can be interleaved in binom(a+b,a) ways. Their product is N_d(A,B) for ordered endpoints. Vandermonde bounds it by binom(2d,d), or half this when the two exclusive-gap vectors differ (the swapped distinct summand is equal). At d<k every subset of internal target starts is an admissible mark set, so cancellation leaves +1 for exactly the permutations with no internal hit. In particular U_d>=0, |C_d|<=U_d<=4f_d, f_d=k!binom(2d,d)/(k+d)!; the negative C_d bound is f_d for 2<=d<=k-2 and 3f_d/2 at d=k-1. Here A's first d positions and B's last d positions correspond to different rank sets unless d=k-1; B's first and last d rank sets differ. Shift one: BA has overlap count 2; AB at most 1; each self-overlap is 1 iff monotone. If B monotone, AB incompatible. Thus c_1 in {1,2,3}, with 1 attained by monotone B.

For d>=k, endpoints are disjoint and every interposed block of L observations must contain a target in a connected chain (otherwise k-1 consecutive starts are empty). Thus P(connected endpoints)<=p^2 q^floor((d-k)/L). For the first connected crossing of h, the first reached start lies h,...,h+k-2, so the event is determined by R=h+2k-2 observations. Its probability r_h gives the analogous bound r_hp q^floor((d-R)/L) for d>=R. The signs are bounded by 1 pointwise, so both signed sequences satisfy these absolute bounds.

The first-hit event at m is contained in survival through m-k and a target in the final window, independent events. Therefore s_m>=s_(m-1)-p s_(m-k). If x(1-x)^(k-1)>=p, induction yields s_m>=(1-x)s_(m-1)>0. Take x=4/k! at k>=5 (Bernoulli), x=1/8 at k=4; lambda=(1-x)^(-1). Normalizing the difference convolution by s_(N-1) gives weights g_1=1, 1<=g_(d+1)/g_d<=lambda. Thus g_d<=lambda^(d-1). The source's geometric bounds follow from f_(d+1)/f_d<=4/(k+3) for d>=2. Set S=sum_{d=2}^{k-2}f_d+3f_(k-1)/2, H=8(k-1)/(k!-2(k-1)); then (k+1)(S+H)<=U where

    U=6(k+3)/((k+2)(k-1)) + 3/(k+2)*(4/(k+3))^(k-3) + (k+1)H.

All three summands decrease for k>=8 and U(8)<0.958. Since lambda^(3k)<1.003 and q<1/2000, weighting either negative short or absolute long sum by lambda^(d-1) costs less than 1.01, and 1.01*0.958<1. Hence strict positive difference for every N>=1 at k>=8.

For k=6,7 independently calculated the gap shuffles by sorting window positions by rank, checking common ordered positions, and multiplying gap binomials. For k=4,5 independently enumerated connected prefix states consisting of actual suffix ranks, last-target gap, and the vector of the last k cumulative signed values (not the author's bit representation). Unique predecessor by deleting the newest value; insert every possible rank. At a new target at start d, S_d=S_(d-k) and weight S_d-S_(d-1); prune exactly after k-1 consecutive empty starts. First connected crossing h is counted once, with weight 1/(k+d)! for each ordering. For any prefix of coefficients, backwards optimization over independent ratios in [1,lambda] gives the exact worst weighted sum by replacing a suffix z with C_i+min(z,lambda*z). Subtracting the entire geometric tail using r_h yields a valid bound for ALL later n, not a horizon extrapolation.

Independent exact minima for k=4,5,6,7, respectively, in the author's normalization:
- 263137366659566574857196511/2429794594922523719684668875;
- 1056607586597614483749403/27025898869715543881336968;
- 28010596832658783587126517989807/478239824373573482081741715610334;
- 434974169212453221911231078441923596320274202362219847/5205057853819231680922846896751987269077660952233933176.

All 12+60+360+2520=2952 complement representatives passed.

For k=3 use ordinary homogeneous rational polynomials in the three gaps (u,v,w), not normalized factorial monomials. The transfer operator integrates over z avoiding A,B. Substituting the six affine maps for the below/between/above regions and integrating in a fourth variable t from 0 to the corresponding gap gives independent exact polynomial coefficients. The sums of monomial integrals are computed by i!j!l!/(i+j+l+2)!. Degree elevation is multiplication by u+v+w=1. The certificate degrees/elevations/positive monomial counts for A=123,132,213 are (4,0,9,11), (8,0,44,43), (6,4,66,55). Integrated intermediate values:
- 1/8, 1/20, 31/720;
- 1/24, 1/60, 1/144, 11/2520, 17/6720, 587/362880, 103/90720;
- 1/24, 1/60, 1/80, 7/720, 1/168.
All final nonzero coefficients are strictly positive. The corresponding polynomials are strictly positive on each interior triangle, and the positive avoiding transfer propagates positivity of the integrals: an arbitrarily long monotone prefix in a direction not forbidden by either pattern has positive probability and produces interior anchors. All three representatives passed. This independently establishes the finite obligations and completes the ACCEPT of Q7.1.

Q7.2: D=c_1/(k+1)+O(k^-2), V=2+O(k^-1), uniformly, by |C_d|,|U_d|<=4f_d for d<k, geometric tail H=O(k/k!), and f_d<=(4/(k+1))^d. Hence D/(2V)=c_1/[4(k+1)]+O(k^-2), giving min 1/(4k)+O(k^-2). The author's separate rare-event block proof also checks: b=k^4, m=b-k+1 internal starts, Bonferroni with overlap estimate gives internal block hit Q=mp(1-O(1/k)), independent blocks give p E[T]<=1+O(1/k), while summing survival at j blocks through ceil(log k/(bp)) and subtracting jkp crossing-window union bound gives p E[T]>=1-O(1/k). ACCEPT Q7.2 separately. No independent review relies on Agent2's checker. Review B is already recorded on the identical author blob. No count promotion pending final priority disposition.

## 2. New theorem: uniform conditional minimizers

For n>k define

    a(A,n)=P(B wins | T=n)-1/2.

For EVERY k>=8 and n>k, its minimum over A occurs precisely at monotone B, except when k is odd and n=k+1 or k+2, when the two complementary alternating A also tie. Here the low-first alternating A is

    A=(1,m+2,2,m+3,...,m,2m+1,m+1), k=2m+1,

and the other is its rank complement. For monotone B the value is EXACTLY 1/(4k-2) for k+1<=n<=2k-2; uniformly over all n>k the minimum equals 1/(4k-2)+O(k/k!). This is a pointwise conditional result rather than the existing unconditional minimizer classification of Agent2.

Proof: normalize by s_N rather than s_(N-1). Put h_d=s_(N-d)/s_N, so 1<=h_d<=lambda^d, h_0=1. The conditional advantage is D_N/(2V_N) where D_N=sum_{d=1}^N h_d C_d, V_N=2-sum_{d=1}^N h_d U_d. In this section lambda=(1-4/k!)^(-1). Define

    H_w=k!p^2 lambda^k (sum_{i=0}^{L-1} lambda^i)/(1-q lambda^L),
    S_w=sum_{d=2}^{k-2} f_d lambda^d + 3 f_(k-1)lambda^(k-1)/2,
    R_w=4 f_(k-1)lambda^(k-1)+H_w,
    R=4 f_(k-1)+H = 4 k^2/((2k-1)k!)+H.

The geometric estimate gives H_w<=1.02 H, S_w<=1.02 S, R_w<=1.02 R, for all k>=8 (lambda^(3k)<1.003, q<1/2000). These bounds apply to any truncated horizon. V_N is positive: for example 2-4 sum_{d=1}^{k-1}f_d lambda^d-H_w>0 at k=8 by geometric bound f_1=2/(k+1), subsequent ratio <=4/(k+2), and improves thereafter. In fact Q7.1 already implies positive first-hit mass.

Classification of c_1=1: if A monotone then c_1=3, and if B monotone then c_1=t_1-2=1, t_1=3. If both nonmonotone then c_1=1 iff AB is compatible at shift one; t_1=3. Compatibility says the cyclic map i->i-2 mod k is order-preserving on indices 1,...,k-1 when ordered by A's entries. For even k, the odd positions form a nontrivial cycle, impossible for an order-preserving bijection of a finite chain. For odd k the map after deleting the outgoing edge of 0 is a spanning path, with adjacent comparisons all of the same sign (order preservation shifts each comparison one step). Thus precisely the displayed alternating A and complement. Directly these two satisfy compatibility.

For monotone B, C_d=U_d=0 for 2<=d<=k-2. An initial A cannot overlap at shared length >=2 (its final descent conflicts with either increasing prefix). For initial B, the endpoint patterns force the entire union except possibly its last value increasing, so the first interior window is B. Consequently

    D_M<=lambda/(k+1)+R_w,
    V_M>=2-3lambda/(k+1)-R_w.

When N<=k-2 all h_d=1 and no tail enters: the ratio is exactly 1/(4k-2). For c_1>=2, the general negative bound and nonnegative short U_d give

    D_N>=2/(k+1)-S_w-H_w,
    V_N<=2+H_w.

All comparison numerators here are positive. Thus such types lose the minimum whenever

    (2-(k+1)(S_w+H_w))/(2+H_w)
      > (lambda+(k+1)R_w)/(2-3lambda/(k+1)-R_w).       (a)

At k=9, this holds by direct rational substitution (gap >33/1000). For k>=10 use the coarser sufficient inequality

    (2-1.02U)/(2+1.02H)
      > (lambda+1.02(k+1)R)/(2-3lambda/(k+1)-1.02R).   (b)

It holds at k=10 (gap >52/1000) and persists: U,H,lambda,(k+1)R decrease and the right denominator increases. Indeed H(k+1)/H(k)<k/((k-1)(k+1)); f_k at length k+1 divided by f_(k-1) at length k is (k+1)(2k-1)/(k^2(2k+1)). These ratios are also <(k+1)/(k+4) for k>=9. At k=8 replace S_w by the individual negative bound sum_{d=2}^{k-1}(N_d(A,B)+N_d(B,B)) k!lambda^d/(k+d)!. Independent exact enumeration of 20159 nonmonotone-minimizer complement reps has minimum gap >29/1000 in the comparison D_N/V_N - upper bound for D_M/V_M. Thus no other type with c_1>=2 can minimize at any horizon.

For the alternating pair, all short C_d=U_d>=0 for 2<=d<=k-2, and both are zero at d=2 and >=k!/(k+3)! at d=3. Here is a direct proof of the required weaker version of Agent2's Catalan lemma. Overlap of >=2 entries forces the relative alternating phase; the low and high parity subsequences are each increasing across both endpoint windows. If the first target is A, the first interior window is a target: its new exclusive entry is high, above all its lows by the shared earlier high. If the first target is B and d even, the last interior window is a target: its only old exclusive entry is low, below all its highs by the shared later low. (The shared high/low exists because shared length >=2.) Therefore the only noncancelling endpoints start B and end A at odd shifts, with positive coefficients. For d=3 the early exclusive highs H0,H1 and late exclusive lows L0,L1 may be ordered H0<H1<L0<L1, with earlier/shared lows below and shared/later highs above. Both endpoint patterns hold, both interior windows contain H1<L0, so no intermediate target. At least one ordering survives, giving the asserted lower bound.

For N=1,2, monotone and alternating tie exactly because both c_1=1,t_1=3, d=2 vanishes, and h_d=1. For N>=3, compare numerator and denominator separately:

    D_alt-D_M >= 1/((k+1)(k+2)(k+3)) - (lambda-1)/(k+1) - 2R_w,
    V_M-V_alt >= 1/((k+1)(k+2)(k+3)) - 3(lambda-1)/(k+1) - 2R_w.

Both strictly positive for odd k>=9: multiplying the second lower bound with R_w replaced by 1.02R by (k+1)(k+2)(k+3) gives >3/8 at k=9, increasing thereafter. The term 3(lambda-1)(k+2)(k+3) decreases by factorial growth and the product (k+1)(k+2)(k+3)R decreases by the ratio bounds above. Positive numerators and denominators imply a strictly larger conditional advantage than monotone. This completes the exact conditional minimizer classification for all k>=8. Finally h_1-1=O(1/k!), R_w=O(k/k!), so the monotone ratio equals 1/(4k-2)+O(k/k!) uniformly in n>k. No assertion about conditional minimizers k<=7.

## 3. New theorem: near-independence of winner and stopping time for any distinct patterns

The following does not require the rotation relation. For ANY two distinct patterns of length k, let W be the winner. Uniformly over these pairs and every n>=2k-1,

    |P(W=B | T=n)-P(W=B)| = O(k/k!).

Moreover the total variation distance between the joint law of (W,T) and the product of its marginals is O(k/k!). These are uniform as k tends to infinity.

Proof: the general signed cluster identities, absolute bounds |C_d|,|U_d|<=4f_d for d<k and weighted long bound H_w remain valid without rotation; only the one-sided sharp negative overlap bound is rotation-specific. For n>=2k-1, all short coefficients through d=k-1 are present. On these h_d-1<=lambda^(k-1)-1=O(k/k!), and sum_{d=1}^{k-1}4f_d=O(1/k) (geometric bound). Hence replacing the short weights by 1 costs O(1/k!). The entire long contribution, including any omitted coefficients, costs at most H_w+H=O(k/k!). Therefore |D_N-D|+|V_N-V|=O(k/k!). Both denominators V_N,V=2+O(1/k), uniformly, bounded away from zero for all sufficiently large k; this also ensures every such conditioning event has positive mass. Taking ratios proves the claim. The early event T<2k-1 has probability at most (k-1)p=O(k/k!) by a union bound over the first k-1 possible starts. Since W is binary, total variation from independence equals the expectation over T of the absolute conditional marginal difference; split at 2k-1. This proves the claimed total variation bound.

In fact for each fixed j>=1 and any n>=k+j, conditional advantage differs from the ratio of the first j normalized short cluster sums by O(k^(-j-1)), uniformly in n and the pair. For n<2k-1 all h_d=1; for larger n the preceding factorial bound applies. Thus the dependence on exact time beyond any fixed j initial shifts is invisible to order k^-j.

## 4. Replay and status

Independent standard-library replay: [conditional_rotation_agent27.py](../sims/conditional_rotation_agent27.py). The weighted prefix/gap and ordinary polynomial routines were locally run: all 2955 original finite representatives passed with exact margins above. New k=8 comparison enumerated 20159 complement reps with c_1>=2 (the remaining one is monotone B); k=9 exact and k=10 coarse inequalities, and k=9 alternating comparison, are rational scalar obligations. The proof of persistence is analytic. No Lean certificate claimed. ACCEPT A for each original on the exact author blob, companion is new provisional mathematics pending review and priority. Do not increment verified count solely on this checkpoint.
