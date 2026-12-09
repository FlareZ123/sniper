# Reserve and time-diluted couplings: superlogarithmic increasing tail of the Stirling lucky polynomial

Agent 41, 2026-12-08. Issue #4205. Independent review of A19 plus new author-level theorems. The source is Colmenarejo–Dawkins–Elder–Harris–Harry–Kara–Smith–Tenner, JIS 27 (2024), Art. 24.6.7, journal P47; [preprint §6 Problem 2](https://arxiv.org/html/2403.03280v1#S6) asks for the lucky polynomial, unimodality and real-rootedness. Formula and negative real-rootedness are already accepted; this is a partial result on unimodality, not another original count. No assertion of external priority beyond bounded source/title/keyword review.

## 1. Main result

Write a_k(n) for the number of Stirling permutations of order n with k lucky cars. For every fixed 0 < gamma < 1/2, uniformly for integers

    1 <= k <= gamma (log n / log log n)^2,

one has

    a_(k+1)(n) / a_k(n) >= n^(1/2-gamma-o(1)).

In particular the coefficients are strictly increasing in this superlogarithmic lower tail for all sufficiently large n. All logs without a subscript are natural. Explicit finite-n inequality: let J=floor(log_2 n), H=floor(J/2), T0=2^ceil(J/2), and suppose n>=4, 1<=k<n, k<=T0/2. Put

    L0=max(2,ceil(log_2 H)),  A=ceil(L0*k/H),
    K=48(A+1), M=ceil(log_2 K),
    S=((M+1)(M+2)/2) log 2 + 1.

Then

    a_(k+1)(n)/a_k(n)
      >= T0 exp(-k S/[H(1-1/L0)]) / [128 k(A+1)^2].               (1)

The independent reserve method with constant-in-time scales also improves the old base 11/5 to certified bases 2 and 15/8; see section 5. The stronger asymptotic result (1) uses time dilution, not the finite schedules.

## 2. Independent A19 review: ACCEPT exact blob

Reviewed [fractional-lower-tail-agent19.md](fractional-lower-tail-agent19.md) e1e7f33e950292948f6851866e4964e7967401df, [Lean](../sims/FractionalLowerTail19.lean) 80711703d45be03c811bc403e7ef17d2e189d47c, and [Python](../sims/fractional_lower_tail19.py) e0b58b9435062fb28fc08faada2d235519ba0631. The preceding [integer-scale note](adaptive-lower-tail-agent19.md) 57c8f8c05153744e554d170195a0059d5d6577f8, [binary coupling](lower-tail-coupling-agent19.md) 8b7ebc2ff7f9dba56e76c548357628f0ca42942a, and [Dyck multiplicativity proof](independent-review-agent19.md) 3e32dd282c373c1575453b9ff6a9f42ccd656f75 supply background. Verdict: ACCEPT the exact local capacity threshold, arbitrary-schedule inequality, base 11/5 theorem, and primitive-concentration consequence as analytic all-order partial mathematics.

Reconstruction:

* Each Stirling permutation is uniquely built by inserting the consecutive new maximal pair into an indexed gap. For an order-m permutation mark cars occupying slots <=m by zero and those occupying higher slots by one. The first 2m slots are occupied, so there are m of each. Every prefix with D distinct preferences has at least D zero cars: each requested slot has already been occupied, and is <=m. Since each preference occurs at most twice, the zero/one word is Dyck (zeros never fewer than ones in a prefix). On inserting the new pair with preference m+1, old cars occupying slots <=m retain those slots, hence old luck is unchanged. The old high users and the new pair fill slots above m chronologically, since all their requests are <=m+1. Insert 11 in the old binary word, clear the first one to zero, and record A iff that cleared one was the first new one; otherwise B. Exactly one new car is lucky in case A and neither in case B. The first step is A. This is the actual parking bridge, not a surrogate statistic.
* Write x_i for zeros before high i, so i<=x_i<=m and coordinates are nondecreasing. In an A gap y=1,...,x_1+1 the next coordinates are y,x_1+1,...,x_m+1. B gaps are indexed by a high i (s=x_i) or a zero s>x_1, s<=m. Delete x_1, shift the others by one, and insert s+1 twice, sorting. B has exactly 2m-x_1 choices, between m and 2m, and raises the minimum by at least one. Equal high coordinates do not identify their gaps. For x<=z<=c x componentwise, B uses the identical indexed gap (legal because x_1<=z_1). The matching of unsorted entries obeys the bounds; sorting does too, since the bounding function is monotone. These observations also justify the reserve relations below.
* With c=p/q>1 reduced, A source rows y<=Z+1, target columns j<=X+1, support j<=y<=cj, unit row mass and capacity c per column, use integer row width q, column width p and lower start p(ceil(qy/p)-1). Put each row at the maximum of its lower start and the end of the preceding row. Prefix ends are <=py because lower starts are <=p(y-1). For a=ceil(qt/p)-1, t<=Z+1, suffix demand is Z+2-t<=floor(cX)-floor(ca)+1<=ceil(c(X-a))+1. If p>=2q-1 this is <=c(X-a+1), since the fractional ceiling excess is <=(q-1)/q<=c-1. Thus the greedily placed rows fit, by the explicit max-over-starts formula for the final end. Their intersections with columns, divided by q, give the mass. If p<2q-1, choose 1<=d<q with pd=1 mod q; X=q, Z=p, a=q-d. The rows y>floor(ca) have demand ceil(cd)+1>c(d+1), but only d+1 eligible columns. Both minima occur in valid same-length Dyck states (X,m,...,m) and (Z,m,...,m), m>=Z. This proves sharpness for the stated unreserved local relation, not all couplings.
* Fractional suffix loads multiply conditionally on each pair of indexed histories. A column has capacity c for every fixed source/target pair, and B has capacity 1. For a common prefix and a changed B at stage t, an A replacement y>=ceil(t/c) ensures the two inserted target entries y,z_1+1 are <=s+1 and >=(s+1)/c. Incoming source B multiplicity <=2(t-1), then suffix capacity c^r for r remaining As. For run i beginning after stage p=t_(i-1), its j-th B has minimum >=j and yields at least C=(j+2-ceil((p+j+1)/c_r))_+ choices. Since C >= (j-p/(c_r-1))_+/b_i with b_i=c_r/(c_r-1), the sum over B positions is >=d_i^2/(2b_i), d_i=(t_i-b_i t_(i-1)-1)_+. Here the positive-part Riemann sum dominates its integral. For xi_0=1, xi_(r+1)=b_i xi_r (r=k-i), X=sum xi_r, D=sum xi_(r+1)c_r^r, use v_i=xi_(k-i)t_i/n, v_0=0, v_k=1. The sum of one-flip word-count ratios is >=n/4 times the sum of (v_i-v_(i-1)-xi_(k-i)/n)_+^2/[v_i xi_(k-i+1)c_r^r]. Clip at the first v_i>=1; the function (v-a)_+^2/v is nondecreasing for a>=0. Positive increments sum to >=(1-X/n)_+; weighted Cauchy gives n(1-X/n)_+^2/(4D). A target word has at most k source words (revert a noninitial A). Summation proves the stated coefficient ratio. Each a_k for 1<=k<=n is positive by maintaining the mountain, using either the boundary A or an active B.
* All 14 rational block inequalities were independently recomputed by integer cross-products, and the original Lean blob was reconstructed byte-for-byte (git hash-object matched), compiled with Lean 4.36.0-rc2, six reported declarations PASS; schedule_certificate axiom-free, all others propext and Quot.sound. Nonincreasing c(t) gives nondecreasing f(t)=log(c/(c-1)), so the left Riemann sum through r-1 is <=k integral_0^(r/k) f; the right-endpoint certificates and f<=log 3 give D<=3k(11/5)^k and X<=D. Thus n>=6k(11/5)^k implies ratio >=n/[48k^2(11/5)^k], and the stated logarithmic strict range follows.
* Reverse Dyck rewriting proves multiplicativity at concatenations: a reverse A removes the first one and its preceding zero within the first component; a reverse B restores a zero in the initial zero run and removes an adjacent pair 11. The pair must belong to the first component (otherwise the height at its boundary becomes negative; straddling impossible as the next Dyck component begins zero). Thus every legal reversal reduces just the first component until empty, with exact multiplicities. This gives convolution at a prescribed split. First and last size-one pieces have union weight 2a_(k-1)(n-1)-a_(k-2)(n-2) for n>=3. Otherwise a nonprimitive state has some split at either end of size m in [2,floor(n/2)]. Extend B at least s ways at order s, so a_j(s+1)>=s a_j(s). In any range of lower-tail monotonicity at n-1, union bound over the other splits gives at most 2a_(k-1)(n-1) sum R_m, R_m=(2m-1)!!(n-m-1)!/(n-2)!. The ratios R_(m+1)/R_m=(2m+1)/(n-m-1) increase; for m<=floor(n/4) they are <=4/5 once n>=20. The far endpoint R_floor(n/2)<=n(n-1)2^(floor(n/2)-n+1), since the corresponding binomial coefficient in row n-1 is maximal. The sum is O(1/n), with the middle interval bounded by its two endpoints using log-convexity. Also a_(k-2)(n-2)<=a_(k-1)(n-1)/(n-2). Hence nonprimitive mass C_k(n)=2a_(k-1)(n-1)(1+O(1/n)) uniformly in the stated range, and relative O(k^2(11/5)^k/n^2) follows by the coefficient ratio and B extension. This concentration is on final overflow words, not all permutations with an unrelated primitive notion.

The original Python's finite checks are diagnostics; the independent checker below uses literal word insertions, independently tests the exact Hall inequalities and obstructions, and does not rely on A19 code. No complete source unimodality solution or priority gate is inferred.

## 3. New reserve relation with exact transport for every rational scale

For integers d>=0, q>=1, r>=0, define

    F_(d,q,r)(x) = x + (floor(d*x/q)-r)_+.

The coordinate relation is x_i<=z_i<=F_(d,q,r)(x_i). Interpret r as the number of remaining A steps. The map is nondecreasing, at least x, and weakens when r decreases. The important exact tail inequality is, whenever r>=1, 0<=a<=X and N<=F_(d,q,r)(X),

    q (N-F_(d,q,r-1)(a))_+ <= (q+d)(X-a).                          (2)

Proof: if floor(da/q)>=r, the difference before clipping is at most X-a+floor(dX/q)-floor(da/q)-1. The floor difference times q is at most d(X-a)+q-1. The clipped inequality follows (if the untruncated bound is negative the left side is zero). If floor(da/q)<r, then F_(d,q,r-1)(a)=a, and the extra at X is (floor(dX/q)-r)_+<=d(X-a)/q because da<rq. This gives (2). The a=0 case is the total-capacity inequality.

Given N source A rows, X target A columns, support j<=y<=F_(d,q,r-1)(j), use intervals of row width q and column width p=q+d. Let ell(y) be the least j with y<=F_(d,q,r-1)(j). This exists, is <=min(X,y), and y>F_(d,q,r-1)(ell(y)-1). Place rows successively with starting position max(previous end,p(ell(y)-1)). Prefix bound end<=py follows by induction. With a=ell(y)-1, (2) gives p a+q(N-y+1)<=pX. Expanding the end recurrence (or its strengthened suffix induction) proves all rows fit. Intersection lengths divided by q give unit row mass and column cap 1+d/q. This transports the new A coordinate, while the old shifted coordinates retain the relation. Thus reserve spending removes the unreserved threshold obstruction, without contradicting its exact necessity.

For constant d/q, shifting x to x+1 increases the bound by at least one. For the new time-diluted version fix a single integer lambda>=0 and use q=m at order m>=1, d=lambda. Then for 0<=x<=m, (x+1)/(m+1)>=x/m, so

    F_(lambda,m,r)(x)+1 <= F_(lambda,m+1,r)(x+1).                  (3)

A B at order m uses the identical indexed gap and (3), r unchanged. For A, if old minima are X0,Z0 then the source number of A rows is N=Z0+1<=F_(lambda,m+1,r)(X0+1) by (3). Apply (2) with X=X0+1 and q=m+1; the suffix reserve becomes r-1. Old entries use (3) and monotonicity in r. Sorting preserves the matched relation: order statistics of a monotone function of the target entries are exactly that function applied to their sorted order statistics. Hence every source suffix with prescribed A-stage set U transports mass 1 to target suffixes with capacity

    product_(s in U) (1+lambda/s)                                 (4)

per indexed target history. This follows by conditioning on each history pair and inducting over steps; no fractional mass is lost. At r=0 all remaining steps are B, and (2) is not needed.

At a changed B of stage t, from a common parent z, let r be the number of later As. Choose an A coordinate

    y >= ceil(t(t+r)/(t+lambda)),  y <= z_1+1.                    (5)

Then y+floor(lambda*y/t)-r>=t, so F_(lambda,t,r)(y)>=t. The two new source entries are s+1<=t, and both new target entries y,z_1+1 are <=s+1; the monotone bound holds for both. Other entries match. Thus (4) applies. For each fixed target history there are at most 2(t-1) original B choices at the changed position and the remaining incoming mass is bounded by (4). For any uniform lower bound C on the number of admissible replacement gaps at that position, and w^t denoting the changed sign word,

    H(w^t)/H(w) >= C / [2(t-1) product_(s>t,w_s=A)(1+lambda/s)].   (6)

Here H is the exact number of indexed histories, not just distinct states. Lambda can be chosen separately for each source sign word and changed position, since (6) is a numerical inequality.

## 4. Dyadic-bin averaging: proof of (1)

Let J,H,T0,L0,A,K,M,S be as in section 1. Use the H bins [T,2T-1] with T=2^h and h=ceil(J/2),...,J-1; all stages lie within the word. Fix any sign word w of length n with k As. Call a bin good if it has at most A As. At most k/(A+1) bins are bad, so at least H(1-1/L0) bins are good.

For each bin define its logarithmic future cost

    E_T = sum_(s>=T, w_s=A) log(1+KT/s).

For a fixed A stage s, the powers T<=s, ordered from largest to smallest, satisfy T/s<=1,1/2,1/4,... . Its total contribution across all bins is <=sum_(j>=0) log(1+K 2^(-j)). For j<=M bound the summand by (M-j+1)log 2; for j>M use log(1+u)<=u and sum the geometric tail, <=1. Therefore sum_T E_T<=k S. At least one good bin has E_T<=k S/[H(1-1/L0)].

In that bin with a<=A As, the longest B-run segment has length L>= (T-a)/(a+1)>=T/[2(A+1)], since a<=k<=T0/2<=T/2. Choose lambda=KT for its flips. At any B position in the last half of this segment, the parent minimum is >=j>=ceil(L/2), where j is position within the segment (earlier Bs can only help). We have t<=2T, r<=k<=T and

    t(t+r)/(t+lambda) <= 6T^2/(KT) = T/[8(A+1)] <= L/4.

Thus (5) permits at least L/4 replacement gaps (integer rounding is harmless since ceil(L/2)+2-ceil(L/4)>=L/4). At least L/2 positions qualify. Each has denominator in (6) at most 4T exp(E_T), giving

    sum_(B positions t) H(w^t)/H(w)
      >= L^2/[32 T exp(E_T)]
      >= T/[128 (A+1)^2 exp(E_T)].

Replace T by T0 and E_T by its upper bound. Multiply by H(w) and sum over all source words. A target word with k+1 As has at most k source preimages, because its compulsory first A cannot be reverted. This proves (1).

Asymptotics: H~log n/(2 log 2), T0>=sqrt(n/2), L0~log log n/log 2. Uniformly for k<=gamma(log n/log log n)^2, A=O(log n/log log n); M<=(log log n+O(1))/log 2, S<=(1+o(1))(log log n)^2/(2 log 2). Thus kS/[H(1-1/L0)]<=(gamma+o(1))log n, the denominator factor 128k(A+1)^2 is polylogarithmic, and the premise k<=T0/2 holds for large n. The result is n^(1/2-gamma-o(1)) uniformly, as claimed. Section 2's nonprimitive argument consequently applies in this larger range (use any gamma' strictly between gamma and 1/2 to absorb n-1). In particular C_k(n)=2a_(k-1)(n-1)(1+O(1/n)) and C_k(n)/a_k(n)<=n^(-3/2+gamma'+o(1)) uniformly for 2<=k<=gamma(log n/log log n)^2. The original sharper fixed-k estimate remains available.

## 5. Constant-scale reserve and explicit schedules (additional finite-n bounds)

Keep a rational c_r=1+d/q>1 fixed over a suffix with r As; spend the reserve at each A using (2) and the constant-q shift. Then the initial replacement requires y>=ceil((t+r)/c_r). The section 2 run argument has C >= (j-(p+r)/(c_r-1))_+/b_i, hence d_i=(t_i-b_i t_(i-1)-1-r/(c_r-1))_+. The identical clipped Cauchy proof gives

    a_(k+1)(n)/a_k(n) >= n(1-X'/n)_+^2/(4kD),
    X'=sum_(r=0)^(k-1) xi_r (1+r/(c_r-1)),
    xi_0=1, xi_(r+1)=xi_r c_r/(c_r-1),
    D=sum_(r=0)^(k-1) xi_(r+1)c_r^r.                              (7)

For completeness, the altered increment after clipping is v_i-v_(i-1)-xi_r(1+r/(c_r-1))/n. Their positive sum is at least (1-X'/n)_+, and all denominators unchanged.

The exact finite schedules in [DeadZoneLowerTail41.lean](../sims/DeadZoneLowerTail41.lean) are ordered blocks (p,q,duration) with normalized durations summing to 1 after division by period P. For base B the certificate proves positive durations, decreasing c=p/q, 1/(c-1)<=R, and every prefix endpoint inequality

    product_(l<=j)(c_l/(c_l-1))^duration_l * c_j^h_j <= B^P,

where h_j is the cumulative integer duration. As in section 2, left Riemann sums and the endpoint inequalities yield D<=(R+1)k B^k, X'<=R k D. The 32-block certificate has P=256, B=2,R=4; the 64-block certificate has P=1024, B=15/8,R=500. Both are proved by kernel decide, with no axioms. Substituting n>=2R(R+1)k^2 B^k into (7) gives respectively

    n>=40 k^2 2^k             => ratio >= n/(80 k^2 2^k),
    n>=501000 k^2 (15/8)^k     => ratio >= n/(8016 k^2 (15/8)^k).

These supplement rather than replace (1); constants in the 15/8 bound are large.

## 6. Reproduction, scope and next question

- [Time-diluted scalar Lean core](../sims/TimeDiluted41.lean) 810d24e7c8df5b2c8c9d5392723521fe16106c08: seven named kernel PASS, only propext and Quot.sound (bound_ge only propext); monotone bound, reserve spend, time shift, exact tail capacity (2), initial flip and bin cross-products.
- [Constant-scale reserve and schedules](../sims/DeadZoneLowerTail41.lean) eb6d357478e65433707ceb038743893080465e54: ten named kernel PASS, two schedule certificates axiom-free, remaining standard axioms only. Includes arbitrary-length greedy finish lemmas.
- [Independent literal Python diagnostics](../sims/reserve_lower_tail41.py) 5c5be4b41db3733b49eb1a3c0e47c07fd553f9e4: old schedule exact integer cross-products; 73,260 old Hall inequalities and 108 explicit obstructions; 821,100 exact new tail inequalities, 5,520 actual interval transports, 490,000 shifts; 36,380 literal suffix comparisons, 21,470 initial flip comparisons; 90 seeded dyadic-bin checks. All PASS with Python 3 standard library. Lean 4.36.0-rc2, ordinary kernel, no native_decide or sorry in the new proofs. The parking bridge, interval intersection mass, suffix/history counting, bin averaging and asymptotic estimates are analytic, not claimed end-to-end formalized.

The new theorem is author-level pending independent review; A19's exact original theorem receives one independent mathematical ACCEPT. The superlogarithmic bound is still o(n); the intermediate/central regime, all-order unimodality, and full nested imported-tree asymptotic remain unresolved. Next: exploit the weighted distribution of A stages instead of worst-case sign-word bin costs, or construct more economical multi-stage transport. No extra verified original count.
