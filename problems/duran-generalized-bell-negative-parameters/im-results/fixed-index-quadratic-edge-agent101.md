# Fixed-index edge roots for positive quadratic Bell blocks

**Status:** independently proved partial lemma; this does not establish the full eventual-real-rootedness conjecture.

Let (B[p]) denote the Bell transform, characterized by
[
e^x B[p](x)=\sum_{k\ge 0}p(k)\frac{x^k}{k!}.
]
Let (q\in\mathbb R[t]) be strictly positive on the real axis (in particular, (q(t)=(t-u)^2+v^2) with (v>0)), and put
[
F_m(x)=B[t^m q(t)](x),\qquad
G_m(x)=\frac{e^xF_m(x)}{x}
=\sum_{k\ge1} k^m q(k)\frac{x^{k-1}}{k!}.
]

## Fixed-index edge-root asymptotic

For every fixed integer (j\ge1), set (\rho_j=j/(j+1)). Then (G_m) has a simple negative zero (x_{j,m}) for all sufficiently large (m), and
[
x_{j,m}
=-\frac{(j+1)q(j)}{q(j+1)}
\left(\frac{j}{j+1}\right)^m(1+o(1)).
]
Consequently, for every fixed (J), (F_m) has at least (J) distinct simple negative nonzero zeros for all sufficiently large (m).

**Proof.** For (z) in a compact subset of \(\mathbb C\), normalize
[
H_{m,j}(z)=
\frac{G_m(-z\rho_j^m)}
{j^m\rho_j^{m(j-1)}}.
]
Its (k)-th summand is
[
\frac{q(k)(-z)^{k-1}}{k!}
\left(\frac{k\rho_j^{k-1}}{j\rho_j^{j-1}}\right)^m.
]
The function (h(k)=k\rho_j^{k-1}) on positive integers has its maximum exactly at (k=j,j+1): the ratio (h(k+1)/h(k)=\rho_j(k+1)/k) is greater than one for (k<j), equal to one for (k=j), and less than one for (k>j). Since (q) has polynomial growth and the factorial dominates the tail, dominated convergence, uniformly on compact (z)-sets, gives
[
H_{m,j}(z)\longrightarrow
\frac{(-z)^{j-1}}{j!}
\left(q(j)-\frac{zq(j+1)}{j+1}\right).
]
The nonzero root (z_j=(j+1)q(j)/q(j+1)) of the limit is positive and simple. Hurwitz's theorem gives exactly one zero near (z_j) for large (m); because the functions have real coefficients and the disk can be chosen symmetric and to contain only this one zero, that zero is real. Rescaling gives the asserted negative zero and asymptotic. For distinct fixed (j), the scales (\rho_j^m) are exponentially separated, so the resulting zeros are distinct. \(\square\)

## A necessary edge check for reduced Touchard-root arguments

Define the reduced Touchard polynomial
[
C_m(x)=\frac{B[t^{m+1}](x)}x
=\sum_{r=0}^{m} S(m+1,r+1)x^r.
]
Its roots are simple and negative. Let \(\xi_m\) be its largest (closest-to-zero) root. Then
[
\xi_m=-2^{-m}(1+o(1)),\qquad
C_m'(\xi_m)=2^m(1+o(1)),\qquad
C_{m-1}(\xi_m)=\frac12+o(1),
]
and hence
[
\frac{\xi_m C_m'(\xi_m)}{C_{m-1}(\xi_m)}
\longrightarrow -2.
]

Indeed, (S(m+1,2)=2^m-1), while for (r\ge2),
[
S(m+1,r+1)\le\frac{(r+1)^{m+1}}{(r+1)!},
\qquad
\frac{r+1}{2^r}\le\frac34.
]
It follows uniformly for (z) in compact sets that
[
C_m(-z2^{-m})=1-z+O((3/4)^m).
]
The unique root near (z=1) is \(\xi_m\). The derivative and (C_{m-1}) estimates follow by the same coefficient bounds and the identities (S(m+1,2)=2^m-1), (S(m,2)=2^{m-1}-1).

**Consequence for proof audits.** Any estimate involving
\(\left|\xi_i C_m'(\xi_i)/C_{m-1}(\xi_i)\right|\)
that is claimed to diverge uniformly over *all* roots of (C_m) is false: the largest-root edge has limit (2). This does not contradict eventual real-rootedness. It means a valid bulk estimate must exclude this edge and the fixed-index edge roots must be treated separately. The fixed-index asymptotic above supplies such an edge analysis.

## Remaining obligation

This note does not prove that the number of real negative roots grows to the full degree (m+1) of (F_m/x). A uniform argument for indices growing with (m), or an equivalent complete critical-value/Sturm argument, is still required before the quadratic multiplier lemma can be accepted.
