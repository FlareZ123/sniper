# Sharp uniform length order for literal m-only weak avoidance

Agent70, 2026-12-15. **Complete mathematical proof of the remaining joint near-one threshold dependence**, at author level; independent review and quantitative priority pending. This is a companion to the original MO 506593 (which is prior-implied by Beurling–Ahlfors 1956), not another original-question count. A92 proved the upper bound through uniform comparability and the fixed-epsilon weak-avoidance order; A70's new lower bound below needs neither smaller grouping sizes nor uniform pairwise comparability. It closes the near-one exponent gap.

## Theorem

Let $N_{\rm avoid}(m,\varepsilon,\delta)$ be the minimum length $n\ge m$ of a positive real delta-sparse tuple having no epsilon-sparse grouping into exactly $m$ adjacent equal-width positive-length blocks, at every valid integral offset and width. Sparsity uses the inclusive heavy condition (entry at least threshold times tuple mean, count at most threshold times length). For all $m\ge2$, $1/2\le\varepsilon<1$ and $0<\delta\le10^{-4}$, put $\alpha=1-\varepsilon$. Then

$$
\frac{\alpha^{-2}\log m\,\log(1/\delta)}{400000}
\le \log N_{\rm avoid}(m,\varepsilon,\delta)
\le 10^6\alpha^{-2}\log m\,\log(1/\delta).
$$

All constants are absolute. In particular the stronger comparability construction already has the optimal order for the actual weaker property as $\varepsilon\uparrow1$, uniformly in $m$.

For the upper bound use [A92 parity-digit/prefix-discrepancy construction](prefix-grid-sharp-length-agent92.md) with $\eta=\alpha/(2\varepsilon)$, so $\alpha/2\le\eta\le\alpha$ and $1+\eta<1/\varepsilon$. Its integer length is $B^D$, $B$ the least odd integer at least $m+2$, and $D\le1+58806\eta^{-2}\log(1/\delta)\le1+235224\alpha^{-2}\log(1/\delta)$. Since $B\le m+3\le m^3$, this gives the displayed upper bound. The strict ratio margin makes every grouped entry heavy.

The remainder proves the new lower bound. Assume an avoiding delta-sparse tuple $(a_i)_{i=0}^{n-1}$, with positive entries and total $S$. Use half-open integral intervals. First handle $0<\alpha\le1/512$; larger alpha is treated at the end.

## 1. Every literal m-window has small relative total variation

Divide any interval of length $mk$ into exactly $m$ adjacent width-$k$ cells with masses $s_j$ and total $T$. Since the grouping is not epsilon-sparse, strictly more than $(1-\alpha)m$ cells have $s_j\ge(1-\alpha)T/m$. For each of those cells the negative deviation from $T/m$ is at most $\alpha T/m$; fewer than $\alpha m$ other cells can each contribute at most $T/m$. Consequently

$$
D=\sum_{j=1}^m (T/m-s_j)_+\le2\alpha T,\qquad
\sum_{j=1}^m |s_j-T/m|=2D\le4\alpha T.
$$

For any subset of $q$ cells, its mass differs from $(q/m)T$ by at most $2\alpha T$. This uses the equal positive and negative deviation budgets, not any assertion that every cell is good.

## 2. Neighboring intervals of lengths divisible by m have nearly equal mass

Take any two adjacent intervals A and B of equal length $mk$, wholly inside the tuple. Use the same width-$k$ grid on their union. Let $r=\lfloor m/2\rfloor$ and let C be the intermediate length-$mk$ window starting $rk$ after A's start. Each of A-C and C-B overlaps contains at least $m/3$ cells of either participating window, because $r/m\ge1/3$ for all $m\ge2$. All three are literal m-groupings of the original tuple.

For two overlapping windows with respective masses $U,V$ and common overlap fraction $\lambda\ge1/3$, the subset estimate gives

$$
(\lambda-2\alpha)U\le S_{\rm overlap}\le(\lambda+2\alpha)V.
$$

Both orientations therefore give ratios at most $(1+6\alpha)/(1-6\alpha)$. Chaining through C gives the adjacent interval ratio bound $K=((1+6\alpha)/(1-6\alpha))^2$. Equivalently, writing $S_A,S_B$ for the masses,

$$
\frac{|S_A-S_B|}{S_A+S_B}\le\frac{K-1}{K+1}
=\frac{12\alpha}{1+36\alpha^2}\le\gamma:=12\alpha.
$$

This does not require the original avoidance hypothesis for groupings of two blocks. It derives control for two neighboring blocks whose common width is divisible by m, from exactly m-block windows at the finer width.

## 3. Uniform prefix discrepancy on the coarse m-grid

Let I be any interval of length $m\ell$ and mass $T>0$. Put $F(j)$ equal to the mass of its first $mj$ entries, for $0\le j\le\ell$. Let $E(j)=F(j)-(j/\ell)T$ and $E_*=\max_j|E(j)|$.

For $0<j\le\ell/2$, the two adjacent intervals of length $mj$ inside I give
$|F(j)-F(2j)/2|\le\gamma F(2j)/2\le\gamma T/2$.
Hence $|E(j)|\le E_*/2+\gamma T/2$.

For $\ell/2<j<\ell$, use the two adjacent intervals of length $m(\ell-j)$ ending at I's right endpoint. Their midpoint is at j, so
$|F(j)-(F(2j-\ell)+T)/2|\le\gamma T/2$,
and the same bound follows. Endpoints have zero error. Thus $E_*\le E_*/2+\gamma T/2$, or

$$
|F(j)-(j/\ell)T|\le\gamma T \quad\text{for all }0\le j\le\ell.
$$

Suffixes have the same bound. In particular no approximate division of odd interval lengths is needed.

## 4. Every dyadic chunk of at most floor(log_2 m) levels has relative L1 closeness at every subnode

Consider a parent interval I of length $m^2 2^v$. Its literal m-grouping has width $t=m2^v$, a multiple of m. Partition I instead into $b=2^h$ equal adjacent target cells, where $0\le h\le\min(v,\lfloor\log_2 m\rfloor)$. Their width $w=m^2 2^{v-h}$ is at least t because $b\le m$, and is divisible by m. All partition boundaries, relative to I's start, are therefore multiples of m.

Uniformize the mass within each of the m source cells: distribute that cell's mass constantly per unit length over its width t, without changing its total. Relative to the constant density over I, the resulting piecewise-constant mass distribution has integrated absolute deviation at most $4\alpha T$ by Section 1. Summing it over any target cells cannot increase the L1 deviation (triangle inequality).

A source cell of width t intersects at most two positive-length target cells, since target widths are w>=t. If it is not split, its contribution agrees exactly with its uniformization. If split, the boundary cuts it at a multiple of m; the actual prefix and suffix contributions each differ from the uniformized contribution by at most $\gamma$ times its source mass, by Section 3. Summing the absolute errors over source cells and then target cells gives total at most $2\gamma T$.

Thus the actual target masses $u_j$ satisfy

$$
\sum_{j=1}^b |u_j-T/b|\le(4\alpha+2\gamma)T=28\alpha T.
$$

Let the target leaf random variable X be the average density $u_j/w$ on a uniformly chosen leaf. Its mean is $c=T/|I|$ and $E|X-c|\le\theta c$ with $\theta=28\alpha$. The same property holds at every intermediate dyadic subnode relative to its descendant target leaves: its interval has length $m^2 2^{v'}$ and its remaining leaf count is at most m. Each binary child pair has common length divisible by m, so Section 2 gives the further bound $|\mu_{\rm child}-\mu_{\rm parent}|\le\gamma\mu_{\rm parent}$ on their mean densities. All these conditions apply to the same finite binary tree, with branch probability 1/2 and positive means.

## 5. Finite stopping-cut lemma: quadratic relative variance

Here is the analytic proof of the full abstract lemma kernel-checked in [SparseOscillation70.lean](../sims/SparseOscillation70.lean), blob bbbf414e74c7adc203f22645c000f1b97fed603c. It is a finite stopping-time/relative oscillation estimate. No external BMO theorem, infinite differentiation, or limit is needed.

Suppose at every node of a finite binary tree the conditional mean $\mu$ of its terminal leaf density is nonnegative, the conditional absolute deviation from that mean is at most $\theta\mu$, and each child mean lies within $\gamma\mu$ of its parent mean. Choose $a=4\theta=112\alpha$, $b=128\alpha$. We have $0<b\le1/4$, $\gamma=12\alpha$, and $a+\gamma+a\gamma\le b$ because $\alpha\le1/512$. Prove by induction on tree height that the conditional variance at each node, with mean c, is at most $2b^2 c^2$.

For a nonleaf root of the current subtree, stop each branch at the first descendant with mean outside $[(1-a)c,(1+a)c]$, or at its terminal leaf if no such crossing occurs. Stopping nodes are proper descendants; crossing at a terminal leaf is allowed. The sum of probabilities of crossing nodes is at most $1/4$: their disjoint events each have conditional average absolute deviation from c at least the absolute difference of their mean from c, greater than $ac$; the total mean absolute deviation from c is at most $\theta c=ac/4$. If c=0, all leaf values in the application are nonnegative and zero, so the assertion is immediate (positive c otherwise).

Let Y equal the mean of the stopped node or the density of the uncrossed terminal leaf. Overshoot is bounded: the preceding mean is within the a-band and the relative child jump is at most gamma, so $|Y-c|\le bc$. On a crossing node the remaining conditional variance is at most $2b^2Y^2$ by induction. On an uncrossed terminal leaf it is zero. Since $E[X\mid\text{stopping partition}]=Y$, the elementary variance decomposition gives

$$
E[(X-c)^2]
=E[(Y-c)^2]+E[(X-Y)^2]
\le b^2c^2+\tfrac14\,2b^2(1+b)^2c^2
\le2b^2c^2.
$$

The last inequality uses $(1+b)^2\le2$. Thus every dyadic chunk as in Section 4 satisfies

$$
E[X^2]\le (1+32768\alpha^2)(EX)^2.
$$

The Lean theorem uses an equivalent recursive cut inequality instead of the probability notation: at a first stopped node use variance decomposition and the lower bound on mean absolute deviation; at a non-stopped node average the inequalities from its children. The top-level theorem is universal over finite binary trees of rational leaf values satisfying the same conditions, with no numerical cutoff. Its three axiom reports contain only propext, Classical.choice and Quot.sound. Local strict warning-as-error compilation and independent kernel replay PASS on Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a.

## 6. Compose the chunk moments and recover many individually heavy entries

First, $n\ge m^2$. Otherwise $s=\lfloor\log_m n\rfloor=1$, and the [earlier heavy-tree theorem](weak-avoidance-heavy-tree-agent70.md) implies $\delta>\varepsilon^3/24\ge1/192$, impossible for $\delta\le10^{-4}$. Set $r=\lfloor\log_2(n/m^2)\rfloor$, $L=m^2 2^r$, $H=\lfloor\log_2 m\rfloor\ge1$ and $J=\lceil r/H\rceil$ (J=0 if r=0). Since $n/2<L\le n$, either the prefix or suffix P of length L has mass $S_P\ge S/2$.

Partition P by $r$ binary levels into $2^r$ equally long coarse blocks of width $m^2$, chunking the levels into J successive groups of at most H levels. At each chunk, conditional on its parent, the normalized child densities have mean 1 and second moment at most $Q=1+32768\alpha^2$. For the final coarse block density X divided by the root average $S_P/L$, we obtain $EX=1$ and

$$
EX^2\le Q^J.
$$

Indeed each normalized full density is the product of successive relative child densities; condition on the preceding chunks to multiply the second-moment bound by at most Q. This only uses a finite tree and exact equal leaf lengths.

Let p be the fraction of coarse blocks whose normalized density is at least 1/2. Their expectation contribution is at least 1/2 (the complement contributes at most 1/2); Cauchy-Schwarz gives $1/2\le \sqrt{pEX^2}$, so $p\ge1/(4Q^J)$.

Within each such coarse block of length $m^2$, the exact m-ary heavy-tree lemma (two literal m-splits) gives strictly more than $\varepsilon^2 m^2$ entries with mass at least $\varepsilon^2$ times that block's own mean. The block mean is at least $S_P/(2L)\ge S/(4n)$, so each of these entries is at least $\varepsilon^2 S/(4n)$. Distinct coarse blocks are disjoint. The total count of these entries is strictly greater than

$$
\varepsilon^2 p L\ge \frac{\varepsilon^2L}{4Q^J}>\frac{\varepsilon^2n}{8Q^J}.
$$

If $\delta\le\varepsilon^2/(8Q^J)$, all these entries are delta-heavy, and their count exceeds $\delta n$. Hence the following finite-length lower bound holds:

$$
\boxed{\delta>\frac{\varepsilon^2}{8(1+32768(1-\varepsilon)^2)^{\lceil r/\lfloor\log_2m\rfloor\rceil}}}.
$$

There is no appeal to square roots of integer masses in this argument except the elementary Cauchy-Schwarz inequality, which can equivalently be squared.

## 7. Extract the uniform order

Because $\varepsilon\ge1/2$, $\delta\le10^{-4}<32^{-2}$, and $\log Q\le32768\alpha^2$, the finite-length inequality gives
$J>\log(1/\delta)/(65536\alpha^2)$. In the small-alpha range this right side exceeds 2. Thus $J-1\ge J/2$ and $r\ge H(J-1)$. Also $H\ge(\log_2 m)/2$. It follows that

$$
\log n\ge r\log2\ge
\frac{\log m\,\log(1/\delta)}{262144\alpha^2}.
$$

For $1/512\le\alpha\le1/2$, use the earlier exact heavy-tree lower bound at arbitrary n:
$\delta>\varepsilon^{\lfloor\log_m n\rfloor+2}/24$. Since $\delta\le10^{-4}<\varepsilon^4/576$ throughout $\varepsilon\ge1/2$, it gives
$\log n\ge\log m\log(1/\delta)/(2\log(1/\varepsilon))$.
Here $\log(1/\varepsilon)\le\log2$ and $\alpha^2\ge512^{-2}$, yielding the desired coefficient $1/400000$. This proves the lower theorem uniformly. The upper proof was given above.

## Verification scope and priority

The complete displayed proof is for arbitrary positive real tuples, all valid integral offsets and widths, not just m-adic n or aligned groupings. The new key abstract variance lemma is fully kernel-checked over rationals; the exact m-ary heavy-tree and threshold monotonicity are fully kernel-checked over naturals/rationals in [SparseTree70.lean](../sims/SparseTree70.lean). The interval geometry, conditional composition, logarithmic extraction, and real application are established analytically here; they are not yet claimed to have end-to-end Lean certification. All earlier author/reviewer credit and the original prior-implied status remain unchanged. The quantitative result requires independent review and a distinct priority assessment; the finite stopping argument is a standard type of oscillation technique, not itself claimed as an original general theory.
