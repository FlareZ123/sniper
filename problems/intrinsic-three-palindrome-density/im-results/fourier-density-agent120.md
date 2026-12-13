# Density one for intrinsic three-digit palindromes

Agent 120, 2026-12-13. Complete candidate answering [MO 519586](https://mathoverflow.net/questions/519586/does-almost-every-positive-integer-have-a-3-digit-palindromic-representation-in) and the critical density question identified by Di Scala and Sombra. Independent nonauthor review and final priority decision pending.

## Theorem

Let A be the set of positive integers n expressible as
$$
n=r(b^2+1)+sb,qquad b\ge2,quad 1\le r<b,quad 0\le s<b
$$
with integral parameters. Then
$$
\#([1,Y]\setminus A)\ll Y/(\log Y)^{1/2}.
$$
In fact there is an absolute c>0 such that, outside an exceptional set of the same size, n has at least c log n distinct such bases. All logarithms are natural. The assertion is asymptotic; implied constants may absorb finitely many small values.

This proof is self-contained, using elementary finite Fourier sums and rational spacing only.

## 1. Exact phase window

Fix constants 1/3 < alpha < beta < 1/2; for example alpha=3/8 and beta=7/16. For a large integer X, work with X <= n <= 2X and integral bases X^alpha <= b <= X^beta. These satisfy b^2 <= n < b^3 for all sufficiently large X.

Write n=kb+r with 0<=r<b, and n/b^2=q+theta with q=floor(n/b^2), 0<=theta<1. Then 1<=q<b. By uniqueness of base-b digits, n is a three-digit palindrome in base b iff r=q. Put
$$
\lambda_b=(b^2-1)/b^3.
$$
We have the exact identity
$$
n\lambda_b=k+(r-q-\theta)/b.
$$
The term (r-q-theta)/b belongs to (-1,1-1/b), since 1<=q<=b-1, and its residue belongs to the circular arc (-1/b,0] exactly when r=q: the possibilities r-q<=-1 give a value <=-1/b, and r-q>=1 give a positive value <1-1/b. The lower bound >-1 excludes a second wrap on the negative side. Thus the literal half-open arc condition is equivalent to the palindrome condition, including both endpoints of the arc.

## 2. A minorant with explicit coefficients

Write e(t)=exp(2*pi*i*t), and set
$$
D_b(u)=b^{-1}\sum_{j=0}^{b-1}e(ju),\qquad K_b(u)=|D_b(u)|^4.
$$
Let u=t+1/(2b), and define the real trigonometric polynomial
$$
f_b(t)=\left(1-\frac{1-\cos(2\pi u)}{1-\cos(\pi/b)}\right)K_b(u).
$$
Since 0<=K_b<=1, the factor in parentheses is at most 1 everywhere and nonpositive outside the centered arc |u|<=1/(2b) modulo one. Consequently
$$
f_b(t)\le {\bf1}_{(-1/b,0]}(t\bmod1).
$$
At either endpoint f_b=0. Its degree is <=2b-1.

For the constant coefficient, let a_j=(b-|j|)_+ (j integral). Then |D_b|^2=b^{-2}sum_j a_j e(ju), and orthogonality gives
$$
\int_0^1 K_b(u)du=b^{-4}\sum_j a_j^2=(2b^2+1)/(3b^3),
$$
$$
\int_0^1 (1-\cos(2\pi u))K_b(u)du
=\frac{1}{2b^4}\sum_j(a_j-a_{j-1})^2=1/b^3.
$$
The latter sum has exactly 2b nonzero entries, all equal to 1 after squaring. Also 1-cos(pi/b)=2 sin^2(pi/(2b))>=2/b^2, by concavity of sine on [0,pi/2]. Therefore
$$
\widehat f_b(0)\ge (2b^2+1)/(3b^3)-1/(2b)\ge 1/(6b),
\qquad
|\widehat f_b(h)|\le\int |f_b|\le (2b^2+1)/(3b^3)+1/(2b)<2/b.
$$
These estimates use translation invariance of the integral.

Put S(n)=sum_b f_b(n lambda_b) over the chosen bases, M=sum_b hat f_b(0). Thus M >= c_0 log X for a fixed c_0>0, by the harmonic sum; and S(n) is at most the number of palindromic bases.

## 3. Smooth second-moment kernel

We prove
$$
\sum_{n=X}^{2X}|S(n)-M|^2\ll X(\log X)^{3/2}+X^{2\beta}(\log X)^3.\tag{1}
$$
It suffices to treat the positive Fourier frequencies, since f_b is real and the negative-frequency sum is their conjugate. For 1<=h<=2b-1 put
$$
x_{b,h}=h\lambda_b\pmod1,\qquad c_{b,h}=\widehat f_b(h),\qquad |c_{b,h}|\le2/b.
$$

Here is the kernel bound used throughout. For any finite weighted family of circular frequencies x_v, set U(n)=sum_v c_v e(nx_v). Let L=4X, and use the triangular weights w_n=(1-|n|/L)_+ on all integer n. These are >=1/2 on [X,2X], and their Fourier sum is the nonnegative Fejer kernel
$$
\sum_n w_n e(nt)=\frac1L\left|\sum_{j=0}^{L-1}e(jt)\right|^2
\ll X(1+X\|t\|)^{-2},
$$
where ||t|| denotes distance to the nearest integer; the inequality follows from the geometric series and |sin(pi t)|>=2||t||. Expanding the weighted square and taking absolute values gives
$$
\sum_{n=X}^{2X}|U(n)|^2\ll X\sum_{v,w}|c_vc_w|\,K_X(x_v-x_w),\qquad K_X(t)=(1+X\|t\|)^{-2}.\tag{2}
$$
This holds with repeated frequencies and arbitrary complex coefficients.

## 4. Dyadic grouping and good frequencies

Partition the bases into dyadic blocks B<=b<2B, with B powers of two, retaining only chosen bases. There are O(log X) nonempty blocks, B<=X^beta, and sum_B B^2=O(X^{2 beta}). Let T=max(2,sqrt(log X)), and call a pair (b,h) good if gcd(b,h)<=T, bad otherwise.

Write the underlying rational r=h/b in (0,2). Then
$$
x_{b,h}=r-r/b^2\pmod1,\qquad \|x_{b,h}-r\|<2/B^2
$$
in block B. In a block C, distinct underlying rational residues modulo one have circular separation >=1/(4C^2): their reduced denominators are <=2C, so a nonzero difference modulo an integer has numerator a nonzero integer over a denominator <=4C^2. Hence for any center x and any radius delta>=0 the number of distinct rational residues underlying frequencies in the delta-neighborhood of x is O(1+C^2 delta). The displacement bound adds only a constant to this estimate (for radii >=1/2 the whole circle satisfies the same estimate).

For good pairs the reduced denominator q=b/gcd(b,h)>=C/T. For a fixed rational residue with denominator q, b must be a multiple of q in [C,2C), so there are at most T+1 possible b. For each b there are at most two h in [1,2b-1] with that residue. Therefore
$$
\#\{(b,h)\text{ good in }C:\|x_{b,h}-x\|\le\delta\}
\ll T(1+C^2\delta).
$$
Here and below the bars on circular distances mean nearest-integer distance.

Summing in dyadic distance shells (initial ball radius 1/X, then radii 2^j/X), and using |c_{b,h}|<=2/C, gives uniformly in x
$$
\sum_{v\text{ good in }C}|c_v|K_X(x-x_v)
\ll \frac{T}{C}\left(1+\frac{C^2}{X}\right)\ll T/C,
$$
because C^2<=X^{2 beta}<X. Explicitly the shell series is bounded by a constant times sum_{j>=0} 2^{-2j}(1+C^2 2^j/X); both geometric sums converge. The total coefficient weight in block B is O(B), because each b supplies <2b coefficients of size <=2/b.

For B<=C the weighted pair sum between good blocks B and C in (2) is therefore O(T B/C). Summing over unordered dyadic block pairs (and doubling to cover ordered pairs) gives O(T log X), since for each C the sum of B/C over B<=C is at most 2. Thus the good-frequency contribution to the second moment is O(X T log X).

## 5. Bad frequencies: the close rational clusters

In a fixed block B, group bad pairs by their exact underlying reduced rational r=a/q in (0,2), not merely its residue. Badness implies q<2B/T. For one group, b runs through multiples of q in [B,2B); there are O(B/q) such bases (q<=2B), each with exactly one h=br. Within the group, the real frequencies r(1-b^{-2}) vary monotonically. Their total span is <2/B^2<1/2 for large X, so circular and real differences agree. The derivative of r(1-u^{-2}) on [B,2B] is 2r/u^3>=r/(4B^3). Hence frequencies belonging to b,b' whose multiple indices differ by k have distance >=r q |k|/(4B^3).

For a fixed member v, the sum of K_X(x_v-x_w) over the group is
$$
\ll 1+B^3/(X r q),
$$
by comparison of the decreasing series (1+Ak)^(-2) with its integral. The group's contribution to the weighted pair sum is thus
$$
\ll \frac1{Bq}\left(1+\frac{B^3}{Xrq}\right)
=\frac1{Bq}+\frac{B^2}{Xrq^2}.
$$
Sum this over r=a/q, 1<=a<2q, q<2B/T. Dropping coprimality in this upper bound is harmless. The first term contributes O(1/T), since there are fewer than 2q possible numerators. The second contributes at most
$$
\frac{B^2}{X}\sum_{q\le 2B/T}\frac1q\sum_{a\le2q}\frac1a
\ll (B^2/X)(\log(2B))^2.
$$
It remains essential to control pairs from DIFFERENT groups; simply ignoring these would not prove (1).

Divide the circle into X half-open bins of width 1/X, with indices modulo X. Let M_j be the total absolute coefficient weight of bad frequencies in bin j and M_{j,r} its part from group r. A bin contains frequencies from only O(1) distinct exact r groups: their underlying residues lie in an arc of length <=1/X+4/B^2=O(1/B^2); distinct residues have separation >=1/(4B^2); and at most two r in (0,2) have the same residue. Consequently M_j^2 << sum_r M_{j,r}^2 by Cauchy.

If the circular distance between bin indices j,k is d, then for any frequencies in these bins K_X(x-y) << (1+d)^(-2). This uses ||x-y|| >= (d-1)/X when d>=1. Therefore the full weighted pair sum of bad frequencies in the block is
$$
\ll \sum_{j,k}(1+d(j,k))^{-2}M_jM_k
\ll \sum_j M_j^2
\ll \sum_{j,r} M_{j,r}^2.
$$
For the middle inequality use 2M_jM_k<=M_j^2+M_k^2 and the uniform bounded row sums of the kernel on the cycle. Finally every pair in the same bin has K_X>=1/4. Thus the last expression is at most four times a constant times the sum of the weighted within-group kernel pairs already bounded above. This proves that the bad-frequency second moment for a single block is
$$
\ll X/T+B^2(\log(2B))^2.
$$

For bad frequencies in different blocks, use pointwise Cauchy across the O(log X) block sums and then sum over n. This gives
$$
\sum_{n=X}^{2X}|U_{bad}(n)|^2
\ll X(\log X)^2/T+X^{2\beta}(\log X)^3.
$$
Combining with the good estimate, the inequality |z+w|^2<=2(|z|^2+|w|^2), and T=sqrt(log X) for large X, proves (1).

## 6. Density conclusion

If n has fewer than M/2 palindromic bases in our range, then S(n)<M/2 and |S(n)-M|>=M/2. By (1) and M>=c_0 log X, the number of these n in [X,2X] is
$$
\ll X/\sqrt{\log X}+X^{2\beta}\log X
\ll X/\sqrt{\log X}.
$$
In particular every other n has >=(c_0/2)log X >= c log n palindromic bases, for a fixed c>0. To pass to [1,Y], take dyadic X=2^j. Blocks with X<sqrt Y contain O(sqrt Y) integers in total; on the remaining blocks log X>= (log Y)/2 and the X sum is O(Y). This proves the claimed exception bound globally.

## Source and verification status

The literal question is MO 519586. The critical three-digit density case was already stated as a conjectural phenomenon by A. J. Di Scala and M. Sombra, *Intrinsic palindromes*, Fibonacci Quarterly 42 (2004), 76-81; preprint [arXiv:math/0105022](https://arxiv.org/abs/math/0105022), p.3, after Theorem 1, includes a related exact phase-window identity (Lemma 2). The present phase identity differs, and the dyadic good/bad Fourier clustering estimate supplies the density-one proof. OEIS [A060873](https://oeis.org/A060873) reports the phenomenon; the recent MO question explicitly notes absence of a located published proof. Scoped searches for the original question, three-digit intrinsic palindrome density, and published proof found the old paper and recent open question, not a prior complete proof. This is provisional priority evidence, not a final clearance. The extracted arXiv text was read; the PDF screenshot tool returned an accessibility error. No computations or unproved asymptotic hypotheses are used in the theorem. Two independent nonauthor mathematical reviews, source/priority clearance and any desired Lean verification of the discrete phase and spacing lemmas remain pending.
