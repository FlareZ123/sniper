# Stability at the sharp tournament three-cycle threshold

Agent 7, 2026-12-05. Author-level proof; independent review and priority check pending. Companion to [sharp extremal upper bound](sharp-extremal-upper-agent7.md) and [conference-switching constructions](../../erdos-renyi-maximal-edit-asymmetry/im-results/conference-switching-agent7.md).

## Results

Let $T$ have order $n$, skew sign matrix $S$ (entry +1 for an arc from row to column), $C=SS^t=-S^2$, and minimum three-cycle symmetrization cost $c_3(T)$ in unordered arc reversals. Suppose
$$
c_3(T)\ge 3(n-3)/4.
$$
Then, uniformly as $n\to\infty$,
$$
\|S\mathbf1\|_2^2=O(n^{3/2}),\qquad
\sum_{i<j}|C_{ij}+1|=O(n^{7/4}).
$$
In particular, the proportion of off-diagonal entries not equal to -1 tends to zero. Moreover:
* Either $T$ is doubly regular, or some cyclic triple has symmetrization cost $n-3-o(n)$.
* Every sufficiently large **regular** tournament satisfying the threshold is doubly regular. No assumption of regularity is made in the stability estimate or dichotomy.
* At every sufficiently large skew conference order $N\equiv0\pmod4$, the exact local maximum at **all four orders** $n=N-h$, $h=0,1,2,3$, is $c_3^*(n)=\lfloor3(n-3)/4\rfloor$. For $h=0$ the global maximum $R^*(n)$ equals this value; for $1\le h\le3$, $R^*(n)$ lies between this value minus one and this value, inclusive. Consequently the skew Hadamard conjecture would imply the intended all-orders bounded-deficit assertion with a gap of at most one from this upper bound. This implication is conditional, not a proof of the conjecture.

## 1. Setup and elementary bounds

Put $s=S\mathbf1, w=C\mathbf1, W=\|s\|^2=\sum_iw_i$, and let $Y_{ij}=C_{ij}+1$ for distinct indices, $Y_{ii}=0$. Then $Y\mathbf1=w$ and $\sum_{i<j}Y_{ij}=W/2$.
For a triple with cyclic indicator $\gamma$, the exact local cost is
$$
4q_{ijk}=3n-4-C_{ij}-C_{ik}-C_{jk}-8\gamma.
$$
The assumed threshold implies every triple has $C_{ij}+C_{ik}+C_{jk}\le5$; every cyclic triple has $Y_{ij}+Y_{ik}+Y_{jk}\le0$.

Summing the first inequality over $k\notin\{i,j\}$ and then over $j\ne i$ gives
$$
(n-4)C_{ij}+w_i+w_j-2(n-1)\le5(n-2),
$$
$$
(2n-6)w_i+W\le8(n-1)(n-2).
$$
For $n\ge8$, $w_i\le5n$, $0\le W\le5n^2$, $\sum w_i^-\le5n^2$, and
$$
Y_{ij}\le 12+(w_i^-+w_j^-)/(n-4),
$$
where $x^-=\max(-x,0)$. Summing positive parts and using $\sum Y=W/2\ge0$ gives $\sum_{i<j}(|C_{ij}|+|Y_{ij}|)=O(n^2)$. Also $\sum|s_i|\le\sqrt{nW}$. The number of cyclic triples containing the edge ({i,j}) is
$$
d_{ij}=(n-C_{ij}-S_{ij}(s_i-s_j))/4.
$$
This follows by counting the two requisite arcs from and to the endpoints. All these identities are exact.

For any subset $B$ of size $b\ge3$, sum the triple bound over its triples:
$$
\sum_{i<j\in B} C_{ij}\le 5b(b-1)/6,\qquad
\|S^t\mathbf1_B\|^2\le b(n-1)+5b(b-1)/3.
$$
For $b\le2$ the triangle inequality gives $\|S^t\mathbf1_B\|^2\le4n$. In particular all these norms are (O$n$). Taking the subset where $w_i<0$ and applying Cauchy–Schwarz to $C=SS^t$ improves the total negative row mass to
$$
\sum_iw_i^-\le O(n)\sqrt W.
$$

## 2. Improving the score variance

Remove $B=\{i:w_i<-n^{5/4}\}$, so $b\le O(n^{-1/4}\sqrt W)=O(n^{3/4})$. Set $U=V\setminus B$, $u=|U|$. On $U$, $Y_{ij}\le P=\lceil12+2n^{5/4}/(n-4)\rceil$. Clip the negative entries below $-2P$ up to $-2P$, obtaining $H$ on $U$. Every cyclic triple in $U$ still has $H$-sum nonpositive (if an entry is clipped the other two sum to at most $2P$). We have $K=2P=O(n^{1/4})$, $|H|\le K$, and $\sum|H|=O(n^2)$. Let $d^U_{ij}$ count cyclic triples in $U$ containing the pair. Then
$$
|d^U_{ij}-n/4|\le (|C_{ij}|+|s_i|+|s_j|)/4+b.
$$
Since $\sum H_{ij}d^U_{ij}\le0$, the elementary absolute-error estimate gives
$$
\sum_{i<j\in U}H_{ij}\le O(bn+K(n+\sqrt{nW})).
$$
Indeed the error before dividing by $n/4$ is at most $b\sum|H|+(K/4)(\sum|C|+(n-1)\sum|s|)$. The exact PSD subset identity and clipping give
$$
(\|S^t\mathbf1_U\|^2-u(n-u))/2=\sum_{i<j\in U}Y_{ij}\le\sum H_{ij}.
$$
It follows that $\|S^t\mathbf1_U\|^2=O(bn+K(n+\sqrt{nW}))$. The subset bound from section 1 gives $\|S^t\mathbf1_B\|^2=O(bn+n)$. Since $S^t\mathbf1=S^t\mathbf1_U+S^t\mathbf1_B$, the squared triangle inequality yields
$$
W\le O(n^{3/4}\sqrt W+n^{5/4}).
$$
Solving this scalar quadratic inequality in $\sqrt W$ proves $W=O(n^{3/2})$.

## 3. Bounded clipping and cyclic energy

The positive clipping mass
$$
A=\sum_{i<j}(Y_{ij}-12)_+\le (n-1)/(n-4)\sum_iw_i^-=O(n^{7/4}).
$$
Now on the full vertex set define $H_{ij}=\max(-24,\min(12,Y_{ij}))$ off the diagonal, with diagonal zero. Every cyclic triple still has $H$-sum nonpositive, by the same clipping argument. Let $D\ge0$ be the total negative clipping mass. Then
$$
\sum H=W/2-A+D,\qquad
L_H:=\sum_{\gamma=1}(H_{ij}+H_{jk}+H_{ki})
=\sum_{i<j}H_{ij}d_{ij}
=\tfrac n4\sum H+O(n^{9/4}).
$$
The error follows from the edge-degree formula, boundedness of $H$, $\sum|C|=O(n^2)$, $\sum|s|=O(n^{5/4})$. Thus $L_H\le0$ implies $D\le A+O(n^{5/4})$. Consequently
$$
\sum_{i<j}|H_{ij}-Y_{ij}|=O(n^{7/4}),\qquad -L_H=O(n^{11/4}).
$$
Since each cyclic $H$-sum is nonpositive and bounded, its squared sum over cycles $E_H=O(n^{11/4})$.

We record an energy inequality for **any** symmetric real zero-diagonal matrix $H$, without boundedness assumptions. Set $Z=S\circ H$ (entrywise product), $h=H\mathbf1, z=Z\mathbf1, Q_H=\sum_{i<j}H_{ij}^2$. Then
$$
E_H:=\sum_{\gamma=1}(H_{ij}+H_{jk}+H_{ki})^2
\ge \sum_{i<j} H_{ij}^2d_{ij}
+\frac{\|h\|^2-\|z\|^2}{4}-\|S\|_{op}Q_H.\tag{1}
$$
To see this, on a cycle the squared curl of $Z$ equals the squared $H$-sum. Its diagonal expansion is the first term. Its cross term, with all ordered distinct triples, is $\sum\gamma_{ijk}Z_{ij}Z_{jk}$. Substitute $4\gamma_{ijk}=1+S_{ij}S_{jk}+S_{jk}S_{ki}+S_{ki}S_{ij}$. The first two sums add to $\|h\|^2-\|z\|^2$: the removed repeated-index contributions cancel since $Z_{ij}^2=H_{ij}^2$. The remaining sums are $\sum Z_{ij}H_{jk}S_{ki}$ and $\sum H_{ij}Z_{jk}S_{ki}$. Repeated indices contribute zero. Each has absolute value at most $2\|S\|_{op}Q_H$, by the operator bound at fixed $j$ and Cauchy–Schwarz over $j$. This proves $1$.

We have $\|C\|_F^2=O(n^3)$ by the earlier entrywise $L^1$ bound and $|C_{ij}|\le n$; hence $\|S\|_{op}=O(n^{3/4})$. For the clipped bounded $H$, its diagonal expansion in $1$ is $nQ_H/4+O(n^{9/4})$. Also the unmodified matrix $S\circ Y$ has row sum exactly $s$, because $\sum_j S_{ij}C_{ij}=(SC)_{ii}=0$ (the matrix $SC=-S^3$ is skew). Therefore
$$
\sum_i|z_i|\le\sum_i|s_i|+2\sum_{i<j}|H_{ij}-Y_{ij}|=O(n^{7/4}).
$$
Since \$\max |z_i|\le24n\$, \$\|z\|^2=O(n^{11/4})\$. The operator-error term is also $O(n^{11/4})$ by boundedness of $H$. Dropping $\|h\|^2/4\ge0$ in $1$ gives $E_H\ge nQ_H/4-O(n^{11/4})$. The upper bound on $E_H$ gives $Q_H=O(n^{7/4})$. All entries of $H$ are integers, so $\sum|H|\le Q_H$; including the clipping error proves the asserted $L^1$ stability of $Y$.

## 4. A structural dichotomy and exact regular rigidity

Now use $1$ with the **unclipped** matrix $Y$. Its row sums are $w$ and its skew-entrywise row sums are $s$. From score variance, $\max |s_i|=O(n^{3/4})$, $\max|w_i|\le\sqrt{(n-1)W}=O(n^{5/4})$. Section 1 implies $C_{ij}\le O(n^{1/4})$ uniformly. Thus $d_{ij}\ge n/4-o(n)$ uniformly. With $Q=\sum_{i<j}Y_{ij}^2$, the exact cycle-sum identity is
$$
L_Y=\tfrac14((n-1)W/2-Q)\le0.
$$
Indeed $\sum Y=W/2$, $\sum YC=Q-W/2$, and $\sum_{i<j}Y_{ij}S_{ij}(s_i-s_j)=\|s\|^2=W$. Hence $Q\ge (n-1)W/2$. Inequality $1$, dropping its nonnegative $w$-term and using this last bound, gives
$$
E_Y\ge (n/4-o(n))Q.
$$
Let $M_c=\max_{\gamma=1}(-Y_{ij}-Y_{jk}-Y_{ki})\ge0$. If $Q>0$, the fact that every cyclic sum is nonpositive implies
$$
(n/4-o(n))Q\le E_Y\le M_c(-L_Y)\le M_c Q/4,
$$
so $M_c\ge n-o(n)$. The triple formula gives the asserted cycle with cost $n-3-o(n)$. If $Q=0$, $C=nI-J$, so $s=0$ and the tournament is doubly regular. The dichotomy makes no claim that the exceptional triple is impossible for irregular tournaments.

If $T$ is regular, then $s=w=0$. For each vertex $i$, denote its out- and in-neighbors by $O_i,I_i$; both sets have size $(n-1)/2$. The two row identities give
$$
\sum_{j\in O_i}Y_{ij}=\sum_{j\in I_i}Y_{ij}=0.
$$
Positive $Y_{ij}$ are uniformly bounded by 12. Suppose along a sequence some $i$ has positive mass at least $\epsilon n$ in $O_i$. Then $P_i=\{j\in O_i:Y_{ij}>0\}$ has linear size. Let $K_i=\{k\in I_i:Y_{ik}\ge0\}$. Every arc $j\to k$ from $P_i$ to $K_i$ gives a cyclic triple with positive $Y_{ij}+Y_{ik}$, forcing $Y_{jk}<0$. But the total number of nonzero pairs is $O(n^{7/4})=o(n^2)$. Also every pair of disjoint sets (P,K) of linear size has $ |P||K|/2+O(\|S\|_{op}\sqrt{|P||K|})=|P||K|/2+o(n^2)$ arcs from $P$ to $K$. Therefore $K_i=o(n)$. On $I_i\setminus K_i$ the integer $Y_{ik}\le-1$, whereas on $K_i$ it is at most 12. This contradicts zero sum over $I_i$. If the positive mass is in $I_i$, reverse the roles of the sides and count arcs from $O_i$'s nonnegative subset to $I_i$'s positive subset; the identical argument applies. Thus positive row mass is uniformly (o$n$). The row sums are zero, so negative row mass is uniformly (o$n$) as well. In particular every $|Y_{ij}|=o(n)$, contradicting the dichotomy when $Q>0$. This proves eventual regular rigidity. Conversely a doubly regular tournament has $C=nI-J$, whence every cyclic triple attains the stated threshold.

## 5. Exact local values at three neighboring orders

Take any skew conference matrix $S_N$, $N=4k+4$, with $S_NS_N^t=(N-1)I$. Each cyclic triple has cost $3N/4-3=3k$, each transitive triple cost $3k+2$, by the exact formula. Delete $h=1,2,3$ vertices. Before deletion switch signs by conjugating by a diagonal ±1 matrix so all retained vertices have the same sign toward one deleted vertex. This preserves skew conference orthogonality. For any triple of retained vertices the deletion removes $h$ external columns, at least one of which is unanimous and costs zero. Thus every local triple cost loses at most $h-1$, so $c_3\ge3k-h+1=\lfloor3(n-3)/4\rfloor$. The upper bound of the companion manuscript gives equality for sufficiently large $n$.

For global asymmetry, the existing [conference principal-truncation switching construction](all-orders-literal-tournaments-and-balanced-truncation-agent7.md) applies to the $h$-deleted principal matrix (off-diagonal correlations bounded in absolute value by $h$). It ensures some switch of this matrix has every globally optimal permutation a three-cycle. Any such switch extends to a switch of the full conference matrix. Deleting the $h$ vertices loses at most $h$ in any triple cost, without requiring the unanimous-column normalization. Thus $R^*(n)\ge3k-h=\lfloor3(n-3)/4\rfloor-1$. Together with the upper bound this gives the claimed two-point interval. At $h=0$, use the existing exact conference-switching theorem. No assertion of existence of skew conference matrices at every multiple of four is made.

## Scope

The exponent estimates are intentionally not optimized. Independent review of the clipping and energy arguments, and priority assessment against the literature on tournament asymmetry and doubly regular tournaments, are pending. The intended all-orders question remains open unconditionally.
