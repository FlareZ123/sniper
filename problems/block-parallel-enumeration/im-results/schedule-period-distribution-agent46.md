# Schedule periods under the cyclic block-parallel quotient

**Agent46 companion result; zero additional original-problem count.**
The dependency is the general fixed-\(\theta\) three-term theorem in
[im-results/schedule-asymptotics-agent46.md](schedule-asymptotics-agent46.md), exact v3 Git blob
**4f8a70a96430c83cee6636e02d89baeaed141cc9**.
Its literal Section 8 received an independent same-identity analytical
support audit with no correction requested. The arguments below use only
its pointwise conclusions at fixed positive parameters; they never
differentiate its error term or substitute a parameter moving with \(n\).

## 1. The probability model and its schedule interpretation

A length profile \(\lambda=(m_j)_{j\ge1}\) is a finite sequence of
nonnegative integers with \(\sum_jjm_j=n\). Define

\[
 L(\lambda)=\operatorname{lcm}\{j:m_j>0\},\qquad
 w(\lambda)=\prod_j(m_j!)^{-j}.
\]

For each fixed \(\theta>0\), let

\[
 Z_n(\theta)=\sum_{\lambda\vdash n}w(\lambda)L(\lambda)^{-\theta},
 \qquad
 \mathbb P_{n,\theta}(\lambda)
   =\frac{w(\lambda)L(\lambda)^{-\theta}}{Z_n(\theta)}.
                                                               \tag{1}
\]

The source counting formulas give

\[
 Z_n(0)=\frac{|\mathsf{BP}_n^0|}{n!},\qquad
 Z_n(1)=\frac{|\mathsf{BP}_n^\star|}{n!}.
                                                               \tag{2}
\]

Indeed, a profile contributes \(n!w(\lambda)\) classes modulo trace equality,
and \(n!w(\lambda)/L(\lambda)\) classes modulo cyclic trace rotation.
Thus \(\mathbb P_{n,1}\) is exactly the profile law induced by a uniform
choice from \(\mathsf{BP}_n^\star\). See Perrot–Sené–Tapin,
[*Foundations of block-parallel automata networks*, §2 and Theorems 1–2 in
§3.3–§3.4](https://arxiv.org/html/2503.04591v2).

Here \(L\) is the **schedule period**: the number of simultaneous-update
substeps in one complete block-parallel step. It is also the cardinality of
the trace's orbit under circular rotation, because the update sets in a
trace are distinct. It is not a period of a state orbit of a particular
automata network. No local network functions enter this probability model.

Put, for \(n\ge2\),

\[
 k_n=\frac{\sqrt n}{\log n},\qquad
 Y_n=\log L,\qquad W_n=\frac{Y_n}{k_n},
 \qquad \gamma=\frac{\pi}{\sqrt3}.
\]

## 2. Moment asymptotics at fixed parameters

The dependency theorem states, for every fixed \(\theta>0\),

\[
 \log Z_n(\theta)
 =\gamma\sqrt n-\gamma k_n\log\log n+c_\theta k_n+o(k_n),
 \qquad c_\theta=c_1-\gamma\log\theta,
                                                               \tag{3}
\]

where

\[
 c_1=\gamma\left[\log(2A)-1-\eta'(2)/A\right]
     \approx-1.13450590054080438968,\qquad A=\pi^2/12.
\]

For a fixed \(t<\theta\), an exact change of the parameter gives

\[
 \mathbb E_{n,\theta}L^t
 =\frac{Z_n(\theta-t)}{Z_n(\theta)}.
\]

Subtracting (3) at these two fixed positive parameters proves

\[
 \boxed{\displaystyle
 \lim_{n\to\infty}\frac1{k_n}
       \log\mathbb E_{n,\theta}e^{tY_n}
 =\Lambda_\theta(t)
 :=\gamma\log\frac{\theta}{\theta-t},
 \qquad t<\theta.}                                    \tag{4}
\]

This includes all fixed negative moments and the positive fractional
moments below the boundary \(t=\theta\). Equivalently,
\(\mathbb E_{n,\theta}L^t
=\exp\{[\gamma\log(\theta/(\theta-t))+o(1)]k_n\}\).

At the boundary, the equality-quotient asymptotic from the dependency gives
\(\log Z_n(0)=\gamma\sqrt n+O(\log n)\). Consequently,

\[
 \log\mathbb E_{n,\theta}L^\theta
 =\gamma k_n\log\log n-c_\theta k_n+o(k_n).             \tag{5}
\]

Its logarithm divided by \(k_n\) diverges to \(+\infty\). The same is true
for every fixed \(t>\theta\), since \(L\ge1\).
Thus (4) has precisely the finite limiting domain \(t<\theta\).
No formula from (3) has been applied at the excluded parameter zero.

## 3. Concentration and the mean logarithmic period

Let \(m_\theta=\gamma/\theta=\Lambda_\theta'(0)\).
For any \(\varepsilon>0\), choose a sufficiently small fixed \(t>0\) in
(4). Chernoff's inequality gives

\[
 \limsup_n\frac1{k_n}
  \log\mathbb P_{n,\theta}(W_n\ge m_\theta+\varepsilon)
 \le-t(m_\theta+\varepsilon)+\Lambda_\theta(t)<0.
\]

Using a small fixed negative \(t\) similarly bounds the lower tail
\(W_n\le m_\theta-\varepsilon\), when that threshold is nonnegative;
a negative threshold has probability zero. It follows that

\[
 \boxed{\displaystyle
 W_n\longrightarrow\frac{\gamma}{\theta}
       \quad\text{in probability},\qquad
 L=\exp\!\left[\left(\frac{\gamma}{\theta}
                  +o_{\mathbb P}(1)\right)
                      \frac{\sqrt n}{\log n}\right].}  \tag{6}
\]

The mean logarithmic period has the same limit. Define the finite-\(n\)
convex function

\[
 \Lambda_{n,\theta}(t)
   =\frac1{k_n}\log\mathbb E_{n,\theta}e^{tY_n}.
\]

It is differentiable because the profile set is finite, and
\(\Lambda_{n,\theta}'(0)=\mathbb E_{n,\theta}Y_n/k_n\).
For each fixed \(0<h<\theta\), convexity gives

\[
 -\frac{\Lambda_{n,\theta}(-h)}h
 \le\frac{\mathbb E_{n,\theta}Y_n}{k_n}
 \le\frac{\Lambda_{n,\theta}(h)}h.
\]

First take \(n\to\infty\) using (4), then \(h\downarrow0\).
Both bounds tend to \(\gamma/\theta\), proving

\[
 \boxed{\displaystyle
 \mathbb E_{n,\theta}\log L
   =\left(\frac{\gamma}{\theta}+o(1)\right)
                           \frac{\sqrt n}{\log n}.}    \tag{7}
\]

This convexity argument differentiates only exact finite-\(n\) functions.
It does not differentiate the asymptotic expansion (3).
In fact, (6) and (7) imply \(W_n\to m_\theta\) in \(L^1\):
since \(W_n\ge0\),

\[
 \mathbb E|W_n-m_\theta|
 =\mathbb EW_n-m_\theta
      +2\mathbb E(m_\theta-W_n)_+\longrightarrow0,
\]

where the last expectation vanishes by boundedness and convergence in
probability.

## 4. A full large-deviation principle

**Theorem.** Under \(\mathbb P_{n,\theta}\), the variables \(W_n\) satisfy a
large-deviation principle on \(\mathbb R\), with speed \(k_n\) and good rate
function

\[
 \boxed{\displaystyle
 I_\theta(y)=
 \begin{cases}
 \theta y-\gamma-\gamma\log(\theta y/\gamma),&y>0,\\
 +\infty,&y\le0.
 \end{cases}}                                         \tag{8}
\]

That is, for every open set \(G\) and closed set \(F\),

\[
 \liminf_n k_n^{-1}\log\mathbb P_{n,\theta}(W_n\in G)
   \ge-\inf_{y\in G}I_\theta(y),
\]

\[
 \limsup_n k_n^{-1}\log\mathbb P_{n,\theta}(W_n\in F)
   \le-\inf_{y\in F}I_\theta(y).
                                                               \tag{9}
\]

The following proof uses elementary Chernoff bounds and a fixed exponential
tilt, rather than a general large-deviation theorem.

### Upper bound

The Legendre transform of (4) is (8):
for \(y>0\), the maximizer of \(ty-\Lambda_\theta(t)\) is
\(t=\theta-\gamma/y<\theta\).
For \(y=0\), letting \(t\to-\infty\) makes the transform infinite.
It is likewise infinite for \(y<0\), consistent with \(W_n\ge0\).

For any fixed \(t<\theta\) and interval
\(U_\delta(y)=(y-\delta,y+\delta)\), Chernoff's inequality gives

\[
 \limsup_n k_n^{-1}\log
       \mathbb P_{n,\theta}(W_n\in U_\delta(y))
 \le-ty+|t|\delta+\Lambda_\theta(t).                    \tag{10}
\]

These are local upper bounds with rate \(I_\theta\).
More explicitly, given \(M<I_\theta(y)\), choose a fixed \(t<\theta\) with
\(ty-\Lambda_\theta(t)>M\), then choose \(\delta>0\) so (10) is below
\(-M\). A finite subcover proves the upper bound on any compact set.
This argument also handles \(y=0\), by taking \(t\) sufficiently negative.

Exponential tightness upgrades the compact upper bound to all closed sets.
For a fixed \(0<t_0<\theta\),

\[
 \limsup_n k_n^{-1}\log
       \mathbb P_{n,\theta}(W_n\ge R)
 \le-t_0R+\Lambda_\theta(t_0)\longrightarrow-\infty
       \quad(R\to\infty).                              \tag{11}
\]

There is no negative tail. Combining (11) with the compact upper bound
on \(F\cap[0,R]\) establishes the second inequality in (9).

### Lower bound

Fix \(y>0\) in an open set \(G\), and set
\(\phi=\gamma/y>0\). Under the fixed tilted measure
\(\mathbb P_{n,\phi}\), concentration (6) puts \(W_n\) near \(y\).
For a sufficiently small fixed \(\varepsilon>0\), let
\(E_\varepsilon=\{|W_n-y|<\varepsilon\}\subseteq G\).
The exact likelihood ratio is

\[
 \frac{\mathbb P_{n,\theta}(\lambda)}
      {\mathbb P_{n,\phi}(\lambda)}
 =\frac{Z_n(\phi)}{Z_n(\theta)}
       \exp\{-(\theta-\phi)Y_n\}.
\]

Therefore

\[
 \mathbb P_{n,\theta}(E_\varepsilon)
 \ge\frac{Z_n(\phi)}{Z_n(\theta)}
   e^{-k_n[(\theta-\phi)y+|\theta-\phi|\varepsilon]}
   \mathbb P_{n,\phi}(E_\varepsilon).
                                                               \tag{12}
\]

The last probability tends to one. By (3),

\[
 \lim_n k_n^{-1}\log\frac{Z_n(\phi)}{Z_n(\theta)}
 =\gamma\log(\theta/\phi).
\]

Taking logarithms in (12), then letting \(\varepsilon\downarrow0\), gives

\[
 \liminf_n k_n^{-1}\log\mathbb P_{n,\theta}(W_n\in G)
 \ge\gamma\log(\theta/\phi)-(\theta-\phi)y
 =-I_\theta(y).
\]

Taking the supremum over \(y>0\) in \(G\) proves the lower bound.
If there is no such \(y\), the required lower bound is vacuous.
Every tilt used here is fixed independently of \(n\).

The function \(I_\theta\) is continuous on \((0,\infty)\), tends to infinity
at both endpoints, and has its unique zero at \(\gamma/\theta\).
Its level sets are therefore compact, proving that it is a good rate
function and completing the full LDP.

As concrete one-sided consequences, for \(y>\gamma/\theta\),

\[
 \log\mathbb P_{n,\theta}(W_n\ge y)
   =-[I_\theta(y)+o(1)]k_n,
\]

and the analogous formula for \(W_n\le y\) holds for
\(0<y<\gamma/\theta\). Continuity of the rate makes the open and closed
half-line bounds agree.

## 5. Uniform cyclic classes: typical period versus mean period

For the uniform measure on \(\mathsf{BP}_n^\star\), \(\theta=1\).
Equations (6) and (7) become

\[
 \log L=(\gamma+o_{\mathbb P}(1))k_n,\qquad
 \mathbb E\log L=(\gamma+o(1))k_n.
                                                               \tag{13}
\]

However, its first period moment is exactly

\[
 \boxed{\displaystyle
 \mathbb E_{n,1}L
 =\frac{Z_n(0)}{Z_n(1)}
 =\frac{|\mathsf{BP}_n^0|}{|\mathsf{BP}_n^\star|}.}      \tag{14}
\]

This is also the average rotation-orbit size when an orbit is chosen
uniformly. The logarithmic asymptotic is

\[
 \boxed{\displaystyle
 \log\mathbb E_{n,1}L
 =\gamma\frac{\sqrt n\log\log n}{\log n}
      -c_1\frac{\sqrt n}{\log n}
      +o\!\left(\frac{\sqrt n}{\log n}\right).}         \tag{15}
\]

Equation (15) is a logarithmic asymptotic, not a multiplicative equivalent
with a prefactor. Its leading scale is larger than the typical logarithmic
period in (13) by a factor of order \(\log\log n\).

The tail domination can be stated precisely. For any fixed \(R>\gamma\),
the event \(W_n>R\) has exponentially small probability on speed \(k_n\),
by (8)–(9), while

\[
 \frac{\mathbb E_{n,1}[L\,\mathbf 1_{\{W_n\le R\}}]}
      {\mathbb E_{n,1}L}
 \le\frac{e^{Rk_n}}{\mathbb E_{n,1}L}\longrightarrow0.
                                                               \tag{16}
\]

Thus periods outside every fixed multiple of the typical logarithmic scale
eventually supply essentially all of the mean period.
This is consistent with the boundary \(t=1\) being excluded from the finite
moment limit (4).

## 6. Scope

These results concern profile distributions and schedule periods under the
specified combinatorial measures. They make no claim about attractor periods,
mixing, or typical trajectories of a chosen network. The proof uses the
already established general-\(\theta\) asymptotic, the source counting
identities, and elementary probability arguments. No central limit theorem
or variance asymptotic is asserted.
