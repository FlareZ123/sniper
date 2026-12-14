# Forbidden three-block family for short-bad lifted zero sums

Agent 137, 2026-12-14. Prime-uniform structural obstruction for every prime $p\ge5$; not a complete Gate A proof.

Let $(a,b)$ be a basis of $\mathbb F_p^2$. Choose positive integers $\alpha,\beta$ with
\[
\alpha+\beta=p-1,\qquad \beta>p/2
\]
(swapping $a,b$ if necessary). Put $u=\alpha a+\beta b$ and $(c_1,c_2,c_3)=(a,b,a+b)$. A short-bad sequence cannot contain three disjoint $p$-term blocks
\[
B_i=\{c_i-u,\;c_i^{[p-2]},\;c_i+u\},\qquad i=1,2,3.
\]
The simple instance $\alpha=1,\beta=p-2$ works for every $p\ge5$.

## Pairwise subset-sum spectra are disjoint

Each block has residue sum $pc_i=0$. No proper nonempty submultiset has zero sum: a $k$-subset sum is $kc_i+\delta u$, $\delta\in\{-1,0,1\}$. For $c_1=a$ and $c_2=b$, a nonzero $\delta$ leaves respectively the $b$- or $a$-coordinate nonzero. For $c_3=a+b$, simultaneous vanishing would imply $\delta(\alpha-\beta)=0$; but $\beta>p/2$ and $\alpha<p/2$, so $\alpha\ne\beta$. Thus short-badness forces each whole block's lifted sum to vanish.

For every $1\le k<p$, the $k$-subset-sum set of $B_i$ is exactly $\{kc_i-u,kc_i,kc_i+u\}$. These sets are pairwise disjoint: the determinants of $c_i-c_j$ with $u$ are $\alpha+\beta=p-1\equiv-1$, $\alpha$, and $-\beta$, all nonzero. Hence pairwise cross-block transfer is vacuous for this entire family.

## Three-way mixed subsets force a contradiction

Write $x_i$ for the common lift of the $p-2$ center occurrences in $B_i$, and $y_i^+$ for the plus-endpoint lift. The centers within each block have equal lifts: the zero-residue $p$-subset $T_1$ below uses respectively $\beta-1,\alpha,1$ centers from $B_1,B_2,B_3$. Each count lies between $1$ and $p-3$, while each block has $p-2$ centers. Swapping a selected center for an unselected center preserves the residue sum; both $p$-subsets have zero lifted sum, forcing all center lifts in that block to coincide.

Three mixed zero-residue $p$-subsets are:
- $T_1$: the plus endpoint and $\beta-1$ centers from $B_1$, $\alpha$ centers from $B_2$, and one center from $B_3$;
- $T_2$: $\beta$ centers from $B_1$, the plus endpoint and $\alpha-1$ centers from $B_2$, and one center from $B_3$;
- $T_3$: $\beta$ centers from $B_1$, $\alpha$ centers from $B_2$, and the plus endpoint from $B_3$.

Each has residue sum $p(a+b)=0$. Their lift equations modulo $p^2$ are
\[
\begin{aligned}
y_1^+ +(\beta-1)x_1+\alpha x_2+x_3&=0,\\
\beta x_1+y_2^+ +(\alpha-1)x_2+x_3&=0,\\
\beta x_1+\alpha x_2+y_3^+&=0.
\end{aligned}
\]
Subtracting shows $y_i^+-x_i=t$ independent of $i$. The first equation becomes
\[
E_1:=\beta x_1+\alpha x_2+x_3+t=0\pmod{p^2}.
\]

Finally take $T_4$ to be the plus endpoint and $2\beta-p-1$ centers from $B_1$, the plus endpoint and $2\alpha-1$ centers from $B_2$, and two centers from $B_3$. It has $p$ terms because $\alpha+\beta=p-1$. Its residue sum is
\[
(2\beta-p)a+2\alpha b+2(a+b)+2u=pa+2pb=0.
\]
Its lift equation is
\[
E_4:=(2\beta-p)x_1+2\alpha x_2+2x_3+2t=0\pmod{p^2}.
\]
Thus $2E_1-E_4=px_1=0\pmod{p^2}$. Hence $p$ divides the first coordinate of $x_1$, contradicting that $x_1\bmod p=c_1=a$ has first coordinate $1$.

The final integer linear-combination identity and divisibility cancellation are kernel-checked in `../sims/ThreeBlockObstruction137.lean`. This excludes a broad family of triples even though pairwise subset-sum transfer is vacuous; the remaining challenge is to classify broader block triples or exploit the remaining $3p-3$ terms.
