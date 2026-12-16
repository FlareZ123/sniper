# Growth rates of block-parallel schedule quotients: sharp secondary term

**Agent46 companion research note.** This note derives an asymptotic consequence
of the existing counting formula. It does not claim that the source counting
formula, the distinct-part partition asymptotic, or the raw schedule asymptotic
is new. It is not, by itself, another resolved original problem in the portfolio.
This second combined version preserves the equality-quotient proof and gives
a sharper limit-isomorphism quotient theorem in Section 8. Both the earlier
equality-only manuscript and the first combined manuscript are retained
separately without alteration.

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

For the further quotient \(S_n=|\mathsf{BP}_n^\star|\), Section 8 proves the
first two terms of its logarithm:

\[
 \log(S_n/n!)=\frac\pi{\sqrt3}\sqrt n
       -\frac\pi{\sqrt3}\frac{\sqrt n\log\log n}{\log n}
       +O\!\left(\frac{\sqrt n}{\log n}\right).          \tag{6a}
\]

In particular,

\[
 \begin{aligned}
 \log\frac{S_n}{B_n}
 &=-\left(2-\frac\pi{\sqrt3}\right)\sqrt n
   -\frac\pi{\sqrt3}\frac{\sqrt n\log\log n}{\log n}
   +O\!\left(\frac{\sqrt n}{\log n}\right),\\
 \log\frac{A_n}{S_n}
 &=\frac\pi{\sqrt3}\frac{\sqrt n\log\log n}{\log n}
   +O\!\left(\frac{\sqrt n}{\log n}\right).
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
first two terms of its logarithmic growth. Bounded searches for the block-parallel
asymptotic and for reciprocal least-common-multiple partition sums did not
locate this specialized statement. Reciprocal sums of parts and reciprocal
products of parts are different statistics and do not directly subsume it.
This remains a companion consequence, not an additional original-problem
claim or a conclusion of global novelty.

## 8. The quotient by limit-dynamics isomorphism: a sharp secondary term

Write \(S_n=|\mathsf{BP}_n^\star|\) and \(s_n=S_n/n!\). The source paper's
[Theorem 2, §3.4](https://arxiv.org/html/2503.04591v2), gives the existing formula

\[
 s_n=\sum_{\substack{(m_j)_{j\ge1}\\\sum_jjm_j=n}}
       \frac{1}{\operatorname{lcm}\{j:m_j>0\}
                   \prod_j(m_j!)^j}.                    \tag{26}
\]

Adopt \(\operatorname{lcm}(\varnothing)=1\), so \(s_0=1\). All logarithms
below are natural. Put \(A=\pi^2/12\) and \(\gamma=2\sqrt A=\pi/\sqrt3\).

**Theorem.** As \(n\to\infty\),

\[
 \boxed{\displaystyle
 \log s_n=\gamma\sqrt n
    -\gamma\frac{\sqrt n\log\log n}{\log n}
    +O\!\left(\frac{\sqrt n}{\log n}\right).}           \tag{27}
\]

The proof first estimates a positive generating function and obtains the
coefficient upper bound. Its coefficient lower bound is constructed directly
from many distinct-part partitions with small lcm. It does not infer a
coefficient equivalent from a real-axis generating-function estimate.

### 8.1. Elementary prime estimates

We use Chebyshev's bound \(\pi(u)=O(u/\log u)\) and the classical Mertens
estimate

\[
 \sum_{p\le u}\frac1p=\log\log u+B+O(1/\log u).        \tag{28}
\]

An explicit stronger bound is [Rosser–Schoenfeld, *Approximate formulas for
some functions of prime numbers* (1962), Theorem 5, printed p.70](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf#page=7).
The required form (28) can also be proved directly from elementary estimates,
as follows.

Every prime between \(m\) and \(2m\) divides \(\binom{2m}{m}\le4^m\).
Summing the resulting bounds on dyadic intervals gives
\(\pi(u)=O(u/\log u)\), hence
\(\vartheta(u)=\sum_{p\le u}\log p=O(u)\) and
\(\psi(u)=\sum_{p^a\le u}\log p=O(u)\). For the latter, the higher-power
contribution is \(O(\sqrt u\log u)=O(u)\).

The identity

\[
 \log(N!)=\sum_{d\le N}\Lambda(d)\lfloor N/d\rfloor
\]

has an \(O(\psi(N))=O(N)\) error if each floor is replaced by \(N/d\).
Since \(\log(N!)=N\log N-N+O(\log N)\), it follows that
\(\sum_{d\le N}\Lambda(d)/d=\log N+O(1)\). The higher prime powers in this
sum have bounded total contribution, because
\(\sum_p\sum_{a\ge2}(\log p)/p^a<\infty\). Consequently,

\[
 B_1(u):=\sum_{p\le u}\frac{\log p}{p}=\log u+O(1).
\]

Writing \(B_1(u)=\log u+E(u)\) with bounded \(E\), partial summation gives

\[
 \sum_{p\le u}\frac1p
 =\frac{B_1(u)}{\log u}
     +\int_2^u\frac{B_1(v)}{v(\log v)^2}\,dv.
\]

The integral of \(E(v)/(v(\log v)^2)\) converges at infinity, and its tail
is \(O(1/\log u)\). This proves (28), including the needed error bound.
No prime number theorem is needed.

### 8.2. Removing repeated lengths changes the generating function by a constant factor

For \(t>0\), define

\[
 H(t)=\sum_{n\ge0}s_ne^{-tn},\qquad
 D(t)=\sum_{E\subset\mathbb N_{>0}\text{ finite}}
       \frac{e^{-t\sum_{j\in E}j}}{\operatorname{lcm}(E)}.
                                                               \tag{29}
\]

Thus \(D\) includes exactly the terms with multiplicities zero or one in
(26). With the finite constant \(M=\prod_{j\ge1}(1+c_j)\) from (13),

\[
 D(t)\le H(t)\le M D(t).                               \tag{30}
\]

To prove the upper bound, let \(J\) be the lengths of multiplicity at least
two, with their chosen multiplicities \(m_j\ge2\), and let \(E\) consist of
the lengths of multiplicity one. The lcm of \(E\cup J\) is at least the lcm
of \(E\). For each repeated-length choice, the sum over \(E\), initially
restricted to avoid \(J\), is therefore bounded above by \(D(t)\). The
remaining factor is
\(\prod_{j\in J}(m_j!)^{-j}e^{-tjm_j}\), whose sum over all repeated-length
choices is at most \(M\). All terms are nonnegative, so these rearrangements
are justified by monotone convergence. Finiteness also follows because
\(D(t)\le\prod_{j\ge1}(1+e^{-tj})<\infty\).

### 8.3. Exact grouping by one large prime

Let \(r=1/t\to\infty\), fix a constant \(K>4A\), and choose

\[
 y=\frac{Kr}{\log r},\qquad T=r(\log r)^2,
 \qquad\delta(r)=\frac{\log\log r}{\log r}.             \tag{31}
\]

For sufficiently large \(r\), \(y<r\) and \(T<y^2\). Every integer
\(j\le T\) then has either no prime factor exceeding \(y\), or exactly one
such prime \(p\), with exponent one. In the latter case \(j=bp\) with
\(b\le T/p<T/y<y\), so all prime factors of \(b\) are at most \(y\).

Let

\[
 \begin{aligned}
 Q_0&=\prod_{\substack{j\le T\\p\mid j\Rightarrow p\le y}}
              (1+e^{-j/r}),\\
 Q_p&=\prod_{1\le b\le T/p}(1+e^{-bp/r})\qquad(p>y),\\
 L_0&=\prod_{p\le y}p^{\lfloor\log T/\log p\rfloor}.
 \end{aligned}                                        \tag{32}
\]

The prime groups are disjoint, and the factorization of the unweighted
truncated product is exactly
\(\prod_{j\le T}(1+e^{-j/r})=Q_0\prod_{y<p\le T}Q_p\).
The part of any lcm supported on primes at most \(y\) divides \(L_0\),
whereas each nonempty group indexed by \(p>y\) contributes exactly one
factor \(p\). Hence, writing \(D_T\) for \(D\) restricted to parts at most
\(T\),

\[
 \frac{Q_0}{L_0}\prod_{y<p\le T}\left(1+\frac{Q_p-1}{p}\right)
 \le D_T(t)\le
 Q_0\prod_{y<p\le T}\left(1+\frac{Q_p-1}{p}\right).      \tag{33}
\]

Chebyshev's estimate gives

\[
 \log L_0\le\pi(y)\log T=O(r/\log r).                 \tag{34}
\]

Also,

\[
 D_T(t)\le D(t)\le D_T(t)\prod_{j>T}(1+e^{-j/r}),
                                                               \tag{35}
\]

because dropping parts greater than \(T\) can only decrease the lcm. The
last product has logarithm \(O(re^{-T/r})=o(1)\).

### 8.4. The generating-function secondary term

For \(f(u)=\log(1+e^{-u})\), the integral over \([0,\infty)\) is \(A\).
Monotone Riemann sums imply

\[
 \sum_{j\ge1}f(j/r)=Ar+O(1),\qquad
 \log Q_p=Ar/p+O(1)\quad(y<p\le r).                    \tag{36}
\]

The second error is uniform: the infinite sum at mesh \(p/r\le1\)
differs from \(Ar/p\) by at most \(f(0)=\log2\); its omitted tail is
\(O((r/p)e^{-T/r})\), uniformly negligible in this range. In fact,
monotonicity also gives the useful exact upper bound \(Q_p\le e^{Ar/p}\).

For \(p>r\),

\[
 \log Q_p\le\frac{e^{-p/r}}{1-e^{-p/r}}
             =O(e^{-p/r}).
\]

Grouping primes into intervals \((kr,(k+1)r]\), \(k\ge1\), and applying
Chebyshev bounds their total contribution by \(O(r/\log r)\). The same
bound covers the sum of the \(O(1)\) errors in (36). Therefore

\[
 \sum_{y<p\le T}\log Q_p
   =Ar\sum_{y<p\le r}\frac1p+O(r/\log r).              \tag{37}
\]

By (28) and \(\log y=\log r-\log\log r+\log K\),

\[
 \sum_{y<p\le r}\frac1p
  =\log\log r-\log\log y+O(1/\log r)
  =\delta(r)+O(1/\log r).                              \tag{38}
\]

For the last equality, the square of \((\log\log r)/\log r\) is
\(o(1/\log r)\). Subtracting (37) from the full logarithmic product gives

\[
 \log Q_0=Ar-Ar\delta(r)+O(r/\log r).                  \tag{39}
\]

The weighted large-prime groups add less than the error in this formula:

\[
 0\le\sum_{y<p\le T}\log\left(1+\frac{Q_p-1}{p}\right)
 \le\sum_{y<p\le T}\frac{Q_p-1}{p}=o(r/\log r).         \tag{40}
\]

Indeed, for \(y<p\le r\), (36) gives \(Q_p\le e^{Ar/y}=r^{A/K}\).
Their contribution is at most
\(O(r^{A/K}\delta(r))=o(r/\log r)\), since \(A/K<1/4\).
For \(p>r\), the estimate \(Q_p-1=O(e^{-p/r})\) gives a total
\(O(1/\log r)\) by the same prime-interval bound and \(1/p\le1/r\).

Combining (30) and (33)–(40) proves

\[
 \boxed{\displaystyle
 \log H(1/r)=Ar-Ar\frac{\log\log r}{\log r}
                       +O(r/\log r).}                 \tag{41}
\]

Because all coefficients are nonnegative,
\(s_n\le e^{n/r}H(1/r)\). Choose \(r_0=\sqrt{n/A}\) and write
\(\delta_0=\delta(r_0)\). This gives

\[
 \log s_n\le2\sqrt{An}-\sqrt{An}\,\delta_0
                        +O(\sqrt n/\log n).           \tag{42}
\]

### 8.5. Uniform smooth-part mean estimates with fixed cutoffs

For the coefficient lower bound, fix the cutoffs at

\[
 y_0=Kr_0/\log r_0,\qquad T_0=r_0(\log r_0)^2,
\]

and fix the finite set

\[
 \mathcal S=\{j\le T_0:p\mid j\Rightarrow p\le y_0\}.
\]

Only the Boltzmann parameter \(r\) now varies. For
\(r\in[r_0,r_0(1+\delta_0)]\), set

\[
 Z(r)=\prod_{j\in\mathcal S}(1+e^{-j/r}),\qquad
 \mu(r)=\sum_{j\in\mathcal S}\frac{j}{e^{j/r}+1}.
\]

Uniformly throughout this interval,

\[
 \begin{aligned}
 \log Z(r)&=Ar(1-\delta_0)+O(r_0/\log r_0),\\
 \mu(r)&=Ar^2(1-\delta_0)+O(r_0^2/\log r_0).           \tag{43}
 \end{aligned}
\]

For the first line, repeat (36)–(39) with fixed \(y_0,T_0\), noting

\[
 \sum_{y_0<p\le r}\frac1p
  =\delta_0+O(1/\log r_0)                              \tag{44}
\]

uniformly on the interval, by (28).

The second line is estimated directly, without differentiating an error
term. For \(g(u)=u/(e^u+1)\), the integral is again \(A\), and \(g\) has
finite total variation. The full mean is
\(\sum_{j\ge1}j/(e^{j/r}+1)=Ar^2+O(r)\). Each group with
\(y_0<p\le r\) has mean

\[
 \sum_{1\le b\le T_0/p}\frac{bp}{e^{bp/r}+1}
 =r\sum_{1\le b\le T_0/p}g(bp/r)
 =Ar^2/p+O(r),                                        \tag{45}
\]

uniformly. The omitted tail is negligible because
\(T_0/r\ge(\log r_0)^2/(1+\delta_0)\). Summing the errors in (45) gives
\(O(r\pi(r))=O(r_0^2/\log r_0)\). For \(p>r\), each group mean is bounded
by \(O(p e^{-p/r})\), and its total is likewise \(O(r_0^2/\log r_0)\).
Subtracting these disjoint groups from the full mean, and using (44), proves
the second line of (43).

### 8.6. Selecting the mean and obtaining an exact-size lower bound

Set \(\alpha=7/8\). The function \(\mu(r)\) is continuous and strictly
increasing, since \(\mathcal S\) is nonempty and each of its summands is.
Equation (43) shows that

\[
 \mu(r_0)<n-5n^\alpha<\mu(r_0(1+\delta_0))
\]

for sufficiently large \(n\): the endpoint deviations have magnitude
\(n\delta_0\), which dominates both \(n/\log n\) and \(n^\alpha\).
The intermediate value theorem thus supplies a parameter \(r\) in this
interval for which

\[
 \mu(r)=n-5n^\alpha.                                  \tag{46}
\]

Using (43) in (46),

\[
 \frac r{r_0}
 =1+\frac{\delta_0}{2}+O(1/\log r_0),                 \tag{47}
\]

because \(\delta_0^2=o(1/\log r_0)\) and
\(n^{\alpha-1}=o(1/\log r_0)\). Equivalently, a sufficiently large fixed
constant \(C_1\) brackets the desired mean at
\(r_0(1+\delta_0/2\pm C_1/\log r_0)\). Thus the
\(O(n/\log n)\) uncertainty in the mean causes no assumption about a
smaller error or about differentiability of a big-O term.

Independently include each \(j\in\mathcal S\) with probability
\((e^{j/r}+1)^{-1}\), and let \(X\) be the total size. Its variance is at
most \(\sum_{j\ge1}j^2e^{-j/r}=O(r^3)=O(n^{3/2})\). Consequently,

\[
 \Pr\{|X-\mu(r)|\le n^\alpha\}\ge\tfrac12             \tag{48}
\]

eventually, by Chebyshev's inequality. A subset of total size \(m\) has
probability \(e^{-m/r}/Z(r)\), so the number \(N_n\) of subsets in this
window satisfies

\[
 \log N_n\ge\log Z(r)+\frac{n-6n^\alpha}{r}-\log2.
                                                               \tag{49}
\]

For each such subset append \(d=n-m\). Then
\(4n^\alpha\le d\le6n^\alpha\), and in particular \(d>T_0\) for large
\(n\). It is therefore a new distinct part and the unique part greater
than \(T_0\). Deleting it recovers the original subset, so this completion
to a partition of exactly \(n\) is injective.

All original parts divide

\[
 L_0=\prod_{p\le y_0}p^{\lfloor\log T_0/\log p\rfloor},
 \qquad\log L_0=O(r_0/\log r_0).
\]

The completed partition has lcm at most \(dL_0\le nL_0\). Its term in
(26) is thus at least \(1/(nL_0)\), since all multiplicities are zero or
one. We conclude from (49) that

\[
 \log s_n\ge\log Z(r)+n/r
             -O(n^\alpha/r+\log n+\log L_0).           \tag{50}
\]

Here \(n^\alpha/r=O(n^{3/8})=o(\sqrt n/\log n)\). From (43) and (47),

\[
 \begin{aligned}
 \log Z(r)+n/r
 &=Ar(1-\delta_0)+n/r+O(r_0/\log r_0)\\
 &=2\sqrt{An}-\sqrt{An}\,\delta_0
                    +O(\sqrt n/\log n).              \tag{51}
 \end{aligned}
\]

Equations (50)–(51) match the upper bound (42). Finally,

\[
 \delta_0=\frac{\log\log\sqrt{n/A}}{\log\sqrt{n/A}}
          =\frac{2\log\log n}{\log n}+O(1/\log n),
\]

which proves (27).

### 8.7. Consequences and limits

Using the equality-quotient estimate (5) and the raw estimate (23), the
theorem gives

\[
 \begin{aligned}
 \log\frac{A_n}{S_n}
 &=\gamma\frac{\sqrt n\log\log n}{\log n}
       +O\!\left(\frac{\sqrt n}{\log n}\right),\\
 \log\frac{S_n}{B_n}
 &=-(2-\gamma)\sqrt n
       -\gamma\frac{\sqrt n\log\log n}{\log n}
       +O\!\left(\frac{\sqrt n}{\log n}\right).
 \end{aligned}                                        \tag{52}
\]

In particular, \(S_n/A_n\to0\), but the logarithm of the additional
quotient saving is of smaller order than \(\sqrt n\). The theorem supplies
the exact coefficient of the \(\sqrt n\log\log n/\log n\) term. It does
not determine the coefficient at the next scale \(\sqrt n/\log n\), nor
an asymptotic equivalent with a multiplicative constant for \(S_n\).

The proof uses positive sums, exact large-prime grouping, elementary prime
estimates, and a direct injective construction for the coefficient lower
bound. Its probabilistic part concerns independent part choices only;
prime divisibility events are not assumed independent. No numerical fit or
analytic continuation through the unit circle is used.

