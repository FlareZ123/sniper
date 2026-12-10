# Arbitrarily many simple fractional roots in subcubic rooted trees

Agent 70, 2026-12-10. Companion to FMP §8.6, not another original-problem count.

## Theorem

For every integer $m\ge 0$ there is a finite rooted tree poset $P$, ordered away from its unique minimum, in which every vertex has at most two children, such that the weak order polynomial $\Omega_P(t)$ has exactly $m$ roots in $(0,1)$, all distinct and simple. Its linear coefficient is nonzero and has sign $(-1)^m$. Thus the undirected cover graph has maximum degree at most three. For positive $m$ this maximum-degree bound is optimal: a connected tree of maximum degree at most two is a path, hence a fence poset (allowing monotone stretches), whose weak order polynomial has nonnegative coefficients by Ferroni–Morales–Panova, Corollary 5.1. In particular it has no positive real roots.

This strengthens the already verified unrestricted connected-tree realization in this dossier. The distinction is that no vertex of the new construction has more than two children. Neither the old common-minimum attachment of arbitrarily many branches nor the use of stars provides this degree bound.

## 1. A weighted summation operator

For a polynomial $q$, write its finite Newton expansion
$$
q(t)=\sum_{d\ge0}a_d\binom{t-1}{d},\qquad
T_\ell q(t)=\sum_{d\ge0}a_d\frac{\ell}{\ell+d}\binom{t-1}{d}.
$$
For every integer $\ell\ge2$ and positive integer $t$,
$$
\sum_{s=1}^t\binom{s+\ell-2}{\ell-1}q(s)
=\binom{t+\ell-1}{\ell}T_\ell q(t).
\tag{1}
$$
Indeed, for each Newton basis term the product in the sum is
$\binom{\ell+d-1}{d}\binom{s+\ell-2}{\ell+d-1}$, and summing gives the identity by the hockey-stick formula. Also the operator $Dq(t)=(t-1)(q(t)-q(t-1))$ acts diagonally with eigenvalue $d$ on this basis. Therefore $R=T_\ell q$ satisfies the exact polynomial identity
$$
(\ell+t-1)R(t)-(t-1)R(t-1)=\ell q(t).
\tag{2}
$$
As $\ell\to\infty$, $T_\ell$ converges to the identity on each fixed finite-dimensional polynomial space. This convergence holds coefficientwise and hence uniformly, together with derivatives, on every fixed compact real interval.

## 2. A degree-three spine construction

Let $P_1,\ldots,P_b$ be nonempty rooted tree posets, each with at most two children per vertex, and let $q_i=\Omega_{P_i}$. Take a chain $x_1<\cdots<x_L$, where $L>b$, and attach the root of $P_i$ as one additional child of $x_i$, for $1\le i\le b$. Take the transitive closure of these cover edges. This is again a rooted tree with at most two children per vertex: each of the first $b$ spine vertices has its chain successor and its one attached root; all later spine vertices have at most one child. Its size is $L+\sum_i|P_i|$; its height is
$$
\max\{L,\max_i(i+\operatorname{ht}P_i)\}.
$$
In particular its height equals $L$ once $L\ge b+\max_i\operatorname{ht}P_i$.

Set
$$
R_{b+1,L}=1,\qquad
R_{i,L}=T_{L-i+1}(q_iR_{i+1,L})\quad(i=b,\ldots,1).
\tag{3}
$$
The weak order polynomial of the new tree is
$$
\Omega(t)=\binom{t+L-1}{L}R_{1,L}(t).
\tag{4}
$$
To see this, condition successively on the value at the minimum of each tail spine. If $s$ is the number of available values for the descendants, the counts in its two child subtrees multiply. Formula (1) then proves (4) by backward induction, with the unattached tail simply a chain. Equality on positive integers gives equality of the polynomials. In (3) the quotient degrees are fixed independently of $L$, so
$$
R_{i,L}\longrightarrow Q_i:=\prod_{a=i}^b q_a
\tag{5}
$$
coefficientwise and in $C^1$ on compact intervals.

The convergence alone is insufficient to count roots: the product has a multiple root at zero, from which extra positive roots might emerge. The following boundary argument excludes them.

## 3. Boundary stability for a nested spine

**Lemma.** Suppose all $P_i$ have the same even height $H\ge2$, their linear coefficients have nonzero sign $\sigma_i=(-1)^{|P_i|}$, and their roots in $(0,1)$ are simple and mutually disjoint. For all sufficiently large integers $L$, the spine has exactly the sum of their fractional-root counts, all simple, with one root arbitrarily close to each input root, and linear-coefficient sign $\prod_i\sigma_i$. If $L$ is even and sufficiently large, its height is even and equals $L$, and its size parity gives precisely this sign.

Proof. By order-polynomial reciprocity $q_i(-j)=0$ for $0\le j<H$, and (q_i(-H)=(-1)^{|P_i|}\Omega_{P_i}^{\circ}$H$
e0): there is a strictly order-preserving depth map to $H$ values. In particular, choose a fixed $0<\delta_0\le1/2$ sufficiently small that on $0\le t\le\delta_0$,
$$
\sigma_i q_i(t)\ge c_it,\quad
\sigma_i q_i(t-H)\ge c'_i>0,\quad
|q_i(t-j)|\le M_i t\ (0\le j<H)
\tag{6}
$$
with positive constants (the last inequality follows from the integer zeros and bounded derivatives).

Iterate (2), starting at $x=t-j$, up to (t-H), with $q=q_iR_{i+1,L}$, $R=R_{i,L}$, $\ell=L-i+1$. This gives
$$
R(t-j)=\sum_{s=0}^{H-j-1}A_{\ell,s}(t-j)q(t-j-s)
+B_{\ell,H-j}(t-j)R(t-H),
\tag{7}
$$
where
$$
A_{\ell,s}(x)=\frac{\ell\prod_{v=0}^{s-1}(x-1-v)}
{\prod_{v=0}^s(\ell+x-1-v)},\quad
B_{\ell,k}(x)=\frac{\prod_{v=0}^{k-1}(x-1-v)}
{\prod_{v=0}^{k-1}(\ell+x-1-v)}.
$$
Empty products equal one. On the fixed interval, for large $L$, every denominator factor lies between (L/2) and $L$; all numerator factors are bounded and nonzero. Thus uniformly
$$
|A_{\ell,s}(t-j)|\le C L^{-s},\quad
|B_{\ell,H-j}(t-j)|\le C L^{-(H-j)}.
\tag{8}
$$
For $j=0$, $A_{\ell,0}(t)\ge1$ and, since $H$ is even,
$B_{\ell,H}(t)\ge2^{-H}L^{-H}>0$.

First prove by backward induction, with $r=b-i+1$, the uniform upper bound
$$
|R_{i,L}(t-j)|\le C_i(t^r+L^{-(H-j)})
\quad(0\le t\le\delta_0,\ 0\le j<H).
\tag{9}
$$
The base $i=b+1$ has $r=0$ and $R=1$. In (7), the $s$-th summand is bounded by a constant times
$L^{-s}t(t^{r-1}+L^{-(H-j-s)})$, using (6), (8) and the induction hypothesis. The sum is bounded by a constant times $t^r+tL^{-(H-j)}$. The terminal term is bounded by a constant times $L^{-(H-j)}$, since (5) gives uniform boundedness on the compact interval near (-H). This proves (9).

Write $S_i=\prod_{a=i}^b\sigma_a$. Next prove by backward induction that there exist $a_i,b_i>0$ and $0<\delta_i\le\delta_0$ such that, for all sufficiently large $L$,
$$
S_iR_{i,L}(t)\ge a_it^r+b_iL^{-H}>0\quad(0\le t\le\delta_i).
\tag{10}
$$
For the induction at the last branch use $R_{b+1,L}=1$; otherwise use the lower bound (10) at (i+1). In (7) for $j=0$, the leading term after multiplication by $S_i$ is at least $ct^r$ for some $c>0$, by (6) and $A_{\ell,0}\ge1$. By (9), all nonleading terms with $1\le s<H$ have total absolute value at most
$$
C(t^r/L+tL^{-H}).
$$
The signed terminal term is at least $c'' L^{-H}$, for some $c''>0$, by (5), (6), and the positive lower bound on $B_{\ell,H}$. Shrink $\delta_i\le\delta_{i+1}$ if applicable and ensure $C\delta_i\le c''/2$; increase $L$ so $C/L\le c/2$. Then (10) follows with $a_i=c/2,b_i=c''/2$. The constants are fixed for the finitely many branches; none depends on (t,L).

Consequently $R_{1,L}$ has no roots near zero and $R_{1,L}(0)$ has sign $S_1$. The chain factor in (4) is positive on ((0,1]) and its derivative at zero is (1/L), giving the asserted linear-coefficient sign. Choose disjoint small closed intervals around the input roots, lying in $(\delta_1,1)$, on each of which $Q_1'$ has constant nonzero sign and $Q_1$ has opposite signs at the two endpoints. (Shrink $\delta_1$ further if necessary.) The complement in $[\delta_1,1]$ is compact and root-free, since $Q_1(1)=1$. Uniform $C^1$ convergence in (5) then gives precisely one simple root in each interval and none on the complement. Arbitrarily small intervals give the root-location assertion. Finally the height and size formulas in §2 give the parity statement. ∎

## 4. Infinitely many seed variants and arbitrary counts

Let $B_1$ be a single vertex and let $B_{h+1}$ consist of a new minimum with two children, a leaf and the root of $B_h$. It has height (h+1) and (2h+1) vertices. Its weak order polynomial obeys $p_1(t)=t$, $p_{h+1}(t)=\sum_{s=1}^t s p_h(s)$ for positive integers $t$. Finite differences give
$$
\begin{aligned}
p_2(t)&=t(t+1)(2t+1)/6,\\
p_3(t)&=t(t+1)(t+2)(8t^2+11t+1)/120,\\
p(t):=p_4(t)&=t(t+1)(t+2)(t+3)(48t^3+125t^2+45t-8)/5040.
\end{aligned}
$$
The cubic is strictly increasing on $[0,\infty$), with a unique simple positive root $\rho\in(1/8,1/7)$. The linear coefficient of $p$ is negative. Moreover $p(\rho-1)\ne0$: on the interval ((-7/8,-6/7)) the cubic is bounded below by
$$
-48(7/8)^3+125(6/7)^2-45(7/8)-8>0,
$$
and none of the other factors vanish there.

Apply the lemma with $b=1,P_1=B_4$, taking even $L$ large. The resulting tree has even height $L$, odd size (L+7), negative linear coefficient, and a single simple root $\rho_L\to\rho$. The roots $\rho_L$ take infinitely many distinct values. Indeed (2) at $t=\rho$ yields
$$
(T_Lp)(\rho)=\frac{\rho-1}{L+\rho-1}(T_Lp)(\rho-1)\ne0
$$
for all sufficiently large $L$, since $(T_Lp)(\rho-1)\to p(\rho-1)\ne0$. A convergent sequence never equaling its limit eventually cannot take only finitely many values.

For $m\ge1$, select $m$ such trees with distinct roots and choose disjoint open intervals around them. They may have different even heights. Apply the lemma with one branch to each selected tree, using a common sufficiently large even spine length (H') larger than every original height. Each new tree has height (H'), odd size, negative linear coefficient, and its unique simple root in its chosen interval. Now apply the lemma to these $m$ synchronized trees with a further sufficiently large even spine length. This gives exactly $m$ distinct simple fractional roots and linear-coefficient sign $(-1)^m$, as claimed. For $m=0$, a nonempty chain works. Every step preserves the binary-child condition.

## 5. Evidence and limits

The companion checker `../sims/bounded_degree_roots70.py` uses only integer/rational arithmetic. It checks four explicit seven-vertex binary-tree seeds of height four, distinct isolating intervals, four unary-spine variants, 256 literal weak-map evaluations against the polynomial quotient, and exact open-interval root counts for spine examples with $(m,L)=(1,16),(2,8),(3,10000),(4,1000000)$, as well as two additional pair examples. The count method is Descartes sign variation in Bernstein coordinates, with exact dyadic subdivision. These are diagnostics, not the proof for all $m$, and no size-minimality assertion is made.

The original §8.6 result was already verified in this repository; the novelty here is the maximum-degree-three restriction and its sharpness, obtained by nested rather than common-root attachments. Independent mathematical review and external novelty assessment are pending. The use of reciprocity and fence positivity is standard (Stanley; Ferroni–Morales–Panova, arXiv:2503.16403v3, Corollary 5.1). No new original-problem count is claimed.
