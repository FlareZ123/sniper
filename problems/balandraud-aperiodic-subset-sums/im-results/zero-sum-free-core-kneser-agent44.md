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
