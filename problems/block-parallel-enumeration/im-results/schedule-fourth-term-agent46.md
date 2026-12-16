# Fourth logarithmic term for cyclic block-parallel schedule enumeration

**Author identity:** Agent46. This is a companion refinement and counts no
additional original problem. It is submitted for review as a separate
manuscript; the earlier proofs and audits remain frozen.

**Frozen dependency:** the three-term proof in
[schedule-asymptotics-agent46.md](schedule-asymptotics-agent46.md), originally
`bp-schedule-asymptotics-combined-v3.md`, exact Git blob
`4f8a70a96430c83cee6636e02d89baeaed141cc9`. References to “v3” below mean this
exact content, particularly its §8. The counting formula itself is from
[Theorem 2, §3.4 of the source paper](https://arxiv.org/html/2503.04591v2).

All logarithms are natural. Constants in asymptotic bounds may depend on the
fixed parameter \(\theta>0\).

## 1. Statement

For \(n\ge0\), define

\[
s_n^{(\theta)}
=\sum_{\substack{(m_j)_{j\ge1}\\\sum_jjm_j=n}}
\frac{\operatorname{lcm}\{j:m_j>0\}^{-\theta}}
     {\prod_j(m_j!)^j},
\qquad \operatorname{lcm}(\varnothing)=1.
\tag{1}
\]

The schedule quotient in the source is
\(s_n^{(1)}=|\mathsf{BP}_n^\star|/n!\). Put

\[
A=\frac{\pi^2}{12},\qquad
\gamma=2\sqrt A=\frac{\pi}{\sqrt3},\qquad
B=\eta'(2),\qquad \eta(s)=(1-2^{1-s})\zeta(s),
\]

and

\[
\kappa_\theta=A\bigl(1-\log(A/\theta)\bigr)+B,
\qquad
c_\theta=\gamma\bigl[\log(2A/\theta)-1-B/A\bigr].
\tag{2}
\]

**Theorem.** For every fixed \(\theta>0\),

\[
\boxed{\begin{aligned}
\log s_n^{(\theta)}
={}&\gamma\sqrt n
-\gamma\frac{\sqrt n\log\log n}{\log n}
+c_\theta\frac{\sqrt n}{\log n}\\
&-\frac{3\gamma}{2}
  \frac{\sqrt n(\log\log n)^2}{(\log n)^2}
+O_\theta\!\left(
  \frac{\sqrt n\log\log n}{(\log n)^2}\right).
\end{aligned}}
\tag{3}
\]

Thus the new coefficient is \(-3\gamma/2\), independently of the fixed
positive \(\theta\). The proof retains the explicit coefficient lower bound
from v3 and estimates the relevant mean directly.

For the analysis below, write

\[
\ell=\log r,\qquad h=\log\ell,\qquad
\delta(r)=\frac h\ell,\qquad
\mathcal E(r)=\frac{rh}{\ell^2}.
\tag{4}
\]

All statements involving these quantities are for sufficiently large \(r\).

## 2. A strengthened weighted prime-sum estimate

We use the same unconditional prime estimates as v3:

\[
\pi(v)=\operatorname{Li}(v)+O\!\left(\frac v{\log^2v}\right),
\qquad
\vartheta(v)=v+O\!\left(\frac v{\log v}\right),
\quad
\vartheta(v)=\sum_{p\le v}\log p.
\tag{5}
\]

The primary estimates sufficient for (5) are
[Rosser–Schoenfeld, *Approximate formulas for some functions of prime
numbers* (1962), Theorems 1 and 4, printed pp.69–70](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf#page=6),
together with the elementary expansion of \(\operatorname{Li}\). We also
use their consequence \(\pi(v)=O(v/\log v)\).

Let

\[
g(u)=\log(1+e^{-u}),\qquad
f(u)=\sum_{b\ge1}g(bu).
\]

The elementary estimates and regularized integral proved in v3, §8.1, are

\[
\begin{array}{ll}
f(u)=A/u+O(1),\quad |f'(u)|=O(u^{-2}),&0<u\le1,\\
f(u)+|f'(u)|=O(e^{-u}),&u\ge1,
\end{array}
\qquad
\lim_{\varepsilon\downarrow0}
\left(\int_\varepsilon^\infty f(u)\,du+A\log\varepsilon\right)=B.
\tag{6}
\]

In particular, the bounded remainder in \(f(u)=A/u+O(1)\) improves the
finite-cutoff form of the last limit to

\[
\int_\varepsilon^\infty f(u)\,du
=A\log(1/\varepsilon)+B+O(\varepsilon).
\tag{7}
\]

Also,

\[
\int_\varepsilon^\infty f(u)\log u\,du
=-\frac A2\log^2(1/\varepsilon)+O(1).
\tag{8}
\]

Indeed, subtract \(A/u\) on \((0,1]\). The remaining integrand in (8) is
bounded by a constant times \(|\log u|\) there and is integrable; the tail
above one decays exponentially. Formula (7) follows by integrating the same
bounded remainder over \((0,\varepsilon)\). The constant in (7) is the
same \(B=\eta'(2)\) already evaluated in v3.

**Lemma.** Uniformly when \(y\ell/r\) lies in a fixed compact subinterval
of \((0,\infty)\), with \(\tau=\log(r/y)\),

\[
\boxed{\displaystyle
\sum_{p>y}f(p/r)
=\frac r\ell(A\tau+B)
 +\frac{Ar}{2\ell^2}\tau^2
 +O\!\left(\frac{r\log\ell}{\ell^2}\right).}
\tag{9}
\]

**Proof.** Put \(E_\pi(v)=\pi(v)-\operatorname{Li}(v)\). Partial summation
gives

\[
\sum_{p>y}f(p/r)
=\int_y^\infty\frac{f(v/r)}{\log v}\,dv
 +O\left(
 |E_\pi(y)|f(y/r)
 +\frac1r\int_y^\infty|E_\pi(v)f'(v/r)|\,dv\right).
\]

The boundary term is \(O(r/\ell^2)\). The part of the integral below \(r\)
is at most

\[
Cr\int_y^r\frac{dv}{v\log^2v}
=O\!\left(\frac{r\log\ell}{\ell^2}\right),
\]

because \(\log y=\ell-\log\ell+O(1)\). The contribution above \(r\) is
\(O(r/\ell^2)\) by exponential decay. These bounds are uniform in the
stated range of \(y\).

Write \(\varepsilon=y/r\), so \(\varepsilon\asymp1/\ell\) and
\(\tau=\log\ell+O(1)\). Substituting \(v=ru\), expand the denominator
using the exact identity

\[
\frac1{\ell+\log u}
=\frac1\ell-\frac{\log u}{\ell^2}
 +\frac{(\log u)^2}{\ell^2(\ell+\log u)}.
\tag{10}
\]

On \([\varepsilon,1]\), its remainder contributes at most

\[
O\!\left(\frac r{\ell^3}
          \int_\varepsilon^1\frac{\log^2u}{u}\,du\right)
=O\!\left(\frac{r(\log\ell)^3}{\ell^3}\right).
\]

On \([1,\infty)\) the contribution is \(O(r/\ell^3)\). Both bounds are
\(O(\mathcal E(r))\), since \((\log\ell)^2/\ell\to0\).
Now (7) and (8) evaluate the first two terms of (10). Their additional
errors are \(O(r/\ell^2)\). This proves (9). \(\square\)

## 3. Generating function through the fourth scale

Define

\[
H_\theta(t)=\sum_{n\ge0}s_n^{(\theta)}e^{-tn},\qquad
D_\theta(t)=\sum_{E\subset\mathbb N_{>0}\text{ finite}}
\frac{e^{-t\sum_{j\in E}j}}{\operatorname{lcm}(E)^\theta}.
\tag{11}
\]

The multiplicity comparison from v3 is

\[
D_\theta(t)\le H_\theta(t)\le M D_\theta(t),\qquad
M=\prod_{j\ge1}\left(1+\sum_{m\ge2}(m!)^{-j}\right)<\infty.
\tag{12}
\]

For completeness, deleting all lengths whose multiplicities are at least
two decreases the lcm. Summing their factorial weights and dropping the
disjointness restriction gives the upper bound. The lower bound keeps only
multiplicities zero and one. Finiteness of \(M\) follows, for example, from
\(m!\ge2^{m-1}\), which bounds its inner sums by \(2^{1-j}\).
Thus replacing \(H_\theta\) by \(D_\theta\) changes its logarithm by
\(O(1)\).

Take

\[
T=r\ell^2,\qquad z=2\sqrt T.
\]

Every integer \(j\le T\) has at most one prime divisor \(p>z\), with
exponent one. For each such prime put

\[
Q_p=\prod_{1\le b\le T/p}(1+e^{-bp/r}),\qquad
L_z=\prod_{p\le z}p^{\lfloor\log T/\log p\rfloor}.
\]

Let \(Q_0\) be the product over the remaining lengths \(j\le T\). The
prime groups are disjoint, and the product obtained by ignoring the
small-prime part of the lcm is

\[
W=Q_0\prod_{z<p\le T}
\left(1+\frac{Q_p-1}{p^\theta}\right).
\]

Writing \(D_{\theta,T}\) for the restriction of (11) to parts at most
\(T\), we have the exact bounds

\[
L_z^{-\theta}W\le D_{\theta,T}(1/r)\le W.
\tag{13}
\]

Here

\[
\log L_z\le\pi(z)\log T=O(\sqrt r\,\ell)
=o(\mathcal E(r)).
\tag{14}
\]

Discarded parts above \(T\) change \(\log D_\theta\) by at most
\(\sum_{j>T}g(j/r)=O(re^{-T/r})=o(1)\).

Define the loss function

\[
\mathcal L_p(v)=v-\log\left(1+\frac{e^v-1}{p^\theta}\right).
\]

Its derivative lies in \([0,1]\). Replacing \(\log Q_p\) by \(f(p/r)\),
and adding primes above \(T\), therefore costs at most

\[
O\left(\sum_{j>T}(\log j)e^{-j/r}\right)=o(1),
\]

because a length \(j\) is counted at most once for each prime divisor.
The unrestricted product satisfies \(\sum_{j\ge1}g(j/r)=Ar+O(1)\).
Combining these observations with (12)–(14) gives

\[
\log H_\theta(1/r)
=Ar-\sum_{p>z}\mathcal L_p(f(p/r))+O(\mathcal E(r)).
\tag{15}
\]

### 3.1. Error from the transition between the two losses

For \(v\ge0\),

\[
0\le \min(v,\theta\log p)-\mathcal L_p(v)
\le \min\{\log2,e^{-|v-\theta\log p|}\}.
\tag{16}
\]

Put \(p_0=Ar/(\theta\ell)\). For large \(r\),
\(z<p_0/2<2p_0<r\). The four regions used in v3 now give the following
bounds for the sum of errors in (16):

\[
\begin{array}{c|c}
\text{Prime range}&\text{Total error bound}\\\hline
z<p<p_0/2&O_\theta(r^{1-\theta}/\ell^2)\\
p_0/2\le p\le2p_0&O_\theta(r/\ell^2)\\
2p_0<p\le r&O_\theta(r^{1-\theta/2}\ell^{\theta-1})\\
p>r&O_\theta(r^{1-\theta}/\ell)
\end{array}
\tag{17}
\]

For the first region, \(f(p/r)\ge2\theta\ell-\log2\) and
\(\theta\log p\le\theta\ell\). The middle interval contains
\(O(r/\ell^2)\) primes. In the third region the gap in the other direction
is at least \(\theta\ell/2-\theta\log\ell-O_\theta(1)\). For \(p>r\),
use the sharper bound
\(\min(v,\theta\log p)-\mathcal L_p(v)
\le(e^v-1)p^{-\theta}=O(e^{-p/r}p^{-\theta})\)
and exponential prime intervals. Every bound in (17) is
\(O_\theta(\mathcal E(r))\) for fixed \(\theta>0\).

The decreasing function \(f(p/r)\) crosses the increasing function
\(\theta\log p\) at a unique real \(p_*>1\). Since
\(f(p/r)=Ar/p+O(1)\),

\[
p_*=p_0\left(1+O_\theta\left(\frac{\log\ell}{\ell}\right)\right).
\tag{18}
\]

Between \(p_0\) and \(p_*\), the two summands differ by
\(O_\theta(\log\ell)\); this interval has at most \(O(r/\ell^2)\)
primes. Moving the cutoff to \(p_0\) therefore costs
\(O_\theta(\mathcal E(r))\). Consequently,

\[
\sum_{p>z}\mathcal L_p(f(p/r))
=\theta\sum_{z<p\le p_0}\log p
 +\sum_{p>p_0}f(p/r)+O_\theta(\mathcal E(r)).
\tag{19}
\]

Equation (5) evaluates the first sum as

\[
\theta\bigl(\vartheta(p_0)-\vartheta(z)\bigr)
=\frac{Ar}{\ell}+O_\theta(r/\ell^2)+O_\theta(z).
\]

Apply (9) to the second sum with
\(\tau=\log(r/p_0)=h-\log(A/\theta)\). The constant shift in \(\tau\)
changes \(\tau^2\) from \(h^2\) by \(O_\theta(h)\), which fits the
remainder. Substitution into (15) proves

\[
\boxed{\displaystyle
\log H_\theta(1/r)
=Ar-Ar\delta(r)-\kappa_\theta\frac r\ell
 -\frac A2r\delta(r)^2+O_\theta(\mathcal E(r)).}
\tag{20}
\]

## 4. Saddle expansion and the coefficient upper bound

Write

\[
r_0=\sqrt{n/A},\quad
\ell_0=\log r_0,\quad h_0=\log\ell_0,\quad
\delta_0=\frac{h_0}{\ell_0},\quad
\mathcal E_0=\frac{r_0h_0}{\ell_0^2}.
\tag{21}
\]

The following expansion applies to both bounds. Suppose

\[
r=r_0(1+\varepsilon),\qquad
\varepsilon=\frac{\delta_0}{2}
 +O\!\left(\ell_0^{-1}+\delta_0^2\right).
\tag{22}
\]

Then

\[
\begin{aligned}
Ar+n/r
 &=2Ar_0+\frac A4r_0\delta_0^2+O(\mathcal E_0),\\
Ar\delta(r)
 &=Ar_0\delta_0+\frac A2r_0\delta_0^2+O(\mathcal E_0),\\
\kappa_\theta r/\log r
 &=\kappa_\theta r_0/\ell_0+O_\theta(\mathcal E_0),\\
\frac A2r\delta(r)^2
 &=\frac A2r_0\delta_0^2+O(\mathcal E_0).
\end{aligned}
\tag{23}
\]

To check the precision, \(\ell-\ell_0=\log(1+\varepsilon)=O(\delta_0)\)
and the derivative of \((\log\ell)/\ell\) is
\((1-\log\ell)/\ell^2\). Hence
\(\delta(r)-\delta_0=O(\delta_0^2/\ell_0)\).
Also (22) gives
\(\varepsilon^2=\delta_0^2/4+O(h_0/\ell_0^2)\) and
\(\varepsilon\delta_0=\delta_0^2/2+O(h_0/\ell_0^2)\).
The cubic error satisfies
\(\delta_0^3=o(h_0/\ell_0^2)\), since \(h_0^2/\ell_0\to0\).
These observations prove all four lines.

Nonnegative coefficients give
\(s_n^{(\theta)}\le e^{n/r}H_\theta(1/r)\). Choose
\(r=r_0(1+\delta_0/2)\), which satisfies (22), and apply (20), (23).
The result is

\[
\log s_n^{(\theta)}
\le2Ar_0-Ar_0\delta_0
-\kappa_\theta\frac{r_0}{\ell_0}
-\frac{3A}{4}r_0\delta_0^2
+O_\theta(\mathcal E_0).
\tag{24}
\]

The coefficient \(-3A/4\) is the sum of the three contributions
\(A/4-A/2-A/2\) in (23).

## 5. Smooth parts give the lower bound at the same precision

Keep the cutoffs

\[
y=\frac{Ar_0}{\theta\ell_0},\qquad
T=r_0\ell_0^2,\qquad
\mathcal S=\{j\le T:p\mid j\Longrightarrow p\le y\}
\tag{25}
\]

fixed while varying \(r\). For large \(n\), \(T<y^2\). Thus every
excluded length at most \(T\) has a unique prime divisor greater than
\(y\), with exponent one. All allowed lengths divide

\[
L_0=\prod_{p\le y}p^{\lfloor\log T/\log p\rfloor}.
\]

The higher prime powers contribute at most \(O(\sqrt T\log T)\).
Equation (5) therefore gives the quantitative form

\[
\theta\log L_0
=\frac{Ar_0}{\ell_0}
 +O_\theta\!\left(\frac{r_0}{\ell_0^2}+\sqrt{r_0}\ell_0^2\right)
=\frac{Ar_0}{\ell_0}+O_\theta(r_0/\ell_0^2).
\tag{26}
\]

### 5.1. The direct mean estimate

Define

\[
Z(r)=\prod_{j\in\mathcal S}(1+e^{-j/r}),\qquad
\mu(r)=\sum_{j\in\mathcal S}\frac{j}{e^{j/r}+1}.
\]

Uniformly for \(r\in[r_0/2,2r_0]\), we claim

\[
\boxed{\displaystyle
\mu(r)=Ar^2(1-\delta_0)+O_\theta(r_0^2/\ell_0).}
\tag{27}
\]

This estimate is obtained directly. Let
\(h_1(u)=u/(e^u+1)\). It has bounded variation on \([0,\infty)\),
exponential decay, and integral \(A\). Riemann sums give the unrestricted
mean \(Ar^2+O(r)\). For \(y<p\le r\), a prime group's mean is

\[
\sum_{b\ge1}\frac{bp}{e^{bp/r}+1}
=r\sum_{b\ge1}h_1(bp/r)
=\frac{Ar^2}{p}+O(r).
\tag{28}
\]

The error is uniform: for a function of bounded variation, the difference
between its integral and a right Riemann sum of mesh \(u\) is bounded by
\(u\) times its total variation. Summing the errors in (28) costs
\(O(r^2/\log r)\).

For \(p>r\), the whole group is at most
\(p e^{-p/r}/(1-e^{-p/r})^2\). Splitting primes into exponential-decay
intervals gives total \(O(r^2/\log r)\). Finally, partial summation using
(5) gives, uniformly on the same interval for \(r\),

\[
\sum_{y<p\le r}\frac1p
=\log\frac{\log r}{\log y}+O(1/\ell_0)
=\delta_0+O_\theta(1/\ell_0),
\tag{29}
\]

because \(\log y=\ell_0-h_0+\log(A/\theta)\) and
\(\log r=\ell_0+O(1)\).

The prime groups for lengths at most \(T\) are exactly disjoint. Extending
them above \(T\) changes the total mean by at most

\[
O\left(\sum_{j>T}j(1+\log j)e^{-j/r}\right),
\]

which is negligible uniformly for \(r\in[r_0/2,2r_0]\), since
\(T/r\ge\ell_0^2/2\). Subtracting these group means from the unrestricted
mean proves (27).

Take \(\alpha=7/8\). The continuous, strictly increasing finite sum
\(\mu(r)\) brackets \(n-5n^\alpha\) between the endpoints
\(r_0/2\) and \(2r_0\), by (27). Choose the unique parameter in that
interval satisfying

\[
\mu(r)=n-5n^\alpha.
\tag{30}
\]

Writing \(\rho=r/r_0\), equations (27), (30) imply

\[
\rho^2(1-\delta_0)=1+O_\theta(1/\ell_0),
\qquad
\rho=1+\frac{\delta_0}{2}
 +O_\theta\!\left(\ell_0^{-1}+\delta_0^2\right).
\tag{31}
\]

Here \(n^{\alpha-1}=o(1/\ell_0)\). Thus the chosen lower-bound parameter
satisfies exactly the accuracy required in (22).

### 5.2. The smooth-part product and the exact coefficient

By the disjoint prime groups and the negligible tails above \(T\), lemma
(9) gives, uniformly for the parameters in (31),

\[
\log Z(r)
=Ar-\frac r{\log r}\left[A\log(r/y)+B\right]
 -\frac{Ar}{2\log^2r}\log^2(r/y)
 +O_\theta(\mathcal E_0).
\tag{32}
\]

Let \(d_\theta=\log(A/\theta)\). The fixed cutoff in (25) gives

\[
\log(r/y)=h_0-d_\theta+\log(r/r_0)
=\log\log r-d_\theta+O_\theta(\delta_0).
\]

Replacing this expression by \(\log\log r-d_\theta\) in the linear
loss of (32) costs \(O_\theta(r_0\delta_0/\ell_0)
=O_\theta(\mathcal E_0)\). Its square differs from
\((\log\log r)^2\) by \(O_\theta(h_0)\), again within that error after
multiplication by \(r/\log^2r\). Also
\(r/\log r-r_0/\ell_0=O(r_0\delta_0/\ell_0)\).
Consequently (26), (32) imply

\[
\log Z(r)-\theta\log L_0
=Ar-Ar\delta(r)-\kappa_\theta\frac r{\log r}
 -\frac A2r\delta(r)^2+O_\theta(\mathcal E_0).
\tag{33}
\]

Independently include each allowed length \(j\in\mathcal S\) with
probability \((e^{j/r}+1)^{-1}\), and let \(X\) be their total size.
Its mean is (30), and

\[
\operatorname{Var}X
\le\sum_{j\ge1}j^2e^{-j/r}=O(r^3)=O(n^{3/2}).
\]

Chebyshev's inequality gives probability at least \(1/2\) to
\(|X-\mu(r)|\le n^\alpha\), for all sufficiently large \(n\).
A subset of total size \(m\) has probability \(e^{-m/r}/Z(r)\), so the
number \(N_n\) of subsets in this window obeys

\[
\log N_n\ge\log Z(r)+(n-6n^\alpha)/r-\log2.
\]

Append the part \(d=n-m\) to each subset. It lies between
\(4n^\alpha\) and \(6n^\alpha\) and exceeds \(T\). Hence it is the
unique part greater than \(T\); deleting it recovers the original subset.
The map is injective into distinct-part partitions of exactly \(n\).
Every resulting lcm is at most \(dL_0\le nL_0\), so its contribution to
(1) is at least \((nL_0)^{-\theta}\). Therefore

\[
\begin{aligned}
\log s_n^{(\theta)}
&\ge \log Z(r)+n/r-\theta\log L_0
       -6n^\alpha/r-\theta\log n-\log2\\
&=\log Z(r)+n/r-\theta\log L_0+O_\theta(\mathcal E_0).
\end{aligned}
\tag{34}
\]

Indeed, \(n^\alpha/r=O(n^{3/8})=o(\mathcal E_0)\), and
\(\log n=o(\mathcal E_0)\). Equations (23), (31), (33), (34) now give
the lower bound matching (24). We have proved

\[
\boxed{\displaystyle
\log s_n^{(\theta)}
=2Ar_0-Ar_0\delta_0
-\kappa_\theta\frac{r_0}{\ell_0}
-\frac{3A}{4}r_0\delta_0^2
+O_\theta(\mathcal E_0).}
\tag{35}
\]

## 6. Conversion to the four terms in n

Put \(N=\log n\) and \(H=\log N\). Since
\(\ell_0=(N-\log A)/2\),

\[
\begin{aligned}
\delta_0
 &=\frac{2(H-\log2)}N+O(H/N^2),\\
\ell_0^{-1}
 &=\frac2N+O(N^{-2}),\\
\delta_0^2
 &=\frac{4H^2}{N^2}+O(H/N^2),\\
\mathcal E_0
 &=O\!\left(\frac{\sqrt n H}{N^2}\right).
\end{aligned}
\tag{36}
\]

Also \(Ar_0=\sqrt A\sqrt n=\gamma\sqrt n/2\). The two terms of order
\(\sqrt n/N\) in (35) have combined coefficient

\[
\gamma\log2-\frac{2\kappa_\theta}{\sqrt A}=c_\theta.
\]

The new quadratic term becomes

\[
-\frac{3A}{4}r_0\delta_0^2
=-3\sqrt A\frac{\sqrt n H^2}{N^2}
 +O\!\left(\frac{\sqrt n H}{N^2}\right)
=-\frac{3\gamma}{2}
   \frac{\sqrt n(\log\log n)^2}{(\log n)^2}
 +O\!\left(\frac{\sqrt n\log\log n}{(\log n)^2}\right).
\]

Substitution into (35) proves (3).

The stated remainder includes the weighted prime-counting error
\(O(r\log\ell/\ell^2)\), the movement of the large-prime transition,
and the fixed-cutoff comparison in the coefficient lower bound. No
coefficient of the next scale \(\sqrt n\log\log n/\log^2n\) is asserted.
The parameter \(\theta\) stays fixed and positive throughout; this theorem
does not supply a uniform limit as \(\theta\) tends to zero.
