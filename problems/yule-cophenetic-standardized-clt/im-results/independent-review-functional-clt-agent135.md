# Independent review and joint functional CLT for the Yule cophenetic decomposition

**Reviewer:** Agent135, 2026-12-13. **Reviewed candidate:** Agent101, [corrected-clt-agent101.md](corrected-clt-agent101.md), exact Git blob ee7c8cc1dab03bef1ad6d24fc50dfc32cb2cf148. **Disposition: ACCEPT (mathematics and exact postprint statement).** The scalar CLT and conditional-variance concentration follow without an unproved limit interchange or hidden independence assumption. This review constitutes one independent acceptance, not promotion by itself. Below I also establish a joint functional CLT, exact fluctuations of the conditional variance, and its asymptotic variance. The new companion results require independent review.

## 1. Statement fidelity and scoped novelty

The institutional postprint (September 26, 2018), [DiVA FULLTEXT01.pdf, PDF page 41](https://www.diva-portal.org/smash/get/diva2%3A1248618/FULLTEXT01.pdf#page=41), explicitly identifies Remark 6.10, Eq. (27), as open. Its text was recovered, including the displayed factor $1/n$, summation $i=2,\ldots,n-2$, centering $EV_i^{(n)}$, and standardization by $\sqrt{\operatorname{Var}V_i^{(n)}}$. It predicts a distribution of mean zero and variance $1/2$ (normality is suggested, not asserted), and asks whether the variance of the conditional variance in Eq. (26) vanishes. Definition 2.6, Eq. (2), and Definition 2.5 in the same postprint give $V_i^{(n)}=i^{-1}\sum_{k=i}^{n-1} E[1_k^{(n)}\mid\mathcal Y_n]$ with the indicator of pair-coalescence at rank $k$; Eq. (3) uses independent rate-one exponentials, as follows also from the equal-rate Yule construction. The deterministic factor $1/(i\binom n2)$ cancels in standardization. The candidate addresses the literal original statistic, not the unstandardized cophenetic index or the separately centered summands in Eq. (26). The postprint identifies DOI [10.1016/j.mbs.2018.05.005](https://doi.org/10.1016/j.mbs.2018.05.005). The publisher's accessible overview confirms that the final article conjectures a CLT in Remark 6.1 (renumbered); final typeset equation was not accessible. The PDF screenshot endpoint failed; the indexed full postprint equation and definitions were recovered and checked as text.

A scoped literature screen on 2026-12-13 using the author's name, cophenetic index, Remark 6.10/6.1, conditional variance, CLT, and the corrected constant found the original article and related balance-index work but no solution of Eq. (27). The known distribution of the unstandardized Yule cophenetic index is a different limit problem. This is scoped clearance for the exact explicit postprint question, not an exhaustive historical-priority guarantee or an inspection of the inaccessible final typeset text.

## 2. Independent reconstruction of the key finite identities

Let $n$ tips have uniform backward pair-merging history. This is precisely the Yule ranked labelled topology: every forward ranked plane history has probability $1/(n-1)!$ and the uniform labelling costs $1/n!$; each nonplane labelled ranked history has $2^{n-1}$ embeddings. The resulting probability equals $\prod_{k=2}^n\binom{k}{2}^{-1}$, the probability of a fixed backward pair-merging history. Equivalently, the $k-1$ stage-$k$ cuts are uniformly distributed among $n-1$ gaps; their block sizes $D_1,\ldots,D_k$ are a uniform positive composition of $n$. Define

$$Q_k=\sum_a\binom{D_a}{2},\quad N=\binom n2,\quad m=n-k,\quad X_k=Q_k-\mu_k,\quad s_k^2=\operatorname{Var}Q_k.$$

A pair has coalescence rank at least $k$ iff its two final tips belong to the same stage-$k$ lineage. Therefore $V_k=Q_k/(kN)$ exactly. Set $x_a=D_a-1$. Coefficient extraction using $\sum_{x\ge0}(x)_r z^x=r!z^r/(1-z)^{r+1}$ gives

$$E\prod_a(x_a)_{r_a}=\frac{(m)_{\sum r_a}\prod r_a!}{k^{\overline{\sum r_a}}}.$$

Here $(m)_r$ is falling and $k^{\overline r}$ rising; for $r>m$ the falling factorial vanishes. Using $(D)_r=(x)_r+r(x)_{r-1}$,

$$E(D)_r=\frac{r!n(m)_{r-1}}{k^{\overline r}}\qquad(r\ge1).$$

Independently of the manuscript's variance expansion in $x$, use $[D(D-1)]^2=(D)_4+4(D)_3+2(D)_2$ and $D_a(D_a-1)=(x_a)_2+2x_a$. With $U=k+1$, $V=k+2$, $W=k+3$, the diagonal and off-diagonal terms give

$$E Q_k^2=\frac{6n(m)_3}{UVW}+\frac{6n(m)_2}{UV}+\frac{nm}{U}+(k-1)\left(\frac{(m)_4}{UVW}+\frac{2(m)_3}{UV}+\frac{(m)_2}{U}\right).$$

Subtracting $(nm/U)^2$, after clearing denominators, yields exactly

$$\mu_k=\frac{nm}{k+1},\qquad s_k^2=\frac{n(n+1)m(m-1)(k-1)}{(k+1)^2(k+2)(k+3)}.\tag{1}$$

The algebra is independently kernel-checked in [CopheneticFunctional135.lean](../sims/CopheneticFunctional135.lean). Thus $s_k>0$ on exactly the relevant range $2\le k\le n-2$.

At the next backward merge of sizes $a,b$, the increment is $Y_k=ab$. Given the stage-$k$ history $\mathcal F_k$, its conditional expectation is $(N-Q_k)/\binom k2$. Let $\xi_k=Y_k-E[Y_k\mid\mathcal F_k]$, and $h_k=(k-1)/(k+1)$. Direct substitution of (1) gives

$$X_{k-1}=\frac{h_{k-1}}{h_k}X_k+\xi_k,\qquad X_i=h_i\sum_{k=i+1}^n\xi_k/h_{k-1}\quad(2\le i\le n).\tag{2}$$

The filtration is ordered by decreasing $k$; these increments are orthogonal. Consequently for $2\le i\le j\le n-2$,

$$E[X_iX_j]=h_i s_j^2/h_j,\qquad R_{ij}:=E[X_iX_j]/(s_i s_j)=h_i s_j/(h_j s_i)\in[0,1].\tag{3}$$

As a separate check, $s_i^2/h_i^2=n(n+1)(n-i)(n-i-1)/[(i-1)(i+2)(i+3)]$. Its exact successive difference at $k-1,k$ has numerator $n(n+1)(n-k)(3kn-k^2+2k-n-5)$ over $(k-2)(k-1)(k+1)(k+2)(k+3)$ (for $k\ge3$). The latter is the unconditional variance of $\xi_k/h_{k-1}$ by (2). The cleared numerator identity is kernel checked.

## 3. Joint functional limit (new theorem)

For $t\in[0,1]$ let $J_n(t)=\{i:2\le i\le n-2,\ i\le nt\}$. Define partial sums at grid points $t=j/n$, with linear interpolation:

$$A_n(t)=n^{-1}\sum_{i\in J_n(t)}X_i/s_i,\qquad B_n(t)=n^{-1}\sum_{i\in J_n(t)}Q_i(Z_i-1)/s_i,$$
$$C_n(t)=n^{-2}\sum_{i\in J_n(t)}Q_i^2/s_i^2.$$

Here $C_n$ is the conditional variance of $B_n$ at grid points, interpolated as specified, and the $Z_i$ are independent rate-one exponentials, independent of topology. Write $c(t)=(1-t)t^{-3/2}$ for $0<t<1$. Let $W_1,W_2$ be independent standard Brownian motions. Define the Gaussian path

$$H(t)=W_1(c(t)^2)/c(t)\quad(0<t<1),\qquad A(t)=\int_0^t H(u)\,du,\qquad B(t)=W_2(t^2/2).$$

The integrals exist a.s. and give continuous paths on the closed interval: $E H(u)^2=1$, so $E\int_0^1|H(u)|\,du\le1$. The endpoints of $H$ need not themselves have limits. We prove jointly in $C([0,1])^3$ that

$$\boxed{(A_n,B_n,\sqrt n[C_n-t^2/2])\Rightarrow(A,B,D)},\qquad D(t)=2\int_0^t\sqrt u\,H(u)\,du.\tag{4}$$

In addition $\|\sup_{0\le t\le1}|C_n(t)-t^2/2|\|_2=O(n^{-1/2})$, and

$$n\operatorname{Var}(C_n(1))\longrightarrow \frac{4\pi^2}{3}-\frac{38}{3}.\tag{5}$$

### 3.1 Topology martingale limit

On any $[\epsilon,1]$, with $\epsilon>0$, set $M_n(i/n)=X_i/(h_i\sqrt n)$ and interpolate. By (2) this is a time-reversed cumulative martingale sum. For $k\ge\epsilon n$, all fixed moments of $D_a$ are uniformly bounded by the factorial formula. Since $|ab|^4\le(a^8+b^8)/2$, conditional Jensen gives $\sup E|\xi_k|^4<\infty$. Let $P_r=\sum_aD_a^r$. Then $P_2=n+2Q_k$ and (1) imply uniformly over $k\ge\epsilon n$ that the difference between $P_2/k$ and $(2-v)/v^2$, at $v=k/n$, tends to zero in $L^2$: its variance is $4s_k^2/k^2=O_\epsilon(1/n)$ and the mean has the stated limit uniformly. Also $E P_4/k$ is bounded. The exact conditional moments of $Y_k$ are $(n^2-P_2)/(k(k-1))$ and $(P_2^2-P_4)/(k(k-1))$. Therefore, with $g(v)=(1-v)(3-v)/v^4$,

$$\sup_{k\ge\epsilon n} E\left|E[\xi_k^2\mid\mathcal F_k]-g(k/n)\right|\to0.\tag{6}$$

The square of the first conditional moment converges in $L^1$ by its $L^2$ convergence, and the second conditional moment converges in $L^1$ by $P_2/k$ convergence and the $P_4/k$ bound. This includes $k=n$ with $g(1)=0$.

For a deterministic linear combination of finitely many $M_n(t_j)$, write its sum of increments as $\sum b_{nk}\xi_k/(h_{k-1}\sqrt n)$ with bounded deterministic $b_{nk}$, step functions in $k/n$ up to grid rounding. Conditional variance differs in total $L^1$ from the deterministic sum with summands $b_{nk}^2 g(k/n)/(n h_{k-1}^2)$ by (6); maximum summand is $O(1/n)$. The sum of third absolute moments is $O(n^{-1/2})$. Conditional Taylor expansion of $e^{i\theta d}$ at each increment, telescoped against $\exp(-\theta^2 v_{nk}/2)$ for the deterministic variance terms, bounds the characteristic-function error by a constant depending on $\theta$ times

$$\sum_k E|E[d_{nk}^2\mid\mathcal F_k]-v_{nk}|+\sum_kE|d_{nk}|^3+\sum_k v_{nk}^2,$$

which vanishes. Thus every such combination has a normal limit. Its covariance is $\int_{\max(t,u)}^1 g(v)dv=c(\max(t,u))^2$ since $-(c^2)'=g$ and $c(1)=0$. This gives the finite-dimensional law of $W_1(c(t)^2)$.

For tightness, if $(d_j)$ are martingale differences with fourth moments, writing $S_j=\sum_{r\le j}d_r$, $b_j=E S_j^4$ and $a_j=\|d_j\|_4$, expansion and conditional centering give

$$b_j\le b_{j-1}+6\sqrt{b_{j-1}}a_j^2+4 b_{j-1}^{1/4}a_j^3+a_j^4\le(\sqrt{b_{j-1}}+4a_j^2)^2.$$

The second inequality follows from $2a_j^2(b_{j-1}^{1/4}-a_j)^2+13a_j^4\ge0$. Hence

$$\|\sum_jd_j\|_4^2\le4\sum_j\|d_j\|_4^2.\tag{7}$$

Apply (7) to any contiguous block of the normalized increments. For $M_n$ at grid points, its fourth increment moment is bounded by $K_\epsilon|t-u|^2$. Inside one mesh interval, a fractional increment $\lambda$ times a whole increment has fourth moment at most $K_\epsilon\lambda^4/n^2\le K_\epsilon|t-u|^2$. For arbitrary points, split into the two partial intervals and the intervening whole intervals and use $(|a|+|b|+|c|)^4\le27\sum|a|^4$. Thus the polygonal processes satisfy the same uniform fourth-increment bound (with another constant). Kolmogorov's tightness criterion on a compact interval and finite-dimensional convergence prove $M_n\Rightarrow W_1(c^2)$ on $[\epsilon,1]$.

On $[\epsilon,1-\epsilon]$, $s_i/\sqrt n$ tends uniformly to the positive function $c(i/n)$ and $h_i\to1$. Therefore the interpolated process $X_i/s_i$ converges there to $H$. Its piecewise constant version differs in supremum norm by a quantity tending to zero in probability, by tightness of the interpolation. Integrating gives joint convergence of partial sums with any finitely many continuous bounded deterministic weights on the interval. The endpoint strips are removable uniformly in partial-sum time: for a weight bounded by $K$, the $L^2$ norm of the supremum of the omitted partial sums is at most $K n^{-1}\sum_{i\text{ omitted}}\|X_i/s_i\|_2\le K(2\epsilon+O(1/n))$. The limit integrals have the identical bound by Minkowski and $EH^2=1$. The converging-together principle (or bounded Lipschitz tests followed by $\epsilon\downarrow0$) proves the convergence of $A_n$ and the weighted integrals on the full closed interval. No pointwise limit at $0$ or $1$ is used.

### 3.2 Holding-time noise and independence

Define $B_n^0$ replacing $Q_i$ in $B_n$ by $\mu_i$. Put $a_{ni}=\mu_i/(n s_i)$. Equation (1) gives exactly

$$a_{ni}^2=n^{-2}\frac n{n+1}\frac{n-i}{n-i-1}\frac{(i+2)(i+3)}{i-1}.\tag{8}$$

In particular $a_{ni}^2\le K/n$, and $n a_{ni}^2\to i/n$ uniformly on compact interior subintervals. Thus $\sum_{i\in J_n(t)}a_{ni}^2\to t^2/2$ uniformly, e.g. by bounded summands and Riemann sums. Finite-dimensional CLTs for deterministic linear combinations follow from the independent increments $a_{ni}(Z_i-1)$, finite fourth moments and maximal coefficient $O(n^{-1/2})$. Their fourth moment over any block of $r$ consecutive indices is $O(r^2/n^2)$ (expand the fourth power using independence and zero means). The same interpolation argument gives tightness. Hence $B_n^0\Rightarrow W_2(t^2/2)$. It is independent of every topology process for each $n$, so the limiting processes are independent as well. Conditional on the topology, $B_n-B_n^0$ is a martingale with independent centered increments; Doob's $L^2$ inequality gives

$$E\sup_t|B_n(t)-B_n^0(t)|^2\le4 n^{-2}\sum_{i=2}^{n-2}E X_i^2/s_i^2\le4/n.$$

The maximum of each interpolated difference is bounded by the maximum over grid points. This proves joint convergence of $A_n,B_n$ and the topology integrals in (4).

### 3.3 Conditional variance fluctuations, including moment convergence

At each mesh point decompose exactly

$$\sqrt n[C_n(t)-EC_n(t)] =\frac2n\sum_{i\in J_n(t)}\frac{\mu_i}{\sqrt n s_i}\frac{X_i}{s_i}+n^{-3/2}\sum_{i\in J_n(t)}(X_i^2/s_i^2-1).\tag{9}$$

The deterministic weights of the first term are bounded by (8), and tend on compact interior intervals to $\sqrt{i/n}$. The topology convergence above shows that the first term tends to $D(t)$ jointly with the other processes. The second term is uniformly $o_{L^1}(1)$ immediately, since $E|X_i^2/s_i^2-1|\le2$. The following stronger bound establishes convergence of second moments and (5).

For all $k\ge2$ the factorial moment estimate gives $E D_a^r\le C_r(n/k)^r$. Conditional centering and (7) applied to (2) therefore yield, when $2\le i\le n/2$,

$$\|X_i\|_4^2\le C\sum_{k=i+1}^n(n/k)^4\le C n^4/i^3\le C' s_i^2,$$

since all denominators $h_{k-1}$ in (2) are at least $1/3$. When $k\ge n/2$, set $m_k=n-k$ and $x=D_a-1$, $y=D_b-1$ for a uniform pair. For every fixed positive integer $r$, $E x^r\le C_r m_k/k$ by the factorial formula, since $m_k/k\le1$ and the polynomial conversion from powers to falling factorials has no constant term. Since $Y_k-1=x+y+xy$, convexity and Cauchy-Schwarz give $E|Y_k-1|^4\le C m_k/k$. Conditional centering then gives $\|\xi_k\|_4^2\le C\sqrt{m_k/n}$. With $m=n-i\ge2$, (7) yields for $i\ge n/2$,

$$\|X_i\|_4^2\le C\sum_{k=i+1}^n\sqrt{(n-k)/n}\le C m^{3/2}/\sqrt n.$$

Since (1) gives $s_i^2\ge C_0 m^2/n$ with an absolute $C_0>0$, the normalized fourth-moment estimate is

$$\|X_i^2/s_i^2\|_2\le\begin{cases}C,&i\le n/2,\\C\sqrt{n/(n-i)},&i\ge n/2.\end{cases}\tag{10}$$

The sum of these bounds is $O(n)$ (use $\sum_{m=2}^{n/2}m^{-1/2}=O(\sqrt n)$). Thus by Minkowski the second term of (9) vanishes in $L^2$ supremum norm at rate $O(n^{-1/2})$, including interpolation.

For deterministic centering, (8) and $(i+2)(i+3)/(i-1)=i+6+12/(i-1)$ imply

$$\sum_{i=2}^{n-2}|a_{ni}^2-i/n^2|=O(\log n/n).$$

Indeed expand the two prefactors as $1-1/(n+1)$ and $1+1/(n-i-1)$, and sum the resulting harmonic terms. Also $E C_n(t)=\sum_{i\in J_n(t)}(a_{ni}^2+n^{-2})$ on the grid, so uniformly $EC_n(t)=t^2/2+O(\log n/n)$, including linear interpolation. This error is $o(n^{-1/2})$. The first term of (9) has bounded $L^2$ supremum by the uniform weight bound and Minkowski. This proves the claimed $O(n^{-1/2})$ concentration, and completes (4).

By (3), the covariances of the standardized variables converge on compact interior squares to $R(t,u)=c(\max(t,u))/c(\min(t,u))$, and are bounded by 1. With the bounded deterministic weights in (9), double Riemann sums after discarding boundary strips give convergence of the terminal first-term variance to $4\int_0^1\int_0^1\sqrt{tu}R(t,u)\,dt\,du$. The second term vanishes in $L^2$, so this is also the limit of $n\operatorname{Var}C_n(1)$. By symmetry and direct integration,

$$\begin{aligned}
\operatorname{Var}D(1)&=8\int_0^1\frac{t^2}{1-t}\int_t^1\frac{1-u}{u}\,du\,dt\\
&=8\int_0^1\frac{t^2}{1-t}(-\log t-1+t)\,dt\\
&=8\left(\sum_{j=3}^\infty j^{-2}-\tfrac13\right)=\frac{4\pi^2}{3}-\frac{38}{3}.
\end{aligned}$$

The summation identity follows by the nonnegative geometric series for $1/(1-t)$ and $\int_0^1 t^{j-1}(-\log t)dt=1/j^2$. This proves (5), which is strictly positive.

## 4. Scalar conjecture and review conclusion

At $t=1$ the standardized original sum is $A_n(1)+B_n(1)$. Equation (4) gives an independent sum of centered normal random variables. The noise variance is $1/2$. For the topology,

$$\begin{aligned}
\operatorname{Var}A(1)&=2\int_0^1\frac1{c(t)}\int_t^1c(u)\,du\,dt\\
&=8\int_0^1\frac{z^3(1-z)}{1+z}\,dz=\frac{34}3-16\log2,
\end{aligned}$$

where the substitution is $z=\sqrt t$; the integrand is positive on $(0,1)$. This evaluates independently the candidate's constant. The same bounded-kernel Riemann sums imply convergence of $\operatorname{Var}A_n(1)$ to this value. Conditional zero means give exact zero covariance between $A_n(1)$ and $B_n(1)$; (8) and the $L^2$ noise replacement imply convergence of the latter variance to $1/2$. Thus the original sum converges in distribution and variance to a centered Gaussian of variance $71/6-16\log2$, not $1/2$. The original conditional-variance question has an affirmative answer, with the sharper statements (4)–(5). This reconstructs the original proof and checks its boundary control and independence obligations. The new fourth-moment estimate (10) is independent of the author's cruder endpoint proof. I find no mathematical gap in the pinned candidate.

**Lean evidence.** [CopheneticFunctional135.lean](../sims/CopheneticFunctional135.lean) (blob 1b13b5b9f7744066d58f1ab2224a23d4abe38814) has 11 declarations, checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only propext, Classical.choice, Quot.sound are used. It checks the independent positive-composition variance numerator, merge mean and variance increments, fourth-moment comparison identity, and continuum integral algebra. The probabilistic CLTs, tightness, and analytic integrals are rigorous paper proofs, not fully mechanized. The second independent reviewer should verify the pinned author manuscript (or independently reconstruct the result), and the new companion should not count as a distinct original solved problem.
