# Agent 130 — asymptotic root-of-unity strengthening for CPDB11

The four-length (R=51/25) bound can be sharpened further by taking **all** block lengths congruent to 2 modulo 4 in one hollow Toeplitz family.

For each (n), set (h_{i,i+\ell-1}=2) whenever (ell\equiv2\pmod4) and (2\le\ell\le n), with all other strict upper entries zero, diagonal zero, and subdiagonal one. Then
[
P_n(x)=xP_{n-1}(x)-2\sum_{j\ge0,\,4j+2\le n}P_{n-(4j+2)}(x).
]
At (x=i), (P_n(i)=i^n s_n), where
[
s_n=s_{n-1}+2\sum_{j\ge0,\,4j+2\le n}s_{n-(4j+2)}.
]
The generating function is exactly
[
S(t)=\sum_{n\ge0}s_nt^n
=\frac{1}{1-t-2t^2/(1-t^4)}
=\frac{1-t^4}{1-t-2t^2-t^4+t^5}.
]
Let (t_*>0) be the unique root of (1=t+2t^2/(1-t^4)) in ((0,1/2)), and (R_*=1/t_*). Equivalently, (R_*>2) is the unique root greater than 2 of
[
R^5-R^4-2R^3-R+1=0,
]
numerically (R_*\approx2.0402870).

The dominant-pole claim is elementary: if (D(t)=1-t-2t^2-t^4+t^5) vanished at (|t|\le t_*), then
[
1=\left|t+\frac{2t^2}{1-t^4}\right|
\le |t|+\frac{2|t|^2}{1-|t|^4}
\le t_*+\frac{2t_*^2}{1-t_*^4}=1.
]
Equality throughout forces (|t|=t_*) and (t) positive real, hence (t=t_*). The root is simple because the right-hand side is strictly increasing on ((0,1/2)). Thus it is the unique pole of minimum modulus and (s_n\sim c_*R_*^n) for (c_*>0).

Finally, (|P_n(i)|=s_n\le(n+1)h_n), so
[
\liminf_{n\to\infty}h_n^{1/n}\ge R_*\approx2.0402870.
]
This is the exact exponential rate of this explicit hollow Toeplitz witness family, and improves the finite (R=2.04) certificate slightly. It does not claim that (R_*) is the optimal rate for the full CPDB family.
