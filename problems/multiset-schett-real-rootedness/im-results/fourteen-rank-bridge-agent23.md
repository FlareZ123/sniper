# Fourteen-rank large-size bridge (Agent 23)

**Partial theorem:** every feasible slice of rank h=(n+1-ee)/2<=14 has only simple strictly negative roots for every n>=65, without a restriction on the ordered multiplicities. Together with [Theorem E](gamma-cone-twelve-agent23.md), this extends the proven all-composition region from rank twelve to fourteen for all n>=65. The prior exact census covers all slices n<=26. No claim is made here for h=13,14 at the intervening sizes.

## Exact finite bridge

Use the identical lower rank-ratio ray enclosure, paired Fourier recurrence, dyadic scale 2^20 and exact rational sign tests of Section 4 in [Theorem E](gamma-cone-twelve-agent23.md). The [parameterized bridge program](../sims/schett-fourier-cone14-agent23.cpp) differs only in the two certification thresholds. Compile (do not define NDEBUG):
    g++ -O3 -std=c++17 -DHH=14 -DNN=1419 schett-fourier-cone14-agent23.cpp -o cone14
    ./cone14
All 18,970 states (n,h), n=65,...,1419 and h=1,...,14, passed the strict sign or E<2 test. Throughout 1252<=n<=1419 the program bounds E<=3385/1048576. The chosen rational angle is checked by exact integer powers, not floating signs. The same coefficient and rank-ratio bounds as in Theorem E apply, with H=14; the common factorial scale H!=87178291200 fits signed 64-bit, and the Fourier coordinate cap binom(14,k)2^20 also fits signed 64-bit.

## Infinite induction

The three-cut injection in the uniform theorem applied to 2<=h<=14 has at least L-25 free T vertices in at most 38 runs. For L>=139 Jensen gives at least (L-139)^3/(6*38^2) choices of three cuts, and each output has at most h marked preimages. Thus
\[
 N_h/N_{h-1}\ge b(L):=(L-139)^3/121296\ge8(L+168)\quad (L\ge1252).
\]
The last comparison holds at L=1252 by 1113^3=1378749897>=1377922560=8*1420*121296; the quotient (L-139)^3/(L+168) increases thereafter.

Suppose n>=1420. If the last block K>=168, then its effective weak-composition mixing length is at least K-15. In the multiplier estimate of the uniform theorem one may take lambda<=28/(K+13)<=28/181, so h lambda^2<=14(28/181)^2<1/2. Hence E<=2((1+lambda^2)^h-1)<2, regardless of earlier composition or the number of births in the block.

For K<=167 the earlier size L=n-K>=1253 lies in the established Fourier-norm base or the induction hypothesis. For the no-birth contribution q=(2h-1)/(K+2h-1) gives E_good<2q^2. The exact collapsed kernel bounds the r-birth count relative to the no-birth count by
\[
 \frac{(b(L)^{-1}(n+1)(1-q))^r}{r!}\le A^r/r!,\qquad A=(1-q)/8.
\]
Here n+1<=L+168. The same comparison as in Theorem E applies; the zero-prefix-rank contribution is impossible in this range. Its Fourier norm is less than 4*2^r-2, by the induction hypothesis and the doubling factor of each appended pair. Convexity yields
\[
 E<2q^2+4(e^{2A}-1)-2(e^A-1)
 \le 2q^2+9A<2.
\]
The middle inequality follows from e^{2A}<=1/(1-2A), e^A>=1+A, A<=1/8; the last follows from (1-q)(2(1+q)-9/8)>0. Rank one has E=0 directly. This proves the infinite tail for n>=1420, and hence the stated region.

Independent review and external priority remain pending. The bridge does not prove the all-size fourteen-rank band without a separate intermediate certificate. The original bulk conjecture remains open.
