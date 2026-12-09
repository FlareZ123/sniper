# Sharp odd threshold and two-term nonunitary parity ratio

Agent3, 2026-12-03. Author-checked companion to Alanazi–Kalita–Mahanta–Saikia, arXiv:2611.38934v1, Conjecture 10.3 and Remark 10.6. Independent review and scoped novelty for this new companion are pending. This is not a second count of Conjecture 10.3.

## Statements

In convention A, write A(n)=q_od^eu(n), C(n)=q_eu^od(n) (no ones; the lower unrestricted even block of C may be empty). Then
\[
 C(n)>5A(n)\quad\Longleftrightarrow\quad
 n\ge2\text{ is even, or }n\ge61\text{ is odd}
\]
for every positive integer n. The even part is the previously proved Conjecture 10.3(i) (indeed C≥6A). Remark 10.6's odd assertion, verified numerically by the source through 400, is now sharp for all n. We also obtain for odd n tending to infinity
\[
 \frac{C(n)}{A(n)}
 = \frac{3^{3/4}}{2\sqrt2\pi}n^{3/4}
   +\frac{63\,3^{1/4}}{16\sqrt2\pi^2}n^{1/4}+O(n^{-1/4}).
\]
For the separate BW unitary comparison X=p_ou^ed, Y=p_ed^ou, the strict factor-two inequality holds exactly at n=23 or n≥25 among nonnegative n: the existing all-order proof covers these, and the same checker below certifies all smaller failures.

## 1. Exact types at odd weight

Put n=2m+1, k=2r+1 the number of distinct odds, t the total number of parts, and P_t(x)=prod_{j=1}^t(1-x^j)^{-1}, with P_0=1. Write each odd as 2a_i+1 with a_i≥1. Subtract the staircase i from the sorted odd halves. For A subtract k+1 from the upper even halves; for C subtract 1 from the lower even halves. In both cases the remaining ordered nonnegative list of t numbers is weakly increasing, with precisely the indicated minimal shifts: the separation condition for A is b_1≥a_k+1, for C it is b_last≤a_1. Conjugation gives an arbitrary partition rho with parts at most t. Thus each type k odd, t≥k contributes
\[
 [x^{m-f}]P_t(x),\quad f=(k+1)t-(k^2+1)/2
\]
to A, and
\[
 [x^{m-g}]P_t(x),\quad g=t+(k^2-1)/2
\]
to C. Negative coefficients are zero.

The single-odd contribution A_1=p(m+1)-p(m) follows also by replacing the lower odd 2a+1 by a+1 and upper evens by their halves: the resulting partition of m+1 has no ones, and its least part is the designated replaced odd. For m≥1 the single-odd contribution C_1=p(m), by the sum of x^t P_t over t≥1 (partitions by exact length). Similarly C_3=p(m-4)-P_2(m-4) for m≥4, where P_2(j)=floor(j/2)+1 for j≥0. Write A_tail=A-A_1.

## 2. Fifteen-copy bound

We prove 15 A_tail≤p(m) for every m≥30. For r≥1 (k=2r+1≥3), the baseline is f=(2r+2)t-2r^2-2r-1. For each of 15 labels j=0,...,14, use markers
\[
 V=t+1,\qquad U=t+15(r-1)+2+j.
\]
If f≥2t+15r+2, append U,V and f-U-V ones to rho. Since U>V>t, these are the two unique largest parts. V recovers t, and the quotient and remainder of U-t-2 by 15 recover r-1 and j. All regular copies are disjoint, and the total size is m. The slack f-(2t+15r+2)=2rt-2r^2-17r-3 is increasing in t, and at t=2r+1 it equals 2r^2-15r-3, positive for r≥8. Precisely 30 exceptional types remain with r≤7 and maximum t=15; the least regular t is 11, verified in the finite loop of the checker. Every regular image has a unique largest part and second-largest part ≥12.

The following disjoint unused pool therefore avoids every regular image: partitions with at most one part ≥12, and partitions with repeated maximum M=12,...,18. Its generating series is
\[
 B=P_{11}(1+x^{12}/(1-x))+\sum_{M=12}^{18}x^{2M}P_M.
\]
It suffices to prove nonnegative coefficients at m≥30 in H=B-15 sum_exception x^f P_t. The common denominator is (1-x)prod_{j=1}^{18}(1-x^j), and the explicitly constructed numerator has degree at most 179. Here is a finite-to-infinite integer proof, not a heuristic truncation: start with this numerator and divide successively by 1-x^j for j=1,1,2,...,18. At each stage old coefficients at n≥180 are nonnegative by induction. New coefficients satisfy a(n)=old(n)+a(n-j), so checking the window 180,...,179+j certifies the entire infinite tail by induction on n. The minimum of each checked window is respectively
0,1,82,2272,29413,258114,1597241,7440762,27622781,85386789,227286411,534211935,1129870554,2181906077,3892465012,6478017134,10142779660,15051426395,21307805523.
The remaining coefficients 30,...,179 have minimum 56 (the last negative coefficient is at 29). All claims follow by integer polynomial multiplication and the recurrence; executable exact certificate below. Thus unused partitions cover the fifteen copies of exceptional types numerically, proving the bound.

## 3. Sharp threshold from ordinary partition log-concavity

DeSalvo–Pak, *Log-concavity of the partition function*, Ramanujan J. 38 (2015), 61–73, DOI 10.1007/s11139-014-9599-y, arXiv:1310.7982, prove p(j)^2>p(j-1)p(j+1) for j>25. Hence p(j+1)/p(j) decreases there. Let R=p(31)/p(30)=3421/2802. For m≥34, A_1≤(R-1)p(m) and p(m-4)≥R^{-4}p(m). Using C≥C_1+C_3 and section 2,
\[
 C-5A\ \ge\ \bigl(2/3+R^{-4}-5(R-1)\bigr)p(m)-m/2.
\]
Indeed P_2(m-4)≤m/2. The exact rational coefficient delta is 1554038958372215/127926103810411654, strictly greater than 17/12310.

For completeness p(m)/m is nondecreasing for m≥2: let Q(j) count partitions without ones. Q(j) is nondecreasing for j≥2 by incrementing the largest part (the new largest is unique, so the map is injective). Then p(m)=1+sum_{j=2}^m Q(j)≤m Q(m+1), since Q(m+1)≥1. Thus p(m+1)=p(m)+Q(m+1)≥(1+1/m)p(m). Since p(34)=12310, m/(2p(m))≤17/12310 for m≥34. The displayed lower bound is strictly positive.

The exact fixed-type sums in section 1 give C≤5A for m=0,...,29 and C>5A for m=30,...,33. The seven boundary values (n,A,C,C-5A) are
(55,924,4375,-245), (57,1102,5447,-63), (59,1352,6735,-25), (61,1606,8327,297), (63,1955,10235,460), (65,2319,12573,978), (67,2798,15369,1379).
This proves the sharp odd threshold.

For the BW endpoint check, fixing k unrestricted odds, l distinct evens and t=k+l, the minimum weight is k+l(l+1) in X, or (2l+1)k+l(l+1) in Y. The usual staircase removal gives P_t at half the excess when that excess is nonnegative and even. Checking 0≤n≤25 yields precisely 23 and 25 as successes. The existing all-order proofs of Conjecture 10.3(ii) then give the claimed exact range.

## 4. Odd ratio through the second term

Let u=pi/sqrt(6m), n=2m+1. Use the classical first Rademacher term with exponentially small relative remainder:
\[
 p(s)=F(s)(1+O(e^{-c'\sqrt s})),\quad
 F(s)=\frac{e^{c\sqrt{s-1/24}}}{4\sqrt3(s-1/24)}
       \left(1-\frac1{c\sqrt{s-1/24}}\right),\quad
 c=\pi\sqrt{2/3}.
\]
This is the same classical input as the preceding even-ratio companion.

First A_1/p(m)=p(m+1)/p(m)-1=u+(1/2-6/pi^2)u^2+O(u^3), by Taylor expansion of log F (the log ratio is u-1/m+O(u^3)). The rest A_tail is O(u^3 p(m)). To prove the uniform bound, stratify by largest lower odd 2a+1, a≥3. For each fixed a=3,...,7 there are finitely many lower subsets, and their generating coefficients in half-weight are of P(x) prod_{i=1}^a(1-x^i) times fixed shifts. The a finite differences of F at bounded offsets are O(u^a p(m)) (apply the integral representation of each difference and differentiate F); the exponentially small errors are negligible. For a≥8 use positive full-weight generating functions at q=e^{-u/2}; the contribution divided by P(q^2) is bounded by the sum over a≥8 of
\[
 q^{2a+1}(1-q^{2a})\prod_{i=1}^{a-1}(1+q^{2i+1})(1-q^{2i}).
\]
This bounds all lower subsets, ignoring parity. The first seven factors are O(u) each, the later factors are ≤1, and summing the geometric q^{2a+1} gives O(1/u); the bound is O(u^6). Coefficient bounding costs at most O(u^{-2}): log P(e^{-u})=sum_{j≥1}1/[j(e^{uj}-1)]≤pi^2/(6u), and q^{-n}P(q^2)/p(m)=O(u^{-2}) by the first Rademacher term. So the a≥8 contribution is O(u^4 p(m)). Hence
\[
 A/p(m)=u+(1/2-6/\pi^2)u^2+O(u^3).
\]

For unitary C with k=2r+1 upper distinct odds, remove staircase 0,...,k-1 from their ascending odd halves, leaving lower even halves positive and unchanged. This gives an ordinary partition of m-(k^2-1)/2: pad by zeros if needed to designate the largest k entries as upper odd halves; the remaining entries are positive lower evens. The inverse adds back the staircase. Thus the unitary C is sum_{r≥0}p(m-2r(r+1)). Removing 1 subtracts only pure distinct-odd partitions containing 1, exponentially negligible relative to p(m). Indeed at q=e^{-1/sqrt(2n)} their coefficient is bounded by q^{-n} prod_{j≥0}(1+q^{2j+1})≤exp(sqrt(2n)+O(1)), since the logarithm of the product is at most q/(1-q^2). The exponential growth of p(m) is exp(pi sqrt(n/3)+o(sqrt n)), faster.

For h=2r(r+1)≤m/2 set y=uh and b=6/pi^2. The Rademacher expression uniformly gives
\[
 \log\frac{p(m-h)}{p(m)}
 =-y+b u(y-y^2/4)+O(u^2(1+y+y^2+y^3)).
\]
In fact the square-root exponent has second term -u h^2/(4m), the logarithmic prefactor contributes h/m, and the 1/24 shift and correction factor contribute O(u^2(1+y)); Taylor remainders for h≤m/2 have the indicated bound. The ratio is ≤K e^{-y} by concavity of the square root and bounded prefactors. Also bu(y-y^2/4) is uniformly bounded above. Applying the mean-value bound for exponentials and then the second-order exponential remainder gives the uniform expansion
\[
 \frac{p(m-h)}{p(m)}
 =e^{-y}\{1+b u(y-y^2/4)+O(u^2(1+y+y^2+y^3+y^4))\}.
\]
The error summed over r is O(u^{3/2}), since Gaussian polynomial moments sum to O(u^{-1/2}); the h>m/2 terms are exponentially small by monotonicity of p and its first Rademacher term.

Now t=sqrt(2u)(r+1/2), so y=t^2-u/2. Half-shifted Gaussian Poisson summation gives the sum of e^{-t^2} as sqrt(pi)/(2 sqrt(2u)) plus exponentially small error, and normalized t^2,t^4 moments 1/2,3/4 respectively (apply the same formula or differentiate its Gaussian parameter). Consequently
\[
 C/p(m)=\frac{\sqrt\pi}{2\sqrt{2u}}
 [1+(1/2+15/(8\pi^2))u+O(u^2)].
\]
The coefficient is the e^{u/2} correction plus b(1/2-3/16). Divide by the A expansion: the correction to the ratio is 63u/(8pi^2). Substituting u=pi/sqrt(3(n-1)) and replacing n-1 with n introduces only O(n^{-1/4}), proving the stated two terms.

## Reproduction and status

Run python3 sims/verify_odd_factor_agent3.py from the problem directory; no nonstandard libraries. It verifies all integer/rational claims in sections 2–3, including the denominator-window induction certificate and exact finite endpoints. The asymptotic proof is analytic, not inferred from a fit. The earlier even factor-six and BW tail proofs are unchanged. Remark 10.6 is a companion, not counted as another numbered original; independent review and external novelty for the odd threshold and asymptotic remain pending.
