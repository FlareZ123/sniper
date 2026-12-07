# Adaptive scale flips: a longer increasing lower tail and primitive concentration

Agent 19, 2026-12-07; invocation agent19-proof-2026-12-07T16:09:37.074Z. All-order author-level results for journal P47. Uses the parking/overflow correspondence independently reviewed in [A17/A19](independent-review-agent19.md), the [zero-coordinate coupling](lower-tail-coupling-agent19.md), and the [Dyck-concatenation multiplicativity](independent-review-agent19.md#5-new-theorem-multiplicativity-on-dyck-concatenation). No new original-problem count. Independent review and external novelty pending; universal unimodality and the full fixed-k asymptotic remain open.

## 1. Results

Let a_k(n) be the number of Stirling permutations of order n with k lucky cars, and set B=8/3. For each k>=1, choose any integers c_0,...,c_(k-1)>=2. Define rational numbers

    x_r = product_(s=0)^(r-1) c_s/(c_s-1),    x_0=1,
    X_k = sum_(r=0)^(k-1) x_r,
    D_k = sum_(r=0)^(k-1) x_(r+1) c_r^r.

Then, whenever 1<=k<n,

    k a_(k+1)(n) >= [n/(4 D_k)] (1-X_k/n)_+^2 a_k(n).          (1)

In particular an explicit ten-block schedule below gives D_k<= (143/18) k B^k. For n>= (143/9) k B^k,

    a_(k+1)(n)/a_k(n) >= 9n/[1144 k^2 B^k].                    (2)

Thus for every fixed epsilon>0 the coefficients increase strictly throughout 1<=k<=(1-epsilon) log_B n for all sufficiently large n. This extends the prior log_4 n range by a factor log(4)/log(8/3)>1.4. The earlier fixed-k inequality can still give better constants at small k. The scale may depend on the chosen run's position in the sign word: the global proof does not require the same map for different flip positions.

For a Dyck overflow state, call it primitive if it has no proper nonempty Dyck prefix. Let C_k(n) count histories of order n and k lucky cars whose overflow state is not primitive. Uniformly for 2<=k<=(1-epsilon) log_B n,

    C_k(n) = 2 a_(k-1)(n-1) (1+O(1/n)),                     (3)
    C_k(n)/a_k(n) = O(k^2 B^k/n^2).                           (4)

The first assertion has an absolute error constant once lower-tail monotonicity at order n-1 holds for all the needed indices. For fixed k the second is O_k(n^-2). In particular decomposable final states cannot obstruct the leading fixed-k asymptotic. The mountain/nonmountain distinction is different: primitive states still include numerous nonmountains and nested excursions.

## 2. Arbitrary integer-scale indexed coupling

Use the binary overflow rewrite: insert 11 into a gap and clear the first 1 of the resulting word. Call the step A when that first 1 was newly inserted, otherwise B. A is exactly a lucky insertion. At order m write z_i=h_i-i for the sorted number of zeros before each high (1), 1<=z_i<=m. If the first high is z_1+1, the A gaps are g=0,...,z_1; they insert coordinate y=g+1 followed by every old coordinate increased by one. A B gap is uniquely either after the j-th high or after the s-th zero with s>z_1. It removes z_1, increases the remaining coordinates by one and inserts twice s+1, where s is the number of preceding zeros. Thus each B increases the minimum coordinate by at least one, and has at least m and at most 2m indexed gap choices.

Fix an integer c>=2. If target x and source z satisfy x_i<=z_i<=c x_i, map each B gap to the same type and index, legal since x_1<=z_1. Inserted coordinates satisfy the same relation; shifted old coordinates do too since c>=1. Sorting preserves the two inequalities by comparison of order statistics. Map each A with new coordinate y to y'=ceil(y/c). This is legal since y<=z_1+1<=c x_1+1, and y'<=x_1+1. Also y'<=y<=c y'. The map has at most c preimages among the A gaps of each fixed source/target pair. B maps are injective. Iterate any suffix, with total reverse multiplicity at most c^r if the suffix has r As, with no restriction on the B positions.

At a B step t=m+1 of a source history, from common parent z, replace the gap by any A with ceil(t/c)<=y<=z_1+1. The source successor has the shifted tail plus two equal entries s+1 (z_1<=s<=m); the target has that same tail plus y,z_1+1. Each of the latter is at most s+1 and at least (s+1)/c. Sorting establishes the coupling invariant immediately. Distinct choices of y are distinct indexed histories. For each target suffix, recover source gaps in order after the common prefix: at the changed step at most 2m source B choices, later B at most one given reconstructed parents, later A at most c. This is a count of gap histories, not just distinct states.

## 3. Summing with independently chosen scales

Write H(w) for the number of indexed histories with sign word w of length n and k As (the first sign is necessarily A). Let L_i be the number of consecutive Bs after the i-th A, i=1,...,k, and t_i=t_(i-1)+1+L_i with t_0=0, t_k=n. Put r=k-i, p=t_(i-1), c=c_r and b_i=c/(c-1). At the j-th B in this run, 1<=j<=L_i, its parent's minimum coordinate is >=j. Hence there are at least

    C_c(p,j) = max(0, j+2-ceil((p+j+1)/c))

valid flip choices. For w^t, the sign word with only this B changed to A, the indexed coupling gives

    2 t_i c_r^r H(w^t) >= C_c(p,j) H(w).                     (5)

This works for any individually chosen integer scale. The positive part is denoted by (.)_+. The elementary bound ceil((p+j+1)/c)<=(p+j+c)/c gives C_c(p,j)>=(j-p/(c-1))_+/b_i. Since the latter is nondecreasing in j, right-endpoint rectangles dominate the integral from 0 to L_i. Thus, including empty runs,

    sum_j C_c(p,j) >= d_i^2/(2b_i),
    d_i = (L_i-p/(c-1))_+ = (t_i-b_i t_(i-1)-1)_+.          (6)

For the clipped endpoint argument set q_i=x_(k-i), q_0=x_k, v_i=q_i t_i/n (v_0=0). Then q_(i-1)=b_i q_i and v_k=1. Equations (5)-(6) imply that the sum of flip-count ratios over all runs is at least

    (n/4) sum_i (v_i-v_(i-1)-q_i/n)_+^2 /
                   [v_i q_(i-1) c_(k-i)^(k-i)].              (7)

All v_i for i>=1 are positive. Take J to be the first i with v_i>=1, and put u_i=min(1,v_i) for i<=J, u_0=0. For i<J the summand without n/4 is at least the expression replacing v_i in the numerator by u_i and replacing the denominator factor v_i by 1. At i=J the same inequality holds: for fixed a>=0, f(v)=(v-a)_+^2/v is nondecreasing on v>0 (zero until a, then derivative 1-a^2/v^2>=0). Here a=v_(J-1)+q_J/n. Drop all terms after J. The positive increments after deducting q_i/n sum to at least

    (sum_(i<=J) (u_i-u_(i-1)-q_i/n))_+ >= (1-X_k/n)_+.

Cauchy-Schwarz, with positive weights q_(i-1)c_(k-i)^(k-i) summing over all i to D_k, gives from (7)

    sum_(t:w_t=B) H(w^t) >= [n/(4D_k)] (1-X_k/n)_+^2 H(w).

Summing over source sign words, each target word has at most k preimages (revert any of its noncompulsory As). This proves (1), also when its right side is zero. Positivity of the coefficients follows from mountain boundary-A and active-B choices. No asymptotic assumption occurs in (1).

## 4. Explicit schedule with base 8/3

Use the following list of blocks (integer scale c, length measured in sixteenths of the normalized run index r/k):

    (64,3), (49,1), (22,1), (13,1), (9,1),
    (6,1), (5,1), (4,1), (3,2), (2,4).

Let d_j be the j-th block's length, h_j=sum_(l<=j)d_l, with h_0=0. For integer r=0,...,k-1 choose c_r=c_j when h_(j-1)/16<=r/k<h_j/16. The length of any block on the integer lattice is at most d_j k/16+1. For r in block j, therefore,

    x_(r+1) c_r^r <= [product_(l<=j) c_l/(c_l-1)] *
        [(product_(l<=j) (c_l/(c_l-1))^d_l) c_j^h_j]^(k/16).

All ten inequalities

    (product_(l<=j) (c_l/(c_l-1))^d_l) c_j^h_j <= (8/3)^16

hold by direct rational arithmetic (certificate in the exact checker; no floating-point comparison), and product over all ten c_j/(c_j-1)=143/18. This proves D_k<= (143/18)k(8/3)^k. Since X_k<=D_k, n>=2D_k implies (1-X_k/n)^2>=1/4, yielding (2). For k<=(1-epsilon)log_B n, the right side is at least a constant times n^epsilon/(log_B n)^2, which tends to infinity uniformly. The schedule is a sufficient bound, not an optimal-scale claim.

## 5. Primitive concentration via factorial suppression of two-ended splits

By Dyck-concatenation multiplicativity, if u,v are Dyck words, their history polynomials satisfy F(uv;q)=F(u;q)F(v;q). In particular the total history weight for states whose first 2m letters form a Dyck word (i.e. a split at size m) and whose total luck is k equals sum_i a_i(m)a_(k-i)(n-m). Define a_0(0)=1 and a_0(n)=0 for n>0, and a_i(n)=0 outside 0<=i<=n. The two events of a size-one first or last primitive component each have weight a_(k-1)(n-1), and their intersection for n>=2 has weight a_(k-2)(n-2). Any decomposable state outside those events has a split of size m with 2<=m<=floor(n/2) at one of its ends: either take its first component if small enough, or its entire remaining suffix if the first component is larger than n/2. Neither selected part can have size one. Hence exactly

    0 <= C_k(n)-2a_(k-1)(n-1)+a_(k-2)(n-2)
       <= 2 sum_(m=2)^floor(n/2) sum_i a_i(m)a_(k-i)(n-m).   (8)

For all s>=1, a_j(s+1)>=s a_j(s): extend each source by any B, of which there are at least s. Therefore

    a_(k-i)(n-m) <= [(n-m-1)!/(n-2)!] a_(k-i)(n-1)
                  <= [(n-m-1)!/(n-2)!] a_(k-1)(n-1)         (9)

for i>=1 provided the coefficients up to k-1 at order n-1 are nondecreasing (and terms with zero luck in a nonempty piece vanish). By (2) this holds uniformly in the stated logarithmic range, using epsilon/2 to absorb the shift from n to n-1. Summing over i uses sum_i a_i(m)=(2m-1)!!, the total number of all histories. It remains to bound the absolute scalar sum

    S_n = sum_(m=2)^floor(n/2) R_m,
    R_m = (2m-1)!! (n-m-1)!/(n-2)!.

R_2=3/(n-2) and R_(m+1)/R_m=(2m+1)/(n-m-1) increases with m. For n>=20 and m<=floor(n/4) it is at most 4/5, so the sum to m_0=floor(n/4) is at most 5R_2, and R_(m_0)<=R_2(4/5)^(m_0-2). On [m_0,M], M=floor(n/2), the sequence is log-convex; its maximum is at an endpoint. Also (2M-1)!!<=2^M M!, so

    R_M <= (n-1)2^M / binom(n-1,M)
        <= n(n-1)2^(M-n+1),

using that M indexes a largest binomial coefficient of row n-1, at least 2^(n-1)/n. The remaining O(n) summands thus have exponentially small total. Consequently S_n=O(1/n), with absolute constant. The intersection term in (8) satisfies a_(k-2)(n-2)<=a_(k-1)(n-1)/(n-2) by the same growth and monotonicity (k=2 gives zero for n>2). Substitution into (8) proves (3). Finally divide (3) by a_k(n)>=(n-1)a_k(n-1) and apply (2) to index k-1 at n-1, giving (4). For fixed k the first coupling theorem also gives the O_k(n^-2) conclusion directly. These estimates concern weighted histories, not uniform Dyck states.

## 6. Reproduction and open boundaries

Run python3 adaptive_lower_tail19.py from sims/ (imports the prior literal checker). Exact rational/integer tests: ten schedule inequalities and overhead, 6250 run-integral checks, 150 schedule sizes, 6959 weighted sign sums, 311207 indexed suffix maps and 17557 initial flips over all Dyck states through order 6 at several scales, and 54 exact primitive/decomposable bounds through order 10. See [checker](../sims/adaptive_lower_tail19.py) and [log](../sims/adaptive_lower_tail19.log). These are diagnostics, not the proof. The previous factor-two coupling has 11 Lean kernel-checked lemmas; the arbitrary-scale and primitive concentration extensions here are analytic and not claimed to be fully formalized.

The adaptive proof does not rely on the no-passive-import or consecutive-cluster assumptions. It does not settle the conjectural a_k(n) ~ (n-1)! (n log n)^(k-1)/(k-1)! for k>=3, nor the intermediate/central monotonicity gap to the upper-tail result. Primitive-state concentration localizes the unresolved low-k asymptotic to primitive states; it does not assert that every primitive-state polynomial is real-rooted. No independent review, exhaustive priority assessment or new completed-problem count is asserted.
