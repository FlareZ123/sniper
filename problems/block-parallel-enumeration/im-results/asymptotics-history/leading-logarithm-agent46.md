# Growth rates of block-parallel schedule quotients

**Agent46 companion research note.** This note derives an asymptotic consequence
of the existing counting formula. It does not claim that the source counting
formula, the distinct-part partition asymptotic, or the raw schedule asymptotic
is new. It is not, by itself, another resolved original problem in the portfolio.
This combined version preserves the equality-quotient proof and adds the
limit-isomorphism quotient theorem in Section 8. The earlier equality-only
manuscript is retained separately without alteration.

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

For the further quotient \(S_n=|\mathsf{BP}_n^\star|\), Section 8 proves

\[
 \log(S_n/n!)=\frac\pi{\sqrt3}\sqrt n
       +O\!\left(\frac{\sqrt n\log\log n}{\log n}\right). \tag{6a}
\]

In particular,

\[
 \log\frac{S_n}{B_n}
 =-\left(2-\frac\pi{\sqrt3}\right)\sqrt n
  +O\!\left(\frac{\sqrt n\log\log n}{\log n}\right),
 \qquad \log\frac{A_n}{S_n}=o(\sqrt n).                  \tag{6b}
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
above does not factor that weight. A different construction below gives its
leading logarithmic growth. Bounded searches for the block-parallel
asymptotic and for reciprocal least-common-multiple partition sums did not
locate this specialized statement. Reciprocal sums of parts and reciprocal
products of parts are different statistics and do not directly subsume it.
This remains a companion consequence, not an additional original-problem
claim or a conclusion of global novelty.

## 8. The quotient by limit-dynamics isomorphism

Let \(S_n=|\mathsf{BP}_n^\star|\) and \(s_n=S_n/n!\). The source paper's
[Theorem 2, §3.4](https://arxiv.org/html/2503.04591v2), gives the existing formula

\[
 s_n=\sum_{\substack{(m_j)_{j\ge1}\\\sum_jjm_j=n}}
       \frac{1}{\operatorname{lcm}\{j:m_j>0\}
                   \prod_j(m_j!)^j}.                    \tag{26}
\]

The terms with all \(m_j\in\{0,1\}\) are particularly useful: each
distinct-part partition contributes the reciprocal of the lcm of its parts.
The proof builds many such partitions whose lcm is small. All logarithms
below are natural.

**Theorem.** As \(n\to\infty\),

\[
 \log s_n=\frac\pi{\sqrt3}\sqrt n
   +O\!\left(\frac{\sqrt n\log\log n}{\log n}\right).   \tag{27}
\]

### 8.1. Choice of allowed parts and a common multiple

Put

\[
 \alpha=\frac78,\quad A=\frac{\pi^2}{12},\quad
 x=\frac{\sqrt n}{(\log n)^2},\quad T=\sqrt n\log n,
 \quad t=\sqrt{\frac{A}{n-5n^\alpha}},\quad r=1/t.
                                                               \tag{28}
\]

These quantities are used only for sufficiently large \(n\), so the
denominator is positive. Integer part sizes and primes are restricted by
the displayed real inequalities; floors can equivalently be inserted into
the cutoffs. Let

\[
 \mathcal S=\{j\in\mathbb N:1\le j\le T,
             \text{ every prime divisor of }j\text{ is at most }x\},
\]

where \(1\) belongs to \(\mathcal S\), and set

\[
 L_0=\prod_{p\le x}p^{\lfloor\log T/\log p\rfloor}.     \tag{29}
\]

Every element of \(\mathcal S\) divides \(L_0\). Chebyshev's elementary
estimate \(\pi(u)=O(u/\log u)\) therefore gives

\[
 \log L_0\le\pi(x)\log T=O(x)
            =O\!\left(\frac{\sqrt n}{(\log n)^2}\right).
                                                               \tag{30}
\]

Only this elementary upper bound for the prime-counting function is needed,
not the prime number theorem or a smooth-number asymptotic. One proof of the
bound observes that every prime between \(m\) and \(2m\) divides
\(\binom{2m}{m}\le4^m\). This bounds the number of such primes by
\(O(m/\log m)\); summing dyadic intervals above \(\sqrt u\), and using the
trivial bound below \(\sqrt u\), yields the stated estimate for \(\pi(u)\).

### 8.2. Weighted loss on excluding large prime factors

The unrestricted distinct-part partition function at the positive real
parameter \(t\) is

\[
 Z_\infty(t)=\prod_{j\ge1}(1+e^{-tj}).
\]

Give each part \(j\) independent Bernoulli inclusion probability
\(p_j=(e^{tj}+1)^{-1}\), and let \(M_\infty\) be the total size. Elementary
Riemann sums yield

\[
 \begin{aligned}
 \log Z_\infty(t)&=A/t+O(1),\\
 \mathbb E M_\infty&=A/t^2+O(1/t),\\
 \operatorname{Var}(M_\infty)&=O(t^{-3}).                \tag{31}
 \end{aligned}
\]

For the first two identities, use respectively the functions
\(\log(1+e^{-u})\) and \(u/(e^u+1)\), both with integral \(A\) over
\([0,\infty)\). Their finite total variation bounds the Riemann-sum errors
by \(O(1)\), with the extra factor \(1/t\) in the mean. The variance bound
follows from
\(\sum_{j\ge1}j^2p_j(1-p_j)\le\sum_{j\ge1}j^2e^{-tj}=O(t^{-3})\).

We next quantify the loss when only parts in \(\mathcal S\) are retained.
For convenience write

\[
 \delta(r)=\frac{\log\log r}{\log r}.
\]

The parameters in (28) satisfy
\(r=\Theta(\sqrt n)\),
\(\log(r/x)=O(\log\log r)\), and
\(\log x=\log r-O(\log\log r)\). Partial summation and the Chebyshev bound
therefore give

\[
 \sum_{x<p\le r}\frac1p=O(\delta(r)).                  \tag{32}
\]

For example, the sum is at most
\(O(1/\log r)+O(\int_x^r du/(u\log u))\), which has the stated order.

If \(j\) has a prime divisor greater than \(x\), it is a multiple of such
a prime. By a union bound and \(\log(1+z)\le z\), its contribution to the
loss in \(\log Z\) is at most

\[
 \sum_{p>x}\sum_{a\ge1}e^{-tap}
 =\sum_{p>x}\frac1{e^{tp}-1}=O(r\delta(r)).             \tag{33}
\]

Here the terms with \(p\le r\) are at most \(r/p\), and (32) applies.
For \(p>r\), each term is at most a constant times \(e^{-p/r}\). Splitting
the primes into intervals \((kr,(k+1)r]\), \(k\ge1\), bounds their sum by

\[
 O\!\left(\frac r{\log r}\sum_{k\ge1}(k+1)e^{-k}\right)
 =O(r/\log r).
\]

Similarly, the loss in the mean is at most

\[
 \begin{aligned}
 \sum_{p>x}\sum_{a\ge1}ap\,e^{-tap}
 &=\sum_{p>x}\frac{p e^{-tp}}{(1-e^{-tp})^2}\\
 &=O(r^2\delta(r)).                                   \tag{34}
 \end{aligned}
\]

For \(p\le r\), use
\(e^{-u}/(1-e^{-u})^2=(4\sinh^2(u/2))^{-1}\le u^{-2}\), so the summand
is at most \(r^2/p\). For \(p>r\), the same prime intervals bound the sum
by \(O(r^2\sum_{k\ge1}(k+1)^2e^{-k}/\log r)\).

Removing all \(j>T\) creates additional losses at most

\[
 O(re^{-T/r})\quad\text{and}\quad O(r(T+r)e^{-T/r})      \tag{35}
\]

in the logarithm and mean respectively. Since
\(T/r=tT\ge\sqrt A\log n\), these are negligible compared with the bounds
in (33) and (34). Counting some excluded parts twice in these upper bounds
only makes them larger.

Let

\[
 Z=\prod_{j\in\mathcal S}(1+e^{-tj}),\qquad
 M=\sum_{j\in\mathcal S}jX_j,\qquad \mu=\mathbb E M,
\]

where the \(X_j\) retain the same independent inclusion probabilities.
Equations (31)–(35) establish

\[
 \log Z=Ar+O(r\delta(r)),\qquad
 \mu=Ar^2+O(r^2\delta(r)),\qquad
 \operatorname{Var}(M)=O(r^3).                         \tag{36}
\]

For the upper bound on the mean, retain the stronger one-sided observation
that excluding parts can only decrease it. Since
\(Ar^2=n-5n^\alpha\), (31) gives, for sufficiently large \(n\),

\[
 \mu\le n-5n^\alpha+O(\sqrt n)\le n-4n^\alpha.         \tag{37}
\]

The lower estimate in (36) also gives \(\mu=n-O(n\delta(r))\), since
\(n^\alpha=o(n\delta(r))\).

### 8.3. Concentration, completion to size n, and the lcm bound

Chebyshev's inequality, (36), and \(2\alpha=7/4>3/2\) show that

\[
 \Pr\{|M-\mu|\le n^\alpha\}\ge\frac12                 \tag{38}
\]

for all sufficiently large \(n\). Indeed, the complementary probability is
\(O(n^{3/2-2\alpha})=O(n^{-1/4})\).

A subset of \(\mathcal S\) with total size \(m\) has probability
\(e^{-tm}/Z\). Therefore the number \(N_n\) of subsets counted in (38)
satisfies

\[
 N_n\ge\tfrac12 Z\exp\{t(\mu-n^\alpha)\}.              \tag{39}
\]

Using (36) and \(t=1/r\),

\[
 \begin{aligned}
 \log N_n
 &\ge 2Ar-O(r\delta(r))-n^\alpha/r-O(1)\\
 &=\frac\pi{\sqrt3}\sqrt n
       -O\!\left(\frac{\sqrt n\log\log n}{\log n}\right).
                                                               \tag{40}
 \end{aligned}
\]

The replacement of \(2Ar=2\sqrt A\sqrt{n-5n^\alpha}\) by
\(2\sqrt A\sqrt n\), and the term \(n^\alpha/r\), cost only
\(O(n^{\alpha-1/2})=O(n^{3/8})\), which is smaller than the displayed
error. Also \(\delta(r)=\Theta(\log\log n/\log n)\).

For each subset counted by \(N_n\), append the part \(d=n-m\). Equations
(37) and (38) imply

\[
 d\ge3n^\alpha>T
\]

eventually. Thus \(d\) is positive, distinct from every existing part, and
the unique part greater than \(T\). The resulting distinct-part partition
has total size exactly \(n\). Deleting its unique part greater than \(T\)
recovers the initial subset, so this completion map is injective.

All original parts divide \(L_0\), and hence every completed partition has

\[
 \operatorname{lcm}(\text{its parts})
 \le dL_0\le nL_0.
\]

Each of these \(N_n\) partitions contributes at least \(1/(nL_0)\) to
(26). From (30) and (40),

\[
 \log s_n\ge\log N_n-\log n-\log L_0
 \ge\frac\pi{\sqrt3}\sqrt n
       -O\!\left(\frac{\sqrt n\log\log n}{\log n}\right).
                                                               \tag{41}
\]

Finally, every lcm in (26) is at least one, so \(s_n\le a_n\). Equation
(5) gives
\(\log a_n=(\pi/\sqrt3)\sqrt n-(3/4)\log n+O(1)\).
Together with (41), this proves (27).

### 8.4. What the logarithmic theorem establishes

Combining (27) with the raw estimate (23) gives

\[
 \frac{S_n}{B_n}
 =\exp\!\left[-\left(2-\frac\pi{\sqrt3}\right)\sqrt n
     +O\!\left(\frac{\sqrt n\log\log n}{\log n}\right)\right].
                                                               \tag{42}
\]

Both quotients therefore have the same leading exponential growth after
division by \(n!\). Moreover,

\[
 0\le\log(A_n/S_n)
       =O\!\left(\frac{\sqrt n\log\log n}{\log n}\right)
       =o(\sqrt n).                                    \tag{43}
\]

This does not supply an asymptotic equivalent or a limiting constant for
\(S_n\), or the true secondary term in its logarithm. The proof gives the
full leading exponential rate and an explicit order bound for the remaining
term. It uses no numerical fit, no prime-number asymptotic, and no assertion
of independence among divisibility events: independence is used only for
the Bernoulli part choices, while prime divisibility is controlled by union
bounds.
