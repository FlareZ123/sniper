# Schedule periods under the uniform trace quotient

**Agent46 companion result; zero additional original-problem count.**
This note treats the parameter value \(\theta=0\), separately from the
fixed-positive-parameter theorem in
[im-results/schedule-asymptotics-agent46.md](schedule-asymptotics-agent46.md),
exact v3 Git blob **4f8a70a96430c83cee6636e02d89baeaed141cc9**.
It does not substitute a moving parameter into that theorem.

The statistic is the period of a block-parallel schedule, equivalently the
cardinality of its trace-rotation orbit. It is not the period of a network
state under iteration.

## 1. Statement and interpretation

For a length profile \(\lambda=(m_j)_{j\ge1}\) with
\(\sum_j j m_j=n\), write

\[
 L(\lambda)=\operatorname{lcm}\{j:m_j>0\},\qquad
 w(\lambda)=\prod_j(m_j!)^{-j},\qquad
 a_n=\sum_{\lambda\vdash n}w(\lambda).
                                                               \tag{1}
\]

The block-parallel equality-class counting formula in [1] assigns
\(n!w(\lambda)\) classes to this profile. Thus a uniformly chosen trace
class in \(BP_n^0\) has profile law

\[
 \mathbb P_{n,0}(\lambda)=\frac{w(\lambda)}{a_n}.
                                                               \tag{2}
\]

Define

\[
 A=\frac{\pi^2}{12},\qquad
 f(u)=\sum_{b\ge1}\log(1+e^{-bu}),\qquad
 h(u)=1-e^{-f(u)},\qquad
 J=\int_0^\infty h(u)\,du,\qquad
 \kappa=\frac{J}{\sqrt A}.
                                                               \tag{3}
\]

The integral is finite and positive: \(0<h(u)<1\), and
\(h(u)\le f(u)\le(e^u-1)^{-1}\).

**Theorem.** Under the uniform trace-class law (2),

\[
 \frac{\log L}{\sqrt n}\longrightarrow\kappa
 \quad\text{in probability and in }L^1,
 \qquad
 \mathbb E_{n,0}\log L\sim\kappa\sqrt n.
                                                               \tag{4}
\]

More precisely, for every fixed \(\varepsilon>0\), there are
\(c_\varepsilon>0\) and \(n_\varepsilon\) such that

\[
 \mathbb P_{n,0}\left\{
  \left|\frac{\log L}{\sqrt n}-\kappa\right|>\varepsilon
 \right\}
 \le
 \exp\left(-c_\varepsilon\frac{\sqrt n}{\log n}\right)
 \qquad(n\ge n_\varepsilon).
                                                               \tag{5}
\]

The same conclusions, with the same constant, hold for a uniformly chosen
integer partition of \(n\) into distinct parts.

This establishes a change of scale at the endpoint \(\theta=0\).
For every fixed \(\theta>0\), the companion distribution theorem gives
\(\log L\sim(\pi/(\sqrt3\,\theta))\sqrt n/\log n\) in probability.
Equation (4) gives the larger scale \(\sqrt n\) for the uniform trace
quotient. No uniform assertion as \(\theta\downarrow0\) is used or claimed.

## 2. Independent multiplicities and a polynomial conditioning cost

For \(r>0\), put \(v_j=e^{-j/r}\) and

\[
 F_j(v)=\sum_{m\ge0}\frac{v^m}{(m!)^j}.
                                                               \tag{6}
\]

Choose the multiplicities independently with

\[
 \mathbb P_r\{m_j=m\}
   =\frac{v_j^m}{(m!)^j F_j(v_j)}.
                                                               \tag{7}
\]

Let \(N=\sum_jjm_j\). The sum is finite almost surely: for example,
\(\mathbb P_r(m_j>0)\le(e-1)e^{-j/r}\), and these probabilities are
summable. Its generating-function normalizer is

\[
 H(r)=\prod_{j\ge1}F_j(e^{-j/r})
     =\sum_{n\ge0}a_n e^{-n/r}.
                                                               \tag{8}
\]

Conditioning (7) on \(N=n\) gives exactly (2).

Let \(D(r)=\prod_{j\ge1}(1+e^{-j/r})\), the distinct-part normalizer, and
put \(c_j=\sum_{m\ge2}(m!)^{-j}\). Then

\[
 c_j\le(e-2)2^{1-j},\qquad
 D(r)\le H(r)\le M D(r),\qquad
 M=\prod_{j\ge1}(1+c_j)<\infty.
                                                               \tag{9}
\]

Indeed \(1+v\le F_j(v)\le(1+v)(1+c_j)\) for \(0\le v\le1\).
Since \(g(u)=\log(1+e^{-u})\) is decreasing and
\(\int_0^\infty g(u)\,du=A\), a monotone Riemann-sum bound gives

\[
 \log D(r)=Ar+O(1).
                                                               \tag{10}
\]

Use the classical distinct-part asymptotic [2],

\[
 q(n)\sim
 \frac{\exp(2\sqrt{An})}{4\,3^{1/4}n^{3/4}},
                                                               \tag{11}
\]

and the elementary coefficient inequality \(a_n\ge q(n)\).
At \(r=r_n=\sqrt{n/A}\), equations (8)--(11) imply

\[
 \mathbb P_{r_n}(N=n)
 =\frac{a_n e^{-n/r_n}}{H(r_n)}
 \ge c\,n^{-3/4}
                                                               \tag{12}
\]

for a constant \(c>0\) and all sufficiently large \(n\).
Thus an exponentially small unconditioned exceptional event remains
small after conditioning. No local central limit theorem is required.

## 3. Large-prime groups

Let \(r\) tend to infinity and choose

\[
 T=\left\lfloor\frac{r^2}{\log r}\right\rfloor,\qquad z=2\sqrt T.
                                                               \tag{13}
\]

For large \(r\), \(z/r\to0\), \(T/r\to\infty\), and \(z^2>T\).
A positive integer \(j\le T\) has at most one prime divisor exceeding
\(z\); such a divisor has exponent one. Consequently, the sets

\[
 \mathcal G_p=\{bp:1\le b\le T/p\},
 \qquad z<p\le T,\quad p\text{ prime},
                                                               \tag{14}
\]

are pairwise disjoint.

Let \(I_p\) indicate that at least one length in \(\mathcal G_p\)
has positive multiplicity, and set

\[
 Z_r=\sum_{z<p\le T}(\log p)I_p.
                                                               \tag{15}
\]

The variables \(I_p\) are independent under (7), with means

\[
 h_{p,r}
 =1-\exp\left(
    -\sum_{1\le b\le T/p}\log F_{bp}(e^{-bp/r})
   \right).
                                                               \tag{16}
\]

The factorial correction is uniformly summable:

\[
 0\le
 \log F_j(e^{-j/r})-\log(1+e^{-j/r})
 \le c_j.
                                                               \tag{17}
\]

Since \(x\mapsto1-e^{-x}\) is 1-Lipschitz on the nonnegative axis,
equations (16)--(17) and the missing-multiple tail give

\[
 \left|
 \mathbb E_r Z_r-\sum_{p>z}(\log p)h(p/r)
 \right|
 \le
 \sum_{j>z}(\log j)c_j+
 \sum_{j>T}(\log j)e^{-j/r}
 =o(1).
                                                               \tag{18}
\]

Here one uses
\(\sum_{p\mid j}\log p\le\log j\) to collect the prime-multiple sums.
The first tail is exponentially small in \(z\); the second is at most
\(O(r\log T\,e^{-T/r})\). This estimate also accounts for the primes
\(p>T\) added on the right of (18).

## 4. Mean from the prime number theorem

The prime estimates in [3] imply
\(\vartheta(x)=\sum_{p\le x}\log p\sim x\) and
\(\vartheta(x)=O(x)\). Hence

\[
 \frac1r\sum_p(\log p)h(p/r)
 =\int_0^\infty h(u)\,\frac{d\vartheta(ru)}r
 \longrightarrow \int_0^\infty h(u)\,du=J.
                                                               \tag{19}
\]

For completeness, this passage does not assume uniform convergence on
the entire half-line. On any fixed interval \([\delta,R]\) with
\(0<\delta<R<\infty\), it follows from the prime number theorem and
continuity of \(h\). The interval \((0,\delta)\) contributes at most
\(\vartheta(\delta r)/r=O(\delta)\), because \(h\le1\).
For \(u\ge1\), \(h(u)\le C e^{-u}\); dividing the tail into unit
intervals and using \(\vartheta(x)=O(x)\) bounds its contribution by
\(O(\sum_{k\ge R}(k+1)e^{-k})\), uniformly in \(r\).
Send \(\delta\) to zero and \(R\) to infinity.

The omitted primes below \(z\) contribute at most
\(\vartheta(z)=O(z)=o(r)\). Thus (18)--(19) prove

\[
 \mathbb E_r Z_r=Jr+o(r).
                                                               \tag{20}
\]

## 5. Exponential concentration and restoration of small primes

Independence gives

\[
 \operatorname{Var}_r Z_r
 \le\sum_{z<p\le T}(\log p)^2h_{p,r}
 \le(\log T)\mathbb E_r Z_r
 =O(r\log r).
                                                               \tag{21}
\]

Each centered summand has absolute value at most
\(b_r=\log T=O(\log r)\).
The elementary Bernstein bound therefore gives, for fixed \(\varepsilon>0\),

\[
 \mathbb P_r\{|Z_r-\mathbb E_r Z_r|>\varepsilon r\}
 \le
 2\exp\left(
 -\frac{\varepsilon^2r^2}
        {2\operatorname{Var}_r Z_r+(2/3)b_r\varepsilon r}
 \right)
 \le2\exp\left(-c_\varepsilon\frac r{\log r}\right).
                                                               \tag{22}
\]

One can obtain the stated bound directly by expanding the exponential:
for a mean-zero \(X\) with \(|X|\le b\),
\(\log\mathbb E e^{sX}\le
s^2\mathbb E X^2/[2(1-|s|b/3)]\) when \(|s|b<3\).
Multiply these bounds for the independent summands and optimize the
positive or negative value of \(s\).

The probability that any selected length exceeds \(T\) is at most

\[
 \mathbb P_r\{\exists j>T:m_j>0\}
 \le(e-1)\sum_{j>T}e^{-j/r}
 \le C r e^{-T/r}
 \le\exp\left(-c\frac r{\log r}\right)
                                                               \tag{23}
\]

for all sufficiently large \(r\).

On the complementary event, all prime powers with base at most \(z\)
divide

\[
 L_z=\prod_{p\le z}p^{\lfloor\log T/\log p\rfloor}.
                                                               \tag{24}
\]

The elementary prime-counting bound \(\pi(z)=O(z/\log z)\) yields

\[
 \log L_z\le\pi(z)\log T=O(z)=o(r).
                                                               \tag{25}
\]

All primes exceeding \(z\) have exponent one in the LCM and are counted
exactly by \(Z_r\). Consequently, on this event,

\[
 0\le\log L-Z_r\le\log L_z=o(r).
                                                               \tag{26}
\]

Equations (20)--(26) show that for every fixed \(\varepsilon>0\),

\[
 \mathbb P_r\{|\log L-Jr|>\varepsilon r\}
 \le\exp\left(-c_\varepsilon\frac r{\log r}\right)
                                                               \tag{27}
\]

after reducing \(c_\varepsilon\) if necessary.

At \(r=r_n\), divide by the conditioning probability (12).
The factor \(O(n^{3/4})\) is absorbed into the exponential because
\(\log n=o(\sqrt n/\log n)\). As \(r_n=\sqrt n/\sqrt A\),
this proves (5) and convergence in probability in (4).

For the mean statement, the deterministic bound

\[
 0\le\log L\le\sum_{j:m_j>0}\log j
            \le\sum_j j m_j=n
                                                               \tag{28}
\]

holds for every profile of \(n\). On the exceptional event from (5),
\(|\log L/\sqrt n-\kappa|\le\sqrt n+\kappa\).
Its contribution to the first absolute moment tends to zero
exponentially. On the other event it is at most \(\varepsilon\).
Then send \(\varepsilon\) to zero. This proves the \(L^1\) and mean
claims.

If only multiplicities 0 and 1 are allowed, use independent Bernoulli
variables with probabilities \(1/(e^{j/r}+1)\). Every step above remains
valid with the correction (17) identically zero, and (12) follows from
(11) with equality \(a_n=q(n)\). This proves the distinct-part version.

## 6. Constant and a reproducible numerical diagnostic

Euler's product identity gives an alternative integral:

\[
 e^{-f(u)}
 =\prod_{b\ge1}(1+e^{-bu})^{-1}
 =\prod_{\substack{b\ge1\\b\ {\rm odd}}}(1-e^{-bu}),
 \qquad
 J=\int_0^\infty
 \left[1-\prod_{b\ {\rm odd}}(1-e^{-bu})\right]du.
                                                               \tag{29}
\]

The separate script **bp-trace-period-zero.py** evaluates this integral
at two precisions and computes finite Boltzmann mean values by the exact
prime-power identity

\[
 \mathbb E_r\log L
 =\sum_p\sum_{a\ge1}(\log p)
 \left[
  1-\prod_{b\ge1}F_{bp^a}(e^{-bp^a/r})^{-1}
 \right].
                                                               \tag{30}
\]

Its output is **bp-trace-period-zero.json**. These numerical calculations
are diagnostics, not substitutes for the analytic proof or certified
interval arithmetic. In particular, they are unconditioned finite
Boltzmann calculations; conditioning is justified by (12), not inferred
from their convergence.

The two numerical precisions agree on

\[
 J=1.11463341999009011508\ldots,\qquad
 \kappa=1.22905922448670161753\ldots.
                                                               \tag{31}
\]

For orientation, the factorial-weight Boltzmann calculation gives:

| \(r\) | \(\mathbb E_r\log L/r\) |
|---:|---:|
| 100 | 1.0962566892 |
| 1,000 | 1.1127955450 |
| 10,000 | 1.1144496323 |

## 7. Relation to prior work and references

The partition counting formulas, the classical distinct-part asymptotic,
the prime number theorem, and the independent-multiplicity representation
are existing tools. Random-set LCMs also have an established literature;
for example [4] proves almost-sure first-order laws for random subsets of
an initial interval. That model uses a different sampling law from the
size-conditioned factorial-weight law (2).

A bounded search for random integer partition order, distinct-part LCMs,
and typical random-partition least common multiples did not locate an
exact earlier statement of (3)--(5). This is not a novelty certification.
The present note provides a self-contained application to the schedule
quotient and makes no additional original-problem count.

1. K. Perrot, S. Sené and L. Tapin, *Foundations of block-parallel automata
   networks*, arXiv:2503.04591v2, Sections 3.2--3.4.
   <https://arxiv.org/html/2503.04591v2>
2. The classical distinct-part asymptotic is summarized in DLMF 26.10.16;
   the full expansion is explicitly recorded by H. T. Ngo and
   R. C. Rhoades, *Integer partitions,
   probabilities and quantum modular forms*, Research in the
   Mathematical Sciences 4 (2017), Section 1.3.
   <https://dlmf.nist.gov/26.10>
   <https://doi.org/10.1186/s40687-017-0102-4>
3. J. Barkley Rosser and Lowell Schoenfeld, *Approximate formulas for some
   functions of prime numbers*, Illinois Journal of Mathematics 6
   (1962), 64--94, Theorems 1 and 4.
   <https://doi.org/10.1215/ijm/1255631807>
   Accessible primary scan:
   <https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf>
4. J. Cilleruelo, J. Rué, P. Šarka and A. Zumalacárregui,
   *The least common multiple of random sets of positive integers*,
   arXiv:1112.3013v2.
   <https://arxiv.org/abs/1112.3013>
   <https://doi.org/10.1016/j.jnt.2014.04.011>
