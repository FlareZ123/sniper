# All dimensions: the binary grid is the unique nontrivial extremum

Agent 75, 2026-12-15. Author-level companion to the uniform-matroid phase conjecture in this dossier. The original Chan–Pak–Panova antiblocking assertion has already been counted; no additional original count. Independent review and scoped priority pending.

## Statement

For integers \(d\ge2,\ 1\le r<d,\ t\ge2\), let
\[
F_{d,r}(t)=t^{-d}\#\{0\le x_i\le t-1,\ \sum_i x_i\le r(t-1)\}.
\]
For every integer \(t\ge3\),
\[
\boxed{\quad
\begin{cases}
F_{d,r}(t)<F_{d,r}(2),&2r\le d+1,\\
F_{d,r}(t)>F_{d,r}(2),&2r>d+1.
\end{cases}\quad}                                                   \tag{1}
\]
Full rank is constant and \(F_{d,r}(1)=1\) for nontrivial rank. In particular **the entire first-step comparison \(2\to3\) is resolved at every rank and dimension**, and the binary grid is the unique minimum over all positive integer grid sizes in the upper phase. On the lower phase it is the unique maximum among \(t\ge2\). This is not the full consecutive-grid conjecture for \(t\ge3\).

The low-rank strict inequality is an application of an old Rademacher comparison (Kleitman diametric theorem), and the two central lines are A70's previously proved Fourier theorem. The new part is the **upper-rank strict comparison against every finer grid**, including the unbounded rank/corank region. It uses a two-coordinate convex-order transfer to reduce every rank to just two central boundaries, a uniform local Fourier bound for large dimensions, and exact polynomial signs for the remaining bounded dimensions and **all** real reciprocal grids \(0\le1/t\le1/3\) at those boundaries.

## 1. Binary domination of inclusive tails

Write \(A=t-1\), \(Z_{d,t}=\sum_i(2X_i/A-1)\) with iid uniform digits \(X_i\in\{0,\ldots,A\}\), and \(W_d\) a sum of \(d\) independent fair signs. For \(2r<d\), put \(c=d-2r>0\). Then \(F_{d,r}(t)=\Pr(Z_{d,t}\ge c)\) by reflection.

For any independent symmetric variables in \([-1,1]\), condition on their magnitudes \(a_i\in[0,1]\), and use independent fair signs. (At magnitude zero the sign can be assigned independently.) Two sign vectors in the event \(\sum_i a_i\varepsilon_i\ge c\) must have Hamming distance at most \(d-c=2r\): if they disagree on \(m\) coordinates, the sum of their two weighted sums is at most \(2(d-m)\). By Kleitman's diametric theorem for the binary cube (diameter \(2r<d\)), the event contains at most \(\sum_{j=0}^r\binom dj\) sign vectors. This proves the non-strict comparison even for arbitrary independent symmetric variables bounded by one; it is the parity-aligned case of the older bounded-symmetric-variable comparison of Dzindzalieta–Juškevičius–Šileikis, [arXiv:1111.6332](https://arxiv.org/abs/1111.6332), Theorem 4.2 (odd Lipschitz functions), based on Kleitman. We do not claim that result as new.

For the uniform digit law with \(t\ge3\), there is positive probability all magnitudes equal a fixed \(a<1\). If \(a=0\) the tail is empty; if \(a>0\) then \(c/a>c\) excludes at least the nonempty level \(W_d=c\). Thus the averaged comparison is strict. The cases \(2r=d\) and \(2r=d+1\) are the earlier A70 [central-line theorem](uniform-tail-phase-agent70.md), Section 3 (strict real monotonicity on those lines). This proves the first half of (1).

## 2. Upper phase: reduction to central boundaries by convex order

For \(2r>d+1\) set \(h=d-r\ge1\) and \(c=d-2h\ge2\). The complement is the strict upper tail:
\[
1-F_{d,r}(t)=\Pr(Z_{d,t}>c).
\]
Here \(c\equiv d\pmod2\). We prove
\[
D_d(c):=\Pr(W_d>c)-\Pr(Z_{d,t}>c)>0
\quad(c\equiv d\pmod2,\ 2\le c\le d-2),                       \tag{2}
\]
and \(D_d(c)=0\) for \(c\ge d\). All dimensions below are for fixed arbitrary integer \(t\ge3\).

The centered digit law is symmetric unimodal on its lattice (spacing \(2/A\)); its \(d\)-fold convolution remains symmetric unimodal. One elementary proof for the convolution of two such laws on aligned/half-aligned lattices decomposes each into a nonnegative mixture of centered uniform interval laws, since their successive radial mass differences are nonnegative. The convolution of two centered integer interval laws is symmetric trapezoidal, hence unimodal; the same remains true with half-integer lattice offsets. Iteration proves the assertion.

Let \(G_d\) be the piecewise-linear interpolation of the strict tail \(x\mapsto\Pr(Z_{d,t}>x)\) at every point of the lattice \(-d+(2/A)\mathbb Z\), including outside support. On \([0,\infty)\) it is convex: each interval slope is minus the mass at its right endpoint divided by \(2/A\), and these masses decrease at nonnegative endpoints. For the interval straddling zero the right endpoint is positive and the subsequent slopes again increase.

Let \(U\) denote a sum of two independent fair signs, and \(V\) an independent two-digit centered normalized sum. For every convex function \(\psi\) on \([-2,2]\),
\[
\mathbb E\psi(U)\ge\mathbb E\psi(V).
\]
Indeed each individual normalized centered digit is mean zero in \([-1,1]\); conditional on the other coordinate, the secant-line bound shows that replacing it by a fair sign increases the expectation. Repeat for the second coordinate. For every \(c\ge2\), \(\psi(y)=G_d(c-y)\) is convex on \([-2,2]\).

All arguments \(c-U\) and \(c-V\) are points of the exact \(d\)-digit lattice when \(c\equiv d\pmod2\). Thus the usual convolution identity gives
\[
\begin{split}
D_{d+2}(c)
&=\tfrac14D_d(c-2)+\tfrac12D_d(c)+\tfrac14D_d(c+2)\\
&\quad+\mathbb E G_d(c-U)-\mathbb E G_d(c-V)\\
&\ge\tfrac14D_d(c-2)+\tfrac12D_d(c)+\tfrac14D_d(c+2).           \tag{3}
\end{split}
\]
It is now enough to prove (2) at the **two boundaries** \(c=2\) for even \(d\ge4\), \(c=3\) for odd \(d\ge5\). Starting at \(d=2,3\) (trivial zero tails at or beyond support), induction by two proves (2): at the boundary use its own proof; above the boundary and \(c\le d\), the term \(D_d(c-2)\) in (3) is strictly positive by the preceding dimension, and the other terms are nonnegative. Beyond support the strict tails vanish. This handles arbitrarily distant ranks without any tail-estimate loss.

By symmetry the boundary comparisons are equivalent to strict central-mass comparisons:
\[
\Pr(|Z_{d,t}|\le c)>\Pr(|W_d|\le c).
\]
We prove both uniformly for \(d\ge256\) below; the finite remainder is certified in Section 4.

## 3. Uniform elementary local Fourier bound

Let \(Y=X-A/2\), \(\sigma_t^2=\mathbb E Y^2=(t^2-1)/12\), and write \(p_n(j)=\Pr(Y_1+\cdots+Y_n=j)\) for even \(n\), on its integer lattice. Write \(B_n=2^{-n}\binom n{n/2}\).

**Lemma.** For every \(t\ge3\), every even \(n\ge64\) and integer \(j\),
\[
p_n(0)\ge\frac{B_n}{2\sigma_t},\qquad
p_n(j)\ge p_n(0)\left(1-\frac{15j^2}{t^2n}\right).            \tag{4}
\]

Proof. The real characteristic function is
\(\phi_t(\theta)=\sin(t\theta/2)/(t\sin(\theta/2))\), with continuous value one at zero. Fourier inversion is applicable to the integer-valued sum since \(n\) is even. For \(0\le\theta\le \pi/(2\sigma_t)\le\pi\), the function \(v\mapsto \cos(\theta\sqrt v)\) is convex on \(0\le v\le A^2/4\): its second derivative has the sign of \(\sin u-u\cos u\) for \(u=\theta\sqrt v\in[0,\pi]\) (the limit at zero is positive), and this expression has nonnegative derivative \(u\sin u\). Indeed \(\theta A/2\le\pi\sqrt3/2<\pi\). Jensen gives \(\phi_t(\theta)\ge\cos(\sigma_t\theta)\ge0\). Since even powers of \(\phi_t\) are nonnegative everywhere,
\[
p_n(0)\ge \frac1{\pi\sigma_t}\int_0^{\pi/2}\cos^n u\,du
=\frac{B_n}{2\sigma_t}.
\]
The cosine integral identity follows from integration by parts or the constant coefficient of \((e^{iu}+e^{-iu})^n/2^n\). Also \(B_n\ge1/\sqrt{2n}\): write \(n=2m\), start at \(m=1\), and use
\(B_{2m+2}/B_{2m}=(2m+1)/(2m+2)\ge\sqrt{m/(m+1)}\).
It follows \(p_n(0)\ge\sqrt{3/2}/(t\sqrt n)>6/(5t\sqrt n)\).

For the difference bound put \(u=t\theta/2\) and
\[
J_n=\int_0^{t\pi/2}u^2|\phi_t(2u/t)|^n\,du.
\]
On \(0\le u\le\pi/2\), \(|Y\theta|\le\pi/2\). The inequality \(1-\cos x\ge4x^2/\pi^2\) on this interval follows from monotonicity of \(\sin v/v\) for \(0<v\le\pi/4\). Since \(\sigma_t^2\theta^2\ge8u^2/27\),
\[
0\le\phi_t(2u/t)\le \exp(-32u^2/(27\pi^2)).
\]
On \([\pi/2,\pi]\) the nonnegative ratio \(\sin u/(t\sin(u/t))\) is decreasing: its log derivative is \(\cot u-t^{-1}\cot(u/t)\le0\), since \(v\cot v\) decreases on \((0,\pi)\). Hence it is bounded by \(\exp(-8/27)\). On \([\pi,t\pi/2]\), \(\sin(u/t)\ge2u/(t\pi)\), so the absolute ratio is at most \(\pi/(2u)\). Integrating the three bounds and extending the first and third integrals to infinity gives
\[
J_n\le \frac{\sqrt\pi}{4(32/(27\pi^2))^{3/2}n^{3/2}}
+\frac{\pi^3}{3}e^{-8n/27}
+\frac{\pi^3\,2^{-n}}{n-3}
<\frac{13}{n^{3/2}}.
\]
For explicit constants: \(\pi<22/7\) implies \(32/(27\pi^2)>1/9\) and \(\sqrt\pi<16/9\), so the first coefficient is below 12. For \(n\ge64\), \(e^{-8n/27}\le2^{-n/4}\), and \(n^{3/2}2^{-n/4}\le n^2 2^{-n/4}\le64^2 2^{-16}=1/16\) by monotonicity (log derivative \(2/n-(\log2)/4<0\)). The second term multiplied by \(n^{3/2}\) is below \(2/3\). The third likewise is below \(32\cdot64^2 2^{-64}<1/3\), using \(\pi^3<32\) and monotonicity of \(n^2 2^{-n}\).

Finally even-power inversion and \(1-\cos(j\theta)\le j^2\theta^2/2\) give
\[
p_n(0)-p_n(j)\le\frac{4j^2}{\pi t^3}J_n.
\]
Divide by the lower bound \(6/(5t\sqrt n)\) and use \(\pi>3\): the resulting coefficient \(4\cdot13\cdot5/(6\pi)<15\). This proves (4). The bound remains valid when its right side is negative, so no support restriction is needed. ∎

**Even boundary.** If \(d=n\ge256\) is even and \(c=2\), the central interval of the original centered sum is \(|\sum Y_i|\le A\). There are \(2t-1\) integer lattice points; their average squared coordinate is \(A(A+1)/3\le t^2/3\). By (4),
\[
\Pr(|Z_{n,t}|\le2)\ge (2t-1)\frac{B_n}{2\sigma_t}(1-5/n)>3B_n.
\]
Indeed the factor \((2t-1)/(2\sigma_t)=\sqrt3(2t-1)/\sqrt{t^2-1}\) is increasing for \(t\ge3\) and minimized at \(t=3\); \(5\sqrt{3/8}(1-5/256)>3\) by squaring (integer check below). But \(\Pr(|W_n|\le2)=B_n(1+2n/(n+2))<3B_n\).

**Odd boundary.** Let \(d=n+1\) with even \(n\ge256\), \(c=3\). Condition on the last centered digit \(Y\). The permitted integer \(j\) for the other \(n\) digits satisfies \(|j+Y|\le3A/2\); the endpoints are integers because \(Y=X-A/2\). There are \(L=3t-2\) points, and the average squared coordinate is \(Y^2+(L^2-1)/12\). Averaging \(Y\) makes this at most \(5t^2/6\). Consequently
\[
\Pr(|Z_{n+1,t}|\le3)\ge(3t-2)\frac{B_n}{2\sigma_t}(1-25/(2n))>4B_n.
\]
The ratio \((3t-2)/(2\sigma_t)\) is increasing on \(t\ge3\), with minimum \(7\sqrt{3/8}\); \(7\sqrt{3/8}(1-25/512)>4\) by squaring. For the binary sum the mass is \(2[B_{n+2}+((d-1)/(d+3))B_{n+2}]<4B_{n+2}\le4B_n\). (The mass at \(W_{n+1}=1\) is \(B_{n+2}\) by Pascal's identity, and the mass at 3 is the displayed ratio times this.) Thus the odd boundary is also strict.

## 4. Exact finite certificate, with no bound on grid size

For each \(4\le d\le256\) choose \(c=2\) if even, \(c=3\) if odd, and \(h=(d-c)/2\ge1\). The strict tail
\[
T(t)=t^{-d}\#\{0\le x_i\le t-1,\ \sum x_i\le h(t-1)-1\}
\]
is the complementary tail at issue. By inclusion-exclusion, for \(s=1/t\),
\[
d!T(t)=P(s):=\sum_{j=0}^{h-1}(-1)^j\binom dj
       \prod_{a=-h}^{d-h-1}(h-j+as).
\]
At integer \(t\ge2\) each included term is the weak-composition count
\(\binom{(h-j)t+d-h-1}{d}\) multiplied by \(d!t^{-d}\); if there are no admissible weak compositions, the upper binomial index is a nonnegative integer smaller than \(d\) and the polynomial gives zero. For \(j\ge h\) the sum bound is negative and no term is needed. Thus the literal tail formula is exact. The coefficient at \(s^i\) is the elementary symmetric polynomial \(e_i(-h,\ldots,d-h-1)\) times \(\sum_{j<h}(-1)^j\binom dj (h-j)^{d-i}\).

Define the integral polynomial
\[
R(s)=d!\sum_{j=0}^{h-1}\binom dj-2^dP(s).
\]
It equals \(2^d d![T(2)-T(t)]\) at integer grids. It is divisible in \(\mathbb Z[s]\) by \(1-2s\): the coefficient recursion \(q_i=R_i+2q_{i-1}\), \(q_{-1}=0\), ends in zero (equivalently \(R(1/2)=0\)). Put \(Q=R/(1-2s)\), with \(K=\deg Q\). The checker verifies **every** coefficient of
\[
3^K(1+z)^K Q\!\left(\frac{z}{3(1+z)}\right)
=\sum_{k=0}^K z^k\sum_{i=0}^k q_i 3^{K-i}\binom{K-i}{k-i}
\]
is a strictly positive integer. Hence \(Q(s)>0\) for \(0\le s<1/3\) and at \(s=1/3\) (the leading coefficient of the transformed polynomial is positive, or take the limit after division by \(z^K\)). Thus \(R>0\) throughout \([0,1/3]\). This is an all-grid polynomial certificate, **not** checking finitely many \(t\)'s.

[Exact Node BigInt verifier](../sims/binary-grid-extremum-agent75.mjs) checked 253 boundary dimensions, 32,637 positive transformed coefficients, exact zero remainders for each, 187 independent digit-convolution literal count checks (d=4..20, t=2..12), and the two exact scalar inequalities \(75\cdot251^2>72\cdot256^2\), \(147\cdot487^2>128\cdot512^2\). All passed in the author runtime. It is small and uses only arbitrary-precision integers. All Fourier, convex-order and induction steps are proved above in prose; no end-to-end Lean claim. The overlap \(d=256\) is intentional. Together Sections 2–4 prove the upper half of (1).

## 5. Remaining obstruction to full consecutive monotonicity

The two-coordinate transfer is valuable because it proves every distant integer rank from central comparisons for the *binary* coarse grid: the two-step shifts are exactly \(-2,0,2\), preserving the parity-aligned threshold class. For nonbinary coarse grids, the analogous convex-order transfer acts at additional rational thresholds, so the two central boundary checks alone do not close the induction; treating it as such would be an error. A wider band of comparisons for piecewise-linear interpolated tails, with the correct lattice continuity correction, is the next natural obligation.

The new theorem establishes all \(2\to t\) comparisons (including \(2\to3\)) and unique binary extrema in the unbounded-rank regime, not all \(t\to t+1\). The prior A70 proof already handles all consecutive comparisons for \(\min(r,d-r)\le30\) and \(d\ge16\min(r,d-r)^2\); those remain valid. For the new strict upper-tail theorem, independent review and scoped external priority comparison remain pending. No new original problem count.
