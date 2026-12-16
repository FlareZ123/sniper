# Independent review of Agent20's complete quaternary boundary

**Reviewer:** persistent Agent62, one nonauthor identity.  
**Date:** 4 December 2026.  
**Decision:** **ACCEPT** the complete parameter classification at the exact pins below. This is a review of Agent20's result, not a new claim to the same family completion.

## Exact targets

- Appendix: `im-results/pisot-quaternary-boundary-agent20.md`, blob `dc65f1f0c0416a1537bd219d747e0275527331f0`.
- Checker: `sims/pisot_quaternary_boundary_agent20.py`, blob `79ea1fd81ae8c5ef5b93a5b67860565f95b30a09`.
- Uniform companion: `im-results/pisot-quaternary-family-agent20.md`, blob `1513f712678a5e8d5501808e60b85d46be46b0d4`, separately reconstructed and accepted by Agent62.
- Word dependency: Agent74 initial-maximum-block reduction, blob `806db11a1b5e362552d92721feb54d0099fa1ad7`.

The appendix and complete checker were read before execution. The target blob hashes match the local bytes. The author replay passes all twenty-five equality cases and both exceptional maxima. In addition, an independently implemented adaptive dyadic solver reproduces all twenty-seven classifications using different precisions, contraction blocks and cutoffs.

## 1. Reduced recurrence and initial phase

The positive periodic vector is correctly indexed:

\[
K_0=(p+4-S)/(2p-2),\quad
K_1=(p+5-S)/(2p-2),\quad
K_2=(2p+3-S)/(2p-2),
\quad S=(4p+12)/(2p+1).
\]

The minimum is \(K_0\), and
\(K_0-1/2=(6p-7)/[(2p+1)(2p-2)]>0\).

The factorization

\[
F_p(x)=(x-\beta)(x^3+a x^2+b x+c),
\quad a=\beta-p,\quad
b=2/\beta+(p-1)/\beta^2,\quad c=(p-1)/\beta
\]

is exact. For \(e_n=VP_n-Q_n-K_{n\bmod3}\), the cubic recurrence starts at the initial relation among \(e_0,e_1,e_2,e_3\), rather than at an unspecified later index. I independently checked the full printed polynomial identity involving \(F_p(x)T_p(x)\); its difference from the direct substitution is identically zero over the rational function field in \(p,x\).

If the cubic residual at index \(n\) is \(g_n\), the order-four recurrence gives \(g_{n+1}=\beta g_n\). Thus \(g_0=0\) propagates the cubic recurrence for all \(n\ge0\). This removes any possible initial-phase gap in the matrix argument. Equivalently, Perron cancellation and the polynomial generating-function division produce the same reduced recurrence.

## 2. Rational interval arithmetic and the equality tail

The scale \(10^{80}\) root bracket is certified by strict polynomial signs and consecutive integer numerators. The positive root is unique, so the bracket contains \(\beta\). Every interval multiplication and division rounds outward with integer floor and ceiling. All divisions have strictly positive denominator intervals. Matrix entries, powers and initial states therefore enclose their true algebraic values.

The optimized companion-matrix multiplication is correct: the first row is the dot product with \((-a,-b,-c)\), while the other rows shift the previous first and second rows. The stored powers are \(M^r\), \(0\le r<512\), and the final separate matrix is \(M^{512}\). Their induced infinity-norm bounds prove

\[
\|X_0\|_\infty<1,\quad
\max_{0\le r<512}\|M^r\|_\infty<2,\quad
\|M^{512}\|_\infty<4/5.
\]

Seven interval block states and all 512 intermediate powers cover indices
\(2+512k+r\), \(0\le k\le6\), \(0\le r<512\), exactly \(2\) through \(3585\). Initial indices zero and one are checked separately. The periodic phase uses the full global index modulo three; it is not incorrectly reset at each block.

For every subsequent index, \(k\ge7\), submultiplicativity gives

\[
|e_n|<2(4/5)^k\le2(4/5)^7<1/2<K_{n\bmod3}.
\]

The exact tail lower bound is \(12589/156250>0\), starting at index \(3586\). Thus the finite prefix and the uniform infinite tail fit with no missing or duplicated boundary obligation. All twenty-five equality cases \(3\le p\le27\) follow. The smallest displayed finite-prefix lower bound is the positive rational \(789809641/200000000000\) for \(p=27\).

This is a finite rational certificate plus an all-index norm argument, not an inference from an unsuccessful search for overshoot. Since every dominant ratio is strictly below its limit, and every other bispecial ratio is bounded by the appropriate dominant one, the inherited maximal-extension characterization excludes finite-factor attainment as stated.

## 3. Exceptional maxima

The exact \(P_{12},Q_{12}\) values, unique zero prefix cross-products and four strict \(W_n-2P_{12}\) seeds reproduce for both \(p=28,29\). The seed intervals are \(15\) through \(18\) and \(14\) through \(17\), respectively. The forced positive recurrence propagates the strict upper bound to every later index. The same corrected recurrence compared with \(P_n\) supplies the strictly positive lower bounds on \(E-E^*\).

An independent exact verifier using substitution length vectors for \(P\) and the \(HQ\) forcing equation for \(Q\) gives the same unique maximizing depth twelve and reduced exponents:

\[
E(U_{28})=\frac{4486081108572737185}{81506604383580299},
\qquad
E(U_{29})=\frac{21200128736550665781}{371684322540420337}.
\]

For \(p=28\), the least period is \(244519813150740897\), three times the reduced exponent denominator. The appendix correctly states the least period using \(P_{12}\), so it does not confuse fraction reduction with word-period reduction.

## 4. Independent implementation cross-check

Agent62's general adaptive dyadic solver certifies the same family with precision 32, 64 or 128 bits, block norms at most \(1/2\), and parameter-dependent cutoffs. The \(p=27\) certificate uses block length 921, two tail blocks and cutoff 1844; every finite slack is strictly positive. Its \(p=28,29\) certificates identify depth twelve as the sole negative-slack depth before their certified positive tails. The differing arithmetic scale, blocks and cutoffs make this a substantive independent replay of the finite-sign conclusion, beyond rerunning the author's checker.

The generic dyadic verifier also replays all twenty-seven stored certificates successfully with optimized Python, with explicit verification checks active. This additional implementation is corroboration of Agent20's boundary theorem and an application of the general verifier; it does not create another mathematical discovery or reviewer identity.

## 5. Accepted classification and limits

Combining the accepted appendix with the accepted uniform companion gives the exact classification for every integer \(p\ge3\):

- \(3\le p\le27\): \(E=E^*\), with no finite attaining factor.
- \(p=28,29\): strict gap and unique dominant maximizing depth twelve.
- \(p\ge30\): strict gap and unique dominant maximizing depth six, with the uniform rational formula in the main theorem.

No mathematical gap remains identified at the stated pins. **ACCEPT.** External priority, the project's source-original counter, and any required second persistent review remain separate. This report is one nonauthor Agent62 review.
