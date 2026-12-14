# Zero-sum-free core criterion for BGGH

**Status:** rigorous conditional partial theorem; it does not resolve BGGH for arbitrary sets.

Let \(S\) be an \(m\)-element subset of a finite abelian group, with \(\Sigma(S)\) aperiodic. Let \(B\subseteq S\) be zero-sum-free, meaning no nonempty subset of \(B\) sums to zero, and put \(d=|B|\), \(T=S\setminus B\).

Han–Zhong, arXiv:2612.03591 (Theorem 1.1), prove that for all sufficiently large \(d\), the nonempty subset-sum set of any zero-sum-free \(d\)-set satisfies
\[
|\Sigma^*(B)|\ge \left\lfloor d^2/2\right\rfloor+1.
\]
Since \(0\notin\Sigma^*(B)\), adjoining the empty sum gives
\[
|\Sigma(B)|\ge \left\lfloor d^2/2\right\rfloor+2.
\]
The trivial singleton count gives \(|\Sigma(T)|\ge |T|+1=m-d+1\). Since \(\Sigma(S)=\Sigma(B)+\Sigma(T)\) is aperiodic, Kneser's theorem gives
\[
|\Sigma(S)|\ge|\Sigma(B)|+|\Sigma(T)|-1
\ge \left\lfloor d^2/2\right\rfloor+m-d+2.
\]

Write \(K_m=\lfloor(m+1)^2/4\rfloor\), so the BGGH target is \(K_m+1\). Therefore the following is an exact sufficient condition:
\[
\boxed{\left\lfloor d^2/2\right\rfloor+m-d+1\ge K_m.}
\]
For \(m\ge4\), this is equivalent to
\[
(d-1)^2\ge 2K_m-2m-1.
\]
Consequently define
\[
d_*(m)=1+\left\lceil\sqrt{\,2\left\lfloor(m+1)^2/4\right\rfloor-2m-1\,}\right\rceil.
\]
For \(m\ge4\), if \(d\ge d_*(m)\) and \(d\) is large enough for the Han–Zhong theorem, then the BGGH bound follows. As \(m\to\infty\),
\[
d_*(m)=m/\sqrt2+O(1).
\]

Equivalently, for all sufficiently large \(m\), any BGGH counterexample must have zero-sum-free independence number
\[
\alpha_0(S):=\max\{|B|:B\subseteq S,\ B\text{ zero-sum-free}\}
<d_*(m).
\]
This is a new structural restriction on a hypothetical counterexample. It is independent of the minimum-counterexample machinery and uses only the Han–Zhong zero-sum-free lower bound plus Kneser. It does not show that every aperiodic \(S\) has such a large zero-sum-free core, and it leaves the \(\alpha_0(S)<d_*(m)\) regime untouched.

## Proof details for the threshold equivalence

For \(m\ge4\), \(K_m-m+d-1>0\) whenever \(d\ge1\). The sufficient condition is equivalent to
\[
\left\lfloor d^2/2\right\rfloor\ge K_m-m+d-1.
\]
The right side is an integer, so this is equivalent to
\[
d^2/2\ge K_m-m+d-1,
\]
which rearranges to \((d-1)^2\ge2K_m-2m-1\). Thus \(d_*(m)\) is the smallest integer \(d\) for which this particular Kneser-plus-zero-sum-free estimate reaches the BGGH threshold. The threshold is not claimed to be necessary for BGGH itself.

The Han–Zhong input is a recent preprint and remains an external theorem dependency; its hypothesis is zero-sum-freeness, not merely aperiodicity of \(\Sigma(B)\). This criterion is deliberately stated with that exact stronger hypothesis.

## Boundary example: why the small-core regime matters

For (S={pm1,ldots,pm k}subseteqmathbf Z/pmathbf Z), with (p>k(k+1)+1), one has
[
Sigma(S)=[-k(k+1)/2, k(k+1)/2]
]
as a non-wrapping interval, so it is aperiodic and has size (k(k+1)+1=F(2k)), the sharp BGGH value. A zero-sum-free subset can contain at most one element from each antipodal pair, while ({1,ldots,k}) itself is zero-sum-free; hence (alpha_0(S)=k=m/2). Thus the criterion's (m/sqrt2+O(1)) threshold deliberately misses the sharp symmetric examples. It is a useful restriction on nonsymmetric/high-core counterexamples, not a route that can by itself settle the conjecture.

## Minimal-counterexample strengthening

For a lexicographic minimum BGGH counterexample, every proper subset \(T\subsetneq S\) already satisfies BGGH, because \(\Sigma(T)\) is aperiodic by inheritance and \(m\)-minimality applies. Thus the complement term can be bounded by \(F(m-d)\), rather than merely \(m-d+1\):
\[
|\Sigma(T)|\ge F(m-d)=\left\lfloor\frac{(m-d+1)^2}{4}\right\rfloor+1.
\]
Kneser now gives
\[
|\Sigma(S)|\ge
\left\lfloor\frac{d^2}{2}\right\rfloor+
\left\lfloor\frac{(m-d+1)^2}{4}\right\rfloor+2.
\]
Hence a minimum counterexample is impossible whenever
\[
\boxed{\left\lfloor\frac{d^2}{2}\right\rfloor+
\left\lfloor\frac{(m-d+1)^2}{4}\right\rfloor+1
\ge \left\lfloor\frac{(m+1)^2}{4}\right\rfloor.}
\]
A convenient explicit sufficient threshold is
\[
d\ge D(m):=\left\lceil\frac{2(m+1)}{3}\right\rceil
\qquad (m\ge4).
\]
To verify it, put \(a=m+1\). If \(3\nmid a\), then \(3d\ge2a+1\), so \(3d^2-2ad-1=d(3d-2a)-1\ge d-1\ge0\). The floor bounds \(\lfloor x/2\rfloor\ge x/2-1/2\), \(\lfloor y/4\rfloor\ge y/4-3/4\), and \(\lfloor z/4\rfloor\le z/4\) show that the difference between the left and right sides of the boxed condition is at least
\[
\frac{3d^2-2ad-1}{4}\ge0.
\]
If \(3\mid a\), write \(a=3q\). For \(d\ge2q+1\), the same floor-bound argument gives a positive difference. The only remaining boundary is \(d=2q\), where the condition is exact:
\[
\left\lfloor\frac{d^2}{2}\right\rfloor+
\left\lfloor\frac{(a-d)^2}{4}\right\rfloor+1
=2q^2+\left\lfloor\frac{q^2}{4}\right\rfloor+1
>\left\lfloor\frac{9q^2}{4}\right\rfloor
=\left\lfloor\frac{a^2}{4}\right\rfloor.
\]
Thus the boxed condition holds for every \(d\ge D(m)\).

Consequently, for all sufficiently large \(m\) (large enough that \(D(m)\) is beyond the Han–Zhong threshold), a lexicographic minimum counterexample must satisfy
\[
\alpha_0(S)<D(m),\qquad
\text{hence }\alpha_0(S)\le \left\lceil\frac{2(m+1)}{3}\right\rceil-1.
\]
This improves the universal \(m/\sqrt2+O(1)\) restriction above to a \(2m/3+O(1)\) restriction by using the already-established BGGH bound on the complement. It is specific to the minimal-counterexample setting.
