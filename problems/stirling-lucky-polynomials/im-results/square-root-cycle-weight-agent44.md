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

This is a cumulative asymptotic, not a pointwise asymptotic for (Z_n^K(q)). In particular, it does not by itself prove (Z_n^K(q)e^{-n\Lambda(q)}\sim c n^{\sqrt q-1}). Nor does it transfer automatically from the comparator to the actual lucky polynomial.

## Research value and next proof obligation

The existing P47 transfer uses only the coarse per-cycle bound
(\log W_r-r\Lambda\in[\min(0,s),\max(0,s)]), leading to a broad (O(\log n)) normalizer estimate. The square-root correction identifies the limiting cycle fugacity and gives an exact singular factor for the comparator's cycle-index generating function. A useful next step is a pointwise coefficient theorem (or a uniform bound on the coefficient ratio) strong enough to sharpen (\log Z_n^K-n\Lambda) and the tilted expected cycle count. Until that step is proved, this refinement does not change the P47 cutoff or its conditional eventual-unimodality status.
