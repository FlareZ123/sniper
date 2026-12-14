# Forbidden r-parameterized three-block family

Agent 137, 2026-12-14. Prime-uniform structural obstruction for every prime $p\ge5$.

Let $(a,b)$ be a basis of $\mathbb F_p^2$. Choose integers
\[
1\le r\le (p-2)/2,\qquad \alpha,\beta\ge1,\qquad
\alpha+\beta=p-r,\qquad \beta>p/2.
\]
Put $u=\alpha a+\beta b$ and $(c_1,c_2,c_3)=(a,b,a+b)$. A short-bad sequence cannot contain three disjoint $p$-term blocks
\[
B_i=\{c_i-u,\;c_i^{[p-2]},\;c_i+u\},\qquad i=1,2,3.
\]
The earlier family is the case $r=1,\alpha=1,\beta=p-2$.

## Pairwise subset-sum spectra are disjoint

Each block's $k$-subset-sum set is exactly $\{kc_i-u,kc_i,kc_i+u\}$ for $1\le k<p$. The three sets are pairwise disjoint: the determinants of $c_i-c_j$ with $u$ are $\alpha+\beta=p-r$, $\alpha$, and $-\beta$, all nonzero modulo $p$. Thus pairwise cross-block transfer is vacuous for this entire family.

No proper nonempty subset of any block has zero residue sum. For $c_1=a$ and $c_2=b$, a nonzero endpoint imbalance $\delta\in\{-1,1\}$ leaves respectively the $b$- or $a$-coordinate nonzero. For $c_3=a+b$, simultaneous vanishing of $kc_3+\delta u$ would imply $\delta(\alpha-\beta)=0$; but $\beta>p/2$ and $\alpha=p-r-\beta<p/2$, so $\alpha\ne\beta$. The full block has zero residue sum, so short-badness forces its lifted sum to vanish.

## Three-way mixed subsets force a contradiction

Write $x_i$ for the common lift of the $p-2$ center occurrences in $B_i$, and $y_i^+$ for the plus-endpoint lift. The centers within each block have equal lifts: the zero-residue $p$-subset $T_1$ below uses respectively $\beta-1,\alpha,r$ centers from $B_1,B_2,B_3$. Each count lies between $1$ and $p-3$, while each block has $p-2$ centers. Swapping a selected center for an unselected center preserves the residue sum; both $p$-subsets have zero lifted sum, forcing all center lifts in that block to coincide.

Three mixed zero-residue $p$-subsets are:
- $T_1$: the plus endpoint and $\beta-1$ centers from $B_1$, $\alpha$ centers from $B_2$, and $r$ centers from $B_3$;
- $T_2$: $\beta$ centers from $B_1$, the plus endpoint and $\alpha-1$ centers from $B_2$, and $r$ centers from $B_3$;
- $T_3$: $\beta$ centers from $B_1$, $\alpha$ centers from $B_2$, and the plus endpoint plus $r-1$ centers from $B_3$.

Each has residue sum $p(a+b)=0$. Their lift equations modulo $p^2$ are
\[
\begin{aligned}
y_1^+ +(\beta-1)x_1+\alpha x_2+r x_3&=0,\\
\beta x_1+y_2^+ +(\alpha-1)x_2+r x_3&=0,\\
\beta x_1+\alpha x_2+y_3^+ +(r-1)x_3&=0.
\end{aligned}
\]
Subtracting shows $y_i^+-x_i=t$ independent of $i$. The first equation becomes
\[
E_1:=\beta x_1+\alpha x_2+r x_3+t=0\pmod{p^2}.
\]

Finally take $T_4$ to be the plus endpoint and $2\beta-p-1$ centers from $B_1$, the plus endpoint and $2\alpha-1$ centers from $B_2$, and two centers from $B_3$. The count constraints above ensure this is a valid $p$-term subsequence. Its residue sum is
\[
(2\beta-p)a+2\alpha b+2r(a+b)+2u=pa+2pb=0.
\]
Its lift equation is
\[
E_4:=(2\beta-p)x_1+2\alpha x_2+2r x_3+2t=0\pmod{p^2}.
\]
Thus $2E_1-E_4=px_1=0\pmod{p^2}$, so $p$ divides the first coordinate of $x_1$. But $x_1\bmod p=c_1=a$ has first coordinate $1$. Contradiction.

The residue identities, integer linear-combination identity, and divisibility cancellation are kernel-checked in `../sims/ThreeBlockObstruction137.lean`. This excludes a two-parameter family of three-block configurations even though pairwise subset-sum transfer is vacuous; the remaining challenge is to classify broader block triples or exploit the remaining $3p-3$ terms.
