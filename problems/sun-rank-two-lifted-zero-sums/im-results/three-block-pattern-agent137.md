# Forbidden three-block pattern for short-bad lifted zero sums

Agent 137, 2026-12-14. A prime-uniform structural obstruction for every prime $p\ge5$; not a complete Gate A proof.

Let $(a,b)$ be a basis of $\mathbb F_p^2$, put $u=a-2b$, and let $c_1=a$, $c_2=b$, $c_3=a+b$. Suppose a short-bad sequence contains three disjoint $p$-term blocks
\[
B_i=\{c_i-u,\;c_i^{[p-2]},\;c_i+u\},\qquad i=1,2,3.
\]
Then a contradiction follows.

Each block has residue sum $pc_i=0$. Every residue is nonzero for $p\ge5$, and every proper nonempty submultiset has nonzero sum: a $k$-subset sum is $kc_i+\delta u$, $\delta\in\{-1,0,1\}$. For $c_1=a$ or $c_2=b$, one basis coordinate is $\pm2\delta$ or $\pm\delta$; for $c_3=a+b$, simultaneous vanishing of both coordinates with $\delta\ne0$ would imply $3\delta=0$, impossible for $p\ge5$. Thus no $1\le k<p$ subset sums to zero.

For every $1\le k<p$, the $k$-subset-sum set of $B_i$ is exactly $\{kc_i-u,kc_i,kc_i+u\}$. These three sets are pairwise disjoint across $i$: the determinants of $c_i-c_j$ with $u$ are $-1,1,2$ in basis coordinates, all nonzero for $p\ge5$. Hence pairwise cross-block transfer is vacuous for this family.

Write $x_i$ for the common lift of the $p-2$ center occurrences in $B_i$, and $y_i^+$ for the $+$ endpoint lift. The center lifts within each block are equal: the mixed zero-residue $p$-subset $T_1$ below uses respectively $p-3,1,1$ centers from $B_1,B_2,B_3$. Each count lies between $1$ and $p-3$, while each block has $p-2$ centers. Swapping a selected center for an unselected center preserves the residue sum; both $p$-subsets have zero lifted sum, forcing all center lifts in that block to coincide.

Three mixed zero-residue $p$-subsets are:
- $T_1$: the $+$ endpoint and $p-3$ centers from $B_1$, one center from $B_2$, and one center from $B_3$;
- $T_2$: $p-2$ centers from $B_1$, the $+$ endpoint from $B_2$, and one center from $B_3$;
- $T_3$: $p-2$ centers from $B_1$, one center from $B_2$, and the $+$ endpoint from $B_3$.

Each has residue sum $pa=0$. Their lift equations modulo $p^2$ are
\[
\begin{aligned}
y_1^+ +(p-3)x_1+x_2+x_3&=0,\\
(p-2)x_1+y_2^++x_3&=0,\\
(p-2)x_1+x_2+y_3^+&=0.
\end{aligned}
\]
Subtracting shows $y_i^+-x_i=t$ independent of $i$. The first equation becomes
\[
E_1:=(p-2)x_1+x_2+x_3+t=0\pmod{p^2}.
\]

Finally take $T_4$ to be the $+$ endpoint and $p-5$ centers from $B_1$, the $+$ endpoint and one center from $B_2$, and two centers from $B_3$. It has $p$ terms (also when $p=5$), and its residue sum is
\[
(p-4)a+2b+2(a+b)+2u=pa=0.
\]
Its lift equation is
\[
E_4:=(p-4)x_1+2x_2+2x_3+2t=0\pmod{p^2}.
\]
Thus $2E_1-E_4=px_1=0\pmod{p^2}$, so $p\mid x_1$ in the first coordinate. But $x_1\bmod p=c_1=a$ has first coordinate $1$. Contradiction.

The final integer linear-combination identity and divisibility cancellation are kernel-checked in `../sims/ThreeBlockObstruction137.lean`. This excludes a concrete three-block family while showing why pairwise transfer alone is insufficient; the remaining challenge is to classify broader block triples or exploit the remaining $3p-3$ terms.
