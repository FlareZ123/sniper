# Growing-connectivity extension for the weighted graphon edge process

**Status:** Author-level theorem with deterministic regression and a Lean-checked graph-theoretic lemma. This strengthens the independently reviewed fixed-$K$ counterexample in [the candidate manuscript](../results/weighted-edge-process-counterexample-agent49.md). It is a companion result, not a new original-question solution count.

## Theorem

There is a single symmetric, measurable, strictly positive graphon $W$ and sequences $n_j\to\infty$, $K_j\to\infty$ such that, in the $W$-edge-incremental process of order $n_j$, if $f_{n_j,K_j}$ is the first $K_j$-vertex-connected time and $g_{n_j,K_j}$ is the first time of minimum degree at least $K_j$, then
$$
\Pr(f_{n_j,K_j}>g_{n_j,K_j})\longrightarrow 1.
$$
In this explicit construction $K_j=\sqrt{n_j}$. Thus the failure persists with probability tending to one at a connectivity order growing polynomially in the sample size. More strongly, this same event also disproves the original fixed-$K$ assertion with failure probability tending to one: for any fixed $K$, eventually $K\le K_j$, so at time $t_j$ the minimum degree is already at least $K$, while $A_j$ is still isolated. Hence $g_{n_j,K}\le t_j$ and the graph at $g_{n_j,K}$ is disconnected, giving $\Pr(f_{n_j,K}>g_{n_j,K})\to1$. The original manuscript's weaker positive-liminf bound remains independently reviewed; this stronger replacement construction awaits its own independent review.

## Construction

Let
$$
n_1=10^4,\qquad n_{j+1}=n_j^3,\qquad K_j=\sqrt{n_j},
\qquad \lambda_j=K_j+3K_j^{2/3}.
$$
Each $n_j$ is a perfect square, so $K_j$ is an integer. Partition $[0,1]$ into $A_0,A_1,A_2,\ldots$, with
$$
\mu(A_j)=\lambda_j/n_j\quad(j\ge1),\qquad
\mu(A_0)=1-\sum_{j\ge1}\lambda_j/n_j.
$$
The sum is less than $0.017$: the first mass is less than $0.0165$, and the remaining tail is at most $2\lambda_2/n_2<0.0000021$. Indeed, the ratios of successive block masses are at most $4/n_j<1/2. In particular $\mu(A_0)>0$.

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
=O(n_j^{-1/2})=o(1).
\tag{2}
$$
Thus no vertex is sampled in a later block with probability $1-o(1)$.

For each earlier block $A_\ell$, $\ell<j$, its expected sample population is $n_j\lambda_\ell/n_\ell$. The block masses decrease, so the minimum is
$$
m_j=n_j\lambda_{j-1}/n_{j-1}=\Theta(n_j^{5/6}).
$$
The core has expected population $\mu(A_0)n_j\gg m_j$. Also $m_j/K_j\to\infty$ and $m_j/\log n_j\to\infty$. Chernoff and a union bound over the earlier blocks and the core show that, with probability $1-o(1)$, every outside block has at least $m_j/2$ vertices.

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

Combining (1)–(3) and the outside-degree estimate, with probability $1-o(1)$ the graph at time $t_j$ has minimum degree at least $K_j$, while no edge crosses from $A_j$ to its complement. Hence $g_{n_j,K_j}\le t_j$. At the hitting time $g_{n_j,K_j}$, no such cross edge has yet appeared, and every vertex of the nonempty set $A_j$ already has degree at least $K_j$. Thus $A_j$ is a union of components, and since the core is nonempty the graph is disconnected. It is not $K_j$-vertex-connected. This proves
$$
\Pr(f_{n_j,K_j}>g_{n_j,K_j})\to1.
$$


## Quantitative discrete hitting-time separation

The construction gives more than non-coincidence. Let $\alpha_0=\mu(A_0)>0.983$. At time $t_j$, the number $M_0$ of sampled core vertices is at least $\alpha_0n_j/2$ with probability $1-o(1)$. Conditional on $M_0$, the number $X_j$ of core-internal edges still missing at $t_j$ is
$
X_j\sim\mathrm{Bin}\left(\binom{M_0}{2},1/K_j\right).
$
Its mean is at least $\alpha_0^2n_j^2/(16K_j)=\alpha_0^2n_j^{3/2}/16$ for large $j$. Chernoff therefore gives
$
X_j\ge \alpha_0^2n_j^{3/2}/32
$
with probability $1-o(1)$.

Let $T_j$ be the first exponential clock of an edge leaving $A_j$. On the event $N_j\le5K_j$, its total rate is at most
$
5K_jn_j\epsilon_j=5n_j^{-5/2}.
$
Consequently $\Pr(T_j>n_j^2\mid\text{types})\ge e^{-5n_j^{-1/2}}=1-o(1)$. Meanwhile, among all within-block edges there are at most $n_j^2/2$ independent rate-one clocks, so their maximum is at most $3\log n_j$ with probability at least $1-1/(2n_j)$. For large $j$, $3\log n_j<n_j^2$. Thus all $X_j$ missing core edges at time $t_j$ arrive after $t_j$ and before the first edge leaving $A_j$.

For every integer $1\le K\le K_j$, the minimum-degree-$K$ hitting step is no later than $t_j$, while the graph remains disconnected until $T_j$. All $X_j$ core edges therefore occur strictly between the two hitting steps. In particular, for some absolute $c>0$,
$
\Pr\left(\forall,1\le K\le K_j:\ 
f_{n_j,K}-g_{n_j,K}\ge c n_j^{3/2}\right)\longrightarrow1.
$
This gives a polynomially large discrete edge-step gap, simultaneously for every fixed $K$ once $j$ is large enough, not just a gap in the auxiliary continuous clock parameter.

## Formal and computational checks

- `sims/growing_connectivity_agent49.py` checks the asymptotic parameter inequalities in logarithmic scale for $5\le j\le140$. This is a finite regression of the displayed bounds, not a proof of their limits.
- `sims/growing_cut_agent49.lean` proves with Lean's kernel that a nonempty proper subset with no crossing adjacency has vertices in distinct walk-components. It compiles with `--trust=0 --error=hasSorry -DwarningAsError=true`; the reported core axioms are `propext`, `Classical.choice`, and `Quot.sound`. This formalizes the final graph-theoretic implication only, not the probabilistic estimates.
- Push-triggered CI is wired in `.github/workflows/agent49-growing-connectivity.yml` on `ci/agent49`.

## Scope

This extension does not alter the fixed-$K$ counterexample manuscript or its review pins. It does not settle the separate uniform-ordering process on $G(n,W)$, which has an additional lower-tail hypothesis in the cited literature. No original solution count is changed.
