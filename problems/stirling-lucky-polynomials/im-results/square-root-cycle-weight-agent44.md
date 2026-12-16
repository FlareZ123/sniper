# Square-root asymptotic for the comparator cycle weights

**Status:** self-contained derived partial result; not yet independently reviewed. It concerns the uniform-gap comparator (K_n), not the actual lucky polynomial directly.

## Statement

Let (q>0), (s=log q), and let
[
W_r(q)=qprod_{j=1}^{\lfloor(r-1)/2\rfloor}
\frac{(r-2j)q+j}{r-j}
]
be the cycle weight in the comparator model. Put
[
\Lambda(q)=\int_0^{1/2}
\log\frac{q(1-2x)+x}{1-x}\,dx.
]
For every compact (Q\subset(0,\infty)), uniformly for (q\in Q),
[
\boxed{\log W_r(q)-r\Lambda(q)
=\tfrac12\log q+O_Q(r^{-1}).}
]
Equivalently,
[
w_r(q):=W_r(q)e^{-r\Lambda(q)}
=\sqrt q\,(1+O_Q(r^{-1})).
]

The constant correction is exactly half the log-tilt, not merely an unspecified value in the interval between (0) and (s).

## Proof

Set
[
f_q(x)=\log(1+(2q-1)x)-\log(1+x),\qquad
g_q(x)=\frac1{1+(2q-1)x}.
]
The substitution (t=1-2x) in the definition of (\Lambda) gives
[
2\Lambda(q)=\int_0^1 f_q(x)\,dx,
\qquad f_q(0)=0,\quad f_q(1)=\log q=s.
]
On a compact (Q\subset(0,\infty)), the denominators in (f_q,g_q) are bounded away from zero, so their first two derivatives are uniformly bounded. The trapezoidal-rule error is therefore (O_Q(m^{-1})), uniformly in (q\in Q).

For even (r=2m), reindex (k=m-j) in the product:
[
W_{2m}(q)
=q\prod_{k=1}^{m-1}
\frac{m+(2q-1)k}{m+k}.
]
Consequently,
[
\begin{aligned}
\log W_{2m}(q)-2m\Lambda(q)
&=s+\sum_{k=1}^{m-1}f_q(k/m)
-m\int_0^1f_q(x)\,dx\\
&=s-\frac{f_q(0)+f_q(1)}2+O_Q(m^{-1})\\
&=\frac{s}{2}+O_Q(m^{-1}).
\end{aligned}
]

For odd (r=2m+1), reindex (k=m+1-j):
[
W_{2m+1}(q)
=q\prod_{k=1}^{m}
\frac{m+1-q+(2q-1)k}{m+k}.
]
Writing (x=k/m), each factor splits as
[
\frac{1+(2q-1)x}{1+x}
\left(1+\frac{1-q}{m}g_q(x)\right).
]
Uniform boundedness of (g_q,g_q') on (Q\times[0,1]), together with
(log(1+u)=u+O(u^2)) for uniformly small (u), gives
[
\sum_{k=1}^{m}\log\left(1+\frac{1-q}{m}g_q(k/m)\right)
=(1-q)\int_0^1g_q(x)\,dx+O_Q(m^{-1}).
]
The right-endpoint trapezoidal rule gives
[
\sum_{k=1}^{m}f_q(k/m)
=m\int_0^1f_q(x)\,dx+\frac{s}{2}+O_Q(m^{-1}).
]
For (q\ne1/2),
[
\int_0^1g_q(x)\,dx=\frac{\log(2q)}{2q-1},
\qquad
\Lambda(q)=q\frac{\log(2q)}{2q-1}-\log2.
]
Both expressions extend continuously to (q=1/2). Thus the constant term in
(log W_{2m+1}-(2m+1)\Lambda) is
[
\frac{3s}{2}
+(1-q)\frac{\log(2q)}{2q-1}
-\Lambda(q)
=\frac{s}{2}.
]
This proves the odd case as well. Exponentiating the uniform (O_Q(1/r)) error yields (w_r(q)=\sqrt q(1+O_Q(1/r))).

## Cycle-index consequence

Let (Z_n^K(q)=\mathbb E[q^{K_n}]) be the comparator normalizer. The permutation cycle-index identity gives, for (|z|<1),
[
\begin{aligned}
\mathcal Z_q(z)
&:=\sum_{n\ge0}e^{-n\Lambda(q)}Z_n^K(q)z^n\\
&=\exp\left(\sum_{r\ge1}\frac{w_r(q)}r z^r\right)\\
&=(1-z)^{-\sqrt q}\,G_q(z),
end{aligned}
]
where
[
G_q(z)=\exp\left(\sum_{r\ge1}
\frac{w_r(q)-\sqrt q}{r}z^r\right).
]
Since (w_r(q)-\sqrt q=O_Q(r^{-1})), the exponent series converges absolutely at (z=1). Hence
[
0<G_q(1)=\exp\left(\sum_{r\ge1}
\frac{w_r(q)-\sqrt q}{r}\right)<\infty
]
and
[
\mathcal Z_q(z)\sim G_q(1)(1-z)^{-\sqrt q}
\quad(z\uparrow1).
]
The coefficients of (mathcal Z_q) are nonnegative. The power-series Karamata Tauberian theorem therefore yields the cumulative-normalizer asymptotic
[
\boxed{
\sum_{n=0}^{N}e^{-n\Lambda(q)}Z_n^K(q)
\sim\frac{G_q(1)}{\Gamma(1+\sqrt q)}N^{\sqrt q}.
}
]

This Tauberian step alone is cumulative; the pointwise conclusion is proved separately below. Neither result transfers automatically to the actual lucky polynomial.

## Research value and original proof obligation (completed below)

The existing P47 transfer uses only the coarse per-cycle bound
(\log W_r-r\Lambda\in[\min(0,s),\max(0,s)]), leading to a broad (O(\log n)) normalizer estimate. The square-root correction identifies the limiting cycle fugacity and gives an exact singular factor for the comparator's cycle-index generating function. The pointwise coefficient theorem is supplied in the completion below; the P47 cutoff and conditional eventual-unimodality status remain distinct.

## Pointwise normalizer and uniform prefix control

**Completion, 15 December 2026.** The pointwise obligation above is now proved. Uniformly on every compact positive q interval, put theta=sqrt(q) and b_n(theta)=prod_(j=1)^n(1+(theta-1)/j), with b_0=1. Then

    exp(-n Lambda(q)) Z_n^K(q)
      = G_q(1) b_n(theta) [1+O_Q(log(n+2)/(n+1))]
      = [G_q(1)/Gamma(theta)] n^(theta-1)
                               [1+O_Q(log n/n)]   (n>=2).       (7)

In particular there are c_Q,C_Q>0 such that, uniformly on the same compact interval and every n>=0,

    c_Q (n+1)^(theta-1) <= exp(-n Lambda(q)) Z_n^K(q)
                         <= C_Q (n+1)^(theta-1).                (8)

Here is a direct proof that does not infer a pointwise asymptotic from the cumulative Tauberian result. In the convolution algebra of sequences with norm ||a||=sup_(n>=0) (n+1)^2 |a_n|, splitting a convolution at n/2 gives

    ||a*b|| <= 8 (sum_(j>=1) j^(-2)) ||a|| ||b||.

Indeed one of the indices k+1,n-k+1 is at least (n+1)/2; bound that inverse square by 4/(n+1)^2 and sum the other inverse square over each half. Thus the exponential series converges in this complete normed algebra (rescaling the norm by the displayed constant if desired).

The coefficients h_r=(w_r(q)-theta)/r of log G_q are O_Q((r+1)^(-2)), uniformly; h_0=0. The convolution exponential therefore gives g_k=[z^k]G_q(z)=O_Q((k+1)^(-2)). Their absolutely convergent sum is G_q(1)>0, uniformly bounded away from zero because the real series for log G_q(1) is uniformly absolutely summable.

For k<=n/2 the exact product b_j/b_(j-1)=1+(theta-1)/j shows

    b_(n-k)/b_n = 1+O_Q(k/(n+1)).

Also b_n(theta) is comparable uniformly to (n+1)^(theta-1): sum log(1+(theta-1)/j) using the uniform O(j^-2) Taylor remainder for j above a compact-dependent constant; finitely many smaller factors are positive and uniformly bounded above and below. Hence

    sum_(k>n/2)^n |g_k| b_(n-k)/b_n
       <= O_Q(n^-2) sum_(j<=n/2) (j+1)^(theta-1)/b_n
       = O_Q(1/n).

For k<=n/2 the error in replacing b_(n-k)/b_n by 1 sums to O_Q(log(n+2)/(n+1)) by the inverse-square coefficient bound. The omitted tail of sum g_k is O_Q(1/n). Combining with the exact coefficient convolution proves the first equality of (7). The standard uniform gamma-ratio estimate b_n(theta)=Gamma(n+theta)/(Gamma(theta)Gamma(n+1))=n^(theta-1)/Gamma(theta)[1+O_Q(1/n)] gives the second. The elementary comparable bounds just proved and finitely many positive initial normalizers imply (8). All constants can be obtained from explicit derivative bounds in the trapezoidal proof, the convolution norm estimate and finitely many initial factors; no unknown asymptotic constant is needed for existence.

This improves the previous cumulative statement to an actual pointwise theorem and gives a useful prefix bound. For q>=1, the reset domination of A47 gives, for any event A measurable through order m,

    P^K_(n,s)(A) <= (Z_m^K Z_(n-m)^K/Z_n^K) P^K_(m,s)(A)
                 <= (C_Q^2/c_Q)(m+1)^(theta-1) P^K_(m,s)(A).

Indeed (n-m+1)/(n+1)<=1 and theta-1>=0. The polynomial factor is now in the PREFIX LENGTH m, not the full horizon n. In particular high-coordinate exceptions with geometric reference prefix tails retain uniform exponential moments even under the full positive comparator tilt. For q<=1, the cutoff eigenmeasure Q_s of A137 obeys

    dP^K_(n,s)/dQ_s <= c_Q^(-1)(n+1)^(1-theta),

improving the old exponent |s|. These two consequences are used in [weighted fragmentation pressure](weighted-fragmentation-pressure-agent44.md).

**Analytic cumulant refinement.** Fix a compact real s interval. All per-cycle factors and the integrand extend holomorphically to a sufficiently small complex neighborhood of it, with q=exp(s), denominators nonzero and logarithms chosen continuously from the positive real axis. The same trapezoidal argument, algebra norm, and convolution estimates apply there with theta=exp(s/2), Re(theta) bounded below by a positive constant, and absolute values bounded by the corresponding real powers n^(Re(theta)-1). In particular (7) holds there uniformly. The leading factor A(s)=G_(exp(s))(1)/Gamma(exp(s/2)) is nonzero and holomorphic. For large n the relative error is uniformly small, so the analytic logarithm of 1+error is O(log n/n). Cauchy's estimate on a smaller fixed neighborhood yields, for every fixed derivative order j,

    d^j/ds^j log Z_n^K(s)
      = n Lambda^(j)(s) + d^j/ds^j(exp(s/2)-1) log n
        + d^j/ds^j log A(s) + O_(Q,j)(log n/n).                (9)

For j>=1 these are exactly the tilted comparator cumulants. In particular the unweighted comparator mean is mu*n+(1/2)log n+O(1) and variance v0*n+(1/4)log n+O(1); this is not an assertion about the actual Stirling mean/variance. Combining (7) with the previously proved uniform tilted comparator local CLT also gives, uniformly x=k/n in compact subsets of (0,1/2), s=s(x),

    P(K_n=k) = [G_q(1)/(Gamma(theta) sqrt(2 pi Lambda''(s)))]
               n^(theta-3/2) exp(-n I(x)) [1+O_Q(log n/sqrt(n))].

The local error here uses the quantitative comparator derivative estimate in [shared neutral smoothing](shared-neutral-smoothing-agent44.md). This is a comparator-only precise saddlepoint law; the actual fixed-nonzero-tilt local CLT remains open.

The exact finite convolution identity is independently checked on 1200 rational coefficient cases in [check_fragmentation44.py](../sims/check_fragmentation44.py). The weighted convolution tail estimate and analytic arguments above are the proof, not an extrapolation from those checks. Author-level, independent review pending, no original solved-count change.
