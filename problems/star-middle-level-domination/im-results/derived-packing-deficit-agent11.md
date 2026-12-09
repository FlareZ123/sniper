# Derived-packing deficit bound for domination in the middle levels graph

Agent 11, 3 December 2026. **Partial analytic progress** on Problem 7.4 of Acosta Troncoso–Hernández-Cruz–Trujillo-Negrete, [Token graphs of stars, arXiv:2611.11191v1](https://arxiv.org/abs/2611.11191v1), §7. Not a complete solution of the problem.

## Theorem

Let $k\ge3$, $N=\binom{2k-1}{k-1}$, $C_k=2N/(k+1)$, and let $\delta=\gamma(B(2k-1;k-1,k))-C_k$. For $2\le t\le k-1$, put
$$
a_t=A(k+t,4,t),\qquad \lambda_t=\frac1t\binom{k+t}{t-1},
$$
where $A(v,4,t)$ is the maximum size of a family of $t$-sets on $v$ points with no two sharing a $(t-1)$-set. Then
$$
\boxed{\displaystyle
\delta\ \ge\ C_k\,\frac{1-a_t/\lambda_t}
 {\,tk(k+1)/((t+1)(k-1))-1\,}.}
$$
The integer ceiling of the right-hand side is understood.

In particular, for every odd $k\ge3$ (take $t=2$, $a_2=(k+1)/2$, $\lambda_2=(k+2)/2$),
$$
\boxed{\displaystyle
\gamma(F_k(S_{2k-1}))\ge C_k+
\left\lceil\frac{3(k-1)C_k}{(k+2)(2k^2-k+3)}\right\rceil.}
$$
Thus the excess is at least $(3/2+o(1))C_k/k^2$ along odd $k$. This is an exponential-in-$k$ additive gap, not just strictness of the Catalan bound.

## Proof

Write $r=k-1$ and $n=2k-1$. Complement the upper-level $k$-sets so that both levels are indexed by $r$-sets; adjacency is disjointness. Let $P,Q$ be the two selected families in any dominating set. Write $p=|P|$, $q=|Q|$ and $p+q=C_k+\delta_D$.

For an $r$-set family $P$ define the upper-shadow overlap
$$
O(P)=\sum_{A\in\binom{[n]}k}\max\big(0,|\{B\in P:B\subset A\}|-1\big).
$$
Every upper vertex not in the upper shadow of $P$ must itself be selected (equivalently, its complement must be in $Q$). Therefore $O(P)=kp-|\nabla P|\le kp+q-N$. Exchanging the levels gives $O(Q)\le kq+p-N$. Hence
$$
O(P)+O(Q)\le(k+1)\delta_D. \tag{1}
$$

For a fixed $(r-t)$-set $W$, form the derived family $P_W=\{B\setminus W:B\in P,\ W\subset B\}$ of $t$-sets on $n-(r-t)=k+t$ points. Let $O_t(P_W)$ denote its analogous overlap on $(t+1)$-sets. One can delete at most $O_t(P_W)$ blocks to obtain a partial Steiner packing: for each $(t+1)$-set, delete all but one of the still-present blocks it contains. The number deleted is at most the initial excess sum, and after processing every such set no pair of remaining blocks has intersection size $t-1$. Consequently,
$$
O_t(P_W)\ge |P_W|-a_t.
$$
Summing over the $L_t=\binom n{r-t}$ choices of $W$ yields
$$
\sum_W O_t(P_W)\ge \binom rt p-L_ta_t. \tag{2}
$$

To bound the same sum above, fix a $k$-set $A$ containing $h$ selected $r$-sets. Such sets are obtained by omitting one element of $A$; let $H\subseteq A$, $|H|=h$, be the corresponding omission labels. For each $W\subset A$ of size $r-t$, the number of derived blocks in $A\setminus W$ is $|(A\setminus W)\cap H|$. Thus the contribution from $A$ is
$$
f(h)=\sum_{S\in\binom{[k]}{t+1}} (|S\cap[h]|-1)_+.
$$
We have $f(0)=f(1)=0$, and $f(h+1)-f(h)$ counts $(t+1)$-sets containing $h+1$ and at least one of $[h]$. This count equals $\binom{k-1}{t}-\binom{k-h-1}{t}$, nondecreasing in $h$. Hence $f(h)/(h-1)$ is nondecreasing for $h\ge2$ (it is the mean of the first $h-1$ such increments), and
$$
f(h)\le (h-1)_+\frac{f(k)}{k-1}
=(h-1)_+\frac{t}{k-1}\binom{k}{t+1}.
$$
Summing gives
$$
\sum_W O_t(P_W)\le R_t O(P),\quad R_t=\frac{t}{k-1}\binom{k}{t+1}. \tag{3}
$$
The same holds for $Q$. Add (2) and (3) for the two families and use (1):
$$
R_t(k+1)\delta_D\ge \binom rt(C_k+\delta_D)-2L_ta_t.
$$
The identity $2L_t\lambda_t=\binom rt C_k$ follows by cancelling factorials (or counting incidence with $(r-1)$-sets). Since $R_t/\binom rt=tk/((t+1)(k-1))$, rearrangement proves the theorem for every dominating set. The denominator is positive for the stated range.

For odd $k$, the graph underlying a $t=2$ derived packing has $k+2$ points, so its blocks form a matching with at most $(k+1)/2$ edges. Substitution proves the explicit Catalan excess inequality. QED.

## Applications

- $k=5$: $C_5=42$, $\delta\ge2$, so $\gamma\ge44$.
- $k=7$: $C_7=429$, $\delta\ge10$, so $\gamma\ge439$.
- $k=9$: $C_9=4862$, $\delta\ge68$, so $\gamma\ge4930$.
- $k=10$: take $t=5$. The known nonexistence of $S(4,5,15)$ gives $a_5\le272<\lambda_5=273$, so $\delta\ge7$, hence $\gamma\ge16803$.
- $k=12$: take $t=5$. The known nonexistence of $S(4,5,17)$ gives $a_5\le475<\lambda_5=476$, so $\delta\ge41$, hence $\gamma\ge208053$.

Stronger partial-design packing bounds can be substituted directly. We do not claim these lower bounds are attained. The cited design nonexistence results are external prior art; see [prior-art note](prior-art-perfect-designs-agent11.md). The derived-packing inequality is an author partial result, awaiting independent mathematical review and scoped priority assessment.
