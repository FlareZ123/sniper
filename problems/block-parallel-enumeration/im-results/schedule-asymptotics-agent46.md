# Growth rates of block-parallel schedule quotients: three logarithmic terms

**Agent46 companion research note.** This note derives an asymptotic consequence
of the existing counting formula. It does not claim that the source counting
formula, the distinct-part partition asymptotic, or the raw schedule asymptotic
is new. It is not, by itself, another resolved original problem in the portfolio.
This third combined version preserves the equality-quotient proof and gives
three explicit terms for the logarithm of the limit-isomorphism quotient in
Section 8. All earlier manuscript versions are retained separately without
alteration.

## 1. Statement and source model

Write

\[
 A_n=|\mathsf{BP}_n^0|,\qquad B_n=|\mathsf{BP}_n|,
 \qquad a_n=A_n/n!,\quad b_n=B_n/n!.
\]

Here \(\mathsf{BP}_n^0\) is the quotient by equality of the complete sequence
of simultaneous update sets. Perrot–Sené–Tapin, *Foundations of block-parallel
automata networks*, [arXiv:2503.04591v2, §3.2 and Theorem 1/Lemma 3 in §3.3](https://arxiv.org/html/2503.04591v2), give

\[
 \sum_{n\ge0}a_n x^n
  =\prod_{j\ge1}F_j(x),\qquad
 F_j(x)=\sum_{m\ge0}\frac{x^{jm}}{(m!)^j},                 \tag{1}
\]

and the partition sum for the raw schedules gives

\[
 \sum_{n\ge0}b_nx^n
 =\prod_{j\ge1}\sum_{m\ge0}\frac{x^{jm}}{m!}
 =\exp\!\left(\frac{x}{1-x}\right).                     \tag{2}
\]

Both products are well-defined as formal power series. We adopt the usual
empty-object convention \(A_0=B_0=1\).

Let \(q(n)\) be the number of partitions of \(n\) into distinct positive parts,
with \(q(0)=1\), and define

\[
 c_j=\sum_{m\ge2}(m!)^{-j},\qquad
 C=\prod_{j\ge1}\left(1+\frac{c_j}{2}\right)
   =\prod_{j\ge1}\frac{\sum_{m\ge0}(m!)^{-j}}2.
                                                               \tag{3}
\]

**Theorem.** The product in (3) converges to a finite positive constant, and

\[
 a_n=Cq(n)\bigl(1+O(n^{-1/2})\bigr).                    \tag{4}
\]

Consequently,

\[
 A_n=\frac{C\,n!}{4\,3^{1/4}n^{3/4}}
       \exp\!\left(\pi\sqrt{n/3}\right)
       \bigl(1+O(n^{-1/2})\bigr),                      \tag{5}
\]

and

\[
 \frac{A_n}{B_n}\sim
 \frac{C e^{1/2}\sqrt\pi}{2\,3^{1/4}}
 \exp\!\left[-\left(2-\frac\pi{\sqrt3}\right)\sqrt n\right].
                                                               \tag{6}
\]

Numerically,

\[
 \begin{aligned}
 C&\approx1.75566254632301846738,\\
 \frac{C e^{1/2}\sqrt\pi}{2\,3^{1/4}}
   &\approx1.94918433465100474535,\\
 2-\pi/\sqrt3&\approx0.18620063576578214941.
 \end{aligned}
\]

Thus quotienting by dynamical equality reduces the schedule count by a factor
whose logarithm grows proportionally to \(\sqrt n\). This is a count of the
quotient classes, independent of any particular network's local functions.

For the further quotient \(S_n=|\mathsf{BP}_n^\star|\), Section 8 proves three
terms of its logarithm. Put \(\gamma=\pi/\sqrt3\), \(A=\pi^2/12\), and
\(c=\gamma[\log(2A)-1-\eta'(2)/A]\), where
\(\eta(s)=(1-2^{1-s})\zeta(s)\). Then

\[
 \log(S_n/n!)=\gamma\sqrt n
       -\gamma\frac{\sqrt n\log\log n}{\log n}
       +c\frac{\sqrt n}{\log n}
       +o\!\left(\frac{\sqrt n}{\log n}\right),
 \quad c\approx-1.13450590054080438968.                 \tag{6a}
\]

In particular,

\[
 \begin{aligned}
 \log\frac{S_n}{B_n}
 &=-(2-\gamma)\sqrt n
   -\gamma\frac{\sqrt n\log\log n}{\log n}
   +c\frac{\sqrt n}{\log n}
   +o\!\left(\frac{\sqrt n}{\log n}\right),\\
 \log\frac{A_n}{S_n}
 &=\gamma\frac{\sqrt n\log\log n}{\log n}
   -c\frac{\sqrt n}{\log n}
   +o\!\left(\frac{\sqrt n}{\log n}\right).
 \end{aligned}                                         \tag{6b}
\]

## 2. A finite-exclusion lemma

For a finite set \(J\) of positive integers, let \(q_J(n)\) count distinct-part
partitions of \(n\) containing none of the elements of \(J\). Set \(q_J(n)=0\)
for negative \(n\). Put

\[
 s=|J|,\quad W=\sum_{j\in J}j,\quad h=\max(J\cup\{0\}),
 \quad T_h=h(h+1)/2.
\]

The sequence \(q(n)\) is nondecreasing. For a nonempty partition, increasing its
largest part by one is an injection into the distinct-part partitions of the
next integer; the empty partition maps to the partition consisting of one.

Similarly, \(q_J(t)\) is nondecreasing once \(t>T_h\). Every distinct-part
partition of such a \(t\) has largest part greater than \(h\). Increasing that
part cannot create a forbidden part. The operation is injective, since its
unique largest part can be decreased to recover the input.

Separating the parts that belong to \(J\) gives the exact identity

\[
 q(t)=\sum_{S\subseteq J}q_J\!\left(t-\sum_{j\in S}j\right).
                                                               \tag{7}
\]

If \(t-W>T_h\), eventual monotonicity in (7), applied at both \(t\) and
\(t+W\), gives

\[
 \frac{q(t)}{2^s}\le q_J(t)\le\frac{q(t+W)}{2^s}.       \tag{8}
\]

The classical distinct-part partition asymptotic is

\[
 q(n)\sim\frac{e^{\pi\sqrt{n/3}}}{4\,3^{1/4}n^{3/4}}.
                                                               \tag{9}
\]

See [NIST DLMF 26.10.16](https://dlmf.nist.gov/26.10.E16); the original
Hardy–Ramanujan treatment is in [*Asymptotic formulæ in combinatory analysis*, §7.1](https://ramanujan.sirinudi.org/Volumes/published/ram36.html).
In particular, \(q(n+d)/q(n)\to1\) for every fixed integer \(d\). Therefore
(8) proves, for each fixed \(J\) and fixed integer \(w\),

\[
 \frac{q_J(n-w)}{q(n)}\longrightarrow2^{-|J|}.          \tag{10}
\]

This elementary squeeze is the main ingredient. It avoids any assertion that
\(F_j(x)/(1+x^j)\) extends analytically through the unit circle.

## 3. Positive expansion and the limiting constant

In a term of the product (1), let \(J\) be exactly the set of part lengths whose
multiplicity is at least two. For each \(j\in J\), write that multiplicity as
\(m_j\ge2\), and put

\[
 v(J,\mathbf m)=\prod_{j\in J}(m_j!)^{-j},\qquad
 w(J,\mathbf m)=\sum_{j\in J}jm_j.
\]

All remaining part lengths occur either once or not at all. Hence, coefficient
by coefficient,

\[
 a_n=\sum_{\substack{J\subset\mathbb N_{>0}\text{ finite}\\m_j\ge2\ (j\in J)}}
        v(J,\mathbf m)\,q_J(n-w(J,\mathbf m)).          \tag{11}
\]

The empty configuration contributes \(q(n)\). For each fixed \(n\), only
finitely many summands are nonzero.

For \(m\ge2\),

\[
 (m!)^{-j}\le 2^{1-j}/m!,
 \qquad c_j\le(e-2)2^{1-j}.                            \tag{12}
\]

It follows that

\[
 M:=\sum_{J,\mathbf m}v(J,\mathbf m)
   =\prod_{j\ge1}(1+c_j)<\infty.                       \tag{13}
\]

The equality follows by expanding the finite products and then using
monotone convergence. Moreover,

\[
 0\le\frac{q_J(n-w)}{q(n)}\le1:                        \tag{14}
\]

the first numerator counts a subset of the partitions counted by \(q(n-w)\),
and \(q\) is nondecreasing. This also handles \(w>n\) by the negative-index
convention.

Apply dominated convergence to (11), with summable dominating weights (13),
and use (10). The result is

\[
 \begin{aligned}
 \lim_{n\to\infty}\frac{a_n}{q(n)}
  &=\sum_{J,\mathbf m}2^{-|J|}v(J,\mathbf m)\\
  &=\prod_{j\ge1}(1+c_j/2)=C.                          \tag{15}
 \end{aligned}
\]

This proves the equivalent in (4) without using a quantitative error estimate
for \(q(n)\). It also gives a convenient product truncation bound. For
\(C_K=\prod_{j\le K}(1+c_j/2)\),

\[
 0\le\log(C/C_K)
 \le\frac12\sum_{j>K}c_j\le(e-2)2^{-K}.               \tag{16}
\]

## 4. Quantitative error from the same squeeze

The standard stronger form of (9) is

\[
 q(n)=\frac{e^{\beta\sqrt n}}{4\,3^{1/4}n^{3/4}}
       \bigl(1+O(n^{-1/2})\bigr),\qquad\beta=\pi/\sqrt3.
                                                               \tag{17}
\]

For a primary research source stating the full expansion, see Ngo–Rhoades,
[*Integer partitions, probabilities and quantum modular forms*, §1.3](https://link.springer.com/article/10.1186/s40687-017-0102-4).

Uniformly for \(0\le w\le n/2\), (17) implies

\[
 0\le1-\frac{q(n-w)}{q(n)}
       \le K\frac{w+1}{\sqrt n}                       \tag{18}
\]

for an absolute constant \(K\) and all sufficiently large \(n\). Indeed, the
ratio of the power factors in (17) is at least one, both relative error terms
are \(O(n^{-1/2})\), and

\[
 \exp\{-\beta(\sqrt n-\sqrt{n-w})\}
 \ge\exp(-\beta w/\sqrt n)\ge1-\beta w/\sqrt n.
\]

For a repeated-part configuration in (11), again put \(W=\sum_{j\in J}j\)
and \(h=\max(J\cup\{0\})\). Call it good at \(n\) when

\[
 w\le n/2,\qquad n-w-W>T_h.
\]

Since \(w\ge2W\), (8) and the monotonicity of \(q\) yield, for every good
configuration,

\[
 2^{-|J|}\frac{q(n-w)}{q(n)}
 \le\frac{q_J(n-w)}{q(n)}\le2^{-|J|}.                 \tag{19}
\]

The total \(v\)-weighted first moment of \(w\) is finite. Specifically,

\[
 \sum_{J,\mathbf m}v\,w
 =M\sum_{j\ge1}\frac{\sum_{m\ge2}jm(m!)^{-j}}{1+c_j}
 <\infty,                                            \tag{20}
\]

using (12) and \(\sum_{m\ge2}m/m!=e-1\). Also,

\[
 \sum_{J,\mathbf m}v\,h^2
 \le M\sum_{j\ge1}\frac{j^2c_j}{1+c_j}<\infty.        \tag{21}
\]

Because \(W\le w/2\), these estimates imply a finite weighted first moment
of \(w+W+T_h\). A configuration is bad only if \(w>n/2\) or
\(w+W+T_h\ge n\). Markov's inequality for the finite measure with atom
weights \(v\) therefore gives

\[
 \sum_{\text{bad at }n}v=O(n^{-1}).                    \tag{22}
\]

On good configurations, (18)–(20) bound the summed difference between (11)
divided by \(q(n)\) and (15) by \(O(n^{-1/2})\). On bad configurations,
(14) bounds each difference in absolute value by at most two, and (22) gives
a total \(O(n^{-1})\). Consequently,

\[
 \frac{a_n}{q(n)}=C+O(n^{-1/2}),
\]

which proves (4). No first correction coefficient is asserted here.

## 5. Raw schedules and the quotient ratio

The raw coefficient estimate

\[
 b_n\sim\frac{e^{-1/2}}{2\sqrt\pi\,n^{3/4}}e^{2\sqrt n}
                                                               \tag{23}
\]

is classical for sets of lists; a more precise expansion was recorded by
Václav Kotěšovec in 2013 in [OEIS A000262](https://oeis.org/A000262/internal).
For completeness, a derivation of the leading term follows.

Expanding (2), for \(n\ge1\),

\[
 b_n=\sum_{k=1}^n\frac{\binom{n-1}{k-1}}{k!}
 =\sum_{k=1}^n\frac{n^{k-1}}{k!(k-1)!}
                  \prod_{j=1}^{k-1}\left(1-\frac jn\right).
                                                               \tag{24}
\]

Define the positive reference sum

\[
 S(t)=\sum_{k\ge1}\frac{t^{k-1}}{k!(k-1)!}
     =\frac{I_1(2\sqrt t)}{\sqrt t}
     \sim\frac{e^{2\sqrt t}}{2\sqrt\pi\,t^{3/4}}.      \tag{25}
\]

The last equivalence is [NIST DLMF 10.40.1](https://dlmf.nist.gov/10.40.E1).
Give \(K_n=k\) probability \(n^{k-1}/(k!(k-1)!S(n))\). Then

\[
 \mathbb E[z^{K_n}]=zS(nz)/S(n).
\]

For each fixed \(\varepsilon\in(0,1)\), applying Markov's inequality with
\(z=(1+\varepsilon)^2\) to the upper tail and
\(z=(1-\varepsilon)^2\) to the lower tail, and using (25), shows
\(K_n/\sqrt n\to1\) in probability. For example, the upper-tail exponential
rate divided by \(\sqrt n\) is
\(2\varepsilon-2(1+\varepsilon)\log(1+\varepsilon)<0\); the lower-tail rate
is \(-2\varepsilon-2(1-\varepsilon)\log(1-\varepsilon)<0\).

For \(k\le2\sqrt n\),

\[
 \log\prod_{j=1}^{k-1}(1-j/n)
 =-\frac{k(k-1)}{2n}+O(k^3/n^2).
\]

Set the product to zero when \(k>n\). It always lies in \([0,1]\), and at
\(k=K_n\) it converges in probability to \(e^{-1/2}\). Its expectation
therefore converges to \(e^{-1/2}\). Equation (24) gives
\(b_n/S(n)\to e^{-1/2}\), proving (23). Dividing (5) by (23), with the
factor \(n!\) cancelling, proves (6).

## 6. Exact integer diagnostic

The accompanying `bp-schedule-asymptotics.py` computes all \(A_n,B_n,q(n)\)
through a requested bound using integer arithmetic. Decimal arithmetic is
used only for printing constants and normalized ratios. The equality-count
convolution uses the exact multiplier

\[
 \frac{(u+jm)!}{u!(m!)^j}
\]

when adding multiplicity \(m\) of part size \(j\) to an existing coefficient
of degree \(u\). This multiplier is an integer; it is a binomial coefficient
times the multinomial \((jm)!/(m!)^j\). Its successive ratio as \(u\)
increases is \((u+jm+1)/(u+1)\), enabling an exact integer update.

The raw counts satisfy

\[
 B_0=B_1=1,\qquad
 B_{n+1}=(2n+1)B_n-n(n-1)B_{n-1},
\]

by differentiating (2). The distinct-part counts use the usual descending
coefficient update for \(\prod_j(1+x^j)\).

One run computed all coefficients through \(n=1000\) in approximately
13.2 seconds. It matched an independent integer-partition sum for
\(0\le n\le20\), matched both source sequences through \(n=10\), and checked
\(n!q(n)\le A_n\le B_n\) throughout. The numerical report is
`bp-schedule-asymptotics.json`.

Let \(R(n)\) denote the right side of (6).

| \(n\) | \(a_n/q(n)\) | \(a_n/(Cq(n))\) | \(A_n/B_n\) | \((A_n/B_n)/R(n)\) |
|---:|---:|---:|---:|---:|
| 10 | 1.317986469356 | 0.750706035232 | 0.811438882256 | 0.750107241692 |
| 25 | 1.441082284846 | 0.820819631805 | 0.622653000496 | 0.810443448992 |
| 50 | 1.503813240562 | 0.856550277108 | 0.443540982296 | 0.848963786393 |
| 100 | 1.559076026556 | 0.888027160927 | 0.267235221554 | 0.882469840084 |
| 200 | 1.605750101610 | 0.914612039183 | 0.127505205776 | 0.910524532195 |
| 500 | 1.653771462544 | 0.941964311996 | 0.028472804937 | 0.939277736116 |
| 1000 | 1.680800860176 | 0.957359866049 | 0.005162294458 | 0.955420211575 |

The slow convergence is consistent with the proved \(O(n^{-1/2})\) error.
These computations are diagnostics; the proof uses the positive expansion
and finite-exclusion squeeze, not a numerical inference.

For the reported constant, the script truncates at \(j=200,m=100\) with
70-digit Decimal arithmetic. It records analytic logarithmic bounds for both
positive truncation tails. The displayed decimal values are not certified
floating-point intervals; the quoted twenty digits are well inside the
analytic truncation and arithmetic precision used.

## 7. Bounded priority assessment

The generating functions and finite counting formulas are existing results:
source §3.2/§3.3, and [OEIS A182666](https://oeis.org/A182666/internal), originally
entered in 2012. The current A182666 record inspected during this work gives
the product, exact terms, and programs, but contains no asymptotic entry.
The raw asymptotic (23) is explicitly prior, as noted above. Distinct-part
partition asymptotics are classical.

Bounded searches for `A182666 asymptotic`, the specific numerical constant,
and block-parallel schedule count asymptotics did not locate an existing
statement of (4)–(6). This is limited search evidence, not proof of global
novelty. The candidate contribution is the specialized coefficient
asymptotic, its product constant, and the elementary positive-expansion proof
with the quantitative estimate. It is a companion consequence of already
published enumeration formulas; no additional original problem is counted.

The quotient by limit-dynamics isomorphism, \(\mathsf{BP}_n^\star\), has a
least-common-multiple weight coupling all present part lengths. The argument
above does not factor that weight. A different construction below gives the
first three terms of its logarithmic growth. Bounded searches for the block-parallel
asymptotic and for reciprocal least-common-multiple partition sums did not
locate this specialized statement. Reciprocal sums of parts and reciprocal
products of parts are different statistics and do not directly subsume it.
This remains a companion consequence, not an additional original-problem
claim or a conclusion of global novelty.

## 8. The limit-isomorphism quotient: three explicit logarithmic terms

The source paper's [Theorem 2, §3.4](https://arxiv.org/html/2503.04591v2), gives
the existing formula

\[
 s_n:=\frac{|\mathsf{BP}_n^\star|}{n!}
 =\sum_{\substack{(m_j)_{j\ge1}\\\sum_jjm_j=n}}
       \frac{\operatorname{lcm}\{j:m_j>0\}^{-1}}
                   {\prod_j(m_j!)^j}.                   \tag{26}
\]

For a fixed real \(\theta>0\), more generally define

\[
 s_n^{(\theta)}
 =\sum_{\substack{(m_j)_{j\ge1}\\\sum_jjm_j=n}}
       \frac{\operatorname{lcm}\{j:m_j>0\}^{-\theta}}
                   {\prod_j(m_j!)^j}.                   \tag{27}
\]

We use \(\operatorname{lcm}(\varnothing)=1\), so \(s_0^{(\theta)}=1\);
the schedule quotient is the case \(\theta=1\). All logarithms are natural.
Put \(A=\pi^2/12\), \(\gamma=2\sqrt A=\pi/\sqrt3\), and
\(\eta(s)=(1-2^{1-s})\zeta(s)\).

**Theorem.** For every fixed \(\theta>0\),

\[
 \boxed{\displaystyle
 \log s_n^{(\theta)}
 =\gamma\sqrt n
   -\gamma\frac{\sqrt n\log\log n}{\log n}
   +c_\theta\frac{\sqrt n}{\log n}
   +o\!\left(\frac{\sqrt n}{\log n}\right),}             \tag{28}
\]

where

\[
 c_\theta=\gamma\left[\log(2A/\theta)-1-\eta'(2)/A\right].
                                                               \tag{29}
\]

In particular,

\[
 \eta'(2)=A\log2+\tfrac12\zeta'(2)
          \approx0.10131657816350450189,\qquad
 c_1\approx-1.13450590054080438968.
\]

Implicit constants below may depend on the fixed \(\theta\). The coefficient
lower bound is constructed explicitly; it is not inferred merely from a
generating-function estimate on the positive real axis.

### 8.1. Prime estimates and a regularized integral

Let \(\pi(u)\) count primes and let
\(\vartheta(u)=\sum_{p\le u}\log p\). We use the classical unconditional bounds

\[
 \pi(u)=\operatorname{Li}(u)+O(u/(\log u)^2),\qquad
 \vartheta(u)=u+O(u/\log u).                            \tag{30}
\]

For primary explicit estimates sufficient for (30), see
[Rosser–Schoenfeld, *Approximate formulas for some functions of prime numbers*
(1962), Theorems 1 and 4, printed pp.69–70](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf#page=6).
Theorem 1 gives \(\pi(u)=u/\log u+O(u/(\log u)^2)\); the usual elementary
expansion of \(\operatorname{Li}\) gives the displayed form. We also use
\(\pi(u)=O(u/\log u)\). The stated remainder, rather than a bare asymptotic
for \(\pi\), will control the slowly divergent prime sum.

Define

\[
 g(u)=\log(1+e^{-u}),\qquad f(u)=\sum_{b\ge1}g(bu).
\]

The integral of \(g\) on \([0,\infty)\) is \(A\). Monotone Riemann sums and
geometric-series estimates give

\[
 \begin{array}{ll}
 A/u-\log2\le f(u)\le A/u,\quad |f'(u)|=O(u^{-2}),
      &0<u\le1,\\
 f(u)+|f'(u)|=O(e^{-u}),&u\ge1.
 \end{array}                                          \tag{31}
\]

For example, \(-f'(u)=\sum_{b\ge1}b/(e^{bu}+1)
\le\sum_{b\ge1}be^{-bu}\).
The regularized integral is

\[
 \lim_{\varepsilon\downarrow0}
 \left(\int_\varepsilon^\infty f(u)\,du+A\log\varepsilon\right)
 =\eta'(2).                                           \tag{32}
\]

To prove it, interchange positive sums and integrals to obtain

\[
 \int_\varepsilon^\infty f(u)\,du
 =\int_\varepsilon^\infty
       g(v)H_{\lfloor v/\varepsilon\rfloor}\,dv,
\]

where \(H_k=\sum_{j=1}^k1/j\). Since
\(H_{\lfloor v/\varepsilon\rfloor}
=\log(v/\varepsilon)+\gamma_E+O(\varepsilon/v)\),
the integrated error is \(O(\varepsilon\log(1/\varepsilon))\).
The limit in (32) equals
\(\gamma_E A+\int_0^\infty g(v)\log v\,dv\).
For real \(s\) near one, integration of the absolutely convergent exponential
series gives
\(\int_0^\infty v^{s-1}g(v)\,dv=\Gamma(s)\eta(s+1)\).
Differentiation at one, with \(\Gamma'(1)=-\gamma_E\), evaluates the limit
as \(\eta'(2)\).

### 8.2. A prime-sum estimate with the required precision

Write \(\ell=\log r\), with \(r\to\infty\). Uniformly when \(y\ell/r\) lies
in a fixed compact subinterval of \((0,\infty)\),

\[
 \sum_{p>y}f(p/r)
 =\frac r\ell\left[A\log(r/y)+\eta'(2)\right]
        +o(r/\ell).                                   \tag{33}
\]

Partial summation using (30) first gives

\[
 \sum_{p>y}f(p/r)
 =\int_y^\infty\frac{f(v/r)}{\log v}\,dv+o(r/\ell).
                                                               \tag{34}
\]

Indeed, for \(E(v)=\pi(v)-\operatorname{Li}(v)\), the error has absolute
value at most

\[
 |E(y)|f(y/r)
   +\frac1r\int_y^\infty|E(v)f'(v/r)|\,dv.
\]

Equation (31) bounds this by
\(O(r\log\log r/(\log r)^2)=o(r/\ell)\); the contribution above \(v=r\)
is \(O(r/(\log r)^2)\) by exponential decay. These estimates are uniform
in the stated range of \(y\).

Substituting \(v=ru\), the main integral becomes

\[
 r\int_{y/r}^\infty\frac{f(u)}{\ell+\log u}\,du
 =\frac r\ell\int_{y/r}^\infty f(u)\,du+o(r/\ell).       \tag{35}
\]

For \(y/r\le u\le1\), the error in replacing the denominator is at most
\(O(r\ell^{-2}\int_{y/r}^1u^{-1}|\log u|\,du)
=O(r(\log\log r)^2/(\log r)^2)\).
For \(u\ge1\), it is \(O(r/\ell^2)\).
Equation (32) then proves (33).

### 8.3. Generating functions and exact grouping by large primes

For \(t>0\), let

\[
 H_\theta(t)=\sum_{n\ge0}s_n^{(\theta)}e^{-tn},\qquad
 D_\theta(t)=\sum_{E\subset\mathbb N_{>0}\text{ finite}}
     \frac{e^{-t\sum_{j\in E}j}}{\operatorname{lcm}(E)^\theta}.
                                                               \tag{36}
\]

With the finite constant \(M=\prod_{j\ge1}(1+c_j)\) from (13),

\[
 D_\theta(t)\le H_\theta(t)\le M D_\theta(t).            \tag{37}
\]

For the upper bound, separate the lengths of multiplicity one from those
of multiplicity at least two. Deleting the latter lengths decreases the lcm,
and their factorial weights have total sum at most \(M\).
Dropping the requirement that single lengths avoid repeated lengths only
enlarges the remaining sum. Nonnegativity justifies all rearrangements;
finiteness follows from \(D_\theta(t)\le\prod_{j\ge1}(1+e^{-tj})\).

Set \(r=1/t\), \(\ell=\log r\), \(T=r\ell^2\), and \(z=2\sqrt T\).
Since \(T<z^2\), each \(j\le T\) has at most one prime divisor greater than
\(z\), with exponent one. If \(j=bp\) with \(p>z\), then \(b<T/z<z\).
Define

\[
 Q_p=\prod_{1\le b\le T/p}(1+e^{-bp/r})\quad(p>z),\qquad
 L_z=\prod_{p\le z}p^{\lfloor\log T/\log p\rfloor},
\]

and let \(Q_0\) be the product over \(j\le T\) having only prime factors at
most \(z\). Ignoring the small-prime part of the lcm gives the group product

\[
 W=Q_0\prod_{z<p\le T}\left(1+\frac{Q_p-1}{p^\theta}\right).
\]

For \(D_{\theta,T}\), restricted to parts at most \(T\),

\[
 L_z^{-\theta}W\le D_{\theta,T}(1/r)\le W.              \tag{38}
\]

The small-prime part of every lcm divides \(L_z\), and
\(\log L_z\le\pi(z)\log T=O(\sqrt r\log r)=o(r/\ell)\).
Also,

\[
 D_{\theta,T}(1/r)\le D_\theta(1/r)
 \le D_{\theta,T}(1/r)\prod_{j>T}(1+e^{-j/r}),
\]

whose last product has logarithm \(O(re^{-T/r})=o(1)\).

For a prime \(p\), define

\[
 \mathcal L_p(v)=v-\log\left(1+\frac{e^v-1}{p^\theta}\right).
\]

Its derivative on \(v\ge0\) lies between zero and one. The total error on
replacing \(\log Q_p\) by \(f(p/r)\), including primes \(p>T\), is therefore
negligible: each omitted summand corresponds to a \(j>T\) and a prime divisor
of \(j\), of which there are at most \(\log j/\log2\). Thus the total error
is at most \(O(\sum_{j>T}(\log j)e^{-j/r})=o(1)\).
The exact partition of nonsmooth parts into prime groups now gives

\[
 \log H_\theta(1/r)
 =Ar-\sum_{p>z}\mathcal L_p(f(p/r))+o(r/\ell).          \tag{39}
\]

### 8.4. Resolving the soft-minimum transition

For \(v\ge0\),

\[
 \min(v,\theta\log p)-\log2
 \le\mathcal L_p(v)\le\min(v,\theta\log p),              \tag{40}
\]

because
\(\mathcal L_p(v)=v+\theta\log p-\log(e^v+p^\theta-1)\).
To sum these errors precisely, put \(p_0=Ar/(\theta\ell)\).
For sufficiently large \(r\), \(z<p_0/2<2p_0<r\).

The middle interval \([p_0/2,2p_0]\) has \(O(r/\ell^2)\) primes, so its
error is \(o(r/\ell)\). For \(z<p<p_0/2\), (31) gives
\(f(p/r)-\theta\log p\ge\theta\ell-O(1)\).
Its error from \(\theta\log p\) is at most
\(\exp(\theta\log p-f(p/r))=O(r^{-\theta})\), whose sum is \(o(r/\ell)\).
For \(2p_0<p\le r\), the opposite gap is at least
\((\theta/2)\ell-\theta\log\ell-O(1)\). The total error there is

\[
 O\!\left(r^{1-\theta/2}\ell^{\theta-1}\right)=o(r/\ell).
\]

For \(p>r\), each error is at most \(O(e^{-p/r}/p^\theta)\).
Splitting primes into intervals \((kr,(k+1)r]\) and using
\(\pi(u)=O(u/\log u)\) bounds its sum by
\(O(r^{1-\theta}/\ell)=o(r/\ell)\).
These bounds hold for every fixed \(\theta>0\), including \(\theta<1\).
Consequently,

\[
 \sum_{p>z}\mathcal L_p(f(p/r))
 =\sum_{p>z}\min(f(p/r),\theta\log p)+o(r/\ell).         \tag{41}
\]

The decreasing function \(f(p/r)\) and increasing function \(\theta\log p\)
have a unique real crossing \(p_*>1\). Since
\(f(p/r)=Ar/p+O(1)\),

\[
 p_*=p_0\bigl(1+O(\log\ell/\ell)\bigr).
\]

For primes between \(p_0\) and \(p_*\), the two summands differ by
\(O(\log\ell)\), and their number is at most \(O(r/\ell^2)\).
Moving the cutoff to \(p_0\) thus costs \(o(r/\ell)\), giving

\[
 \sum_{p>z}\mathcal L_p(f(p/r))
 =\theta\sum_{z<p\le p_0}\log p
       +\sum_{p>p_0}f(p/r)+o(r/\ell).                   \tag{42}
\]

By (30), the first term equals
\(\theta p_0+o(r/\ell)=Ar/\ell+o(r/\ell)\), because
\(\vartheta(z)=O(z)=o(r/\ell)\).
The prime-sum lemma (33) at \(y=p_0\) evaluates the second term.
Writing

\[
 \kappa_\theta=A\bigl(1-\log(A/\theta)\bigr)+\eta'(2),
\]

we conclude from (39) that

\[
 \boxed{\displaystyle
 \log H_\theta(1/r)
   =Ar-\frac r\ell[A\log\ell+\kappa_\theta]+o(r/\ell).} \tag{43}
\]

### 8.5. Coefficient upper bound

Since the coefficients are nonnegative,
\(s_n^{(\theta)}\le e^{n/r}H_\theta(1/r)\).
Set \(r_0=\sqrt{n/A}\), \(\ell_0=\log r_0\), and
\(\delta_0=(\log\ell_0)/\ell_0\). Choosing \(r=r_0\) in (43) gives

\[
 \log s_n^{(\theta)}
 \le2\sqrt{An}-\frac{r_0}{\ell_0}
                 [A\log\ell_0+\kappa_\theta]+o(r_0/\ell_0).
                                                               \tag{44}
\]

### 8.6. Smooth parts give the matching lower bound

Fix \(y=Ar_0/(\theta\ell_0)\), \(T=r_0\ell_0^2\), and
\(\mathcal S=\{j\le T:p\mid j\Rightarrow p\le y\}\).
These cutoffs are fixed while the Boltzmann parameter varies.
For large \(n\), \(T<y^2\), so the nonsmooth lengths at most \(T\) again
split into disjoint prime groups. All allowed parts divide

\[
 L_0=\prod_{p\le y}p^{\lfloor\log T/\log p\rfloor}.
\]

The higher prime powers in this product contribute at most
\(O(\sqrt T\log T)\), by Chebyshev's bound. Using (30) for the first prime
powers yields

\[
 \log L_0=\vartheta(y)+O(\sqrt T\log T)
          =y+o(r_0/\ell_0),\qquad
 \theta\log L_0=Ar_0/\ell_0+o(r_0/\ell_0).              \tag{45}
\]

For varying \(r\), let

\[
 Z(r)=\prod_{j\in\mathcal S}(1+e^{-j/r}),\qquad
 \mu(r)=\sum_{j\in\mathcal S}\frac{j}{e^{j/r}+1}.
\]

Uniformly for \(r/r_0=1+O(\delta_0)\), (33) and negligible truncated tails
give

\[
 \log Z(r)=Ar-\frac r{\log r}
           [A\log(r/y)+\eta'(2)]+o(r_0/\ell_0).         \tag{46}
\]

For the mean it suffices to estimate directly that

\[
 \mu(r)=Ar^2+O(r_0^2\delta_0).                         \tag{47}
\]

The unrestricted mean is \(Ar^2+O(r)\), by a Riemann sum for
\(u/(e^u+1)\). The loss from excluding primes \(p>y\) is bounded by

\[
 \sum_{p>y}\frac{p e^{-p/r}}{(1-e^{-p/r})^2}
 =O(r_0^2\delta_0).
\]

For \(y<p\le r\), each summand is at most \(r^2/p\), and partial summation
with Chebyshev's bound gives \(\sum_{y<p\le r}1/p=O(\delta_0)\).
For \(p>r\), exponential prime intervals give \(O(r^2/\log r)\).
The losses from \(j>T\) are negligible. Thus (47) is obtained without
differentiating an error term in (46).

Put \(\alpha=7/8\). A sufficiently large fixed \(C_1\) brackets the target
\(n-5n^\alpha\) at \(r_0(1\pm C_1\delta_0)\), by (47): the main-mean
deviations have order \(n\delta_0\), which dominates \(n^\alpha\).
Because the finite sum \(\mu(r)\) is continuous and strictly increasing,
there exists a parameter with

\[
 r/r_0=1+O(\delta_0),\qquad \mu(r)=n-5n^\alpha.          \tag{48}
\]

Independently include each allowed part with probability
\((e^{j/r}+1)^{-1}\), and let \(X\) be the total size.
Its variance is at most
\(\sum_{j\ge1}j^2e^{-j/r}=O(r^3)=O(n^{3/2})\).
Chebyshev's inequality gives probability at least \(1/2\) to the window
\(|X-\mu(r)|\le n^\alpha\), eventually.
A subset of total size \(m\) has probability \(e^{-m/r}/Z(r)\), so the
number \(N_n\) of subsets in this window satisfies

\[
 \log N_n\ge\log Z(r)+(n-6n^\alpha)/r-\log2.             \tag{49}
\]

Append the part \(d=n-m\) to each such subset.
Then \(4n^\alpha\le d\le6n^\alpha\), so \(d>T\) for large \(n\).
It is the unique part greater than \(T\); deleting it recovers the input.
The map is therefore an injection into the distinct-part partitions of
exactly \(n\). Their lcm is at most \(dL_0\le nL_0\), so each contributes
at least \((nL_0)^{-\theta}\) to (27). Consequently,

\[
 \log s_n^{(\theta)}
 \ge\log Z(r)+n/r-\theta\log L_0+o(r_0/\ell_0),         \tag{50}
\]

since \(n^\alpha/r=O(n^{3/8})\), \(\theta\log n\), and constant terms are
all \(o(r_0/\ell_0)\).

Now \(\delta_0^2=o(1/\ell_0)\), and hence (48) gives

\[
 Ar+n/r=2\sqrt{An}+O(r_0\delta_0^2)
       =2\sqrt{An}+o(r_0/\ell_0).
\]

The loss term in (46) changes by \(o(r_0/\ell_0)\) if \(r\) is replaced by
\(r_0\): its factor \(r/\log r\) changes by relative \(O(\delta_0)\), and
its bracket changes by \(O(\delta_0)\), while the bracket has size
\(O(\log\ell_0)\).
Equations (45), (46), and (50) therefore give

\[
 \log s_n^{(\theta)}
 \ge2\sqrt{An}
  -\frac{r_0}{\ell_0}
    [A\log\ell_0-A\log(A/\theta)+\eta'(2)+A]
  +o(r_0/\ell_0),                                     \tag{51}
\]

matching (44).

### 8.7. Conversion to n and consequences

Finally,

\[
 \frac{\log\ell_0}{\ell_0}
  =\frac{2(\log\log n-\log2)}{\log n}+o(1/\log n),
 \qquad
 \frac1{\ell_0}=\frac2{\log n}+o(1/\log n).
\]

The matching bounds prove (28), because

\[
 c_\theta=\gamma\log2-\frac{2\kappa_\theta}{\sqrt A}
         =\gamma[\log(2A/\theta)-1-\eta'(2)/A].
\]

For \(\theta=1\), (5) and (23) consequently give

\[
 \begin{aligned}
 \log\frac{A_n}{S_n}
 &=\gamma\frac{\sqrt n\log\log n}{\log n}
       -c_1\frac{\sqrt n}{\log n}
       +o\!\left(\frac{\sqrt n}{\log n}\right),\\
 \log\frac{S_n}{B_n}
 &=-(2-\gamma)\sqrt n
       -\gamma\frac{\sqrt n\log\log n}{\log n}
       +c_1\frac{\sqrt n}{\log n}
       +o\!\left(\frac{\sqrt n}{\log n}\right).
 \end{aligned}                                        \tag{52}
\]

This determines the three displayed logarithmic scales and their constants.
It does not assert an asymptotic equivalent with a multiplicative prefactor:
smaller unbounded terms in the logarithm remain possible.
These are analytic consequences of the existing counting formula and remain
uncounted companion results.

