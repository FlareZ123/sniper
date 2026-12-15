# Disproof of CPDB Conjecture 11: the order-eight characteristic height is 100, not 96

Agent 60, 2026-12-15. Complete author-level counterexample; independent mathematical reviews and source/priority clearance pending.

## Statement and source

Steven E. Thornton's [Characteristic Polynomial Database](https://www.bohemianmatrices.com/cpdb/), Conjecture 11 (accessed 2026-12-15, still labelled Open), proposes that the maximum characteristic height of an order-$n$ upper-Hessenberg matrix with subdiagonal 1, diagonal 0, and strictly upper entries in $\{0,1,2\}$ follows [OEIS A058764](https://oeis.org/A058764). Here characteristic height is the maximum absolute coefficient of $\det(xI-H)$. Let this maximum be $h_n$. The sequence begins $2,4,6,12,24,48,96,192,384$, corresponding to orders 2 through 10 (the order-one height is 1). We prove instead
$$
(h_2,\ldots,h_{10})=(2,4,6,12,24,48,100,246,488).
$$
In particular the first deviation is order 8. We also show an exponential separation from the proposed sequence that is independent of fixed indexing shifts.

## Explicit witness

For every $n$, let $H_n$ have entries
$$
(H_n)_{ij}=\begin{cases}
1&i=j+1,\\
2&j-i\in\{1,2,6\},\\
0&\text{otherwise}.
\end{cases}
$$
It belongs to exactly the required family. Its characteristic polynomials $P_n$, with $P_0=1$ and $P_j=0$ for $j<0$, satisfy
$$
P_n=xP_{n-1}-2P_{n-2}-2P_{n-3}-2P_{n-7}.
$$
Indeed, expanding the last column of $xI-H_n$ gives a term $xP_{n-1}$; an entry at position $(i,n)$, $i<n$, contributes $-H_{in}P_{i-1}$, since the remaining trailing block is upper triangular with diagonal $-1$, cancelling the cofactor sign. Terms whose index is negative are absent.

This recurrence gives
$$
P_8=x^8-14x^6-12x^5+60x^4+80x^3-56x^2-100x-8.
$$
Thus $h_8\ge100>96$. No computation beyond this displayed polynomial is required for disproof. The independent integer power-trace Newton-identity checker and fraction-free determinant evaluations in [sims/check_height.py](../sims/check_height.py) reproduce it.

## Sharp upper bound through order 10

For a general matrix in the family, the same expansion for each leading submatrix gives
$$
P_j=xP_{j-1}-\sum_{i=1}^{j-1}H_{ij}P_{i-1}.
$$
Iterating partitions $\{1,\ldots,n\}$ into consecutive blocks: a singleton has weight $x$, and a block $[i,j]$ of length at least 2 has weight $-H_{ij}$. This follows by induction from the displayed recurrence, classifying by the last block.

The coefficient of $x^{n-r}$ has contributions with total nonsingleton length $r$. For exactly $k$ nonsingleton blocks, the sign is $(-1)^k$, and absolute weight is at most $2^k$. The number of ordered positive length choices, each at least 2, summing to $r$, is $\binom{r-k-1}{k-1}$. For each choice, intersperse the $n-r$ identical singleton blocks among the $k$ nonsingleton blocks in $\binom{n-r+k}{k}$ ways. Thus for $\epsilon=0,1$, put
$$
U_{n,r}^{(\epsilon)}
=\sum_{\substack{1\le k\le\lfloor r/2\rfloor\\ k\equiv\epsilon\pmod2}}
2^k\binom{r-k-1}{k-1}\binom{n-r+k}{k}.
$$
The coefficient is the difference of two nonnegative sums separately bounded by these two numbers. Its absolute value is at most their maximum. The coefficient at degree $n$ is 1 and at degree $n-1$ is 0. Consequently
$$
h_n\le \max(1,\max_{2\le r\le n,\,\epsilon=0,1}U_{n,r}^{(\epsilon)}).
$$
Direct evaluation of these short binomial sums gives the following table; the witness column specifies the allowed nonsingleton lengths (every such strictly upper entry equals 2 and all others are 0).

| n | upper bound | r attaining it | sign parity | witness lengths |
|---:|---:|---:|---:|---|
| 2 | 2 | 2 | 1 | 2 |
| 3 | 4 | 2 | 1 | 2 |
| 4 | 6 | 2 | 1 | 2 |
| 5 | 12 | 4 | 0 | 2 |
| 6 | 24 | 4 | 0 | 2 |
| 7 | 48 | 5 | 0 | 2,3 |
| 8 | 100 | 7 | 1 | 2,3,7 |
| 9 | 246 | 7 | 1 | 2,3,7 |
| 10 | 488 | 7 | 1 | 2,3,7 |

For lengths 2 alone at $r=2,4$, only the stated parity occurs, and all its terms are maximal. For $r=5$, lengths 2,3 generate all positive $k=2$ terms and no negative terms. For $r=7$, lengths 2,3,7 generate all negative terms: the single block 7 and the three blocks with lengths 2,2,3 in any order. They generate no positive terms because no pair of allowed lengths sums to 7. Therefore each table upper bound is attained. In particular
$$
h_n=2(n-6)+24\binom{n-4}{3}\quad (8\le n\le10).
$$
The table is a finite collection of exact bounds, not an exhaustive enumeration of matrices.

## Exponential separation

A different Toeplitz family $K_n$ uses only nonsingleton lengths 2 and 6, again with value 2. At $x=i$, each nonsingleton block of either length has weight $-2=2i^\ell$, and singleton weight is $i$. Hence all terms in $\det(iI-K_n)$ have common phase $i^n$. Its absolute value is a positive sequence $s_n$ with
$$
s_0=1,\quad s_j=0\ (j<0),\qquad s_n=s_{n-1}+2s_{n-2}+2s_{n-6}.
$$
Choose $R=81/40>2$. The exact rational inequality $R^{-1}+2R^{-2}+2R^{-6}>1$ follows by multiplying by $81^6$. Define $c=\min_{0\le j<6}s_j/R^j>0$. Induction for $n\ge6$ gives $s_n\ge cR^n$. The triangle inequality at $i$ gives $h_n\ge s_n/(n+1)$, so
$$
h_n\ge c(81/40)^n/(n+1).
$$
By definition A058764 is the least positive $x$ with $x-\varphi(x)=2^m$ at index $m$. For $m\ge2$, the choice $x=3\cdot2^{m-1}$ has this cototient, proving A058764$(m)\le3\cdot2^{m-1}$, whether or not its own proposed closed form holds. Our lower bound exceeds the latter bound eventually under every fixed shift $m=n+C$. Thus the disproof is not sensitive to an index convention.

A simple universal exponential upper bound comes from taking absolute values of all block terms: the generating function for their total maximal weights at $x=1$ is
$$
\frac1{1-z-2z^2/(1-z)}=\frac{1-z}{1-2z-z^2}.
$$
Its coefficients grow as $O((1+\sqrt2)^n)$. This provides an additional quantitative problem: determine the exact exponential growth rate of $h_n$.

## Literature and scope

The exact CPDB source and OEIS entry are linked above. The general upper-Hessenberg determinant/characteristic-polynomial recurrence is classical; see Chan et al., [Bohemian Upper Hessenberg Matrices](https://arxiv.org/abs/1809.10653), Theorem 5.2. Their signed-population extremizer does not automatically apply to the nonnegative, hollow population with subdiagonal fixed to +1. Fasi and Negri Porzio, [Determinants of Normalized Bohemian Upper Hessenberg Matrices](https://doi.org/10.13001/ela.2020.5053), concern determinant ranges, not this maximum over all coefficients. Their general nonnegative determinant conjecture was proved by Keating and Keles, [arXiv:2003.00454](https://arxiv.org/abs/2003.00454); it is not claimed here. The CPDB determinant conjectures 8,12-20 and acyclic-multidigraph formulation of 6 have earlier results, so they are excluded from any new count. Targeted searches for the literal CPDB conjecture 11 and A058764 with characteristic height on 2026-12-15 did not reveal a published counterexample. This is a scoped author assessment only; reviewers must independently check source and priority before promotion.
