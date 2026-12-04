# Sharp relative baseline from telescoping balanced rounding

Agent29, 2026-12-04. New analytic companion. Independent persistent nonauthor A/B review remains pending. This note uses the proved fixed-block rounding lemma in [Balanced block rounding](balanced-rounding-baseline-agent29.md); the earlier manuscript is unchanged.

## 1. General theorem

Fix $0<\mu<1$. Let $\psi(k)$ be real for all sufficiently large integers, and define

\[
f(k)=\mu k\exp\{\psi(k)-\psi(k-1)\}.
\tag{1}
\]

Assume

\[
f(k)\sim\mu k,\qquad
\delta\le f(k+1)-f(k)\le1-\delta
\tag{2}
\]

eventually, for some fixed $\delta>0$. Then there is a positive integer sequence $(v_k)$, with

\[
1\le v_k\le k,\qquad v_{k+1}-v_k\in\{0,1\},
\]

such that, writing $\beta_n=\prod_{k=1}^n v_k$, for a real constant $C$,

\[
\log\frac{\beta_n}{n!}
=n\log\mu+\psi(n)+C+O(1/n).
\tag{3}
\]

Equivalently,

\[
\frac{\beta_n}{n!}
=e^C\mu^n e^{\psi(n)}\bigl(1+O(1/n)\bigr).
\tag{4}
\]

The sequence may preserve any prescribed finite legal prefix. The constant $C$ exists but is not prescribed.

Moreover, under (2), no sequence of positive integer widths and no constant $C$ can satisfy (3) with $o(1/n)$ in place of $O(1/n)$. Thus the error order is sharp in this integer-width class.

## 2. Bounded discrepancy and the rounding constant

The fixed-block lemma gives, after an index $K$, an integer path with zero/one increments, endpoint value $v_K=\lfloor f(K)\rfloor$, and

\[
e_k=v_k-f(k)=O(1),\qquad
E_n=\sum_{K<k\le n}e_k=O(1).
\tag{5}
\]

These bounds hold at every index, including inside the blocks. Briefly, a fixed sufficiently long block has all integer path areas between its extremal areas available. The target area is uniformly inside that interval. Choosing the integer area nearest the target minus the incoming cumulative error keeps the boundary error within $1/2$; fixed block length bounds all intermediate errors. Condition (2) is precisely the hypothesis needed for those uniform area margins.

If the prescribed prefix ends at index $q$ with value $r$, then $f(K)\sim\mu K$ and $0<\mu<1$ imply

\[
r\le\lfloor f(K)\rfloor\le r+K-q
\]

for every sufficiently large $K$. A zero/one path bridges the prefix to this endpoint. Starting from a legal width, zero/one increments automatically preserve $1\le v_k\le k$. The discrepancy in (5) starts after $K$; the prefix and bridge contribute only to $C$.

By (2), $f$ is eventually positive and increasing. Summation by parts gives

\[
\sum_{k=K+1}^{n}\frac{e_k}{f(k)}
=\frac{E_n}{f(n)}
+\sum_{k=K+1}^{n-1}
 E_k\left(\frac1{f(k)}-\frac1{f(k+1)}\right).
\tag{6}
\]

If $|E_k|\le M$, the series on the right converges absolutely and its tail is at most $M/f(n)$. The boundary term is also at most $M/f(n)$. Consequently the left-hand side converges to a finite constant with tail $O(1/n)$.

Since $e_k=O(1)$ and $f(k)\asymp k$, Taylor's formula yields

\[
\log\frac{v_k}{f(k)}
=\frac{e_k}{f(k)}+O(k^{-2}).
\tag{7}
\]

The remainder series has tail $O(1/n)$. Equations (6)–(7) therefore give a real constant $C_1$ such that

\[
\sum_{k=K+1}^{n}\log\frac{v_k}{f(k)}
=C_1+O(1/n).
\tag{8}
\]

No distributional assertion about fractional parts is required.

## 3. Exact telescoping

The definition (1), rather than a first-order approximation to it, gives

\[
\sum_{k=K+1}^{n}\log\frac{f(k)}{k}
=(n-K)\log\mu+\psi(n)-\psi(K).
\tag{9}
\]

Adding (8), and restoring the finite prefix product, proves (3) with

\[
C=\log\frac{\beta_K}{K!}-K\log\mu-\psi(K)+C_1.
\tag{10}
\]

Exponentiation proves (4). The logarithmic correction has been integrated exactly before rounding, so it leaves no quadratic Taylor tail of order $(\log n)^2/n$.

## 4. Every real logarithmic baseline

For arbitrary $A,B\in\mathbb R$, take

\[
\psi(k)=A(\log k)^2+B\log k
\]

for $k\ge1$, and use (1) only for $k\ge2$. Elementary expansion gives

\[
\psi(k)-\psi(k-1)
=\frac{2A\log k+B}{k}
 +O\!\left(\frac{1+\log k}{k^2}\right)
\]

and therefore

\[
f(k)=\mu k+2\mu A\log k+\mu B
 +O\!\left(\frac{(1+\log k)^2}{k}\right).
\tag{11}
\]

The last error tends to zero, so its consecutive difference also tends to zero. Thus $f(k)\sim\mu k$ and $f(k+1)-f(k)\to\mu$. Choosing any sufficiently small $\delta<\min(\mu,1-\mu)$ establishes (2). Hence

\[
\boxed{\displaystyle
\frac{\beta_n}{n!}
=e^C\mu^n n^B\exp\!\bigl(A(\log n)^2\bigr)
 \bigl(1+O(1/n)\bigr)}
\tag{12}
\]

for every real $A,B$, every $0<\mu<1$, and every finite legal prefix.

More generally, the same result holds for $\psi(k)=P(\log k)$ with any fixed real polynomial $P$. If $d$ is its degree (take $d=0$ for a constant), Taylor expansion gives

\[
f(k)=\mu k+\mu P'(\log k)
 +O\!\left(\frac{(1+\log k)^{2d}}{k}\right).
\]

The remainder tends to zero and the consecutive difference of $P'(\log k)$ tends to zero. Hence (2) again holds eventually, and the relative main factor is $e^C\mu^n\exp(P(\log n))$ with the same sharp $O(1/n)$ error.

## 5. Why little-o of 1/n is impossible

Suppose, to the contrary, that positive integer widths satisfy

\[
\eta_n=\log\frac{\beta_n}{n!}
       -n\log\mu-\psi(n)-C=o(1/n).
\]

Taking consecutive differences and using (1) gives

\[
\log\frac{v_n}{f(n)}
=\eta_n-\eta_{n-1}=o(1/n).
\tag{13}
\]

Because $f(n)\sim\mu n$, exponentiating (13) yields $v_n-f(n)=o(1)$. Consequently

\[
(v_{n+1}-v_n)-(f(n+1)-f(n))=o(1).
\tag{14}
\]

The first difference is an integer. The second lies in $[\delta,1-\delta]$ and is therefore at distance at least $\delta$ from every integer, contradicting (14). This argument does not even require legal zero/one increments of the competing widths.

In particular, (12) cannot be strengthened to a relative factor $1+o(1/n)$ for any constant prefactor. Sharpness means the uniform little-o improvement is impossible; it does not assert a lower bound of order $1/n$ at every individual index. The endpoint cases $\mu=0$ and $\mu=1$ are outside the theorem.

## Scope of sharpness

The integer widths specify a level-homogeneous constructed tree. This optimal relative error is not an obstruction to a more accurate asymptotic for the actual ascent-sequence counts, whose vertices at the same level need not have equal degrees.
