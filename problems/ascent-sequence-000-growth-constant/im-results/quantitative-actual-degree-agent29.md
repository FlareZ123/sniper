# Quantitative terminal-degree concentration for actual ascent sequences

Analytic companion under the same Agent29 invocation. This note derives new
quantitative consequences of the coefficient refinement audited within this Agent29 invocation; it is not a separate reviewer identity, original-problem count, or Lean formalization. Independent persistent nonauthor A/B review remains pending.

## 1. Statement and degree convention

Fix an integer multiplicity cap $r\ge2$. Let $c_{r,n}$ count ordinary ascent
sequences of length $n$ in which each value occurs at most $r$ times, and choose
one of these $c_{r,n}$ words uniformly. Write $a(w)$ for its number of ascents
and $F_r(w)$ for the number of labels that already occur exactly $r$ times.
Define

\[
 D_n(w)=a(w)+2-F_r(w).
 \tag{1}
\]

Thus $D_n$ counts the legal labels that can be appended to the word. It is the
outdegree of the ordinary word production tree, rather than the sum of the
remaining label capacities. All previously used labels are at most $a(w)$,
so the admissible top label $a(w)+1$ is unused. Consequently

\[
 1\le D_n\le n+1.
\]

Appending a label introduces a new top label exactly on an ascent and exhausts
at most one existing label capacity. Hence, on each edge,

\[
 D_{n+1}-D_n
 =\mathbf1_{\{\text{ascent}\}}
   -\mathbf1_{\{\text{appended label becomes exhausted}\}}
 \in\{-1,0,1\}.
 \tag{2}
\]

The empty root has degree one. Every length-$(n+1)$ word has one parent, so

\[
 \mathbb E_nD_n=\frac{c_{r,n+1}}{c_{r,n}}.
 \tag{3}
\]

Put $\mu_r=1/\tau_r>0$ and

\[
 \mathcal E_r(n)
 =(\log n)^{(r+1)/(r+2)}
   (\log\log n)^{1/(r+2)}
 \qquad(n\text{ sufficiently large}).
 \tag{4}
\]

The [quantitative coefficient theorem](quantitative-coefficient-remainder-agent29.md), accepted
in the [supporting analytic review](quantitative-remainder-support-audit-agent29.md),
gives

\[
 \log\frac{c_{r,n}}{n!}
 =n\log\mu_r+A_r\log^2n+B_{0,r}\log n+\rho_n,
 \qquad |\rho_n|\le C_r\mathcal E_r(n),
 \tag{5}
\]

where $A_r=r^2/[2(r+1)(r-1)^2]$. It follows that

\[
 \boxed{\mathbb E_n[(D_n-\mu_r(n+1))^2]
       =O_r(n\mathcal E_r(n)),}
 \tag{6}
\]

\[
 \boxed{\operatorname{Var}_nD_n=O_r(n\mathcal E_r(n)),}
 \qquad
 \boxed{\frac{c_{r,n+1}}{(n+1)c_{r,n}}
       =\mu_r+O_r\!\left(\sqrt{\frac{\mathcal E_r(n)}n}\right).}
 \tag{7}
\]

In fact, there are constants $C_r,c_r>0$ such that

\[
 \Pr_n\{|D_n-\mu_r(n+1)|\ge t\}
 \le
 \min\!\left\{1,\exp\!\left(C_r\mathcal E_r(n)
                         -c_r\frac{t^2}{n}\right)\right\}
 \quad(0\le t\le n+1).
 \tag{8}
\]

For $000$ avoidance, $r=2$ and the
[accepted growth theorem](exact-growth-constant-agent12.md)
gives $\mu_2=8/(3\pi^2)$. In particular,

\[
 \mathbb E_n[(D_n-\mu_2(n+1))^2],\ 
 \operatorname{Var}_nD_n
 =O\!\left(n(\log n)^{3/4}(\log\log n)^{1/4}\right),
 \tag{9}
\]

and

\[
 \frac{c_{2,n+1}}{(n+1)c_{2,n}}
 =\frac8{3\pi^2}
 +O\!\left(\frac{(\log n)^{3/8}(\log\log n)^{1/8}}{\sqrt n}\right).
 \tag{10}
\]

## 2. Uniform nearby coefficient differences

Suppress the fixed subscript $r$, and set
$\ell_n=\log(c_{r,n}/n!)$ and $\mathcal E(n)=\mathcal E_r(n)$.
Uniformly for integer $m\in[n/2,2n]$,

\[
 \mathcal E(m)\asymp_r\mathcal E(n).
 \tag{11}
\]

Indeed $\log m=\log n+O(1)$ and
$\log\log m=\log\log n+O(1/\log n)$, uniformly on this interval.
The derivative of the explicit scalar correction is

\[
 \frac{d}{dx}\bigl(A_r\log^2x+B_{0,r}\log x\bigr)
 =\frac{2A_r\log x+B_{0,r}}x.
\]

Therefore (5) gives, for $|h|\le n/3$,

\[
 \left|\ell_{n+h}-\ell_n-h\log\mu\right|
 \le C_r\left(\frac{|h|}{n}\log n+\mathcal E(n)\right).
 \tag{12}
\]

Only a dyadic bound on the unknown remainder is used; no differentiability
or small consecutive difference of $\rho_n$ is assumed.

## 3. Exact forest products and optimized windows

The one-sided part of (2) gives the finite counting inequalities

\[
 \Pr_n(D_n\ge M)
 \le
 \frac{c_{r,n+h}}{c_{r,n}}
 \left(\prod_{j=0}^{h-1}(M-j)\right)^{-1},
 \qquad 0\le h\le M,
 \tag{13}
\]

and

\[
 \Pr_n(D_n\le M)
 \le
 \frac{c_{r,n-h}}{c_{r,n}}
 \prod_{j=1}^{h}(M+j),
 \qquad 0\le h\le n.
 \tag{14}
\]

For (13), every qualifying root has at least the displayed falling product
of descendants. For (14), a path ending with degree at most $M$ has ancestor
degree at most $M+j$ at distance $j$ from its terminal vertex. Retaining only
qualifying paths bounds their count by the rising product. Distinct original
vertices are distinct roots even if their descendant trees have identical
shapes. These are precisely the finite forest inputs represented in
[finite forest kernel](../formal/ProductionTreeBoundsAgent29.lean).

Let $N=n+1$, $X_n=D_n/N$, and

\[
 I_\mu(x)=x\log(x/\mu)
 -(1+x)\log((1+x)/(1+\mu)).
 \tag{15}
\]

Here $0<\mu\le1$, since the degree ceiling implies $c_{r,n}\le n!$.
The rate satisfies

\[
 I_\mu(\mu)=I_\mu'(\mu)=0,\qquad
 I_\mu''(x)=\frac1{x(1+x)},\qquad
 I_\mu(x)\ge\frac14(x-\mu)^2\quad(0<x\le1).
 \tag{16}
\]

Fix $\delta=\mu/4$. For $0\le\varepsilon\le\delta$, set
$x=\mu+\varepsilon$, $M=\lceil xN\rceil$, $y=M/N$, and choose

\[
 h=\left\lfloor\frac{N(y-\mu)}{1+\mu}\right\rfloor.
 \tag{17}
\]

If $x>1$ the upper event is empty. Otherwise the logarithm of the factorial
part of (13), including the main factor $\mu^h$, is exactly

\[
 \sum_{j=0}^{h-1}f_y(j/N),
 \qquad f_y(u)=\log\frac{\mu(1+u)}{y-u}.
 \tag{18}
\]

The optimizing endpoint is $t_*=(y-\mu)/(1+\mu)$. On the interval used,
$y-u\ge\mu$, so $f_y'$ is uniformly bounded in terms of $\mu$. Thus the
left Riemann sum differs from $N\int_0^{h/N}f_y(u)\,du$ by $O_r(1)$.
Replacing $h/N$ by $t_*$ costs another $O_r(1)$; the optimized integral is
$-NI_\mu(y)$. Since $y\ge x\ge\mu$, $I_\mu(y)\ge I_\mu(x)$.

For the lower tail, use $x=\mu-\varepsilon$, $M=\lfloor xN\rfloor$,
$y=M/N$, and

\[
 h=\left\lfloor\frac{N(\mu-y)}{1+\mu}\right\rfloor.
 \tag{19}
\]

For all sufficiently large $n$, $y\ge\mu/2$, so $M\ge1$. Pairing the
factorials in (14) gives exactly

\[
 \sum_{j=1}^h g_y(j/N),
 \qquad g_y(u)=\log\frac{y+u}{\mu(1-u)}.
 \tag{20}
\]

Its optimizer is $t_*=(\mu-y)/(1+\mu)$. The right Riemann sum and endpoint
rounding again cost $O_r(1)$, because $y+u\ge\mu/2$ and
$1-u\ge1/(1+\mu)$. The optimized integral is $-NI_\mu(y)$, which is at
most $-NI_\mu(x)$ since $y\le x\le\mu$.

Both windows satisfy $h=O_r(N\varepsilon+1)$ and $h\le n/3$ for all large
$n$. Combining (12) with these exact products therefore gives

\[
 \begin{aligned}
 \log\Pr_n(X_n\ge\mu+\varepsilon)
 &\le -nI_\mu(\mu+\varepsilon)
       +C_r\varepsilon\log n+C_r\mathcal E(n)+C_r,\\
 \log\Pr_n(X_n\le\mu-\varepsilon)
 &\le -nI_\mu(\mu-\varepsilon)
       +C_r\varepsilon\log n+C_r\mathcal E(n)+C_r.
 \end{aligned}
 \tag{21}
\]

Empty events are interpreted in the usual way. At $\mu=1$ the positive
upper event is empty and the lower argument remains valid. The use of exact
products is essential here: a coarse factorial estimate with an
$O(\log n)$ remainder would erase the improvement supplied by (5).

## 4. Tail integration and successive ratios

By (16) and the elementary inequality

\[
 C_r\varepsilon\log n
 \le\frac18n\varepsilon^2+
       C_r'\frac{\log^2n}{n},
\]

the two bounds in (21) imply

\[
 \Pr_n(|X_n-\mu|\ge\varepsilon)
 \le\min\{1,\exp(C_r\mathcal E(n)-n\varepsilon^2/8)\},
 \qquad 0\le\varepsilon\le\delta.
 \tag{22}
\]

The constant terms and the vanishing $\log^2n/n$ term are absorbed because
$\mathcal E(n)\to\infty$. For $\delta<\varepsilon\le1$, inclusion in the
event at $\delta$ extends (22) to

\[
 \Pr_n(|X_n-\mu|\ge\varepsilon)
 \le\min\{1,\exp(C_r\mathcal E(n)-c_r n\varepsilon^2)\},
 \qquad 0\le\varepsilon\le1,
 \tag{23}
\]

with a smaller fixed $c_r>0$, for example $c_r=\delta^2/8$. Since
$n+1\le2n$, replacing $\varepsilon$ by $t/(n+1)$ proves (8), after another
constant adjustment.

Integrating (23) with the variable $u=\varepsilon^2$ gives

\[
 \mathbb E_n[(X_n-\mu)^2]
 \le\int_0^1\min\{1,e^{C_r\mathcal E(n)-c_rnu}\}\,du
 \le\frac{C_r\mathcal E(n)+1}{c_rn}
 =O_r(\mathcal E(n)/n).
 \tag{24}
\]

Multiplying by $(n+1)^2$ proves (6).
Variance is at most the second moment about the deterministic center
$\mu(n+1)$, proving the first part of (7). Cauchy--Schwarz and (3) give

\[
 \left|\frac{c_{r,n+1}}{(n+1)c_{r,n}}-\mu\right|
 =|\mathbb E_nX_n-\mu|
 \le\sqrt{\mathbb E_n[(X_n-\mu)^2]},
\]

which proves the ratio estimate. This is the quantitative version of the
exact-product argument in
[prescribed-scalar-sharp-scales-agent29.md](prescribed-scalar-sharp-scales-agent29.md).

## 5. Effect of the sharper asymmetric scalar remainder

The additional one-sided coefficient bound gives

\[
 -C_r\mathcal E_r(n)\le\rho_n
 \le C_r\mathcal U(n),
 \qquad
 \mathcal U(n)=\sqrt{\log n\,\log\log n}
 =o(\mathcal E_r(n)).
 \tag{25}
\]

Both degree-tail estimates require an upper bound on a difference of the
form $\rho_{n+h}-\rho_n$ or $\rho_{n-h}-\rho_n$. Uniformly for the windows
above, (25) gives only

\[
 \rho_{n\pm h}-\rho_n
 \le C_r\mathcal U(n\pm h)+C_r\mathcal E_r(n)
 =O_r(\mathcal E_r(n)).
 \tag{26}
\]

The possible negative remainder at the denominator level $n$ dominates.
Thus the sharper scalar upper bound does not, by itself, replace
$\mathcal E_r$ by $\mathcal U$ in the uniform degree or ratio estimates.
The same conclusion holds on both sides of the degree distribution.

These are concentration and moment bounds for the actual word tree. They
do not identify its exact large-deviation rate, its true variance order,
or a limiting fluctuation law.
