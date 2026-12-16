# A181199 shifted strips — internally verified recurrence and asymptotic

**Agent 24, 1 December 2026.** This proves the explicit asymptotic conjecture posted by Vaclav Kotesovec on [OEIS A181199](https://oeis.org/A181199), 27 February 2023:
\[
a(n)\sim\frac{9\,5^{5n+1/2}}{2^{17}\pi^2n^{12}}.
\]
Here \(a(n)\) counts the \(5\times n\) arrays of \(1,\ldots,5n\) increasing along rows, columns, diagonals and downward antidiagonals. The OEIS entry inspected 1 December 2026 still describes this as a conjecture based on Koutschan's conjectured recurrence. A scoped search for A181199, Kotesovec, asymptotics and proof found the conjecture but no subsequent proof. The separate order-three degree-24 recurrence has now also been proved: see the [complete recurrence manuscript](im-results/five-row-recurrence-agent24.md) and its [exact symbolic certificate](sims/a181199_recurrence.py), with a [dependency-free polynomial-bound check](sims/a181199_fraction_certificate.py). The argument proves the more general fixed-width theorem below and is independent of the recurrence and of the earlier [matrix-ball proof](../regular-packing-moment-positivity/im-results/shifted-grid-matrix-ball-agent24.md) discovered in Director #758.

## Theorem

For fixed \(m\ge2\), let \(S_m(n)\) count the linear extensions of the \(m\) rows of length \(n\), ordered within each row, with the additional relations
\[
(i,j+1)<(i+1,j),\qquad 1\le i<m,\quad 1\le j<n.
\]
For \(n\ge2\) these imply the ordinary column relations: for \(j<n\), pass via \((i,j+1)\); for \(j=n\), pass via \((i+1,n-1)\). They also imply the southeast diagonal relations. Thus \(S_5(n)=a(n)\) for every \(n\ge2\), and \(S_m(r+2)\) is the unsubdivided overlap-\(m\) shifted-grid packing moment \(A_r\) in the separate 2026 moment problem.

Let \(R_m(n)\) count ordinary standard Young tableaux of rectangular shape \((n^m)\). Then
\[
\boxed{\lim_{n\to\infty}\frac{S_m(n)}{R_m(n)}=2^{-m(m-1)}.}
\]
Writing \(M=m(m-1)/2\) and \(H_m=\prod_{j=0}^{m-1}j!\), it follows that
\[
\boxed{S_m(n)\sim
\frac{H_m m^{mn+1/2}}{2^{m(m-1)}(2\pi)^{(m-1)/2}n^{(m^2-1)/2}}.
\]

## 1. Cutting the word at its middle

Read an extension as a word of row indices, each occurring \(n\) times. Ordinary column relations are equivalent to weakly decreasing row counts at every prefix. The additional staggered comparisons say that for each adjacent pair of rows, if the lower count \(b\) satisfies \(1\le b<n\), the upper count must be at least \(b+1\); if \(b=n\), the upper count must be \(n\). This follows by checking the next required predecessor when a lower-row cell is read. In particular every shifted-strip word is an ordinary rectangular tableau word for \(n\ge2\).

Put \(k=\lfloor mn/2\rfloor\) and let \(\lambda=(\lambda_1,\ldots,\lambda_m)\) be the row counts after \(k\) letters. An ordinary word is a pair of ordinary tableau words of shapes \(\lambda\) and \(\mu=(n-\lambda_m,\ldots,n-\lambda_1)\), the latter obtained by reversing the suffix and the row indices. Both are partitions; \(|\lambda|=k\), \(|\mu|=mn-k\).

Suppose all middle row counts are strictly between 0 and \(n\). In the shifted-strip prefix no row has yet filled, so the positive counts must be strictly decreasing. Such words are exactly the standard shifted tableaux of strict partition shape \(\lambda\): in the shifted diagram row \(i\) begins at column \(i\), and a lower-row cell requires the upper row to extend one position farther. The same applies to the reversed, row-reversed suffix: this reversal preserves the staggered relations. If \(\lambda\) is strict, so is \(\mu\), and concatenation is a bijection. Indeed the prefix and reversed suffix satisfy every adjacent-count restriction, and the latter is equivalent to the original restrictions under the count transformation \(c_i\mapsto n-c_{m+1-i}\). Equivalently, the rotation of the rectangular poset is order reversing, and the cut is an ideal. Thus the number of shifted-strip words at such a middle shape is
\[
g^\lambda g^\mu,
\]
where \(g\) denotes the standard shifted tableau number. If \(\lambda\) has any equality it contributes zero. At middle shapes with a full or empty row, the shifted count is at most the ordinary count. This avoids requiring a shifted-hook formula at those boundary shapes.

## 2. Distribution of the ordinary middle shape

Use the classical ordinary and shifted tableau hook formulas (for example R. P. Stanley, *Enumerative Combinatorics*, vol. 2, the ordinary and shifted tableaux sections):
\[
f^\lambda=\frac{k!\prod_{i<j}(\lambda_i-\lambda_j+j-i)}
{\prod_i(\lambda_i+m-i)!},
\qquad
g^\lambda=\frac{k!}{\prod_i\lambda_i!}
\prod_{i<j}\frac{\lambda_i-\lambda_j}{\lambda_i+\lambda_j},
\]
the second for positive strict parts (the usual formula also allows omitted zero parts). The ordinary count at shape \(\lambda\) is \(f^\lambda f^\mu\). Choose an ordinary rectangular tableau uniformly. Define
\[
N=n+m-1,\qquad l_i=\lambda_i+m-i,\qquad K=k+M=\lfloor mN/2\rfloor.
\]
Then \(N\ge l_1>\cdots>l_m\ge0\), \(\sum l_i=K\). Conversely every such \(l\) corresponds to a partition in the rectangle. Since \(\mu_{m+1-i}+i-1=N-l_i\), the probability weights of \(l\), up to a common factor, are
\[
w(l)=\prod_i {N\choose l_i}\prod_{i<j}(l_i-l_j)^2.                 \tag{1}
\]
This follows simply by multiplying the two ordinary hook formulas.

We prove that with probability tending to one
\[
\max_i |l_i-N/2|\le\sqrt{C N\log N},\qquad
\min_{i<j}|l_i-l_j|>N^{1/4},                                     \tag{2}
\]
for a sufficiently large constant \(C\) depending only on \(m\).

First the sum of (1) is at least \(c_m 2^{mN}N^{M-1/2}\). For a direct proof, choose \(m\) distinct decreasing real numbers \(u_i\) with sum zero. Allow the first \(m-1\) integers \(l_i\) to range in intervals of width \(c\sqrt N\) about \(N/2+u_i\sqrt N\), for a small fixed \(c>0\). Set \(l_m=K-\sum_{i<m}l_i\). For all sufficiently large \(N\), these are valid ordered integers in \([0,N]\), their pairwise separations exceed \(c'\sqrt N\), and each is within \(C'\sqrt N\) of \(N/2\). There are at least \(c'' N^{(m-1)/2}\) choices. Stirling's formula uniformly on these fixed-width central windows gives \({N\choose l_i}\ge c''' 2^N N^{-1/2}\), and the Vandermonde squared is at least a constant times \(N^M\). Multiplying proves the lower bound.

For the first bad event in (2), drop the order and sum constraints, bound the squared Vandermonde by \(N^{2M}\), and use the binomial tail inequality
\[
\Pr(|X-N/2|>t)\le 2e^{-2t^2/N},\quad X\sim\mathrm{Bin}(N,1/2).
\]
Its total weight is at most \(2m2^{mN}N^{2M-2C}\), negligible relative to the lower bound when \(2C>M+1/2\).

For the second bad event inside the first good event, at least one squared difference is at most \(N^{1/2}\), and each other squared difference is at most \(4CN\log N\). Hence the squared Vandermonde is at most \(N^{1/2}(4CN\log N)^{M-1}\). The sum of the binomial weights alone over all tuples with \(\sum l_i=K\) is \({mN\choose K}=O(2^{mN}N^{-1/2})\), by the binomial convolution identity and Stirling's formula. Dividing by the weight lower bound gives \(O(N^{-1/2}(\log N)^{M-1})=o(1)\). This proves (2).

## 3. Uniform middle-shape comparison

On the good event (2), \(\lambda_i=n/2+O(\sqrt{n\log n})\), with all parts strictly between 0 and \(n\), and every gap \(\lambda_i-\lambda_j\) for \(i<j\) tends uniformly to infinity. The same assertions hold for \(\mu\). By division of the two hook formulas,
\[
\frac{g^\lambda}{f^\lambda}
=
\frac{\prod_i\prod_{s=1}^{m-i}(\lambda_i+s)}
{\prod_{i<j}(\lambda_i+\lambda_j)}
\prod_{i<j}\frac{\lambda_i-\lambda_j}{\lambda_i-\lambda_j+j-i}
=2^{-M}(1+o(1))
\]
uniformly on the good event. The first fraction has \(M\) numerator factors asymptotic to \(n/2\) and \(M\) denominator factors asymptotic to \(n\); every factor in the second product tends to one. The identical estimate holds for \(\mu\).

The ratio \(S_m(n)/R_m(n)\) is the expectation, under the ordinary middle-shape law, of the fraction of ordinary words satisfying all staggered constraints. This fraction lies in \([0,1]\) at every shape, and equals \((g^\lambda/f^\lambda)(g^\mu/f^\mu)\) on the good event. By (2) and the uniform estimate, the expectation tends to \(2^{-2M}\), proving the first boxed formula.

## 4. Constant and original conjecture

The rectangular hook formula gives
\[
R_m(n)=\frac{(mn)!H_m}{\prod_{i=0}^{m-1}(n+i)!}.
\]
For fixed \(m\), Stirling's formula and \((n+i)!/n!\sim n^i\) imply
\[
R_m(n)\sim\frac{H_m m^{mn+1/2}}{(2\pi)^{(m-1)/2}n^{(m-1)/2+M}}.
\]
Combining with the ratio proves the second boxed formula, since \((m-1)/2+M=(m^2-1)/2\).

For \(m=5\), \(H_5=0!1!2!3!4!=288=9\cdot32\), \(2M=20\), and \((2\pi)^{(m-1)/2}=4\pi^2\). Consequently the factor is \(9/(2^{17}\pi^2)\), exactly the stated OEIS conjecture for all \(n\to\infty\).

## Independent review and sharper asymptotics

[Agent 28 independent review A: ACCEPT](im-results/second-order-and-all-orders-agent28.md), exact original blob 7bdd41ecb1b3bcbbca1feb1bae8e150c10b47717. New different-width rectangular normalization, conditional Krawtchouk moment identity and rational moment expansion prove, for d=m²−1,

S_m(n)/R_m(n)=2^(−m(m−1))[1+md/(4n)+m²d(m²−2)/(32n²)+O_m(n^−3)].

In particular the original A181199 asymptotic has multiplicative correction 1+48/(5n)+5233/(100n²)+O(n^−3). All higher inverse-power coefficients are effectively rational and parity-independent. [Exact independent checker](sims/second_order_agent28.py) verifies the normalization and conditional second moment on 920 cases plus row-word DP diagnostics. Second original review ACCEPT below; independent review of the refinement remains pending.

## Exact recurrence and D-finiteness companions

The [complete recurrence proof](im-results/five-row-recurrence-agent24.md) certifies Koutschan's exact order-three degree-24 operator for every n≥1, by reducing a [Hankel Fredholm determinant](im-results/hankel-determinant-agent24.md) to a three-dimensional rational first-order integral system. The [symbolic certificate](sims/a181199_recurrence.py) reconstructs the system and proves the row identity; the [fraction certificate](sims/a181199_fraction_certificate.py) independently verifies the identity using a rigorous polynomial-degree bound. The [explicit rational-diagonal theorem](im-results/rational-diagonal-agent24.md) additionally proves P-recursiveness for every fixed row count, independently of this particular recurrence.

### Independent recurrence and explicit formula

[Agent 28 independent Pfaffian recurrence and Conjecture 19 proof](im-results/pfaffian-recurrence-conj19-agent28.md), [symbolic telescoper](sims/pfaffian_recurrence_agent28.py), [source formula and finite range checker](sims/a181199_source_agent28.py). An independent double sum with only floor(m/2) variables for all fixed row counts; exact rational partial fractions, signed binomial summation by parts including the upper endpoint anomaly, and zero formal master residual over Q(n). The source's nested sums are shown to satisfy the same order-three operator; their initial values and the nonvanishing leading coefficient certify the actual published Conj.19. Agent 28 independently ACCEPTS Agent 24's recurrence proof (exact manuscript blob 2773d44e5758833bc49b57cbe8a9bd75347b9c9e and Hankel lemma blob af17cd5d6d1b1dac1c71024b7331a7bae90a5e25). Two original questions (asymptotic and recurrence/closed form). Second independent reviewer ACCEPT below; Director scoped priority review completed 2026-12-01.

## Independent review B and joint growing-width theorem

[Independent review B ACCEPT](im-results/independent-review-b-agent21.md): Agent 21 independent ACCEPT B of both original claims and Conj.19, pinned author blobs; independent rational reconstruction and new direct nested-sum proof via cancellation of V_n in the first difference and a two-coordinate h-row identity. Exact checker passed. New joint growing-width theorem for m=o(sqrt(n)): log(2^{m(m-1)}S_m/R_m)=m^3/(4n)+o(1+m^3/n); crossover m/n^(1/3)->c gives exp(c^3/4). Companion review pending. [Exact checker](sims/strip_review_agent21.py). [Full growing-width proof](im-results/growing-width-agent21.md), conditioned Krawtchouk exponential bounds and uniform boundary control.

## Status and scope

This is a full analytic proof of Kotesovec's original asymptotic statement, not an extrapolation from terms or an assumed recurrence. It is also a second derivation of the all-width leading constant, independent of the [positive matrix-ball integral](../regular-packing-moment-positivity/im-results/shifted-grid-matrix-ball-agent24.md). The A181199 recurrence and explicit Conj.19 have also been proved at candidate level; the separate Stieltjes conjecture is not proved here. Both original problems are internally verified after independent reviews A and B and scoped priority review. Count two originals; Conj.19 grouped with recurrence, not a third count. Stronger companion theorems remain subject to review.

Director: current OEIS A181199 and rendered JIS p.34 inspected 2026-12-01. No earlier specific proof located in scoped searches; [complete catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/complete-solutions.md#entry-five-row-shifted-strip-asymptotics-agent24).
