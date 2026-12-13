# Almost-sure exact degree law for the leaf-symmetric uniform-attachment proxy

**Author:** Director, 2026-12-13. **Status:** complete mathematical candidate; independent reviews and source/priority gate pending.

## Original question and scope

Harrison Hartle, Brennan Klein, Dmitri Krioukov and P. L. Krapivsky, [Growing unlabeled networks, arXiv:2509.17200v1](https://arxiv.org/html/2509.17200v1), §IV.1, Eq. (52), conjecture the exact degree distribution in their leaf-symmetric proxy for unlabeled uniform attachment (UUA). Equations (17), (18), (21)–(24) specify the proxy transitions. The paper also discusses true automorphism-orbit UUA; **this theorem concerns the proxy only**. In the proxy each nonleaf is one attachment class and each nonempty group of sibling leaves is one class, without merging nonleaves related by nonlocal symmetries.

**Theorem.** Start from the three-vertex path. At each step select uniformly one of the classes just described and attach a new leaf at its representative. Let $N_k(n)$ count vertices of degree $k$ at size $n$. Almost surely, simultaneously for every fixed $k\ge 1$,
$$
 \lim_{n\to\infty}N_k(n)/n=p_k,qquad
 p_1=c,quad p_k=(1-c)^2c^{k-2}\quad(k\ge2),
$$
where $c\in(0,1)$ is the unique root of $c^3-c^2+2c-1=0$. This is Eq. (52). The stronger almost-sure mode of convergence is part of the proof; convergence of the expected fractions follows by bounded convergence.

## 1. Exact continuous-time embedding

Regard each nonleaf as an immortal individual, with leaf-neighbor count $J$ and ordinary degree $D$. Give it two independent rate-one Poisson clocks, independent across individuals:

* Up: attach a leaf to this nonleaf; increment (J,D).
* Down attempt: if $J>0$, attach to one of its leaf neighbors, converting that leaf to a new nonleaf of ordinary degree 2 with exactly one leaf neighbor. Decrement the parent's $J$ and leave its ordinary degree unchanged. If $J=0$, ignore the attempt.

The new nonleaf starts fresh independent clocks. The choice among sibling leaves is immaterial up to the proxy symmetry. In an $n\ge3$ vertex tree every leaf has a unique nonleaf neighbor. If $M_j$ is the number of nonleaves with $j$ leaf neighbors and $L$ the leaf count, the active rate is $Q_0=\sum_{j\ge0}M_j+\sum_{j\ge1}M_j=2(n-L)-M_0$. Thus the up and effective down event probabilities at the next active jump are exactly $M_j/Q_0$ in the ranges of (21) and (22). Both events add exactly one tree vertex. The embedded chain is the precise proxy, not a mean-field approximation.

Nonexplosion follows because the active rate at size $n$ is at most (2n); comparison with the pure birth process of rates (2n), whose explosion time is infinite, applies. There are infinitely many events because the initial individual's up clock rings infinitely often. Consequently the successive size hitting times tend to infinity.

For every individual except the initial path center, its age process starts $J(0)=1,D(0)=2$. Its $J$ is the reflected symmetric continuous-time nearest-neighbor walk on the nonnegative integers (up rate 1, down rate 1 when positive). Its degree is exactly $D(t)=2+U(t)$, where $U$ is its rate-one up Poisson process. Births in the branching genealogy are its effective down jumps. Each life history is independent of every other life history; the birth process and characteristics of the *same* individual need not be independent.

## 2. Malthusian parameter

First analyze the ordinary Crump–Mode–Jagers (CMJ) process with a standard ancestor starting at $J=1,D=2$. Its reproduction intensity measure is
$$
 \mu(dt)=\Pr_1(J(t)>0)\,dt.
$$
For $a>0$, let $r=(a+2-\sqrt{a^2+4a})/2\in(0,1)$. Then $a=(1-r)^2/r$. The discounted zero occupation starting at $j$ is $F_j=E_j\int_0^\infty e^{-at}1_{\{J(t)=0\}}dt$. The first-step equations are
$$
 (a+1)F_0-F_1=1,\qquad (a+2)F_j=F_{j-1}+F_{j+1}\ (j\ge1).
$$
Since $0\le F_j\le1/a$, the growing characteristic root is excluded, and the unique bounded solution is $F_j=r^j/(a+1-r)$. In particular $F_1=r^2/(1-r)$. Hence
$$
 \widehat\mu(a)=\frac1a-\frac{r^2}{1-r}
 =\frac{r-r^2+r^3}{(1-r)^2}.
$$
The Malthusian equation \(\widehat\mu$\alpha$=1\) becomes $r^3-2r^2+3r-1=0$. Set $c=1-r$; this becomes $c^3-c^2+2c-1=0$. This cubic is strictly increasing $its derivative (3c^2-2c+2>0)$ and changes sign from 0 to 1, so it has a unique root in the interval. The identity $c^3=(1-c)^2$ now gives
$$
 \alpha=\frac{c^2}{1-c}=\frac{1-c}{c},\qquad \frac1{1+\alpha}=c.
$$
The reproduction measure is nonlattice, having a density positive for positive times (e.g. no clock rings before $t$). The tilted mean $\beta=\int t e^{-\alpha t}\mu(dt)$ is positive and at most $1/\alpha^2$.

## 3. Strong law for population characteristics

We use O. Nerman, [On the convergence of supercritical general (C-M-J) branching processes](https://doi.org/10.1007/BF00534830), Z. Wahrscheinlichkeitstheorie verw. Gebiete 57 (1981), 365–395, Theorem 5.4 and Corollary 5.6. For a nonnegative age characteristic \(\phi\), zero at negative age, write \(Z^\phi$t$=\sum_{v:\sigma_v\le t}\phi_v$t-\sigma_v$\), with \(\sigma_v\) the birth time. The theorem gives
$$
 e^{-\alpha t}Z^\phi(t)\longrightarrow
 \frac{W}{\beta}\int_0^\infty e^{-\alpha s}E\phi(s)\,ds\quad\text{a.s.}
$$
and the same nonzero $W$ for the characteristics here. We explicitly check the strong-law assumptions, rather than assuming a stationary empirical profile.

* The intensity, Malthusian, nonlattice and tilted mean conditions were checked above. Each standard individual has infinitely many offspring a.s.: independent Poisson clock configurations in disjoint unit intervals have positive probability of an up followed by a down attempt with no other clock rings, which ensures a birth. There is no extinction.
* The discounted reproduction total \(\widehat\xi$\alpha$\) is bounded by the discounted sum of all rate-one down attempts. The latter has finite second moment: mean $1/\alpha$, variance $1/(2\alpha)$, so the required $x\log^+x$ condition holds. The martingale limit is positive a.s. on survival by the cited result.
* For Condition 5.1 take $g(t)=e^{-\alpha t/2}$; \(\int g$t$^{-1}e^{-\alpha t}\mu(dt)\le2/\alpha\) is finite. For Condition 5.2 take $h(t)=e^{-\alpha t/2}$. All the characteristics used below (1, degree/leaf-degree indicators, $J$, $1+J$) are right-continuous with left limits and bounded by $2+U(t)$. Indeed $J(t)\le1+U(t)$. Thus \(\sup_{t\ge0}e^{-\alpha t}\phi$t$/h$t$\le2+\sum_{s\text{ up times}}e^{-\alpha s/2}\), with finite expectation $2+2/\alpha$. This also directly verifies the relevant exponential-envelope hypotheses of Nerman's theorem.

The initial path center starts with $J=2,D=2$, rather than $J=1,D=2$. Couple its clocks to a standard ancestor. The $J$-difference is one until the first down attempt at which the lower walk is zero, at which time the upper walk makes one extra birth and the walks coalesce. All other births are shared and their descendant subtrees coupled identically. If the coalescence time \(\tau\) is finite, the upper process thereafter has exactly one extra independent standard subtree born at \(\tau\); if it is infinite, the only difference is the root characteristic, bounded by $2+U(t)$ (and for the characteristics above by at most one). The a.s. limits for the upper process follow by the same theorem applied to that subtree and the common process, with common positive factor $W+1_{\{\tau<\infty\}}e^{-\alpha\tau}W'$. In particular their ratios equal those calculated from the standard life history. No assumption of identical initial and later birth states is needed.

## 4. Evaluate the characteristics

Use $\phi_{\mathrm{total}}=1+J$ for total tree size: summing over nonleaves counts each nonleaf itself and every leaf exactly once. Use $\phi_{\mathrm{leaf}}=J$ for the number of leaves. For $k\ge2$ use the characteristic $1_{\{D=k\}}$.

Write $m(t)=E_1J(t)$. The bounded generator drift gives $m'(t)=1-\Pr_1(J(t)>0)$, with $m(0)=1$. This also follows directly by integrating the compensated up and effective down counts, so it holds almost everywhere and $m$ is absolutely continuous. As $m(t)\le1+t$, integration by parts is valid:
$$
 \alpha\int_0^\infty e^{-\alpha t}m(t)dt
 =1+\frac1\alpha-\widehat\mu(\alpha)=\frac1\alpha.
$$
Thus the leaf characteristic integral is $1/\alpha^2$, and the total size characteristic integral is ($1+\alpha$/\alpha^2). The ratio gives $p_1=(1+\alpha)^{-1}=c$.

For each $k\ge2$ the ordinary degree is $2+U(t)$, so the gamma integral yields
$$
 \int_0^\infty e^{-\alpha t}\Pr(D(t)=k)dt
 =\int_0^\infty e^{-(1+\alpha)t}\frac{t^{k-2}}{(k-2)!}dt
 =(1+\alpha)^{-(k-1)}.
$$
Divide by the total-size characteristic integral to obtain
$$
 p_k=\frac{\alpha^2}{(1+\alpha)^k}=(1-c)^2c^{k-2}.
$$
The a.s. strong law holds on one probability-one event for the countable collection of fixed-degree characteristics. Evaluate at the successive size hitting times, which tend to infinity by Section 1. This proves the claimed discrete-size limits. As a consistency check the nonleaf mass is (1-c), the entire mass is 1, and its mean degree is 2. QED.

## 5. Additional joint distribution

This method also yields the exact joint limiting law of ordinary degree and leaf degree of nonleaves. Let $E\sim\mathrm{Exp}(\alpha)$ be independent of the standard life history, and $q_{u,j}=\Pr(U(E)=u,J(E)=j)$. For $u\ge0,0\le j\le u+1$, set $q$ outside these ranges to zero. Resolvent balance for the killed Markov chain ((U,J)) gives
$$
 (\alpha+1+1_{\{j>0\}})q_{u,j}
 =\alpha 1_{\{u=0,j=1\}}+1_{\{u\ge1,j\ge1\}}q_{u-1,j-1}+q_{u,j+1}.
$$
This recursion is finite and triangular in each row (increase $u$; decrease $j$). The same random-characteristic theorem gives the almost-sure joint fraction ( (1-c)q_{k-2,j}) for nonleaves of ordinary degree $k\ge2$ and leaf-degree $j$. The root exception is negligible. Thus the original exact degree-law conjecture is a marginal of a joint-law characterization.

## 6. Review gates

The proof uses the classical CMJ theorem, not an unproved mean-field concentration assertion. A preliminary search of the exact source title/arXiv ID and conjectured degree law found the original conjecture and no matching subsequent proof. This is not a definitive priority finding. Independent review A and B should check the precise original proxy scope, the Markovian embedding and exceptional ancestor coupling, Nerman hypotheses (including positivity), the resolvent and evaluation of the random-characteristic ratios; separately assess version history and prior literature. No claim is made for genuine uniform automorphism-orbit attachment, UPA, or a maximum-degree law. No Lean formalization of the probability theorem is claimed.
