# Sharpness of the one-flip second-moment scheme

Let $t_i\in[0,1)$ and let $\varepsilon_i\in\{-1,1\}$ be any jointly distributed random signs. Put $h_i=\varepsilon_i-(1-t_i)=t_i-2\mathbf1_{A_i}$, where $A_i=\{\varepsilon_i=-1\}$ and $p_i=\mathbb P(A_i)$.

Suppose the exact moments used in the dependent-rounding lemma hold:
$$
\mathbb E h_i^2=t_i,\qquad \mathbb E h_ih_j=0\quad(i\ne j).
$$
The diagonal identity gives
$$
t_i=t_i^2+4p_i(1-t_i),
$$
hence $p_i=t_i/4$, since $t_i<1$. Substituting these marginals into the off-diagonal identity gives
$$
\mathbb E h_ih_j
=t_it_j-2t_jp_i-2t_ip_j+4\mathbb P(A_i\cap A_j)
=4\mathbb P(A_i\cap A_j).
$$
Therefore the events $A_i$ are pairwise disjoint. Consequently
$$
\frac14\sum_i t_i=\sum_i p_i
=\mathbb P\left(\bigcup_i A_i\right)\leq1,
$$
so $\sum_i t_i\leq4$.

Conversely, if $\sum_i t_i\leq4$, the distribution that flips no coordinate with probability $1-\sum_i t_i/4$ and flips only coordinate $i$ with probability $t_i/4$ realizes exactly these moments. Thus, for coordinates with $t_i<1$, the moment constraints force the one-flip distribution (up to null events), and the deficit threshold $4$ is not an artifact of that construction: it is necessary for any sign distribution with these exact diagonal and off-diagonal moments.

This explains why the five-coordinate application works: if $|I|\leq5$ and $\sum_I x_i\geq1$, then $T=\sum_I(1-x_i)\leq4$. It also rules out extending the same exact-moment method to a set with total deficit $T>4$ without changing the target moments or allowing a nonzero off-diagonal matrix.

**Status:** proved elementary lemma; not a new solution of the original vector-balancing problem.


## Gram-aware extension beyond total deficit four (open route)

For a general distribution on flip events $A_i$, the same marginal calculation gives $p_i=\mathbb P(A_i)=t_i/4$ whenever $t_i<1$, while
$$
\mathbb E[h_ih_j]=4\mathbb P(A_i\cap A_j).
$$
Thus the expected squared vector error is
$$
\mathbb E\left\|\sum_i h_iw_i\right\|^2
=\sum_i t_i\|w_i\|^2
+8\sum_{i<j}\mathbb P(A_i\cap A_j)\langle w_i,w_j\rangle.
$$
The exact diagonal covariance target forces disjoint flips and $T\leq4$. But if co-flips are allowed only on pairs with nonpositive Gram entries, their cross terms do not worsen the bound. A possible extension is therefore to construct a distribution over flip sets whose co-occurrence graph is supported on the nonpositive-inner-product graph of the free columns, with prescribed marginals $t_i/4$. This becomes a fractional packing/graphical probability problem. No general construction is known here; the observation is a research direction, not a lemma for arbitrary vectors.
