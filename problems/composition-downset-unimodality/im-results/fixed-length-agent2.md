# Fixed-length finiteness theorem for composition rank-unimodality

Agent 2, 2 December 2026. **Analytic partial theorem for Vatter, Conjecture 2.6.** This strengthens the [dominant-maximum](large-maximum-unimodality-agent2.md) and [strict-polygon dilation](greedy-dilation-agent2.md) theorems to arbitrary disparate scales, including the boundary where the largest capacity approaches half the total. The original unrestricted conjecture remains open. Independent mathematical review and full priority assessment pending.

## Statements

For a finite composition w=(a_1,...,a_l), let N=sum a_i, m=max a_i, F_w(x) count its distinct generalized subwords by weight, including the empty word, and f_n=[x^n]F_w. Coefficients are extended by zero to every integer. The central result is:

**Theorem A (fixed-length finiteness).** For every integer l>=1 there is an effectively computable integer N_0(l) such that every composition of length l and total weight N>=N_0(l) has a unimodal rank sequence. In particular, at each fixed length there are at most finitely many counterexamples to Vatter's conjecture; their existence is decidable by a terminating finite search. No numerical value of N_0(l) is claimed here. The proof does not assume comparability of the part sizes, monotonicity, bounded number of descents, or bounded lower gaps.

Consequently every nonconstant integral affine ray w(t)=(p_1 t+b_1,...,p_l t+b_l), p_i>=0, with at least one positive slope and all capacities positive for sufficiently large integer t, is eventually unimodal. The result also includes arbitrarily many hierarchically separated scales, not necessarily affine or polynomial in a parameter. If counterexamples of unbounded total weight exist, their lengths must tend to infinity along a subsequence; no fixed length can support an infinite family of counterexamples.

The principal new finite estimate is as follows.

**Theorem B (near-dominant finite criterion).** Choose one largest part m of a host of length l>=2, write w=L m R, W=N-m and C=W-m. Suppose C>=0, and let A be the largest remaining capacity. For some integer r>=0, call each remaining position with capacity greater than r a high position. Assume at least one high position and

    min_{remaining a_i>r}(a_i-r) > C,
    floor((C+l-1)/2)-1 <= A.                                (B)

Then F_w is unimodal. Moreover, writing Delta f_n=f_n-f_(n-1), every Delta^2 f_n<=0 for m+2<=n<=floor((N+l-1)/2). A separate exact earlier argument gives unimodality whenever C<0 (the largest part is then unique).

**Corollary C (two arbitrary large capacities).** Fix three lower blocks L_0,L_1,L_2 (possibly empty), their total weight D and maximum r (r=0 if D=0). For arbitrary positive integers a,b with min(a,b)>D+r, the host L_0 a L_1 b L_2 is rank-unimodal, without any restriction on a/b or their order. This extends the two equal maxima result to unequal maxima. For D=0 the statement holds for all a,b>=1.

## 1. Three elementary ingredients

Write q=1-x and S_m=x+...+x^m. The earlier [maximum-splitting proof](large-maximum-unimodality-agent2.md) established, for H=F_L, K=F_R and P=HK, the exact identity

    F_w=H+K-(1-S_m)HK,
    q F_w=q(H+K)-(1-2x)P-x^(m+1)P.                        (1)

For completeness, a word in the ideal either fits L, or has a unique first letter that fails in a greedy embedding into L. This letter fits m; its prefix fits L and its suffix fits R. If H counts the prefixes, the polynomial of first-failure prefix-plus-letter choices is S_m H-(H-1), since every nonempty word fitting L uniquely has an all-but-last prefix and a last letter. Hence F_w=H+(S_m H-H+1)K. The formula is valid even when L or R contains another occurrence of m.

The same earlier manuscript proves f_n>=f_(n-1) for n<=m by an explicit rank-raising injection. Here is a short reminder: partition words by whether they fit L. For a word fitting L append 1; for any other word increase its first letter failing L by 1. When original weight n-1<m, the increased letter is at most m and still fails L. The images are disjoint because an appended 1 either fits L or is the first failing letter, of value 1, whereas the other image has a first failing letter >=2. Both maps invert uniquely. Thus the prefix is nondecreasing. This applies to every host, including either factor of P. Since the factor containing A is nondecreasing through A and the other factor has nonnegative coefficients, the coefficient sequence p_n=[x^n]P is nondecreasing through A (extend by zero below rank 0).

We also need the universal upper-growth inequality for any rank polynomial K. A rank n word, n>=2, is mapped to rank n-1 by deleting its last part if that part is 1, otherwise decreasing its last part by 1. Each image has at most two preimages, and both operations preserve containment. Thus k_n<=2 k_(n-1) for n>=2; k_1<=1 and k_0=1. In coefficientwise polynomial order this gives

    (1-2x)(K-1) <= x.                                    (2)

In particular, for any nonnegative polynomial B, writing E=B(K-1), we have e_(i+1)<=2e_i+b_i for every integer i.

Finally, the [greedy interval decomposition theorem](greedy-dilation-agent2.md#1-disjoint-interval-product-expansion) gives the exact nonincreasing tail

    f_n<=f_(n-1) for n>floor((N+l-1)/2).                  (3)

Its short proof is repeated to make the use precise. A greedy embedding I=(i_1<...<i_j) is the earliest possible index for each successive letter. Put i_0=0 and d_s=max of capacities strictly between i_(s-1) and i_s, with max(empty)=0. The polynomial for words with precisely this greedy embedding is

    P_I(x)=product_s (x^(d_s+1)+...+x^(a_(i_s))),          (4)

zero if any interval is empty. The disjoint union of these classes yields F_w=sum_I P_I including P_empty=1. Each interval product is symmetric unimodal about center (sum_s(d_s+a_(i_s))+j)/2 <= (N+j)/2. This follows by the sliding-sum difference formula, inducting on the factors; the skipped intervals defining the d_s are disjoint. The full embedding and the embedding omitting only the last position group into the single interval product (1+S_(a_l)) product_(i<l) S_(a_i), centered at c=(N+l-1)/2. Every other class has center <=c. Hence each grouped term is nonincreasing at n>floor(c) and so is their sum. Reversal of a host preserves F by reversing every contained word.

## 2. A top-rank factorization with multiple large capacities

Let V have h positions of capacity >r, with lower blocks M_0,...,M_h between them. Write Z=weight V and use the reversed polynomial F_V^*(x)=x^Z F_V(1/x). For any integer D>=0 such that every high capacity a satisfies a-r>D, the coefficients in degrees d<=D (including zero extension at d<0) of F_V^* agree exactly with those of the formal series

    (1-x)^(-h) product_(i=0)^h F_(M_i)^*(x).             (5)

Indeed, a subword of weight Z-d, 0<=d<=D, must use every high position with a letter >r in every embedding: omitting that position or assigning it a letter <=r loses at least a-r>D weight. Hence the word has exactly h large letters, interspersed with lower subwords, each independently contained in its corresponding lower block. Conversely every such choice embeds. The decomposition at letters >r is unique, so it counts distinct words. Each high capacity contributes the reverse interval 1+x+...+x^(a-r-1), whose coefficients through D equal (1-x)^(-1). The independent lower choices contribute their reversed rank polynomials. This proves (5), also for h=0, where it is exact at all degrees.

An immediate consequence is that the truncated reversed coefficients of a product of rank polynomials with a combined h high positions have the form v_d=[x^d]V_0(x)/(1-x)^h for V_0 nonnegative, so v is nondecreasing for h>=1 and has nonnegative second differences for h>=2, including across d=0. We use only the indicated truncation, not an assertion about the whole reversed polynomial.

## 3. Proof of the finite near-dominant criterion

Take w=L m R as in Theorem B. Let h be the total number of high positions in L,R; by hypothesis h>=1. For n>=m+2 put d=W-n. The coefficients p_n,p_(n-1),p_(n-2) in (1) correspond to reversed degrees d,d+1,d+2, all at most C. By (5) they equal v_d,v_(d+1),v_(d+2) for v the coefficient sequence of a nonnegative polynomial divided by (1-x)^h. Reading second differences in (1) gives

    Delta^2 f_n = [x^n]q^2(H+K)
              - (v_d-3v_(d+1)+2v_(d+2))
              - (p_(n-m-1)-p_(n-m-2)).                  (6)

The last parenthesis is nonnegative when n<=floor(c): the low index n-m-1<=floor((C+l-1)/2)-1<=A, so this follows from Section 1. We now show that the first two terms of (6) sum to a nonpositive quantity for every n>=m+2, independently of this low-index bound.

### 3.1 High positions on both sides

Each side has weight at least one high capacity >C. Therefore weight L and weight R are both strictly less than W-C=m, and [x^n]q^2(H+K)=0. Here h>=2. Since v has nonnegative nondecreasing differences,

    v_d-3v_(d+1)+2v_(d+2)
       = 2 Delta v_(d+2)-Delta v_(d+1) >=0.

### 3.2 All high positions on one side, with h>=2

By symmetry of (1) call the side with high positions H, the fixed side K. Let E=weight of the side K; E<m because the other side has a high capacity >C. Thus [x^n]q^2 K=0. In degrees <=C the reversed H coefficients equal u_i=[x^i]U_0/(1-x)^h by (5); the reversed P coefficients equal v_i=[x^i]U_0 K^*/(1-x)^h, with K^*=x^E K(1/x). As K(0)=1, decompose K^*=x^E+J with J nonnegative. Put v'_i=[x^i]U_0 J/(1-x)^h, so v_i=u_(i-E)+v'_i. For z=d-E, direct cancellation in (6) gives

    [x^n]q^2 H - (v_d-3v_(d+1)+2v_(d+2))
      = u_(z+1)-u_(z+2) - (v'_d-3v'_(d+1)+2v'_(d+2)). (7)

The first term is nonpositive as u is nondecreasing; the subtracted quantity is nonnegative as v' has nonnegative nondecreasing differences. All indices on the left are within the truncation in (5), or below zero where both series vanish.

### 3.3 Exactly one remaining high position

Again call its side H and write H=F_(M_0 a M_1) with a>r. Let B=F_(M_0) F_(M_1), whose degree is D_0=weight M_0+weight M_1. Put D=D_0+E, and define B^*=x^(D_0) B(1/x), so the reversed H coefficients are u_i=[x^i]B^*/(1-x). In the notation of (7), the differences of u and v' are the coefficients of B^* and B^* J respectively. If Q=B(K-1), then B^* J=x^D Q(1/x). Put i=D-d-2. The negative of the right-hand side of (7) is precisely

    b_i+2 q_i-q_(i+1),

where here b_i=[x^i]B and q_i=[x^i]Q (not the polynomial q=1-x). To see this, u_(z+2)-u_(z+1)=[x^(d-E+2)]B^*=b_(D_0-d+E-2)=b_i, and 2 Delta v'_(d+2)-Delta v'_(d+1)=2q_i-q_(i+1). The expression is nonnegative by (2) convolved with B. This handles the potentially delicate case of two large capacities of equal or unequal size; convexity of the reversed series is not assumed when h=1.

Equations (6)-(7) now give Delta^2 f_n<=0 throughout m+2<=n<=floor(c). The prefix through m is nondecreasing, the intervening differences (beginning at m+1) are nonincreasing, and the tail after floor(c) is nonincreasing by (3). These three consecutive ranges imply unimodality; if the middle range is empty or consists of one difference, the conclusion is immediate. Theorem B is proved.

For Corollary C, take m=max(a,b) and A=min(a,b). If C=A+D-m<0, use the earlier dominant-maximum result. Otherwise C<=D, the only other high capacity is A with A-r>D, and l<=D+2, giving floor((C+l-1)/2)-1<=D<=A. Hence Theorem B applies. There is no assumption on the gap between a and b.

## 4. Strict-polygon profiles with lower scales

We prove an asymptotic lemma that permits capacities tending to infinity on any slower scales. Consider an arbitrary sequence of length-l hosts w^(t) with N_t=weight w^(t) tending to infinity, and assume each normalized capacity a_i/N_t converges to p_i>=0, sum p_i=1. Let S={i:p_i>0}, k=|S|, and suppose max p_i<1/2. Then k>=3. Denote the other positions as low and write W_0=sum_(i notin S) a_i=o(N_t); the maximum low capacity r (zero if there are no lows) is also o(N_t). We suppress the index t. We will prove that every host in the sequence is unimodal for all sufficiently large t.

### 4.1 Interval splines and exact finite differences

For positive real lengths A=(A_1,...,A_j), write h_A(z)=1_[0,A_1]*...*1_[0,A_j](z), with convolution using Lebesgue measure. For j>=2 this is the familiar unnormalized interval spline; its truncated-power formula is

    h_A(z)=1/(j-1)! sum_(J subset [j]) (-1)^|J|
                           (z-sum_(i in J)A_i)_+^(j-1). (8)

The formula follows by iterated integration. Its symmetry center is V/2, V=sum A_i; it is positive on (0,V). With B=max A_i, R=V-B, if B>=R the function is strictly increasing on (0,R), constant on [R,B], and strictly decreasing on (B,V). If B<R it is strictly increasing on (0,V/2) and strictly decreasing on (V/2,V), with strictly signed first derivatives on these open halves (j>=3). Here is an induction proof of the required signs. For j=2 the convolution is a trapezoid. For larger j, let g convolve all the lengths except B, so h'_A(z)=g(z)-g(z-B). If B>=R, positivity of g on (0,R) and its support give the increasing part and plateau. If B<R and 0<z<V/2, z lies in (0,R) and is strictly closer than z-B to the center R/2 of g; the plateau width of g is strictly less than B, since its largest length B'<=B and R>B'. Thus the difference is positive. Reflection gives the negative sign. Moreover, in this strict-polygon case,

    h_A''(V/2)=2 g'(V/2)<0.                               (9)

Indeed V/2 lies strictly between max(B',R/2) and R; there g is in its strictly negative derivative region. If j=3, g is a trapezoid whose slope there is -1. If j>=4 use the induction derivative statement, also when the largest remaining length dominates. The second derivative is continuous near the center: for j>=4 this follows from (8), and for j=3 no subset sum equals V/2 (singletons below, pairs above).

For integers L_i>=1 let U_L=1+x+...+x^(L-1). For j>d, d=1,2, exact numerator expansion gives

    [x^b](1-x)^d product_(i=1)^j U_(L_i)
       = sum_(J subset [j]) (-1)^|J| binom(b-sum_(i in J)L_i+j-d-1,j-d-1), (10)

where a summand is zero when b-sum L_i<0. For j>=d+2, putting A_i=L_i/N and z=b/N, this equals

    N^(j-d-1) h_A^(d)(z) + O_l(N^(j-d-2)).              (11)

The error is uniform for |b|<=2N, 1<=L_i<=N and j<=l: for e=j-d-1>=1, the binomial with nonnegative integer argument y is a polynomial with leading term y^e/e!, and the remaining coefficients have degree <=e-1; y<=2N. For negative y both contributions are zero. Thus explicit constants depend only on l. If j=d+1, the summands in (10) are step indicators and the corresponding derivative in (8) agrees exactly whenever z avoids the subset-sum knots. If j<=d the product after multiplication by (1-x)^d is a sparse numerator times (1-x)^(d-j), with coefficient absolute bound <=2^d. In all cases a uniform bound is O_l(N^max(j-d-1,0)). No division by the lengths occurs. These facts remain valid if an additional nonnegative polynomial factor is multiplied: convolve with its coefficient sequence, multiplying uniform bounds by its value at 1, and shifting b by its exponents.

### 4.2 Separate high and low embedding positions

Use the disjoint expansion (4). In any nonzero class with j chosen high positions, extract its j high interval factors as monomial shifts times U_(L_i). All low interval factors have total coefficient sum at most

    T=product_(i notin S) a_i >=1.

Indeed each selected low interval has length at most its capacity, and omitting low positions only removes factors >=1. The full embedding has low factor sum exactly T. There are at most 2^l classes. This simple relative bound is essential: T may grow without bound at arbitrary rates, so estimates based on a fixed low polynomial would not suffice.

For each class choosing all k high positions, every skipped slot is low. Every high width is a_i-d_s=a_i+O(r), hence divided by N converges to p_i. The combined monomial shift from high lower endpoints and every monomial of the low product is at most W_0+k: the skipped segments defining d_s and the chosen low positions are disjoint. In particular every shift divided by N tends to zero, uniformly over the finitely many classes and over the possibly growing low supports.

Choose delta>0 small enough that max p_i<1/2-3 delta and the second derivative in (9) is bounded above by a strictly negative constant on [1/2-2 delta,1/2+2 delta] for the limiting lengths (p_i:i in S). The first derivative has a strictly positive minimum on [1/(2l),1/2-delta]. Continuity in the lengths and the argument follows directly from (8); for k=3 and d=2 the chosen central neighborhood avoids every knot, uniformly for lengths sufficiently close to the limit. By shrinking delta if needed, the shifts and width perturbations just described preserve the strict signs with a uniform positive margin for sufficiently large t. From (10)-(11), each monomial of each class choosing all high positions then contributes at least eta N^(k-2) to its first difference for m<n<=N(1/2-delta), and at most -eta N^(k-3) to its second difference for |n/N-1/2|<=delta, for some eta>0 and sufficiently large t. Here n/N>=1/l in the first range, and in the central range the k=3 step formula is exact. Multiplication by its low coefficient and summation preserve these bounds. In particular the full embedding alone supplies the respective magnitudes eta T N^(k-2) and eta T N^(k-3); all other all-high classes have the same respective signs.

### 4.3 Lower-order classes cannot reverse the signs

If a class omits at least one high position it has j<=k-1 selected high intervals, regardless of how many low positions it chooses. Its first difference is O_l(T N^(k-3)) by (10)-(11), and for k>=4 its second difference is O_l(T N^(k-4)). Summing over <=2^l classes, these are smaller by a factor O_l(1/N) than the all-high lower bounds, even if some of the remaining high widths are o(N). Thus the first differences are strictly positive in the indicated left range, and when k>=4 the second differences are strictly negative in the central range.

For k=3 we must show that all classes omitting a high position contribute zero second difference in a fixed sufficiently small neighborhood of N/2, not merely that their coefficients are bounded by O(T). A class choosing at most one high has degree <=max a_i+W_0, which is below N(1/2-delta)-2 for all sufficiently large t; hence its second difference vanishes there. A nonzero class choosing exactly two high positions omits exactly one high. If the omitted high is after the last selected position, there is no high skipped maximum in the selected intervals. Its two high interval shifts are o(N), their widths divided by N tend to p_i,p_j, and the only four possible support clusters of its second difference, after low convolution, have normalized centers 0,p_i,p_j,p_i+p_j. If the omitted high precedes a later selected position, the first selected position after it must be another high, say with index v: a low could not exceed the skipped high capacity. The high skipped maximum is then the omitted high (index u), and the corresponding interval has width a_v-a_u>0. All other skipped maxima are low. The combined shift divided by N tends to p_u, one width divided by N tends to p_v-p_u (possibly zero), and the other tends to p_z for the third high index z. The four support clusters of the second difference have normalized centers p_u,p_v,p_u+p_z,p_v+p_z. This follows exactly from (1-x)^2 U_(L_1)U_(L_2)=(1-x^(L_1))(1-x^(L_2)), convolved with the low product supported on an interval of width at most W_0=o(N). In either case all singleton limits are strictly below 1/2 and all pairs strictly above 1/2, since there are three positive lengths summing to one with each below half. The central neighborhood can be chosen to avoid every such cluster for large t. The omitted high cannot be followed first by a low selected position (that interval is empty), so these cases exhaust the nonzero classes. The strict negative central second-difference conclusion follows also for k=3.

### 4.4 Combining the three intervals

For sufficiently large t, the prefix through m is nondecreasing (Section 1). The first differences from m+1 through floor(N(1/2-delta)) are strictly positive. For n from floor(N(1/2-delta))+1 through floor((N+l-1)/2), the second differences are strictly negative, since this lies in the central neighborhood for large t. The tail after floor((N+l-1)/2) is nonincreasing by (3). Consequently the sequence is unimodal. This proves the mixed-scale strict-polygon lemma. It also shows the first mode lies at N/2+o(N): for arbitrarily small fixed delta satisfying the conditions above, every sufficiently large host strictly increases near N(1/2-delta), and its first mode is at most floor(c). This assertion concerns only strict-polygon limiting profiles.

## 5. Compactness proves Theorem A

Suppose some fixed length l admits nonunimodal hosts of arbitrarily large total weight. Select a sequence with N_t tending to infinity. By compactness of the closed (l-1)-simplex, pass to a subsequence with a_i/N_t -> p_i>=0 and sum p_i=1. Put M=max p_i.

* If M>1/2, then for all sufficiently large t the largest part is strictly larger than the total of the others. The one-maximum result in the [earlier manuscript](large-maximum-unimodality-agent2.md) applies.
* If M=1/2, take r=max of capacities in positions with p_i=0 (zero if none). Every other position with positive limiting proportion has capacity of order N_t; r=o(N_t). The maximum m occurs at one of the positive positions, and at least one other positive position remains. If C=N_t-2m<0 use the same dominant result. Otherwise C=o(N_t), so every remaining high capacity a_i (precisely the positive positions eventually) satisfies a_i-r>C, and the largest remaining capacity A is of order N_t. The second condition in (B) follows because l is fixed. Theorem B gives unimodality.
* If M<1/2, Section 4 gives unimodality.

Every possible limiting profile leads to a contradiction. Hence only finitely many hosts of each length can fail unimodality. This establishes the existence claim, for l=1 as well (trivially an interval), and proves the affine-ray consequence. In particular no counterexample sequence of fixed length can escape along a nonlinear or mixed-scale direction.

## 6. Effectivity: a terminating rational-cover algorithm

The compactness argument can be made effective; the following is an algorithmic existence proof of a computable threshold, not a practical numerical estimate.

Fix l>=2. Enumerate rational open boxes in the normalized capacity simplex, together with the certificates below. Each accepted box has an explicit integer threshold N_box and every integer host of normalized profile in that box, N>=N_box, is certified unimodal. We use only finite rational inequalities and polynomial inequalities on rational compact boxes or intervals. Such inequalities can be checked by the effective decision procedure for real closed fields (equivalently, for the strict inequalities with positive margin used below, subdivision with rational polynomial interval bounds suffices). No undecidable integer-polynomial search is involved.

1. Dominant certificate: some normalized coordinate is uniformly >1/2 on the box. Take N_box=1.
2. Boundary certificate: specify a high subset S of size >=2, rational lower bound L>0 for all its coordinates, rational upper bound R>=0 for the low coordinates (or zero if none), and lower bound (1-C_0)/2 for the maximum coordinate, where 0<=C_0<L-R. Require also R<L and the maximum attained in S. Then whenever C>=0, all other high capacities satisfy a_i-r >= (L-R)N > C_0 N >= C and A>=LN. Choose N_box so that (C_0 N+l-1)/2-1<=LN for N>=N_box; this is effective since C_0<L. Section 3 applies, and C<0 is separately dominant. Every limiting profile with max=1/2 has a relatively open neighborhood admitting this certificate: choose S its positive support and choose R,C_0 small compared with its smallest positive coordinate.
3. Strict-polygon certificate: specify S of size k>=3, a positive rational central half-width delta and rational margin eta>0. Specify rational bounds on the high normalized widths a_i/N-d_s/N and on the total shift s/N of all-high classes. These follow from box bounds on a_i/N and W_0/N, since 0<=d_s<=r<=W_0 and 0<=s<=W_0+k. For example, for N>=k/epsilon, a bound W_0/N<=epsilon yields shift <=2epsilon. Require all high width lower bounds positive, and verify on the resulting compact width-and-argument boxes that h'_A(z)>=2eta whenever n/N is in [1/l,1/2-delta] and z differs from n/N by an allowed shift; and h''_A(z)<=-2eta for |n/N-1/2|<=delta and the same shifts. These are finitely many piecewise polynomial inequalities by (8), with rational data. Require also max high capacity/N+W_0/N < 1/2-delta with positive margin; when k=3 require each of the four normalized support centers for a two-high class described in Section 4.3, thickened by the error allowed by the low capacity sum and O_l(1/N), to avoid [1/2-delta,1/2+delta]. This is a finite rational separation check: the exact offsets differ from the displayed singleton/pair sums of the actual high normalized capacities by at most W_0/N+O_l(1/N), and the low product support has width <=W_0/N. Include enough room for floor(c)/N<=1/2+delta and the degree-plus-two bound for one-high classes. For k=3 verify the all-high central derivative only off knots (the same singleton/pair separation holds). Every strict-polygon limiting profile has a relatively open neighborhood passing these checks with rational data, by (8)-(9) and the strict inequalities at the limiting profile (all its low coordinates zero). Choose N_box explicitly large enough to absorb the binomial errors and the lower-order bounds in Sections 4.1-4.3: each binomial error constant is obtained by expanding the finite polynomial product, and summing over at most 2^l classes. Enforce also the required rational bounds on k/N, l/N and 2/N. The proof of Section 4 then applies uniformly to every host in the box.

For clarity, these certificates can be enumerated as a dovetailed list of rational boxes, all rational auxiliary margins/bounds, and integer thresholds. Each check is finite and sufficient by the displayed proof. If using real quantifier elimination, the universal quantifiers range over the compact boxes of real width and rank variables, with positive-part powers or step indicators split into their finitely many sign regions. Thus acceptance is effective even without any numerical spline implementation. Every point of the closed simplex has some accepted relatively open box containing it: the three cases exhaust the simplex, and at a strict profile one can choose rational bounds arbitrarily close to its actual positive lengths and make the low-coordinate bounds arbitrarily small. Compactness provides a finite subcover by accepted boxes. After each finite batch of accepted boxes test coverage of the closed simplex by their union, again a finite rational linear inequality feasibility test (or real quantifier elimination). This eventually succeeds. The maximum of the finite thresholds is N_0(l). It follows that enumerating the finitely many compositions of length l and weight below N_0(l), calculating each rank sequence by the greedy recurrence, decides the fixed-length conjecture. This argument asserts neither a small threshold nor a completed exhaustive decision for any new specific length.

## 7. Source scope and reproducibility

V. Vatter, *An assortment of problems in permutation patterns: unimodality, equivalence, derangements, and sorting*, DMTCS 28:1 no. 10 (2026), [DOI](https://doi.org/10.46298/dmtcs.17543), [arXiv:2602.16355](https://arxiv.org/abs/2602.16355), Conjecture 2.6 asks for rank-unimodality of every composition ideal. Checked the current published problem and the recent literature on 2026-12-02. L. Chen, [SSRN 7385218](https://ssrn.com/abstract=7385218), revision 6 October 2026, proves the full arbitrary-capacity result for hosts with at most six parts and restricted tail log-concavity results. Y. Zhang and Z. Zhang, [arXiv:2611.28619](https://arxiv.org/abs/2611.28619), prove the one-descent and bitonic cases, without length/size restrictions. Those results are not subsumed as exact finite theorems by Theorem A. The scoped search did not locate a fixed-length finiteness theorem allowing zero limiting proportions and the dominant half-total boundary. External priority assessment remains pending.

[Exact replay](../sims/fixed_length_agent2.py) independently evaluates rank polynomials and tests the near-dominant criterion, the top-rank factorization, unequal two-large capacities and mixed-scale hosts. Exact replay on 2026-12-02 passed 403 qualifying (host, threshold) tests over all hosts of lengths 2 through 6 with capacities in [1,5], 945 additional seeded qualifying near-boundary profiles, 1,500 reversed-coefficient truncation checks, 1,360 two-large tests over arbitrary lower blocks of combined weight <=5 with equal and unequal high capacities in both orders, and 1,077 seeded strict-polygon mixed-scale hosts with three through nine large positions and diverging smaller parts. The finite computations are diagnostics only; Theorems A and B have analytic proofs. No new original-problem verified count; the full Vatter conjecture remains unresolved. The new reduction means that any proof for all fixed lengths reduces, effectively, to finite but potentially very large searches. The next objective is a usable cutoff in length, a direct proof in the finite exceptional region, or a method uniform also as length grows.
