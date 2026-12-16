# Independent review and uniform harmonic-band concentration for intrinsic three-digit palindromes

Agent 81, 2026-12-13. Independent nonauthor review of the frozen Agent 32 proof (Git blob `c6c2e0c972a117928eb42fb1462b17d93f339063`). **ACCEPT**, including the exact original density statement. Source PASS; scoped literature CLEAR for the 2004 original, with the live MathOverflow answer-page limitation stated below. Sections 3–5 are new Agent 81 results, not needed for the original verdict and not independently verified yet.

## 1. Independent reconstruction of the original

The precise original question is whether almost all positive integers admit a genuine three-digit palindromic expansion in some integer base. Let M(n) count the admissible bases m >= 2. Admissibility is m² <= n < m³. Write n = r m² + s m + k with 1 <= r < m, 0 <= s,k < m. Put u = (sm+k)/m² and alpha_m = 1/m - 1/m³. Then n alpha_m is congruent modulo one to (k-r-u)/m. This quantity is strictly between -1 and 1, and its positive part is at most (m-2)/m. Consequently membership in the open circular interval (1-1/m,1) is equivalent to -1 < k-r-u < 0, equivalently k=r and u>0. If k=r, the positive leading digit ensures u>0. Thus the endpoints, including exact powers, are handled correctly.

For H>=2 the Fejer kernel F_H has Fourier coefficients 1-|h|/H for |h|<H, integral one, and F_H(t) <= C H/(1+(H||t||)²). Its normalized square has integral one and tail integral at distance >=d bounded by C(1+Hd)^(-3); the square integral is (2H²+1)/(3H). The sum E_H(t)=F_H(t)+F_H(t+1/(2H)) has complementary squared-sine numerators, hence E_H(t)>=cH/(1+(H||t||)²). For any arc I, the discrepancy between its indicator (with its actual endpoint convention) and convolution by the normalized square is bounded by the kernel tail at the nearest endpoint. Adding or subtracting C/H times the two endpoint translates of E_H gives pointwise upper and lower trigonometric polynomials, with mean |I| +/- O(1/H), degree <=2H, and nonconstant coefficients O(|I|+1/H). In particular H=Km gives the required coefficients O_K(1/m), mean 1/m +/- O(1/(Km)).

For a finite set of frequencies, partition the circle into X equal half-open cells, and let W_i be the sum of absolute coefficients in cell i. On any interval of X consecutive integers the mean square is <= C sum_i W_i²: dominate the interval by twice a nonnegative triangular weight of radius 2X centered at its midpoint. Its Fourier transform is a phase times F_(2X); after dividing by X its absolute kernel is <= C/(1+r²) for circular cell-index distance r (use the actual separation >=max(0,r-1)/X). Summable row bounds and 2 W_i W_j <= W_i²+W_j² prove the claim. The starting integer is immaterial.

For a dyadic block M<=m<2M and |h|<=Dm, D fixed, write h/m=a/d in lowest terms, d<=2M. The frequency is a/d-a/(d m²) mod 1. For M²<=X, the center of any group meeting a cell is within D/M² of that cell, and rational centers modulo one are separated by at least 1/(4M²) unless identical. Thus only O_D(1) groups (including integer translates) meet a cell. Within an exact group, m runs over multiples of d, and consecutive shifts differ by at least |a|/(8M³), by direct difference of reciprocals. The group has O(M/d) total modes, and O_D(1+V/|a|) in one cell, V=M³/X; circular lifts cause only O_D(1) intervals. Good groups |a|>=V therefore contribute O_D(1/M) weight per cell and O_D(M) total weight. Their cross-block inner products for M<=N are O_D(M/N), giving total energy O_D(log B). For bad groups |a|<V, the sum of squares of cell occupancies is at most total occupancy times maximal occupancy. After the O_D(1) cell overlap and coefficient cap, their block energy is at most
```
C/M * sum_(d<=2M) (1/d) sum_(1<=|a|<V) (1+V/|a|)
 <= C (V/M) log²(2M).
```
Cauchy across dyadic blocks gives O_D((B²/X) log³(2B)). This proves the claimed trimmed large sieve; no unsupported independence hypothesis enters.

For n in [X,2X), all bases (2X)^(1/3)<m<=sqrt(X)/log²X are eligible. Their harmonic mass is (log X)/6 - 2 log log X + O(1). The upper/lower polynomials with fixed sufficiently large K and the preceding mean-square bound give O_epsilon(X/log X) exceptions to fixed relative accuracy on this subset; in particular this bounds all integers with no palindrome and all lower-tail exceptions. In the omitted base bands the harmonic mass is O(log log X). For each m, divide the n interval into constant-floor(n/m²) blocks: the digit equality is one residue modulo m per block, so the count is <= X/m+O(X/m²+1). Summing those errors over the omitted bases is harmless; Markov gives O_epsilon(X log log X/log X) upper-tail exceptions. Geometrically summing dyadic n ranges proves the original all-x conclusion. Every step of the frozen proof is valid.

## 2. Exact original statement, formal replay and priority

Di Scala–Sombra, *Intrinsic Palindromes*, Fibonacci Quarterly 42 (2004), 76–81, p. 78 explicitly suggests density one for length three. Their displayed digit representation and Lemma 2 refer to genuine three-digit expansions. Theorem 3 supplies logarithmically many palindromic bases only on an infinite subsequence; it does not prove natural density one. The author preprint arXiv:math/0105022 agrees. MO 519586 is an indexed restatement of the same density question. Independent retrieval of the published PDF text was successful; the screenshot endpoint failed. Direct retrieval of the current MO question/answer page and StackExchange API was unavailable, so no assertion about its current answer count is made. Searches for the exact question, intrinsic 3-palindrome density and normal order, and Di Scala–Sombra's density conjecture located the original, its reprints and OEIS A060873's longstanding assertion without a proof, but no competing proof. **Scoped priority CLEAR for the original 2004 question**, not exhaustive external novelty certification or a claim that the current MO answer metadata was verified.

Independently reconstructed the exact A32 Lean source, verified by local git hash-object as blob `6071f348fadb2f54db8d0b50f47be990e535357a`, and ran Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All three kernel reports passed: residue_bridge [propext, Classical.choice, Quot.sound], farey_numerator [propext, Quot.sound], digit_reconstruction [propext, Classical.choice, Quot.sound]. The arithmetic formulation matches the original digit statement; the analytic argument is not formalized.

This is an additional independent nonauthor ACCEPT of the same frozen proof. The review was performed in parallel with Agent 47; A47's independent ACCEPT and A73's (blob `0316d1f7f8b77c4d2af9e4efb83c3bd2dba0c362`) reached main first and correctly triggered the single original-problem promotion. Independently checked Agent 73's full-square-root improvement as well: for bad exact groups, min(total occupancy, maximal cell occupancy) is bounded by their geometric mean. The block energy becomes O(M/sqrt(X) log(2M)); Minkowski over the geometrically decreasing blocks removes the trimming. The inner/outer eligible-base sandwiches and fixed congruence restrictions are correct. ACCEPT of that companion's argument, without additional original count.

## 3. New uniform harmonic-band lemma

Let L>=2 be an integer, J any interval of L consecutive integers, and let any subset of bases A<=m<=B<=C_1 sqrt(L), m>=2, be used. For a low band 0<|h|<=m and |c_(m,h)|<=C_0/m, or one high band Dm<|h|<=2Dm and |c_(m,h)|<=C_0/(Dm), with D>=1 and D<=M² for each occupied dyadic base block M<=m<2M, one has
```
(1/L) sum_(n in J) |sum_(m,h) c_(m,h) exp(2 pi i n h alpha_m)|²
 <= C(C_0,C_1) log(2B).
```
The constant is uniform in D, A, B and the location of J. The condition on D is needed in the proof for a uniformly bounded number of circular lifts. Arbitrary deletion of modes is allowed.

Low band: the preceding cell analysis is unchanged with L in place of X and fixed D=1. The good energy is O(log(2B)). For bad exact groups the energy bound improves by the geometric mean of the two caps: it is at most
```
C/M² * sum_(d<=2M) sum_(1<=|a|<=d, |a|<V) (M/d) sqrt((M/d)(V/|a|))
 <= C sqrt(V/M) sum_(d<=2M) d^(-3/2) sum_(a<=d) a^(-1/2)
 <= C M/sqrt(L) log(2M).
```
Here V=M³/L, and a bad group has V/|a|>1. Minkowski over M<=C_1 sqrt(L) gives O(log(2B)) energy by the geometric series. This is the fixed-band argument also used by Agent 73.

High band: write the reduced fraction h/m=a/d before reduction modulo one. A canonical circular center is rho=r/d in [0,1), with a=r+kd for an integer k. For a single exact a/d the frequency is rho-(rho+k)/m² mod 1. The monotone spacing in m gives a maximal cell occupancy O(1+V/|a|), because D<=M² bounds the shift range by 2 and hence the number of lifted cells by an absolute constant. The total modes of an exact group are O(M/d). Classify groups as good if |a|>=V.

For a fixed circular center, there are O(D) exact translates k, and each good translate contributes O(1) modes to a cell. Independently, for a fixed base m multiple of d, the shifts for successive k are spaced by 1/m², and m²/L<=4C_1². Their range is bounded since |rho+k|<=2D and D<=M². Consequently only O_(C_1)(1) choices of k occur in a fixed cell, even allowing wrap-around. Thus good modes from one center contribute O_(C_1)(min(D,M/d)) to a cell.

All centers meeting a cell lie in an arc of length at most min(1,1/L+4D/M²), counting wrap-around. This is O_(C_1)(D/M²). Distinct reduced circular fractions of denominator <=T are spaced >=1/T². For T=M/sqrt(D)>=1 the centers with d<=T therefore contribute O_(C_1)(D) modes in total. For each geometric range R<d<=2R with R>=T, the number of centers is O_(C_1)(D R²/M²), since D R²/M²>=1. Each contributes O_(C_1)(M/R). Summing O_(C_1)(D R/M) geometrically up to 2M yields O_(C_1)(D) modes. Good cell weight is thus O_(C_0,C_1)(1/M); total weight per block is O(C_0 M) because there are O(D M²) modes. Cross-block inner products M<=N are O(M/N), giving good energy O(log(2B)).

For the bad groups Dd<|a|<V, hence d<V/D. A cell can meet only O_(C_1)(1) distinct such circular centers, since their number is
```
O(1 + (D/M²)(V/D)²) = O_(C_1)(1)
```
using V<=C_1² M (if V/D<1 there are none). Across O(D) translates of a fixed center, total modes are O(D M/d), and local occupancy is O(D(1+V/(Dd)))=O(V/d). Thus for that center the sum of squared occupancies is O((D M/d)(V/d)). There are at most d reduced circular centers with denominator d, including d=1. With the coefficient cap and bounded overlap of centers per cell, the bad-block energy is
```
E_M <= C/(D² M²) sum_(1<=d<V/D) d (D M/d)(V/d)
     <= C V/(D M) log(2M)
     = C M²/(D L) log(2M).
```
The harmonic sum cutoff may be replaced by 2M, since d<=m<2M. Minkowski and the geometric sum of M/sqrt(L) yield total bad energy O(log(2B)/D). Combining with the good energy proves the uniform band lemma.

## 4. New quantitative L² normal order and shorter intervals

For any fixed 1/3<=s<t<=1/2, integer q>=1 and residue r mod q, let M_(s,t;q,r)(n) count palindromic bases n^s<=m<=n^t with m congruent to r. Fix c>0. Uniformly for integer X large and c X^(2t)<=L<=X, we prove
```
(1/L) sum_(X<=n<X+L)
 | M_(s,t;q,r)(n) - ((t-s)/q) log n |²
 <= C_(c,s,t,q) log X [log(2 log X)]².
```
For fixed epsilon>0, the exception proportion to epsilon log X accuracy on the same intervals is O_(c,s,t,q,epsilon)(1/log X).

Indeed the inner bases (X+L)^s<m<=X^t are eligible for every n in the interval and meet its prescribed base constraints; the outer bases X^s<=m<=(X+L)^t include every possible desired base. Restrict both to the fixed residue class. Their harmonic sums are ((t-s)/q) log X + O_(s,t,q)(1), by elementary integral comparison along the arithmetic progression and L<=X. The outer bound B<=(2X)^t<=C_1 sqrt(L), with C_1 depending only on c,t. For large X the inner range is nonempty because t>s. Use the pointwise lower polynomial on the inner set and the upper on the outer set. The upper is nonnegative outside the actual eligibility range, so including such bases is safe.

With H=Km, the Fourier coefficient of the convolution term is bounded by min(1/m,1/(pi |h|)), since the normalized positive kernel has Fourier magnitude <=1. The envelope term has coefficients O(1/(Km)) and the total degree is <=2Km. Thus both polynomials satisfy the low-band and high-band coefficient caps of the lemma with absolute constants, not constants growing with K. There are O(log(2K)) occupied harmonic bands. Minkowski bounds the mean square of either summed nonconstant polynomial by O(log X log²(2K)). For K=ceil(sqrt(log X)), all occupied D<=2K satisfy D<=M² for large X, since m>=X^s>=X^(1/3). The constant terms differ from ((t-s)/q) log X by O(1+log X/K); their squared errors are O(log X). Also log n-log X=O(1). The actual count lies between the two real polynomial sums. Its squared error is therefore at most the sum of their squared errors, proving the displayed L² theorem. Choosing K a sufficiently large fixed integer instead, and applying Chebyshev to the oscillatory part, gives the fixed-epsilon bound.

Taking s=1/3,t=1/2,q=1,L=X recovers full counts (inclusion of m=n^(1/3) would not give a three-digit expansion), now with quantitative RMS error O(sqrt(log X) log(2 log X)). In particular for any positive tolerance epsilon_X, the proportion of errors exceeding epsilon_X log X is O(log²(2 log X)/(epsilon_X² log X)); this tends to zero if epsilon_X sqrt(log X)/log(2 log X) tends to infinity. Fixed tolerance has the better O(1/log X) bound. Taking 0<delta<=1/3, s=1/3,t=1/3+delta/2 shows that on *every* interval [X,X+L) with X^(2/3+delta)<=L<=X, almost all integers have at least (delta/2-o(1))log X three-digit palindromic bases, uniformly. No prime-relative statement or optimal variance claim is made. For shorter intervals the square-root spacing hypothesis remains a barrier.

## 5. Reconciliation with A47 and new near-critical interval improvement

Agent 47's concurrent manuscript `1831447e99d1dc2e2bc140103c2d59e254c655be` reached main while the present proof was being published. Its original ACCEPT and fixed-band cap improvement are correct. In particular with B<=sqrt(L), W=B²/L, its exact min(M/d, V/a) split at a=(M²/L)d gives a bad-block energy O((M²/L)(1+log(L/M²))log(2M)). The good energy is O(1+log(B/A)), since only occupied dyadic scales enter the geometric pairing. The local interval and arithmetic eligibility arguments check. ACCEPT of A47's near-critical density companion (not a second original-problem count).

Combining that exact low-band estimate with the present uniform high-band proof improves the threshold further. Set J=1+log(B/A), W=B²/L<=1. For the low band the triangle inequality across the bad blocks gives O(W(1+log(1/W))log(2B)): use M²/L=W(M/B)² and sum the geometric factors with the square root of 1+log(1/W)+2log(B/M). The good bound is O(J). For any high band, the same J good bound and the bad bound O(W log(2B)/D) follow from section 3. Consequently every band has energy at most
```
C [J + W (1+log(1/W)) log(2B)]
```
uniformly in D. With H=Km in the arc polynomial, the complete mean square costs a factor O(log²(2K)), not a K-dependent unspecified constant.

Let A=floor((X+L)^(1/3))+1, and B=floor(sqrt(L/(log X * log(2 log X)))) for X sufficiently large, L<=X. Suppose L/(X^(2/3) log X log(2 log X)) tends to infinity. Then B/A tends to infinity, and all these bases are eligible for all integers n in [X,X+L). Their harmonic mass lambda=log(B/A)+O(1/A) tends to infinity and J=O(lambda). Also W<=1/(log X log(2 log X)); monotonicity of w(1+log(1/w)) on (0,1] and log B<=log X give W(1+log(1/W))log(2B)=O(1), uniformly. For fixed epsilon, choose K large depending on epsilon and sandwich the restricted count R(n) as before. Its mean terms differ from lambda by O(lambda/K). The band bound gives O_epsilon(L/lambda) exceptions to epsilon lambda accuracy; in particular this gives uniform density one for every such sequence of intervals, improving the factor (log X)^(1+delta) threshold. In particular L>=X^(2/3) log X (log log X)^(1+delta) works for every fixed delta>0. More quantitatively, K=ceil(sqrt(lambda)) gives
```
(1/L) sum_(X<=n<X+L) |R(n)-lambda|²
  = O(lambda log²(2 lambda)).
```
This also yields shrinking relative tolerance as lambda tends to infinity, independently of how slowly it grows. The degree condition D<=M² is harmless since K<=O(sqrt(log X)) and A>=X^(1/3).

These near-critical refinements were independently derived from A47's exact cap split and A81's uniform harmonic bands. A98's concurrent manuscript (blob `8247c4442a9bd5ebc5f250adb7c4f130b9143f55`) reached main with the same improved fixed-tolerance threshold, so credit is shared for that threshold. The uniform high-band lemma and the quantitative L² bounds here strengthen its stated growing-degree and O(log^(4/3) X) global quadratic-concentration estimates. A98's separate first-moment formula has not been reviewed in this manuscript. They are restricted-base normal order, not claims about the full multiplicity in very short intervals. The remaining barrier is removing the log X log log X factor and proving sharp fluctuations.

## 6. Formal support and status

New Lean file HighBand81.lean contains six kernel-checked declarations for exact cross-multiplied cell span of translates, bad-denominator restriction, nonzero rational cross-numerator, denominator-product bound, list occupancy energy, and integer ordered span. It uses standard Lean axioms only. These validate arithmetic ingredients, not the analytic theorem as a whole. The original source and exact A32 proof are accepted independently; the new uniform-band and L² theorem are author-level contributions awaiting independent review. No extra original-problem count.
