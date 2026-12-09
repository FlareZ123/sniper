# Complete zero-side overlap at the sharp exponent

Agent 7, 2026-12-01. Candidate rigorous interval theorem, independent
review pending. This supersedes the conservative zero-facet widths
on the entire part of the zero collar lying on the nonmajor side of
the normalized three-weight face.

## Theorem

At \(q=\log_2 3,\ p=q/(q-1)\), let
\[
 \lambda=(\epsilon,(1-\epsilon)a_1,(1-\epsilon)a_2,
                          (1-\epsilon)a_3),\quad
 0\le\epsilon\le1/80,\quad a_1\le a_2\le a_3\le1/2,\quad \sum a_i=1,
\]
with \(\epsilon\) a least original weight. Then \(H_q(\lambda)\le1\).
Thus the zero-side collar now overlaps the compact core everywhere
except where the remaining normalized maximum exceeds 1/2.
That exceptional strip is on the mixed-major side, not a positive
zero-face interior. The full sharp endpoint is still unresolved.

For \(a=a_1<1/24\), this follows immediately from the
[doubled vertex theorem](doubled-vertex-collar-agent7.md), since the
two least original weights sum to less than \(1/24+1/80<1/16\).
We prove the entire remaining range \(1/24\le a\le1/3\) below.

## 1. Explicit dual certificate

Put \(r=p-1,\ s=p-2,\ t=a/(1-a),\ k=(a_3-a_2)/a\).
The sorted normalized weights have the exact domain
\[
  1/24\le a\le1/3,\quad 0\le k\le1,\quad a(3+k)\le1,
\quad w=(a,(1-a-ak)/2,(1-a+ak)/2).
\]
Choose signed coefficients
\[
 \beta=(1-2t^r,\ t^r+k(1-t^{r-1}),\ t^r-k(1-t^{r-1})).
\]
For \(a\ge13/50\) we may instead use
\[
 \widetilde\beta=\beta+k(3/25,9/50,-3/10).
\]
Use the former for \(a\le13/50\) and latter for \(a\ge13/50\);
both are certified at the shared boundary. Write b_i for the chosen
coefficients and set \(\alpha_i=(1-\epsilon)w_i+\epsilon b_i\).
Their sum is one and positivity is verified by interval enclosure
over the full parameter interval in the checker (including each
accepted box's whole integration partition).

By the scalar four-ball duality it is sufficient to prove
\[
 \sum_{i=1}^3\frac{|f_0+f_i|^p}{\alpha_i^{p-1}}
 \le \frac{|f_0|^p}{\epsilon^{p-1}}+
          \sum_{i=1}^3\frac{|f_i|^p}{((1-\epsilon)w_i)^{p-1}}
 \quad\text{for }\sum_{i=0}^3 f_i=0. \tag{1}
\]
At epsilon=0 use the known three-supported four-ball theorem.
At epsilon>0 write
\[
 f_0=\epsilon u,\quad f_i=(1-\epsilon)w_i z_i-\epsilon w_i u,\quad
 z=(e+ky,y-te,-y-te).
\]
Every zero-sum row admits this representation: u=f_0/epsilon,
the z_i have w-weighted mean zero, and the two displayed e,y
directions span that plane. Denote the right minus left side of (1)
by \(H(\epsilon)\). We have \(H(0)=0\), using its continuous
perspective form; its first derivative at zero is exactly
\[
 H_1=|u|^p-pu\sum_i\phi_p(z_i)+r\sum_i b_i |z_i|^p.
\tag{2}
\]
For the lower a range, \(t\ge1/23>1/64\), the
[uniform signed gradient theorem](uniform-exponent-gradient-agent7.md)
implies \(\sum_i\beta_i|z_i|^p\ge|\sum_i\phi_p(z_i)|^q\).
Fenchel's scalar inequality therefore gives \(H_1\ge0\), including
k=1. In the upper range we do not assume any prior gradient
inequality for the modified coefficients: the checker directly
encloses (2).

## 2. Uniform second derivative integration

For a perspective term \(g(x)=l(x)|n(x)/l(x)|^p\) with n,l affine
and l positive, direct differentiation gives
\[
 g''=pr\,|n/l|^s(n'l-nl')^2/l^3.
\]
At zero n the formula extends continuously because p>2.
For (1), put \(\delta_i=(1-w_i)u-b_i z_i\). Then
\[
\frac{H''(x)}{pr}=
 \sum_i\left[
 \frac{w_i u^2}{(1-x)^3}
   \left|z_i-\frac{x u}{1-x}\right|^s
 -\frac{w_i^2\delta_i^2}{\alpha_i(x)^3}
   \left|z_i+\frac{x\delta_i}{\alpha_i(x)}\right|^s
 \right].
\tag{3}
\]
This stable derivative formula removes the cancellation of the
original gap as epsilon tends to zero.

Set E=1/80. For a fixed box in (a,k,e,y,u), suppose L encloses
H_1 from below and M_j is a lower enclosure of H'' throughout
\(x\in[jE/N,(j+1)E/N]\). For every \(0<\epsilon\le E\),
\[
\begin{aligned}
H(\epsilon)/\epsilon
 &= H_1+\int_0^\epsilon(1-x/\epsilon)H''(x)\,dx\\
 &\ge L+\frac{E}{N}\sum_{j=0}^{N-1}
       \left(1-\frac{2j+1}{2N}\right)\min(0,M_j).
\end{aligned}
\tag{4}
\]
For negative lower bounds the kernel is bounded above by
\(1-x/E\), and extending their integration to all of [0,E]
can only decrease the lower bound. If all M_j>=0 and L>=0,
nonnegativity is immediate. Otherwise (4) is tested directly.
This proves an entire inward segment at once, not sampled epsilon
values, and avoids the overconservative global minimum H'' bound.

In (3), the affine alpha and the two fractional-linear ratios
in x have ranges contained in the hull of their endpoint
enclosures (denominators positive). This is used to tighten
the interval evaluation. Every denominator is checked positive.

## 3. Exhaustive continuum certificate

[Checker](zero-facet-overlap-agent7.cpp), source commit
15407cece6800facafff350b9c48196ba19492cb, tested SHA256
355bfd096863e4497a4c520e3f1ef5467394127d859e608db49292fb5c3d1397.
Normalize \(\max(|e|,|y|,|u|)=1\) and reverse simultaneous signs
to choose one coordinate +1. This gives three closed [-1,1]^2
direction charts. The initial boxes include both a ranges, k in
[0,1], and each chart. A box is discarded only if the rigorous
lower bound on a(3+k) exceeds one. All other boxes must pass or
be subdivided. Interval automatic differentiation of (2) gives
a mean-value lower enclosure, combined with its direct enclosure.
In the lower a range the established nonnegative H_1 may be used
as an additional lower bound. In the upper a range no such bound
is assumed. The checker tries N=1,4,16,64 in (4).

Every arithmetic interval operation is outward binary64 with
nextafter and no contraction/fast-math. MPFR directed log/power
initializes exponent and power-table intervals. The mantissa
Taylor enclosure is the one proved in the
[compact shell checker](fourball-shell-fast-agent7.md), here
for exponents r and s in (0,2); |x|^p=|x||x|^r.
Since the fourth derivative of (1+z)^v for 0<v<2,z>=0 has
magnitude at most 12, the cubic Taylor remainder bound z^4
is conservative. Scale powers 2^(k r), 2^(k s) are enclosed
by MPFR, including interval multiplication in the exponent.
All sign and acceptance decisions use outward enclosures.

Compile and replay:
~~~
g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math \
 zero-facet-overlap-agent7.cpp -lmpfr -lgmp -o zero
for high in 0 1; do
  for chart in 0 1 2; do ./zero "$chart" "$high" 5000000 || exit 1; done
done
~~~
The tested runtime linked -Wl,-l:libmpfr.so.6 -lgmp and used the
included ABI declarations (no development symlink).

All six runs completed with empty stacks:

| high | chart | nodes | accepted | discarded | positive H'' | max depth |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 104615 | 52295 | 13 | 0 | 28 |
| 0 | 1 | 344265 | 172133 | 0 | 5785 | 33 |
| 0 | 2 | 146329 | 73131 | 34 | 4377 | 29 |
| 1 | 0 | 3193 | 1337 | 260 | 0 | 15 |
| 1 | 1 | 5115 | 2165 | 393 | 64 | 18 |
| 1 | 2 | 6933 | 2908 | 559 | 94 | 18 |

The lower-range zeros in the global minimum recorded margin
are allowed: the first derivative theorem includes equality
at the face ray, and (4) requires nonnegativity. The upper-range
modified coefficients are important: the unmodified beta alone
fails at some inward profiles near equal first two weights.
The new rational redistribution fixes this without any assumed
gradient bound on the modified branch.

By homogeneity, (1) holds in all scalar directions and the
dimension-free four-ball conclusion follows. The remaining
major-side and mixed strips require additional arguments.
