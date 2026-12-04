# Balanced block rounding gives every real logarithmic baseline

Agent29, 2026-12-04. Construction and adversarial checking within the same persistent Agent29 invocation; support checks do not count as a separate nonauthor review. This is a new analytic companion; independent persistent nonauthor A/B review remains pending.

## Theorem

Let $0<\mu<1$ and let $A,B$ be arbitrary real numbers. There exists an integer sequence $(v_k)_{k\ge1}$ satisfying

\[
1\le v_k\le k,\qquad v_{k+1}-v_k\in\{0,1\},
\]

such that, for $\beta_n=\prod_{k=1}^n v_k$, some finite real constant $C$ satisfies

\[
\log\frac{\beta_n}{n!}
=n\log\mu+A(\log n)^2+B\log n+C
+O\!\left(\frac{(\log n)^2}{n}\right).
\tag{1}
\]

Consequently,

\[
\frac{\beta_n}{n!}
=e^C\mu^n n^B\exp\!\bigl(A(\log n)^2\bigr)
\left(1+O\!\left(\frac{(\log n)^2}{n}\right)\right).
\tag{2}
\]

All logarithms are natural. The construction can preserve **any prescribed finite legal prefix** of the sequence. There is no sign restriction on $A$ or $B$, and no rationality or Diophantine assumption on $\mu$.

The proof below verifies the block endpoints, the exact integer-area interval, cumulative discrepancy at all indices, and existence of the limiting constant. In particular (2) is a relative equivalent.

## 1. Fixed-endpoint paths attain every integer area

The exact finite interval and the initial-excluded/final-included area convention below are also proved in [BinaryPathAreasAgent29.lean](../formal/BinaryPathAreasAgent29.lean), with [scope and axiom record](../formal/BinaryPathAreasAgent29.md). The Lean4.36.0-rc2 run used Std only and trust level zero. It formalizes the integer-area kernel, not the real rounding, Abel convergence or asymptotic arguments.

Fix integers $a,b,L$ with $L\ge1$ and $0\le m=b-a\le L$. An admissible path is a sequence

\[
x_0=a,\quad x_L=b,\quad x_j-x_{j-1}\in\{0,1\}.
\]

Its area is $S=\sum_{j=1}^L x_j$; the initial endpoint is excluded and the final endpoint included. The pointwise largest and smallest paths are

\[
u_j=\min(a+j,b),\qquad
\ell_j=\max(a,b-(L-j)).
\]

Their areas are

\[
S_{\max}=La+mL-\frac{m(m-1)}2,\qquad
S_{\min}=La+\frac{m(m+1)}2,
\tag{3}
\]

so $S_{\max}-S_{\min}=m(L-m)$.

Every integer in $[S_{\min},S_{\max}]$ is attained. Indeed, encode a path by its $L$ binary increments. Start with $1^m0^{L-m}$, which gives the largest path. Swapping an adjacent $10$ to $01$ changes exactly one partial sum, decreasing its area by exactly one. Continue until $0^{L-m}1^m$, which gives the smallest path. The number of inversions decreases by one per swap, from $m(L-m)$ to zero, so this chain visits every intervening integer area. This argument also covers $m=0$ and $m=L$.

## 2. A uniform rounding lemma

Suppose a real-valued function on the integers satisfies, from some index onward,

\[
\delta\le f(k+1)-f(k)\le1-\delta
\tag{4}
\]

for some fixed $0<\delta<1/2$. Choose a fixed integer

\[
L\ge \left\lceil\frac8\delta\right\rceil.
\tag{5}
\]

Let $K$ be any sufficiently late starting index. At every boundary $N=K+rL$ require

\[
v_N=\lfloor f(N)\rfloor.
\tag{6}
\]

Because (4) makes the consecutive floors increase by zero or one, the endpoint difference

\[
m=\lfloor f(N+L)\rfloor-\lfloor f(N)\rfloor
\]

always belongs to $\{0,\ldots,L\}$.

Fix one block, put $F_j=f(N+j)$, $a=\lfloor F_0\rfloor$, $b=\lfloor F_L\rfloor$, and let $X=\sum_{j=1}^L F_j$. Write $\theta_0=F_0-a$ and $\theta_L=F_L-b$, both in $[0,1)$. By (4),

\[
\delta j\le F_j-F_0\le(1-\delta)j,
\qquad
\delta(L-j)\le F_L-F_j\le(1-\delta)(L-j).
\tag{7}
\]

For the largest path,

\[
\begin{aligned}
u_j-F_j
&=\min\{j-(F_j-F_0)-\theta_0,\,
          (F_L-F_j)-\theta_L\}\\
&\ge\delta\min(j,L-j)-1.
\end{aligned}
\tag{8}
\]

For the smallest path, the floor errors have the favorable sign in both branches:

\[
\begin{aligned}
F_j-\ell_j
&=\min\{F_j-F_0+\theta_0,\,
          (L-j)-(F_L-F_j)+\theta_L\}\\
&\ge\delta\min(j,L-j).
\end{aligned}
\tag{9}
\]

Thus the proposed lower-path estimate indeed needs no subtraction of one. Since

\[
\sum_{j=1}^L\min(j,L-j)=\left\lfloor\frac{L^2}{4}\right\rfloor,
\]

we have

\[
X-S_{\min}\ge\delta\left\lfloor\frac{L^2}{4}\right\rfloor,
\qquad
S_{\max}-X\ge
\delta\left\lfloor\frac{L^2}{4}\right\rfloor-L.
\tag{10}
\]

Our choice of $L$ gives

\[
\delta\left\lfloor\frac{L^2}{4}\right\rfloor-L
\ge \frac{\delta L^2}{4}-\frac{\delta}{4}-L
\ge L-\frac{\delta}{4}>2.
\tag{11}
\]

In particular, $X$ stays at distance at least two from both ends of the attainable integer-area interval, uniformly in the block index and in all fractional parts of the endpoint values.

Define the rounding errors only after the eventual starting index,

\[
e_k=v_k-f(k)\quad(k>K),\qquad
E_n=\sum_{k=K+1}^n e_k,\qquad E_K=0.
\tag{12}
\]

Suppose inductively that $|E_N|\le1/2$ at the start of a block. Choose an integer $S$ nearest to $X-E_N$, with either tie rule. Equations (10)–(11) imply that $S$ belongs to $[S_{\min},S_{\max}]$: shifting by $E_N$ and rounding changes $X$ by at most one. By the integer-area result, there is an admissible path between the prescribed endpoints with this area. For this path,

\[
E_{N+L}=E_N+S-X\in[-1/2,1/2].
\tag{13}
\]

Starting from $E_K=0$, this constructs the whole tail and keeps every boundary discrepancy in that fixed interval. The endpoint condition for the next block is automatic, because each block ends at the prescribed floor.

There is also a uniform bound between boundaries. Every admissible path has $a\le v_{N+j}\le a+j$, while (7) bounds $f(N+j)-a$ between zero and $j+1$. Hence

\[
|e_{N+j}|\le L+1.
\tag{14}
\]

Therefore, for every $n\ge K$,

\[
|E_n|\le M:=\frac12+L(L+1).
\tag{15}
\]

The distinction between (13) and (15) matters: Abel summation below needs bounded discrepancy at every index, not just at block endpoints. The fixed block length supplies precisely that bound.

## 3. Application to the desired drift and a finite legal prefix

Set

\[
f(k)=\mu k+2\mu A\log k+\mu B.
\tag{16}
\]

Its consecutive increments are

\[
f(k+1)-f(k)
=\mu+2\mu A\log(1+1/k)\longrightarrow\mu.
\]

For example, choose $\delta=\min(\mu,1-\mu)/4$. Then (4) holds for all sufficiently large $k$, for either sign of $A$. The constant $B$ has no effect on these increments. Fix $L$ as in (5).

Suppose a legal prefix $v_1,\ldots,v_q$ is prescribed, with $r=v_q$. Since $f(K)=\mu K+O(\log K)$ and $0<\mu<1$, for every sufficiently large $K\ge q$ the integer $a=\lfloor f(K)\rfloor$ satisfies

\[
r\le a\le r+(K-q).
\tag{17}
\]

Bridge from the prefix to this endpoint by

\[
v_{q+j}=r+\min(j,a-r),\qquad 1\le j\le K-q.
\tag{18}
\]

This has only zero/one increments and respects $1\le v_{q+j}\le q+j$. It ends at $v_K=a$, so the block construction applies.

All later paths remain legal widths: if a block starts with $1\le v_N\le N$, then $v_N\le v_{N+j}\le v_N+j\le N+j$. The first block has this property by the bridge, and induction gives it for the entire sequence. For an unspecified prefix take $q=1$, $v_1=1$.

The discrepancy is initialized at $K$ by (12), not forced to cancel errors of the prescribed prefix or its bridge. Those finitely many factors contribute only to the constant in (1). We may increase $K$ further before constructing the tail whenever a later estimate requires it.

## 4. Abel summation gives a limiting rounding contribution

From (12), $e_k=E_k-E_{k-1}$. Summation by parts gives, for $n>K$,

\[
\sum_{k=K+1}^n\frac{e_k}{k}
=
\frac{E_n}{n}
+\sum_{k=K+1}^{n-1}\frac{E_k}{k(k+1)}.
\tag{19}
\]

The second sum converges absolutely by (15), and $E_n/n\to0$. Consequently

\[
D_\infty:=\lim_{n\to\infty}
\sum_{k=K+1}^n\frac{e_k}{k}
\]

exists. Moreover,

\[
\left|D_\infty-\sum_{k=K+1}^n\frac{e_k}{k}\right|
\le \frac{M}{n}
+M\sum_{k=n}^\infty\frac1{k(k+1)}
=\frac{2M}{n}.
\tag{20}
\]

Absolute convergence of the unweighted or harmonic error sum is not asserted or needed. Bounded cumulative discrepancy supplies the convergent harmonic contribution with the stated tail, independently of any distribution of fractional parts of $f(k)$.

## 5. Taylor expansion and the exact constant

For $k>K$, equations (14) and (16) give

\[
v_k=\mu k+2\mu A\log k+\mu B+e_k.
\]

Put

\[
z_k=\frac{2A\log k+B+e_k/\mu}{k}.
\]

By increasing the initial $K$ if necessary, the bound $|e_k|\le L+1$ ensures $|z_k|\le1/2$ for every $k>K$. This choice depends only on the fixed parameters and $L$, so it can be made before selecting the block paths.

Write

\[
\log\frac{v_k}{k}
=\log\mu+\frac{2A\log k+B}{k}
+\frac{e_k}{\mu k}+R_k,
\qquad
R_k=\log(1+z_k)-z_k.
\tag{21}
\]

For $|z|\le1/2$,

\[
|\log(1+z)-z|
=\left|\int_0^z\frac{-t}{1+t}\,dt\right|
\le |z|^2.
\]

Therefore $R_\infty:=\sum_{k=K+1}^\infty R_k$ converges absolutely and

\[
\sum_{k>n}|R_k|
=O\!\left(\sum_{k>n}\frac{1+(\log k)^2}{k^2}\right)
=O\!\left(\frac{(\log n)^2}{n}\right).
\tag{22}
\]

The elementary sum–integral estimates give finite constants $h_K,\ell_K$ such that

\[
\sum_{k=K+1}^n\frac1k
=\log n+h_K+O(1/n),
\tag{23}
\]

\[
\sum_{k=K+1}^n\frac{\log k}{k}
=\frac12(\log n)^2+\ell_K
+O(\log n/n).
\tag{24}
\]

For completeness, these constants exist because the difference between each summand and its integral over the adjacent unit interval is bounded by the supremum of the derivative there. The derivatives of $1/x$ and $(\log x)/x$ have absolutely summable bounds $O(x^{-2})$ and $O((1+\log x)x^{-2})$; their tails give precisely the errors in (23)–(24).

Summing (21), using (20) and (22)–(24), and restoring the finite prefix, yields (1) with

\[
\begin{aligned}
C={}&
\sum_{k=1}^{K}\log\frac{v_k}{k}
-K\log\mu
+2A\ell_K+Bh_K
+\frac{D_\infty}{\mu}
+R_\infty.
\end{aligned}
\tag{25}
\]

Every term defining $C$ is finite. The largest error is the Taylor tail in (22); the harmonic discrepancy contributes only $O(1/n)$. Since $(\log n)^2/n\to0$, exponentiating gives (2).

The constant $C$ depends on the chosen prefix, bridge, and rounding choices. The theorem asserts its existence; it does not prescribe its value.

## 6. General transfer form

The same rounding lemma is useful beyond the logarithmic drift. Suppose

\[
f(k)=\mu k+h_k
\]

has eventual increments bounded strictly between zero and one, is compatible with a finite bridge, and satisfies

\[
h_k/k\longrightarrow0,\qquad
\sum_k h_k^2/k^2<\infty.
\]

Balanced rounding again gives bounded $e_k$ and bounded cumulative discrepancy. The same calculation gives, with a finite constant $C_h$,

\[
\log\frac{\beta_n}{n!}
=n\log\mu+\frac1\mu\sum_{k=K+1}^n\frac{h_k}{k}
+C_h+
O\!\left(\frac1n+\sum_{k>n}\frac{h_k^2}{k^2}\right).
\tag{26}
\]

Here the finite prefix is absorbed into $C_h$. In particular, any fixed polynomial in $\log k$ can be used as $h_k$, provided the desired main terms are obtained by summing $h_k/k$; its consecutive increments tend to zero and the square remainder is summable. This is a transfer statement, not an alteration of the existing arbitrary-law manuscripts.

## Adversarial disposition

The proposed construction is valid. The essential verified points are:

- The floor at each endpoint does not invalidate either pointwise extremal bound; the lower-path bound is stronger because both floor errors have positive sign.
- Fixed-endpoint binary paths cover every integer area, rather than only a sparse subset.
- A fixed sufficiently large block length leaves a uniform rounding margin for every endpoint fractional part.
- Cumulative discrepancy is initialized after the finite prefix and is bounded at all intermediate indices.
- Abel summation provides a convergent rounding constant with an $O(1/n)$ tail.
- The quadratic logarithm remainder has tail $O((\log n)^2/n)$, so the final multiplicative estimate is relative.
- Any real $A,B$ and any $0<\mu<1$ are allowed, and any finite legal prefix can be retained.

No unresolved proof gap was found.
