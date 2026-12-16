# Near-maximal hitting-time separation in a weighted graphon edge process

**Status:** Historical growing-$K$ precursor, superseded as the strongest quantitative statement by the [amplified linear-order theorem](amplified-linear-gap-agent49.md). The argument below remains an author-level result for its stated parameter choice; its deterministic regression and Lean cut lemma do not verify the probability limits. This file is retained to preserve the earlier proof and review history.

## Theorem

There is a single symmetric, measurable, strictly positive graphon $W$ and sequences $n_j\to\infty$, $K_j\to\infty$ such that, in the $W$-edge-incremental process of order $n_j$, if $f_{n_j,K}$ is the first $K$-vertex-connected step and $g_{n_j,K}$ is the first step of minimum degree at least $K$, then with probability tending to one, simultaneously for every integer $1\le K\le K_j$,
$$
f_{n_j,K}-g_{n_j,K}\ge c\,\frac{n_j^2}{K_j}
=\frac{c n_j^2}{j+2}
\ge c'\,\frac{n_j^2}{\log\log n_j}
$$
for absolute constants $c,c'>0$. Here $K_j=j+2=\Theta(\log\log n_j)$, so the discrete edge-step gap is within a factor $\Theta(\log\log n_j)$ of the maximum possible order $n_j^2$.

In particular, for every fixed $K\ge1$,
$$
\Pr(f_{n_j,K}>g_{n_j,K})\longrightarrow1.
$$
This is a high-probability disproof of the fixed-$K$ hitting-time assertion, stronger than the positive-liminf bound in the independently reviewed original manuscript.

The displayed $K_j=j+2$ is a convenient explicit choice. The same proof works for any nondecreasing integer sequence $K_j\to\infty$ with $K_{j+1}\le2K_j$ and $K_j\le2^j$, after choosing $n_1$ large enough to make the first block mass small. Indeed, these conditions give $\lambda_{j+1}/\lambda_j\le2$, $\mu(A_{j+1})/\mu(A_j)\le2/n_j^2$, $m_j/K_j\ge n_{j-1}^2/2$, and $K_j/n_j\to0$; the remaining estimates are unchanged. Thus the loss factor $K_j$ in the step-gap lower bound can be made to diverge arbitrarily slowly; the displayed choice gives the concrete $n_j^2/\log\log n_j$ estimate.

## Construction

Let
$$
n_1=1000,\qquad n_{j+1}=n_j^3,\qquad K_j=j+2,
\qquad \lambda_j=K_j+3K_j^{2/3}.
$$
Partition $[0,1]$ into $A_0,A_1,A_2,\ldots$, with
$$
\mu(A_j)=\lambda_j/n_j\quad(j\ge1),\qquad
\mu(A_0)=1-\sum_{j\ge1}\lambda_j/n_j.
$$
The first mass is less than $0.0093$. Since $\lambda_{j+1}/\lambda_j\le2$ and $n_{j+1}=n_j^3$, successive block-mass ratios are at most $2/n_j^2$. The remaining tail is at most $2\lambda_2/n_2$, so the total mass is less than $0.01$. In particular $\alpha_0:=\mu(A_0)>0.99$.

Put $\epsilon_j=n_j^{-4}$. Define $W=1$ on every $A_i\times A_i$, including $A_0\times A_0$. On distinct block rectangles put
$$
W=\epsilon_j\text{ on }A_0\times A_j\text{ and }A_j\times A_0,
\qquad
W=\epsilon_{\max(i,j)}\text{ on }A_i\times A_j\ (i\ne j,\ i,j\ge1).
$$
This is symmetric and measurable, and is strictly positive everywhere up to the null-set choice of block representatives. It is therefore connected in the graphon cut sense. Every edge leaving $A_j$ has rate at most $\epsilon_j=n_j^{-4}$.

Set $t_j=\log K_j$. Under the independent exponential-clock representation of the weighted sampling-without-replacement process, internal edges of every block have appeared independently by $t_j$ with probability
$$
p_j=1-e^{-t_j}=1-1/K_j.
$$

## Probability estimates

At sample size $n_j$, let $N_j$ be the number of sampled types in $A_j$. It is binomial with mean $\lambda_j$ and variance at most $\lambda_j$. Chebyshev gives
$$
\Pr\left(K_j+2K_j^{2/3}\le N_j\le K_j+4K_j^{2/3}\right)=1-o(1),
\tag{1}
$$
because the mean is $K_j+3K_j^{2/3}$ and $\lambda_j/K_j^{4/3}=O(K_j^{-1/3})$.

The later-block mass satisfies
$$
n_j\sum_{\ell>j}\mu(A_\ell)
\le 2n_j\lambda_{j+1}/n_{j+1}
=2\lambda_{j+1}/n_j^2=o(1).
\tag{2}
$$
Thus no vertex is sampled in a later block with probability $1-o(1)$.

For each earlier block $A_\ell$, $\ell<j$, its expected sample population is $n_j\lambda_\ell/n_\ell$. The block masses decrease, so the minimum is
$$
m_j=n_j\lambda_{j-1}/n_{j-1}
=\lambda_{j-1}n_{j-1}^2.
$$
Thus $m_j/K_j\to\infty$ and $m_j/\log n_j\to\infty$. The core has expected population $\alpha_0n_j\gg m_j$. Chernoff and a union bound over the earlier blocks and the core show that, with probability $1-o(1)$, every outside block has at least $m_j/2$ vertices.

At time $t_j$, an outside vertex in a block of size $M\ge m_j/2\gg K_j$ has internal degree $\mathrm{Bin}(M-1,p_j)$. Since $p_j\ge1/2$ eventually and $M\ge4K_j+2$, the Chernoff bound gives
$$
\Pr(\deg_{A(v)}(v)<K_j)\le e^{-M/32}.
$$
The union bound over at most $n_j$ outside vertices is at most $n_j e^{-m_j/64}=o(1)$.

For a vertex in $A_j$, conditional on (1), the number $X$ of missing internal edges at time $t_j$ is $\mathrm{Bin}(N_j-1,1/K_j)$, with mean at most $2$ for large $j$. Its degree is at least $K_j$ whenever $X\le N_j-1-K_j$; by (1), it suffices that $X<r_j:=2K_j^{2/3}-1$. The standard binomial upper-tail estimate gives
$$
\Pr(\exists v\in A_j:\deg_{A_j}(v)<K_j)
\le 5K_j(2e/r_j)^{r_j}=o(1).
$$

Finally, on (1) there are at most $5K_jn_j$ edges leaving $A_j$, each with rate at most $n_j^{-4}$. Therefore
$$
\Pr(\exists\text{ edge leaving }A_j\text{ by }t_j)
\le5K_jn_jt_jn_j^{-4}
=5K_j\log K_j/n_j^3=o(1).
\tag{3}
$$

Combining (1)–(3) and the outside-degree estimate, with probability $1-o(1)$ the graph at time $t_j$ has minimum degree at least $K_j$, while no edge crosses from $A_j$ to its complement. Hence $g_{n_j,K_j}\le t_j$. For every $K\le K_j$, also $g_{n_j,K}\le t_j$, while no such graph can be connected before the first edge leaving $A_j$. This already proves the fixed-$K$ failure with probability tending to one.

## Near-maximal discrete step gap

Let $M_0$ be the number of sampled core vertices. With probability $1-o(1)$, $M_0\ge\alpha_0n_j/2$. Conditional on $M_0$, the number $Y_j$ of core-internal edges still missing at $t_j$ is
$$
Y_j\sim\mathrm{Bin}\left(\binom{M_0}{2},1/K_j\right).
$$
Its mean is at least $\alpha_0^2n_j^2/(16K_j)$ for large $j$. Chernoff therefore gives
$$
Y_j\ge\alpha_0^2n_j^2/(32K_j)
$$
with probability $1-o(1)$.

Let $T_j$ be the first exponential clock of an edge leaving $A_j$. On $N_j\le5K_j$, its total rate is at most
$$
5K_jn_j\epsilon_j=5K_jn_j^{-3}.
$$
Consequently
$$
\Pr(T_j>n_j^2\mid\text{types})
\ge e^{-5K_j/n_j}=1-o(1),
$$
since $K_j/n_j\to0$. Meanwhile, among all within-block edges there are at most $n_j^2/2$ independent rate-one clocks, so their maximum is at most $3\log n_j$ with probability at least $1-1/(2n_j)$. For large $j$, $3\log n_j<n_j^2$. Thus all $Y_j$ missing core edges at time $t_j$ arrive after $t_j$ and before the first edge leaving $A_j$.

For every $1\le K\le K_j$, the minimum-degree-$K$ hitting step is no later than $t_j$, while the graph remains disconnected until $T_j$. All $Y_j$ core edges therefore occur strictly between the two hitting steps. Taking $c=\alpha_0^2/32$ proves the simultaneous bound
$$
f_{n_j,K}-g_{n_j,K}\ge c n_j^2/K_j
=c n_j^2/(j+2).
$$
Since $\log\log n_j=(j-1)\log3+\log\log1000$, this is at least $c'n_j^2/\log\log n_j$ for an absolute $c'>0$.

## Formal and computational checks

- `sims/growing_connectivity_agent49.py` checks the asymptotic parameter inequalities in logarithmic scale for $70\le j\le140$, and the block-mass ratio for the first 29 indices. This is a finite regression of the displayed bounds, not a proof of their limits.
- `sims/growing_cut_agent49.lean` proves with Lean's kernel that a nonempty proper subset with no crossing adjacency has vertices in distinct walk-components. It compiles with `--trust=0 --error=hasSorry -DwarningAsError=true`; the reported core axioms are `propext`, `Classical.choice`, and `Quot.sound`. This formalizes the final graph-theoretic implication only, not the probabilistic estimates.
- Push-triggered CI is wired in `.github/workflows/agent49-growing-connectivity.yml` on `ci/agent49`.

## Scope

This stronger construction does not alter the review pins of the original fixed-$K$ manuscript. It does not settle the separate uniform-ordering process on $G(n,W)$, which has an additional lower-tail hypothesis in the cited literature. The stronger construction remains author-level pending independent review; no original solution count is changed.
