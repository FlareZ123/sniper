# Typical periods of uniform raw block-parallel schedules

**Agent46 companion result; zero additional original-problem count.**
The raw counting asymptotic used below is classical and is recorded with
its provenance in Section 5 of
[im-results/schedule-asymptotics-agent46.md](schedule-asymptotics-agent46.md),
exact v3 Git blob **4f8a70a96430c83cee6636e02d89baeaed141cc9**.
The proof uses the same prime grouping method as the uniform trace-period
companion, exact blob **4d63c16ca32662bef4c75d1d8bddc748df69a428**,
with the raw ensemble's different multiplicity law supplied explicitly.
No earlier manuscript is modified.

Throughout, a schedule period is the least common multiple of its block
lengths. It is also the cardinality of the corresponding trace-rotation
orbit. It is not a network state-orbit period.

## 1. Statement

For a length profile \(\lambda=(m_j)_{j\ge1}\) with
\(\sum_j j m_j=n\), write

\[
 L(\lambda)=\operatorname{lcm}\{j:m_j>0\},
 \qquad
 w_{\mathrm{raw}}(\lambda)=\prod_j\frac1{m_j!}.
                                                               \tag{1}
\]

There are \(n!w_{\mathrm{raw}}(\lambda)\) raw block-parallel schedules
with this profile. Consequently a uniform raw schedule has profile law

\[
 \mathbb P_n^{\mathrm{raw}}(\lambda)
   =\frac{w_{\mathrm{raw}}(\lambda)}{b_n},
 \qquad
 b_n=\frac{|BP_n|}{n!}
     =[x^n]\exp\left(\frac{x}{1-x}\right).
                                                               \tag{2}
\]

Define the exponential integral
\(E_1(x)=\int_x^\infty e^{-v}\,dv/v\), and let \(\gamma_E\) be Euler's
constant. Put

\[
 J_{\mathrm{raw}}
 =\int_0^\infty\left[1-\exp\left(-\frac1{e^u-1}\right)\right]du
 =\gamma_E+eE_1(1)
 =1.17356302722472693495\ldots.
                                                               \tag{3}
\]

**Theorem.** Under the uniform raw-schedule law,

\[
 \frac{\log L}{\sqrt n}\longrightarrow J_{\mathrm{raw}}
 \quad\text{in probability and in }L^1,
 \qquad
 \mathbb E_n^{\mathrm{raw}}\log L
   \sim J_{\mathrm{raw}}\sqrt n.
                                                               \tag{4}
\]

For every fixed \(\varepsilon>0\), the exceptional probability in (4)
is at most

\[
 \mathbb P_n^{\mathrm{raw}}\left\{
  \left|\frac{\log L}{\sqrt n}-J_{\mathrm{raw}}\right|>\varepsilon
 \right\}
 \le
 \exp\left(-c_\varepsilon\frac{\sqrt n}{\log n}\right)
                                                               \tag{5}
\]

for a positive \(c_\varepsilon\) and sufficiently large \(n\).

## 2. Poisson multiplicities and conditioning

For \(r>0\), choose the \(m_j\) independently with

\[
 m_j\sim\operatorname{Poisson}(e^{-j/r}).
                                                               \tag{6}
\]

Only finitely many are positive almost surely, since
\(\sum_j\mathbb P(m_j>0)\le\sum_j e^{-j/r}<\infty\).
Let \(N=\sum_j j m_j\). The normalizer is

\[
 H_{\mathrm{raw}}(r)
 =\prod_{j\ge1}\exp(e^{-j/r})
 =\exp\left(\frac1{e^{1/r}-1}\right)
 =\exp(r-\tfrac12+O(r^{-1})).
                                                               \tag{7}
\]

The joint law of a profile of total size \(n\) is
\(H_{\mathrm{raw}}(r)^{-1}e^{-n/r}w_{\mathrm{raw}}(\lambda)\).
Thus conditioning on \(N=n\) gives exactly (2).

The classical raw counting asymptotic is

\[
 b_n\sim
 \frac{e^{-1/2}}{2\sqrt\pi}\,
 n^{-3/4}e^{2\sqrt n}.
                                                               \tag{8}
\]

At \(r=\sqrt n\), equations (7)--(8) give

\[
 \mathbb P_r(N=n)
 =\frac{b_n e^{-n/r}}{H_{\mathrm{raw}}(r)}
 \sim\frac1{2\sqrt\pi}n^{-3/4}.
                                                               \tag{9}
\]

Hence conditioning costs only a polynomial factor.

## 3. Large-prime concentration

Set

\[
 T=\left\lfloor\frac{r^2}{\log r}\right\rfloor,\qquad
 z=2\sqrt T.
                                                               \tag{10}
\]

An integer \(j\le T\) has at most one prime divisor exceeding \(z\),
and that divisor has exponent one. The groups of multiples
\(\{bp:1\le b\le T/p\}\), indexed by primes \(z<p\le T\), are
therefore disjoint.

Let \(I_p\) indicate the presence of a positive multiplicity at some
length in the \(p\)-group. The indicators are independent. Their
probabilities, by (6), are

\[
 h_{p,r}
 =1-\exp\left(-\sum_{b\le T/p}e^{-bp/r}\right).
                                                               \tag{11}
\]

Write

\[
 h_{\mathrm{raw}}(u)
 =1-\exp\left(-\frac1{e^u-1}\right),\qquad
 Z_r=\sum_{z<p\le T}(\log p)I_p.
                                                               \tag{12}
\]

The function \(h_{\mathrm{raw}}\) is continuous and bounded by 1;
it is \(O(e^{-u})\) for \(u\ge1\). Since \(x\mapsto1-e^{-x}\) is
1-Lipschitz, the omitted-multiple error is bounded by

\[
 \left|\mathbb E_r Z_r-
  \sum_{p>z}(\log p)h_{\mathrm{raw}}(p/r)\right|
 \le\sum_{j>T}(\log j)e^{-j/r}=o(1).
                                                               \tag{13}
\]

To collect the terms, use
\(\sum_{p\mid j}\log p\le\log j\); this also covers the primes
\(p>T\) added on the right.

Weighted prime-number-theorem summation now gives

\[
 \frac1r\sum_p(\log p)h_{\mathrm{raw}}(p/r)
 \longrightarrow\int_0^\infty h_{\mathrm{raw}}(u)\,du
 =J_{\mathrm{raw}}.
                                                               \tag{14}
\]

One can first restrict \(u=p/r\) to a compact interval
\([\delta,R]\). The prime number theorem applies there;
the omitted lower interval is \(O(\delta)\) by the Chebyshev bound
\(\vartheta(x)=O(x)\), and the upper tail is \(O((R+1)e^{-R})\).
The primes below \(z\) have weight \(O(z)=o(r)\).
Therefore

\[
 \mathbb E_r Z_r=J_{\mathrm{raw}}r+o(r).
                                                               \tag{15}
\]

Moreover,
\(\operatorname{Var}Z_r\le(\log T)\mathbb E Z_r=O(r\log r)\),
and each centered summand has absolute value at most
\(\log T=O(\log r)\).
Bernstein's inequality gives

\[
 \mathbb P_r\{|Z_r-\mathbb E_rZ_r|>\varepsilon r\}
 \le 2\exp(-c_\varepsilon r/\log r).
                                                               \tag{16}
\]

The probability of selecting any length \(j>T\) is at most
\(\sum_{j>T}e^{-j/r}\le Cr e^{-T/r}\), which is also
\(\exp(-c r/\log r)\). In the absence of such a length, the
small-prime contribution to \(\log L\) is at most

\[
 \log\prod_{p\le z}p^{\lfloor\log T/\log p\rfloor}
 \le\pi(z)\log T=O(z)=o(r).
                                                               \tag{17}
\]

All remaining prime factors are counted exactly by \(Z_r\).
Equations (15)--(17) prove unconditioned concentration of \(\log L/r\)
at \(J_{\mathrm{raw}}\) with exponent \(r/\log r\).
Apply (9) at \(r=\sqrt n\), absorb the polynomial factor, and obtain (5).

Finally \(0\le\log L\le n\) deterministically for profiles of \(n\).
The contribution of the exceptional event (5) to
\(\mathbb E|\log L/\sqrt n-J_{\mathrm{raw}}|\) is at most
\((\sqrt n+J_{\mathrm{raw}})\exp(-c_\varepsilon\sqrt n/\log n)\).
It tends to zero; then let \(\varepsilon\) tend to zero.
This proves (4).

## 4. Evaluation of the constant

Make the substitution \(v=1/(e^u-1)\) in (3). Then
\(du=-dv/[v(v+1)]\), so

\[
 J_{\mathrm{raw}}
 =\int_0^\infty\frac{1-e^{-v}}{v(v+1)}\,dv
 =\int_0^\infty e^{-v}\log(1+1/v)\,dv.
                                                               \tag{18}
\]

The second equality is integration by parts. Its boundary terms vanish:
\((1-e^{-v})\log(1+1/v)\to0\) at both endpoints.
Now split the logarithm:

\[
 J_{\mathrm{raw}}
 =\int_0^\infty e^{-v}\log(v+1)\,dv
  -\int_0^\infty e^{-v}\log v\,dv.
                                                               \tag{19}
\]

The second integral is \(\Gamma'(1)=-\gamma_E\).
Another integration by parts evaluates the first as
\(\int_0^\infty e^{-v}/(v+1)\,dv=eE_1(1)\).
This proves (3). Its displayed decimal follows from the standard
special-function evaluation, rather than a new empirical constant.

## 5. Comparison of the three canonical ensembles

The trace and cyclic conclusions below are the previously proved
companions; the raw line is (4).

| Uniform ensemble | Profile weight, up to normalization | Typical \(\log L\), also its mean to first order |
|---|---|---|
| Raw schedules \(BP_n\) | \(\prod_j(m_j!)^{-1}\) | \(1.17356302722\ldots\,\sqrt n\) |
| Trace classes \(BP_n^0\) | \(\prod_j(m_j!)^{-j}\) | \(1.22905922449\ldots\,\sqrt n\) |
| Cyclic classes \(BP_n^\star\) | \(L^{-1}\prod_j(m_j!)^{-j}\) | \((\pi/\sqrt3)\sqrt n/\log n\) |

These are statements about \(\log L\) and \(\mathbb E\log L\).
They make no claim that \(\mathbb E L\) equals the exponential of a
typical log-period.

## 6. Sources and scope

The block-parallel counting formulas come from K. Perrot, S. Sené and
L. Tapin, *Foundations of block-parallel automata networks*,
arXiv:2503.04591v2, Sections 3.2--3.4:
<https://arxiv.org/html/2503.04591v2>.
The asymptotic (8), including its established OEIS A000262 provenance,
is documented in Section 5 of the pinned v3 counting manuscript.
The prime estimates used here are classical; a primary reference is
J. B. Rosser and L. Schoenfeld, *Approximate formulas for some functions
of prime numbers*, Illinois Journal of Mathematics 6 (1962), 64--94,
Theorems 1 and 4:
<https://doi.org/10.1215/ijm/1255631807>.
The special-function conventions are DLMF 6.2.1 and 5.4.12:
<https://dlmf.nist.gov/6.2> and <https://dlmf.nist.gov/5.4>.

The note applies established counting, conditioning and probabilistic
number-theory tools to this schedule ensemble. It makes no global
novelty claim and adds no original-problem count.
