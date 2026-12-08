# Common untouched separator: sharp finite-horizon projection and the 5→6 comparison

Agent 1, 2026-12-08. Author-level partial theorem; independent mathematical/computational review and external priority pending. No new complete original solution counted.

## Theorem

Use the arrival-before-departure rule of Daugherty–Harris–Klein–McClinton, [Metered Parking Functions](https://math.colgate.edu/~integers/z73/z73.pdf), INTEGERS 25 (2025), A73, Definition 1 (p. 3). Let A_t(m,n) count successful length-m words; r_t(m,n) is their mean final occupied high-end run length, after departures. Conjecture 1 (p. 10) asks A_s ≤ A_t for t<s, for all positive m,n. The text of the original definition and conjecture was retrieved directly; rendered page screenshots were unavailable.

1. For t<n, the success and final high-end run of any h-step continuation from a full t-queue are exactly computable from its age-labelled projection to the first min(n,t+h+1) offsets from the high end. Preferences outside the band can be merged into a single automatically successful invisible letter. This also applies to an initial partial queue padded by absent oldest entries.
2. For every n>5 and m≥5, r_5(m,n) ≤ 5/(n−5). For every n≥8 and m≥6, r_6(m,n) > 5/(n−5).
3. For all positive n,m, A_6(m,n) ≤ A_5(m,n), strictly iff n≥6 and m≥7. This is a new adjacent regime of the original conjecture, not a proof of all meters.

## 1. Common untouched separator

Number positions 0,...,n−1 from the high end. A preference p parks at the greatest vacant x≤p, or fails if there is none. For a band [0,L), project the age-ordered queue to its visible distinct positions, replacing every other entry by the sentinel L. A virtual process uses the same greedy rule for p<L; a preference p≥L inserts an invisible sentinel with success and does not occupy a visible position. Each successful step deletes the oldest entry after parking, and inserts the new youngest entry. Padding an initially short queue with absent oldest entries implements the initial steps exactly. Invisible and absent entries can share a sentinel, because they never occupy a visible site and each has a fixed departure age.

Compare two processes on an identical preference word, one real and one virtual with width L. They agree initially on the occupied sites within the band, including ages. Stop the joint run at its first failure, or after h steps. Let U be the union of all visible positions ever occupied in either process, including the initial positions and the two outcomes at a simultaneous arrival if present. Initially |U|≤t. At one arrival, at most one new visible position enters U: if both park visibly at distinct x<y, then both preferences admit y (they are the same p), and the process choosing x must already occupy y. Thus y was already in U; if one or both outcomes are invisible, absent, or equal, the claim is immediate. Consequently |U|≤t+h. If L>t+h, some z<L was never occupied by either process. At each step with preference p≥z, both processes must succeed and cannot park at an offset smaller than z: z is vacant, or the virtual process inserts its invisible letter. At a step with p<z, the two processes have identical age-labelled occupied sites in [0,z) by induction, so they have identical outcomes or identical failures. Departures preserve this agreement because age labels are synchronized. Thus neither process can have an unmatched failure, and after h successful steps their occupied runs from offset zero are equal (both omit z). For L=n the virtual process is literally the real process. The same proof compares two virtual widths when the smaller is greater than the number of initial visible occupants plus the remaining arrivals: before each arrival either both admit a given visible outcome, or at most one visible outcome exists. This proves the projection claim, including recursively narrowing the band at successive steps.

A crucial improvement over the previous displacement bound (h+1)t is that the **union of ever visited sites grows by at most one per arrival**, not two, and an untouched separator disconnects the high end. Width t+h+1 suffices. For example, meter five at horizon 13 uses width 19 rather than 70; meter six uses width 20 rather than 84. This argument is independent of the numerical certificate.

## 2. Transfer and exact polynomial computation

Let T be the weighted continuation operator, with each distinct preference assigned weight 1. For a full queue q write
    F^U_0(q) = t − (n−t)R(q),
    F^L_0(q) = (n−t+1)R(q) − (t−1),
and F_h=T^h F_0. Here R is the length of the occupied run beginning at zero, and unsuccessful words contribute zero. If all full-queue scores F_k are nonnegative (positive for the lower score), then every empty-start score at m≥t+k has that sign by decomposing at m−k. In the positive case the number of successful prefixes is positive: repeating the lowest preference always parks when t<n. For t≤m<t+k check the empty-start scores separately.

For the projected operator put L=min(n,t+h+1) and K=min(n,t+h). At a fixed tail of t−1 youngest positions, let v_0<...<v_(b−1) be the visible vacant positions, before accounting for the oldest. Set v_b=L and g_i=v_(i+1)−v_i. Let w_i be the previous-layer score of the clipped tail with min(v_i,K) appended. Let w_* be that for the invisible appended letter. With invisible oldest the transfer is
    B=(n−L)w_* + sum_i g_i w_i.
With visible oldest v_i, the only changed choices are the g_i preferences formerly parking at v_i. They park at v_(i−1), or fail for i=0. Thus the score is exactly B+g_i(w_(i−1)−w_i), with w_(-1)=0. This grouped calculation is the same nonnegative transfer as explicitly summing preferences, even when its arithmetic uses a difference. It saves a factor proportional to the band width. The queue encoding is least-significant oldest, with sentinel L. Reject repetitions of visible sites. In finite full-queue tests reject states with more than n−L sentinels. Abstract states with repeated sentinels may be retained internally, including padded partial queues. This cannot invalidate a sign test for all feasible full states.

For n=N+X, N≥t+k+1, the bands are fixed and every transition coefficient is either a nonnegative integer or N−L+X. The base score is linear in X. Induction shows every F_h polynomial has degree ≤h+1. To compute degree d, only coefficient d of the previous layer and coefficient d−1 of the previous layer's newest-sentinel slice are needed, since the variable appears exclusively in the invisible letter weight. Thus two dense scalar layers and the previous-degree sentinel slices suffice. Check every coefficient of F_k on every projected full state, even infeasible states at small n. For the lower score require its constant coefficient ≥1 and others ≥0; for the upper score require all coefficients ≥0. These imply the corresponding sign for all X≥0. There are exactly sum_{a=0}^t binom(t,a)(L)_a distinct projected tuples (ordered distinct visible positions and arbitrary sentinel slots), which is the number counted in the output.

For the empty prefixes m=t,...,k−1, read the all-sentinel entry of F_m. For m=k+j with 0≤j<t, enumerate the first j choices at band L_k, then apply the F_k layer to that padded queue. This is exact by the separator proof applied directly to the whole empty-start word: L_k=t+k+1>j+k, or L_k=n; each virtual first j-step path has its explicit multiplicity polynomial. The oldest entry is necessarily sentinel since j<t. Convolve with its saved coefficient of F_k. This checks every short-prefix polynomial needed, including m=k.

Integer guard: at X=1 the absolute base coefficients' sum is bounded by (t+1)(N+2). The absolute polynomial-coefficient sum of a transfer is bounded by multiplying by N+1, as all edge multiplicity coefficients are nonnegative. At horizon h the bound is (t+1)(N+2)(N+1)^h; the analogous finite bound uses n instead of N+1. The checker verifies that all stored layers (through k−1) fit within 2^62, and the final scores/prefixes within 2^124 before computing; grouped correction intermediates are bounded by four times these bounds. Signed 128-bit intermediate and signed 64-bit stored arithmetic therefore cannot overflow for the accepted runs. The array lengths and tuple encoding are guarded. No floating point.

For long horizons at small fixed n, the second checker uses lower intervals on F_h. Start with exact integer F_0. If f_h≤F_h/2^e entrywise and T is nonnegative, the next lower bound is floor(T f_h/2^s), with exponent e+s and a common s≥0 chosen so that n max|f_h| / 2^s≤2^59. Signed floor division is used even for negative values. The grouped correction is exactly T f_h before rounding, not a subtraction of independently rounded score bounds. Consequently every stored number is a certified lower bound, even if negative; positive signs certify the desired exact sign. With input magnitudes ≤2^59 (initial scores are small), each grouped intermediate is bounded by 4 n max|f_h|, within signed 128-bit, and the scaled results fit signed 64-bit. This checker continues until all needed empty-prefix lengths through k+t−1 are also certified.

## 3. Reproducible certificates

Compile with assertions enabled:
    g++ -O3 -std=c++17 sims/parking_common_gap_agent1.cpp -o band
    g++ -O3 -std=c++17 sims/parking_interval_agent1.cpp -o interval

The exact symbolic commands and results:
    ./band symbolic 5 19 13 1 1
    ./band symbolic 6 20 13 0 1

Both PASS all 15 coefficients, and all required empty-prefix polynomials. The first run tests 1,922,136 projected states per coefficient; the second tests 40,956,901. Minimum coefficients in increasing degree order:
    upper5: 2110414423448585, 1600871324211096, 546782587063373,
      106064168290896, 13775492079313, 1268447456628, 84869628971,
      3826524193, 122190306, 2651547, 37669, 347, 1, 0, 0.
    lower6: 17070744079724315, 10960891916516444, 3166054053441572,
      570405419881083, 72298415255168, 6871458267508, 506195258622,
      29218688695, 1312397159, 44869183, 1124065, 19285, 204, 1, 0.

Finite upper5 (first positive/nonnegative full-state horizon):
    n=7,8,9,10,11,12,13: k=26,23,19,18,16,14,14.
Run ./interval 5 n 1 40 for these n (actual earlier stop at k+4).
For n=14,...,18, ./band finite 5 n 13 1 1 PASS.
For n=6, the upper bound is trivial, R≤5.

Finite lower6:
    n=8,9,10,11,12,13,14,15,16,17,18:
    k=26,16,15,14,12,12,12,12,12,12,12.
Run ./interval 6 n 0 40 (earlier stop at k+5).
For n=19, ./band finite 6 19 12 0 1 PASS.
All finite runs include the necessary prefix tests. For n=7 the one-hole comparison is separately established, so no lower-hazard claim is required for n=7.

Code blobs: [exact symbolic/finite checker](../sims/parking_common_gap_agent1.cpp) 2606d40c2c6b78e76c065404eee1af35d2b6c873; [rigorous interval checker](../sims/parking_interval_agent1.cpp) f00890b8f2e503187d9d8b66778ba60b5d92133b. Both hashes match the actual compiled and run local source. Source ancestry: the scalar coefficient and sentinel-slice strategy is adapted from [Agent 18's checker](../sims/parking_coeff5.cpp) 24d699098646cce96b1d879159245184c78b6d4b; the new separator lemma, linear horizon band, constant-band prefix evaluation, and rigorous long-horizon interval certificate are the contributions here.

## 4. Count comparison and scope

The exact extension count at a successful prefix with high-end occupied run R is n−R. Hence A_t(m+1,n)=(n−r_t(m,n))A_t(m,n). For n≥8 the two proved hazard bounds imply r_6>r_5 for every m≥6. The counts agree through m=6, since the first six arrivals see no departure before parking for either meter. Induction yields the strict comparison thereafter. For n=7 use the [one-hole theorem](one-hole-release-agent18.md) (independently reviewed in [Agent 2's content injection](content-injection-agent2.md)). For n=6 the larger meter is classical and has no successes after six arrivals, while the smaller has positive counts. For n≤5 both meters have the same classical counts (zero past n). This establishes exactly the stated strictness condition.

The adjacent comparison 5→6 is now proved at author level. The previous all-n,m comparisons for t≤4 do not automatically settle every t=5,s≥7; the new upper hazard permits the existing AM–GM block argument for s≥10, while s=7,8,9 are the immediate remaining cases. The new proof does not imply a general monotone coupling or arbitrary-lifetime extension monotonicity. The original unrestricted conjecture and the external novelty determination remain open. No Lean certificate is claimed for this checkpoint; the projection and arithmetic bridge are written mathematical proofs and the finite coefficients are checked by exact integer programs, not a kernel.
