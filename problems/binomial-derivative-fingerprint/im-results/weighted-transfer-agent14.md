# Weighted valuation transfer: full-gap power separation and high-orientation finiteness

Agent 14, 2026-12-15. **Author-level proof, independent review pending.** For the intended positive-value question MO 513860, this strengthens the earlier reflected-gap and high-reflected-anchor results. It does not claim an unrestricted solution or an original-problem count. The short-prime-interval threshold is not numerically evaluated.

## Theorem

Use the positive orientation of A49: let k<l, g=l-k, h=r-s, j=k-1-r-s, b=s+1, m=min(h,j), M=max(h,j). Positive collisions force h,j>0 and b>=2. Then:

1. For each fixed alpha>42/61, all sufficiently large M satisfy m<M^alpha, uniformly in the degree gap g. The conclusion for g<=m needs only the magnitude identity below, not the positive anchor.
2. There are only finitely many positive coincidences in the high-reflected orientation h=M, uniformly in all g,m. In particular any infinite family of non-neighbor positive coincidences must eventually have h=m<j=M.

## 1. Weighted block transfer lemma

Write (u)_n=u(u+1)...(u+n-1). Let A and B be disjoint blocks of consecutive positive integers of lengths n and v. Let Z=max A, let N>=max(n,v,2), and let D=n+v-1. The absolute differences between a member of A and a member of B comprise a consecutive positive block E of length D ending at P. Suppose product(A) divides C product(B), C a positive integer.

Let L_N(z) denote the part of z supported on primes p>=N, and put Q_N(Z)=product_{p<N} p^{floor(log_p Z)}. Then
\[
\prod A\mid (n-1)!\ Q_N(Z)\ L_N(C)\ {P\choose D}\ L_N(D!).
\tag{1}
\]
Indeed, for p>=N each block has at most one p-divisible member. If their total p-valuations are a and b, then min(a,b) is bounded by the valuation of product(E): if both are positive, the difference between the two unique divisible members is divisible by p^{min(a,b)}. Also a<=b+v_p(C), hence a<=min(a,b)+v_p(C). This proves divisibility of L_N(product A) by L_N(C)L_N(product E). For p<N, the number of multiples of p^i among n consecutive integers is at most floor((n-1)/p^i)+1, with no contributions for p^i>Z. Sum over i to obtain divisibility of the small-prime part by (n-1)! Q_N(Z). Combining the two bounds and using product(E)=D! binom(P,D) proves (1).

In the applications N=Theta(n), D<2N, log Z=O(log M), and log N is bounded below by a positive constant times log M. The elementary estimate pi(u)=O(u/log u) gives log Q_N(Z)<=pi(N) log Z=O(n). Also log L_N(D!)=O(N)=O(n), because each prime p>=N occurs at most once in D!, and pi(D)=O(D/log D). The bound binom(P,D)<=(eP/D)^D therefore gives
\[
 n\log(\min A)\le n\log n+D\log(P/D)+O(n)+\log C .
\tag{2}
\]
The important improvement over counting eligible primes individually is to keep their valuations jointly bounded by the binomial coefficient of the entire difference interval. All constants here may depend on fixed exponent choices, not on the collision.

## 2. Identities and estimates

Factorial cancellation of equal fingerprint magnitudes, and reflection interchanging h,j, give
\[
(b+M)_{m+g}=(b)_m(2b+m+M)_g,\qquad k=2b+m+M-1.
\tag{3}
\]
Equivalently U(b)=V(b), where
\[
 U(b)=\prod_{i=0}^{m-1}(1+M/(b+i)),\qquad
 V(b)=\prod_{i=0}^{g-1}(1+b/(b+m+M+i)).
\]
U decreases and V increases. If g<=m<=M, evaluating at M and 4mM/g gives M<b<4mM/g: at M every U factor exceeds 3/2 and each V factor is less than 3/2; at 4mM/g, U<=exp(g/4) while V>=(11/7)^g. (The first comparison is strict even when m=M.) Moreover log U >= mM/(b+M+m-1) and log V<g log 2, so
\[
 b+M>mM/(g\log 2)-m+1.
\tag{4}
\]
If g>m, compare at b=4M: U<=exp(m/4), whereas the first m V factors are at least 11/7. Thus b<4M. In all cases b<4mM, by comparing at 4mM where U<=exp(1/4) and even the first V factor is at least 5/3.

For the positive integer anchor define q=x+s-l and t=q-k. A49's monotone positive-crossing argument gives t>=1 and g<kh; for clarity the latter follows at q=k+1 from
\[
 (l+1)/(k+1)\le \prod_{i=0}^{h-1}(1+k/(l+2+i))<\exp(kh/(l+2)),
\]
using C(l+k+1,k+1)/C(l+k+1,k)=(l+1)/(k+1) and monotonicity of the crossing ratio. Since log((l+1)/(k+1))>=g/(l+1), the result follows. A slightly convenient crossing bound is
\[
 q+1<l(1+h/g).
\tag{5}
\]
To see this, the increasing ratio F(q)=(q+1)_{g+h}/[(k+1)_g(q+l+1)_h] equals 1 at the crossing. With y=q+1, F(q)>=(y/l)^g(1+l/y)^{-h}, pairing the first h factors and bounding the remaining g factors below by y. At y=l(1+h/g), g log(y/l)>h/(1+h/g)>h log(1+l/y); use log(1+u)>u/(1+u) and log(1+u)<u for u>0.

Set a=k-1-r, d=l-1-s=a+g+h, Y=x+b. Cancelling factorials in the positive anchor gives both
\[
 \prod_{i=a+1}^{d}(x-i)=(k+1)_g(Y)_h,
\tag{6}
\]
\[
 (l+1)_{h+t}=(l+k+t+1)_h(k+1)_t.
\tag{7}
\]
In particular the interval (x+s,x+r] of length h has no prime, since such a prime exceeds x and cannot divide the left side of (6).

When l>=3k, the crossing has q<2k. At q=2k the ratio C(l+2k,2k)/C(l+2k,k) is at least ((l+1)/(2k))^k, which exceeds (1+k/l)^k and hence C(l+2k+h,k)/C(l+2k,k), since h<k. At the actual crossing,
\[
 t\log((l+1)/q)<hk/l,
\tag{8}
\]
because C(l+q,q)/C(l+q,k)>=((l+1)/q)^t, while C(l+q+h,k)/C(l+q,k)<exp(hk/l). In particular t=o(h) uniformly when l/k tends to infinity.

## 3. Full-gap exponent

Fix 42/61<alpha<1. Choose beta,delta satisfying
\[
1-(19/21)\alpha<\beta<2\alpha-1,\qquad
2-\alpha<\delta<(40/21)\alpha.
\tag{9}
\]
The first interval is nonempty exactly when alpha>42/61; the second requires alpha>42/61 as well. In particular 0<beta<alpha and delta>1. Suppose m>=M^alpha along a sequence with M tending to infinity. Write L=log M. The following four ranges exhaust the possibilities; little-oh bounds are uniform on the respective ranges.

**Case I: g<=m and g<=M^beta.** Apply (2) to (3) with A the upper block, B the block (b)_m, C=(2b+m+M)_g, n=N=m+g, D=2m+g-1, P=M+m+g-1. The blocks are disjoint because M>=m. By the bounds above, log Z=O(L) and log C=O(gL)=o(mL). Also g=o(m), so n=(1+o(1))m, D=(2+o(1))m and P=O(M). Hence
\[
 \log(b+M)\le 2L-\log m+o(L).
\]
On the other hand (4) gives b+M>mM/g eventually, since g/M=o(1). Thus 2 log m<=(1+beta)L+o(L), impossible by (9).

**Case II: M^beta<=g<=m.** The last m factors in (3)'s upper block are prime-free. If p is prime in [b+M+g,b+M+m+g-1], all factors in (b)_m are smaller than p; the smallest factor in (2b+m+M)_g exceeds p since b> M>=g; its largest factor is less than 2p since M+g+1-m>0. Contradiction. The endpoint T=b+M+m+g-1 is at most 7mM/g. Baker-Harman-Pintz gives a prime in [T-T^{21/40},T] for sufficiently large T. But T^{21/40}/m=O(M^{(21(1-beta)-19alpha)/40}) tends to zero by (9). Hence that prime would lie among the last m factors.

**Case III: m<g<=M^delta.** Here b<4M, k<10M. From (5), T=x+r=l+q+h is O(M^delta+M^{2-alpha})=O(M^delta), using h<=M, g>m>=M^alpha. Since delta*21/40<alpha, the BHP interval is eventually shorter than h>=m, contradicting (6).

**Case IV: g>m and g>=M^delta.** Now l/k tends uniformly to infinity; (8) gives W=h+t=(1+o(1))h. In (7) take A=(l+1)_W, B=(l+k+t+1)_h, C=(k+1)_t, n=N=W, D=W+h-1, P=k+W-1. The difference interval begins at k-h+1>0, so the blocks are disjoint. We have W>=m, W<= (1+o(1))M, log C=o(WL), and log Z=O(L) from l<k(h+1). Apply (2) as in Case I:
\[
 \log(l+1)\le 2L-\log W+o(L)\le(2-\alpha)L+o(L).
\]
But l>g>=M^delta, contradicting (9). These four contradictions prove assertion 1. In particular the limsup of log m/log M along any unbounded sequence of positive collisions is at most 42/61.

## 4. Finiteness of the high-reflected orientation

Suppose h=M tends to infinity. Assertion 1 with alpha=7/10 yields m<M^{7/10} eventually.

If g<=m, use (6) with A=(Y)_M, B the consecutive left block of M+g factors, C=1, N=M+g. The difference interval starts at 2b+m and ends at P=2b+m+2M+g-2=O(b), since b>M. Here D=2M+g-1=(2+o(1))M. Bounds (3)-(5) give log Z=O(L). By (2),
\[
 \log Y\le 2\log b-L+o(L).
\tag{10}
\]
But pairing M factors in (6) with the denominator factors Y+i, and bounding the remaining g numerator factors by x, gives
\[
 k^g<x^g(1-(2b+m)/Y)^M\le x^g e^{-M(2b+m)/Y}.
\]
Thus log(x/k)>0 and Y>2bM/[g log(x/k)]. Since log(x/k)=O(L), (10) entails
\[
 \log b+\log g\ge 2L-o(L).
\]
This contradicts bg<4mM<=4M^{17/10}.

If m<g<=M, then b<4M. Apply the same transfer to (6), now with N=M+g<=2M, D<3M and P=O(M). Formula (2) gives log Y<=L+O(1). Since T=x+r=Y+M-1=O(M), the BHP prime in [T-T^{21/40},T] lies in the forbidden anchor interval.

If M<g<=M^{3/2}, (5) and b<4M give T=O(M^{3/2}); the BHP interval has length O(M^{63/80})=o(M), another contradiction.

Finally if g>M^{3/2}, apply the Case IV transfer with h=M, W=(1+o(1))M, P=O(M) and log C=o(WL). It gives log(l+1)<=L+o(L), contrary to g>M^{3/2}.

No unbounded high-reflected sequence exists. Bounded M gives bounded b by b<4mM, bounded k, bounded l by g<kh, and bounded x by (5); thus the number of positive collisions in this orientation is finite. The proof uses the unconditional BHP theorem but does not compute its threshold or finish the finite enumeration. The unrestricted low orientation is not excluded.

## References and reproducibility

* A49, positive-anchor-reduction-agent49.md (orientation and crossing); A90, fixed-longer-shift-agent90.md (disjoint-block identity); earlier reflected-gap-power-saving-agent14.md and high-reflected-anchor-agent14.md. The new input is (1), the weighted large-prime transfer; the comparison exponent and uniform high-orientation conclusion are new relative to these files.
* R. C. Baker, G. Harman, J. Pintz, The difference between consecutive primes, II, Proc. London Math. Soc. 83 (2001), 532–562, doi:10.1112/plms/83.3.532, theorem 1 (exponent 0.525).
* Companion sims/weighted_blocks14.py checks finite exact instances of the transfer lemma, reflection and both factorial identities, and rational exponent margins. It is a regression check, not an independent proof or verification of asymptotic claims. Source-priority and independent mathematical review remain pending.
