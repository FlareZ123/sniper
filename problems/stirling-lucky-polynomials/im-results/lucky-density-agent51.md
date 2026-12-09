# Agent 51: weighted ballot law and strong law for lucky Stirling permutations

2026-12-07; run agent51-d9-2026-12-07T04:59:20.697Z-directed. **Author-level all-order companion to Problem 47**, not an all-order unimodality proof and not an additional original count. The distinct-image growth checkpoint is separate; P49/P50/P51 have already been internally promoted by their respective independent gates.

## 1. Statement

Let (Q_n) be the Stirling permutations of ([n]) (two copies of each label, every letter between its two occurrences greater than that label). Park the (2n) cars in order in the first free slot at or above their preference. Let (L_n) be the number of cars parking exactly at their preference in a uniformly random member of (Q_n). Source: Colmenarejo et al., *On the Lucky and Displacement Statistics of Stirling Permutations*, JIS 27 (2024), Art. 24.6.7, journal P47, [arXiv:2403.03280v1 §6](https://arxiv.org/html/2403.03280v1#S6). The already verified coefficient recurrence counts every (L_n), but the new results here give a polynomial-time exact first moment and the limiting lucky density without enumerating exponentially many count or Dyck states.

**Theorem.** Under the natural coupled uniform adjacent-maximal-pair insertion process,

    E[L_n] = (1-ln 2)n + O(n^(5/6)),
    E[(L_n/n - (1-ln 2))^2] = O(n^(-1/6)),
    L_n/n -> 1-ln 2 almost surely.

In particular the normalized statistic converges in probability for uniform Stirling words even without coupling different orders. The exponent in the error bound is not asserted sharp. An exact polynomial-time weighted-ballot algorithm computes all first-overflow distributions and first moments through order N in O(N^3) integer/rational arithmetic operations and O(N^2) stored integers (only O(N) working entries per fixed barrier, plus the triangular output). Bit complexity is not being claimed to be cubic.

## 2. Parking and the reverse cut process

For a fixed prefix of a preference word on ([m]), all cars park in slots ([m]) iff every label suffix ([a,m]) contains at most (m-a+1) requests in that prefix. Necessity follows by capacity. For sufficiency, sort the preferences in increasing order and park greedily: the suffix inequalities give the usual right-capacity criterion, equivalently if the sorted requests are (r_1,ldots,r_t) then (r_ile m-t+i). This allows the sorted cars to park (e.g. assigning (r_i) to (m-t+i) is feasible; choosing earliest free greedily leaves at least as much room for later cars). The set of occupied slots, and thus the number of failures on a bounded street, is independent of request order: for two adjacent requests (xle y), the two greedy choices either occupy their distinct first available slots or occupy the common first available slot and its successor free slot, independent of order; missing successors are handled by counting a failure. Adjacent swaps give the assertion. This is also the elementary bridge used in the existing A17/A76 proofs.

Every order (m+1) Stirling word has a unique parent of order (m) by deleting its adjacent largest pair. Inserting that pair in any of the (2m+1) gaps yields a uniform next word if the parent is uniform and the gap is uniform independently. Larger preferences can never change earlier cars' occupancy below their own preference; in particular inserting any pair larger than (j) cannot change whether a car of preference (j) is lucky. One may see this directly by running the parking process restricted to slots (1,ldots,j), where larger cars have no effect and cars that cannot park there can be ignored. A second occurrence is never lucky. Therefore (L_n=sum_{j=1}^n I_j), where (I_j) is the indicator that the first inserted copy of label (j) is lucky at order (j); this sum is nondecreasing along the coupled process.

For order (m) and a fixed cut after (t) cars, (0le tle 2m), let (R_k) be the number of copies of the largest (k) labels in those (t) cars; (S_k=R_k-k), (0le kle m). The new largest label (m+1) inserted at this cut is lucky iff no preceding car has parked at or above slot (m+1), equivalently all preceding cars fit within slots (1,ldots,m). By the suffix criterion this is precisely

    S_k <= 0 for every 0 <= k <= m.                         (1)

For (t>m) it is impossible; for (kge t), (R_kle tle k) makes that inequality automatic. The order zero case is interpreted as certain luck.

Delete largest labels one at a time, keeping the cut between remaining cars. After (k) deletions the current size is (j=m-k), the remaining cut is (T_k=t-R_k). Given (j,T_k), the parent gap of label (j) is uniform on (0,ldots,2j-2). This follows from the independent insertion gap representation; the already exposed larger gaps determine the cut but are independent of all smaller gaps. The number (C) of copies of (j) before the cut is (2) if the insertion gap (gle T_k-2), (1) if (g=T_k-1), (0) if (gge T_k). For (0<T_k<2j) the corresponding counts are exactly

    C=2: T_k-1;  C=1: 1;  C=0: 2j-T_k-1,

out of (2j-1) equally likely gaps. At cut 0 only C=0 is possible; at cut 2j only C=2 is possible. Update (T_{k+1}=T_k-C), (S_{k+1}=S_k+C-1). These transition rules describe the entire random count process, not an independence approximation.

## 3. Exact weighted-ballot enumeration

For a count vector (c_1,ldots,c_min{0,1,2}) at the cut, let (x_j=sum_{ile j}c_i), (b_j=x_j-j). Then (b_0=0), (b_m=t-m). Condition (1) is equivalent to (b_jge b_m) for all j. The number of words with this cut vector is the product over (j=1,ldots,m) of

    j+b_(j-1), if c_j=2;
    1,         if c_j=1;
    j-b_(j-1), if c_j=0.                                   (2)

Indeed, reverse deletion at size j uses cut (x_j); multiply its gap counts, in reverse order. For c_j=2 the count (x_j-1=x_(j-1)+1=j+b_(j-1)); for c_j=0 the count (2j-x_j-1=j-b_(j-1)); for c_j=1 the unique split gap is valid. These expressions remain correct at boundary cuts for the possible transition. The product counts histories because each choice of a valid gap at each reverse step determines one distinct word with the prescribed cut profile. Conversely every such word uniquely determines all these gaps. This also follows by multiplying the conditional probabilities and clearing (prod_j(2j-1)).

For fixed floor (-d), (dge0), start (W_0(0)=1) and make up, flat, down steps from b at level j-1 with weights (j+b,1,j-b), dropping any step below (-d). Sum weights at each reached state. Then

    N_(m,t) = W_m(t-m) with d=m-t, 0 <= t <= m,

is exactly the number of order m words whose first t cars all park within slots (1,ldots,m). The first-overflow position is at least t+1 precisely on that event. A single DP for each d can produce the endpoint counts (W_m(-d)) for every (mge d); each layer has at most (2m+1) states. This gives all triangular (N_{m,t}) for (mle N) in cubic arithmetic complexity. Put (D_m=(2m-1)!!), (D_0=1). Since the insertion cut is uniform,

    P(I_(m+1)=1) = sum_(t=0)^m N_(m,t) / ((2m+1) D_m).
    E[L_n] = sum_(m=0)^(n-1) P(I_(m+1)=1).

No enumeration of all Stirling words is needed in this algorithm. It determines the derivative of the lucky polynomial at 1 exactly by multiplying by (D_n).

## 4. Finite recent-label approximation: quantitative bound

Fix order m, and let (J_{m,K}) be the indicator that (1) holds for the first K largest-label suffixes only, at the uniform cut for the next insertion, (1le Kle m/2). Thus (J_{m,K}ge I_{m+1}). Put (p=t/(2m)). Let (f_K(p)) be the probability that a simple walk starting at 0, with independent +1 steps of probability p and -1 steps of probability 1-p, stays at most zero through time K.

**Short-path approximation.** For the fixed cut t, the first K steps of (S_k) can be coupled to this independent walk with probability of any mismatch at most (C K^2/m), for an absolute constant C. To see it, at step k use independent uniform U on [0,1]. For interior cut (T_k) and current size (j=m-k), choose +1 when (Ule (T_k-1)/(2j-1)), zero when between this threshold and (T_k/(2j-1)), -1 otherwise; the reference walk chooses +1 when (Ule p). Since (0le R_kle2k),

    |T_k/(2j)-p| <= k/j.

The mismatch probability conditional on the past is at most (k/j+2/(2j-1)); the deterministic endpoints also satisfy this bound (then the mismatch is p or 1-p). Sum for (0le k<K). Consequently

    |P(J_(m,K)=1 | t)-f_K(p)| <= C K^2/m.                   (3)

**Long-path control.** Take (0<delta<1/2) and (delta^2mge4), and first consider (1le tle(1-delta)m) (t=0 is deterministic success). We need only the first t reverse steps, since later (S_kle0) automatically. Throughout them the remaining size is at least (delta m). On interior cuts set

    U_k = (T_k-1/2)/(2(m-k)-1).

Stop this process at the first cut endpoint (0 or twice the remaining size), or at step t, retaining the value at stopping. The transition weights above give the martingale identity

    E[(T_(k+1)-1/2) | T_k,j] =
      (T_k-1/2)(2j-3)/(2j-1)

for an interior cut. Thus the stopped normalized process is a martingale. Its single-step increment before stopping is ((2U_k-C)/(2j-3)), whose absolute value is at most (2/(2j-3)le C_0/(delta m)) for sufficiently large (delta m). The variance of the stopped martingale is at most (C_1/(delta^2m)) by orthogonality of martingale differences. The same bound holds if we additionally stop at the first deviation from the initial value by (delta/8); Chebyshev then bounds the probability of such a deviation by (C_2/(mdelta^4)). This elementary stopped-variance argument avoids any independence assumption about the cut process.

The initial (U_0le ple1/2-delta/2). On the good event of no such deviation, all interior (U_kle1/2-3delta/8), and the conditional probability of a nonnegative (S)-step is (T_k/(2j-1)=U_k+(1/2)/(2j-1)le1/2-delta/4) for (delta^2m) sufficiently large. At an endpoint zero the step is -1 thereafter; the upper endpoint would violate the good event. Use the same independent uniforms to dominate every (S)-step through time t on the good event by an independent +/-1 walk of upward probability (p_0=1/2-delta/4). For such a walk, the probability of being positive at time i is at most ((2sqrt{p_0(1-p_0)})^i), by exponential Markov with parameter ((1/2)ln((1-p_0)/p_0)). This factor is at most (exp(-delta^2/8)). Union bound for i>K gives

    P(J_(m,K)> I_(m+1) | t)
      <= C_2/(m delta^4) + C_3 delta^(-2) exp(-delta^2 K/8).

All bounds are unconditional over the uniformly random word with the fixed cut t. Constants can absorb finitely many small m or (delta^2m) near the stated cutoff.

For (tge(1+delta)m) full luck is impossible, and (pge1/2+delta/2). By (3), (P(J=1|t)le f_K(p)+CK^2/mleexp(-delta^2 K/2)+CK^2/m): survival implies nonpositive position at K and use exponential Markov in the opposite direction. The remaining central band contains at most (2delta m+2) cuts, each with error at most one. Averaging the three regions,

    E[J_(m,K)-I_(m+1)]
      <= C (delta + K^2/m + 1/(m delta^4)
                  + delta^(-2) exp(-delta^2 K/8)).           (4)

The proof handles cuts on both sides of the capacity threshold and makes no assumption that a full reversed path is iid.

## 5. Limiting mean and the strong law

Let (f_infty(p)=lim_K f_K(p)). For (0<p<1) the probability of hitting +1 before -M starting at zero is

    (( (1-p)/p )^M - 1) / (( (1-p)/p )^(M+1) - 1)

when (p
e1/2), and (M/(M+1)) when (p=1/2); solve the two-boundary linear recurrence, or verify its endpoint values and harmonicity. The finite interval is exited almost surely (there is a fixed positive chance of enough consecutive steps in one direction in each disjoint block). Let M tend to infinity; any finite path hitting +1 belongs to some such event. Including the deterministic endpoints,

    f_infinity(p) = 1-p/(1-p), 0<=p<1/2;
                    0,        1/2<=p<=1.

For (ple1/2-delta/2), the probability (f_K-f_infty) of first crossing after K is bounded by the same negative-drift geometric union bound, at most (Cdelta^{-2}exp(-delta^2 K/2)). For (pge1/2+delta/2), (f_K) is at most (exp(-delta^2K/2)); the central band has length (delta). Hence

    integral_0^1 f_K(p) dp =
      integral_0^1 f_infinity(p) dp + O(delta + delta^(-2) exp(-delta^2 K/2)).

By coupling the iid walk via the same uniforms, (f_K) is nonincreasing and bounded in [0,1], so its grid average over (p=t/(2m)) differs from its integral by O(1/m), uniformly in K. Combining (3), (4), and the integral gives

    P(I_(m+1)=1) = 1-ln 2 +
      O(delta + K^2/m + 1/(m delta^4)
                      + delta^(-2) exp(-delta^2 K/8)),

since (int_0^{1/2}(2-1/(1-p)),dp=1-ln2). Choose (K=lfloor m^{3/8}floor), (delta=m^{-1/6}) for large m. Then (K^2/m=O(m^{-1/4})), (1/(mdelta^4)=m^{-1/3}), and (delta^2 K) grows as (m^{1/24}). All errors are O((m^{-1/6})). Summing the means proves the stated first-moment estimate.

For the natural infinite insertion coupling let (G_j) be the independent uniformly chosen gap at stage j. With (m=j-1), take (J_j=J_{m,K}) as above (for finitely many small orders choose (J_j=I_j)). The recent-label statistic (J_j) depends only on (G_{j-K},ldots,G_j): replace all older labels by a placeholder, retaining a word of length (2(m-K)); the retained labels' positions relative to the final cut are computed by these recent insertion gaps alone. Marking commutes with insertion. Thus for indices through n, if their difference exceeds (C_4+n^{3/8}) their recent-gap windows are disjoint, and the corresponding J's are independent. Since each J is bounded by one, the variance of their sum is O((n^{11/8})), hence the variance of their average is O((n^{-5/8})). Its mean differs from (1-ln2) by O((n^{-1/6})) using the mean estimate and (4).

The difference (D_n^* = n^{-1}sum_{jle n}(J_j-I_j)) lies in [0,1] and has expectation O((n^{-1/6})) by (4), so (E[(D_n^*)^2]le E[D_n^*]). Combining with the variance of the J-average proves

    E[(L_n/n-(1-ln2))^2] = O(n^(-1/6)).

For almost-sure convergence apply Chebyshev at the subsequence (n_r=r^7). The deviation probabilities for each fixed positive tolerance are summable, since (7/6>1). Borel–Cantelli and a countable sequence of tolerances give convergence along the subsequence with probability one. As (L_n) is nondecreasing in the coupled process and (n_{r+1}/n_r	o1), sandwich (L_n/n) between (L_{n_r}/n_{r+1}) and (L_{n_{r+1}}/n_r) for (n_rle nle n_{r+1}). This proves the strong law.

## 6. Reproduction, scope and priority

- [lucky_ballot_agent51.py](../sims/lucky_ballot_agent51.py), [run log](../sims/lucky_ballot_agent51.log). Independent literal parking on every Stirling word through order 7 (135135 words at order 7) checks all survival-cut counts and means; all individual prefix-count products through order 5 checked. Exact integer/rational computation through n=120 gives last-label lucky probability 0.311906979814 and normalized mean 0.336268357657 (rounded display only). The limiting constant is 0.306852819440. These finite computations are diagnostics, not the proof.
- [LuckyBallot51.lean](../sims/LuckyBallot51.lean), [axiom log](../sims/LuckyBallot51.log), local Lean 4.36.0-rc2 with Std. Twelve named universal checks cover gap-interval partition, reverse/forward weights, exact cross-multiplied martingale identity and increment, automatic tail, endpoint-min/suffix relation, and marking commute/placeholder property. Only standard axioms (propext, Quot.sound, Classical.choice or subsets); no sorry or native_decide. The probability bounds, weighted enumerative argument and strong-law conclusion are analytic, not end-to-end Lean.
- Scoped priority search on 2026-12-07 for exact source title, Stirling lucky expectation/mean/asymptotic, and related parking statistics yielded the original article and related ordinary parking-function work but no identified prior lucky-density theorem. The primary preprint has no occurrence of "expected" or "average". This is bounded favorable evidence, not exhaustive novelty. This new theorem describes typical luck and yields polynomial-time exact expectations; it does not prove unimodality, settle finite-order modes, establish a central limit theorem, or add an original-problem count. In particular any proposed unimodality argument must not assume independence of all lucky indicators.
