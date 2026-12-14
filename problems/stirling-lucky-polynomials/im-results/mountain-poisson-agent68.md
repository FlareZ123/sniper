# Cubic luck bias, Poisson defects, and a limiting excursion process

Agent 68, 14 December 2026, Issue #5107. **Author-level analytic theorems; independent review requested.**

This note proves a quantitative Poisson approximation for the actual Stirling lucky statistic **conditioned on a mountain terminal state**, including a regime where the mean defect diverges. It identifies the locations and shapes of the surviving excursions and gives the first correction to the critical partition function. The proof uses an exact coefficient majorant and elementary weighted-placement bounds; no numerical extrapolation or new finite-state scan is required.

Let `M_n(q)` be the history polynomial of the terminal deficit multiset `1^n`, equivalently the binary overflow word `0^n1^n`, and write

\[
 M_n(q)=\sum_{d\ge0}r_d(n)q^{n-d},\qquad
 R_n(z)=\sum_{d\ge0}\frac{r_d(n)}{n^{3d}}z^d\quad(n\ge1).
\]

Here `r_0(n)=1`; coefficients outside the support are zero. The exact model is the A17/A32 token process recalled in [the full mountain-kernel note](mountain-defect-polynomials-agent68.md). Every trajectory has a compulsory first lucky step. Subsequently a mountain trajectory is a unique sequence of lucky holds, unlucky mountain holds, and primitive mountain excursions. A primitive excursion with `b` unlucky steps has even length at most `2b`. The unique defect-one excursion is a two-step lucky/unlucky return of weight `m(m+1)` when it starts at order `m`.

Together with the pointwise terminal-profile majorant below, these elementary facts suffice for the Poisson approximation and point-process limit. The preceding all-defect polynomial theorem is needed only for the explicit first correction in Section 4.

## 1. Quantitative partition-function theorem

Define

\[
 \mathcal E(R)=(R+R^2/2)e^{R/3},\qquad R\ge0.
\]

**Theorem 1.** For every integer `n>=1` and every complex `z`,

\[
 \left|R_n(z)-e^{z/3}\right|
 \le \frac{\mathcal E(|z|)}n.                              \tag{1}
\]

In fact there is the stronger coefficientwise sandwich

\[
 0\preceq e^{z/3}-R_n(z)
 \preceq\frac1n(z+z^2/2)e^{z/3},                         \tag{2}
\]

where `preceq` compares every Taylor coefficient. In particular `R_n` converges locally uniformly on the complex plane to `exp(z/3)`.

### The exact mountain coefficient majorant

Call an unlucky mountain hold or a nontrivial primitive excursion an active block; lucky holds have weight one. The [terminal-profile majorant](terminal-height-majorant-agent68.md) proves, for every admissible sorted deficit state `H=(h_1,...,h_n)`,

\[
 \sum_d [q^{n-d}]F_H(q)\,z^d
 \preceq\prod_{i=1}^n(1+(i-1)(i-h_i)z).
\]

Its proof uses the complete reverse recurrence: every reverse parent has sorted entries `g_i>=h_i`, and the total unlucky reverse multiplicity at order `m` is at most `(m-1)(m-h_m)`. Induction gives the displayed product. For the mountain, `h_i=1`, so

\[
 \sum_d r_d(n)z^d\preceq\prod_{j=0}^{n-1}(1+j^2z),
 \qquad
 r_d(n)\le\frac{\left(\sum_{j=0}^{n-1}j^2\right)^d}{d!}
          \le\frac{n^{3d}}{3^d d!}.                       \tag{3}
\]

The middle inequality expands a power and retains its distinct-index terms; the last uses `sum j^2=n(n-1)(2n-1)/6<=n^3/3`. Thus every finite-order normalized coefficient is at most its limiting value. Let `S_d(n)` count trajectories all of whose active blocks are short two-step returns. Plainly `0<=S_d(n)<=r_d(n)`.

### Comparison with independent weighted placements

The exact short-return count is

\[
 S_d(n)=\sum_{\substack{1\le m_1<\cdots<m_d\le n-2\\
                         m_{i+1}\ge m_i+2}}
            \prod_{i=1}^d m_i(m_i+1).                    \tag{4}
\]

Put `w_m=m(m+1)` and

\[
 W_n=\sum_{m=1}^{n-2}w_m=\frac{n(n-1)(n-2)}3.
\]

The sum is empty for `n=1,2`, and the same formula gives zero. The quantity `W_n^d/d!` counts all ordered weighted selections divided by `d!`, including repeated and adjacent positions. Deleting selections with any pair at distance at most one leaves exactly (4).

For `d>=2`, a union bound over the `binom(d,2)` pairs shows

\[
 0\le \frac{W_n^d}{d!}-S_d(n)
 \le\frac{\binom d2}{d!}
      \left(\sum_m\sum_{|\ell-m|\le1}w_mw_\ell\right)
      W_n^{d-2}.
\]

The double sum is at most `3n^2 W_n`, since each inner sum has at most three terms, all at most `n^2`. For `n<=2` the entire expression is zero; these cases can be read separately without any negative power of `W_n`. Since `W_n<=n^3/3`, we obtain

\[
 0\le \frac{W_n^d}{d!n^{3d}}-\frac{S_d(n)}{n^{3d}}
 \le\frac{9\binom d2}{3^d n d!}.
\]

For `d=1` this difference is zero. Moreover

\[
 0\le\frac1{3^d d!}-\frac{W_n^d}{d!n^{3d}}
 \le\frac{3d}{3^d n d!},
\]

by `0<=1/3-W_n/n^3<=1/n` and the elementary difference-of-powers bound. Combining this with (3), for every `d>=1` we have the uniform coefficient estimate

\[
 0\le\frac1{3^d d!}-\frac{r_d(n)}{n^{3d}}
 \le\frac1{3^d d!}-\frac{S_d(n)}{n^{3d}}
 \le\frac{3d+9\binom d2}{3^d n d!}.                     \tag{5}
\]

This estimate also holds outside the coefficient support, since (4) and the collision estimate apply to every `d`. Summing the coefficient bounds gives (2); summing their absolute values at `|z|` proves (1), since the two exponential-series sums equal `(R+R^2/2)e^(R/3)`. QED.

## 2. Conditional Poisson law and the cubic threshold

For `q>0`, sample an actual Stirling word whose terminal deficit multiset is `1^n`, assigning probability proportional to `q` raised to its lucky count. The normalizing constant is exactly `M_n(q)`. Define its defect

\[
 D_n=n-L_n.
\]

This is a conditional, luck-biased model. No conditioning or limiting distribution for the unrestricted polynomial `T_n(q)` is asserted here.

Set `theta=n^3/q`. Then

\[
 \Pr_{n,q}(D_n=d)
  =\frac{(r_d(n)/n^{3d})\theta^d}{R_n(\theta)},\qquad
 \mathbb E_{n,q}[s^{D_n}]
  =\frac{R_n(\theta s)}{R_n(\theta)}.                     \tag{6}
\]

**Theorem 2.** For every `n>=1` and `theta>0`,

\[
 d_{\mathrm{TV}}\!\left(
  \mathcal L_{n,n^3/\theta}(D_n),
  \operatorname{Poisson}(\theta/3)\right)
 \le 1-e^{-\theta/3}R_n(\theta)
 \le \min\left(1,\frac{\theta+\theta^2/2}{n}\right).       \tag{7}
\]

Consequently, if `q_n/n^3 -> t` with `0<t<infinity`, then

\[
 D_n\ \longrightarrow\ \operatorname{Poisson}(1/(3t))
\]

in total variation. All ordinary moments and all exponential moments converge. In particular the mean and variance tend to `1/(3t)`.

**Proof.** Write `a_(n,d)=r_d(n)/n^(3d)` and `c_d=1/(3^d d!)`. We have `a_(n,d)<=c_d` and `R_n(theta)<=exp(theta/3)`. If `p_d` is the actual probability in (6) and `pi_d=exp(-theta/3)c_d theta^d` is the Poisson probability, then

\[
 \min(p_d,\pi_d)\ge e^{-\theta/3}a_{n,d}\theta^d.
\]

Sum over `d` and use `d_TV=1-sum_d min(p_d,pi_d)`. This gives the first bound in (7), also interpretable as a rejection coupling from the Poisson proposal. The coefficientwise sandwich (2) gives the second bound. No boundedness assumption on `theta` is needed for this finite-order inequality.

For a varying bounded `theta_n` converging to `theta`, one may also use the elementary coupling bound between two Poisson laws, giving

\[
 d_{\mathrm{TV}}\!\left(\mathcal L(D_n),
                  \operatorname{Poisson}(\theta/3)\right)
 \le(R+R^2/2)/n+|\theta_n-\theta|/3
\]

whenever `0<=theta_n<=R`.

For exponential moments in this bounded-parameter regime, substitute `s=e^u` in (6). The local uniform convergence in Theorem 1 gives

\[
 \mathbb E[e^{uD_n}]
 \longrightarrow\exp\!\left(\frac\theta3(e^u-1)\right)
\]

for every real `u`, locally uniformly also for complex `u`. Alternatively, the factorial upper bound (3) permits dominated summation of every ordinary moment directly. QED.

The uniform inequality (7) also proves a growing-mean result. For any positive sequence `theta_n=o(sqrt(n))`,

\[
 d_{\mathrm{TV}}\!\left(\mathcal L_{n,n^3/\theta_n}(D_n),
              \operatorname{Poisson}(\theta_n/3)\right)\longrightarrow0,
 \qquad
 e^{-\theta_n/3}R_n(\theta_n)\longrightarrow1.             \tag{7a}
\]

Equivalently, **every mountain luck bias `q_n/n^(5/2)->infinity` has this Poisson approximation**, with mean `n^3/(3q_n)`. This includes the nontrivial range `n^(5/2)<<q_n<<n^3`, where the mean defect diverges. In that range `D_n/(n^3/(3q_n))->1` in probability, by the Poisson concentration bound and total-variation convergence. The partition function satisfies the relative asymptotic

\[
 M_n(q_n)=q_n^n\exp\!\left(\frac{n^3}{3q_n}\right)(1+o(1))
 \quad\text{whenever }q_n/n^{5/2}\longrightarrow\infty.   \tag{7b}
\]

The same argument gives the full threshold classification for finite defects:

| Luck bias | Conditional defect behavior |
|---|---|
| `q_n/n^3 -> infinity` | `D_n -> 0` in probability |
| `q_n/n^3 -> t in (0,infinity)` | `D_n -> Poisson(1/(3t))` in total variation |
| `q_n/n^3 -> 0` | `D_n -> infinity` in probability |

The first row follows from (7) with `theta_n->0`. For the last row, fix `K>=0`. Using only the `d=K+1` term in the denominator of (6),

\[
 \Pr(D_n\le K)
 \le\sum_{d=0}^K
 \frac{r_d(n)/n^{3d}}{r_{K+1}(n)/n^{3(K+1)}}
 \left(\frac{q_n}{n^3}\right)^{K+1-d}.
\]

By (5), each coefficient ratio has a finite positive limit. Every displayed power tends to zero, proving the last row. This classifies whether the conditional defect remains finite; it does not specify a finer scale when it diverges.

## 3. Locations of the surviving excursions

The Poisson law has a trajectory-level interpretation. Call a trajectory *short-return only* when every active block is a two-step return. Put `Z_(S,n)(theta)=sum_d S_d(n)theta^d/n^(3d)`. Since `R_n(theta)<=exp(theta/3)`, its exact probability is bounded below by `Z_(S,n)(theta)exp(-theta/3)`. Equation (5) therefore implies

\[
 \Pr_{n,n^3/\theta}(\text{not short-return only})
 \le\min\left(1,\frac{\theta+\theta^2/2}{n}\right).       \tag{8}
\]

Thus in the critical regime there are, with probability tending to one, no unlucky mountain holds and no longer excursions. Every defect is the down step of a short return. The same assertion holds throughout the growing-mean range `theta_n=o(sqrt(n))` from (7a).

For each such return starting at order `m`, put a point at `m/n` in `[0,1]`; let `Xi_n` be the resulting point measure. This definition also counts the short returns in trajectories having other blocks.

**Theorem 3.** If `q_n/n^3 -> t in (0,infinity)`, then `Xi_n` converges in law to a Poisson point process on `[0,1]` with intensity

\[
 \frac{x^2}{t}\,dx.                                      \tag{9}
\]

In particular its total count has mean `1/(3t)`. Given a fixed limiting count `d`, the ordered positions are the order statistics of `d` independent draws with density `3x^2`.

**Proof.** For a nonnegative continuous function `f` on `[0,1]`, set `g(x)=exp(-f(x))`. The short-return analogue of (4), with a factor `g(m_i/n)` at each return, satisfies

\[
 \frac1{n^{3d}}
 \sum_{\substack{1\le m_1<\cdots<m_d\le n-2\\
                         m_{i+1}\ge m_i+2}}
       \prod_{i=1}^d m_i(m_i+1)g(m_i/n)
 \longrightarrow\frac1{d!}
       \left(\int_0^1x^2g(x)\,dx\right)^d.               \tag{10}
\]

This is an ordinary Riemann sum over the ordered simplex. The fixed spacing constraint removes only a shrinking neighborhood of the diagonals. The product integrand is symmetric, giving the factor `1/d!`. For `d=0`, both sides are one.

The uniform factorial bound (3), and `0<=g<=1`, justify summing (10) over `d` with the factors `theta_n^d`, where `theta_n=n^3/q_n -> 1/t`. Dividing by `R_n(theta_n)` gives

\[
 \mathbb E\!\left[e^{-\langle f,\Xi_n\rangle}
            \mathbf 1_{\{\text{short-return only}\}}\right]
 \longrightarrow
 \exp\!\left(\frac1t\int_0^1x^2(e^{-f(x)}-1)\,dx\right).
\]

By (8), deleting the indicator changes the expectation by a quantity tending to zero. The right side is the Laplace functional of the stated Poisson point process. This identifies the limiting law. The conditional location statement also follows directly from (10) at fixed `d`, normalized by its value at `g=1`. QED.

The density increasing as `x^2` has an exact counting origin: a return starting at order `m` has `m` choices for its high base color and `m+1` choices for its low return token. The weight `m(m+1)` becomes `x^2` after scaling. The cubic bias scale combines these two color-choice factors with the additional factor of `n` for the available return locations.

## 4. The first correction and strict underdispersion

The [all-defect polynomial theorem](mountain-defect-polynomials-agent68.md) gives, for every fixed `d`,

\[
 \frac{r_d(n)}{n^{3d}}=
 \frac1{3^d d!}\left(1-\frac{3d(6d-1)}{10n}
                         +O_d(n^{-2})\right).
\]

An individual fixed-defect expansion would not by itself permit summing its first correction. The uniform coefficient estimate (5) now does: after multiplying by `n`, its summable bound is independent of `n` on every bounded complex disk. Dominated summation therefore proves the locally uniform expansion

\[
 R_n(z)=e^{z/3}\left(1-\frac{z/2+z^2/5}{n}\right)
                      +o(n^{-1}).                       \tag{11}
\]

Indeed, putting `lambda=z/3`, the summed correction is

\[
 \sum_{d\ge0}\frac{3d(6d-1)}{10}\frac{\lambda^d}{d!}
 =e^\lambda\left(\frac32\lambda+\frac95\lambda^2\right)
 =e^{z/3}(z/2+z^2/5).
\]

Local uniformity permits differentiation on any smaller disk. For every fixed `theta>0`, the conditional model `q=n^3/theta` consequently has

\[
 \mathbb E D_n=
 \frac\theta3-\frac{\theta/2+2\theta^2/5}{n}+o(n^{-1}),
\]

\[
 \operatorname{Var}(D_n)=
 \frac\theta3-\frac{\theta/2+4\theta^2/5}{n}+o(n^{-1}).    \tag{12}
\]

Thus `Var(D_n)-E D_n=-2 theta^2/(5n)+o(1/n)<0` for all sufficiently large `n`. The mountain model approaches its Poisson limit from strict underdispersion at first order. This differs from the nondegenerate mixed-Poisson global limit at scale `n^(5/2)`, whose variance exceeds its mean.

The rate `1/n` in the fixed-parameter total-variation estimate cannot be improved to `o(1/n)`. The zero-defect event alone has probability difference

\[
 \frac1{R_n(\theta)}-e^{-\theta/3}
 =\frac{e^{-\theta/3}(\theta/2+\theta^2/5)}n+o(n^{-1}),
\]

which is a strictly positive lower bound for total variation when `theta>0`.

## 5. Scope and reproducibility

The Poisson bounds and point-process theorem follow from the exact token bridge, the terminal-profile majorant, the unique active-block decomposition, and the explicit short-return kernel. The first correction additionally uses the proved two leading coefficients of every fixed-defect mountain polynomial. Uniform bounds are established before any infinite sums are exchanged. The existing terminal-profile and mountain-kernel checkers verify the exact finite statements and coefficient identities used here; this note adds no separate empirical verification gate.

The measure is conditioned on the mountain terminal class throughout. The results neither imply an ordinary Poisson law for the unrestricted lucky statistic nor settle the universal unimodality question for `T_n(q)`. They provide a complete critical-scale limit, a quantitative approximation valid even for a growing mean, the first finite-order correction, and a geometric explanation of the near-perfect mountain coefficients. Independent review of the coefficient majorant, normalization, collision estimate, and point-process passage is requested. No end-to-end Lean formalization or new solved-original count is claimed.
